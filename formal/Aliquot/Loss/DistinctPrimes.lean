module

public import Aliquot.Loss.Contradiction
public import Aliquot.Loss.LocalCount
public import Aliquot.Loss.SmallStarts
public import Aliquot.Loss.Stationary
import Aliquot.Loss.Sizes

/-! # Infinitely many distinct primes lose copies on every escaping aliquot orbit

This is a whole-orbit theorem: the finite set of possible witnesses is arbitrary.
There is no unit-equation axiom or hypothesis in either final statement.
-/

public section

namespace Aliquot

open Loss

private theorem no_monotone_outside_path {S : Finset ℕ} (hS : ∀ p ∈ S, Nat.Prime p) (w : Path S) : False := by
  apply no_path_of_counts w _ (runCount_of_local hS w localCount) (exitCount_of_local hS w localCount)
  intro A
  obtain ⟨d₀,hd⟩ := recordBound_cheap S A
  exact ⟨d₀, fun d h T hT => smallStarts_le_of_recordBound hS w localCount hT (hd d h)⟩

/-- At or after *any* cutoff, the losing prime can be taken outside *any* prescribed finite set. -/
theorem exists_prime_exponent_drop_outside {u : ℕ → ℕ} (hstep : ∀ i, u (i+1) = step (u i))
    (hpos : ∀ i, 0 < u i) (hinj : Function.Injective u) (S : Finset ℕ) (N : ℕ) :
    ∃ i ≥ N, ∃ p : ℕ, p.Prime ∧ p ∉ S ∧ (u (i+1)).factorization p < (u i).factorization p := by
  classical
  by_contra! h
  let P := S.filter Nat.Prime
  have hP (p) (hp : p ∈ P) := (Finset.mem_filter.mp hp).2
  let v i := u (N+i)
  apply no_monotone_outside_path hP
  apply pathOfMonotone hP v (fun i => hpos (N+i)) (fun i => hstep (N+i))
    (fun i j he => Nat.add_left_cancel (hinj he))
  intro p hp hpr i
  exact h (N+i) (by omega) p hpr (fun hm => hp (Finset.mem_filter.mpr ⟨hm,hpr⟩))

/-- The set of **different primes**, not just the set of step indices, is infinite. -/
theorem infinite_losing_primes {u : ℕ → ℕ} (hstep : ∀ i, u (i+1) = step (u i))
    (hpos : ∀ i, 0 < u i) (hinj : Function.Injective u) (N : ℕ) :
    {p : ℕ | p.Prime ∧ ∃ i ≥ N, (u (i+1)).factorization p < (u i).factorization p}.Infinite := by
  intro hfin
  obtain ⟨i,hi,p,hpr,hp,hloss⟩ := exists_prime_exponent_drop_outside hstep hpos hinj hfin.toFinset N
  exact hp (hfin.mem_toFinset.mpr ⟨hpr,i,hi,hloss⟩)

/-- Orbit formulation of #41. Repetition is upgraded to a periodic tail using the
aliquot recurrence; the period may be one. -/
theorem terminates_or_cycles_of_finite_losing_primes {u : ℕ → ℕ}
    (hstep : ∀ i, u (i+1) = step (u i))
    (hfin : {p : ℕ | p.Prime ∧ ∃ i, (u (i+1)).factorization p < (u i).factorization p}.Finite) :
    (∃ i, u i = 0) ∨ ∃ i t : ℕ, 0 < t ∧ ∀ k, u (i+k+t) = u (i+k) := by
  by_cases hz : ∃ i, u i = 0
  · exact Or.inl hz
  right
  have hpos (i) : 0 < u i := Nat.pos_of_ne_zero fun he => hz ⟨i,he⟩
  have hni : ¬Function.Injective u := fun hi => (infinite_losing_primes hstep hpos hi 0)
    (hfin.subset fun p ⟨hp,i,_,hl⟩ => ⟨hp,i,hl⟩)
  have pair : ∃ i j : ℕ, i < j ∧ u i = u j := by
    by_contra! h
    apply hni
    exact fun i j he => le_antisymm (not_lt.mp fun hj => h j i hj he.symm)
      (not_lt.mp fun hi => h i j hi he)
  obtain ⟨i,j,hij,he⟩ := pair
  refine ⟨i,j-i,by omega,?_⟩
  intro k
  induction k with
  | zero => simpa [Nat.add_sub_of_le hij.le] using he.symm
  | succ k ih =>
    rw [show i+(k+1)+(j-i) = (i+k+(j-i))+1 by omega, hstep (i+k+(j-i)), ih]
    exact (hstep (i+k)).symm

end Aliquot
