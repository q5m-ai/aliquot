module

public import Aliquot.Loss.PureData
public import Aliquot.Loss.Expansion
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

/-! # The original row equation and its nonvanishing restrictions

The full source monomial has an extra coefficient `-1`, from the subtracted
source in the recurrence. It disappears on a face as soon as there is a
forbidden prime. Expanding with the disallowed local factors set to zero
computes the restricted equation without enumerating that face.
-/

@[expose] public section

namespace Aliquot.Loss.Pure

open Finset
open scoped ArithmeticFunction.sigma Classical

variable {P : Finset ℕ} {N : ℕ}

/-- The selected local factor in the cleared divisor-sum polynomial. -/
noncomputable def eulerVar (n p : ℕ) : ℚ := p * (powerAt n p : ℚ)

theorem one_lt_eulerVar (n : ℕ) {p : ℕ} (hp : p.Prime) : 1 < eulerVar n p := by
  have h : 1 < p ^ (n.factorization p + 1) := Nat.one_lt_pow (Nat.succ_ne_zero _) hp.one_lt
  unfold eulerVar
  exact_mod_cast (show 1 < p * powerAt n p by simpa [powerAt, pow_succ'] using h)

/-- Reconstruct the entire supported source from the monomial on `univ`. -/
theorem prod_powerAt_of_supported {n : ℕ} (hn : Record.Supported P n) :
    (∏ p : P, powerAt n p) = n := by
  rw [prod_coe_sort]
  exact ((Nat.prod_primeFactors_pow_factorization hn.1.ne').trans <|
    prod_subset hn.2 fun p _ hp => by simp [n.factorization.notMem_support_iff.mp hp]).symm

theorem row_some_univ (w : Segment P N) {i : ℕ} (hi : i ≤ N) :
    row w i (some univ) = w.x i := by
  change (∏ p : P, (powerAt (w.x i) p : ℚ)) = (w.x i : ℚ)
  exact_mod_cast prod_powerAt_of_supported (w.supp i hi)

/-- Euler's identity in the `↑P` indexing used by `row`: extra support primes
have exponent zero and geometric sum one. -/
theorem prod_eulerVar_sub_one {n : ℕ} (hn : Record.Supported P n) :
    (∏ p : P, (eulerVar n p - 1)) = (σ 1 n : ℚ) * ∏ p : P, ((p.val : ℚ) - 1) := by
  have sig : (σ 1 n : ℚ) = ∏ p : P, ∑ k ∈ range (n.factorization p + 1), (p.val : ℚ)^k := by
    rw [prod_coe_sort P (fun p => ∑ k ∈ range (n.factorization p + 1), (p : ℚ)^k),
      ArithmeticFunction.sigma_eq_prod_primeFactors_sum_range_factorization_pow_mul hn.1.ne']
    push_cast
    simp only [mul_one]
    exact prod_subset hn.2 fun p _ hp => by simp [n.factorization.notMem_support_iff.mp hp]
  rw [sig, ← prod_mul_distrib]
  apply prod_congr rfl; intro p _
  rw [geom_sum_mul]
  simp [eulerVar, powerAt, pow_succ']

/-- Common factor of the terms coming from `A * σ 1`. -/
noncomputable def rowScale (w : Segment P N) : ℚ := w.A / ∏ p : P, ((p.val : ℚ) - 1)

private theorem den_pos (w : Segment P N) : 0 < ∏ p : P, ((p.val : ℚ) - 1) :=
  prod_pos fun p _ => sub_pos.mpr (by exact_mod_cast (w.prime p p.2).one_lt)

theorem rowScale_pos (w : Segment P N) : 0 < rowScale w :=
  div_pos (lt_of_lt_of_le zero_lt_one w.one_le) (den_pos w)

private theorem scaled_euler (w : Segment P N) {n : ℕ} (hn : Record.Supported P n) :
    rowScale w * ∏ p : P, (eulerVar n p - 1) = w.A * (σ 1 n : ℚ) := by
  rw [rowScale, prod_eulerVar_sub_one hn, mul_comm (σ 1 n : ℚ), ← mul_assoc,
    div_mul_cancel₀ _ (den_pos w).ne']

/-- Coefficients of the unnormalized equation on the labelled columns. Only the
full source monomial gets the subtraction of `x`, and the target gets `-1`. -/
noncomputable def g (w : Segment P N) : Col P → ℚ
  | none => -1
  | some Q => rowScale w * Expansion.subsetCoeff P (Q.map (.subtype _)) - if Q = univ then 1 else 0

@[simp] theorem g_none (w : Segment P N) : g w none = -1 := rfl

private theorem term_some (w : Segment P N) (i : ℕ) (Q : Finset P) :
    g w (some Q) * row w i (some Q) =
      rowScale w * ((∏ p ∈ Q, eulerVar (w.x i) p) * ∏ _p ∈ Qᶜ, (-1 : ℚ)) -
      if Q = univ then row w i (some Q) else 0 := by
  have hs : Q.map (Function.Embedding.subtype _) ⊆ P := by
    intro p hp; obtain ⟨q, _, rfl⟩ := mem_map.mp hp; exact q.2
  simp only [g, Expansion.subsetCoeff, card_sdiff_of_subset hs, card_map, prod_map,
    Function.Embedding.subtype_apply, row, eulerVar, prod_mul_distrib, prod_const, card_compl,
    Fintype.card_coe, sub_mul, ite_mul, one_mul, zero_mul]
  ring

/-- Every actual edge satisfies the same equation, with nonzero target coefficient. -/
theorem sum_g_row (w : Segment P N) {i : ℕ} (hi : i < N) :
    ∑ c : Col P, g w c * row w i c = 0 := by
  rw [Fintype.sum_option]
  simp_rw [term_some]
  rw [sum_sub_distrib, ← mul_sum, ← Fintype.prod_add, sum_ite_eq']
  simp only [mem_univ, ite_true, row_some_univ w hi.le, ← sub_eq_add_neg,
    scaled_euler w (w.supp i hi.le), g_none]
  change -1 * (w.x (i+1) : ℚ) + (w.A * (σ 1 (w.x i) : ℚ) - w.x i) = 0
  rw [← w.next i hi]; ring

/-- Solved form of the row equation: the target is in the span of the sources. -/
theorem row_target_eq_sum (w : Segment P N) {i : ℕ} (hi : i < N) :
    row w i none = ∑ Q : Finset P, g w (some Q) * row w i (some Q) := by
  have h := sum_g_row w hi
  rw [Fintype.sum_option, g_none, neg_one_mul, neg_add_eq_zero] at h
  exact h

/-- Source columns containing all of `pos` and none of `neg`, never the target. -/
noncomputable def face (pos neg : Finset P) : Finset (Col P) :=
  (univ.filter fun Q : Finset P => pos ⊆ Q ∧ Disjoint Q neg).map Function.Embedding.some

@[simp] theorem some_mem_face {pos neg Q : Finset P} :
    some Q ∈ face pos neg ↔ pos ⊆ Q ∧ Disjoint Q neg := by simp [face]

@[simp] theorem none_not_mem_face (pos neg : Finset P) : none ∉ face pos neg := by simp [face]

/-- The two masks zero out respectively selecting a forbidden variable and
omitting a required one. Thus the usual product-of-sums expansion sums only
over the specified face. -/
private theorem masked_sum (v : P → ℚ) (pos neg : Finset P) :
    (∑ Q : Finset P, if pos ⊆ Q ∧ Disjoint Q neg then
      (∏ p ∈ Q, v p) * ∏ _p ∈ Qᶜ, (-1 : ℚ) else 0) =
    ∏ p : P, ((if p ∉ neg then v p else 0) + (if p ∉ pos then (-1 : ℚ) else 0)) := by
  rw [Fintype.prod_add]
  apply sum_congr rfl; intro Q _
  rw [prod_ite_zero, prod_ite_zero]
  have hsel : (∀ p ∈ Q, p ∉ neg) ↔ Disjoint Q neg :=
    ⟨fun h => disjoint_left.mpr (fun {p} => h p), fun h _ hp => disjoint_left.mp h hp⟩
  have homit : (∀ p ∈ Qᶜ, p ∉ pos) ↔ pos ⊆ Q := by
    constructor
    · intro h p hp; by_contra hQ; exact h p (mem_compl.mpr hQ) hp
    · intro h p hp hp'; exact (mem_compl.mp hp) (h hp')
  simp only [hsel, homit]
  by_cases hp : pos ⊆ Q <;> by_cases hn : Disjoint Q neg <;> simp [hp, hn]

/-- The exact product on a face excluding at least one prime. In particular
there is no correction from the full monomial. -/
theorem sum_face_eq (w : Segment P N) (i : ℕ) (pos neg : Finset P) (hn : neg.Nonempty) :
    (∑ c ∈ face pos neg, g w c * row w i c) = rowScale w * ∏ p : P,
      ((if p ∉ neg then eulerVar (w.x i) p else 0) + (if p ∉ pos then (-1 : ℚ) else 0)) := by
  rw [face, sum_map, ← masked_sum, mul_sum, sum_filter]
  apply sum_congr rfl; intro Q _
  by_cases h : pos ⊆ Q ∧ Disjoint Q neg
  · have hQ : Q ≠ univ := by
      rintro rfl; obtain ⟨q, hq⟩ := hn; exact disjoint_left.mp h.2 (mem_univ q) hq
    simp only [Function.Embedding.some_apply, h.1, h.2, and_self, ite_true, term_some, ite_eq_right hQ,
      sub_zero]
  · simp [h]

/-- The part of a row supported on a mixed-sign face does not satisfy the row
equation. The product proof only needs `neg` nonempty: even when `pos` is
empty, all free local factors are `p X_p - 1 > 0`. -/
theorem sum_face_ne_zero (w : Segment P N) (i : ℕ) {pos neg : Finset P}
    (hn : neg.Nonempty) (hd : Disjoint pos neg) :
    ∑ c ∈ face pos neg, g w c * row w i c ≠ 0 := by
  rw [sum_face_eq w i pos neg hn]
  apply mul_ne_zero (rowScale_pos w).ne'
  refine prod_ne_zero_iff.mpr fun p _ => ?_
  have h := one_lt_eulerVar (w.x i) (w.prime p p.2)
  by_cases hp : p ∈ pos
  · have hn' := disjoint_left.mp hd hp
    simpa [hp, hn'] using (zero_lt_one.trans h).ne'
  · by_cases hn' : p ∈ neg
    · simp [hp, hn']
    · simpa [hp, hn', ← sub_eq_add_neg] using (sub_pos.mpr h).ne'

/-- One-prime tags: `0` omits the prime, `1` contains it, and `2` is the target. -/
noncomputable def tag (p : P) : Col P → Fin 3
  | none => 2
  | some Q => if p ∈ Q then 1 else 0

@[simp] theorem tag_none (p : P) : tag p none = 2 := rfl

@[simp] theorem tag_some (p : P) (Q : Finset P) : tag p (some Q) = if p ∈ Q then 1 else 0 := rfl

/-- Exactly one forced `-1` and all other Euler factors positive. -/
theorem sum_tag_excludes_neg (w : Segment P N) (i : ℕ) (p : P) :
    ∑ c ∈ univ.filter (fun c : Col P => tag p c = 0), g w c * row w i c < 0 := by
  have hf : univ.filter (fun c : Col P => tag p c = 0) = face ∅ {p} := by
    ext c; cases c with
    | none => simp
    | some Q => by_cases h : p ∈ Q <;> simp [h]
  rw [hf, sum_face_eq w i ∅ {p} (singleton_nonempty _)]
  apply mul_neg_of_pos_of_neg (rowScale_pos w)
  rw [← prod_erase_mul univ _ (mem_univ p)]
  apply mul_neg_of_pos_of_neg
  · refine prod_pos fun q hq => ?_
    simpa [(mem_erase.mp hq).1, ← sub_eq_add_neg] using
      sub_pos.mpr (one_lt_eulerVar (w.x i) (w.prime q q.2))
  · norm_num

/-- The unique target contributes minus the positive next term. -/
theorem sum_tag_target_neg (w : Segment P N) {i : ℕ} (hi : i < N) (p : P) :
    ∑ c ∈ univ.filter (fun c : Col P => tag p c = 2), g w c * row w i c < 0 := by
  have hf : univ.filter (fun c : Col P => tag p c = 2) = {none} := by
    ext c; cases c with
    | none => simp
    | some Q => by_cases h : p ∈ Q <;> simp [h]
  rw [hf, sum_singleton, g_none, neg_one_mul, neg_lt_zero]
  change 0 < (w.x (i+1) : ℚ)
  exact_mod_cast (w.supp (i+1) hi).1

/-- No nonempty proper union of the three tag classes cancels. A union
without the contains-tag is strictly negative; if it contains that tag, its
nonempty complement is strictly negative and the whole row sums to zero. -/
theorem sum_tag_ne_zero (w : Segment P N) {i : ℕ} (hi : i < N) (p : P) (S : Finset (Fin 3))
    (hne : S.Nonempty) (hproper : S ≠ univ) :
    ∑ c ∈ univ.filter (fun c : Col P => tag p c ∈ S), g w c * row w i c ≠ 0 := by
  let f := fun c : Col P => g w c * row w i c
  let b := fun k : Fin 3 => ∑ c ∈ univ.filter (fun c : Col P => tag p c = k), f c
  have htotal : (∑ k, b k) = 0 := (sum_fiberwise univ (tag p) f).trans (sum_g_row w hi)
  have neg (T : Finset (Fin 3)) (hneT : T.Nonempty) (h1 : 1 ∉ T) : ∑ k ∈ T, b k < 0 := by
    refine sum_neg (fun k hk => ?_) hneT
    have h : k ≠ 1 := fun e => h1 (e ▸ hk)
    rcases (show k = 0 ∨ k = 2 by omega) with rfl | rfl
    · exact sum_tag_excludes_neg w i p
    · exact sum_tag_target_neg w hi p
  rw [← sum_fiberwise_eq_sum_filter]
  change ∑ k ∈ S, b k ≠ 0
  by_cases h1 : 1 ∈ S
  · have hc : Sᶜ.Nonempty := nonempty_iff_ne_empty.mpr (fun h => hproper ((compl_eq_empty_iff S).mp h))
    have hneg := neg Sᶜ hc (by simpa using h1)
    have hz := (sum_add_sum_compl S b).trans htotal
    linarith
  · exact (neg S hne h1).ne

/-- In particular every individual tag class has nonzero weight. -/
theorem sum_tag_class_ne_zero (w : Segment P N) {i : ℕ} (hi : i < N) (p : P) (k : Fin 3) :
    ∑ c ∈ univ.filter (fun c : Col P => tag p c = k), g w c * row w i c ≠ 0 := by
  have h : ({k} : Finset (Fin 3)) ≠ univ := by
    intro he; have e := congrArg card he; simp at e
  simpa only [mem_singleton] using sum_tag_ne_zero w hi p {k} (singleton_nonempty _) h

end Aliquot.Loss.Pure
