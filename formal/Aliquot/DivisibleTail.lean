module

public import Aliquot.Rigidity
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Ring.GeomSum

/-! # No divisible tail in a positive nonrepeating aliquot orbit

On a divisible tail write `n (i+1) = n i * k i`. Scaling the proper divisors by
`k i` misses the divisor `1`, so the integer quotients strictly increase. But if
all prime divisors of `n i` are at most `M`, then `σ 1 (n i) ≤ n i * M` and hence
`k i < M`. Thus the prime bound propagates, starting at the first term of the tail.
-/

public section

namespace Aliquot

open Finset
open scoped ArithmeticFunction.sigma

/-- Scaling the proper divisors of `n` by `k > 1` gives proper divisors of `n*k`,
with at least the positive summand `1` left over. -/
private theorem step_mul_lt {n k : ℕ} (hn : 0 < n) (hk : 1 < k) :
    step n * k < step (n * k) := by
  let s := n.properDivisors.image (· * k)
  have hk₀ : 0 < k := by omega
  have hsub : s ⊆ (n * k).properDivisors := by
    intro d hd
    obtain ⟨a, ha, rfl⟩ := mem_image.mp hd
    obtain ⟨had, hal⟩ := Nat.mem_properDivisors.mp ha
    exact Nat.mem_properDivisors.mpr
      ⟨Nat.mul_dvd_mul_right had k, Nat.mul_lt_mul_of_pos_right hal hk₀⟩
  have h₁ : 1 ∈ (n * k).properDivisors :=
    Nat.mem_properDivisors.mpr ⟨one_dvd _, hk.trans_le (Nat.le_mul_of_pos_left k hn)⟩
  have h₁' : 1 ∉ s := by
    intro h
    obtain ⟨a, _, ha⟩ := mem_image.mp h
    exact hk.ne' (Nat.dvd_one.mp (ha ▸ Nat.dvd_mul_left k a))
  calc
    step n * k = ∑ d ∈ s, d := by
      simp only [step, sum_mul, s, sum_image (mul_left_injective₀ hk₀.ne').injOn]
    _ < step (n * k) := sum_lt_sum_of_subset (f := id) hsub h₁ h₁' Nat.zero_lt_one
      (fun j _ _ => Nat.zero_le j)

/-- The telescoping bound `∏_{j=2}^M j/(j-1) = M`, with denominators cleared:
adding the geometric sum at `M+1` costs at most a factor of `(M+1)/M`. -/
private theorem geom_prod_le (e : ℕ → ℕ) {M : ℕ} (hM : 1 ≤ M) :
    (∏ j ∈ Icc 2 M, ∑ a ∈ range (e j + 1), j ^ a) ≤ (∏ j ∈ Icc 2 M, j ^ e j) * M := by
  induction M, hM using Nat.le_induction with
  | base => simp
  | succ M hM ih =>
    let P := ∏ j ∈ Icc 2 M, j ^ e j
    let g := ∑ a ∈ range (e (M + 1) + 1), (M + 1) ^ a
    have hg : g * M ≤ (M + 1) ^ (e (M + 1) + 1) :=
      (Nat.le_succ _).trans_eq (geom_sum_mul_add M _)
    simp only [prod_Icc_succ_top (by omega : 2 ≤ M + 1)]
    calc
      _ ≤ (P * M) * g := Nat.mul_le_mul_right g ih
      _ = P * (g * M) := by ac_rfl
      _ ≤ P * (M + 1) ^ (e (M + 1) + 1) := Nat.mul_le_mul_left P hg
      _ = _ := by rw [pow_succ, mul_assoc]

private theorem sigma_le_of_prime_bound {n M : ℕ} (hn : n ≠ 0) (hM : 1 ≤ M)
    (hs : n.primeFactors ⊆ Icc 2 M) : σ 1 n ≤ n * M := by
  -- Off the prime support the exponent is zero, so both products gain only unit factors.
  have extend {f : ℕ → ℕ} (hf : ∀ j, n.factorization j = 0 → f j = 1) :
      ∏ j ∈ n.primeFactors, f j = ∏ j ∈ Icc 2 M, f j :=
    prod_subset hs fun j _ hj => hf j (n.factorization.notMem_support_iff.mp hj)
  have hnprod : n = ∏ j ∈ Icc 2 M, j ^ n.factorization j :=
    (Nat.prod_primeFactors_pow_factorization hn).trans (extend fun j hj => by simp [hj])
  calc
    σ 1 n = ∏ j ∈ Icc 2 M, ∑ a ∈ range (n.factorization j + 1), j ^ a := by
      rw [ArithmeticFunction.sigma_eq_prod_primeFactors_sum_range_factorization_pow_mul hn]
      simp only [mul_one]
      exact extend fun j hj => by simp [hj]
    _ ≤ (∏ j ∈ Icc 2 M, j ^ n.factorization j) * M := geom_prod_le _ hM
    _ = n * M := congrArg (· * M) hnprod.symm

private theorem primeFactors_subset_Icc {n M : ℕ} (h : n ≤ M) : n.primeFactors ⊆ Icc 2 M :=
  fun _ hp => mem_Icc.mpr
    ⟨(Nat.prime_of_mem_primeFactors hp).two_le, (Nat.le_of_mem_primeFactors hp).trans h⟩

private theorem not_all_dvd {u : ℕ → ℕ} (hstep : ∀ i, u (i + 1) = step (u i))
    (hpos : ∀ i, 0 < u i) (hne : ∀ i, u i ≠ u (i + 1)) (hdvd : ∀ i, u i ∣ u (i + 1)) : False := by
  let k (i : ℕ) := u (i + 1) / u i
  have hmul (i) : u i * k i = u (i + 1) := Nat.mul_div_cancel' (hdvd i)
  have hkpos (i) : 0 < k i := Nat.pos_of_mul_pos_left ((hmul i).symm ▸ hpos (i + 1))
  have hk (i) : 1 < k i := (Nat.two_le_iff _).mpr ⟨(hkpos i).ne', fun h =>
    hne i (by simpa [h] using hmul i)⟩
  have hmono : StrictMono k := strictMono_nat_of_lt_succ fun i => by
    apply Nat.lt_of_mul_lt_mul_left (a := u (i + 1))
    calc
      u (i + 1) * k i = step (u i) * k i := by rw [hstep i]
      _ < step (u i * k i) := step_mul_lt (hpos i) (hk i)
      _ = u (i + 1) * k (i + 1) := by rw [hmul i, hmul (i + 1), hstep (i + 1)]
  let M := u 0
  have small (i) (hs : (u i).primeFactors ⊆ Icc 2 M) : k i < M := by
    apply Nat.lt_of_mul_lt_mul_left (a := u i)
    calc
      u i * k i = step (u i) := (hmul i).trans (hstep i)
      _ < σ 1 (u i) := by
        rw [ArithmeticFunction.sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]
        exact Nat.lt_add_of_pos_right (hpos i)
      _ ≤ u i * M := sigma_le_of_prime_bound (hpos i).ne' (hpos 0) hs
  have support (i) : (u i).primeFactors ⊆ Icc 2 M := by
    induction i with
    | zero => exact primeFactors_subset_Icc le_rfl
    | succ i ih =>
      rw [← hmul i, Nat.primeFactors_mul (hpos i).ne' (hkpos i).ne']
      exact union_subset ih (primeFactors_subset_Icc (small i ih).le)
  exact (small M (support M)).not_ge hmono.le_apply

variable {n : ℕ → ℕ} (hstep : ∀ i, n (i + 1) = step (n i))
  (hpos : ∀ i, 0 < n i) (hinj : Function.Injective n)

include hstep hpos hinj

/-- At or after every cutoff in a positive nonrepeating aliquot orbit, some term fails to
divide its successor. -/
theorem exists_not_dvd_succ (N : ℕ) : ∃ i ≥ N, ¬ n i ∣ n (i + 1) := by
  by_contra! hdvd
  apply not_all_dvd (u := fun i => n (N + i))
  · exact fun i => hstep (N + i)
  · exact fun i => hpos (N + i)
  · exact fun i => hinj.ne (Nat.lt_succ_self (N + i)).ne
  · exact fun i => hdvd (N + i) (Nat.le_add_right N i)

/-- Equivalently, a prime exponent strictly decreases at arbitrarily late steps.
The witnessing prime need not be the same at each cutoff. -/
theorem exists_prime_exponent_drop (N : ℕ) :
    ∃ i ≥ N, ∃ p : ℕ, p.Prime ∧ (n (i + 1)).factorization p < (n i).factorization p := by
  obtain ⟨i, hi, h⟩ := exists_not_dvd_succ hstep hpos hinj N
  refine ⟨i, hi, ?_⟩
  by_contra! hle
  exact h ((Nat.factorization_prime_le_iff_dvd (hpos i).ne' (hpos (i + 1)).ne').mp hle)

end Aliquot
