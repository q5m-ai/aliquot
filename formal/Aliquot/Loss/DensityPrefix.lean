module

public import Aliquot.Loss.DensityLevels
import Mathlib.Tactic.Linarith

/-! # Counting changes by a two-step window

A surviving change has a unique first record. A step with a transient change
or an oversized surviving gain spoils at most two windows. The last step has
no second step in the observed prefix and is counted separately.
-/

public section

namespace Aliquot.Loss

open Finset
open scoped Classical

/-- A combinatorial window bound, for any predicate selecting steps whose changed
first records cannot repeat. -/
theorem outsideChanges_le_windows (n : ℕ → ℕ) (T Q : ℕ) (S : Finset ℕ)
    (good : ℕ → Prop) [DecidablePred good]
    (unique : ∀ i ∈ outsideChanges n T S, ∀ j ∈ outsideChanges n T S, good i → good j →
      firstRecord (n i) (n (i+1)) 1 = firstRecord (n j) (n (j+1)) 1 → i = j) :
    (outsideChanges n T S).card ≤ 1 +
      2 * (((range T).filter (fun i => ¬good i)).card +
        ((range T).filter (fun i => good i ∧ Q < outsideFactor S (n i) (n (i+1)))).card) +
      cheapOutsideCount n T Q S := by
  let C := outsideChanges n T S
  let w (i : ℕ) := outsideFactor S (n i) (n (i+1))
  let U := (range T).filter (fun i => ¬good i)
  let V := (range T).filter (fun i => good i ∧ Q < w i)
  let E := U ∪ V
  let W := E.image (fun j : ℕ => j-1)
  let J := (range (T-1)).filter fun i => w i ≤ Q ∧ w (i+1) ≤ Q
  let A := (C ∩ J).filter good
  let r (i : ℕ) := firstRecord (n i) (n (i+1)) 1
  have hc {i} (hi : i ∈ C) : i < T := mem_range.mp (mem_filter.mp hi).1
  have exc (i) (hi : i < T) (he : i ∉ E) : good i ∧ w i ≤ Q := by
    have hU : i ∉ U := fun h => he (mem_union_left _ h)
    have hV : i ∉ V := fun h => he (mem_union_right _ h)
    simp only [U, V, mem_filter, mem_range, hi, true_and, not_not] at hU hV
    exact ⟨hU, le_of_not_gt (fun h => hV ⟨hU,h⟩)⟩
  have cover : C ⊆ insert (T-1) ((E ∪ W) ∪ A) := by
    intro i hi
    have ht := hc hi
    by_cases hlast : i = T-1
    · exact mem_insert.mpr (Or.inl hlast)
    apply mem_insert_of_mem
    by_cases he : i ∈ E
    · exact mem_union_left _ (mem_union_left _ he)
    by_cases he' : i+1 ∈ E
    · apply mem_union_left _ (mem_union_right _ ?_)
      exact mem_image.mpr ⟨i+1,he',Nat.add_sub_cancel ..⟩
    apply mem_union_right _
    exact mem_filter.mpr ⟨mem_inter.mpr ⟨hi,mem_filter.mpr ⟨mem_range.mpr (by omega),
      (exc _ ht he).2, (exc _ (by omega) he').2⟩⟩, (exc _ ht he).1⟩
  have inj : Set.InjOn r A := by
    intro i hi j hj he
    obtain ⟨hi,gi⟩ := mem_filter.mp hi
    obtain ⟨hj,gj⟩ := mem_filter.mp hj
    exact unique _ (mem_inter.mp hi).1 _ (mem_inter.mp hj).1 gi gj he
  have H : A.card ≤ cheapOutsideCount n T Q S := calc
    A.card = (A.image r).card := (card_image_of_injOn inj).symm
    _ ≤ (J.image r).card := card_le_card (image_subset_image fun i hi => (mem_inter.mp (mem_filter.mp hi).1).2)
    _ = _ := rfl
  have e : E.card ≤ U.card + V.card := card_union_le ..
  have w' : W.card ≤ E.card := card_image_le
  have c := (card_le_card cover).trans (card_insert_le ..)
  have h₁ : ((E ∪ W) ∪ A).card ≤ (E ∪ W).card + A.card := card_union_le ..
  have h₂ : (E ∪ W).card ≤ E.card + W.card := card_union_le ..
  change C.card ≤ 1+2*(U.card+V.card)+cheapOutsideCount n T Q S
  omega

/-- Finite-prefix inequality with no restriction on the omitted set or the size
of the terms. Only positivity is used here; the orbit law is used in counting
how many of the cheap records are possible. -/
theorem outsideChanges_le_losses {n : ℕ → ℕ} {T Q : ℕ} (S : Finset ℕ)
    (hpos : ∀ i ≤ T, 0 < n i) (hQ : 1 < Q) :
    ((outsideChanges n T S).card : ℝ) ≤ 1 + 4*(lostCopies n T S : ℝ) +
      2*Real.log (n T)/Real.log Q + cheapOutsideCount n T Q S := by
  classical
  have h := outsideChanges_le_windows n T Q S (Good n T S) (fun _ hi _ hj gi gj =>
    firstRecord_injOn_good_outsideChanges hpos S (mem_filter.mpr ⟨hi,gi⟩) (mem_filter.mpr ⟨hj,gj⟩))
  have bad := card_not_good_le hpos S
  have large := (le_div_iff₀ (Real.log_pos (by exact_mod_cast hQ : 1 < (Q : ℝ)))).mpr
    (card_large_good_mul_log_le hpos S Q)
  have h' := Nat.cast_le (α := ℝ).mpr h
  have b' := Nat.cast_le (α := ℝ).mpr bad
  push_cast at h' b'
  rw [mul_div_assoc]
  linarith only [h', b', large]

end Aliquot.Loss
