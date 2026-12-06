module

public import Aliquot.Loss.DensityData
import Aliquot.Loss.WeightedCheap
import Aliquot.Loss.Sizes

/-! # Cheap first records away from a bounded number of primes

Label each step by the part of its reduced ratio product outside `S`. A pair
of labels fixes a support for both steps after adjoining `S`; only the size
of `S`, not its elements, enters the cutoff for the record count.
-/

public section

namespace Aliquot.Loss

open Finset
open scoped Classical

private theorem primeFactors_subset_union_outsidePart (S : Finset ℕ) (x : ℕ) :
    x.primeFactors ⊆ S ∪ (outsidePart S x).primeFactors := by
  intro p hp
  by_cases h : p ∈ S
  · exact mem_union_left _ h
  · refine mem_union_right _ ((outsidePart S x).factorization.mem_support_iff.mpr ?_)
    simpa [outsidePart, factorization_part, h] using x.factorization.mem_support_iff.mp hp

/-- The number of distinct first records of pairs whose outside factors are
both cheap fits in `3*d` bits, uniformly over the omitted prime sets. -/
theorem cheapOutsideCount_le {n : ℕ → ℕ} (hloc : LocalCount) (hpos : ∀ i, 0 < n i)
    (hstep : ∀ i, n (i+1) = step (n i)) (s A : ℕ) : ∃ d₀, ∀ d ≥ d₀, ∀ T,
    (∀ i ≤ T, n i ≤ peak d) → ∀ S : Finset ℕ, S.card ≤ s → (∀ p ∈ S, Nat.Prime p) →
    cheapOutsideCount n T ((d+2)^A) S ≤ 2^(3*d) := by
  obtain ⟨d₀, hsize⟩ := recordBound_cheap_uniform s A
  refine ⟨d₀, ?_⟩
  intro d hd T hT S hs hS
  let f i := outsideFactor S (n i) (n (i+1))
  have hf (i : ℕ) : 0 < f i := part_pos _ (Nat.mul_pos
    (Nat.div_gcd_pos_of_pos_right _ (hpos (i+1))) (Nat.div_gcd_pos_of_pos_left _ (hpos i)))
  apply card_firstRecords_le_of_pairSupport hloc hpos hstep hS f hf
    (fun i => primeFactors_subset_union_outsidePart S _) hT _ (hsize d hd S hs)
  intro i hi
  obtain ⟨hi, hpair⟩ := mem_filter.mp hi
  have ht := mem_range.mp hi
  exact ⟨by omega, hpair⟩

end Aliquot.Loss
