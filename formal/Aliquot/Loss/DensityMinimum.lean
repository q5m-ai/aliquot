module

public import Aliquot.Loss.DensityData
public import Mathlib.Order.LiminfLimsup
public import Mathlib.Basic.ENNReal.Real
import Mathlib.Data.Nat.PrimeFin
import Mathlib.Order.Lattice.Nat

/-! # The minimum over exactly `s` retrospectively chosen primes

The prefix minimum is attained in `ℕ`, even though there are infinitely many
eligible sets. Use the extended nonnegative reals for its limiting density, so
an unbounded lower limit does not require an artificial upper-bound hypothesis.
-/

@[expose] public section

namespace Aliquot.Loss

open Filter

/-- Minimize the lost-copy count *after* fixing the prefix, over sets of exactly
`s` primes. -/
noncomputable def minLostCopies (n : ℕ → ℕ) (T s : ℕ) : ℕ :=
  sInf { v | ∃ S : Finset ℕ, S.card = s ∧ (∀ p ∈ S, Nat.Prime p) ∧ lostCopies n T S = v }

theorem minLostCopies_attained (n : ℕ → ℕ) (T s : ℕ) :
    ∃ S : Finset ℕ, S.card = s ∧ (∀ p ∈ S, Nat.Prime p) ∧ lostCopies n T S = minLostCopies n T s := by
  apply Nat.sInf_mem (s := {v | ∃ S : Finset ℕ, S.card = s ∧ (∀ p ∈ S, Nat.Prime p) ∧ lostCopies n T S = v})
  obtain ⟨S, hP, hs⟩ := Nat.infinite_setOfPred_prime.exists_subset_card_eq s
  exact ⟨lostCopies n T S, S, hs, fun _ hp => hP hp, rfl⟩

theorem minLostCopies_le (n : ℕ → ℕ) (T : ℕ) {s : ℕ} {S : Finset ℕ}
    (hs : S.card = s) (hP : ∀ p ∈ S, Nat.Prime p) : minLostCopies n T s ≤ lostCopies n T S :=
  Nat.sInf_le ⟨S, hs, hP, rfl⟩

/-- Passage from the uniform eventual prefix estimate to the literal lower
limit of the minimum. The omitted set can change for every `T`. -/
theorem le_liminf_minLostCopies {n : ℕ → ℕ} {c : ℝ} {s T₀ : ℕ}
    (h : ∀ T ≥ T₀, ∀ S : Finset ℕ, S.card ≤ s → (∀ p ∈ S, Nat.Prime p) → c*T ≤ lostCopies n T S) :
    ENNReal.ofReal c ≤ liminf (fun T : ℕ => ENNReal.ofReal ((minLostCopies n T s : ℝ) / T)) atTop := by
  apply le_liminf_of_le (by isBoundedDefault)
  apply eventually_atTop.mpr
  refine ⟨max T₀ 1, ?_⟩
  intro T hT
  have hT₀ := (le_max_left T₀ 1).trans hT
  have h₁ := (le_max_right T₀ 1).trans hT
  obtain ⟨S, hs, hP, hmin⟩ := minLostCopies_attained n T s
  apply ENNReal.ofReal_le_ofReal
  exact (le_div_iff₀ (by exact_mod_cast h₁ : 0 < (T : ℝ))).mpr (hmin ▸ h T hT₀ S hs.le hP)

end Aliquot.Loss
