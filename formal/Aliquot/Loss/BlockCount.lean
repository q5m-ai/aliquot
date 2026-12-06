module

public import Mathlib.Algebra.Order.Field.Rat
public import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Order.Minimal
import Mathlib.Order.Partition.Finpartition

/-! # From nondegenerate subsums to labelled block records

A record keeps the reference label of every term and its monomial divided by the
reference monomial. The weights are used to choose minimal vanishing blocks, but
are **not** recorded. The only counting input to `exists_block_records` is a bound
on `normalizedBlockVectors` for each fixed subset and reference in that subset.
-/

@[expose] public section

namespace Aliquot.Loss

open Finset
open scoped Classical

variable {I J : Type*}

/-- A nonempty zero subsum with no nonempty proper zero subsum. -/
structure MinimallyVanishesOn (t : J → ℚ) (U : Finset J) : Prop where
  nonempty : U.Nonempty
  sum_eq_zero : ∑ j ∈ U, t j = 0
  proper : ∀ V ⊂ U, V.Nonempty → ∑ j ∈ V, t j ≠ 0

/-- Normalize only the monomials, and only on `U`. -/
def normalizeOn (x : J → ℚ) (U : Finset J) (a : J) : U → ℚ := fun j => x j / x a

/-- All distinct normalized vectors on the specified block, over all rows for
which that block is minimal. This does not depend on any choice of partition. -/
noncomputable def normalizedBlockVectors [Fintype I] (X w : I → J → ℚ) (U : Finset J) (a : J) :
    Finset (U → ℚ) :=
  (univ.filter fun i => MinimallyVanishesOn (fun j => w i j * X i j) U).image
    (fun i => normalizeOn (X i) U a)

theorem mem_normalizedBlockVectors [Fintype I] {X w : I → J → ℚ} {U : Finset J} {a : J}
    {v : U → ℚ} : v ∈ normalizedBlockVectors X w U a ↔
      ∃ i, MinimallyVanishesOn (fun j => w i j * X i j) U ∧ normalizeOn (X i) U a = v := by
  simp [normalizedBlockVectors]

/-- The block indexed by `a` in a reference-label map. Unused labels index empty blocks. -/
noncomputable def refBlock [Fintype J] (ref : J → J) (a : J) : Finset J :=
  univ.filter fun j => ref j = a

@[simp] theorem mem_refBlock [Fintype J] {ref : J → J} {a j : J} :
    j ∈ refBlock ref a ↔ ref j = a := by simp [refBlock]

/-- Record data: the reference of each label and its ratio to that reference.
`ForRow` below certifies that the references encode a partition into zero subsums. -/
@[ext] structure BlockRecord (J : Type*) where
  ref : J → J
  ratio : J → ℚ

/-- `ref_fixed` makes the nonempty blocks precisely the fibers over fixed points,
with the reference in its own block. With nonzero terms no such block is a singleton. -/
structure BlockRecord.ForRow [Fintype J] (r : BlockRecord J) (x w : J → ℚ) : Prop where
  ref_fixed : ∀ j, r.ref (r.ref j) = r.ref j
  minimal : ∀ a, r.ref a = a → MinimallyVanishesOn (fun j => w j * x j) (refBlock r.ref a)
  block_size : ∀ a, r.ref a = a → 1 < (refBlock r.ref a).card
  ratio_eq : ∀ j, r.ratio j = x j / x (r.ref j)

/-- Remove a minimal nonempty zero subsum and partition the zero-sum remainder. -/
private theorem exists_minimal_partition [DecidableEq J] (t : J → ℚ) (S : Finset J)
    (hz : ∑ j ∈ S, t j = 0) :
    ∃ P : Finpartition S, ∀ U ∈ P.parts, MinimallyVanishesOn t U := by
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    obtain rfl | hS := S.eq_empty_or_nonempty
    · exact ⟨Finpartition.empty _, by simp⟩
    obtain ⟨U, hUS, hU⟩ := exists_minimal_le_of_wellFoundedLT
      (fun V : Finset J => V.Nonempty ∧ ∑ j ∈ V, t j = 0) S ⟨hS, hz⟩
    obtain ⟨hne, hzero⟩ := hU.prop
    have hrest : ∑ j ∈ S \ U, t j = 0 := by rw [sum_sdiff_eq_sub hUS, hz, hzero, sub_zero]
    obtain ⟨P, hP⟩ := ih _ (sdiff_ssubset hUS hne) hrest
    refine ⟨P.extend hne.ne_empty disjoint_sdiff_self_left (sdiff_sup_cancel hUS), ?_⟩
    intro V hV
    rcases mem_insert.mp hV with rfl | hV
    · exact ⟨hne, hzero, fun W hW hne' hz' => hU.not_prop_of_lt hW ⟨hne', hz'⟩⟩
    · exact hP V hV

private theorem exists_record_for_row [Fintype J] (x w : J → ℚ) (hx : ∀ j, 0 < x j)
    (hw : ∀ j, w j ≠ 0) (hz : ∑ j, w j * x j = 0) : ∃ r : BlockRecord J, r.ForRow x w := by
  classical
  obtain ⟨P, hP⟩ := exists_minimal_partition (fun j => w j * x j) univ hz
  let part (j : J) : P.parts := ⟨P.part j, P.part_mem.mpr (mem_univ j)⟩
  -- Choose the anchor as a function of the part, not of the label within it.
  choose anchor hanchor using fun U : P.parts => P.nonempty_of_mem_parts U.2
  let ref (j : J) := anchor (part j)
  have href (j : J) : P.part (ref j) = P.part j := P.part_eq_of_mem (part j).2 (hanchor (part j))
  have hblock (a : J) (ha : ref a = a) : refBlock ref a = P.part a := by
    ext j
    rw [mem_refBlock, ← P.part_eq_iff_mem (part a).2]
    constructor
    · intro hj; rw [← href j, hj]
    · intro hj; exact (congrArg anchor (Subtype.ext hj)).trans ha
  have hmin (a : J) (ha : ref a = a) :
      MinimallyVanishesOn (fun j => w j * x j) (refBlock ref a) := hblock a ha ▸ hP _ (part a).2
  refine ⟨⟨ref, fun j => x j / x (ref j)⟩, fun j => congrArg anchor (Subtype.ext (href j)),
    hmin, ?_, fun _ => rfl⟩
  intro a ha
  have hm := hmin a ha
  refine lt_of_le_of_ne (card_pos.mpr hm.nonempty) ?_
  intro he
  obtain ⟨j, hj⟩ := card_eq_one.mp he.symm
  exact mul_ne_zero (hw j) (hx j).ne' (by simpa [hj] using hm.sum_eq_zero)

variable [Fintype I] [Fintype J]

private theorem card_block_records_le (X w : I → J → ℚ) {B : ℕ} (hB : 1 ≤ B)
    (hcount : ∀ (U : Finset J) (a : J), a ∈ U → (normalizedBlockVectors X w U a).card ≤ B)
    (rec : I → BlockRecord J) (hr : ∀ i, (rec i).ForRow (X i) (w i)) :
    (univ.image rec).card ≤ Fintype.card J ^ Fintype.card J * B ^ Fintype.card J := by
  classical
  -- Overcount by allowing all reference maps. For a realized map its fixed
  -- points index the blocks; pad every other factor with a single dummy vector.
  let choices (f : J → J) (a : J) : Finset (refBlock f a → ℚ) :=
    if f a = a then normalizedBlockVectors X w (refBlock f a) a else {0}
  let assemble (f : J → J) (v : ∀ a, refBlock f a → ℚ) : BlockRecord J :=
    ⟨f, fun j => v (f j) ⟨j, mem_refBlock.mpr rfl⟩⟩
  let candidates (f : J → J) := (Fintype.piFinset (choices f)).image (assemble f)
  have hsub : univ.image rec ⊆ univ.biUnion candidates := by
    intro r hr'
    obtain ⟨i, -, rfl⟩ := mem_image.mp hr'
    let f := (rec i).ref
    let v (a : J) : refBlock f a → ℚ := if f a = a then normalizeOn (X i) (refBlock f a) a else 0
    refine mem_biUnion.mpr ⟨f, mem_univ _, mem_image.mpr ⟨v, Fintype.mem_piFinset.mpr ?_, ?_⟩⟩
    · intro a
      by_cases ha : f a = a
      · simp only [v, choices, ite_eq_left ha]
        exact mem_normalizedBlockVectors.mpr ⟨i, (hr i).minimal a ha, rfl⟩
      · simp [v, choices, ha]
    · apply BlockRecord.ext
      · rfl
      · funext j
        simpa only [assemble, v, f, ite_eq_left ((hr i).ref_fixed j), normalizeOn]
          using ((hr i).ratio_eq j).symm
  have hchoices (f : J → J) (a : J) : (choices f a).card ≤ B := by
    by_cases ha : f a = a
    · simpa only [choices, ite_eq_left ha] using hcount (refBlock f a) a (mem_refBlock.mpr ha)
    · simpa [choices, ha] using hB
  have hcand (f : J → J) : (candidates f).card ≤ B ^ Fintype.card J := calc
    _ ≤ (Fintype.piFinset (choices f)).card := card_image_le
    _ = ∏ a, (choices f a).card := Fintype.card_piFinset _
    _ ≤ _ := by simpa only [card_univ] using prod_le_pow_card univ _ B fun a _ => hchoices f a
  calc
    _ ≤ _ := card_le_card hsub
    _ ≤ _ := card_biUnion_le
    _ ≤ ∑ _f : J → J, B ^ Fintype.card J := sum_le_sum fun f _ => hcand f
    _ = _ := by simp

/-- Compose a uniform count for a *single minimal block* with a partition of each
zero-sum row. Equality of records preserves cancellation in the first row and
identifies the unweighted monomial ratios throughout each block. The bound
counts distinct records, not rows; the weights may vary even within a fiber. -/
theorem exists_block_records (X w : I → J → ℚ) (hX : ∀ i j, 0 < X i j) (hw : ∀ i j, w i j ≠ 0)
    (hz : ∀ i, ∑ j, w i j * X i j = 0) {B : ℕ} (hB : 1 ≤ B)
    (hcount : ∀ (U : Finset J) (a : J), a ∈ U → (normalizedBlockVectors X w U a).card ≤ B) :
    ∃ rec : I → BlockRecord J, (∀ i, (rec i).ForRow (X i) (w i)) ∧
      (univ.image rec).card ≤ Fintype.card J ^ Fintype.card J * B ^ Fintype.card J ∧
      ∀ i i', rec i = rec i' → ∀ a, (rec i).ref a = a →
        (∑ j ∈ refBlock (rec i).ref a, w i j * X i j) = 0 ∧
        ∀ j ∈ refBlock (rec i).ref a, X i j / X i a = X i' j / X i' a := by
  choose rec hr using fun i => exists_record_for_row (X i) (w i) (hX i) (hw i) (hz i)
  refine ⟨rec, hr, card_block_records_le X w hB hcount rec hr, ?_⟩
  intro i i' he a ha
  have hr' : (rec i).ForRow (X i') (w i') := he ▸ hr i'
  refine ⟨((hr i).minimal a ha).sum_eq_zero, fun j hj => ?_⟩
  rw [← mem_refBlock.mp hj, ← (hr i).ratio_eq j, ← hr'.ratio_eq j]

end Aliquot.Loss
