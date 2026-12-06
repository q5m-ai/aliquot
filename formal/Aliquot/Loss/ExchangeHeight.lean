module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Rat.Lemmas
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-! # Height of a rational column-exchange coefficient

Clear the denominators of an entire augmented row at once. This gives the *same*
row factors for the basis minor and the exchanged minor, so their ratio is a
ratio of bounded integers. No size or height bound on either rational determinant
is needed.
-/

@[expose] public section

namespace Aliquot.Loss

open Finset Matrix

/-- Naive multiplicative height, using the reduced numerator and positive denominator. -/
def naiveHeight (x : ℚ) : ℕ := max x.num.natAbs x.den

/-- Reducing a fraction cannot increase the larger of its two absolute values. -/
private theorem naiveHeight_int_div_le (a b : ℤ) (hb : b ≠ 0) :
    naiveHeight ((a : ℚ) / b) ≤ max a.natAbs b.natAbs := by
  rw [← Rat.divInt_eq_div, naiveHeight]
  apply max_le_max
  · by_cases ha : a = 0
    · simp [ha]
    · exact Nat.le_of_dvd (Int.natAbs_pos.mpr ha) (Int.natAbs_dvd_natAbs.mpr (Rat.num_dvd a hb))
  · simpa using Nat.le_of_dvd (Int.natAbs_pos.mpr hb) (Int.natAbs_dvd_natAbs.mpr (Rat.den_dvd a b))

/-- Multiplying an entry by all the row denominators leaves its numerator times
just the *other* denominators: there are still only `card ι` factors to bound. -/
private theorem clear_entry {ι : Type*} [Fintype ι] [DecidableEq ι] {B : ℕ}
    (r : ι → ℚ) (hr : ∀ k, naiveHeight (r k) ≤ B) (j : ι) :
    ∃ z : ℤ, (z : ℚ) = (∏ k, ((r k).den : ℚ)) * r j ∧ z.natAbs ≤ B ^ Fintype.card ι := by
  let t := ∏ k ∈ univ.erase j, (r k).den
  refine ⟨(t : ℤ) * (r j).num, ?_, ?_⟩
  · rw [← prod_erase_mul univ (fun k => ((r k).den : ℚ)) (mem_univ j), mul_assoc,
      Rat.den_mul_eq_num, Int.cast_mul, Int.cast_natCast, Nat.cast_prod]
  · rw [Int.natAbs_mul, Int.natAbs_natCast]
    calc
      t * (r j).num.natAbs ≤ B ^ (univ.erase j).card * B := Nat.mul_le_mul
        (prod_le_pow_card _ _ _ fun k _ => (max_le_iff.mp (hr k)).2) (max_le_iff.mp (hr j)).1
      _ = B ^ Fintype.card ι := by rw [← pow_succ, card_erase_add_one (mem_univ j), card_univ]

/-- The Leibniz expansion has `d!` terms, each a signed product of `d` entries. -/
private theorem natAbs_det_le {d H : ℕ} (M : Matrix (Fin d) (Fin d) ℤ)
    (hM : ∀ i j, (M i j).natAbs ≤ H) : M.det.natAbs ≤ d.factorial * H ^ d := by
  rw [det_apply']
  refine (Int.natAbs_sum_le _ _).trans ?_
  calc
    _ ≤ ∑ _σ : Equiv.Perm (Fin d), H ^ d := by
      apply sum_le_sum
      intro σ _
      simpa [Int.natAbs_mul] using
        prod_le_pow_card univ (fun i => (M (σ i) i).natAbs) H (fun i _ => hM _ _)
    _ = _ := by simp [Fintype.card_perm]

/-- The determinant after clearing the rows is an integer, with the bound for
an integer matrix. The factor relating it to the original minor depends only on `s`. -/
private theorem cleared_minor {d H : ℕ} (A : Matrix (Fin d) (Fin d) ℚ) (s : Fin d → ℚ)
    (h : ∀ i j, ∃ z : ℤ, (z : ℚ) = s i * A i j ∧ z.natAbs ≤ H) :
    ∃ m : ℤ, (m : ℚ) = (∏ i, s i) * A.det ∧ m.natAbs ≤ d.factorial * H ^ d := by
  choose z hz hbound using h
  refine ⟨(Matrix.of z).det, ?_, natAbs_det_le (Matrix.of z) hbound⟩
  rw [Int.cast_det, ← det_mul_column]
  exact congrArg det (Matrix.ext hz)

/-- For a nonsingular normalized basis `A` and an extra column `q = A c`,
entry heights at most `B` bound the height of every exchange coefficient. -/
theorem naiveHeight_coeff_le {d B : ℕ} (A : Matrix (Fin d) (Fin d) ℚ) (q c : Fin d → ℚ)
    (hdet : A.det ≠ 0) (hlin : ∀ i, q i = ∑ k, c k * A i k)
    (hA : ∀ i k, naiveHeight (A i k) ≤ B) (hq : ∀ i, naiveHeight (q i) ≤ B) (j : Fin d) :
    naiveHeight (c j) ≤ d.factorial * B ^ (d * (d + 1)) := by
  let row (i : Fin d) (k : Option (Fin d)) := k.elim (q i) (A i)
  let s (i : Fin d) := ∏ k, ((row i k).den : ℚ)
  have hs : (∏ i, s i) ≠ 0 := prod_ne_zero_iff.mpr fun i _ =>
    prod_ne_zero_iff.mpr fun k _ => Nat.cast_ne_zero.mpr (row i k).den_ne_zero
  have hr (i k) : naiveHeight (row i k) ≤ B := by cases k with
    | none => exact hq i
    | some k => exact hA i k
  have hz (i k) : ∃ z : ℤ, (z : ℚ) = s i * row i k ∧ z.natAbs ≤ B ^ (d + 1) := by
    simpa only [Fintype.card_option, Fintype.card_fin] using clear_entry (row i) (hr i) k
  obtain ⟨a, ha, hba⟩ := cleared_minor A s (fun i k => hz i (some k))
  obtain ⟨b, hb, hbb⟩ := cleared_minor (A.updateCol j q) s (H := B ^ (d + 1)) (by
    intro i k
    by_cases h : k = j
    · subst k; rw [updateCol_self]; exact hz i none
    · rw [updateCol_ne h]; exact hz i (some k))
  -- Cramer's rule: exchange column `j`, then cancel the common row factors.
  have hex : (A.updateCol j q).det = c j * A.det := by
    rw [show q = (fun i => ∑ k, c k * A i k) from funext hlin]
    exact det_updateCol_sum A j c
  have ha₀ : (a : ℚ) ≠ 0 := ha ▸ mul_ne_zero hs hdet
  have hc : c j = (b : ℚ) / a := (eq_div_iff ha₀).mpr (by rw [ha, hb, hex, mul_left_comm])
  rw [hc]
  refine (naiveHeight_int_div_le b a (Int.cast_ne_zero.mp ha₀)).trans ?_
  simpa only [← pow_mul, Nat.mul_comm (d + 1) d] using max_le hbb hba

/-- If `q` is a combination with coefficients `γ` *before* dividing the columns
by their nonzero reference entries, the bounded coefficients are `γ j * w j / wExtra`.
Only the normalized entries are assumed to have bounded height. -/
theorem naiveHeight_exchange_le {d B : ℕ} (A : Matrix (Fin d) (Fin d) ℚ)
    (q γ w : Fin d → ℚ) (wExtra : ℚ) (hw : ∀ j, w j ≠ 0) (hExtra : wExtra ≠ 0)
    (hdet : A.det ≠ 0) (hlin : ∀ i, q i = ∑ k, γ k * A i k)
    (hA : ∀ i k, naiveHeight (A i k / w k) ≤ B) (hq : ∀ i, naiveHeight (q i / wExtra) ≤ B)
    (j : Fin d) : naiveHeight (γ j * w j / wExtra) ≤ d.factorial * B ^ (d * (d + 1)) := by
  let N := Matrix.of fun i k => A i k / w k
  apply naiveHeight_coeff_le N (fun i => q i / wExtra) (fun k => γ k * w k / wExtra) _ _ hA hq j
  · have hN : N = Matrix.of fun i k => (w k)⁻¹ * A i k := by ext; simp [N, div_eq_mul_inv, mul_comm]
    rw [hN, det_mul_row]
    exact mul_ne_zero (prod_ne_zero_iff.mpr fun k _ => inv_ne_zero (hw k)) hdet
  · intro i
    apply (div_eq_iff hExtra).2
    rw [hlin i, Finset.sum_mul]
    refine sum_congr rfl (fun k _ => ?_)
    dsimp [N]
    rw [mul_right_comm (_ / wExtra) _ wExtra, div_mul_cancel₀ _ hExtra, mul_assoc,
      mul_div_cancel₀ _ (hw k)]

end Aliquot.Loss
