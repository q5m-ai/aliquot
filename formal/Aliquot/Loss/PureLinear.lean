module

public import Aliquot.Loss.PureData

/-! # Occupied scales of a linear form on an integer box

The span of the rows up to a given magnitude only changes when its rank changes.
Choose a representative for each attained rank, then use a nonsingular integer
minor to bound the coefficients needed to express any row of that rank. Thus the
width of each representative interval is only polynomial in the box side, even
if there are arbitrarily large gaps between the intervals.
-/

@[expose] public section

namespace Aliquot.Loss.Pure

open Finset Matrix

/-- Subdivide each interval of width `2^k` using powers of two relative to its
own left endpoint (there is no lower bound on the distance between endpoints). -/
theorem dyadicRefine (U : Finset ℝ) (k : ℕ) :
    ∃ V : Finset ℝ, V.card ≤ U.card * (k+1) ∧
      ∀ x : ℝ, Covers ((2 : ℝ)^k) U x → Covers 2 V x := by
  classical
  let V := (U ×ˢ range (k+1)).image fun p => (2 : ℝ)^p.2 * p.1
  refine ⟨V, card_image_le.trans (by simp), ?_⟩
  rintro x ⟨u, hu, hu₀, hlo, hhi⟩
  obtain ⟨j, hj₁, hj₂⟩ := exists_nat_pow_near ((one_le_div hu₀).2 hlo) (by norm_num : 1 < (2 : ℝ))
  have hj : j ≤ k := (pow_le_pow_iff_right₀ (by norm_num : 1 < (2 : ℝ))).mp
    (hj₁.trans ((div_le_iff₀ hu₀).2 hhi))
  refine ⟨2^j*u, mem_image.mpr ⟨(u,j), mem_product.mpr ⟨hu, mem_range.mpr (by omega)⟩, rfl⟩,
    by positivity, (le_div_iff₀ hu₀).mp hj₁, ?_⟩
  calc x ≤ 2^(j+1)*u := ((div_lt_iff₀ hu₀).mp hj₂).le
       _ = 2*(2^j*u) := by rw [pow_succ]; ring

/-- Refining a fixed-width cover into a width-two cover has constant cost per interval. -/
theorem dyadicRefineConst (C : ℝ) : ∃ K : ℕ, ∀ U : Finset ℝ,
    ∃ V : Finset ℝ, V.card ≤ K * U.card ∧ ∀ x : ℝ, Covers C U x → Covers 2 V x := by
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt C (by norm_num : 1 < (2 : ℝ))
  refine ⟨k+1, fun U => ?_⟩
  obtain ⟨V, hcard, hV⟩ := dyadicRefine U k
  refine ⟨V, by simpa [mul_comm] using hcard, ?_⟩
  rintro x ⟨u, hu, hpos, hlo, hhi⟩
  exact hV x ⟨u, hu, hpos, hlo, hhi.trans (mul_le_mul_of_nonneg_right hk.le hpos.le)⟩

/-- For a filtration by row size, the least threshold attaining each rank
suffices: it already spans every row with that prefix rank. This is the rank
profile of greedy row selection, without needing an ordering among ties. -/
theorem spanPivots {ι κ : Type*} [Fintype κ] (I : Finset ι) (v : ι → κ → ℚ) (f : ι → ℝ) :
    ∃ P : Finset ι, P ⊆ I ∧ P.card ≤ Fintype.card κ + 1 ∧
      ∀ i ∈ I, ∃ j ∈ P, f j ≤ f i ∧ v i ∈ Submodule.span ℚ (v '' {k | k ∈ I ∧ f k ≤ f j}) := by
  classical
  let V (t : ℝ) := Submodule.span ℚ (v '' {k | k ∈ I ∧ f k ≤ t})
  let rank (i : ι) := Module.finrank ℚ (V (f i))
  let R := I.image rank
  have hR : R ⊆ range (Fintype.card κ + 1) := by
    intro r hr
    obtain ⟨i, _, rfl⟩ := mem_image.mp hr
    apply mem_range.mpr ∘ Nat.lt_succ_of_le
    simpa [rank, Module.finrank_pi] using (V (f i)).finrank_le
  have pick (r : R) : ∃ j ∈ I, rank j = r.val ∧ ∀ i ∈ I, rank i = r.val → f j ≤ f i := by
    obtain ⟨i, hi, he⟩ := mem_image.mp r.property
    obtain ⟨j, hj, hmin⟩ := (I.filter fun n => rank n = r.val).exists_min_image f
      ⟨i, mem_filter.mpr ⟨hi, he⟩⟩
    exact ⟨j, (mem_filter.mp hj).1, (mem_filter.mp hj).2,
      fun n hn hr => hmin n (mem_filter.mpr ⟨hn, hr⟩)⟩
  choose p hp hrank hmin using pick
  refine ⟨univ.image p, ?_, ?_, ?_⟩
  · exact image_subset_iff.mpr fun r _ => hp r
  · exact card_image_le.trans (by simpa using card_le_card hR)
  · intro i hi
    let r : R := ⟨rank i, mem_image_of_mem _ hi⟩
    have hle := hmin r i hi rfl
    have he : V (f (p r)) = V (f i) := Submodule.eq_of_le_of_finrank_le
      (Submodule.span_mono (Set.image_mono (fun k hk => ⟨hk.1, hk.2.trans hle⟩))) (hrank r).ge
    refine ⟨p r, mem_image_of_mem _ (mem_univ _), hle, ?_⟩
    change v i ∈ V (f (p r))
    rw [he]
    exact Submodule.subset_span (Set.mem_image_of_mem v ⟨hi, le_rfl⟩)

private def qrow {d : ℕ} (z : Fin d → ℤ) : Fin d → ℚ := fun k => z k

private noncomputable def value {d : ℕ} (β : Fin d → ℝ) (z : Fin d → ℤ) : ℝ :=
  ∑ k, β k * (z k : ℝ)

private def coeffBound (d N : ℕ) := d.factorial * (N+1)^(d*(d+1))

private theorem intHeight_le {z : ℤ} {N : ℕ} (hz : |z| ≤ (N : ℤ)) :
    naiveHeight (z : ℚ) ≤ N+1 := by
  rw [← Int.natCast_natAbs] at hz
  simp only [naiveHeight, Rat.num_intCast, Rat.den_intCast]
  exact max_le ((Int.ofNat_le.mp hz).trans (Nat.le_succ N)) (by omega)

private theorem absCast_le_height (q : ℚ) : |(q : ℝ)| ≤ (naiveHeight q : ℝ) := by
  have hd : (1 : ℝ) ≤ q.den := by exact_mod_cast q.den_pos
  calc |(q : ℝ)| = |(q.num : ℝ)| / q.den := by rw [Rat.cast_def, abs_div, abs_of_nonneg (by positivity : (0 : ℝ) ≤ q.den)]
       _ ≤ |(q.num : ℝ)| := div_le_self (abs_nonneg _) hd
       _ = (q.num.natAbs : ℝ) := by rw [← Int.cast_abs, ← Int.natCast_natAbs, Int.cast_natCast]
       _ ≤ (naiveHeight q : ℝ) := Nat.cast_le.mpr (le_max_left ..)

/-- Restrict a full column-rank basis to a nonsingular square minor. -/
private theorem basis_minor {d r : ℕ} (A : Matrix (Fin d) (Fin r) ℚ) (hr : A.rank = r) :
    ∃ j : Fin r → Fin d, (A.submatrix j id).det ≠ 0 := by
  have h := Submodule.exists_fun_fin_finrank_span_eq ℚ (Set.range A.row)
  rw [← A.rank_eq_finrank_span_row, hr] at h
  obtain ⟨w, hw, -, hi⟩ := h
  choose j hj using hw
  have he : (A.submatrix j id).row = w := funext hj
  exact ⟨j, isUnit_iff_ne_zero.mp ((A.submatrix j id).isUnit_iff_isUnit_det.mp
    (linearIndependent_row_iff_isUnit.mp (he ▸ hi)))⟩

/-- A box vector in the rational span of vectors of magnitude at most `h` can
have only polynomially larger magnitude. No bound on the real `β` is required. -/
private theorem span_bound {d N : ℕ} (β : Fin d → ℝ) (S : Set (Fin d → ℤ)) (h : ℝ)
    (hh : 0 ≤ h) (hS : ∀ s ∈ S, (∀ k, |s k| ≤ (N : ℤ)) ∧ |value β s| ≤ h)
    (z : Fin d → ℤ) (hz : ∀ k, |z k| ≤ (N : ℤ)) (hspan : qrow z ∈ Submodule.span ℚ (qrow '' S)) :
    |value β z| ≤ ((d * coeffBound d N : ℕ) : ℝ)*h := by
  classical
  let r := Module.finrank ℚ (Submodule.span ℚ (qrow '' S))
  have hr : r ≤ d := by
    simpa only [Module.finrank_pi, Fintype.card_fin] using (Submodule.span ℚ (qrow '' S)).finrank_le
  obtain ⟨b, hb, hsp, -⟩ := Submodule.exists_fun_fin_finrank_span_eq ℚ (qrow '' S)
  choose p hp hpb using hb
  rw [← hsp] at hspan
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℚ).mp hspan
  have hlin (j : Fin d) : (z j : ℚ) = ∑ i : Fin r, c i * (p i j : ℚ) := by
    have hj := congrFun hc j
    simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, ← hpb, qrow] using hj.symm
  let A : Matrix (Fin d) (Fin r) ℚ := fun j i => b i j
  have hA : A.rank = r := by
    rw [A.rank_eq_finrank_span_cols]
    change Module.finrank ℚ (Submodule.span ℚ (Set.range b)) = r
    rw [hsp]
  obtain ⟨j, hj⟩ := basis_minor A hA
  have hcB (i : Fin r) : naiveHeight (c i) ≤ coeffBound r N := by
    apply naiveHeight_coeff_le (A.submatrix j id) (fun l => (z (j l) : ℚ)) c hj _ _ _ i
    · intro l
      change (z (j l) : ℚ) = ∑ k, c k * b k (j l)
      simpa only [← hpb, qrow] using hlin (j l)
    · intro l k
      change naiveHeight (b k (j l)) ≤ _
      rw [← hpb k]
      exact intHeight_le ((hS _ (hp k)).1 _)
    · exact fun l => intHeight_le (hz _)
  have hBd : coeffBound r N ≤ coeffBound d N := Nat.mul_le_mul (Nat.factorial_le hr)
    (Nat.pow_le_pow_right (by omega) (Nat.mul_le_mul hr (by omega)))
  have hcr (i : Fin r) : |(c i : ℝ)| ≤ (coeffBound d N : ℝ) :=
    (absCast_le_height _).trans (Nat.cast_le.mpr ((hcB i).trans hBd))
  have hlR (j : Fin d) : (z j : ℝ) = ∑ i : Fin r, (c i : ℝ) * (p i j : ℝ) := by
    exact_mod_cast hlin j
  have hsum : value β z = ∑ i : Fin r, (c i : ℝ) * value β (p i) := by
    simp only [value, hlR, mul_sum]
    rw [sum_comm]
    exact sum_congr rfl fun i _ => sum_congr rfl fun k _ => mul_left_comm ..
  calc |value β z| ≤ ∑ i : Fin r, |(c i : ℝ)| * |value β (p i)| := by
                        rw [hsum]
                        simpa only [abs_mul] using abs_sum_le_sum_abs (fun i => (c i : ℝ) * value β (p i)) univ
       _ ≤ ∑ _i : Fin r, (coeffBound d N : ℝ) * h := sum_le_sum fun i _ =>
         mul_le_mul (hcr i) (hS _ (hp i)).2 (abs_nonneg _) (by positivity)
       _ ≤ ((d * coeffBound d N : ℕ) : ℝ)*h := by
         simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul, Nat.cast_mul, mul_assoc]
         exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hr) (mul_nonneg (by positivity) hh)

/-- A fixed polynomial width costs only a multiple of `ell N` dyadic scales. -/
private theorem poly_width (c : ℝ) (a : ℕ) : ∃ L : ℕ, ∀ N : ℕ,
    c * ((N : ℝ)+1)^a ≤ 2^(L * ell N) := by
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt c (by norm_num : 1 < (2 : ℝ))
  refine ⟨k+a, fun N => ?_⟩
  have hn : (N : ℝ)+1 ≤ 2^ell N := by
    exact_mod_cast (by simpa only [ell, Nat.add_comm 1, Nat.succ_eq_add_one] using
      (Nat.lt_pow_succ_log_self (by decide : 1 < 2) (N+1)).le : N+1 ≤ 2^ell N)
  have he : 1 ≤ ell N := by unfold ell; omega
  calc c * ((N : ℝ)+1)^a ≤ (2:ℝ)^k * (2^ell N)^a := by gcongr
       _ = 2^(k + a * ell N) := by rw [← pow_mul, ← pow_add, Nat.mul_comm (ell N)]
       _ ≤ 2^((k+a) * ell N) := by
         apply pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2)
         rw [Nat.add_mul]
         exact Nat.add_le_add_right (by simpa using Nat.mul_le_mul_left k he) _

private theorem form_width (d : ℕ) (H : ℝ) : ∃ L : ℕ, ∀ N : ℕ,
    (1 + ((d * coeffBound d N : ℕ) : ℝ)) * (H*((N:ℝ)+1))^2 ≤ 2^(L * ell N) := by
  obtain ⟨L, hL⟩ := poly_width ((1 + (d : ℝ)*d.factorial) * H^2) (d*(d+1)+2)
  refine ⟨L, fun N => le_trans ?_ (hL N)⟩
  have hn : 1 ≤ ((N:ℝ)+1)^(d*(d+1)) := one_le_pow₀ (by linarith [Nat.cast_nonneg (α := ℝ) N])
  calc (1 + ((d * coeffBound d N : ℕ) : ℝ)) * (H*((N:ℝ)+1))^2 ≤
        (((N:ℝ)+1)^(d*(d+1)) + ((d * coeffBound d N : ℕ) : ℝ)) * (H*((N:ℝ)+1))^2 := by gcongr
       _ = _ := by simp only [coeffBound, Nat.cast_mul, Nat.cast_pow, Nat.cast_add, Nat.cast_one, pow_add]; ring

/-- Absorb an additive perturbation in a multiplicative interval around the
*shifted* magnitude. This also works when the form vanishes. -/
private theorem perturbed_sizes {v w R : ℝ} (h : |v-w| ≤ R-1) :
    1+|w| ≤ R*(1+|v|) ∧ 1+|v| ≤ R*(1+|w|) := by
  have hR := (abs_nonneg (v-w)).trans h
  have ⟨h₁, h₂⟩ := abs_le.mp ((abs_abs_sub_abs_le v w).trans h)
  constructor <;> nlinarith only [h₁, h₂, mul_nonneg hR (abs_nonneg v), mul_nonneg hR (abs_nonneg w)]

/-- Uniformly in its coefficients, a linear form on the integer box, with
additive error `E*(N+1)`, occupies at most `C*ell N` multiplicative intervals
of width two after taking `1+|·|`. -/
theorem linearCover (d : ℕ) (E : ℝ) : ∃ C : ℕ, ∀ (N : ℕ) (β : Fin d → ℝ),
    ∃ U : Finset ℝ, U.card ≤ C*ell N ∧ ∀ z : Fin d → ℤ, (∀ k, |z k| ≤ (N : ℤ)) →
      ∀ v : ℝ, |v-∑ k, β k*(z k:ℝ)| ≤ E*(N+1) → Covers 2 U (1+|v|) := by
  classical
  let H := 1 + |E|
  obtain ⟨L, hL⟩ := form_width d H
  refine ⟨(d+1)*(L+1), fun N β => ?_⟩
  let I : Finset (Fin d → ℤ) := Fintype.piFinset fun _ => Icc (-(N:ℤ)) N
  have hI (z : Fin d → ℤ) : z ∈ I ↔ ∀ k, |z k| ≤ (N : ℤ) := by
    simp only [I, Fintype.mem_piFinset, mem_Icc, abs_le]
  let f (z : Fin d → ℤ) := 1 + |value β z|
  have hf (z : Fin d → ℤ) : 1 ≤ f z := le_add_of_nonneg_right (abs_nonneg _)
  have habs (z : Fin d → ℤ) : |value β z| ≤ f z := le_add_of_nonneg_left zero_le_one
  obtain ⟨P, -, hP, hspan⟩ := spanPivots I qrow f
  let R := H * ((N : ℝ)+1)
  have hR : 0 < R := by dsimp [R, H]; positivity
  let U := P.image fun p => f p / R
  obtain ⟨W, hW, hcov⟩ := dyadicRefine U (L * ell N)
  refine ⟨W, ?_, ?_⟩
  · have he : 1 ≤ ell N := by unfold ell; omega
    calc W.card ≤ U.card * (L * ell N + 1) := hW
         _ ≤ (d+1) * ((L+1)*ell N) := Nat.mul_le_mul (card_image_le.trans (by simpa using hP))
           (by rw [Nat.succ_mul]; omega)
         _ = _ := (Nat.mul_assoc ..).symm
  · intro z hz v hv
    obtain ⟨p, hp, hmin, hsp⟩ := hspan z ((hI z).2 hz)
    let B : ℝ := (d * coeffBound d N : ℕ)
    have hbound : |value β z| ≤ B * f p := span_bound β {k | k ∈ I ∧ f k ≤ f p} (f p)
      (zero_le_one.trans (hf p)) (fun s hs => ⟨(hI s).mp hs.1, (habs s).trans hs.2⟩) z hz hsp
    have hhi : f z ≤ (1 + B) * f p := by
      change 1 + |value β z| ≤ _
      linarith only [hbound, hf p]
    have herr : |v-value β z| ≤ R-1 := hv.trans (by
      dsimp [R, H]
      linarith only [mul_le_mul_of_nonneg_right (le_abs_self E) (by positivity : 0 ≤ (N:ℝ)+1), Nat.cast_nonneg (α := ℝ) N])
    obtain ⟨hlo', hhi'⟩ := perturbed_sizes herr
    have hp₀ : 0 < f p / R := div_pos (zero_lt_one.trans_le (hf p)) hR
    apply hcov
    refine ⟨f p / R, mem_image_of_mem _ hp, hp₀, ?_, ?_⟩
    · exact (div_le_iff₀ hR).2 (by rw [mul_comm]; exact hmin.trans hlo')
    · calc 1+|v| ≤ R * f z := hhi'
           _ ≤ R * ((1 + B) * f p) := mul_le_mul_of_nonneg_left hhi hR.le
           _ = ((1 + B) * R^2) * (f p / R) := by field_simp
           _ ≤ _ := mul_le_mul_of_nonneg_right (hL N) hp₀.le

end Aliquot.Loss.Pure
