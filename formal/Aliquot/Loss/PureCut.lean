module

public import Aliquot.Loss.PureData
import Aliquot.Loss.PureHeight
import Mathlib.Algebra.BigOperators.Option
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! # Cutting a low-height rational sum along an archimedean gap

Normalizing a row by its dominant monomial gives small *rational heights* on
one face and small *real absolute values* off the face. If the quantities are
separated, every small-height defining equation still holds on the cut row.
-/

public section

namespace Aliquot.Loss.Pure

open Finset
open scoped Classical

private theorem cut_zero {ι : Type*} [Fintype ι] (f : ι → ℚ) (S : Finset ι)
    (hz : ∑ i, f i = 0) {A E : ℝ} (hA : 0 ≤ A) (hE : 0 ≤ E)
    (hlower : ∀ (s : Finset ι), (∀ i ∈ s, lh (f i) ≤ A) → ∑ i ∈ s, f i ≠ 0 →
      Real.exp (-(s.card : ℝ)*(1+A)) ≤ |((∑ i ∈ s, f i : ℚ) : ℝ)|)
    (hS : ∀ i ∈ S, lh (f i) ≤ A) (hSc : ∀ i ∉ S, |((f i : ℚ) : ℝ)| ≤ E)
    (hgap : (Fintype.card ι : ℝ)*E < Real.exp (-(Fintype.card ι : ℝ)*(1+A))) :
    ∑ i ∈ S, f i = 0 := by
  classical
  by_contra h
  have hn : ∑ i ∈ S, f i = -(∑ i ∈ Sᶜ, f i) := eq_neg_of_add_eq_zero_left <|
    (sum_add_sum_compl S f).trans hz
  have small : |((∑ i ∈ S, f i : ℚ) : ℝ)| ≤ (Fintype.card ι : ℝ)*E := calc
    |((∑ i ∈ S, f i : ℚ) : ℝ)| = |∑ i ∈ Sᶜ, ((f i : ℚ) : ℝ)| := by rw [hn]; push_cast; rw [abs_neg]
    _ ≤ ∑ i ∈ Sᶜ, |((f i : ℚ) : ℝ)| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ _i ∈ Sᶜ, E := sum_le_sum fun i hi => hSc i (mem_compl.mp hi)
    _ ≤ (Fintype.card ι : ℝ)*E := by
      have hc : (Sᶜ.card : ℝ) ≤ Fintype.card ι := by exact_mod_cast Sᶜ.card_le_univ
      simpa using mul_le_mul_of_nonneg_right hc hE
  have hcard : (S.card : ℝ) ≤ Fintype.card ι := by exact_mod_cast S.card_le_univ
  have hl := hlower S hS h
  exact (not_lt_of_ge <| (Real.exp_le_exp.mpr (by nlinarith [mul_nonneg (sub_nonneg.mpr hcard) hA])).trans
    (hl.trans small)) hgap

/-- A convenient sufficient version of the numerical separation condition. -/
theorem cut_gap_of_log {d : ℕ} {H V R : ℝ}
    (h : Real.log ((d+1:ℕ):ℝ) + H + ((d+1:ℕ):ℝ)*(1+H+V) < R) :
    ((d+1:ℕ):ℝ) * Real.exp (H-R) < Real.exp (-((d+1:ℕ):ℝ)*(1+H+V)) := by
  have hpos : 0 < ((d+1:ℕ) : ℝ) := by positivity
  conv_lhs => lhs; rw [← Real.exp_log hpos]
  rw [← Real.exp_add, Real.exp_lt_exp]; linarith

/-- Every normalized column-exchange equation still holds after truncation. -/
theorem cut_expansion {α : Type*} [DecidableEq α] (F : Finset α) {d : ℕ}
    (b : Fin d → α) (g : Fin d → α → ℚ) (z : α → ℚ) (he : ∀ c, z c = ∑ k, g k c * z (b k))
    {H V R : ℝ} (hH : 0 ≤ H) (hV : 0 ≤ V) (hg : ∀ k c, lh (g k c) ≤ H)
    (hm : ∀ c ∈ F, lh (z c) ≤ V) (hsmall : ∀ c ∉ F, |((z c : ℚ) : ℝ)| ≤ Real.exp (-R))
    (hgap : ((d+1:ℕ):ℝ)*Real.exp (H-R) < Real.exp (-((d+1:ℕ):ℝ)*(1+H+V))) :
    ∀ c, (if c ∈ F then z c else 0) = ∑ k, g k c * (if b k ∈ F then z (b k) else 0) := by
  classical
  intro c
  let f : Option (Fin d) → ℚ := Option.elim' (-z c) (fun k => g k c * z (b k))
  let src : Option (Fin d) → α := Option.elim' c b
  let S := univ.filter fun k => src k ∈ F
  have hz : ∑ k, f k = 0 := by simp only [Fintype.sum_option, f, Option.elim']; linarith [he c]
  have hcut := cut_zero f S hz (A := H+V) (E := Real.exp (H-R)) (by positivity) (Real.exp_pos _).le
  have hlower (s : Finset (Option (Fin d))) (ha : ∀ i ∈ s, lh (f i) ≤ H+V) (hn : ∑ i ∈ s, f i ≠ 0) :
      Real.exp (-(s.card:ℝ)*(1+(H+V))) ≤ |((∑ i ∈ s, f i : ℚ) : ℝ)| := by
    apply le_trans _ (exp_neg_lh_le_abs hn)
    apply Real.exp_le_exp.mpr
    have ht := (lh_sum_le s f).trans <| sum_le_sum (s := s) (g := fun _ => 1+(H+V)) fun i hi =>
      add_le_add_right (ha i hi) _
    simp only [sum_const, nsmul_eq_mul] at ht
    linarith
  have hm' (k) (hk : k ∈ S) : lh (f k) ≤ H+V := by
    have hmem : src k ∈ F := (mem_filter.mp hk).2
    cases k with
    | none => simpa [f, lh_neg] using (show lh (z c) ≤ H+V by linarith [hm c hmem])
    | some k => exact (lh_mul_le _ _).trans (add_le_add (hg k c) (hm _ hmem))
  have hsmall' (k) (hk : k ∉ S) : |((f k : ℚ) : ℝ)| ≤ Real.exp (H-R) := by
    have hn : src k ∉ F := fun h => hk <| mem_filter.mpr ⟨mem_univ _,h⟩
    cases k with
    | none => simpa [f] using (hsmall c hn).trans (Real.exp_le_exp.mpr (by linarith : -R ≤ H-R))
    | some k =>
      simp only [f, Option.elim', Rat.cast_mul, abs_mul]
      calc
        _ ≤ Real.exp H * Real.exp (-R) := mul_le_mul ((abs_le_exp_lh _).trans (Real.exp_le_exp.mpr (hg k c)))
          (hsmall (b k) hn) (abs_nonneg _) (Real.exp_pos _).le
        _ = _ := by rw [← Real.exp_add]; rfl
  have hf := hcut hlower hm' hsmall' (by simpa [add_assoc, Fintype.card_option] using hgap)
  change (∑ k ∈ univ.filter (fun k => src k ∈ F), f k) = 0 at hf
  rw [sum_filter, Fintype.sum_option] at hf
  simp only [src, f, Option.elim'] at hf
  simp only [mul_ite, mul_zero]
  by_cases hc : c ∈ F <;> simp only [hc, ite_true, ite_false] at hf ⊢ <;> linarith

end Aliquot.Loss.Pure
