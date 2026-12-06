module

public import Aliquot.Loss.UniformUnits
public import Aliquot.Loss.DensitySingle
public import Aliquot.Loss.DensityPrefix
public import Aliquot.Loss.DensityCheap
public import Aliquot.Loss.DensityLimit
import Aliquot.Loss.LocalCount

/-! # Positive lower density of prime-exponent losses after retrospective omission -/

public section

namespace Aliquot

open Loss

/-- The only remaining input to the general retrospective estimate is that a
block of `r` steps cannot change primes exclusively in a set of size at most
`s`. The counting, survival and prefix estimates are discharged internally.
The cutoff precedes the choice of omitted primes. -/
theorem retrospective_loss_density_of_uniform_run (s r : ℕ) (hr : 0 < r) (run : UniformRun s r)
    {n : ℕ → ℕ} (hstep : ∀ i, n (i+1) = step (n i)) (hpos : ∀ i, 0 < n i)
    (hinj : Function.Injective n) :
    ∃ T₀ : ℕ, ∀ T ≥ T₀, ∀ S : Finset ℕ, S.card ≤ s → (∀ p ∈ S, Nat.Prime p) →
      (T : ℝ)/(8*r) ≤ lostCopies n T S :=
  loss_density_of_bounds s r hr run hstep hpos hinj (cheapOutsideCount_le localCount hpos hstep s)
    (fun _ _ S => outsideChanges_le_losses S (fun i _ => hpos i))

/-- The full retrospective estimate follows from a height-independent count of
normalized nondegenerate rational unit solutions. This is an implication, not
a Lean proof of the cited Diophantine theorem. The order of quantifiers makes
the density independent of seed and the cutoff independent of the omitted set. -/
theorem retrospective_loss_density_of_uniform_units (units : UniformUnitBound) (s : ℕ) :
    ∃ c : ℝ, 0 < c ∧ ∀ (n : ℕ → ℕ), (∀ i, n (i+1) = step (n i)) →
      (∀ i, 0 < n i) → Function.Injective n → ∃ T₀ : ℕ, ∀ T ≥ T₀,
      ∀ S : Finset ℕ, S.card ≤ s → (∀ p ∈ S, Nat.Prime p) → c*T ≤ lostCopies n T S := by
  obtain ⟨r,hr,run⟩ := uniformRun_of_uniformUnitBound units s
  refine ⟨(8*(r : ℝ))⁻¹, by positivity, ?_⟩
  intro n hstep hpos hinj
  simpa only [div_eq_mul_inv, mul_comm (↑_ : ℝ) (8 * (r : ℝ))⁻¹] using
    retrospective_loss_density_of_uniform_run s r hr run hstep hpos hinj

/-- Even after inspecting the entire prefix and omitting the worst single
prime, at least `T/24` copies are lost outside it, for every sufficiently
large `T`. The constant is independent of both prime and seed. -/
theorem retrospective_loss_density_one {n : ℕ → ℕ} (hstep : ∀ i, n (i+1) = step (n i))
    (hpos : ∀ i, 0 < n i) (hinj : Function.Injective n) :
    ∃ T₀ : ℕ, ∀ T ≥ T₀, ∀ S : Finset ℕ, S.card ≤ 1 → (∀ p ∈ S, Nat.Prime p) →
      (T : ℝ)/24 ≤ lostCopies n T S := by
  convert! retrospective_loss_density_of_uniform_run 1 3 (by decide) uniformRun_one hstep hpos hinj using 5
  norm_num

end Aliquot
