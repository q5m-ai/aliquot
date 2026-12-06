module

public import Aliquot.TwoStepRecord
public import Mathlib.Order.Partition.Finpartition
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-! # Labelled expansion of the cleared two-step equation (issue #41)

The variable part of a selected prime factor is `p ^ m.factorization p`, not
`p ^ (m.factorization p + 1)`: the extra `p` belongs to the fixed coefficient.
Thus a block is classified by ratios of positive monomials alone. The same
labels are used for the rational zero sum and the identity in `Record.Graded`.

`sum_eq_zero_of_steps` supplies the input to `exists_minimal_zero_blocks`.
In the other direction, `tagged_expansion` and `Record.vanishing_block` turn
agreement of the block ratios into `Record.Balanced` (`balanced_of_same_ratios`).
-/

@[expose] public section

namespace Aliquot.Loss.Expansion

open Finset Aliquot.Record

/-- First letter: prefactor. Second letter: argument of the geometric product.
`xy` and `yy` come from the left side, `yx` and `zx` from the right. -/
inductive Side | xy | yy | yx | zx deriving DecidableEq

abbrev Label := Side × Finset ℕ

/-- Keep the four summands distinct even when some of their values coincide. -/
def labels (P : Finset ℕ) : Finset Label :=
  ({.xy, .yy, .yx, .zx} : Finset Side) ×ˢ P.powerset

@[simp] theorem mem_labels {P : Finset ℕ} {i : Label} : i ∈ labels P ↔ i.2 ⊆ P := by
  obtain ⟨s, U⟩ := i
  cases s <;> simp [labels]

@[simp] theorem card_labels (P : Finset ℕ) : (labels P).card = 4 * 2 ^ P.card := by
  simp [labels]

/-- Product of the selected full prime powers of `a`. -/
def primePart (U : Finset ℕ) (a : ℕ) : ℕ := ∏ p ∈ U, p ^ a.factorization p

/-- Unsigned, coefficient-free value of one of the labelled monomials. -/
def monomial (x y z : ℕ) : Label → ℕ
  | (.xy, U) => x * primePart U y
  | (.yy, U) => y * primePart U y
  | (.yx, U) => y * primePart U x
  | (.zx, U) => z * primePart U x

/-- A factor `-1` for each unselected prime, and `p` for each selected prime. -/
def subsetCoeff (P U : Finset ℕ) : ℚ := (-1 : ℚ) ^ (P \ U).card * ∏ p ∈ U, (p : ℚ)

/-- The coefficients are independent of both triples. -/
def coefficient (P : Finset ℕ) : Label → ℚ
  | (.xy, U) | (.yy, U) => subsetCoeff P U
  | (.yx, U) | (.zx, U) => -subsetCoeff P U

private theorem primePart_pos (U : Finset ℕ) (a : ℕ) : 0 < primePart U a :=
  prod_pos fun p _ => Nat.ordProj_pos a p

theorem monomial_pos {x y z : ℕ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) (i : Label) :
    0 < monomial x y z i := by
  obtain ⟨s, U⟩ := i
  cases s <;> apply Nat.mul_pos (by assumption) (primePart_pos U _)

private theorem primePart_dvd (U : Finset ℕ) {a : ℕ} (ha : 0 < a) : primePart U a ∣ a := by
  have h : a = primePart (U ∪ a.primeFactors) a :=
    (Nat.prod_primeFactors_pow_factorization ha.ne').trans <| prod_subset subset_union_right
      fun p _ hp => by simp [a.factorization.notMem_support_iff.mp hp]
  exact (prod_dvd_prod_of_subset _ _ _ subset_union_left).trans h.symm.dvd

/-- The positive integers in the expansion are `P`-units, not just rational numbers. -/
theorem monomial_supported {P : Finset ℕ} {x y z : ℕ} (hx : Supported P x) (hy : Supported P y)
    (hz : Supported P z) (i : Label) : Supported P (monomial x y z i) := by
  have part {a b : ℕ} (ha : Supported P a) (hb : Supported P b) (U : Finset ℕ) :
      Supported P (a * primePart U b) := by
    refine ⟨Nat.mul_pos ha.1 (primePart_pos U b), ?_⟩
    rw [Nat.primeFactors_mul ha.1.ne' (primePart_pos U b).ne']
    exact union_subset ha.2 ((Nat.primeFactors_mono (primePart_dvd U hb.1) hb.1.ne').trans hb.2)
  obtain ⟨s, U⟩ := i
  cases s <;> apply part <;> assumption

/-- Each monomial is a prefactor times a divisor of `x` or `y`; the fixed primes
in the coefficient cost nothing in this bound. -/
theorem monomial_le_sq {x y z H : ℕ} (hx : 0 < x) (hy : 0 < y) (hxH : x ≤ H) (hyH : y ≤ H)
    (hzH : z ≤ H) (i : Label) : monomial x y z i ≤ H ^ 2 := by
  obtain ⟨s, U⟩ := i
  have part {a b : ℕ} (ha : a ≤ H) (hb : 0 < b) (hbH : b ≤ H) : a * primePart U b ≤ H ^ 2 := by
    rw [sq]; exact Nat.mul_le_mul ha ((Nat.le_of_dvd hb (primePart_dvd U hb)).trans hbH)
  cases s <;> apply part <;> assumption

theorem coefficient_ne_zero {P : Finset ℕ} (hP : ∀ p ∈ P, Nat.Prime p) {i : Label}
    (hi : i ∈ labels P) : coefficient P i ≠ 0 := by
  obtain ⟨s, U⟩ := i
  have hU : U ⊆ P := mem_labels.mp hi
  have h : subsetCoeff P U ≠ 0 := mul_ne_zero (pow_ne_zero _ (by decide)) <|
    prod_ne_zero_iff.mpr fun p hp => Nat.cast_ne_zero.mpr (hP p (hU hp)).ne_zero
  cases s <;> simp [coefficient, h]

/-- What `Record.vanishing_block` sums over a block. Only the monomial is tagged. -/
noncomputable def weightedTag (w : ℚ) (m n : ℕ) : Graded :=
  .single (shift m n) (w * m)

private noncomputable abbrev C : ℚ →+* Graded := AddMonoidAlgebra.singleZeroRingHom

private theorem tag_diag (a : ℕ) : tag a a = C a := by
  change AddMonoidAlgebra.single _ _ = AddMonoidAlgebra.single 0 _
  congr 1; funext p; simp [shift]

private theorem weightedTag_eq (w : ℚ) (m n : ℕ) : weightedTag w m n = C w * tag m n := by
  change _ = AddMonoidAlgebra.single 0 w * AddMonoidAlgebra.single _ _
  simp [weightedTag, AddMonoidAlgebra.single_mul_single]

private theorem weightedTag_neg (w : ℚ) (m n : ℕ) : weightedTag (-w) m n = -weightedTag w m n := by
  simp only [weightedTag_eq, map_neg, neg_mul]

private theorem tag_primePart (U : Finset ℕ) (m n : ℕ) : tag (primePart U m) (primePart U n) =
    ∏ p ∈ U, tag (p ^ m.factorization p) (p ^ n.factorization p) := by
  induction U using Finset.induction_on with
  | empty => simp only [primePart, prod_empty, tag_diag, Nat.cast_one, map_one]
  | insert p U hp ih =>
    simp only [primePart, prod_insert hp]
    exact (tag_mul (Nat.ordProj_pos m p).ne' (Nat.ordProj_pos n p).ne'
      (primePart_pos U m).ne' (primePart_pos U n).ne').trans (congrArg (_ * ·) ih)

private theorem tag_next {p : ℕ} (hp : p.Prime) (m n : ℕ) :
    tag (p ^ (m.factorization p + 1)) (p ^ (n.factorization p + 1)) =
      C (p : ℚ) * tag (p ^ m.factorization p) (p ^ n.factorization p) := by
  rw [pow_succ', pow_succ', tag_mul hp.ne_zero hp.ne_zero (Nat.ordProj_pos m p).ne'
    (Nat.ordProj_pos n p).ne', tag_diag]

private theorem geom_expand {P : Finset ℕ} (hP : ∀ p ∈ P, Nat.Prime p) (m n : ℕ) :
    geom P m n = ∑ U ∈ P.powerset, C (subsetCoeff P U) * tag (primePart U m) (primePart U n) := by
  unfold geom
  simp only [sub_eq_add_neg]
  rw [prod_add]
  refine sum_congr rfl fun U hU => ?_
  have hs := mem_powerset.mp hU
  rw [prod_congr rfl (fun p hp => tag_next (hP p (hs hp)) m n), prod_mul_distrib, prod_const,
    subsetCoeff, map_mul, map_prod, map_pow, map_neg, map_one, tag_primePart]
  ac_rfl

private theorem sum_side {P : Finset ℕ} (hP : ∀ p ∈ P, Nat.Prime p) {a b : ℕ}
    (ha : 0 < a) (hb : 0 < b) (m n : ℕ) :
    (∑ U ∈ P.powerset, weightedTag (subsetCoeff P U) (a * primePart U m) (b * primePart U n)) =
      tag a b * geom P m n := by
  rw [geom_expand hP, mul_sum]
  refine sum_congr rfl fun U _ => ?_
  rw [weightedTag_eq, tag_mul ha.ne' hb.ne' (primePart_pos U m).ne' (primePart_pos U n).ne']
  ac_rfl

variable {P : Finset ℕ} {x y z x' y' z' : ℕ}

/-- Expanding the **difference** of the two sides of `Balanced` gives exactly the
weighted tags of the `4 * 2 ^ P.card` labels. No agreement between triples is assumed. -/
theorem tagged_expansion (hP : ∀ p ∈ P, Nat.Prime p) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hx' : 0 < x') (hy' : 0 < y') (hz' : 0 < z') :
    (∑ i ∈ labels P, weightedTag (coefficient P i) (monomial x y z i) (monomial x' y' z' i)) =
      (tag x x' + tag y y') * geom P y y' - (tag y y' + tag z z') * geom P x x' := by
  simp [labels, sum_product, coefficient, monomial, weightedTag_neg, sum_neg_distrib,
    sum_side hP hx hx', sum_side hP hy hy', sum_side hP hz hz', add_mul]
  ring

/-- The ordinary rational zero sum to which a unit-equation classification is applied. -/
theorem sum_eq_zero_of_steps (hP : ∀ p ∈ P, Nat.Prime p) {d : ℕ} (hd : 0 < d)
    (hx : Supported P x) (hy : Supported P y) (hz : 0 < z) (hcx : d.Coprime x) (hcy : d.Coprime y)
    (h₁ : step (d * x) = d * y) (h₂ : step (d * y) = d * z) :
    ∑ i ∈ labels P, coefficient P i * (monomial x y z i : ℚ) = 0 := by
  have e := (tagged_expansion hP hx.1 hy.1 hz hx.1 hy.1 hz).trans
    (sub_eq_zero.mpr (balanced_self_of_steps hd hx hy hcx hcy h₁ h₂))
  simp only [weightedTag_eq, tag_diag, ← map_mul, ← map_sum] at e
  exact AddMonoidAlgebra.single_eq_zero.mp e

/-- A partition into ordinary rational zero sums (minimality is not needed for rigidity). -/
def ZeroBlocks {ι : Type*} [DecidableEq ι] {L : Finset ι} (π : Finpartition L)
    (w : ι → ℚ) (m : ι → ℕ) : Prop := ∀ B ∈ π.parts, ∑ i ∈ B, w i * m i = 0

/-- Any ordinary zero sum (in particular `sum_eq_zero_of_steps`) admits the
partition into nondegenerate subsums used by a unit-equation count. -/
theorem exists_minimal_zero_blocks {ι : Type*} [DecidableEq ι] {L : Finset ι} {w : ι → ℚ} {m : ι → ℕ}
    (hsum : ∑ i ∈ L, w i * m i = 0) : ∃ π : Finpartition L, ZeroBlocks π w m ∧
      ∀ B ∈ π.parts, ∀ A ⊂ B, A.Nonempty → ∑ i ∈ A, w i * m i ≠ 0 := by
  classical
  induction L using Finset.strongInductionOn with | _ L ih
  rcases L.eq_empty_or_nonempty with rfl | hL
  · exact ⟨Finpartition.empty _, by simp [ZeroBlocks], by simp⟩
  let candidates := L.powerset.filter (fun B => B.Nonempty ∧ ∑ i ∈ B, w i * m i = 0)
  have hmem : L ∈ candidates := mem_filter.mpr ⟨mem_powerset.mpr Subset.rfl, hL, hsum⟩
  obtain ⟨B, hB, hmin⟩ := candidates.exists_min_image card ⟨L, hmem⟩
  obtain ⟨hBL, hne, hz⟩ := mem_filter.mp hB
  have hs := mem_powerset.mp hBL
  have hrem := sum_sdiff (f := fun i => w i * m i) hs
  rw [hz, add_zero, hsum] at hrem
  obtain ⟨π, hπ, hminimal⟩ := ih _ (sdiff_ssubset hs hne) hrem
  refine ⟨π.extend hne.ne_empty sdiff_disjoint (sdiff_union_of_subset hs), ?_, ?_⟩
  · intro T hT
    rcases mem_insert.mp hT with rfl | hT
    · exact hz
    · exact hπ T hT
  · intro T hT
    rcases mem_insert.mp hT with rfl | hT
    · intro A hA hAne hAz
      exact (card_lt_card hA).not_ge (hmin A (mem_filter.mpr
        ⟨mem_powerset.mpr (hA.subset.trans hs), hAne, hAz⟩))
    · exact hminimal T hT

/-- In each block the same reference label normalizes both monomial vectors.
Neither coefficients nor valuations appear in this classification datum. -/
def SameRatios {ι : Type*} [DecidableEq ι] {L : Finset ι} (π : Finpartition L)
    (m n : ι → ℕ) : Prop := ∀ B ∈ π.parts, ∃ r ∈ B, ∀ i ∈ B, (m i : ℚ) / m r = (n i : ℚ) / n r

/-- Reassemble the tagged zero blocks over the *actual* partition of the labels. -/
theorem sum_weightedTag_eq_zero {ι : Type*} [DecidableEq ι] {L : Finset ι} (π : Finpartition L)
    {m n : ι → ℕ} {w : ι → ℚ} (hm : ∀ i ∈ L, 0 < m i) (hn : ∀ i ∈ L, 0 < n i)
    (hzero : ZeroBlocks π w m) (hratio : SameRatios π m n) :
    ∑ i ∈ L, weightedTag (w i) (m i) (n i) = 0 := by
  calc
    _ = ∑ B ∈ π.parts, ∑ i ∈ B, weightedTag (w i) (m i) (n i) := by
      conv_lhs => rw [← π.biUnion_parts]
      exact sum_biUnion π.supIndep.pairwiseDisjoint
    _ = 0 := by
      apply sum_eq_zero; intro B hB
      obtain ⟨r, hr, h⟩ := hratio B hB
      have hm' (i) (hi : i ∈ B) := (hm i (π.subset hB hi)).ne'
      have hn' (i) (hi : i ∈ B) := (hn i (π.subset hB hi)).ne'
      apply vanishing_block B m n w (hm' r hr) (hn' r hr) hm' hn' _ (hzero B hB)
      intro i hi
      exact_mod_cast (div_eq_div_iff (Nat.cast_ne_zero.mpr (hm' r hr))
        (Nat.cast_ne_zero.mpr (hn' r hr))).mp (h i hi)

/-- Agreement of the normalized monomials in each zero block implies `Balanced`.
The third entries need only be positive, so they can include a fixed exit multiplier. -/
theorem balanced_of_same_ratios (hP : ∀ p ∈ P, Nat.Prime p) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hx' : 0 < x') (hy' : 0 < y') (hz' : 0 < z') (π : Finpartition (labels P))
    (hzero : ZeroBlocks π (coefficient P) (monomial x y z))
    (hratio : SameRatios π (monomial x y z) (monomial x' y' z')) : Balanced P x y z x' y' z' := by
  apply sub_eq_zero.mp
  rw [← tagged_expansion hP hx hy hz hx' hy' hz']
  exact sum_weightedTag_eq_zero π (fun i _ => monomial_pos hx hy hz i)
    (fun i _ => monomial_pos hx' hy' hz' i) hzero hratio

/-- For supported triples a partition/ratio class fixes both step ratios and the
**absolute** valuations at both ends of every change on the first step. -/
theorem determines_record_of_same_ratios (hP : ∀ p ∈ P, Nat.Prime p)
    (hx : Supported P x) (hy : Supported P y) (hz : Supported P z)
    (hx' : Supported P x') (hy' : Supported P y') (hz' : Supported P z')
    (π : Finpartition (labels P)) (hzero : ZeroBlocks π (coefficient P) (monomial x y z))
    (hratio : SameRatios π (monomial x y z) (monomial x' y' z')) :
    x * y' = x' * y ∧ y * z' = y' * z ∧ ∀ p, x.factorization p ≠ y.factorization p →
      x.factorization p = x'.factorization p ∧ y.factorization p = y'.factorization p :=
  determines_record hP hx hy hz hx' hy' hz'
    (balanced_of_same_ratios hP hx.1 hy.1 hz.1 hx'.1 hy'.1 hz'.1 π hzero hratio)

/-- Transport the pinned exponents (`(determines_record_of_same_ratios …).2.2 p`)
back to the original orbit terms, even for **different** stripped factors `d,d'`.
At an actual first-step change neither common factor contains the changed prime. -/
theorem original_changed_exponents {d d' p : ℕ} (hcx : d.Coprime x) (hcy : d.Coprime y)
    (hcx' : d'.Coprime x') (hcy' : d'.Coprime y')
    (hpin : x.factorization p ≠ y.factorization p →
      x.factorization p = x'.factorization p ∧ y.factorization p = y'.factorization p)
    (hchange : (d * x).factorization p ≠ (d * y).factorization p) :
    (d * x).factorization p = (d' * x').factorization p ∧
      (d * y).factorization p = (d' * y').factorization p := by
  have off {a b c : ℕ} (ha : c.Coprime a) (hb : c.Coprime b)
      (hab : a.factorization p ≠ b.factorization p) : c.factorization p = 0 := by
    by_contra h
    have hc : p ∈ c.primeFactors := c.factorization.mem_support_iff.mpr h
    exact hab ((a.factorization.notMem_support_iff.mp (disjoint_left.mp ha.disjoint_primeFactors hc)).trans
      (b.factorization.notMem_support_iff.mp (disjoint_left.mp hb.disjoint_primeFactors hc)).symm)
  simp only [Nat.factorization_mul_apply_of_coprime hcx, Nat.factorization_mul_apply_of_coprime hcy,
    Nat.factorization_mul_apply_of_coprime hcx', Nat.factorization_mul_apply_of_coprime hcy'] at hchange ⊢
  have hxy : x.factorization p ≠ y.factorization p := fun h => hchange (congrArg (_ + ·) h)
  obtain ⟨ex, ey⟩ := hpin hxy
  rw [off hcx hcy hxy, off hcx' hcy' (ex ▸ ey ▸ hxy), ex, ey]
  exact ⟨rfl, rfl⟩

/-- A multiplier on the last entry belongs only to the `zx` labels. -/
def exitScale (v : ℕ) : Label → ℕ
  | (.zx, _) => v
  | _ => 1

theorem monomial_mul_last (v x y z : ℕ) (i : Label) :
    monomial x y (v * z) i = exitScale v i * monomial x y z i := by
  obtain ⟨s, U⟩ := i
  cases s <;> simp [monomial, exitScale, mul_assoc]

/-- Once an exit multiplier `v` is fixed, the ratios may still be recorded with
`v` **omitted**. Reinserting it multiplies each normalized coordinate by the
same `exitScale v i / exitScale v r` in the two solutions. -/
theorem balanced_of_fixed_exit (hP : ∀ p ∈ P, Nat.Prime p) {v : ℕ} (hv : 0 < v)
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) (hx' : 0 < x') (hy' : 0 < y') (hz' : 0 < z')
    (π : Finpartition (labels P))
    (hzero : ZeroBlocks π (fun i => coefficient P i * exitScale v i) (monomial x y z))
    (hratio : SameRatios π (monomial x y z) (monomial x' y' z')) :
    Balanced P x y (v * z) x' y' (v * z') := by
  apply balanced_of_same_ratios hP hx hy (Nat.mul_pos hv hz) hx' hy' (Nat.mul_pos hv hz') π
  · simpa only [ZeroBlocks, monomial_mul_last, Nat.cast_mul, mul_assoc] using hzero
  · intro B hB
    obtain ⟨r, hr, h⟩ := hratio B hB
    refine ⟨r, hr, fun i hi => ?_⟩
    simp only [monomial_mul_last, Nat.cast_mul, mul_div_mul_comm, h i hi]

end Aliquot.Loss.Expansion
