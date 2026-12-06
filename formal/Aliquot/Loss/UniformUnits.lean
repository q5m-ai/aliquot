module

public import Aliquot.Loss.DensityData
public import Aliquot.Loss.UnitCount
import Aliquot.Loss.LocalCount
import Aliquot.Loss.WeightedCheap
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! # From a uniform rational unit count to a uniform run bound

In a `Sample P 0 d`, `0 < v ≤ 1` forces the multiplier and every label scale
to be one. A height-independent count for fixed-coefficient blocks would bound the number of
first records, independently of the common outside part and of the primes.
`UniformUnitBound` is an explicit hypothesis, not a result of the finite-height count.
-/

public section

namespace Aliquot.Loss

open Finset
open scoped Classical

/-- Uniform bound for normalized, nondegenerate rational unit solutions, used
as a hypothesis below (the fixed-coefficient case of Amoroso–Viada, Thm. 6.2). Only arity and support size are fixed before choosing the bound;
the primes, reference label, coefficients and heights are unrestricted. -/
@[expose] def UniformUnitBound : Prop :=
  ∀ m s : ℕ, ∃ B : ℕ, ∀ P : Finset ℕ, P.card ≤ s → (∀ p ∈ P, Nat.Prime p) →
    ∀ k ≤ m, ∀ (ref : Fin k) (c : Fin k → ℚ) (t : Finset (Fin k → ℚ)),
      (∀ x ∈ t, x ref = 1 ∧ (∀ j, PositivePUnit P (x j)) ∧
        NondegenerateZeroSum (fun j => c j * x j)) → t.card ≤ B

/-- For stationary pairs the same first-record budget works for all heights
and all prime supports of size at most `s`. The arity budget covers the full
label set, not just the number of primes. -/
theorem uniformFirstRecordCount_of_uniformUnitBound (units : UniformUnitBound) (s : ℕ) :
    ∃ F : ℕ, ∀ P : Finset ℕ, P.card ≤ s → (∀ p ∈ P, Nat.Prime p) →
      ∀ (d : ℕ) (t : Finset (Sample P 0 d)),
        (t.image fun a : Sample P 0 d => firstRecord a.x a.y a.v).card ≤ F := by
  let m := 4 * 2^s
  obtain ⟨B, hB⟩ := units m s
  refine ⟨m^m * (B+1)^m, ?_⟩
  intro P hs hP d t
  let mP := 4 * 2^P.card
  have hm : mP ≤ m := Nat.mul_le_mul_left 4 (Nat.pow_le_pow_right (by decide) hs)
  have count : SampleBlockCount P mP 0 (4 * bits d) (B+1) := by
    intro k hk ref c V hV
    apply le_trans _ (Nat.le_succ B)
    apply hB P hs hP k (hk.trans hm) ref c V
    intro x hx
    obtain ⟨hr, hunit, u, hu, hn⟩ := hV x hx
    have one (j) : u j = 1 := le_antisymm (by simpa using (hu j).2) (hu j).1
    exact ⟨hr, fun j => (hunit j).1, by simpa only [one, Nat.cast_one, mul_one] using hn⟩
  calc
    _ ≤ mP^mP * (B+1)^mP := card_firstRecords_le_of_sampleBlockCount hP (Nat.succ_pos B) count t
    _ ≤ m^m * (B+1)^m := Nat.mul_le_mul
      ((Nat.pow_le_pow_left hm _).trans (Nat.pow_le_pow_right (by dsimp [m]; positivity) hm))
      (Nat.pow_le_pow_right (Nat.succ_pos B) hm)

private abbrev code (n : ℕ → ℕ) (j : ℕ) := firstRecord (n j) (n (j+1)) 1

/-- Only the first `l-1` edges of an `l`-step run have both steps of their
sample available. Choose a height *after* fixing this finite run. -/
private theorem card_stationary_records {n : ℕ → ℕ} (hstep : ∀ j, n (j+1) = step (n j))
    (hpos : ∀ j, 0 < n j) {P : Finset ℕ} {F l : ℕ}
    (hF : ∀ (d : ℕ) (t : Finset (Sample P 0 d)),
      (t.image fun a : Sample P 0 d => firstRecord a.x a.y a.v).card ≤ F)
    (hstat : ∀ j < l, outsidePart P (n j) = outsidePart P (n (j+1))) :
    ((range (l-1)).image (code n)).card ≤ F := by
  let d := (range (l+1)).sup n
  have hd : d ≤ bits d := d.lt_two_pow_self.le.trans (Nat.pow_le_pow_right (by decide) (by omega))
  have height (j : ℕ) (hj : j ≤ l) : n j ≤ peak d :=
    (le_sup (f := n) (mem_range_succ_iff.mpr hj)).trans (hd.trans Nat.lt_two_pow_self.le)
  let I := range (l-1)
  have pair (j : I) : ∃ a : Sample P 0 d, firstRecord a.x a.y a.v = code n j := by
    have hj : j.val < l-1 := mem_range.mp j.2
    exact sample_of_pair (hpos _) (hpos _) (hpos _) (hstep j).symm (hstep (j+1)).symm
      (height _ (by omega)) (height _ (by omega)) (height _ (by omega))
      (hstat j (by omega)) (hstat (j+1) (by omega))
  choose a ha using pair
  apply le_trans (card_le_card ?_) (hF d (I.attach.image a))
  intro r hr
  obtain ⟨j, hj, rfl⟩ := mem_image.mp hr
  let k : I := ⟨j, hj⟩
  exact mem_image.mpr ⟨a k, mem_image_of_mem _ (mem_attach I k), ha k⟩

/-- Each valuation in `P` is either its initial value or a right endpoint in
a realized first record. Outside `P` the valuations are fixed. Thus this box
of exponent vectors must hold the first `l` distinct terms. -/
private theorem stationary_length_le {n : ℕ → ℕ} (hpos : ∀ j, 0 < n j) (hinj : Function.Injective n)
    {P : Finset ℕ} {F l : ℕ} (hstat : ∀ j < l, outsidePart P (n j) = outsidePart P (n (j+1)))
    (hR : ((range (l-1)).image (code n)).card ≤ F) : l ≤ (F+1)^P.card := by
  let R := (range (l-1)).image (code n)
  let right (p : P) (c : FirstRecord) := ((c.2.2 p).getD (0,0)).2
  let expVec (j : ℕ) (p : P) := (n j).factorization p
  let E (p : P) := insert (expVec 0 p) (R.image (right p))
  have member (j : ℕ) (hj : j < l) (p : P) : expVec j p ∈ E p := by
    induction j with
    | zero => exact mem_insert_self _ _
    | succ j ih =>
      by_cases he : expVec j p = expVec (j+1) p
      · exact he ▸ ih (by omega)
      · have hc : code n j ∈ R := mem_image_of_mem _ (mem_range.mpr (by omega))
        apply mem_insert_of_mem
        refine mem_image.mpr ⟨_, hc, ?_⟩
        change (n j).factorization p ≠ (n (j+1)).factorization p at he
        simp [right, code, firstRecord, changes, he, expVec]
  have fixed (j : ℕ) (hj : j ≤ l) : outsidePart P (n j) = outsidePart P (n 0) := by
    induction j with
    | zero => rfl
    | succ j ih => exact (hstat j (by omega)).symm.trans (ih (by omega))
  have inj : ∀ j < l, ∀ k < l, expVec j = expVec k → j = k := by
    intro j hj k hk he
    apply hinj
    apply Nat.eq_of_factorization_eq (hpos j).ne' (hpos k).ne'
    intro p
    by_cases hp : p ∈ P
    · exact congrFun he ⟨p, hp⟩
    · simpa only [outsidePart, factorization_part, ite_eq_left hp] using
        congrArg (fun x : ℕ => x.factorization p) ((fixed j hj.le).trans (fixed k hk.le).symm)
  calc
    l ≤ (Fintype.piFinset E).card := le_card_of_inj_on_range expVec
      (fun j hj => Fintype.mem_piFinset.mpr (member j hj)) inj
    _ = ∏ p : P, (E p).card := Fintype.card_piFinset E
    _ ≤ ∏ _p : P, (F+1) := prod_le_prod fun _ _ =>
      (card_insert_le ..).trans (Nat.add_le_add_right (card_image_le.trans hR) 1)
    _ = _ := by simp

/-- Conditional orbit bridge: a uniform rational unit bound gives a positive
run cutoff depending only on the number of omitted primes. -/
theorem uniformRun_of_uniformUnitBound (units : UniformUnitBound) : ∀ s, ∃ r > 0, UniformRun s r := by
  intro s
  obtain ⟨F, hF⟩ := uniformFirstRecordCount_of_uniformUnitBound units s
  let r := (F+1)^s + 1
  refine ⟨r, Nat.succ_pos _, ?_⟩
  intro n hstep hpos hinj P hs hP i
  by_contra! h
  let q (j : ℕ) := n (i+j)
  have stat (j : ℕ) (hj : j < r) : outsidePart P (q j) = outsidePart P (q (j+1)) :=
    h (i+j) (by omega) (Nat.add_lt_add_left hj i)
  have pos (j : ℕ) : 0 < q j := hpos (i+j)
  have inj : Function.Injective q := fun _ _ he => Nat.add_left_cancel (hinj he)
  have records := card_stationary_records (fun j => hstep (i+j)) pos (hF P hs hP) stat
  have len := stationary_length_le pos inj stat records
  exact (Nat.lt_succ_self ((F+1)^s)).not_ge (len.trans (Nat.pow_le_pow_right (Nat.succ_pos F) hs))

end Aliquot.Loss
