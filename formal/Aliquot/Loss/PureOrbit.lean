module

public import Aliquot.Loss.PureData
public import Aliquot.Loss.DensityData

/-! # A constant outside part gives a segment of a single rational recurrence -/

public section

namespace Aliquot.Loss.Pure

open Finset
open scoped ArithmeticFunction.sigma Classical

/-- Cancel the *same* outside cofactor on a run. The recurrence for the supported
part has a single coefficient `σ(b)/b`, including when the part is one. -/
theorem segment_of_run {P : Finset ℕ} {N : ℕ} (hP : ∀ p ∈ P, Nat.Prime p)
    {n : ℕ → ℕ} (hs : ∀ i, n (i+1) = step (n i)) (hpos : ∀ i, 0 < n i)
    (hinj : Function.Injective n) (i : ℕ)
    (h : ∀ j < N, outsidePart P (n (i+j)) = outsidePart P (n (i+(j+1)))) :
    Nonempty (Segment P N) := by
  let x (j : ℕ) := part (· ∈ P) (n (i+j))
  let b := outsidePart P (n i)
  have hb : 0 < b := part_pos _ (hpos i)
  have fixed (j : ℕ) (hj : j ≤ N) : outsidePart P (n (i+j)) = b := by
    induction j with
    | zero => rfl
    | succ j ih => exact (h j (by omega)).symm.trans (ih (by omega))
  have term (j : ℕ) (hj : j ≤ N) : n (i+j) = b * x j := by
    rw [← fixed j hj]; exact (parts_mul (· ∈ P) (hpos _)).symm
  have σeq (j : ℕ) (hj : j < N) : b * x (j+1) + b * x j = σ 1 b * σ 1 (x j) := by
    have hc : b.Coprime (x j) := fixed j hj.le ▸ parts_coprime P (hpos (i+j))
    rw [← ArithmeticFunction.isMultiplicative_sigma.map_mul_of_coprime hc, ← term j hj.le,
      ← term (j+1) hj, ArithmeticFunction.sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]
    exact congrArg (· + n (i+j)) (hs (i+j))
  refine ⟨{ x := x, A := (σ 1 b : ℕ) / (b : ℚ), one_le := ?_, prime := hP,
            supp := fun j _ => part_supported P (hpos (i+j)), inj := ?_, next := ?_ }⟩
  · apply (le_div_iff₀ (Nat.cast_pos.mpr hb)).mpr
    rw [one_mul]; exact_mod_cast (show b ≤ σ 1 b by
      rw [ArithmeticFunction.sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]; omega)
  · intro j hj k hk he
    exact Nat.add_left_cancel (hinj ((term j (mem_range_succ_iff.mp hj)).trans
      ((congrArg (b * ·) he).trans (term k (mem_range_succ_iff.mp hk)).symm)))
  · intro j hj
    have eqQ : (b : ℚ) * x (j+1) + b * x j = ((σ 1 b : ℕ) : ℚ) * (σ 1 (x j) : ℕ) := by
      exact_mod_cast σeq j hj
    field_simp [(Nat.cast_ne_zero.mpr hb.ne' : (b : ℚ) ≠ 0)]
    linarith

/-- Uniform bounds on these finite segments give the local orbit input to the
density estimate; no cycle or divergence assumption enters the segment count. -/
theorem uniformRun_of_segmentBound (s R : ℕ)
    (bound : ∀ {P : Finset ℕ} {N : ℕ} (_ : Segment P N), P.card ≤ s → N ≤ R) :
    UniformRun s (R+1) := by
  intro n hs hpos hinj P hcard hP i
  by_contra! h
  obtain ⟨w⟩ := segment_of_run (N := R+1) hP hs hpos hinj i fun j hj =>
    h (i+j) (by omega) (Nat.add_lt_add_left hj i)
  exact (Nat.lt_succ_self R).not_ge (bound w hcard)

end Aliquot.Loss.Pure
