module

public import Aliquot.Loss.WeightedData
public import Aliquot.Loss.Parts

/-! # Retrospectively omitted primes: quantities and uniformity

Only the number of omitted primes is fixed before observing the orbit. The
cutoff in the density conclusion must work for all choices of those primes.
-/

@[expose] public section

namespace Aliquot.Loss

open Finset
open scoped Classical

/-- The full prime-power part away from `S`. -/
noncomputable def outsidePart (S : Finset ℕ) (x : ℕ) : ℕ := part (· ∉ S) x

/-- The outside numerator times outside denominator of the reduced step ratio. -/
noncomputable def outsideFactor (S : Finset ℕ) (x y : ℕ) : ℕ := outsidePart S (num x y * den x y)

/-- Number of lost copies outside `S`, not the number of losing steps or primes. -/
def lostCopies (n : ℕ → ℕ) (T : ℕ) (S : Finset ℕ) : ℕ :=
  ∑ i ∈ range T, ∑ p ∈ (den (n i) (n (i+1))).primeFactors \ S,
    (den (n i) (n (i+1))).factorization p

noncomputable def outsideChanges (n : ℕ → ℕ) (T : ℕ) (S : Finset ℕ) :=
  (range T).filter fun i => outsidePart S (n i) ≠ outsidePart S (n (i+1))

noncomputable def cheapOutsideCount (n : ℕ → ℕ) (T Q : ℕ) (S : Finset ℕ) : ℕ :=
  (((range (T-1)).filter fun i => outsideFactor S (n i) (n (i+1)) ≤ Q ∧
    outsideFactor S (n (i+1)) (n (i+2)) ≤ Q).image fun i => firstRecord (n i) (n (i+1)) 1).card

/-- Every block of `r` steps changes something outside `S`. No term-height bound. -/
def UniformRun (s r : ℕ) : Prop :=
  ∀ (n : ℕ → ℕ), (∀ i, n (i+1) = step (n i)) → (∀ i, 0 < n i) → Function.Injective n →
    ∀ S : Finset ℕ, S.card ≤ s → (∀ p ∈ S, Nat.Prime p) → ∀ i : ℕ,
      ∃ j, i ≤ j ∧ j < i+r ∧ outsidePart S (n j) ≠ outsidePart S (n (j+1))

end Aliquot.Loss
