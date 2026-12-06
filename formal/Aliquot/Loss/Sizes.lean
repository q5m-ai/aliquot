module

public import Aliquot.Loss.CountingData
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Nat.Log
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Numerical bounds for the local record count

At base `x = d+2`, the exponent needed for the full count, including the pair
choices, is at most `K * (2^9)^k`. For a cheap pair this exponent and the
number of bits of `x` both have square at most `x`, eventually.
-/

public section

namespace Aliquot.Loss

private theorem height_factor_le (d : ℕ) : 2 + Nat.log 2 (4*bits d+1) ≤ (d+2)^3 := by
  have h : 4*bits d+1 ≤ 2^(6*d+3) := by
    rw [bits, pow_add]
    have : 0 < 2^(6*d) := by positivity
    omega
  have hl : Nat.log 2 (4*bits d+1) ≤ 6*d+3 :=
    (Nat.log_mono_right h).trans_eq (Nat.log_pow (by decide) _)
  nlinarith [Nat.zero_le (d^2), Nat.zero_le (d^3)]

/-- One factor of `8*2^k` pays for the number of blocks, and eight more
pay for the largest power in `unitBound`. -/
private theorem count_le_power (A : ℕ) : ∃ K : ℕ, ∀ k D d : ℕ, D ≤ (d+2)^A →
    (((d+2)^A+1)^2) * recordBound k D d ≤ (d+2)^(K * (2^9)^k) := by
  refine ⟨((A+2)*2+(A+22))*8^9, ?_⟩
  intro k D d hD
  let x := d+2
  let m := 4*2^k
  let r := 8*2^k
  have hx : 2 ≤ x := by dsimp [x]; omega
  have hx₀ : 0 < x := by omega
  have hr : 0 < r := by dsimp [r]; positivity
  have hpos : 1 ≤ x^A := Nat.one_le_pow _ _ hx₀
  have hplus : x^A+2 ≤ x^(A+2) := calc
    _ ≤ x^A*3 := by omega
    _ ≤ x^A*x^2 := Nat.mul_le_mul_left _ ((by decide : 3 ≤ 2^2).trans (Nat.pow_le_pow_left hx 2))
    _ = _ := (pow_add ..).symm
  have hbase : (D+2)*(2+Nat.log 2 (4*bits d+1)) ≤ x^(A+5) := calc
    _ ≤ x^(A+2)*x^3 := Nat.mul_le_mul ((Nat.add_le_add_right hD 2).trans hplus) (height_factor_le d)
    _ = _ := (pow_add x (A+2) 3).symm
  have hm : m ≤ r := by dsimp [m, r]; omega
  have ht : m+k+2 ≤ r := by
    have : k < 2^k := Nat.lt_two_pow_self
    dsimp [m, r]; omega
  have ht₄ : (m+k+2)^4 ≤ r^8 :=
    (Nat.pow_le_pow_left ht 4).trans (Nat.pow_le_pow_right hr (by decide))
  have ht₈ : (m+k+2)^8 ≤ r^8 := Nat.pow_le_pow_left ht 8
  have hunit : unitBound m k D (4*bits d) ≤ x^((A+21)*r^8) := calc
    _ ≤ (x^(A+5))^(r^8) * x^(16*r^8) := Nat.mul_le_mul
      ((Nat.pow_le_pow_left hbase _).trans (Nat.pow_le_pow_right (by positivity) ht₄))
      ((Nat.pow_le_pow_left hx _).trans (Nat.pow_le_pow_right hx₀ (Nat.mul_le_mul_left 16 ht₈)))
    _ = _ := by rw [← pow_mul, ← pow_add]; congr 1; ring
  have hm' : m ≤ x^(r^8) := Nat.lt_two_pow_self.le.trans <| (Nat.pow_le_pow_left hx m).trans <|
    Nat.pow_le_pow_right hx₀ (hm.trans (Nat.le_self_pow (by decide) r))
  have hrec : recordBound k D d ≤ x^((A+22)*r^9) := calc
    _ ≤ (x^(r^8))^m * (x^((A+21)*r^8))^m :=
      Nat.mul_le_mul (Nat.pow_le_pow_left hm' m) (Nat.pow_le_pow_left hunit m)
    _ = x^(((A+22)*r^8)*m) := by simp only [← pow_mul, ← pow_add]; congr 1; ring
    _ ≤ x^(((A+22)*r^8)*r) := Nat.pow_le_pow_right hx₀ (Nat.mul_le_mul_left _ hm)
    _ = _ := by rw [pow_succ r 8, Nat.mul_assoc]
  calc
    _ ≤ (x^(A+2))^2 * x^((A+22)*r^9) :=
      Nat.mul_le_mul (Nat.pow_le_pow_left (show x^A+1 ≤ x^(A+2) by omega) 2) hrec
    _ = x^((A+2)*2 + (A+22)*r^9) := by rw [← pow_mul, ← pow_add]
    _ ≤ x^((((A+2)*2+(A+22))*r^9)) := by
      apply Nat.pow_le_pow_right hx₀
      rw [add_mul ((A+2)*2) (A+22) (r^9)]
      exact Nat.add_le_add_right (Nat.le_mul_of_pos_right _ (by positivity : 0 < r^9)) _
    _ = _ := by
      rw [show r^9 = 8^9 * (2^9)^k by dsimp only [r]; rw [mul_pow, pow_right_comm 2 k 9], ← mul_assoc]

/-- At fixed support size the record count is polynomial in `d+2`. -/
theorem recordBound_fixed (s A : ℕ) : ∃ C d₀ : ℕ, ∀ d ≥ d₀,
    recordBound s ((d+2)^A) d ≤ (d+2)^C := by
  obtain ⟨K, h⟩ := count_le_power A
  refine ⟨K*(2^9)^s, 0, fun d _ => ?_⟩
  exact (Nat.le_mul_of_pos_left _ (by positivity : 0 < ((d+2)^A+1)^2)).trans (h s _ d le_rfl)

/-- Primes below `B` have constant cost. The product of the remaining `j`
primes divides `u*v`, so `B^j ≤ x^(2*A)`. The slack in the cutoff gives a
fourth-power bound, leaving room to absorb every fixed factor. -/
private theorem cheap_exponent (s A b K : ℕ) (hb : 0 < b) :
    ∃ x₀ : ℕ, ∀ S : Finset ℕ, S.card ≤ s → ∀ {x u v : ℕ},
      x₀ ≤ x → 0 < x → 0 < u → 0 < v → u ≤ x^A → v ≤ x^A →
      (K * b^(pairSupport S u v).card)^2 ≤ x := by
  let B := b^(8*(A+1))
  let M := K * b^(s+B)
  refine ⟨M^4, ?_⟩
  intro S hS x u v hM hx hu hv hux hvx
  let P := (u*v).primeFactors
  let J := P \ Finset.range B
  have hcard : (pairSupport S u v).card ≤ s+B+J.card := by
    have heq : pairSupport S u v = S ∪ P := by
      simp only [pairSupport, P, Nat.primeFactors_mul hu.ne' hv.ne', Finset.union_assoc]
    have hP : P.card ≤ J.card+B := by simpa [J] using
      (Finset.card_le_card_sdiff_add_card (s := P) (t := Finset.range B))
    rw [heq]
    have := Finset.card_union_le S P
    omega
  have hprod : B^J.card ≤ u*v := calc
    _ = ∏ _p ∈ J, B := (Finset.prod_const _).symm
    _ ≤ ∏ p ∈ J, p := Finset.prod_le_prod fun p hp => by
      exact Nat.le_of_not_gt fun h => (Finset.mem_sdiff.mp hp).2 (Finset.mem_range.mpr h)
    _ ≤ _ := Nat.le_of_dvd (Nat.mul_pos hu hv) <|
      (Finset.prod_dvd_prod_of_subset J P id Finset.sdiff_subset).trans (Nat.prod_primeFactors_dvd _)
  have hj : (b^J.card)^4 ≤ x := by
    apply (Nat.pow_le_pow_iff_left (n := 2*(A+1)) (by positivity)).mp
    calc
      ((b^J.card)^4)^(2*(A+1)) = B^J.card := by dsimp only [B]; simp only [← pow_mul]; congr 1; ring
      _ ≤ u*v := hprod
      _ ≤ x^A*x^A := Nat.mul_le_mul hux hvx
      _ = x^(A+A) := (pow_add ..).symm
      _ ≤ x^(2*(A+1)) := Nat.pow_le_pow_right hx (by omega)
  have hK : K*b^(pairSupport S u v).card ≤ M*b^J.card := calc
    _ ≤ K*b^(s+B+J.card) := Nat.mul_le_mul_left K (Nat.pow_le_pow_right hb hcard)
    _ = _ := by rw [pow_add b (s+B) J.card]; exact (Nat.mul_assoc ..).symm
  apply (Nat.pow_le_pow_iff_left (n := 2) (by decide)).mp
  calc
    ((K*b^(pairSupport S u v).card)^2)^2 ≤ ((M*b^J.card)^2)^2 :=
      Nat.pow_le_pow_left (Nat.pow_le_pow_left hK _) _
    _ = M^4 * (b^J.card)^4 := by rw [← pow_mul, mul_pow]
    _ ≤ x*x := Nat.mul_le_mul hM hj
    _ = x^2 := (sq x).symm

private theorem dyadic_square {n : ℕ} (h : 6 ≤ n) : (n+1)^2 ≤ 2^n := by
  induction n, h using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    calc
      (n+1+1)^2 ≤ 2*(n+1)^2 := by nlinarith [Nat.mul_le_mul hn hn]
      _ ≤ 2*2^n := Nat.mul_le_mul_left 2 ih
      _ = _ := (pow_succ' ..).symm

/-- The pair choices and all records on their joint support fit in `3*d` bits
for sufficiently large `d`, uniformly over `S` of size at most `s` and all
positive cheap pairs. -/
theorem recordBound_cheap_uniform (s A : ℕ) : ∃ d₀, ∀ d ≥ d₀, ∀ S : Finset ℕ,
    S.card ≤ s → ∀ u v : ℕ, 0 < u → 0 < v → u ≤ (d+2)^A → v ≤ (d+2)^A →
    (((d+2)^A+1)^2) * recordBound (pairSupport S u v).card 0 d ≤ 2^(3*d) := by
  obtain ⟨K, hK⟩ := count_le_power A
  obtain ⟨x₀, hR⟩ := cheap_exponent s A (2^9) K (by decide)
  refine ⟨max x₀ 64, ?_⟩
  intro d hd S hS u v hu hv hux hvx
  let x := d+2
  let k := (pairSupport S u v).card
  let e := K*(2^9)^k
  let l := Nat.log 2 x+1
  have hx : 64 ≤ x := by dsimp [x]; omega
  have hx₀ : x₀ ≤ x := by dsimp [x]; omega
  have he : e^2 ≤ x := hR S hS hx₀ (by omega) hu hv hux hvx
  have hl : l^2 ≤ x := (dyadic_square (Nat.le_log_of_pow_le (by decide) (show 2^6 ≤ x from hx))).trans
    (Nat.pow_log_le_self 2 (by omega))
  have hle : l*e ≤ x := (Nat.pow_le_pow_iff_left (n := 2) (by decide)).mp <| calc
    (l*e)^2 = l^2*e^2 := mul_pow ..
    _ ≤ x*x := Nat.mul_le_mul hl he
    _ = _ := (sq x).symm
  calc
    _ ≤ x^e := hK k 0 d (Nat.zero_le _)
    _ ≤ (2^l)^e := Nat.pow_le_pow_left (Nat.lt_pow_succ_log_self (by decide : 1 < 2) x).le _
    _ = 2^(l*e) := (pow_mul ..).symm
    _ ≤ 2^(3*d) := Nat.pow_le_pow_right (by decide) (hle.trans (by dsimp [x]; omega))

/-- Specialization of `recordBound_cheap_uniform` to a fixed support. -/
theorem recordBound_cheap (S : Finset ℕ) (A : ℕ) : ∃ d₀, ∀ d ≥ d₀, ∀ u v : ℕ,
    0 < u → 0 < v → u ≤ (d+2)^A → v ≤ (d+2)^A →
    (((d+2)^A+1)^2) * recordBound (pairSupport S u v).card 0 d ≤ 2^(3*d) := by
  obtain ⟨d₀, h⟩ := recordBound_cheap_uniform S.card A
  exact ⟨d₀, fun d hd => h d hd S le_rfl⟩

end Aliquot.Loss
