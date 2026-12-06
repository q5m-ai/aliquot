module

public import Aliquot.Rigidity
public import Aliquot.Loss.PowerDivisors
import Mathlib.Algebra.Ring.GeomSum

/-! # Counting repeated exits at one abundancy

If all valuations outside `S` are nondecreasing, one endpoint and at most `#S`
other terms supply a common multiple for a prefix. At an exit with fixed abundancy
and a subsequent increase at `r ∉ S`, the geometric sum at `r` divides the divisor
sum. Thus repeated exits supply **distinct exponents** `j` with `r^j - 1` dividing
one bounded integer. No unit-equation count is assumed. -/

public section

namespace Aliquot.Loss

open Finset
open scoped ArithmeticFunction.sigma

/-- A common multiple whose size does not acquire a factor for every time index.
The members of `S` need not themselves have monotone valuations. -/
theorem exists_prefix_multiple (u : ℕ → ℕ) (S : Finset ℕ) (T H : ℕ)
    (hpos : ∀ i ≤ T, 0 < u i) (hH : ∀ i ≤ T, u i ≤ H)
    (hend : ∀ p ∉ S, ∀ i ≤ T, (u i).factorization p ≤ (u T).factorization p) :
    ∃ M : ℕ, 0 < M ∧ M ≤ H ^ (S.card + 1) ∧ ∀ i ≤ T, u i ∣ M := by
  classical
  have ex (p : ℕ) : ∃ j ≤ T, ∀ i ≤ T, (u i).factorization p ≤ (u j).factorization p := by
    obtain ⟨j, hj, h⟩ := exists_mem_eq_sup (range (T+1))
      (nonempty_range_iff.mpr (Nat.succ_ne_zero T)) (fun i => (u i).factorization p)
    refine ⟨j, Nat.lt_succ_iff.mp (mem_range.mp hj), fun i hi => ?_⟩
    rw [← h]
    exact le_sup (f := fun t => (u t).factorization p) (mem_range.mpr (Nat.lt_succ_of_le hi))
  choose j hj hmax using ex
  let M := (∏ p ∈ S, u (j p)) * u T
  have hposM : 0 < M := Nat.mul_pos (prod_pos fun p _ => hpos _ (hj p)) (hpos T le_rfl)
  refine ⟨M, hposM, ?_, ?_⟩
  · calc M ≤ (∏ _p ∈ S, H) * H := Nat.mul_le_mul
             (prod_le_prod fun p _ => hH _ (hj p)) (hH T le_rfl)
         _ = _ := by simp [pow_succ]
  · intro i hi
    refine (Nat.factorization_prime_le_iff_dvd (hpos i hi).ne' hposM.ne').mp fun p _ => ?_
    by_cases hp : p ∈ S
    · have hd : u (j p) ∣ M := (dvd_prod_of_mem (fun q => u (j q)) hp).trans (dvd_mul_right _ _)
      exact (hmax p i hi).trans ((Nat.factorization_le_iff_dvd (hpos _ (hj p)).ne' hposM.ne').mpr hd p)
    · exact (hend p hp i hi).trans
        ((Nat.factorization_le_iff_dvd (hpos T le_rfl).ne' hposM.ne').mpr (dvd_mul_left _ _) p)

private theorem geom_dvd_sigma {r n : ℕ} (hn : n ≠ 0) :
    (∑ i ∈ range (n.factorization r + 1), r ^ i) ∣ σ 1 n := by
  by_cases hr : r ∈ n.primeFactors
  · rw [ArithmeticFunction.sigma_eq_prod_primeFactors_sum_range_factorization_pow_mul hn]
    simp only [mul_one]; exact dvd_prod_of_mem _ hr
  · simp [n.factorization.notMem_support_iff.mp hr]

/-- If `σ(n)/n = a/b` and `n ∣ M`, the occupied exponent at `r` gives an actual
divisor of `(r-1)*a*M`. The numerator need not be in lowest terms. -/
theorem power_sub_one_dvd {n r a b M : ℕ} (hn : n ≠ 0) (hr : r.Prime)
    (hR : σ 1 n * b = a*n) (hM : n ∣ M) :
    r ^ (n.factorization r + 1) - 1 ∣ (r-1)*(a*M) := by
  have hg := geom_sum_mul_add (r-1) (n.factorization r + 1)
  rw [Nat.sub_add_cancel hr.one_le] at hg
  have e : (r-1) * (∑ i ∈ range (n.factorization r + 1), r^i) =
      r ^ (n.factorization r + 1) - 1 := by rw [mul_comm]; omega
  rw [← e]; apply Nat.mul_dvd_mul_left
  exact (geom_dvd_sigma hn).trans (((dvd_mul_right _ _).trans (dvd_of_eq hR)).trans (Nat.mul_dvd_mul_left a hM))

/-- Exits at fixed abundancy before a gain at the same persistent prime inject
into the exponents of power-minus-one divisors of **one** integer. Index `i` is
the last stationary outside step, so the increase is from `i+1` to `i+2`. -/
theorem exit_divisors {u : ℕ → ℕ} {S I : Finset ℕ} {r T H a b : ℕ}
    (hr : r.Prime) (hrS : r ∉ S) (hI : ∀ i ∈ I, i+2 ≤ T)
    (hpos : ∀ i ≤ T, 0 < u i) (hH : ∀ i ≤ T, u i ≤ H)
    (hmono : ∀ p ∉ S, ∀ i j : ℕ, i ≤ j → j ≤ T → (u i).factorization p ≤ (u j).factorization p)
    (hR : ∀ i ∈ I, σ 1 (u i) * b = a * u i)
    (hstat : ∀ i ∈ I, (u i).factorization r = (u (i+1)).factorization r)
    (hinc : ∀ i ∈ I, (u (i+1)).factorization r < (u (i+2)).factorization r) :
    ∃ M : ℕ, 0 < M ∧ M ≤ H^(S.card+1) ∧ ∃ J : Finset ℕ,
      J.card = I.card ∧ ∀ j ∈ J, 0 < j ∧ 2^(j-1) ≤ H ∧ r^j-1 ∣ (r-1)*(a*M) := by
  obtain ⟨M, hM, hMH, hd⟩ := exists_prefix_multiple u S T H hpos hH
    (fun p hp i hi => hmono p hp i T hi le_rfl)
  let f (i : ℕ) := (u i).factorization r + 1
  have hlt {i j : ℕ} (hi : i ∈ I) (hj : j ∈ I) (hij : i < j) : f i < f j := by
    have hjT := hI j hj
    have h := hmono r hrS (i+2) (j+1) (by omega) (by omega)
    exact Nat.succ_lt_succ ((hstat i hi) ▸ (hstat j hj) ▸ (hinc i hi).trans_le h)
  refine ⟨M, hM, hMH, I.image f, card_image_of_injOn ?_, ?_⟩
  · intro i hi j hj eq
    exact le_antisymm (not_lt.mp fun h => (hlt hj hi h).ne eq.symm) (not_lt.mp fun h => (hlt hi hj h).ne eq)
  · intro j hj
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hj
    have hiT : i ≤ T := by have := hI i hi; omega
    refine ⟨Nat.succ_pos _, ?_, power_sub_one_dvd (hpos i hiT).ne' hr (hR i hi) (hd i hiT)⟩
    change 2 ^ ((u i).factorization r + 1 - 1) ≤ H
    rw [Nat.add_sub_cancel]
    exact ((Nat.pow_le_pow_left hr.two_le _).trans
      (Nat.le_of_dvd (hpos i hiT) (Nat.ordProj_dvd (u i) r))).trans (hH i hiT)

/-- Quantitative repeated-exit obstruction, uniform in the values of the exceptional primes,
`r`, and the prescribed abundancy `a/b`. For prefix height `log₂(max u) ≤ h⁶`, at most
`(2*(#S+4)+1)*h⁵` of these exits are possible. The numerator bound is automatic for the
reduced abundancy at an actual orbit step (`a ≤ u i + u (i+1)`). -/
theorem card_exits_le {u : ℕ → ℕ} {S I : Finset ℕ} {r T h a b : ℕ}
    (hh : 2 ≤ h) (hr : r.Prime) (hrS : r ∉ S) (hI : ∀ i ∈ I, i+2 ≤ T)
    (hpos : ∀ i ≤ T, 0 < u i) (hH : ∀ i ≤ T, u i ≤ 2^(h^6))
    (hmono : ∀ p ∉ S, ∀ i j : ℕ, i ≤ j → j ≤ T → (u i).factorization p ≤ (u j).factorization p)
    (ha : 0 < a) (haH : a ≤ 2 * 2^(h^6)) (hrH : r ≤ 2^(h^6))
    (hR : ∀ i ∈ I, σ 1 (u i) * b = a * u i)
    (hstat : ∀ i ∈ I, (u i).factorization r = (u (i+1)).factorization r)
    (hinc : ∀ i ∈ I, (u (i+1)).factorization r < (u (i+2)).factorization r) :
    I.card ≤ (2*(S.card+4)+1) * h^5 := by
  obtain ⟨M, hM, hMH, J, hJI, hJ⟩ := exit_divisors hr hrS hI hpos hH hmono hR hstat hinc
  let X := 2^(h^6)
  have hX : 2 ≤ X := Nat.le_self_pow (pow_ne_zero 6 (by omega : h ≠ 0)) 2
  let Y := (r-1)*(a*M)
  have hY : 0 < Y := Nat.mul_pos (by have := hr.two_le; omega) (Nat.mul_pos ha hM)
  have hY' : Y ≤ 2^((S.card+4)*h^6) := calc
    Y ≤ X * ((X * X) * X^(S.card+1)) := Nat.mul_le_mul ((Nat.sub_le ..).trans hrH)
      (Nat.mul_le_mul (haH.trans (Nat.mul_le_mul_right X hX)) hMH)
    _ = X^((S.card+1)+1+1+1) := by simp only [pow_succ]; ac_rfl
    _ = _ := by simp only [X, ← pow_mul]; rw [Nat.mul_comm]
  have hsub : J ⊆ (Icc 1 (h^6+1)).filter fun j => r^j-1 ∣ Y := by
    intro j hj
    obtain ⟨h₁,h₂,h₃⟩ := hJ j hj
    have := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp h₂
    exact mem_filter.mpr ⟨mem_Icc.mpr ⟨h₁, by omega⟩,h₃⟩
  exact hJI ▸ (card_le_card hsub).trans (card_pow_sub_one_dvd_le hh hr.two_le hY hY')

end Aliquot.Loss
