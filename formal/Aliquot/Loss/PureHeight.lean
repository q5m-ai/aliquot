module

public import Aliquot.Loss.PureData
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Aliquot.Loss.UnitCount
import Mathlib.Data.Rat.BigOperators

/-! # Rational heights and displacements of monomial rows

The prime weights are natural logarithms. In particular a single prime-power
ratio contributes exactly its absolute displacement to logarithmic height.
Summing over the support bounds the height of a whole normalized entry, and
conversely the height bounds the displacement at each prime separately.
-/

@[expose] public section

namespace Aliquot.Loss.Pure

open Finset
open scoped Classical

private theorem height_pos (q : ℚ) : 0 < naiveHeight q :=
  q.den_pos.trans_le (le_max_right ..)

theorem lh_nonneg (q : ℚ) : 0 ≤ lh q := Real.log_nonneg (by exact_mod_cast height_pos q)

@[simp] theorem lh_zero : lh 0 = 0 := by simp [lh, naiveHeight]
@[simp] theorem lh_one : lh 1 = 0 := by simp [lh, naiveHeight]

@[simp] theorem lh_neg (q : ℚ) : lh (-q) = lh q := by simp [lh, naiveHeight]

@[simp] theorem lh_inv (q : ℚ) : lh q⁻¹ = lh q := by
  rcases eq_or_ne q 0 with rfl | h
  · simp
  · simp [lh, naiveHeight, Rat.den_inv_of_ne_zero h, Rat.num_inv, Int.natAbs_mul,
      Int.natAbs_sign, Rat.num_ne_zero.mpr h, max_comm]

theorem lh_mul_le (a b : ℚ) : lh (a*b) ≤ lh a + lh b := by
  unfold lh
  rw [← Real.log_mul (Nat.cast_ne_zero.mpr (height_pos a).ne') (Nat.cast_ne_zero.mpr (height_pos b).ne')]
  exact Real.log_le_log (Nat.cast_pos.mpr (height_pos _)) (by exact_mod_cast height_mul a b)

theorem lh_div_le (a b : ℚ) : lh (a / b) ≤ lh a + lh b := by
  simpa only [div_eq_mul_inv, lh_inv] using lh_mul_le a b⁻¹

theorem lh_prod_le {ι : Type*} (S : Finset ι) (f : ι → ℚ) :
    lh (∏ i ∈ S, f i) ≤ ∑ i ∈ S, lh (f i) := by
  induction S using Finset.induction_on with
  | empty => simp
  | insert i S hi ih =>
    rw [prod_insert hi, sum_insert hi]
    exact (lh_mul_le ..).trans (add_le_add_right ih _)

/-- Clearing two denominators gives a sum of two integer products. -/
private theorem height_add (a b : ℚ) : naiveHeight (a+b) ≤ 2 * (naiveHeight a * naiveHeight b) := by
  have h₁ := Nat.mul_le_mul (le_max_left a.num.natAbs a.den) (le_max_right b.num.natAbs b.den)
  have h₂ := Nat.mul_le_mul (le_max_left b.num.natAbs b.den) (le_max_right a.num.natAbs a.den)
  have h₃ := Nat.mul_le_mul (le_max_right a.num.natAbs a.den) (le_max_right b.num.natAbs b.den)
  unfold naiveHeight
  apply max_le
  · rw [Rat.num_add]
    refine (Int.natAbs_ediv_le_natAbs ..).trans ((Int.natAbs_add_le ..).trans ?_)
    simp only [Int.natAbs_mul, Int.natAbs_natCast]
    rw [Nat.mul_comm (max b.num.natAbs b.den)] at h₂
    omega
  · rw [Rat.den_add]
    exact (Nat.div_le_self ..).trans (h₃.trans (by omega))

theorem lh_add_le (a b : ℚ) : lh (a+b) ≤ 1 + lh a + lh b := by
  have h := Real.log_le_log (Nat.cast_pos.mpr (height_pos (a+b)) : (0:ℝ) < _)
    (Nat.cast_le (α := ℝ).mpr (height_add a b))
  simp only [Nat.cast_mul, Nat.cast_ofNat, Real.log_mul (by norm_num : (2:ℝ) ≠ 0)
    (mul_ne_zero (Nat.cast_ne_zero.mpr (height_pos a).ne') (Nat.cast_ne_zero.mpr (height_pos b).ne')),
    Real.log_mul (Nat.cast_ne_zero.mpr (height_pos a).ne') (Nat.cast_ne_zero.mpr (height_pos b).ne')] at h
  unfold lh
  linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 2)]

theorem lh_sum_le {ι : Type*} (S : Finset ι) (f : ι → ℚ) :
    lh (∑ i ∈ S, f i) ≤ ∑ i ∈ S, (1 + lh (f i)) := by
  induction S using Finset.induction_on with
  | empty => simp
  | insert i S hi ih =>
    rw [sum_insert hi, sum_insert hi]
    exact (lh_add_le ..).trans (add_le_add_right ih _)

/-- The archimedean absolute value is bounded by multiplicative height. -/
theorem abs_le_exp_lh (q : ℚ) : |(q : ℝ)| ≤ Real.exp (lh q) := by
  rw [lh, Real.exp_log (Nat.cast_pos.mpr (height_pos q)), Rat.cast_def, abs_div,
    abs_of_nonneg (Nat.cast_nonneg q.den : (0:ℝ) ≤ _), ← Int.cast_abs, ← Nat.cast_natAbs]
  refine (div_le_self (Nat.cast_nonneg _) (by exact_mod_cast q.den_pos)).trans ?_
  exact_mod_cast (le_max_left q.num.natAbs q.den)

/-- Liouville's elementary lower bound, by applying the upper bound to the reciprocal. -/
theorem exp_neg_lh_le_abs {q : ℚ} (hq : q ≠ 0) : Real.exp (-lh q) ≤ |(q : ℝ)| := by
  have h := abs_le_exp_lh q⁻¹
  rw [lh_inv, Rat.cast_inv, abs_inv] at h
  rw [Real.exp_neg]
  simpa only [inv_inv] using (inv_le_inv₀ (Real.exp_pos _) (inv_pos.mpr
    (abs_pos.mpr (Rat.cast_ne_zero.mpr hq)))).mpr h

/-- The local logarithmic absolute valuation is bounded by global logarithmic height.
This includes the junk value at zero. -/
theorem abs_padicValRat_mul_log_le_lh {p : ℕ} (hp : p.Prime) (q : ℚ) :
    |(padicValRat p q : ℝ) * Real.log (p : ℝ)| ≤ lh q := by
  rcases eq_or_ne q 0 with rfl | hq
  · simp
  have bound {n : ℕ} (hn : 0 < n) (h : n ≤ naiveHeight q) :
      (multiplicity p n : ℝ) * Real.log (p : ℝ) ≤ lh q := by
    rw [← Real.log_pow, ← Nat.cast_pow]
    exact Real.log_le_log (Nat.cast_pos.mpr (pow_pos hp.pos _))
      (Nat.cast_le.mpr ((Nat.le_of_dvd hn (pow_multiplicity_dvd p n)).trans h))
  have hn := bound (Int.natAbs_pos.mpr (Rat.num_ne_zero.mpr hq)) (le_max_left ..)
  have hd := bound q.den_pos (le_max_right ..)
  have hlog := Real.log_nonneg (by exact_mod_cast hp.one_le : 1 ≤ (p : ℝ))
  rw [padicValRat, padicValInt, Int.cast_sub, Int.cast_natCast, Int.cast_natCast, sub_mul, abs_le]
  constructor <;> linarith [mul_nonneg (Nat.cast_nonneg (multiplicity p q.num.natAbs) : (0:ℝ) ≤ _) hlog,
    mul_nonneg (Nat.cast_nonneg (multiplicity p q.den) : (0:ℝ) ≤ _) hlog]

/-! ### Entries of a segment -/

variable {P : Finset ℕ} {N : ℕ}

private theorem lh_natCast_of_pos {n : ℕ} (hn : 0 < n) : lh (n : ℚ) = Real.log (n : ℝ) := by
  simp only [lh, naiveHeight, Rat.num_natCast, Int.natAbs_natCast, Rat.den_natCast,
    max_eq_left (show 1 ≤ n from hn)]

private theorem lh_natCast_zpow {p : ℕ} (hp : 0 < p) (z : ℤ) :
    lh ((p : ℚ) ^ z) = |(z : ℝ) * Real.log (p : ℝ)| := by
  have hlog := Real.log_nonneg (by exact_mod_cast hp : 1 ≤ (p : ℝ))
  have h (n : ℕ) : lh ((p : ℚ) ^ n) = (n : ℝ) * Real.log (p : ℝ) := by
    rw [← Nat.cast_pow, lh_natCast_of_pos (pow_pos hp _), Nat.cast_pow, Real.log_pow]
  cases z with
  | ofNat n =>
    simp only [Int.ofNat_eq_natCast, zpow_natCast, Int.cast_natCast, h,
      abs_of_nonneg (mul_nonneg (Nat.cast_nonneg n) hlog)]
  | negSucc n =>
    rw [zpow_negSucc, lh_inv, h, Int.cast_negSucc, neg_mul, abs_neg,
      abs_of_nonneg (mul_nonneg (by positivity) hlog), Nat.cast_add_one]

private theorem x_prod (w : Segment P N) {i : ℕ} (hi : i ≤ N) :
    (w.x i : ℚ) = ∏ p : P, (powerAt (w.x i) p : ℚ) := by
  have hx := w.supp i hi
  have he := (Nat.prod_primeFactors_pow_factorization hx.1.ne').trans
    (prod_subset hx.2 fun p _ hp => by simp [(w.x i).factorization.notMem_support_iff.mp hp])
  rw [prod_coe_sort P (fun p => (powerAt (w.x i) p : ℚ)), ← Nat.cast_prod]
  exact_mod_cast he

private theorem powerAt_pos (w : Segment P N) (i : ℕ) (p : P) : 0 < powerAt (w.x i) p :=
  pow_pos (w.prime _ p.2).pos _

theorem row_pos (w : Segment P N) {i : ℕ} (hi : i < N) (c : Col P) : 0 < row w i c := by
  cases c with
  | none => exact Nat.cast_pos.mpr (w.supp _ hi).1
  | some Q => exact prod_pos fun p _ => Nat.cast_pos.mpr (powerAt_pos w i p)

theorem row_div_pos (w : Segment P N) {i j : ℕ} (hi : i < N) (hj : j < N) (c : Col P) :
    0 < row w i c / row w j c := div_pos (row_pos w hi c) (row_pos w hj c)

private theorem powerAt_div_zpow (w : Segment P N) (i j : ℕ) (p : P) :
    (powerAt (w.x i) p : ℚ) / powerAt (w.x j) p = (p.val : ℚ) ^
      ((w.x i).factorization p - ((w.x j).factorization p : ℤ)) := by
  rw [zpow_sub₀ (Nat.cast_ne_zero.mpr (w.prime _ p.2).ne_zero), zpow_natCast, zpow_natCast]
  simp [powerAt]

/-- Exact height of one normalized prime-power coordinate. -/
theorem lh_powerAt_div (w : Segment P N) (i j : ℕ) (p : P) :
    lh ((powerAt (w.x i) p : ℚ) / powerAt (w.x j) p) = |disp w i j p| := by
  rw [powerAt_div_zpow, lh_natCast_zpow (w.prime _ p.2).pos]
  simp [disp]

private theorem log_powerAt_div (w : Segment P N) (i j : ℕ) (p : P) :
    Real.log (((powerAt (w.x i) p : ℚ) / powerAt (w.x j) p : ℚ) : ℝ) = disp w i j p := by
  rw [powerAt_div_zpow, Rat.cast_zpow, Real.log_zpow]
  simp [disp]

/-- The logarithm of a source entry is additive over its prime labels. -/
theorem log_row_some_div (w : Segment P N) (i j : ℕ) (Q : Finset P) :
    Real.log ((row w i (some Q) / row w j (some Q) : ℚ) : ℝ) = ∑ p ∈ Q, disp w i j p := by
  simp only [row, ← prod_div_distrib, Rat.cast_prod]
  rw [Real.log_prod]
  · exact sum_congr rfl fun p _ => log_powerAt_div w i j p
  · exact fun p _ => Rat.cast_ne_zero.mpr (div_ne_zero (Nat.cast_ne_zero.mpr (powerAt_pos w i p).ne')
      (Nat.cast_ne_zero.mpr (powerAt_pos w j p).ne'))

theorem lh_row_some_div_le (w : Segment P N) (i j : ℕ) (Q : Finset P) :
    lh (row w i (some Q) / row w j (some Q)) ≤ ∑ p ∈ Q, |disp w i j p| := by
  simp only [row, ← prod_div_distrib]
  exact (lh_prod_le ..).trans_eq (sum_congr rfl fun p _ => lh_powerAt_div w i j p)

private theorem x_eq_full (w : Segment P N) {i : ℕ} (hi : i ≤ N) :
    (w.x i : ℚ) = row w i (some univ) := x_prod w hi

theorem log_x_sub_log_x (w : Segment P N) {i j : ℕ} (hi : i ≤ N) (hj : j ≤ N) :
    Real.log (w.x i) - Real.log (w.x j) = ∑ p : P, disp w i j p := by
  have h := log_row_some_div w i j univ
  rw [← x_eq_full w hi, ← x_eq_full w hj, Rat.cast_div, Rat.cast_natCast, Rat.cast_natCast,
    Real.log_div (Nat.cast_ne_zero.mpr (w.supp i hi).1.ne') (Nat.cast_ne_zero.mpr (w.supp j hj).1.ne')] at h
  exact h

/-- Both types of columns have logarithmic height at most the radius itself. -/
theorem lh_row_div_le_dist (w : Segment P N) {i j : ℕ} (hi : i < N) (hj : j < N) (c : Col P) :
    lh (row w i c / row w j c) ≤ dist w i j := by
  cases c with
  | none =>
    change lh ((w.x (i+1) : ℚ) / w.x (j+1)) ≤ _
    rw [x_eq_full w hi, x_eq_full w hj]
    exact (lh_row_some_div_le ..).trans (le_max_right ..)
  | some Q =>
    exact (lh_row_some_div_le w i j Q).trans ((sum_le_sum_of_subset_of_nonneg (subset_univ Q)
      (fun _ _ _ => abs_nonneg _)).trans (le_max_left ..))

/-- In the other direction every local displacement is bounded by the height of the ratio. -/
theorem abs_disp_le_lh_x_div (w : Segment P N) {i j : ℕ} (hi : i ≤ N) (hj : j ≤ N) (p : P) :
    |disp w i j p| ≤ lh ((w.x i : ℚ) / w.x j) := by
  have hp := w.prime _ p.2
  let _ : Fact p.val.Prime := ⟨hp⟩
  have h := abs_padicValRat_mul_log_le_lh hp ((w.x i : ℚ) / w.x j)
  simpa only [padicValRat.div (Nat.cast_ne_zero.mpr (w.supp i hi).1.ne')
      (Nat.cast_ne_zero.mpr (w.supp j hj).1.ne'), padicValRat.of_nat, Int.cast_sub, Int.cast_natCast,
      disp, Nat.factorization_def _ hp] using h

theorem sum_abs_disp_le_lh_x_div (w : Segment P N) {i j : ℕ} (hi : i ≤ N) (hj : j ≤ N) :
    (∑ p : P, |disp w i j p|) ≤ (P.card : ℝ) * lh ((w.x i : ℚ) / w.x j) := by
  simpa using sum_le_card_nsmul univ _ _ (fun p _ => abs_disp_le_lh_x_div w hi hj p)

end Aliquot.Loss.Pure
