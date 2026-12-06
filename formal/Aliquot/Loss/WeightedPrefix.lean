module

public import Aliquot.Loss.WeightedData

/-! # Weighted prefix accounting (#41, §4)

The accounting is for an arbitrary finite prefix of positive integers with unequal
neighbors. Its only growth parameter is a bound on the one-step log ratio.
-/

public section

namespace Aliquot.Loss

open Finset

private abbrev stepNum (n : ℕ → ℕ) (i : ℕ) := num (n i) (n (i+1))
private abbrev stepDen (n : ℕ → ℕ) (i : ℕ) := den (n i) (n (i+1))
private noncomputable def stepWeight (n : ℕ → ℕ) (i : ℕ) : ℝ :=
  Real.log (stepNum n i) + Real.log (stepDen n i)

private theorem gcd_mul_num (x y : ℕ) : x.gcd y * num x y = y :=
  Nat.mul_div_cancel' (Nat.gcd_dvd_right x y)

private theorem gcd_mul_den (x y : ℕ) : x.gcd y * den x y = x :=
  Nat.mul_div_cancel' (Nat.gcd_dvd_left x y)

private theorem num_pos (x : ℕ) {y : ℕ} (hy : 0 < y) : 0 < num x y :=
  Nat.pos_of_mul_pos_left ((gcd_mul_num x y).symm ▸ hy)

private theorem den_pos {x : ℕ} (hx : 0 < x) (y : ℕ) : 0 < den x y :=
  Nat.pos_of_mul_pos_left ((gcd_mul_den x y).symm ▸ hx)

private theorem log_mul_nat {x y : ℕ} (hx : 0 < x) (hy : 0 < y) :
    Real.log (x*y : ℕ) = Real.log x + Real.log y := by
  rw [Nat.cast_mul, Real.log_mul (Nat.cast_ne_zero.mpr hx.ne') (Nat.cast_ne_zero.mpr hy.ne')]

private theorem log_mono_nat {x y : ℕ} (hx : 0 < x) (hxy : x ≤ y) :
    Real.log x ≤ Real.log y := Real.log_le_log (Nat.cast_pos.mpr hx) (Nat.cast_le.mpr hxy)

private theorem log_num_sub_log_den {x y : ℕ} (hx : 0 < x) (hy : 0 < y) :
    Real.log (num x y) - Real.log (den x y) = Real.log y - Real.log x := by
  have hg := Nat.gcd_pos_of_pos_left y hx
  have h₁ := log_mul_nat hg (num_pos x hy)
  have h₂ := log_mul_nat hg (den_pos hx y)
  rw [gcd_mul_num] at h₁
  rw [gcd_mul_den] at h₂
  linarith

private theorem weight_ge_log {n : ℕ → ℕ} {i k : ℕ} (hk : 0 < k)
    (h : k ≤ stepNum n i ∨ k ≤ stepDen n i) : Real.log k ≤ stepWeight n i := by
  rcases h with h | h
  · exact (log_mono_nat hk h).trans (le_add_of_nonneg_right (Real.log_natCast_nonneg _))
  · exact (log_mono_nat hk h).trans (le_add_of_nonneg_left (Real.log_natCast_nonneg _))

private theorem weight_ge_log_two {n : ℕ → ℕ} {i : ℕ}
    (hx : 0 < n i) (hy : 0 < n (i+1)) (hne : n i ≠ n (i+1)) :
    Real.log 2 ≤ stepWeight n i := by
  have hd : stepNum n i ≠ stepDen n i := by
    intro e
    apply hne
    simpa only [stepNum, stepDen, gcd_mul_den, gcd_mul_num] using
      congrArg ((n i).gcd (n (i+1)) * ·) e.symm
  apply weight_ge_log (k := 2) (by decide)
  have h₁ : 0 < stepNum n i := num_pos _ hy
  have h₂ : 0 < stepDen n i := den_pos hx _
  omega

private theorem dvd_prefixLcm (n : ℕ → ℕ) {i t : ℕ} (hi : i ≤ t) : n i ∣ prefixLcm n t :=
  dvd_lcm (mem_range.mpr (Nat.lt_succ_of_le hi))

private theorem prefixLcm_pos {n : ℕ → ℕ} {T t : ℕ} (hpos : ∀ i ≤ T, 0 < n i) (ht : t ≤ T) :
    0 < prefixLcm n t := by
  apply Nat.pos_of_ne_zero (Finset.lcm_ne_zero_iff.mpr ?_)
  intro i hi
  exact (hpos i ((Nat.le_of_lt_succ (mem_range.mp hi)).trans ht)).ne'

private theorem prefixLcm_zero (n : ℕ → ℕ) : prefixLcm n 0 = n 0 := by
  simp [prefixLcm]

private theorem prefixLcm_succ (n : ℕ → ℕ) (i : ℕ) :
    prefixLcm n (i+1) = (n (i+1)).lcm (prefixLcm n i) := by
  unfold prefixLcm
  rw [range_add_one (n := i+1), lcm_insert, lcm_eq_nat_lcm]

/-- The difference of log LCMs on one step: exactly the weight of first visits. -/
private noncomputable def gain (n : ℕ → ℕ) (i : ℕ) :=
  Real.log (prefixLcm n (i+1)) - Real.log (prefixLcm n i)

private theorem gain_le_log_num {n : ℕ → ℕ} {T i : ℕ} (hpos : ∀ j ≤ T, 0 < n j) (hi : i < T) :
    gain n i ≤ Real.log (stepNum n i) := by
  have hL := prefixLcm_pos hpos hi.le
  have hA := num_pos (n i) (hpos (i+1) hi)
  have hg := (Nat.gcd_dvd_left (n i) (n (i+1))).trans (dvd_prefixLcm n (le_refl i))
  have hdiv : prefixLcm n (i+1) ∣ prefixLcm n i * stepNum n i := by
    rw [prefixLcm_succ]
    refine Nat.lcm_dvd ?_ (Nat.dvd_mul_right ..)
    simpa only [stepNum, gcd_mul_num] using Nat.mul_dvd_mul_right hg (stepNum n i)
  have h := log_mono_nat (prefixLcm_pos hpos hi) (Nat.le_of_dvd (Nat.mul_pos hL hA) hdiv)
  rw [log_mul_nat hL hA] at h
  exact sub_le_iff_le_add'.mpr h

private def recAt (n : ℕ → ℕ) (i : ℕ) := firstRecord (n i) (n (i+1)) 1

/-- After an earlier occurrence of the very same record, the new endpoint
valuation at every changed prime has already been seen. At an unchanged prime
it was already present just before the step. -/
private theorem prefixLcm_eq_of_repeat {n : ℕ → ℕ} {T j i : ℕ} (hpos : ∀ k ≤ T, 0 < n k)
    (hji : j < i) (hi : i < T) (he : recAt n j = recAt n i) :
    prefixLcm n (i+1) = prefixLcm n i := by
  have hL := prefixLcm_pos hpos hi.le
  have hy := hpos (i+1) hi
  have hval (k : ℕ) (hk : k ≤ i) :=
    (Nat.factorization_le_iff_dvd (hpos k (hk.trans hi.le)).ne' hL.ne').mpr (dvd_prefixLcm n hk)
  rw [prefixLcm_succ]
  apply Nat.eq_of_factorization_eq (Nat.lcm_pos hy hL).ne' hL.ne'
  intro p
  rw [Nat.factorization_lcm hy.ne' hL.ne', Finsupp.sup_apply, sup_eq_right]
  by_cases same : (n i).factorization p = (n (i+1)).factorization p
  · rw [← same]; exact hval i le_rfl p
  · have e : changes (n j) (n (j+1)) p = changes (n i) (n (i+1)) p :=
      congrArg (fun c : FirstRecord => c.2.2 p) he
    by_cases prev : (n j).factorization p = (n (j+1)).factorization p
    · simp [changes, same, prev] at e
    · simp [changes, same, prev] at e
      rw [← e.2]; exact hval (j+1) hji p

private theorem total_weight_le {n : ℕ → ℕ} {T : ℕ} (hpos : ∀ i ≤ T, 0 < n i) :
    ∑ i ∈ range T, stepWeight n i ≤ 2*logLoss n T + Real.log (prefixLcm n T) := by
  have e : ∑ i ∈ range T, (Real.log (stepNum n i) - Real.log (stepDen n i)) =
      Real.log (n T) - Real.log (n 0) := by
    rw [← sum_range_sub (fun i => Real.log (n i)) T]
    exact sum_congr rfl fun i hi => log_num_sub_log_den (hpos i (mem_range.mp hi).le)
      (hpos (i+1) (mem_range.mp hi))
  rw [sum_sub_distrib] at e
  simp only [stepWeight, sum_add_distrib]
  have hlast := log_mono_nat (hpos T le_rfl)
    (Nat.le_of_dvd (prefixLcm_pos hpos le_rfl) (dvd_prefixLcm n (le_refl T)))
  unfold logLoss
  linarith only [e, hlast, Real.log_natCast_nonneg (n 0)]

/-- A large single step spoils at most the pair starting there and its predecessor. -/
private def largeSteps (n : ℕ → ℕ) (T Q : ℕ) :=
  (range T).filter fun i => Q < stepNum n i ∨ Q < stepDen n i

private theorem mem_cheap_iff {n : ℕ → ℕ} {T Q i : ℕ} : i ∈ cheapEdges n T Q ↔
    i < T-1 ∧ stepNum n i ≤ Q ∧ stepDen n i ≤ Q ∧ stepNum n (i+1) ≤ Q ∧ stepDen n (i+1) ≤ Q := by
  simp [cheapEdges, stepNum, stepDen]

private theorem cheap_subset_range (n : ℕ → ℕ) (T Q : ℕ) : cheapEdges n T Q ⊆ range T :=
  fun _ hi => mem_range.mpr ((mem_cheap_iff.mp hi).1.trans_le (Nat.sub_le T 1))

private theorem card_noncheap (n : ℕ → ℕ) (T Q : ℕ) :
    (range T \ cheapEdges n T Q).card ≤ 1 + 2*(largeSteps n T Q).card := by
  let bad := largeSteps n T Q
  have small (i : ℕ) (hi : i < T) (hb : i ∉ bad) : stepNum n i ≤ Q ∧ stepDen n i ≤ Q := by
    simpa [bad, largeSteps, hi, not_or] using hb
  have hsub : range T \ cheapEdges n T Q ⊆ insert (T-1) (bad ∪ bad.image Nat.pred) := by
    intro i hi
    obtain ⟨hit, hc⟩ := mem_sdiff.mp hi
    have ht := mem_range.mp hit
    by_cases last : i = T-1
    · exact mem_insert.mpr (.inl last)
    apply mem_insert_of_mem
    by_cases hb : i ∈ bad
    · exact mem_union_left _ hb
    apply mem_union_right
    refine mem_image.mpr ⟨i+1, ?_, rfl⟩
    by_contra hn
    have hs := small i ht hb
    exact hc (mem_cheap_iff.mpr ⟨by omega, hs.1, hs.2, small (i+1) (by omega) hn⟩)
  have h₁ := card_insert_le (T-1) (bad ∪ bad.image Nat.pred)
  have h₂ := card_union_le bad (bad.image Nat.pred)
  have h₃ := card_image_le (s := bad) (f := Nat.pred)
  have h₄ := card_le_card hsub
  change _ ≤ 1 + 2*bad.card
  omega

private theorem noncheap_count_le {n : ℕ → ℕ} {T Q : ℕ} (hpos : ∀ i ≤ T, 0 < n i) (hQ : 1 < Q) :
    ((range T \ cheapEdges n T Q).card : ℝ) ≤
      1 + 2*(2*logLoss n T + Real.log (prefixLcm n T))/Real.log Q := by
  have hlogQ := Real.log_pos (show (1:ℝ) < Q by exact_mod_cast hQ)
  have hweight : ((largeSteps n T Q).card : ℝ) * Real.log Q ≤
      2*logLoss n T + Real.log (prefixLcm n T) := calc
    _ = ∑ _i ∈ largeSteps n T Q, Real.log Q := by simp
    _ ≤ ∑ i ∈ largeSteps n T Q, stepWeight n i := by
      apply sum_le_sum
      intro i hi
      exact weight_ge_log (by omega) ((mem_filter.mp hi).2.imp le_of_lt le_of_lt)
    _ ≤ ∑ i ∈ range T, stepWeight n i :=
      sum_le_sum_of_subset_of_nonneg (filter_subset ..) fun _ _ _ =>
        add_nonneg (Real.log_natCast_nonneg _) (Real.log_natCast_nonneg _)
    _ ≤ _ := total_weight_le hpos
  calc
    _ ≤ 1 + 2*((largeSteps n T Q).card : ℝ) := by exact_mod_cast card_noncheap n T Q
    _ ≤ _ := by
      rw [mul_div_assoc]
      exact add_le_add le_rfl (mul_le_mul_of_nonneg_left ((le_div_iff₀ hlogQ).mpr hweight) (by norm_num))

private theorem cheap_gain_le {n : ℕ → ℕ} {T : ℕ} (hpos : ∀ i ≤ T, 0 < n i) (Q : ℕ) :
    ∑ i ∈ cheapEdges n T Q, gain n i ≤ (cheapRecordCount n T Q : ℝ) * Real.log Q := by
  classical
  let C := cheapEdges n T Q
  let active := C.filter fun i => prefixLcm n (i+1) ≠ prefixLcm n i
  have hsub : active ⊆ C := filter_subset ..
  have unique_at {j i : ℕ} (hji : j < i) (hi : i ∈ active) (e : recAt n j = recAt n i) : False :=
    (mem_filter.mp hi).2 (prefixLcm_eq_of_repeat hpos hji
      (mem_range.mp (cheap_subset_range n T Q (hsub hi))) e)
  have hinj : Set.InjOn (recAt n) ↑active := by
    intro i hi j hj e
    rcases lt_trichotomy i j with h | h | h
    · exact (unique_at h hj e).elim
    · exact h
    · exact (unique_at h hi e.symm).elim
  have hcard : active.card ≤ cheapRecordCount n T Q := by
    rw [← card_image_of_injOn hinj]
    exact card_le_card (image_subset_image hsub)
  calc
    ∑ i ∈ C, gain n i = ∑ i ∈ active, gain n i := by
      symm; apply sum_subset hsub
      intro i hi hn
      have he : prefixLcm n (i+1) = prefixLcm n i := by
        by_contra h; exact hn (mem_filter.mpr ⟨hi,h⟩)
      simp [gain, he]
    _ ≤ ∑ _i ∈ active, Real.log Q := by
      apply sum_le_sum
      intro i hi
      have hc := mem_cheap_iff.mp (hsub hi)
      have ht := hc.1.trans_le (Nat.sub_le T 1)
      exact (gain_le_log_num hpos ht).trans (log_mono_nat (num_pos _ (hpos (i+1) ht)) hc.2.1)
    _ = (active.card : ℝ) * Real.log Q := by simp
    _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast hcard) (Real.log_natCast_nonneg Q)

/-- Exact weighted accounting on the prefix `n 0, …, n T`. Cheap starts are
charged once per distinct record, and all other starts cost at most their
logarithmic denominator plus `G`. -/
theorem weighted_prefix {n : ℕ → ℕ} {T Q : ℕ} {G : ℝ}
    (hpos : ∀ i ≤ T, 0 < n i) (hdiff : ∀ i < T, n i ≠ n (i+1))
    (hQ : 1 < Q) (hG : 0 ≤ G) (hr : ∀ i < T, Real.log (n (i+1)) - Real.log (n i) ≤ G) :
    let M := Real.log (prefixLcm n T)
    let B := logLoss n T
    (T : ℝ)*Real.log 2 ≤ 2*B + M ∧
      M ≤ Real.log (n 0) + B + (1 + 2*(2*B + M)/Real.log Q)*G +
        (cheapRecordCount n T Q : ℝ)*Real.log Q := by
  constructor
  · calc
      (T : ℝ)*Real.log 2 = ∑ _i ∈ range T, Real.log 2 := by simp
      _ ≤ ∑ i ∈ range T, stepWeight n i := sum_le_sum fun i hi =>
        weight_ge_log_two (hpos i (mem_range.mp hi).le) (hpos (i+1) (mem_range.mp hi)) (hdiff i (mem_range.mp hi))
      _ ≤ _ := total_weight_le hpos
  · let other := range T \ cheapEdges n T Q
    have hother : ∑ i ∈ other, gain n i ≤ logLoss n T + (other.card : ℝ)*G := calc
      _ ≤ ∑ i ∈ other, (Real.log (stepDen n i) + G) := by
        apply sum_le_sum
        intro i hi
        have ht := mem_range.mp (mem_sdiff.mp hi).1
        apply (gain_le_log_num hpos ht).trans
        have e := log_num_sub_log_den (hpos i ht.le) (hpos (i+1) ht)
        linarith only [e, hr i ht]
      _ = (∑ i ∈ other, Real.log (stepDen n i)) + (other.card : ℝ)*G := by simp [sum_add_distrib]
      _ ≤ _ := add_le_add_left (sum_le_sum_of_subset_of_nonneg sdiff_subset
        (fun i _ _ => Real.log_natCast_nonneg (stepDen n i))) _
    have htel : ∑ i ∈ other, gain n i + ∑ i ∈ cheapEdges n T Q, gain n i =
        Real.log (prefixLcm n T) - Real.log (n 0) := calc
      _ = ∑ i ∈ range T, gain n i := sum_sdiff (cheap_subset_range n T Q)
      _ = _ := by simpa only [gain, prefixLcm_zero] using sum_range_sub (fun i => Real.log (prefixLcm n i)) T
    have hcount := mul_le_mul_of_nonneg_right (noncheap_count_le hpos hQ) hG
    linarith only [htel, hother, hcount, cheap_gain_le hpos Q]

end Aliquot.Loss
