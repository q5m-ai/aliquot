module

public import Mathlib.Algebra.GCDMonoid.Finset
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.GCD.Basic
import Mathlib.Tactic.Ring

/-! # An LCM obstruction for power-minus-one divisors

In a short interval of large exponents the numbers `r ^ j - 1` are large,
but any two of them have small gcd. Their LCM therefore grows rapidly with
the number of exponents. All bounds below are in the naturals.
-/

public section

namespace Aliquot.Loss

open Finset

/-- Each index can contribute at most one factor of `B` to the common part of `x`
with the LCM. -/
private theorem gcd_lcm_le_pow {x B : ℕ} (hx : 0 < x) (s : Finset ℕ) (f : ℕ → ℕ)
    (hg : ∀ i ∈ s, x.gcd (f i) ≤ B) : x.gcd (s.lcm f) ≤ B ^ s.card := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    rw [lcm_insert, lcm_eq_nat_lcm, card_insert_of_notMem hi, pow_succ']
    calc
      _ ≤ x.gcd (f i) * x.gcd (s.lcm f) := Nat.le_of_dvd
        (Nat.mul_pos (Nat.gcd_pos_of_pos_left _ hx) (Nat.gcd_pos_of_pos_left _ hx))
        ((Nat.gcd_dvd_gcd_of_dvd_right x (Nat.lcm_dvd_mul _ _)).trans (gcd_mul_dvd_mul_gcd x _ _))
      _ ≤ _ := Nat.mul_le_mul (hg i (mem_insert_self ..)) (ih fun j hj => hg j (mem_insert_of_mem hj))

/-- The exponent gcd divides the nonzero difference of the two indices. -/
private theorem gcd_le_width {a w i j : ℕ} (hi : i ∈ Ico a (a + w)) (hj : j ∈ Ico a (a + w))
    (hne : i ≠ j) : i.gcd j ≤ w := by
  obtain ⟨hi₁, hi₂⟩ := mem_Ico.mp hi
  obtain ⟨hj₁, hj₂⟩ := mem_Ico.mp hj
  rcases lt_or_gt_of_ne hne with h | h
  · have := Nat.le_of_dvd (Nat.sub_pos_of_lt h)
      (Nat.dvd_sub (Nat.gcd_dvd_right i j) (Nat.gcd_dvd_left i j))
    omega
  · have := Nat.le_of_dvd (Nat.sub_pos_of_lt h)
      (Nat.dvd_sub (Nat.gcd_dvd_left i j) (Nat.gcd_dvd_right i j))
    omega

/-- In a block of width `w` with exponents greater than `m`, each new exponent
contributes a factor of at least `r ^ (m - w ^ 2)` to the LCM. -/
theorem pow_le_lcm_pow_sub_one {r a w m : ℕ} (hr : 2 ≤ r) (hwm : w ^ 2 ≤ m)
    (s : Finset ℕ) (hs : s ⊆ Ico a (a + w)) (hm : ∀ j ∈ s, m < j) :
    r ^ (s.card * (m - w ^ 2)) ≤ s.lcm (fun j => r ^ j - 1) := by
  let f (j : ℕ) := r ^ j - 1
  change r ^ (s.card * (m - w ^ 2)) ≤ s.lcm f
  have hr₀ : 0 < r := by omega
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    obtain ⟨hiI, hsI⟩ := insert_subset_iff.mp hs
    have hind := ih hsI fun j hj => hm j (mem_insert_of_mem hj)
    have hbase : r ^ m ≤ f i := by
      have := Nat.pow_lt_pow_right hr (hm i (mem_insert_self ..))
      dsimp [f]; omega
    have hipos : 0 < f i := (Nat.pow_pos hr₀).trans_le hbase
    have hcard : s.card ≤ w := by simpa using card_le_card hsI
    have hg : (f i).gcd (s.lcm f) ≤ r ^ (w ^ 2) := calc
      _ ≤ (r ^ w) ^ s.card := gcd_lcm_le_pow hipos s f fun j hj => by
        change (r ^ i - 1).gcd (r ^ j - 1) ≤ r ^ w
        rw [Nat.pow_sub_one_gcd_pow_sub_one]
        exact (Nat.sub_le ..).trans (Nat.pow_le_pow_right hr₀
          (gcd_le_width hiI (hsI hj) (fun heq => hi (heq ▸ hj))))
      _ ≤ (r ^ w) ^ w := Nat.pow_le_pow_right (Nat.pow_pos hr₀) hcard
      _ = r ^ (w ^ 2) := by rw [← pow_mul, sq]
    have hstep : (f i).gcd (s.lcm f) * r ^ (m - w ^ 2) ≤ f i := calc
      _ ≤ r ^ (w ^ 2) * r ^ (m - w ^ 2) := Nat.mul_le_mul_right _ hg
      _ = r ^ m := by rw [← pow_add, Nat.add_sub_of_le hwm]
      _ ≤ f i := hbase
    rw [card_insert_of_notMem hi, Nat.succ_mul, pow_add, lcm_insert, lcm_eq_nat_lcm]
    refine Nat.le_of_mul_le_mul_left ?_ (Nat.gcd_pos_of_pos_left (s.lcm f) hipos)
    rw [Nat.gcd_mul_lcm]
    calc
      _ = ((f i).gcd (s.lcm f) * r ^ (m - w ^ 2)) * r ^ (s.card * (m - w ^ 2)) := by ac_rfl
      _ ≤ _ := Nat.mul_le_mul hstep hind

private theorem card_block_le {A h r Y a : ℕ} (hh : 2 ≤ h) (hr : 2 ≤ r) (hY₀ : 0 < Y)
    (hY : Y ≤ 2 ^ (A * h ^ 6)) (ha : h ^ 5 < a) :
    ((Ico a (a + h ^ 2)).filter fun j => r ^ j - 1 ∣ Y).card ≤ 2 * A * h := by
  let s := (Ico a (a + h ^ 2)).filter fun j => r ^ j - 1 ∣ Y
  change s.card ≤ 2 * A * h
  have hs : s ⊆ Ico a (a + h ^ 2) := filter_subset _ _
  have hm : ∀ j ∈ s, h ^ 5 < j := fun j hj => ha.trans_le (mem_Ico.mp (hs hj)).1
  have hh₄ : 2 * h ^ 4 ≤ h ^ 5 := by
    simpa only [pow_succ' h 4] using Nat.mul_le_mul_right (h ^ 4) hh
  have hwm : (h ^ 2) ^ 2 ≤ h ^ 5 := by rw [← pow_mul]; change h ^ 4 ≤ h ^ 5; omega
  have hlower : 2 ^ (s.card * (h ^ 5 - h ^ 4)) ≤ Y := calc
    _ ≤ r ^ (s.card * (h ^ 5 - h ^ 4)) := Nat.pow_le_pow_left hr _
    _ ≤ s.lcm (fun j => r ^ j - 1) := by
      simpa only [← pow_mul] using pow_le_lcm_pow_sub_one hr hwm s hs hm
    _ ≤ Y := Nat.le_of_dvd hY₀ (lcm_dvd fun j hj => (mem_filter.mp hj).2)
  have he := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp (hlower.trans hY)
  refine Nat.le_of_mul_le_mul_right ?_ (Nat.pow_pos (n := 5) (by omega : 0 < h))
  calc
    s.card * h ^ 5 ≤ s.card * (2 * (h ^ 5 - h ^ 4)) := Nat.mul_le_mul_left _ (by omega)
    _ = 2 * (s.card * (h ^ 5 - h ^ 4)) := by ac_rfl
    _ ≤ 2 * (A * h ^ 6) := Nat.mul_le_mul_left _ he
    _ = 2 * A * h * h ^ 5 := by ring

/-- At most `(2*A + 1) * h^5` positive exponents `j ≤ h^6 + 1` can have
`r ^ j - 1` dividing a single positive `Y ≤ 2 ^ (A * h^6)`. -/
theorem card_pow_sub_one_dvd_le {A h r Y : ℕ} (hh : 2 ≤ h) (hr : 2 ≤ r) (hY₀ : 0 < Y)
    (hY : Y ≤ 2 ^ (A * h ^ 6)) :
    ((Icc 1 (h ^ 6 + 1)).filter fun j => r ^ j - 1 ∣ Y).card ≤ (2 * A + 1) * h ^ 5 := by
  let start := h ^ 5 + 1
  let block (b : ℕ) := (Ico (start + b * h ^ 2) (start + b * h ^ 2 + h ^ 2)).filter
    fun j => r ^ j - 1 ∣ Y
  have hpos : 0 < h := by omega
  have hw : 0 < h ^ 2 := Nat.pow_pos hpos
  have cover : ((Icc 1 (h ^ 6 + 1)).filter fun j => r ^ j - 1 ∣ Y) ⊆
      Icc 1 (h ^ 5) ∪ (range (h ^ 4)).biUnion block := by
    intro j hj
    obtain ⟨hI, hd⟩ := mem_filter.mp hj
    obtain ⟨h₁, hu⟩ := mem_Icc.mp hI
    by_cases hsmall : j ≤ h ^ 5
    · exact mem_union_left _ (mem_Icc.mpr ⟨h₁, hsmall⟩)
    let d := j - start
    have dlt : d < h ^ 6 := by
      have := Nat.pow_pos (n := 5) hpos
      dsimp [d, start]; omega
    have hb : d / h ^ 2 ∈ range (h ^ 4) :=
      mem_range.mpr ((Nat.div_lt_iff_lt_mul hw).2 (by rw [← pow_add]; exact dlt))
    refine mem_union_right _ (mem_biUnion.mpr ⟨_, hb, mem_filter.mpr ⟨mem_Ico.mpr ?_, hd⟩⟩)
    obtain ⟨hlo, hhi⟩ := (Nat.div_eq_iff hw).mp (rfl : d / h ^ 2 = d / h ^ 2)
    have heq : start + d = j := Nat.add_sub_of_le (by dsimp [start]; omega)
    constructor <;> omega
  have blocks := (range (h ^ 4)).card_biUnion_le_card_mul block (2 * A * h) fun b _ =>
    card_block_le hh hr hY₀ hY (a := start + b * h ^ 2) (by dsimp [start]; omega)
  calc
    _ ≤ _ := card_le_card cover
    _ ≤ (Icc 1 (h ^ 5)).card + ((range (h ^ 4)).biUnion block).card := card_union_le ..
    _ ≤ h ^ 5 + h ^ 4 * (2 * A * h) := by simpa using Nat.add_le_add_left blocks (h ^ 5)
    _ = (2 * A + 1) * h ^ 5 := by ring

end Aliquot.Loss
