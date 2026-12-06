module

public import Aliquot.Rigidity
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.NumberTheory.Chebyshev

/-! # Growth of positive aliquot orbit prefixes

For the growth estimate in (2) of `research/PRIME-LOSS-FINITE-HEIGHT.md`,
Chebyshev's bound on `θ` controls the reciprocal primes in each shell
`4^k < p ≤ 4^(k+1)`. Only primes up to the *logarithmic* height `H` need
this estimate: the product of the larger prime divisors divides `n`.
The resulting bound on `σ(n)/n` controls every actual step of the prefix.
-/

public section

namespace Aliquot.Loss

open Finset Real
open scoped ArithmeticFunction.sigma

private theorem half_le_log_two : 1 / 2 ≤ log 2 := by
  convert one_sub_inv_le_log_of_pos (x := 2) (by norm_num) using 1; norm_num

private theorem one_le_log_four : 1 ≤ log 4 := by
  rw [show (4 : ℝ) = 2 ^ 2 by norm_num, log_pow]
  norm_num
  linarith [half_le_log_two]

private theorem one_le_log_of_ten_le {H : ℝ} (hH : 10 ≤ H) : 1 ≤ log H :=
  one_le_log_four.trans (log_le_log (by norm_num) (by linarith))

/-- On this shell, `p * log p ≥ 4^k * k * log 4`. The total log weight is
at most `log 4 * 4^(k+1)` by Chebyshev. -/
private theorem recip_shell_le {k : ℕ} (hk : 1 ≤ k) :
    (∑ p ∈ Nat.primesLE (4 ^ (k + 1)) \ Nat.primesLE (4 ^ k), 1 / (p : ℝ)) ≤ 4 / (k : ℝ) := by
  let S := Nat.primesLE (4 ^ (k + 1)) \ Nat.primesLE (4 ^ k)
  let w := (4 : ℝ) ^ k * ((k : ℝ) * log 4)
  have hk₀ : 0 < (k : ℝ) := by exact_mod_cast (by omega : 0 < k)
  have hl₀ : 0 < log 4 := log_pos (by norm_num)
  have hw : 0 < w := by dsimp [w]; positivity
  have bound : w * (∑ p ∈ S, 1 / (p : ℝ)) ≤ log 4 * (4 : ℝ) ^ (k + 1) := calc
    _ = ∑ p ∈ S, w * (1 / (p : ℝ)) := mul_sum ..
    _ ≤ ∑ p ∈ S, log (p : ℝ) := sum_le_sum fun p hp => by
      obtain ⟨hu, hl⟩ := mem_sdiff.mp hp
      have hprime := Nat.prime_of_mem_primesLE hu
      have hlow : 4 ^ k < p := lt_of_not_ge fun h => hl (Nat.mem_primesLE.mpr ⟨h, hprime⟩)
      have hlo : (4 : ℝ) ^ k ≤ p := by exact_mod_cast hlow.le
      have hlog : (k : ℝ) * log 4 ≤ log p := by
        simpa only [log_pow] using log_le_log (by positivity) hlo
      rw [← mul_div_assoc, mul_one, div_le_iff₀ (Nat.cast_pos.mpr hprime.pos), mul_comm (log _)]
      exact mul_le_mul hlo hlog (by positivity) (by positivity)
    _ ≤ ∑ p ∈ Nat.primesLE (4 ^ (k + 1)), log (p : ℝ) :=
      sum_le_sum_of_subset_of_nonneg sdiff_subset fun i _ _ => log_natCast_nonneg i
    _ = Chebyshev.theta (4 ^ (k + 1) : ℕ) := (Chebyshev.theta_eq_sum_primesLE_log _).symm
    _ ≤ _ := by
      simpa using Chebyshev.theta_le_log4_mul_x (x := (4 ^ (k + 1) : ℕ)) (by positivity)
  calc
    _ ≤ (log 4 * (4 : ℝ) ^ (k + 1)) / w := (le_div_iff₀ hw).mpr (by rwa [mul_comm])
    _ = _ := by dsimp [w]; rw [pow_succ]; field_simp

/-- Telescope the shell bounds using `4/k ≤ 8 * (log (k+1) - log k)` for `k ≥ 1`. -/
private theorem recip_primesLE_pow_le (k : ℕ) (hk : 1 ≤ k) :
    (∑ p ∈ Nat.primesLE (4 ^ k), 1 / (p : ℝ)) ≤ 1 + 8 * log k := by
  induction k, hk using Nat.le_induction with
  | base => norm_num [show Nat.primesLE 4 = {2, 3} by decide]
  | succ k hk ih =>
    have hk₁ : (1 : ℝ) ≤ k := by exact_mod_cast hk
    have hk₀ : 0 < (k : ℝ) := by linarith
    have h := one_sub_inv_le_log_of_pos (x := ((k : ℝ) + 1) / k) (by positivity)
    rw [inv_div, log_div (by positivity) hk₀.ne'] at h
    have hstep : 4 / (k : ℝ) ≤ 8 * (1 - k / ((k : ℝ) + 1)) := by field_simp; linarith
    have hs := sum_sdiff (f := fun p : ℕ => 1 / (p : ℝ))
      (Nat.primesLE_mono (pow_le_pow_right₀ (by decide : 1 ≤ 4) (Nat.le_succ k)))
    push_cast
    linarith only [hs, ih, recip_shell_le hk, hstep, h]

/-- Large primes cost at most `log n / H`: their product divides `n`, and
for `p > H ≥ 10` we have `1 / p ≤ log p / H`. -/
private theorem recip_primeFactors_le {n : ℕ} {H : ℝ} (hn : 0 < n) (hH : 10 ≤ H)
    (hnH : (n : ℝ) ≤ exp H) :
    (∑ p ∈ n.primeFactors, 1 / (p : ℝ)) ≤ 2 + 8 * log (1 + log H) := by
  classical
  let k := ⌈log H⌉₊
  have hL := one_le_log_of_ten_le hH
  have hk : 0 < k := Nat.ceil_pos.mpr (by linarith)
  have hH₀ : 0 < H := by linarith
  have hcover : H ≤ (4 : ℝ) ^ k := by
    apply (log_le_log_iff hH₀ (by positivity)).mp
    rw [log_pow]
    exact (Nat.le_ceil _).trans (le_mul_of_one_le_right (Nat.cast_nonneg k) one_le_log_four)
  let small := n.primeFactors.filter fun p : ℕ => (p : ℝ) ≤ H
  have hs : small ⊆ Nat.primesLE (4 ^ k) := by
    intro p hp
    obtain ⟨hp, hle⟩ := mem_filter.mp hp
    exact Nat.mem_primesLE.mpr
      ⟨by exact_mod_cast hle.trans hcover, Nat.prime_of_mem_primeFactors hp⟩
  have hsmall : (∑ p ∈ small, 1 / (p : ℝ)) ≤ 1 + 8 * log (1 + log H) := calc
    _ ≤ ∑ p ∈ Nat.primesLE (4 ^ k), 1 / (p : ℝ) :=
      sum_le_sum_of_subset_of_nonneg hs fun _ _ _ => by positivity
    _ ≤ 1 + 8 * log k := recip_primesLE_pow_le k hk
    _ ≤ _ := by
      have hkle := Nat.ceil_lt_add_one (a := log H) (by linarith)
      have := log_le_log (Nat.cast_pos.mpr hk) (y := 1 + log H) (by dsimp [k]; linarith)
      linarith
  have hlogprod : (∑ p ∈ n.primeFactors, log (p : ℝ)) ≤ H := calc
    _ = log ((∏ p ∈ n.primeFactors, p : ℕ) : ℝ) := by
      rw [Nat.cast_prod, log_prod fun p hp =>
        Nat.cast_ne_zero.mpr (Nat.prime_of_mem_primeFactors hp).ne_zero]
    _ ≤ log n := log_le_log
      (Nat.cast_pos.mpr (prod_pos fun p hp => (Nat.prime_of_mem_primeFactors hp).pos))
      (Nat.cast_le.mpr (Nat.le_of_dvd hn n.prod_primeFactors_dvd))
    _ ≤ H := (log_le_iff_le_exp (Nat.cast_pos.mpr hn)).mpr hnH
  have hlarge : (∑ p ∈ n.primeFactors \ small, 1 / (p : ℝ)) ≤ 1 := calc
    _ ≤ ∑ p ∈ n.primeFactors \ small, log (p : ℝ) / H := sum_le_sum fun p hp => by
      obtain ⟨hpn, hps⟩ := mem_sdiff.mp hp
      have hpH : H < (p : ℝ) := lt_of_not_ge fun h => hps (mem_filter.mpr ⟨hpn, h⟩)
      have hlog : 1 ≤ log p := hL.trans (log_le_log hH₀ hpH.le)
      rw [div_le_div_iff₀ (hH₀.trans hpH) hH₀, one_mul, mul_comm]
      exact hpH.le.trans (le_mul_of_one_le_right (by positivity) hlog)
    _ ≤ (∑ p ∈ n.primeFactors, log (p : ℝ)) / H := by
      rw [← sum_div]
      exact div_le_div_of_nonneg_right
        (sum_le_sum_of_subset_of_nonneg sdiff_subset fun i _ _ => log_natCast_nonneg i) hH₀.le
    _ ≤ 1 := (div_le_one hH₀).mpr hlogprod
  have hsplit := sum_sdiff (f := fun p : ℕ => 1 / (p : ℝ))
    (show small ⊆ n.primeFactors from filter_subset ..)
  linarith only [hsplit, hlarge, hsmall]

private theorem geom_div_le {p : ℝ} (hp : 2 ≤ p) (e : ℕ) :
    (∑ j ∈ range (e + 1), p ^ j) / p ^ e ≤ 1 + 2 / p := by
  have hp₀ : 0 < p := by linarith
  have hp₁ : 0 < p - 1 := by linarith
  calc
    _ ≤ p / (p - 1) := (div_le_div_iff₀ (pow_pos hp₀ _) hp₁).mpr (by
      have h := geom_sum_mul p (e + 1)
      rw [pow_succ] at h
      linarith only [h])
    _ ≤ _ := by field_simp; linarith

private theorem sigma_div_le_exp {n : ℕ} (hn : 0 < n) :
    (σ 1 n : ℝ) / n ≤ exp (2 * ∑ p ∈ n.primeFactors, 1 / (p : ℝ)) := by
  have hnprod : (n : ℝ) = ∏ p ∈ n.primeFactors, (p : ℝ) ^ n.factorization p := by
    exact_mod_cast Nat.prod_primeFactors_pow_factorization hn.ne'
  calc
    _ = ∏ p ∈ n.primeFactors,
          (∑ j ∈ range (n.factorization p + 1), (p : ℝ) ^ j) / (p : ℝ) ^ n.factorization p := by
      rw [prod_div_distrib, ← hnprod,
        ArithmeticFunction.sigma_eq_prod_primeFactors_sum_range_factorization_pow_mul hn.ne']
      simp
    _ ≤ ∏ p ∈ n.primeFactors, (1 + 2 / (p : ℝ)) := prod_le_prod₀ (fun p _ => by positivity)
      fun p hp => geom_div_le (by exact_mod_cast (Nat.prime_of_mem_primeFactors hp).two_le) _
    _ ≤ exp (∑ p ∈ n.primeFactors, 2 / (p : ℝ)) :=
      prod_one_add_le_exp_sum _ fun _ => by positivity
    _ = _ := by simp only [mul_sum, ← mul_div_assoc, mul_one]

/-- A polylogarithmic bound in the *height* `H`, not in `n`. In particular one
can use the absolute constant `C = 24` in `σ(n)/n ≤ C * (1 + log H)^C`. -/
theorem sigma_div_le_polylog {n : ℕ} {H : ℝ} (hn : 0 < n) (hH : 10 ≤ H)
    (hnH : (n : ℝ) ≤ exp H) : (σ 1 n : ℝ) / n ≤ (1 + log H) ^ 24 := by
  have hL := one_le_log_of_ten_le hH
  have hbase : 1 / 2 ≤ log (1 + log H) :=
    half_le_log_two.trans (log_le_log (by norm_num) (by linarith))
  calc
    _ ≤ exp (2 * ∑ p ∈ n.primeFactors, 1 / (p : ℝ)) := sigma_div_le_exp hn
    _ ≤ exp ((24 : ℝ) * log (1 + log H)) :=
      exp_le_exp.mpr (by linarith only [recip_primeFactors_le hn hH hnH, hbase])
    _ = _ := by
      simpa [exp_log (by linarith : 0 < 1 + log H)] using exp_nat_mul (log (1 + log H)) 24

/-- Bound the maximum, rather than just the endpoint, of a positive prefix of
`T` actual steps. Neither distinctness nor any assumption after `T` is needed. -/
theorem log_prefix_max_le_of_height {u : ℕ → ℕ} {T : ℕ} {H : ℝ}
    (hpos : ∀ i ≤ T, 0 < u i) (hstep : ∀ i < T, u (i + 1) = step (u i))
    (hH : 10 ≤ H) (hM : log ((range (T + 1)).sup u : ℕ) ≤ H) :
    log ((range (T + 1)).sup u : ℕ) ≤ log (u 0) + 24 * T * (1 + log (log H)) := by
  have hL := one_le_log_of_ten_le hH
  have hLL := log_nonneg hL
  have hlog : log (1 + log H) ≤ 1 + log (log H) := calc
    _ ≤ log (2 * log H) := log_le_log (by linarith) (by linarith)
    _ = log 2 + log (log H) := log_mul (by norm_num) (by linarith)
    _ ≤ _ := by linarith [log_le_sub_one_of_pos (x := 2) (by norm_num)]
  have inc (i : ℕ) (hi : i < T) :
      log (u (i + 1)) ≤ log (u i) + 24 * (1 + log (log H)) := by
    have h₀ : 0 < (u i : ℝ) := Nat.cast_pos.mpr (hpos i hi.le)
    have h₁ : 0 < (u (i + 1) : ℝ) := Nat.cast_pos.mpr (hpos _ hi)
    have hnH : (u i : ℝ) ≤ exp H := (log_le_iff_le_exp h₀).mp
      ((log_le_log h₀ (Nat.cast_le.mpr (le_sup (f := u) (mem_range_succ_iff.mpr hi.le)))).trans hM)
    have hs : u (i + 1) ≤ σ 1 (u i) := by
      rw [hstep i hi, ArithmeticFunction.sigma_one_apply,
        Nat.sum_divisors_eq_sum_properDivisors_add_self]
      exact Nat.le_add_right _ _
    have hr := (div_le_div_of_nonneg_right (Nat.cast_le (α := ℝ).mpr hs) h₀.le).trans
      (sigma_div_le_polylog (hpos i hi.le) hH hnH)
    have h := log_le_log (div_pos h₁ h₀) hr
    rw [log_div h₁.ne' h₀.ne', log_pow] at h
    norm_num at h
    linarith only [h, hlog]
  have point (i : ℕ) (hi : i ≤ T) :
      log (u i) ≤ log (u 0) + 24 * i * (1 + log (log H)) := by
    induction i with
    | zero => simp
    | succ i ih =>
      push_cast
      linarith only [ih (by omega), inc i (by omega)]
  obtain ⟨i, hi, heq⟩ := exists_mem_eq_sup (range (T + 1))
    (nonempty_range_iff.mpr (Nat.succ_ne_zero T)) u
  rw [heq]
  have hiT := mem_range_succ_iff.mp hi
  refine (point i hiT).trans ?_
  gcongr

/-- Specialize to the intrinsic prefix height used in (2). -/
theorem log_prefix_max_le {u : ℕ → ℕ} {T : ℕ}
    (hpos : ∀ i ≤ T, 0 < u i) (hstep : ∀ i < T, u (i + 1) = step (u i)) :
    let M := (range (T + 1)).sup u
    let H := max 10 (log M)
    log M ≤ log (u 0) + 24 * T * (1 + log (log H)) :=
  log_prefix_max_le_of_height hpos hstep (le_max_left ..) (le_max_right ..)

end Aliquot.Loss
