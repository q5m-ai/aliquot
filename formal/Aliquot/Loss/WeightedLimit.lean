module

public import Aliquot.Loss.WeightedData
import Aliquot.Loss.LocalCount
import Aliquot.Loss.OrbitHeight
import Aliquot.Loss.WeightedCheap
import Aliquot.Loss.WeightedPrefix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Weighted losses versus the LCM of every sufficiently long prefix

We use the *least* scale covering each prefix. The LCM is at least the largest
term visited, so the additive cheap-record error can be absorbed into the log
LCM itself; no restriction to a subsequence of record times is necessary.
-/

namespace Aliquot.Loss

open Finset Real
open scoped ArithmeticFunction.sigma

private theorem log_peak_eq (k : ℕ) : log (peak k) = (2 : ℝ)^(6*k) * log 2 := by
  simp [peak, bits, log_pow]

private theorem peak_mono_aux : Monotone peak := fun _ _ h =>
  Nat.pow_le_pow_right (by decide) (Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_left 6 h))

/-- At every large prefix the least covering scale is `k+1`, with the
previous peak already exceeded. Distinctness is used only to force `k → ∞`. -/
public theorem prefix_scale {n : ℕ → ℕ} (hinj : Function.Injective n)
    {k₀ T : ℕ} (hT : peak k₀ < T) : ∃ k ≥ k₀,
    (∀ i ≤ T, n i ≤ peak (k+1)) ∧ ∃ i ≤ T, peak k < n i := by
  let s := range (T+1)
  let N := s.sup n
  have hTN : T ≤ N := by
    have hs : s.image n ⊆ range (N+1) := by
      intro y hy
      obtain ⟨i, hi, rfl⟩ := mem_image.mp hy
      exact mem_range_succ_iff.mpr (le_sup hi)
    have hc := card_le_card hs
    simpa [s, card_image_of_injective _ hinj] using hc
  have hex : ∃ d, N ≤ peak d := by
    refine ⟨N, ?_⟩
    have h : N ≤ bits N := (Nat.lt_two_pow_self (n := N)).le.trans
      (Nat.pow_le_pow_right (by decide) (by omega))
    exact h.trans Nat.lt_two_pow_self.le
  have hd := Nat.find_spec hex
  have hlarge : k₀ < Nat.find hex := lt_of_not_ge fun h =>
    hT.not_ge (hTN.trans (hd.trans (peak_mono_aux h)))
  obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : Nat.find hex ≠ 0)
  have hprev : peak k < N := lt_of_not_ge (Nat.find_min hex (m := k) (by omega))
  obtain ⟨j, hj, heq⟩ := exists_mem_eq_sup s (nonempty_range_iff.mpr (Nat.succ_ne_zero T)) n
  refine ⟨k, by omega, fun i hi => ?_, j, mem_range_succ_iff.mp hj, hprev.trans_eq heq⟩
  rw [hk] at hd
  exact (le_sup (f := n) (mem_range_succ_iff.mpr hi)).trans hd

/-- `OrbitHeight` gives a uniform bound on the log ratio of a single actual
step. Here `log (bits d) ≤ 6*d`, and `1+6*d ≤ (d+2)^2`. -/
public theorem step_log_growth {x y d : ℕ} (hx : 0 < x) (hy : 0 < y) (hs : y = step x)
    (hd : 1 ≤ d) (hc : x ≤ peak d) : log y - log x ≤ 48 * log ((d : ℝ)+2) := by
  have h₂ : log 2 ≤ 1 := by linarith [log_le_sub_one_of_pos (x := 2) (by norm_num)]
  have hbits : 10 ≤ (bits d : ℝ) := by
    exact_mod_cast (show 10 ≤ 2^(6*d) from (by decide : 10 ≤ 2^6).trans
      (Nat.pow_le_pow_right (by decide) (by omega)))
  have hxH : (x : ℝ) ≤ exp (bits d) := (log_le_iff_le_exp (Nat.cast_pos.mpr hx)).mp <| calc
    log x ≤ log (peak d) := log_le_log (Nat.cast_pos.mpr hx) (Nat.cast_le.mpr hc)
    _ = (bits d : ℝ) * log 2 := by simp [peak, log_pow]
    _ ≤ _ := mul_le_of_le_one_right (Nat.cast_nonneg _) h₂
  have hσ : y ≤ σ 1 x := by
    rw [hs, ArithmeticFunction.sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]
    exact Nat.le_add_right ..
  have hr := (div_le_div_of_nonneg_right (Nat.cast_le (α := ℝ).mpr hσ) (Nat.cast_nonneg x)).trans
    (sigma_div_le_polylog hx hbits hxH)
  have hlog := log_le_log (div_pos (Nat.cast_pos.mpr hy) (Nat.cast_pos.mpr hx)) hr
  rw [log_div (Nat.cast_ne_zero.mpr hy.ne') (Nat.cast_ne_zero.mpr hx.ne'), log_pow] at hlog
  have hL : log (bits d) ≤ 6*(d : ℝ) := by
    simp only [bits, Nat.cast_pow, Nat.cast_ofNat, log_pow, Nat.cast_mul]
    exact mul_le_of_le_one_right (by positivity) h₂
  have hsq : 1 + log (bits d) ≤ ((d : ℝ)+2)^2 := by nlinarith [sq_nonneg ((d : ℝ)-1)]
  have hn : 0 ≤ log (bits d) := log_nonneg (by linarith)
  have hg := log_le_log (by linarith : 0 < 1 + log (bits d)) hsq
  rw [log_pow] at hg
  norm_num at hlog hg
  linarith only [hlog, hg]

/-- The seed, the unpaired step and all cheap first visits together are
`o(log (peak k))` at scale `k+1`, for each *fixed* cutoff exponent `A`. -/
public theorem record_error (x : ℝ) (hx : 0 ≤ x) (A : ℕ) {η : ℝ} (hη : 0 < η) :
    ∃ k₀ : ℕ, ∀ k ≥ k₀, x + ((2 : ℝ)^(3*(k+1)) * A + 48) * log ((k : ℝ)+3) ≤ η * log (peak k) := by
  let C : ℝ := x + 24*A + 144
  have hlog : 0 < log 2 := log_pos (by norm_num)
  obtain ⟨k₀, h₀⟩ := Filter.eventually_atTop.mp <|
    (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1 : ℝ) < 4)).eventually_ge_atTop
      (C / (η * log 2))
  refine ⟨k₀, fun k hk => ?_⟩
  let r : ℝ := 2^k
  have hr : 1 ≤ r := one_le_pow₀ (by norm_num : 1 ≤ (2 : ℝ))
  have hk' : (k : ℝ) ≤ r := by dsimp [r]; exact_mod_cast (Nat.lt_two_pow_self (n := k)).le
  have hL : log ((k : ℝ)+3) ≤ 3*r := by
    linarith [log_le_sub_one_of_pos (x := (k : ℝ)+3) (by positivity)]
  have hpow : (2 : ℝ)^(3*(k+1)) = 8*r^3 := by
    rw [show 3*(k+1) = k*3+3 by omega, pow_add, pow_mul]; dsimp [r]; ring
  have hC : C ≤ η * log 2 * r^2 := by
    have he : (4 : ℝ)^k = r^2 := by dsimp [r]; rw [pow_right_comm]; norm_num
    have := (div_le_iff₀ (mul_pos hη hlog)).mp (h₀ k hk)
    rwa [mul_comm, he] at this
  calc
    _ ≤ x + (8*r^3 * A + 48) * (3*r) := by rw [hpow]; gcongr
    _ ≤ C * r^4 := by
      dsimp [C]
      nlinarith only [mul_le_mul_of_nonneg_left (one_le_pow₀ hr : 1 ≤ r^4) hx,
        mul_le_mul_of_nonneg_right (one_le_pow₀ hr : 1 ≤ r^3) (show 0 ≤ r by linarith)]
    _ ≤ (η * log 2 * r^2) * r^4 := mul_le_mul_of_nonneg_right hC (by positivity)
    _ = η * log (peak k) := by rw [log_peak_eq, Nat.mul_comm 6 k, pow_mul]; dsimp [r]; ring

/-- On a positive nonrepeating orbit, weighted denominator losses are at least
`(1-ε) * log L_T` for every sufficiently large prefix, by the local count. -/
public theorem weighted_lcm_of_local (hloc : LocalCount) {n : ℕ → ℕ}
    (hstep : ∀ i, n (i+1) = step (n i)) (hpos : ∀ i, 0 < n i) (hinj : Function.Injective n)
    (ε : ℝ) (hε : 0 < ε) : ∃ T₀, ∀ T ≥ T₀, (1-ε)*log (prefixLcm n T) ≤ logLoss n T := by
  obtain ⟨A, hA⟩ := exists_nat_gt (576/ε)
  have hAε : 48 ≤ ε/12 * (A : ℝ) := by linarith only [(div_lt_iff₀ hε).mp hA]
  have hA₀ : A ≠ 0 := by rintro rfl; norm_num at hAε
  obtain ⟨d₀, hcount⟩ := cheapRecordCount_le hloc hpos hstep A
  obtain ⟨k₀, herr⟩ := record_error (log (n 0)) (log_natCast_nonneg _) A (show 0 < ε/2 by positivity)
  refine ⟨peak (max k₀ d₀) + 1, fun T hT => ?_⟩
  obtain ⟨k, hk, hcover, j, hj, hcross⟩ := prefix_scale hinj (show peak (max k₀ d₀) < T by omega)
  have hlcm : 0 < prefixLcm n T := Nat.pos_of_ne_zero (lcm_ne_zero_iff.mpr fun i _ => (hpos i).ne')
  have hprev : log (peak k) ≤ log (prefixLcm n T) := log_le_log (by dsimp [peak]; positivity)
    (Nat.cast_le.mpr (hcross.le.trans (Nat.le_of_dvd hlcm (dvd_lcm (mem_range_succ_iff.mpr hj)))))
  let d := k+1
  let Q := (d+2)^A
  let L := log ((d : ℝ)+2)
  let G := 48*L
  let B := logLoss n T
  let M := log (prefixLcm n T)
  have hQ : 1 < Q := Nat.one_lt_pow hA₀ (by dsimp [d]; omega)
  have hL : 0 ≤ L := log_nonneg (by dsimp [d]; push_cast; linarith)
  have hG : 0 ≤ G := by dsimp [G]; positivity
  have hlogQ : 0 < log Q := log_pos (by exact_mod_cast hQ)
  have hq : log Q = A * L := by simp [Q, L, log_pow]
  have hM : 0 ≤ M := log_natCast_nonneg _
  by_cases hBM : M ≤ B
  · change (1-ε)*M ≤ B
    nlinarith only [hBM, mul_nonneg hε.le hM]
  -- In the only remaining case `B < M`, the cutoff pays for the spoiled starts.
  have h3 : 2*B+M ≤ 3*M := by linarith only [lt_of_not_ge hBM]
  have hr : G ≤ ε/12 * log Q := by
    rw [hq, ← mul_assoc]; exact mul_le_mul_of_nonneg_right hAε hL
  have hbad : 2*(2*B+M)/log Q * G ≤ ε/2*M := by
    rw [div_mul_eq_mul_div, div_le_iff₀ hlogQ]
    calc
      _ ≤ 2*(3*M)*G := by gcongr
      _ ≤ 2*(3*M)*(ε/12*log Q) := by gcongr
      _ = _ := by ring
  have hc : (cheapRecordCount n T Q : ℝ) ≤ (2 : ℝ)^(3*d) := by
    exact_mod_cast hcount d (by dsimp [d]; omega) T hcover
  have he := (herr k (by omega)).trans (mul_le_mul_of_nonneg_left hprev (by positivity : 0 ≤ ε/2))
  have he' : log (n 0) + cheapRecordCount n T Q * log Q + G ≤ ε/2*M := calc
    _ ≤ log (n 0) + (2 : ℝ)^(3*d) * log Q + G := by gcongr
    _ = log (n 0) + ((2 : ℝ)^(3*(k+1)) * A + 48) * log ((k : ℝ)+3) := by
      rw [hq]; dsimp [G, L, d]; push_cast; ring_nf
    _ ≤ _ := he
  have hp := (weighted_prefix (T := T) (fun i _ => hpos i)
    (fun i _ heq => Nat.ne_of_lt (Nat.lt_succ_self i) (hinj heq)) hQ hG fun i hi =>
      step_log_growth (hpos i) (hpos (i+1)) (hstep i) (by dsimp [d]; omega) (hcover i hi.le)).2
  change M ≤ log (n 0) + B + (1 + 2*(2*B+M)/log Q)*G + cheapRecordCount n T Q * log Q at hp
  rw [add_mul, one_mul] at hp
  change (1-ε)*M ≤ B
  linarith only [hp, he', hbad]

end Aliquot.Loss

namespace Aliquot

/-- Issue #41, weighted loss estimate. `logLoss` sums the logarithms of the reduced
denominators of every step; `prefixLcm` includes both endpoints of the prefix.
The finite-height record bound is discharged internally. -/
public theorem weighted_loss_ge_lcm {n : ℕ → ℕ} (hstep : ∀ i, n (i+1) = step (n i))
    (hpos : ∀ i, 0 < n i) (hinj : Function.Injective n) (ε : ℝ) (hε : 0 < ε) :
    ∃ T₀, ∀ T ≥ T₀, (1-ε)*Real.log (Loss.prefixLcm n T) ≤ Loss.logLoss n T :=
  Loss.weighted_lcm_of_local Loss.localCount hstep hpos hinj ε hε

end Aliquot
