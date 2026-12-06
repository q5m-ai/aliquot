module

public import Aliquot.Loss.CountingData
public import Mathlib.Algebra.GCDMonoid.Finset
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! Reduced step ratios and logarithmic quantities in #41's second estimate. -/

@[expose] public section

namespace Aliquot.Loss

/-- Reduced denominator and numerator of `y/x` for positive `x,y`. -/
def den (x y : ℕ) := x / x.gcd y
def num (x y : ℕ) := y / x.gcd y

def prefixLcm (n : ℕ → ℕ) (T : ℕ) := (Finset.range (T+1)).lcm n
noncomputable def logLoss (n : ℕ → ℕ) (T : ℕ) :=
  ∑ i ∈ Finset.range T, Real.log (den (n i) (n (i+1)))

def cheapEdges (n : ℕ → ℕ) (T Q : ℕ) := (Finset.range (T-1)).filter fun i =>
  num (n i) (n (i+1)) ≤ Q ∧ den (n i) (n (i+1)) ≤ Q ∧
  num (n (i+1)) (n (i+2)) ≤ Q ∧ den (n (i+1)) (n (i+2)) ≤ Q

noncomputable def cheapRecordCount (n : ℕ → ℕ) (T Q : ℕ) : ℕ := by
  classical
  exact ((cheapEdges n T Q).image fun i => firstRecord (n i) (n (i+1)) 1).card

end Aliquot.Loss
