module

public import Aliquot.Loss.CountingData
public import Aliquot.Loss.ExchangeHeight
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.LinearAlgebra.Matrix.Rank

/-! # One fixed-cofactor segment and its labelled monomial rows -/

@[expose] public section

namespace Aliquot.Loss.Pure

open Finset Matrix
open scoped ArithmeticFunction.sigma Classical

/-- The finite part of an injective orbit after removing its constant cofactor. -/
structure Segment (P : Finset ℕ) (N : ℕ) where
  x : ℕ → ℕ
  A : ℚ
  one_le : 1 ≤ A
  prime : ∀ p ∈ P, Nat.Prime p
  supp : ∀ i ≤ N, Record.Supported P (x i)
  inj : Set.InjOn x (range (N+1))
  next : ∀ i < N, (x (i+1) : ℚ) = A * (σ 1 (x i) : ℕ) - x i

variable {P : Finset ℕ} {N : ℕ}

abbrev Col (P : Finset ℕ) := Option (Finset (↑P))

noncomputable def powerAt (a : ℕ) (p : ℕ) : ℕ := p ^ a.factorization p

noncomputable def row (w : Segment P N) (i : ℕ) : Col P → ℚ
  | none => w.x (i+1)
  | some Q => ∏ p ∈ Q, (powerAt (w.x i) p : ℚ)

noncomputable def matrix (w : Segment P N) (I : Finset ℕ) : Matrix I (Col P) ℚ := fun i => row w i

noncomputable def disp (w : Segment P N) (i j : ℕ) (p : P) : ℝ :=
  ((w.x i).factorization p - ((w.x j).factorization p : ℝ)) * Real.log (p.val : ℝ)

noncomputable def dist (w : Segment P N) (i j : ℕ) : ℝ :=
  max (∑ p : P, |disp w i j p|) (∑ p : P, |disp w (i+1) (j+1) p|)

noncomputable def sizeDist (w : Segment P N) (i j : ℕ) : ℝ :=
  1 + |Real.log (w.x i) - Real.log (w.x j)| + |Real.log (w.x (i+1)) - Real.log (w.x (j+1))|

/-- A bounded list of scales, each covering a multiplicative interval. -/
def Covers (C : ℝ) (U : Finset ℝ) (x : ℝ) : Prop := ∃ u ∈ U, 0 < u ∧ u ≤ x ∧ x ≤ C*u

noncomputable def lh (q : ℚ) : ℝ := Real.log (naiveHeight q : ℝ)

/-- A convenient integer proxy for the logarithm of the segment length. -/
def ell (N : ℕ) := 1 + Nat.log 2 (N+1)

/-- Milestones in the elementary occupied-shell argument. These predicates are
only used to give intermediate counting lemmas short, uniform interfaces. -/
def SizeCover (s : ℕ) : Prop := ∃ C : ℕ, ∀ {P : Finset ℕ} {N : ℕ} (w : Segment P N),
  P.card ≤ s → ∀ j < N, ∃ U : Finset ℝ, U.card ≤ C * ell N ∧ ∀ i < N, Covers 2 U (sizeDist w i j)

def SpanControl (s : ℕ) : Prop := ∃ C : ℕ, 1 ≤ C ∧ ∀ {P : Finset ℕ} {N : ℕ} (w : Segment P N),
  P.card ≤ s → ∀ j < N, ∀ K : Finset ℕ, K ⊆ range N → K.Nonempty → ∀ i < N, ∀ h : ℝ,
  0 ≤ h → (∀ k ∈ K, dist w k j ≤ h) → (matrix w (insert i K)).rank ≤ (matrix w K).rank →
  1 + dist w i j ≤ C * (h + sizeDist w i j)

def DistCover (s : ℕ) : Prop := ∃ C : ℕ, ∀ {P : Finset ℕ} {N : ℕ} (w : Segment P N),
  P.card ≤ s → ∀ j < N, ∃ U : Finset ℝ, U.card ≤ C * ell N ∧ ∀ i < N, Covers 2 U (1 + dist w i j)

def RankGap (s : ℕ) : Prop := ∃ C : ℕ, 1 ≤ C ∧ ∀ {P : Finset ℕ} {N : ℕ} (w : Segment P N),
  P.card ≤ s → ∀ I : Finset ℕ, I ⊆ range N → I.Nonempty → ∃ j ∈ I, ∀ K : Finset ℕ, K ⊆ I →
  ∀ i ∈ K, ∀ t : ℝ, 0 ≤ t → (∀ k ∈ K, dist w k i ≤ t) → (matrix w I).rank ≤ (matrix w K).rank →
  dist w i j ≤ C * (1+t)

end Aliquot.Loss.Pure
