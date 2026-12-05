module

public import Aliquot.Rigidity
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
import Mathlib.Tactic.Positivity

/-! # From a vanishing class to its two-step record

In the expanded two-step equation, tag each monomial by the vector of differences
between its prime exponents at the two solutions. Equal ratios within a vanishing
block give the same tag. Projecting onto one coordinate gives the Laurent identity
of `Rigidity.shifts`. No count of unit-equation solutions is assumed here.
-/

@[expose] public section

namespace Aliquot.Record

open Aliquot.Rigidity

abbrev Grades := ℕ → ℤ
abbrev Graded := AddMonoidAlgebra ℚ Grades

/-- Tag of a monomial with positive values `m` and `n` at two solutions. -/
def shift (m n : ℕ) (p : ℕ) : ℤ := (n.factorization p : ℤ) - m.factorization p

noncomputable def tag (m n : ℕ) : Graded := .single (shift m n) m

private theorem same_shift {a b u v : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) (hu : u ≠ 0) (hv : v ≠ 0)
    (h : a * v = b * u) : shift a b = shift u v := by
  funext p
  have eq := congrArg (fun n : ℕ => n.factorization p) h
  simp only [Nat.factorization_mul ha hv, Nat.factorization_mul hb hu, Finsupp.add_apply] at eq
  unfold shift; omega

/-- Equal normalized monomial ratios within one block preserve its cancellation, with
arbitrary signed weights. `u,v` are the two values of a reference monomial. -/
theorem vanishing_block {ι : Type*} (B : Finset ι) (m n : ι → ℕ) (w : ι → ℚ) {u v : ℕ}
    (hu : u ≠ 0) (hv : v ≠ 0) (hm : ∀ i ∈ B, m i ≠ 0) (hn : ∀ i ∈ B, n i ≠ 0)
    (hclass : ∀ i ∈ B, m i * v = n i * u) (hzero : ∑ i ∈ B, w i * m i = 0) :
    (∑ i ∈ B, AddMonoidAlgebra.single (shift (m i) (n i)) (w i * m i) : Graded) = 0 := by
  calc
    _ = ∑ i ∈ B, AddMonoidAlgebra.single (shift u v) (w i * m i) :=
      Finset.sum_congr rfl fun i hi => by rw [same_shift (hm i hi) (hn i hi) hu hv (hclass i hi)]
    _ = (AddMonoidAlgebra.singleAddHom (R := ℚ) (shift u v)) (∑ i ∈ B, w i * m i) :=
      (map_sum (AddMonoidAlgebra.singleAddHom (R := ℚ) (shift u v)) (fun i => w i * m i) B).symm
    _ = 0 := by rw [hzero, map_zero]

theorem tag_mul {m n u v : ℕ} (hm : m ≠ 0) (hn : n ≠ 0) (hu : u ≠ 0) (hv : v ≠ 0) :
    tag (m*u) (n*v) = tag m n * tag u v := by
  simp only [tag, AddMonoidAlgebra.single_mul_single, Nat.cast_mul]
  congr 1; funext p
  simp only [shift, Nat.factorization_mul hn hv, Nat.factorization_mul hm hu, Finsupp.add_apply,
    Pi.add_apply, Nat.cast_add]; omega

/-- Numerator of the geometric product for the divisor sum after tagging.
The factor `q-1` in each denominator is independent of the solution. -/
noncomputable def geom (P : Finset ℕ) (m n : ℕ) : Graded :=
  ∏ q ∈ P, (tag (q ^ (m.factorization q + 1)) (q ^ (n.factorization q + 1)) - 1)

/-- The cleared two-step equation after grouping by monomial ratio. A partition
into vanishing blocks with identical normalized ratios implies this equality by
`vanishing_block` and `tag_mul`; it does not hold for arbitrary pairs of triples. -/
def Balanced (P : Finset ℕ) (x y z x' y' z' : ℕ) : Prop :=
  (tag x x' + tag y y') * geom P y y' = (tag y y' + tag z z') * geom P x x'

private noncomputable def atPrime (p : ℕ) : Graded →+* AddMonoidAlgebra ℚ ℤ :=
  AddMonoidAlgebra.mapDomainRingHom ℚ (Pi.evalAddMonoidHom (fun _ : ℕ => ℤ) p)

private theorem at_tag (p m n : ℕ) : atPrime p (tag m n) = term (shift m n p) m := by
  simp [atPrime, tag, term, AddMonoidAlgebra.mapDomainRingHom]

private def nextPower (p m : ℕ) := p ^ (m.factorization p + 1)

private noncomputable def away (P : Finset ℕ) (p m : ℕ) : ℚ :=
  ∏ q ∈ P.erase p, ((nextPower q m : ℚ) - 1)

private theorem one_lt_next {p : ℕ} (hp : p.Prime) (m : ℕ) : (1 : ℚ) < nextPower p m := by
  exact_mod_cast Nat.one_lt_pow (by omega : m.factorization p + 1 ≠ 0) hp.one_lt

private theorem geom_at (P : Finset ℕ) (hP : ∀ q ∈ P, Nat.Prime q) {p : ℕ} (hp : p ∈ P) (m n : ℕ) :
    atPrime p (geom P m n) = term 0 (away P p m) * (term (shift m n p) (nextPower p m) - term 0 1) := by
  let C : ℚ →+* AddMonoidAlgebra ℚ ℤ := AddMonoidAlgebra.singleZeroRingHom
  have const (q : ℕ) (hq : q ∈ P.erase p) :
      atPrime p (tag (nextPower q m) (nextPower q n) - 1) = C ((nextPower q m : ℚ)-1) := by
    obtain ⟨hne, hqP⟩ := Finset.mem_erase.mp hq
    rw [map_sub, at_tag, map_one, map_sub, map_one]
    congr 2
    simp [nextPower, shift, (hP q hqP).factorization_pow, hne]
  unfold geom
  rw [← Finset.prod_erase_mul P _ hp, map_mul, map_prod]
  change (∏ q ∈ P.erase p, atPrime p (tag (nextPower q m) (nextPower q n) - 1)) * _ = _
  rw [Finset.prod_congr rfl const, ← map_prod, map_sub, at_tag, map_one]
  have hshift : shift (nextPower p m) (nextPower p n) p = shift m n p := by
    simp [shift, nextPower, (hP p hp).factorization_self]
  rw [show p ^ (m.factorization p + 1) = nextPower p m from rfl,
      show p ^ (n.factorization p + 1) = nextPower p n from rfl, hshift]
  rfl

/-- Agreement of the two step ratios in valuation at `p`, and agreement of the
**absolute** exponents at both endpoints whenever `p` changes on the first step. -/
theorem at_changed_prime {P : Finset ℕ} (hP : ∀ q ∈ P, Nat.Prime q) {p : ℕ} (hp : p ∈ P)
    {x y z x' y' z' : ℕ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (h : Balanced P x y z x' y' z') :
    shift x x' p = shift y y' p ∧ shift y y' p = shift z z' p ∧
      (x.factorization p ≠ y.factorization p →
        x.factorization p = x'.factorization p ∧ y.factorization p = y'.factorization p) := by
  have hpol := congrArg (atPrime p) h
  simp only [map_mul, map_add, at_tag, geom_at P hP hp] at hpol
  have hpos (m : ℕ) : 0 < away P p m :=
    Finset.prod_pos fun q hq => sub_pos.mpr (one_lt_next (hP _ (Finset.mem_of_mem_erase hq)) _)
  have haway (hxy : (x : ℚ) = (nextPower p y : ℚ) * y) : away P p x = away P p y := by
    have he : x = nextPower p y * y := by exact_mod_cast hxy
    apply Finset.prod_congr rfl; intro q hq
    obtain ⟨hne, _⟩ := Finset.mem_erase.mp hq
    have heq : x.factorization q = y.factorization q := by
      rw [he, nextPower, Nat.factorization_mul (pow_ne_zero _ (hP p hp).ne_zero) hy.ne']
      simp [(hP p hp).factorization_pow, Ne.symm hne]
    simp only [nextPower, heq]
  have hlocal :
      (term (shift x x' p) (away P p y*x) + term (shift y y' p) (away P p y*y)) *
        (term (shift y y' p) (nextPower p y) - term 0 1) =
      (term (shift y y' p) (away P p x*y) + term (shift z z' p) (away P p x*z)) *
        (term (shift x x' p) (nextPower p x) - term 0 1) := by
    simpa only [← mul_assoc, add_mul, term, AddMonoidAlgebra.single_mul_single, add_zero,
      mul_comm (↑x : ℚ), mul_comm (↑y : ℚ), mul_comm (↑z : ℚ)] using hpol
  obtain ⟨hab, hbc, hel⟩ := shifts (by exact_mod_cast hx) (by exact_mod_cast hy) (by exact_mod_cast hz)
    (hpos x) (hpos y) (one_lt_next (hP p hp) x) (one_lt_next (hP p hp) y) haway hlocal
  refine ⟨hab, hbc, fun hchange => ?_⟩
  have he : shift x x' p = 0 := by
    by_contra hne
    have hpow : nextPower p x = nextPower p y := by exact_mod_cast hel hne
    have hexp := (Nat.pow_right_injective (hP p hp).two_le) hpow
    exact hchange (by omega)
  unfold shift at he hab; omega

/-- A positive cofactor whose entire prime support lies in `P`. -/
def Supported (P : Finset ℕ) (n : ℕ) := 0 < n ∧ n.primeFactors ⊆ P

private theorem off_support {P : Finset ℕ} {n p : ℕ} (hn : Supported P n) (hp : p ∉ P) :
    n.factorization p = 0 := n.factorization.notMem_support_iff.mp (fun h => hp (hn.2 h))

private theorem cross_eq {a b c d : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) (hd : d ≠ 0)
    (h : shift a b = shift c d) : a*d = b*c := by
  apply Nat.factorization_inj (mul_ne_zero ha hd) (mul_ne_zero hb hc)
  ext p
  simp only [Nat.factorization_mul ha hd, Nat.factorization_mul hb hc, Finsupp.add_apply]
  have e := congrFun h p; unfold shift at e; omega

/-- A balanced pair of supported triples has identical step ratios (cross-multiplied)
and absolute exponents at both endpoints of each first-step change. -/
theorem determines_record {P : Finset ℕ} (hP : ∀ q ∈ P, Nat.Prime q) {x y z x' y' z' : ℕ}
    (hx : Supported P x) (hy : Supported P y) (hz : Supported P z)
    (hx' : Supported P x') (hy' : Supported P y') (hz' : Supported P z')
    (h : Balanced P x y z x' y' z') :
    x * y' = x' * y ∧ y * z' = y' * z ∧ ∀ p, x.factorization p ≠ y.factorization p →
      x.factorization p = x'.factorization p ∧ y.factorization p = y'.factorization p := by
  have recs (p : ℕ) : shift x x' p = shift y y' p ∧ shift y y' p = shift z z' p ∧
      (x.factorization p ≠ y.factorization p →
        x.factorization p = x'.factorization p ∧ y.factorization p = y'.factorization p) := by
    by_cases hp : p ∈ P
    · exact at_changed_prime hP hp hx.1 hy.1 hz.1 h
    · simp [shift, off_support hx hp, off_support hy hp, off_support hz hp,
        off_support hx' hp, off_support hy' hp, off_support hz' hp]
  exact ⟨cross_eq hx.1.ne' hx'.1.ne' hy.1.ne' hy'.1.ne' (funext fun p => (recs p).1),
    cross_eq hy.1.ne' hy'.1.ne' hz.1.ne' hz'.1.ne' (funext fun p => (recs p).2.1),
    fun p => (recs p).2.2⟩

private noncomputable abbrev constant : ℚ →+* Graded := AddMonoidAlgebra.singleZeroRingHom

private theorem tag_self (n : ℕ) : tag n n = constant n := by
  change AddMonoidAlgebra.single _ _ = AddMonoidAlgebra.single 0 _
  congr 1; funext p; simp [shift]

private theorem geom_self {P : Finset ℕ} {m : ℕ} (hm : Supported P m) :
    geom P m m = constant ((ArithmeticFunction.sigma 1 m : ℚ) * ∏ q ∈ P, ((q : ℚ)-1)) := by
  have sig : (ArithmeticFunction.sigma 1 m : ℚ) =
      ∏ q ∈ P, ∑ i ∈ Finset.range (m.factorization q + 1), (q : ℚ)^i := by
    rw [ArithmeticFunction.sigma_eq_prod_primeFactors_sum_range_factorization_pow_mul hm.1.ne']
    push_cast
    simp only [mul_one]
    exact Finset.prod_subset hm.2 fun q _ hq => by simp [m.factorization.notMem_support_iff.mp hq]
  rw [sig, ← Finset.prod_mul_distrib, map_prod]
  apply Finset.prod_congr rfl; intro q _
  rw [tag_self, geom_sum_mul, map_sub, map_one, Nat.cast_pow]

/-- A genuine two-step triple gives the cleared equation from which the vanishing
classes are constructed. The two triples compared by `determines_record` need
not have the same removed factor `d`. -/
theorem balanced_self_of_steps {P : Finset ℕ} {d x y z : ℕ} (hd : 0 < d)
    (hx : Supported P x) (hy : Supported P y) (hcx : d.Coprime x) (hcy : d.Coprime y)
    (h₁ : step (d*x) = d*y) (h₂ : step (d*y) = d*z) : Balanced P x y z x y z := by
  have heq : ((x : ℚ) + y) * ArithmeticFunction.sigma 1 y =
      ((y : ℚ) + z) * ArithmeticFunction.sigma 1 x := by
    exact_mod_cast cancel_common_factor hd hcx hcy h₁ h₂
  unfold Balanced
  simp only [tag_self, geom_self hx, geom_self hy, ← map_add, ← map_mul, ← mul_assoc, heq]

end Aliquot.Record
