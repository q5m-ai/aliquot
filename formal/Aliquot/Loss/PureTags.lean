module

public import Aliquot.Loss.PureData
public import Mathlib.NumberTheory.Padics.PadicVal.Basic

/-! # Propagation of weighted prime valuations on three tags -/

@[expose] public section

namespace Aliquot.Loss.Pure

open Finset

/-- If no proper nonempty set of the three tags is closed under exchanges, a
bound on changes along exchanges propagates from the zero tag in at most two
steps. The sets `ball n` count tags, not columns. -/
theorem threeTag_spread {B J : Type*} (left : B → Fin 3) (right : J → Fin 3)
    (exchange : B → J → Prop)
    (hcut : ∀ S : Finset (Fin 3), S.Nonempty → S ≠ univ →
      ¬ ∀ b c, exchange b c → (left b ∈ S ↔ right c ∈ S))
    (f : Fin 3 → ℝ) (hf : f 0 = 0) {H : ℝ} (hH : 0 ≤ H)
    (hedge : ∀ b c, exchange b c → |f (left b) - f (right c)| ≤ H) :
    ∀ v, |f v| ≤ 2 * H := by
  classical
  let ball (n : ℕ) := univ.filter (fun v => |f v| ≤ (n : ℝ) * H)
  have mem (v n) : v ∈ ball n ↔ |f v| ≤ (n : ℝ) * H := by simp [ball]
  have root (n) : 0 ∈ ball n := (mem ..).mpr (by rw [hf, abs_zero]; positivity)
  have mono (n) : ball n ⊆ ball (n+1) := fun v hv => (mem ..).mpr <|
    ((mem ..).mp hv).trans (by rw [Nat.cast_add_one, add_one_mul]; linarith)
  have step (n) (hn : ball n ≠ univ) : (ball n).card < (ball (n+1)).card := by
    apply card_lt_card ((mono n).ssubset_of_ne ?_)
    intro he
    apply hcut _ ⟨0, root n⟩ hn
    have hop (a b : Fin 3) (hab : |f a - f b| ≤ H) (hb : b ∈ ball n) : a ∈ ball n := by
      rw [he, mem, Nat.cast_add_one, add_one_mul]
      linarith [(mem ..).mp hb, abs_sub_abs_le_abs_sub (f a) (f b)]
    intro b c hbc
    have h := hedge b c hbc
    exact ⟨hop _ _ ((abs_sub_comm ..).trans_le h), hop _ _ h⟩
  have full : ball 2 = univ := by
    by_contra h2
    have h1 : ball 1 ≠ univ := fun he => h2 (eq_univ_of_forall fun v => mono 1 (he ▸ mem_univ v))
    have h0 : ball 0 ≠ univ := fun he => h1 (eq_univ_of_forall fun v => mono 0 (he ▸ mem_univ v))
    have hpos := card_pos.mpr ⟨0, root 0⟩
    have hlt : (ball 2).card < 3 := (card_lt_iff_ne_univ _).mpr h2
    have hs₀ : (ball 0).card < (ball 1).card := step 0 h0
    have hs₁ : (ball 1).card < (ball 2).card := step 1 h1
    omega
  intro v
  simpa using (mem v 2).mp (full ▸ mem_univ v)

/-- Real, logarithmically weighted `p`-valuation; used only on nonzero exchange
coefficients and positive row entries in the rank argument. -/
noncomputable def primeWeight (p : ℕ) (q : ℚ) : ℝ :=
  (padicValRat p q : ℝ) * Real.log (p : ℝ)

theorem primeWeight_exchange {p : ℕ} (hp : p.Prime) {a u v : ℚ}
    (ha : a ≠ 0) (hu : u ≠ 0) (hv : v ≠ 0) :
    primeWeight p (a * u / v) = primeWeight p a + primeWeight p u - primeWeight p v := by
  let _ : Fact p.Prime := ⟨hp⟩
  simp only [primeWeight, padicValRat.div (mul_ne_zero ha hu) hv, padicValRat.mul ha hu,
    Int.cast_sub, Int.cast_add, sub_mul, add_mul]

variable {P : Finset ℕ} {N : ℕ}

private theorem val_source (w : Segment P N) (i : ℕ) (p : P) (Q : Finset P) :
    padicValRat p (row w i (some Q)) = if p ∈ Q then ((w.x i).factorization p : ℤ) else 0 := by
  classical
  have hp := w.prime p p.property
  let _ : Fact p.val.Prime := ⟨hp⟩
  have hn (q : P) : (powerAt (w.x i) q : ℚ) ≠ 0 :=
    Nat.cast_ne_zero.mpr (pow_ne_zero _ (w.prime q q.property).ne_zero)
  change padicValRat p (∏ q ∈ Q, (powerAt (w.x i) q : ℚ)) = _
  induction Q using Finset.induction_on with
  | empty => simp
  | insert q Q hq ih =>
    rw [prod_insert hq, padicValRat.mul (hn _) (prod_ne_zero_iff.mpr fun k _ => hn k), ih]
    rw [padicValRat.of_nat, Nat.multiplicity_eq_factorization hp, powerAt,
      (w.prime q q.property).factorization_pow]
    by_cases h : p = q
    · subst q; simp [hq]
    · have hne : (p : ℕ) ≠ q := fun he => h (Subtype.ext he)
      simp [Finsupp.single_eq_of_ne hne, h]

/-- The displacement of a source column is the source displacement at `p` or
zero, according to whether the column contains `p`. -/
theorem primeWeight_source_sub (w : Segment P N) (i j : ℕ) (p : P) (Q : Finset P) :
    primeWeight p (row w i (some Q)) - primeWeight p (row w j (some Q)) =
      if p ∈ Q then disp w i j p else 0 := by
  classical
  simp only [primeWeight, val_source, disp, sub_mul]
  split_ifs <;> simp

/-- The target column records the displacement at the successor. -/
theorem primeWeight_target_sub (w : Segment P N) (i j : ℕ) (p : P) :
    primeWeight p (row w i none) - primeWeight p (row w j none) = disp w (i+1) (j+1) p := by
  simp [primeWeight, row, disp, Nat.multiplicity_eq_factorization (w.prime p p.property), sub_mul]

end Aliquot.Loss.Pure
