module

public import Aliquot.TwoStepRecord

/-! Data shared by the local record count and the contradiction on an orbit prefix. -/

@[expose] public section

namespace Aliquot.Loss

/-- A prefix scale: `peak d = 2^(2^(6d))`. -/
def bits (d : ℕ) := 2 ^ (6*d)
def peak (d : ℕ) := 2 ^ bits d

/-- Bound for a single nondegenerate labelled block. -/
def unitBound (m k D L : ℕ) := ((D+2)*(2+Nat.log 2 (L+1)))^((m+k+2)^4) * 2^(16*(m+k+2)^8)

/-- At most `m^m` partitions, and at most `m` blocks in each, with `m = 4*2^k`. -/
def recordBound (k D d : ℕ) :=
  let m := 4*2^k
  m^m * (unitBound m k D (4*bits d))^m

/-- Absolute endpoint exponents at a changed prime. -/
def changes (x y p : ℕ) : Option (ℕ × ℕ) :=
  if x.factorization p = y.factorization p then none else some (x.factorization p,y.factorization p)

abbrev FirstRecord := ℕ × ℚ × (ℕ → Option (ℕ × ℕ))

/-- `v` is the outside multiplier on the *second* step. For an ordinary supported triple it is 1. -/
def firstRecord (x y v : ℕ) : FirstRecord := (v,(y:ℚ)/x,changes x y)

/-- A sample with `g*x → g*y → g*v*z`. No bound on `g` or its divisor sum is necessary. -/
structure Sample (P : Finset ℕ) (D d : ℕ) where
  g : ℕ
  x : ℕ
  y : ℕ
  z : ℕ
  v : ℕ
  hg : 0 < g
  hx : Record.Supported P x
  hy : Record.Supported P y
  hz : Record.Supported P z
  hv : 0 < v
  hvH : v ≤ 2^D
  hxH : x ≤ peak d
  hyH : y ≤ peak d
  hzH : z ≤ peak d
  hcx : g.Coprime x
  hcy : g.Coprime y
  h₁ : step (g*x) = g*y
  h₂ : step (g*y) = g*(v*z)

/-- Concrete finite-height local counting statement, separated from the orbit argument. -/
def LocalCount : Prop := by
  classical
  exact ∀ (P : Finset ℕ) (D d : ℕ), (∀ p ∈ P, Nat.Prime p) →
    ∀ t : Finset (Sample P D d),
      (t.image fun a => firstRecord a.x a.y a.v).card ≤ recordBound P.card D d

/-- A hypothetical positive injective path with monotone outside cofactor. -/
structure Path (S : Finset ℕ) where
  n : ℕ → ℕ
  a : ℕ → ℕ
  b : ℕ → ℕ
  k : ℕ → ℕ
  hn : ∀ i, 0 < n i
  horbit : ∀ i, n (i+1) = step (n i)
  hinj : Function.Injective n
  ha : ∀ i, Record.Supported S (a i)
  hb : ∀ i, 0 < b i
  hcop : ∀ i p, p ∈ S → ¬p ∣ b i
  hmul : ∀ i, n i = b i * a i
  hk : ∀ i, 0 < k i
  hnext : ∀ i, b (i+1) = b i * k i

/-- First starts of small pairs whose first outside multiplier is nontrivial. -/
def smallStarts (k : ℕ → ℕ) (T Q : ℕ) := (Finset.range (T-1)).filter fun i =>
  1 < k i ∧ k i ≤ Q ∧ k (i+1) ≤ Q

/-- Last stationary outside step before a gain. -/
def exits (k : ℕ → ℕ) (T : ℕ) := (Finset.range (T-1)).filter fun i => k i = 1 ∧ 1 < k (i+1)

/-- The support for a fixed pair of small multipliers. -/
def pairSupport (S : Finset ℕ) (u v : ℕ) := S ∪ u.primeFactors ∪ v.primeFactors

/-- Numerical forms needed by the contradiction. `d` is arbitrary above a fixed threshold;
none of these predicates asserts termination or the existence of a losing prime. -/
def SmallCount {S} (w : Path S) : Prop := ∀ A : ℕ, ∃ d₀, ∀ d ≥ d₀, ∀ T : ℕ,
  (∀ i ≤ T, w.n i ≤ peak d) → (smallStarts w.k T ((d+2)^A)).card ≤ 2^(3*d)

def RunCount {S} (w : Path S) : Prop := ∃ C d₀ : ℕ, ∀ d ≥ d₀, ∀ T : ℕ,
  (∀ i ≤ T, w.n i ≤ peak d) → ∀ i l : ℕ, i+l ≤ T →
    (∀ j : ℕ, i ≤ j → j < i+l → w.k j = 1) → l ≤ (d+2)^C

def ExitCount {S} (w : Path S) : Prop := ∀ A : ℕ, ∃ C d₀ : ℕ, ∀ d ≥ d₀, ∀ T : ℕ,
  (∀ i ≤ T, w.n i ≤ peak d) →
    ((exits w.k T).filter fun i => w.k (i+1) ≤ 2^((d+2)^A)).card ≤ (d+2)^C * 2^(5*d)

end Aliquot.Loss
