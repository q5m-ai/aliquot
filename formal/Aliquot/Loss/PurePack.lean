module

public import Aliquot.Loss.PureData
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Packing an occupied distance shell

Use a grid on the signed exponent displacements at both ends of an edge.
A cell of a shell around the rank-gap center either has smaller rank or has
side length less than `log 2`. In the latter case the source exponents, hence
the edge index, are uniquely determined within the cell. This gives a tree
with bounded depth and only `O_s(ell N)` children per node.
-/

public section

namespace Aliquot.Loss.Pure

open Finset

variable {P : Finset ℕ} {N : ℕ}

/-- On `[-b,b]` this is just a translated integer floor. Clipping makes it a
color with fixed finite codomain even for points outside the shell. -/
private noncomputable def digit (b : ℕ) (z : ℝ) : Fin (2*b+1) :=
  ⟨min ⌊z+b⌋₊ (2*b), Nat.lt_succ_of_le (min_le_right ..)⟩

private theorem digit_close {b : ℕ} {x y : ℝ} (hx : |x| ≤ b) (hy : |y| ≤ b)
    (h : digit b x = digit b y) : |x-y| ≤ 1 := by
  have bounds {z : ℝ} (hz : |z| ≤ b) : 0 ≤ z+b ∧ ⌊z+b⌋₊ ≤ 2*b := by
    obtain ⟨hl, hu⟩ := abs_le.mp hz
    refine ⟨by linarith, Nat.floor_le_of_le ?_⟩
    push_cast
    linarith
  have he : ⌊x+b⌋₊ = ⌊y+b⌋₊ := by
    simpa only [digit, min_eq_left (bounds hx).2, min_eq_left (bounds hy).2] using
      congrArg Fin.val h
  have hx' := Nat.floor_le (bounds hx).1
  have hy' := Nat.floor_le (bounds hy).1
  have hx'' := Nat.lt_floor_add_one (x+b)
  have hy'' := Nat.lt_floor_add_one (y+b)
  rw [he] at hx' hx''
  exact abs_le.mpr ⟨by linarith, by linarith⟩

private theorem scaled_digit_close {b : ℕ} {r x y : ℝ} (hr : 0 < r)
    (hx : |x| ≤ b*r) (hy : |y| ≤ b*r) (h : digit b (x/r) = digit b (y/r)) : |x-y| ≤ r := by
  have rescale {z : ℝ} (hz : |z| ≤ b*r) : |z/r| ≤ b := by
    rwa [abs_div, abs_of_pos hr, div_le_iff₀ hr]
  have hd := digit_close (rescale hx) (rescale hy) h
  rwa [← sub_div, abs_div, abs_of_pos hr, div_le_one hr] at hd

private abbrev Color (P : Finset ℕ) (b : ℕ) := (P → Fin (2*b+1)) × (P → Fin (2*b+1))

private noncomputable def code (w : Segment P N) (b : ℕ) (r : ℝ) (i j : ℕ) : Color P b :=
  (fun p => digit b (disp w i j p / r), fun p => digit b (disp w (i+1) (j+1) p / r))

private def paletteSize (b s : ℕ) := ((2*b+1)^s)^2

private theorem card_color_le {s : ℕ} (b : ℕ) (hs : P.card ≤ s) :
    Fintype.card (Color P b) ≤ paletteSize b s := by
  classical
  simp only [Color, Fintype.card_prod, Fintype.card_fun, Fintype.card_fin, Fintype.card_coe,
    paletteSize, sq]
  exact Nat.mul_le_mul (Nat.pow_le_pow_right (by omega) hs) (Nat.pow_le_pow_right (by omega) hs)

/-- Coordinate differences within one cell have size at most `r`; the distance
uses a sum (not a maximum) of these bounds at each endpoint. -/
private theorem box_close (w : Segment P N) {s b i k j : ℕ} {r : ℝ}
    (hs : P.card ≤ s) (hr : 0 < r) (hk : dist w k j ≤ b*r) (hi : dist w i j ≤ b*r)
    (h : code w b r k j = code w b r i j) :
    dist w k i ≤ s*r ∧ ∀ p : P, |disp w k i p| ≤ r := by
  have single {k j : ℕ} (hk : ∑ p : P, |disp w k j p| ≤ b*r) (p : P) : |disp w k j p| ≤ b*r :=
    (single_le_sum (fun q _ => abs_nonneg (disp w k j q)) (mem_univ p)).trans hk
  have closeEnd {k i j : ℕ} (hk : ∑ p : P, |disp w k j p| ≤ b*r)
      (hi : ∑ p : P, |disp w i j p| ≤ b*r)
      (he : (fun p => digit b (disp w k j p / r)) = (fun p => digit b (disp w i j p / r)))
      (p : P) : |disp w k i p| ≤ r := by
    rw [show disp w k i p = disp w k j p - disp w i j p by unfold disp; ring]
    exact scaled_digit_close hr (single hk p) (single hi p) (congrFun he p)
  have total {k i : ℕ} (hc : ∀ p : P, |disp w k i p| ≤ r) : ∑ p : P, |disp w k i p| ≤ s*r := calc
    _ ≤ P.card*r := by
      simpa [nsmul_eq_mul] using univ.sum_le_card_nsmul (fun p => |disp w k i p|) r (fun p _ => hc p)
    _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast hs) hr.le
  obtain ⟨hk₀, hk₁⟩ := max_le_iff.mp hk
  obtain ⟨hi₀, hi₁⟩ := max_le_iff.mp hi
  have hc₀ := closeEnd hk₀ hi₀ (congrArg Prod.fst h)
  have hc₁ := closeEnd hk₁ hi₁ (congrArg Prod.snd h)
  exact ⟨max_le (total hc₀) (total hc₁), hc₀⟩

/-- A nonzero source exponent difference costs at least `log 2 > 1/4`. -/
private theorem eq_of_source_close (w : Segment P N) {i k : ℕ} (hk : k < N) (hi : i < N)
    (hclose : ∀ p : P, |disp w k i p| ≤ 1/4) : k = i := by
  have sk := w.supp k hk.le
  have si := w.supp i hi.le
  apply w.inj (mem_range.mpr (by omega)) (mem_range.mpr (by omega))
  apply Nat.factorization_inj sk.1.ne' si.1.ne'
  ext p
  by_cases hp : p ∈ P
  · have hlog : (1:ℝ)/4 < Real.log p := by
      apply lt_of_lt_of_le _ (Real.log_le_log (by norm_num : (0:ℝ) < 2)
        (by exact_mod_cast (w.prime p hp).two_le))
      linarith [Real.one_sub_inv_le_log_of_pos (by norm_num : (0:ℝ) < 2)]
    have hc := hclose ⟨p, hp⟩
    change |(((w.x k).factorization p : ℝ) - (w.x i).factorization p) * Real.log p| ≤ 1/4 at hc
    rw [abs_mul, abs_of_pos (by linarith : 0 < Real.log p)] at hc
    have hd : |(((w.x k).factorization p : ℝ) - (w.x i).factorization p)| < 1 := by
      apply lt_of_mul_lt_mul_right (a := Real.log p) _ (by linarith)
      simpa using hc.trans_lt hlog
    obtain ⟨hl, hu⟩ := abs_lt.mp hd
    have h₁ : (w.x k).factorization p < (w.x i).factorization p + 1 := by
      exact_mod_cast (by linarith : ((w.x k).factorization p : ℝ) < (w.x i).factorization p + 1)
    have h₂ : (w.x i).factorization p < (w.x k).factorization p + 1 := by
      exact_mod_cast (by linarith : ((w.x i).factorization p : ℝ) < (w.x k).factorization p + 1)
    omega
  · rw [(w.x k).factorization.notMem_support_iff.mp (fun h => hp (sk.2 h)),
      (w.x i).factorization.notMem_support_iff.mp (fun h => hp (si.2 h))]

/-- At radial scale `u` the grid side is `r = u / mesh s C`. The `C*s` term
pays for the diameter in the rank-gap inequality. -/
private def mesh (s C : ℕ) := 4*(C+1) + C*s

private theorem narrow {s C : ℕ} {r : ℝ}
    (h : (mesh s C : ℝ)*r ≤ 1 + C*(1 + (s:ℝ)*r)) : r ≤ 1/4 := by
  apply le_of_mul_le_mul_left (a := (C:ℝ)+1) _ (by positivity)
  simp only [mesh, Nat.cast_add, Nat.cast_mul, Nat.cast_one, Nat.cast_ofNat] at h
  linarith only [h]

/-- One rank-descent step. It suffices to know a bound `M ≥ 1` for all the
strictly lower rank subsets: a cell not covered by that bound is a singleton
or empty. We count a union, so the shells need not be disjoint. -/
private theorem count_node (w : Segment P N) {s C j : ℕ} (hs : P.card ≤ s)
    (I : Finset ℕ) (hI : I ⊆ range N) (U : Finset ℝ)
    (hc : ∀ i ∈ I, Covers 2 U (1 + dist w i j))
    (hg : ∀ K : Finset ℕ, K ⊆ I → ∀ i ∈ K, ∀ t : ℝ, 0 ≤ t →
      (∀ k ∈ K, dist w k i ≤ t) → (matrix w I).rank ≤ (matrix w K).rank →
      dist w i j ≤ C*(1+t))
    {M : ℕ} (hM : 1 ≤ M)
    (ih : ∀ K : Finset ℕ, K ⊆ I → (matrix w K).rank < (matrix w I).rank → K.card ≤ M) :
    I.card ≤ U.card * paletteSize (2 * mesh s C) s * M := by
  classical
  let H := mesh s C
  have hH : (0:ℝ) < H := by exact_mod_cast (by dsimp [H, mesh]; positivity : 0 < H)
  let b := 2*H
  let width (u : ℝ) := u / H
  let keys := U ×ˢ (univ : Finset (Color P b))
  let cell (a : ℝ × Color P b) := I.filter fun i =>
    (0 < a.1 ∧ a.1 ≤ 1 + dist w i j ∧ 1 + dist w i j ≤ 2*a.1) ∧
    code w b (width a.1) i j = a.2
  have hcov : I ⊆ keys.biUnion cell := by
    intro i hi
    obtain ⟨u, hu, hp, hl, hh⟩ := hc i hi
    exact mem_biUnion.mpr ⟨(u, code w b (width u) i j), mem_product.mpr ⟨hu, mem_univ _⟩,
      mem_filter.mpr ⟨hi, ⟨hp, hl, hh⟩, rfl⟩⟩
  have hcard (a : ℝ × Color P b) : (cell a).card ≤ M := by
    let K := cell a
    have hK : K ⊆ I := filter_subset ..
    by_cases hdrop : (matrix w K).rank < (matrix w I).rank
    · exact ih K hK hdrop
    refine (card_le_one.mpr ?_).trans hM
    intro k hk i hi
    obtain ⟨_, ⟨hu, hl, _⟩, hci⟩ := mem_filter.mp hi
    have hr : 0 < width a.1 := div_pos hu hH
    have he : (H:ℝ) * width a.1 = a.1 := mul_div_cancel₀ _ hH.ne'
    have radial {k : ℕ} (hk : k ∈ K) : dist w k j ≤ b * width a.1 := by
      have hh := (mem_filter.mp hk).2.1.2.2
      dsimp only [b]
      push_cast
      linarith only [he, hh]
    have close {k : ℕ} (hk : k ∈ K) : dist w k i ≤ s * width a.1 ∧
        ∀ p : P, |disp w k i p| ≤ width a.1 :=
      box_close w hs hr (radial hk) (radial hi) ((mem_filter.mp hk).2.2.trans hci.symm)
    have hnear := hg K hK i hi (s * width a.1) (by positivity) (fun k hk => (close hk).1)
      (le_of_not_gt hdrop)
    have hn : width a.1 ≤ 1/4 := narrow (s := s) (C := C) <|
      he.le.trans (hl.trans (add_le_add_right hnear 1))
    exact eq_of_source_close w (mem_range.mp (hI (hK hk))) (mem_range.mp (hI (hK hi)))
      (fun p => ((close hk).2 p).trans hn)
  calc
    _ ≤ (keys.biUnion cell).card := card_le_card hcov
    _ ≤ keys.card * M := card_biUnion_le_card_mul _ _ _ (fun a _ => hcard a)
    _ ≤ _ := by
      rw [show keys.card = U.card * Fintype.card (Color P b) by simp [keys]]
      exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (card_color_le b hs))

/-- The root has rank at most the number of labelled columns. At every node,
first pick its gap center and then take the distance cover around that center. -/
private theorem polylog_count (s : ℕ) (cover : DistCover s) (gap : RankGap s) :
    ∃ A : ℕ, ∀ {P N}, Segment P N → P.card ≤ s → N ≤ (A * ell N)^(2^s+2) := by
  classical
  obtain ⟨D, hc⟩ := cover
  obtain ⟨C, _, hg⟩ := gap
  let B := paletteSize (2 * mesh s C) s
  let A := D*B+1
  refine ⟨A, fun {P N} w hs => ?_⟩
  let a := A * ell N
  have ha : 0 < a := by dsimp [a, A, ell]; positivity
  have count : ∀ d (I : Finset ℕ), I ⊆ range N → (matrix w I).rank < d → I.card ≤ a^d := by
    intro d
    induction d with
    | zero => intro I _ hd; omega
    | succ d ih =>
      intro I hI hd
      rcases I.eq_empty_or_nonempty with rfl | hne
      · simp
      obtain ⟨j, hj, hjgap⟩ := hg w hs I hI hne
      obtain ⟨U, hU, hcov⟩ := hc w hs j (mem_range.mp (hI hj))
      have hstep := count_node w hs I hI U (fun i hi => hcov i (mem_range.mp (hI hi))) hjgap
        (Nat.one_le_pow d a ha) (fun K hK hr => ih K (hK.trans hI) (by omega))
      have hbranch : U.card * B ≤ a := calc
        _ ≤ D * ell N * B := Nat.mul_le_mul_right _ hU
        _ = D * B * ell N := by ring
        _ ≤ _ := Nat.mul_le_mul_right _ (Nat.le_succ _)
      exact hstep.trans ((Nat.mul_le_mul_right (a^d) hbranch).trans_eq (pow_succ' a d).symm)
  have hr := (matrix w (range N)).rank_le_card_width
  simp only [Col, Fintype.card_option, Fintype.card_finset, Fintype.card_coe] at hr
  have hp := Nat.pow_le_pow_right (n := 2) (by decide) hs
  simpa only [card_range] using count (2^s+2) (range N) Subset.rfl (by omega)

/-- For a fixed degree and leading factor, a polynomial in the binary length
cannot bound `N` for arbitrarily large `N`. Compare at `n = ell N`, where
`2^n ≤ 2*(N+1)`, and use polynomial versus exponential growth at infinity. -/
private theorem bound_of_polylog (A d : ℕ) :
    ∃ R : ℕ, ∀ N : ℕ, N ≤ (A * ell N)^d → N ≤ R := by
  let c := 2*(A^d+1)
  have h := (isLittleO_pow_const_const_pow_of_one_lt (R := ℝ) d (r := 2) (by norm_num)).const_mul_left (c:ℝ)
  have he := h.eventuallyLT_norm_of_eventually_pos (Filter.Eventually.of_forall (fun n => by
    simp only [Real.norm_eq_abs, abs_of_pos (by positivity : 0 < (2:ℝ)^n)]; positivity))
  obtain ⟨L, hL⟩ := Filter.eventually_atTop.mp he
  have hlarge (n : ℕ) (hn : L ≤ n) : c*n^d < 2^n := by
    have h' := hL n hn
    change ‖(c:ℝ)*(n:ℝ)^d‖ < ‖(2:ℝ)^n‖ at h'
    rw [Real.norm_of_nonneg (by positivity), Real.norm_of_nonneg (by positivity)] at h'
    exact_mod_cast h'
  refine ⟨2^L, fun N hN => ?_⟩
  rw [mul_pow] at hN
  have hp : 1 ≤ (ell N)^d := Nat.one_le_pow d _ (by unfold ell; omega)
  have hpow : 2^(ell N) ≤ c * (ell N)^d := calc
    _ = 2 * 2^(Nat.log 2 (N+1)) := by rw [ell, pow_add, pow_one]
    _ ≤ 2*(N+1) := Nat.mul_le_mul_left _ (Nat.pow_log_le_self _ (Nat.succ_ne_zero _))
    _ ≤ 2*(A^d*(ell N)^d + (ell N)^d) := Nat.mul_le_mul_left _ (Nat.add_le_add hN hp)
    _ = _ := by dsimp [c]; ring
  have hsmall : ell N < L := lt_of_not_ge fun hn => (hlarge (ell N) hn).not_ge hpow
  have hlt : N+1 < 2^(ell N) := by
    simpa only [ell, Nat.add_comm 1, Nat.succ_eq_add_one] using
      Nat.lt_pow_succ_log_self (by decide : 1 < 2) (N+1)
  exact (Nat.le_succ N).trans (hlt.le.trans (Nat.pow_le_pow_right (by decide) hsmall.le))

/-- Occupied distance covers and the rank gap give a length bound uniform in
the primes, cofactor, and exponents of the segment. -/
theorem segmentBound_of_covers (s : ℕ) (cover : DistCover s) (gap : RankGap s) :
    ∃ R : ℕ, ∀ {P N}, Segment P N → P.card ≤ s → N ≤ R := by
  obtain ⟨A, hA⟩ := polylog_count s cover gap
  obtain ⟨R, hR⟩ := bound_of_polylog A (2^s+2)
  exact ⟨R, fun w hs => hR _ (hA w hs)⟩

end Aliquot.Loss.Pure
