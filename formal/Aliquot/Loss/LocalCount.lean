module

public import Aliquot.Loss.CountingData
public import Aliquot.Loss.UnitCount
import Aliquot.Loss.BlockCount
import Aliquot.Loss.Expansion
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-! # Finite labelled local count

Only normalized, coefficient-free monomials are recorded on each minimal block.
Although the exit multiplier is a moving coefficient, it can be recovered from
these records: the signed sum on the `zx` labels cannot vanish on every block.
-/

namespace Aliquot.Loss

open Finset Record Expansion
open scoped Classical

private theorem ratio_unit {P : Finset ℕ} (hP : ∀ p ∈ P, Nat.Prime p) {a b : ℕ}
    (ha : Supported P a) (hb : Supported P b) : PositivePUnit P ((a : ℚ) / b) := by
  classical
  have rep {n : ℕ} (hn : Supported P n) : (n : ℚ) = ∏ p : P, (p.val : ℚ) ^ n.factorization p := by
    have he : n = ∏ p ∈ P, p ^ n.factorization p := (Nat.prod_primeFactors_pow_factorization hn.1.ne').trans
      (prod_subset hn.2 fun p _ hp => by simp [n.factorization.notMem_support_iff.mp hp])
    rw [prod_coe_sort P (fun p => (p : ℚ) ^ n.factorization p)]
    exact_mod_cast he
  refine ⟨fun p => (a.factorization p : ℤ) - b.factorization p, ?_⟩
  conv_lhs => rw [rep ha, rep hb, ← prod_div_distrib]
  refine prod_congr rfl fun p _ => ?_
  rw [zpow_sub₀ (Nat.cast_ne_zero.mpr (hP _ p.2).ne_zero), zpow_natCast, zpow_natCast]

private theorem ratio_height_le {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    naiveHeight ((a : ℚ) / b) ≤ max a b := by
  have hb' : (b : ℤ) ≠ 0 := Int.natCast_ne_zero.mpr hb.ne'
  have he : (a : ℚ) / b = Rat.divInt a b := (Rat.divInt_eq_div ..).symm
  rw [he, naiveHeight]
  apply max_le_max
  · exact Nat.le_of_dvd ha (Int.natAbs_dvd_natAbs.mpr (Rat.num_dvd (a : ℤ) hb'))
  · exact Nat.le_of_dvd hb (Int.ofNat_dvd.mp (Rat.den_dvd (a : ℤ) b))

/-! ## Count one block, relabelling it by `Fin U.card` -/

/-- Transport both the full sum and every proper subsum, dividing by the same
nonzero reference entry. -/
private theorem nondegenerate_on_fin {J : Type*} {U : Finset J} {t : J → ℚ}
    (h : MinimallyVanishesOn t U) (e : Fin U.card ≃ U) {d : ℚ} (hd : d ≠ 0) :
    NondegenerateZeroSum (fun j => t (e j) / d) := by
  classical
  let l := e.toEmbedding.trans (Function.Embedding.subtype (· ∈ U))
  have hfull : univ.map l = U := by
    ext j
    constructor
    · rintro hj
      obtain ⟨i, -, rfl⟩ := mem_map.mp hj
      exact (e i).2
    · intro hj
      exact mem_map.mpr ⟨e.symm ⟨j, hj⟩, mem_univ _, by simp [l]⟩
  have sums (s : Finset (Fin U.card)) : ∑ j ∈ s, t (e j) / d = (∑ j ∈ s.map l, t j) / d := by
    rw [sum_map, sum_div]; rfl
  refine ⟨by rw [sums, hfull, h.sum_eq_zero, zero_div], ?_⟩
  intro s hne hproper
  rw [sums]
  apply div_ne_zero _ hd
  apply h.proper _ _ hne.map
  calc s.map l ⊂ univ.map l := map_ssubset_map.mpr (ssubset_univ_iff.mpr hproper)
       _ = U := hfull

private theorem unitBound_mono {n m : ℕ} (hn : n ≤ m) (k D L : ℕ) :
    unitBound n k D L ≤ unitBound m k D L := by
  unfold unitBound
  have h : 0 < (D+2) * (2 + Nat.log 2 (L+1)) := by positivity
  gcongr

/-- A bound on the normalized vectors needed by the sample expansion. The moving
scales are positive *integers*; in particular at `D = 0` the coefficients are fixed. -/
@[expose] public def SampleBlockCount (P : Finset ℕ) (m D L B : ℕ) : Prop :=
  ∀ k ≤ m, ∀ (ref : Fin k) (c : Fin k → ℚ) (t : Finset (Fin k → ℚ)),
    (∀ x ∈ t, x ref = 1 ∧ (∀ j, PositivePUnit P (x j) ∧ naiveHeight (x j) ≤ 2^L) ∧
      ∃ u : Fin k → ℕ, (∀ j, 0 < u j ∧ u j ≤ 2^D) ∧
        NondegenerateZeroSum (fun j => c j * u j * x j)) → t.card ≤ B

private theorem count_block {I J : Type} [Fintype I] [Fintype J]
    {P : Finset ℕ} {D L B : ℕ} (count : SampleBlockCount P (Fintype.card J) D L B)
    (X : I → J → ℚ) (u : I → J → ℕ) (c : J → ℚ) (hX : ∀ i j, X i j ≠ 0)
    (hu : ∀ i j, 0 < u i j ∧ u i j ≤ 2^D)
    (hrat : ∀ i j a, PositivePUnit P (X i j / X i a) ∧ naiveHeight (X i j / X i a) ≤ 2^L)
    (U : Finset J) (a : J) (ha : a ∈ U) :
    (normalizedBlockVectors X (fun i j => c j * u i j) U a).card ≤ B := by
  classical
  let e := U.equivFin.symm
  let s := normalizedBlockVectors X (fun i j => c j * u i j) U a
  let relabel (v : U → ℚ) (j : Fin U.card) := v (e j)
  have inj : Function.Injective relabel := fun _ _ h => funext fun j => by
    simpa only [relabel, Equiv.apply_symm_apply] using congrFun h (e.symm j)
  change s.card ≤ _
  rw [← card_image_of_injective s inj]
  apply count U.card (card_le_univ U) (e.symm ⟨a, ha⟩) (fun j => c (e j))
  intro v hv
  obtain ⟨q, hq, rfl⟩ := mem_image.mp hv
  obtain ⟨i, hi, rfl⟩ := mem_normalizedBlockVectors.mp hq
  refine ⟨by simp [relabel, normalizeOn, hX], fun j => hrat i (e j) a, ?_⟩
  refine ⟨fun j => u i (e j), fun j => hu i (e j), ?_⟩
  simpa only [relabel, normalizeOn, mul_div_assoc] using nondegenerate_on_fin hi e (hX i a)

/-! ## The coefficient-free rows of samples -/

private abbrev raw {P D d} (s : Sample P D d) := monomial s.x s.y s.z
private abbrev scaledCoeff (P : Finset ℕ) (v : ℕ) (j : Label) : ℚ := coefficient P j * exitScale v j

private theorem raw_pos {P D d} (s : Sample P D d) (j : Label) : 0 < raw s j :=
  monomial_pos s.hx.1 s.hy.1 s.hz.1 j

private theorem sample_sum {P D d} (hP : ∀ p ∈ P, Nat.Prime p) (s : Sample P D d) :
    ∑ j : labels P, scaledCoeff P s.v j * (raw s j : ℚ) = 0 := by
  rw [sum_coe_sort (labels P) (fun j => scaledCoeff P s.v j * (raw s j : ℚ))]
  simpa only [scaledCoeff, raw, monomial_mul_last, Nat.cast_mul, mul_assoc] using
    sum_eq_zero_of_steps hP s.hg s.hx s.hy (Nat.mul_pos s.hv s.hz.1) s.hcx s.hcy s.h₁ s.h₂

private theorem sample_ratios {P D d} (hP : ∀ p ∈ P, Nat.Prime p) (s : Sample P D d) (j a : Label) :
    PositivePUnit P ((raw s j : ℚ) / raw s a) ∧ naiveHeight ((raw s j : ℚ) / raw s a) ≤ 2^(4 * bits d) := by
  have hs (i : Label) := monomial_supported s.hx s.hy s.hz i
  have bound (i : Label) : raw s i ≤ 2^(4 * bits d) := calc
    raw s i ≤ peak d ^ 2 := monomial_le_sq s.hx.1 s.hy.1 s.hxH s.hyH s.hzH i
    _ = 2 ^ (bits d * 2) := (pow_mul ..).symm
    _ ≤ _ := Nat.pow_le_pow_right (by decide) (by omega)
  exact ⟨ratio_unit hP (hs j) (hs a), (ratio_height_le (hs j).1 (hs a).1).trans (max_le (bound j) (bound a))⟩

private theorem scale_bounds {P D d} (s : Sample P D d) (j : Label) :
    0 < exitScale s.v j ∧ exitScale s.v j ≤ 2^D := by
  obtain ⟨a, U⟩ := j
  cases a <;> simp [exitScale, s.hv, s.hvH, Nat.one_le_two_pow]

/-! ## Read the multiplier from the labelled blocks -/

/-- The sum over subsets in just the geometric part of the `zx` labels. -/
private theorem subset_eval (P : Finset ℕ) (x : ℕ) :
    (∑ U ∈ P.powerset, subsetCoeff P U * (primePart U x : ℚ)) =
      ∏ p ∈ P, ((p : ℚ) ^ (x.factorization p + 1) - 1) := by
  simp_rw [sub_eq_add_neg, prod_add]
  apply sum_congr rfl
  intro U _
  simp only [subsetCoeff, primePart, prod_const, Nat.cast_prod, Nat.cast_pow, pow_succ', prod_mul_distrib]
  ring

private def zxTerm {P D d} (s : Sample P D d) (i : Label) : ℚ :=
  if i.1 = .zx then coefficient P i * raw s i else 0

private theorem zx_nonzero {P D d} (hP : ∀ p ∈ P, Nat.Prime p) (s : Sample P D d) :
    ∑ i ∈ labels P, zxTerm s i ≠ 0 := by
  have total : (∑ i ∈ labels P, zxTerm s i) =
      -(s.z : ℚ) * ∏ p ∈ P, ((p : ℚ) ^ (s.x.factorization p + 1) - 1) := calc
    _ = ∑ U ∈ P.powerset, -(subsetCoeff P U) * ((s.z : ℚ) * (primePart U s.x : ℚ)) := by
      simp [zxTerm, labels, sum_product, coefficient, raw, monomial]
    _ = -(s.z : ℚ) * ∑ U ∈ P.powerset, subsetCoeff P U * (primePart U s.x : ℚ) := by
      rw [mul_sum]; apply sum_congr rfl; intro U _; ring
    _ = _ := by rw [subset_eval]
  rw [total]
  apply mul_ne_zero (neg_ne_zero.mpr (Nat.cast_ne_zero.mpr s.hz.1.ne'))
  apply prod_ne_zero_iff.mpr
  intro p hp
  apply (sub_pos.mpr _).ne'
  exact_mod_cast Nat.one_lt_pow (Nat.succ_ne_zero _) (hP p hp).one_lt

/-- On a common block the monomials of the two rows differ by one scalar.
Thus both exit multipliers solve the same linear equation there. At least one
block has nonzero `zx` slope, since summing those slopes gives `zx_nonzero`. -/
private theorem exit_eq_of_class {P D d} (hP : ∀ p ∈ P, Nat.Prime p) (s t : Sample P D d)
    (π : Finpartition (labels P)) (hs : ZeroBlocks π (scaledCoeff P s.v) (raw s))
    (ht : ZeroBlocks π (scaledCoeff P t.v) (raw t)) (hr : SameRatios π (raw s) (raw t)) : s.v = t.v := by
  classical
  have hblock : ∃ B ∈ π.parts, ∑ j ∈ B, zxTerm s j ≠ 0 := by
    by_contra! hall
    apply zx_nonzero hP s
    calc _ = ∑ B ∈ π.parts, ∑ j ∈ B, zxTerm s j := by
           conv_lhs => rw [← π.biUnion_parts]
           exact sum_biUnion π.supIndep.pairwiseDisjoint
         _ = 0 := sum_eq_zero hall
  obtain ⟨B, hB, hzx⟩ := hblock
  obtain ⟨r, _, hratio⟩ := hr B hB
  have hr₁ : (raw s r : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (raw_pos s r).ne'
  have hr₂ : (raw t r : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (raw_pos t r).ne'
  have prop (i) (hi : i ∈ B) : (raw s i : ℚ) = raw t i * ((raw s r : ℚ) / raw t r) := by
    rw [← mul_div_assoc, eq_div_iff hr₂]
    exact (div_eq_div_iff hr₁ hr₂).mp (hratio i hi)
  have other : ∑ j ∈ B, scaledCoeff P t.v j * (raw s j : ℚ) = 0 := calc
    _ = (∑ j ∈ B, scaledCoeff P t.v j * (raw t j : ℚ)) * ((raw s r : ℚ) / raw t r) := by
      rw [sum_mul]; apply sum_congr rfl; intro j hj; rw [prop j hj]; exact (mul_assoc ..).symm
    _ = 0 := by rw [ht B hB, zero_mul]
  have termDiff (j : Label) : scaledCoeff P s.v j * (raw s j : ℚ) - scaledCoeff P t.v j * raw s j =
      ((s.v : ℚ) - t.v) * zxTerm s j := by
    obtain ⟨a, U⟩ := j
    cases a <;> simp [scaledCoeff, exitScale, zxTerm]
    ring
  have he : ((s.v : ℚ) - t.v) * (∑ j ∈ B, zxTerm s j) = 0 := calc
    _ = ∑ j ∈ B, (scaledCoeff P s.v j * (raw s j : ℚ) - scaledCoeff P t.v j * raw s j) := by
      rw [mul_sum]; exact sum_congr rfl fun j _ => (termDiff j).symm
    _ = 0 := by rw [sum_sub_distrib, hs B hB, other, sub_self]
  exact_mod_cast sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_right hzx)

/-! ## Read the first-step record; only the first two entries need be supported -/

private theorem first_record_of_balanced {P D d} (hP : ∀ p ∈ P, Nat.Prime p) (s t : Sample P D d)
    (hv : s.v = t.v) (hbal : Balanced P s.x s.y (s.v*s.z) t.x t.y (s.v*t.z)) :
    firstRecord s.x s.y s.v = firstRecord t.x t.y t.v := by
  have recs (p : ℕ) : shift s.x t.x p = shift s.y t.y p ∧
      (s.x.factorization p ≠ s.y.factorization p → s.x.factorization p = t.x.factorization p ∧
        s.y.factorization p = t.y.factorization p) := by
    by_cases hp : p ∈ P
    · have h := at_changed_prime hP hp s.hx.1 s.hy.1 (Nat.mul_pos s.hv s.hz.1) hbal
      exact ⟨h.1, h.2.2⟩
    · have off {n} (hn : Supported P n) : n.factorization p = 0 :=
        n.factorization.notMem_support_iff.mp fun h => hp (hn.2 h)
      simp [shift, off s.hx, off s.hy, off t.hx, off t.hy]
  have cross : s.y * t.x = t.y * s.x := by
    apply Nat.factorization_inj (mul_ne_zero s.hy.1.ne' t.hx.1.ne') (mul_ne_zero t.hy.1.ne' s.hx.1.ne')
    ext p
    have h := (recs p).1
    unfold shift at h
    simp only [Nat.factorization_mul s.hy.1.ne' t.hx.1.ne', Nat.factorization_mul t.hy.1.ne' s.hx.1.ne',
      Finsupp.add_apply]
    omega
  refine Prod.ext hv (Prod.ext ?_ ?_)
  · apply (div_eq_div_iff (Nat.cast_ne_zero.mpr s.hx.1.ne') (Nat.cast_ne_zero.mpr t.hx.1.ne')).mpr
    exact_mod_cast cross
  · funext p
    change changes s.x s.y p = changes t.x t.y p
    obtain ⟨hshift, hchanged⟩ := recs p
    by_cases he : s.x.factorization p = s.y.factorization p
    · have he' : t.x.factorization p = t.y.factorization p := by unfold shift at hshift; omega
      simp [changes, he, he']
    · obtain ⟨ex, ey⟩ := hchanged he
      simp only [changes, ex, ey]

/-- Realize the reference-label fibers of `BlockCount` as a partition of the
original finset of labels (rather than of its subtype). -/
private theorem labelled_partition {K : Type*} [DecidableEq K] {L : Finset K}
    (f : L → L) (hf : ∀ j, f (f j) = f j) : ∃ π : Finpartition L, ∀ B ∈ π.parts,
      ∃ a : L, f a = a ∧ B = (refBlock f a).map (Function.Embedding.subtype (· ∈ L)) := by
  classical
  let key (k : K) : K := if h : k ∈ L then f ⟨k, h⟩ else k
  refine ⟨Finpartition.ofSetSetoid (Setoid.ker key) L, ?_⟩
  intro B hB
  rw [Finpartition.ofSetSetoid_parts] at hB
  obtain ⟨i, hi, rfl⟩ := mem_image.mp hB
  let a := f ⟨i, hi⟩
  refine ⟨a, hf _, ?_⟩
  ext j
  constructor
  · intro hj
    obtain ⟨hj, hkey⟩ := mem_filter.mp hj
    change key i = key j at hkey
    exact mem_map.mpr ⟨⟨j, hj⟩, mem_refBlock.mpr (Subtype.ext (by simpa [key, hi, hj, a] using hkey.symm)), rfl⟩
  · intro hj
    obtain ⟨k, hk, rfl⟩ := mem_map.mp hj
    refine mem_filter.mpr ⟨k.2, ?_⟩
    change key i = key k
    simpa [key, hi, k.2, a] using congrArg Subtype.val (mem_refBlock.mp hk).symm

/-- Two samples admitting the same labelled record have identical first records,
even if the coprime factors stripped from the samples were different. -/
private theorem determines_first {P D d} (hP : ∀ p ∈ P, Nat.Prime p) (s t : Sample P D d)
    (r : BlockRecord (labels P))
    (hs : r.ForRow (fun j => raw s j) (fun j => scaledCoeff P s.v j))
    (ht : r.ForRow (fun j => raw t j) (fun j => scaledCoeff P t.v j)) :
    firstRecord s.x s.y s.v = firstRecord t.x t.y t.v := by
  classical
  obtain ⟨π, hπ⟩ := labelled_partition r.ref hs.ref_fixed
  have zeroBlocks (q : Sample P D d) (hq : r.ForRow (fun j => raw q j) (fun j => scaledCoeff P q.v j)) :
      ZeroBlocks π (scaledCoeff P q.v) (raw q) := by
    intro B hB
    obtain ⟨a, ha, rfl⟩ := hπ B hB
    rw [sum_map]
    exact (hq.minimal a ha).sum_eq_zero
  have ratios : SameRatios π (raw s) (raw t) := by
    intro B hB
    obtain ⟨a, ha, rfl⟩ := hπ B hB
    refine ⟨a.val, mem_map.mpr ⟨a, mem_refBlock.mpr ha, rfl⟩, ?_⟩
    intro i hi
    obtain ⟨j, hj, rfl⟩ := mem_map.mp hi
    change (raw s j : ℚ) / raw s a = (raw t j : ℚ) / raw t a
    simpa only [mem_refBlock.mp hj] using (hs.ratio_eq j).symm.trans (ht.ratio_eq j)
  exact first_record_of_balanced hP s t (exit_eq_of_class hP s t π (zeroBlocks s hs) (zeroBlocks t ht) ratios)
    (balanced_of_fixed_exit hP s.hv s.hx.1 s.hy.1 s.hz.1 t.hx.1 t.hy.1 t.hz.1 π (zeroBlocks s hs) ratios)

/-- If a class determines an observable, choose a representative for each
realized value of the observable and inject those values into the classes. -/
private theorem card_image_le_classes {A C F : Type*} [DecidableEq C] [DecidableEq F]
    (t : Finset A) (f : A → F) (c : t → C) (h : ∀ i j : t, c i = c j → f i.val = f j.val) :
    (t.image f).card ≤ (univ.image c).card := by
  classical
  have rep (q : t.image f) : ∃ i : t, f i.val = q.val := by
    obtain ⟨a, ha, he⟩ := mem_image.mp q.2
    exact ⟨⟨a, ha⟩, he⟩
  choose i hi using rep
  apply card_le_card_of_injective (f := fun q => (⟨c (i q), mem_image_of_mem _ (mem_univ _)⟩ : univ.image c))
  intro q q' he
  exact Subtype.ext (((hi q).symm.trans (h _ _ (congrArg Subtype.val he))).trans (hi q'))

/-- Pass any single-block count through the labelled partitions and first-record
rigidity. No support or height hypothesis on the stripped cofactor is needed. -/
public theorem card_firstRecords_le_of_sampleBlockCount {P : Finset ℕ} {D d B : ℕ}
    (hP : ∀ p ∈ P, Nat.Prime p) (hB : 0 < B)
    (count : SampleBlockCount P (4 * 2^P.card) D (4 * bits d) B) (t : Finset (Sample P D d)) :
    let m := 4 * 2^P.card
    (t.image fun a : Sample P D d => firstRecord a.x a.y a.v).card ≤ m^m * B^m := by
  classical
  let X (i : t) (j : labels P) : ℚ := raw i.val j
  let u (i : t) (j : labels P) := exitScale i.val.v j
  let c (j : labels P) := coefficient P j
  let w (i : t) (j : labels P) := c j * u i j
  let m := Fintype.card (labels P)
  have hX (i j) : 0 < X i j := Nat.cast_pos.mpr (raw_pos _ _)
  have hu (i j) : 0 < u i j ∧ u i j ≤ 2^D := scale_bounds i.val j
  have hw (i j) : w i j ≠ 0 :=
    mul_ne_zero (coefficient_ne_zero hP j.property) (Nat.cast_ne_zero.mpr (hu i j).1.ne')
  have count' : SampleBlockCount P m D (4 * bits d) B := by
    simpa only [m, Fintype.card_coe, card_labels] using count
  obtain ⟨rec, hr, hc, -⟩ := exists_block_records X w hX hw (fun i => sample_sum hP i.val) hB
    (count_block count' X u c (fun i j => (hX i j).ne') hu (fun i j a => sample_ratios hP i.val j a))
  calc
    _ ≤ (univ.image rec).card := by
      apply card_image_le_classes
      intro i j he
      exact determines_first hP i.val j.val (rec i) (hr i) (he ▸ hr j)
    _ ≤ m^m * B^m := hc
    _ = _ := by simp [m]

/-- The finite-height instance of the labelled class bound. In particular `v`
costs no additional counting factor. -/
public theorem localCount : LocalCount := by
  classical
  intro P D d hP t
  let m := 4 * 2^P.card
  let L := 4 * bits d
  refine card_firstRecords_le_of_sampleBlockCount (B := unitBound m P.card D L) hP
    (by unfold unitBound; positivity) ?_ t
  intro k hk ref c V hV
  apply le_trans _ (unitBound_mono hk P.card D L)
  apply card_normalized_unit_solutions_le P hP ref c
  intro x hx
  obtain ⟨hr, hrat, u, hu, hn⟩ := hV x hx
  exact ⟨hr, hrat, fun j => u j, fun j => ⟨Nat.cast_ne_zero.mpr (hu j).1.ne',
    by simp [naiveHeight, (hu j).2, Nat.one_le_two_pow]⟩, hn⟩

end Aliquot.Loss
