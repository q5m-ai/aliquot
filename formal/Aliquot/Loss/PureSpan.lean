module

public import Aliquot.Loss.PureFaceGap
import Aliquot.Loss.PureColumns
import Aliquot.Loss.PureRow
import Aliquot.Loss.PureCut
import Mathlib.Algebra.BigOperators.Field

/-! # Control of exponent distances in the span of nearby rows

All constants are independent of the primes, the segment, and the reference
edge. A gap in the prime coordinates exposes a monomial face. Small-height
column exchanges would put the row truncated to that face back in the row
span, contradicting the divisor-product identity.
-/

public section

namespace Aliquot.Loss.Pure

open Finset Matrix
open scoped Classical

private def gapBase (s m E : ℕ) := s+2 + (m+1) + E + (m+1)*(1+E+s) + 2

private theorem gapBase_ge (s m E : ℕ) : (s : ℝ) + 2 ≤ gapBase s m E := by
  exact_mod_cast (by dsimp [gapBase]; omega : s+2 ≤ gapBase s m E)

/-- The cost of summing all terms of one defining equation fits strictly in
our gap. Here `m` bounds the rank and `E` bounds the exchange-height constant. -/
private theorem numerical_gap {s m E d : ℕ} (hd : d ≤ m) {u : ℝ} (hu : 1 ≤ u) :
    Real.log ((d+1 : ℕ) : ℝ) + E*u + ((d+1 : ℕ) : ℝ) * (1+E*u+s*u) <
      (gapBase s m E : ℝ)*u - ((s : ℝ)+1)*u := by
  have hu₀ : 0 ≤ u := by linarith
  have hd' : ((d+1 : ℕ) : ℝ) ≤ (m : ℝ)+1 := by exact_mod_cast Nat.succ_le_succ hd
  have hl : Real.log ((d+1 : ℕ) : ℝ) ≤ ((m : ℝ)+1)*u := calc
    _ ≤ ((d+1 : ℕ) : ℝ) := by linarith [Real.log_le_sub_one_of_pos (x := ((d+1 : ℕ) : ℝ)) (by positivity)]
    _ ≤ _ := hd'.trans (le_mul_of_one_le_right (by positivity) hu)
  have hc : ((d+1 : ℕ) : ℝ)*(1+E*u+s*u) ≤ ((m : ℝ)+1)*((1+E+s)*u) :=
    mul_le_mul hd' (by nlinarith only [hu]) (by positivity) (by positivity)
  unfold gapBase
  push_cast at hl hc ⊢
  linarith only [hl, hc, hu]

/-- Changing the units of each column and rescaling the entire row gives an
iff on the full set of defining exchanges, also for a candidate cut row. -/
private theorem rescaled_iff {α : Type*} {d : ℕ} (b : Fin d → α) (a : Fin d → α → ℚ)
    (y r : α → ℚ) (hr : ∀ c, r c ≠ 0) {Z : ℚ} (hZ : Z ≠ 0) :
    (∀ c, y c / r c / Z = ∑ k, (a k c * r (b k) / r c) * (y (b k) / r (b k) / Z)) ↔
      ∀ c, y c = ∑ k, a k c * y (b k) := by
  have eqn (c) : (∑ k, (a k c * r (b k) / r c) * (y (b k) / r (b k) / Z)) =
      (∑ k, a k c * y (b k)) / r c / Z := by
    rw [sum_div, sum_div]
    exact sum_congr rfl fun k _ => by field_simp [hr, hZ]
  simp only [eqn, div_left_inj₀ hZ, div_left_inj₀ (hr _)]

/-- A row assembled by genuine column exchanges satisfies every equation of
the original rows. This applies to the truncated row *after* undoing both
normalizations. -/
private theorem annihilate_of_expansion {α β : Type*} [Fintype α] {d : ℕ}
    (b : Fin d → α) (a : Matrix (Fin d) α ℚ) (y g : α → ℚ) (Y : Matrix β α ℚ)
    (ha : Y = (Y.submatrix id b) * a) (hi : LinearIndependent ℚ (Y.submatrix id b).col)
    (hY : Y *ᵥ g = 0) (hy : ∀ c, y c = ∑ k, a k c * y (b k)) : ∑ c, g c * y c = 0 := by
  have hag : a *ᵥ g = 0 := by
    apply mulVec_injective_iff.mpr hi
    rw [mulVec_mulVec, ← ha, hY, mulVec_zero]
  calc
    _ = ∑ c, ∑ k, y (b k) * (a k c * g c) := by
      refine sum_congr rfl fun c _ => ?_
      conv_lhs => rw [hy c, mul_sum]
      exact sum_congr rfl fun k _ => by ring
    _ = ∑ k, y (b k) * (a *ᵥ g) k := by rw [sum_comm]; simp [mulVec, dotProduct, mul_sum]
    _ = 0 := by simp [hag]

variable {P : Finset ℕ} {N : ℕ}

private theorem source_sdiff (w : Segment P N) (i j : ℕ) {A Q : Finset P} (hAQ : A ⊆ Q) :
    (row w i (some (Q \ A)) / row w j (some (Q \ A))) * (row w i (some A) / row w j (some A)) =
      row w i (some Q) / row w j (some Q) := by
  rw [div_mul_div_comm]
  congr 1 <;> exact prod_sdiff hAQ

private noncomputable abbrev ratio (w : Segment P N) (i j : ℕ) (c : Col P) : ℚ :=
  row w i c / row w j c

private theorem target_log_le (w : Segment P N) {i j : ℕ} (hi : i < N) (hj : j < N) :
    Real.log (ratio w i j none : ℝ) ≤ sizeDist w i j := by
  simp only [ratio, row, Rat.cast_div, Rat.cast_natCast, Real.log_div
    (Nat.cast_ne_zero.mpr (w.supp _ hi).1.ne') (Nat.cast_ne_zero.mpr (w.supp _ hj).1.ne')]
  unfold sizeDist
  linarith [le_abs_self (Real.log (w.x (i+1)) - Real.log (w.x (j+1))),
    abs_nonneg (Real.log (w.x i) - Real.log (w.x j))]

/-- After scaling by the dominant monomial, entries on the face are of small
rational height. All other entries, *including the target*, are small in the
real embedding. -/
private theorem face_bounds (w : Segment P N) {i j : ℕ} (hi : i < N) (hj : j < N)
    {s : ℕ} (hs : P.card ≤ s) {B u : ℝ} (hu : 0 ≤ u) (hB : 0 ≤ B) (hL : sizeDist w i j ≤ u)
    {A C : Finset P} (ha : A.Nonempty) (hac : Disjoint A C)
    (hA : ∀ p ∈ A, B*u < disp w i j p) (hC : ∀ p ∈ C, disp w i j p < -(B*u))
    (hsm : ∀ p ∉ A, p ∉ C → |disp w i j p| ≤ u) :
    (∀ c ∈ face A C, lh (ratio w i j c / ratio w i j (some A)) ≤ s*u) ∧
    (∀ c ∉ face A C, |((ratio w i j c / ratio w i j (some A) : ℚ) : ℝ)| ≤
      Real.exp (-(B*u - ((s : ℝ)+1)*u))) := by
  classical
  have hs' : Fintype.card P ≤ s := by simpa using hs
  have hp (c) : 0 < ratio w i j c := div_pos (row_pos w hi c) (row_pos w hj c)
  have hp' (c) : 0 < (ratio w i j c : ℝ) := Rat.cast_pos.mpr (hp c)
  have hZ : B*u ≤ ∑ p ∈ A, disp w i j p := by
    obtain ⟨p, hp⟩ := ha
    exact (hA p hp).le.trans (single_le_sum (fun q hq => (mul_nonneg hB hu).trans (hA q hq).le) hp)
  constructor
  · intro c hc
    cases c with
    | none => exact (none_not_mem_face A C hc).elim
    | some Q =>
      obtain ⟨hsb, hd⟩ := some_mem_face.mp hc
      have he := (div_eq_iff (hp (some A)).ne').mpr (source_sdiff w i j hsb).symm
      rw [show ratio w i j (some Q) / ratio w i j (some A) = ratio w i j (some (Q \ A)) from he]
      exact (lh_row_some_div_le w i j _).trans (FaceGap.sum_le _ _ hs' hu fun p h =>
        hsm p (mem_sdiff.mp h).2 (disjoint_left.mp hd (mem_sdiff.mp h).1))
  · intro c hc
    have hpos : 0 < ((ratio w i j c / ratio w i j (some A) : ℚ) : ℝ) :=
      Rat.cast_pos.mpr (div_pos (hp _) (hp _))
    rw [abs_of_pos hpos, ← Real.exp_log hpos, Real.exp_le_exp, Rat.cast_div,
      Real.log_div (hp' _).ne' (hp' _).ne', log_row_some_div w i j A]
    cases c with
    | none => linarith only [target_log_le w hi hj, hL, hZ, mul_nonneg (Nat.cast_nonneg (α := ℝ) s) hu]
    | some Q =>
      rw [log_row_some_div]
      linarith only [hu, FaceGap.score_drop _ hs' hu hB hac hA hC hsm (fun h => hc (some_mem_face.mpr h))]

/-- With small defining exchanges, a supercritical source displacement gives
a forbidden face. Neither the original coefficients `g w` nor the entries of
the reference row have to be bounded. -/
private theorem source_control (w : Segment P N) {I : Finset ℕ} (hIN : I ⊆ range N)
    {i j : ℕ} (hiI : i ∈ I) (hj : j < N) {s m E d : ℕ} (hs : P.card ≤ s) (hd : d ≤ m)
    (D : Columns (matrix w I) d) {G : ℝ} (hG : 1 ≤ G) (hL : sizeDist w i j ≤ G)
    (hg : ∀ k c, lh (D.g k c * row w j (D.b k) / row w j c) ≤ E*G) :
    ∀ p : P, |disp w i j p| ≤ (gapBase s m E : ℝ)^s * G := by
  classical
  let B : ℝ := gapBase s m E
  have hB := gapBase_ge s m E
  have hB₀ : 0 ≤ B := by dsimp [B]; positivity
  have hi := mem_range.mp (hIN hiI)
  have htot : |∑ p, disp w i j p| ≤ G := by
    rw [← log_x_sub_log_x w hi.le hj.le]
    unfold sizeDist at hL
    linarith only [hL, abs_nonneg (Real.log (w.x (i+1)) - Real.log (w.x (j+1)))]
  intro p
  by_contra! hbig
  obtain ⟨u, A, C, hu, ha, hc, hac, hA, hC, hsm⟩ := FaceGap.choose_face (disp w i j)
    (by simpa using hs) hB (zero_lt_one.trans_le hG) htot ⟨p, hbig⟩
  have hu₁ := hG.trans hu
  have hu₀ := zero_le_one.trans hu₁
  let F := face A C
  let Z := ratio w i j (some A)
  let v (c : Col P) := ratio w i j c / Z
  let a (k : Fin d) (c : Col P) := D.g k c * row w j (D.b k) / row w j c
  have hZ : Z ≠ 0 := div_ne_zero (row_pos w hi _).ne' (row_pos w hj _).ne'
  have hr (c) := (row_pos w hj c).ne'
  have he : ∀ c, v c = ∑ k, a k c * v (D.b k) :=
    (rescaled_iff D.b D.g (row w i) (row w j) hr hZ).2 (D.expand ⟨i, hiI⟩)
  obtain ⟨hface, hoff⟩ := face_bounds w hi hj hs hu₀ hB₀ (hL.trans hu) ha hac hA hC hsm
  have hcut := cut_expansion F D.b a v he (H := E*u) (V := s*u) (R := B*u-((s : ℝ)+1)*u)
    (by positivity) (by positivity)
    (fun k c => (hg k c).trans (mul_le_mul_of_nonneg_left hu (Nat.cast_nonneg E))) hface hoff
    (cut_gap_of_log (numerical_gap hd hu₁))
  let y (c : Col P) := if c ∈ F then row w i c else 0
  have hy (c) : y c / row w j c / Z = (if c ∈ F then v c else 0) := by
    by_cases h : c ∈ F <;> simp [y, h, v, ratio]
  have hex : ∀ c, y c = ∑ k, D.g k c * y (D.b k) := by
    apply (rescaled_iff D.b D.g y (row w j) hr hZ).1
    simpa only [hy] using hcut
  have hrow : matrix w I *ᵥ g w = 0 := by
    funext k
    simpa only [mulVec, dotProduct, matrix, Pi.zero_apply, mul_comm] using sum_g_row w (mem_range.mp (hIN k.property))
  have hz := annihilate_of_expansion D.b D.g y (g w) (matrix w I) D.fac D.ind hrow hex
  apply sum_face_ne_zero w i hc hac
  simpa [y, F, mul_ite, sum_ite_mem] using hz

/-- Use the source-only basis *again*, this time on the uncut normalized row:
the target has bounded rational height, not just bounded real size. -/
private theorem target_height_bound (w : Segment P N) {I : Finset ℕ} {i j : ℕ}
    (hiI : i ∈ I) (hj : j < N) {s d : ℕ} (hs : P.card ≤ s) (D : Columns (matrix w I) d)
    (hsource : ∀ k, D.b k ≠ none) {M H : ℝ} (hM : 0 ≤ M) (hdisp : ∀ p, |disp w i j p| ≤ M)
    (hg : ∀ k, lh (D.g k none * row w j (D.b k) / row w j none) ≤ H) :
    lh (ratio w i j none) ≤ d * (1+H+s*M) := by
  classical
  let a (k : Fin d) := D.g k none * row w j (D.b k) / row w j none
  have he : ratio w i j none = ∑ k, a k * ratio w i j (D.b k) := by
    simpa only [div_one] using
      ((rescaled_iff D.b D.g (row w i) (row w j) (fun c => (row_pos w hj c).ne') one_ne_zero).2
        (D.expand ⟨i, hiI⟩) none)
  have hm (k) : lh (ratio w i j (D.b k)) ≤ s*M := by
    cases hb : D.b k with
    | none => exact (hsource k hb).elim
    | some Q =>
      exact (lh_row_some_div_le w i j Q).trans
        (FaceGap.sum_le Q _ (by simpa using hs) hM (fun p _ => hdisp p))
  rw [he]
  refine (lh_sum_le univ _).trans ?_
  calc
    _ ≤ ∑ _k : Fin d, (1+H+s*M) := sum_le_sum fun k _ => by
      linarith only [lh_mul_le (a k) (ratio w i j (D.b k)), show lh (a k) ≤ H from hg k, hm k]
    _ = _ := by simp [mul_add]

/-- Uniform control at both endpoints when adjoining the edge loses no column
exchange equations. The source gap argument and the target height argument
use the same basis of the larger matrix, with a minor on the nearby rows. -/
theorem spanControl (s : ℕ) : SpanControl s := by
  classical
  let m := 2^s+1
  let E := exchangeConst s
  let U := (gapBase s m E)^s
  let T := m*(1+E+s*U)
  refine ⟨1+s*U+s*T, by omega, ?_⟩
  intro P N w hs j hj K hKN _ i hi h hh hnear hr
  let I := insert i K
  have hiI : i ∈ I := mem_insert_self ..
  have hKI : K ⊆ I := subset_insert ..
  have hIN : I ⊆ range N := insert_subset (mem_range.mpr hi) hKN
  let d := (matrix w I).rank
  have hd : d ≤ m := by
    refine (matrix w I).rank_le_card_width.trans ?_
    simp only [Col, Fintype.card_option, Fintype.card_finset, Fintype.card_coe]
    exact Nat.succ_le_succ (Nat.pow_le_pow_right (by decide) hs)
  obtain ⟨D, hsource⟩ := columns_source_exist (matrix w I)
    ⟨fun Q => g w (some Q), fun k => row_target_eq_sum w (mem_range.mp (hIN k.property))⟩
  let G := h + sizeDist w i j
  have hL₁ : 1 ≤ sizeDist w i j := by
    unfold sizeDist
    linarith [abs_nonneg (Real.log (w.x i) - Real.log (w.x j)),
      abs_nonneg (Real.log (w.x (i+1)) - Real.log (w.x (j+1)))]
  have hL : sizeDist w i j ≤ G := le_add_of_nonneg_left hh
  have hG := hL₁.trans hL
  have hG₀ := zero_le_one.trans hG
  have hg (k c) : lh (D.g k c * row w j (D.b k) / row w j c) ≤ E*G :=
    (lh_exchange_le w hs D hKI hKN hr hj hh hnear k c).trans
      (mul_le_mul_of_nonneg_left (by dsimp only [G]; linarith only [hL₁]) (Nat.cast_nonneg E))
  have hdisp : ∀ p : P, |disp w i j p| ≤ (U : ℝ)*G := by
    simpa only [U, Nat.cast_pow] using source_control w hIN hiI hj hs hd D hG hL hg
  have hs' : Fintype.card P ≤ s := by simpa using hs
  have hsrc := FaceGap.sum_le univ (fun p => |disp w i j p|) hs' (mul_nonneg (Nat.cast_nonneg U) hG₀)
    (fun p _ => hdisp p)
  have ht : lh (ratio w i j none) ≤ (T : ℝ)*G := calc
    _ ≤ (d : ℝ)*(1+E*G+s*((U : ℝ)*G)) :=
      target_height_bound w hiI hj hs D hsource (by positivity) hdisp (fun k => hg k none)
    _ ≤ (m : ℝ)*((1+E+s*(U : ℝ))*G) :=
      mul_le_mul (Nat.cast_le.mpr hd) (by nlinarith only [hG]) (by positivity) (by positivity)
    _ = _ := by simp only [T, Nat.cast_mul, Nat.cast_add, Nat.cast_one]; ring
  have htgt : (∑ p : P, |disp w (i+1) (j+1) p|) ≤ (s : ℝ)*((T : ℝ)*G) :=
    (sum_abs_disp_le_lh_x_div w hi hj).trans (mul_le_mul (Nat.cast_le.mpr hs) ht
      (lh_nonneg _) (Nat.cast_nonneg s))
  have hdist : dist w i j ≤ (s : ℝ)*(U*G) + (s : ℝ)*(T*G) :=
    max_le (le_add_of_le_of_nonneg hsrc (by positivity)) (le_add_of_nonneg_of_le (by positivity) htgt)
  change 1 + dist w i j ≤ ((1+s*U+s*T : ℕ) : ℝ)*G
  push_cast
  linarith only [hG, hdist]

end Aliquot.Loss.Pure
