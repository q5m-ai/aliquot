module

public import Aliquot.Loss.PureLinear

/-! # Occupied scales for real sizes in a segment

For a nonunit source `n`, its least prime divisor determines the step ratio up
to a multiplicative factor depending only on the support cardinality. Thus a
log-size difference on an interval is close to a linear form: the integer
coordinates count edges of each kind in the interval.
-/

@[expose] public section

namespace Aliquot.Loss.Pure

open Finset Real
open scoped ArithmeticFunction.sigma Classical

private noncomputable def ratioFactor (s : ℕ) : ℝ := 2 ^ (s + 1)

private theorem one_le_ratioFactor (s : ℕ) : 1 ≤ ratioFactor s := one_le_pow₀ (by norm_num)

/-- `n/p` contributes a single term to the sum of proper divisors. -/
private theorem abundancy_lower {n p : ℕ} (hn : 0 < n) (hp : p.Prime) (hd : p ∣ n) :
    1 + 1 / (p : ℝ) ≤ (σ 1 n : ℝ) / n := by
  have hm : n / p ∈ n.properDivisors := Nat.mem_properDivisors.mpr
    ⟨Nat.div_dvd_of_dvd hd, Nat.div_lt_self hn hp.one_lt⟩
  have hs : n / p + n ≤ σ 1 n := by
    rw [ArithmeticFunction.sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]
    exact Nat.add_le_add_right (single_le_sum (f := id) (fun _ _ => Nat.zero_le _) hm) n
  have hs' : ((n / p : ℕ) : ℝ) + n ≤ (σ 1 n : ℝ) := by exact_mod_cast hs
  rw [Nat.cast_div hd (Nat.cast_ne_zero.mpr hp.ne_zero)] at hs'
  apply (le_div_iff₀ (Nat.cast_pos.mpr hn)).mpr
  calc
    (1 + 1 / (p : ℝ)) * n = n / (p : ℝ) + n := by ring
    _ ≤ _ := hs'

private theorem geom_factor_le {q : ℝ} (hq : 2 ≤ q) (e : ℕ) :
    (∑ j ∈ range (e + 1), q ^ j) / q ^ e ≤ 1 + 2 / q := by
  have hq₀ : 0 < q := by linarith
  have hq₁ : 0 < q - 1 := by linarith
  calc
    _ ≤ q / (q - 1) := (div_le_div_iff₀ (pow_pos hq₀ _) hq₁).mpr (by
      have h := geom_sum_mul q (e + 1)
      rw [pow_succ] at h
      linarith only [h])
    _ ≤ _ := by field_simp; linarith

private theorem pow_excess_le {a : ℝ} (ha : 0 ≤ a) (ha₁ : a ≤ 1) (s : ℕ) :
    (1 + a) ^ s - 1 ≤ 2 ^ s * a := calc
  _ = (∑ j ∈ range s, (1 + a) ^ j) * a := by simpa using (geom_sum_mul (1 + a) s).symm
  _ ≤ (∑ j ∈ range s, (2 : ℝ) ^ j) * a := mul_le_mul_of_nonneg_right
    (sum_le_sum fun j _ => pow_le_pow_left₀ (by linarith) (by linarith) j) ha
  _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith only [geom_sum_mul (2 : ℝ) s]) ha

/-- Bound every normalized prime-power divisor sum using the *same* least prime. -/
private theorem abundancy_upper {n s : ℕ} (hn : 0 < n) (hne : n ≠ 1)
    (hs : n.primeFactors.card ≤ s) :
    (σ 1 n : ℝ) / n ≤ 1 + ratioFactor s / n.minFac := by
  let p : ℝ := n.minFac
  have hp : 2 ≤ p := by dsimp [p]; exact_mod_cast (Nat.minFac_prime hne).two_le
  have hp₀ : 0 < p := by linarith
  have ha : 0 ≤ 2 / p := by positivity
  have hnprod : (n : ℝ) = ∏ q ∈ n.primeFactors, (q : ℝ) ^ n.factorization q := by
    exact_mod_cast Nat.prod_primeFactors_pow_factorization hn.ne'
  calc
    _ = ∏ q ∈ n.primeFactors,
        (∑ j ∈ range (n.factorization q + 1), (q : ℝ) ^ j) / (q : ℝ) ^ n.factorization q := by
      rw [prod_div_distrib, ← hnprod,
        ArithmeticFunction.sigma_eq_prod_primeFactors_sum_range_factorization_pow_mul hn.ne']
      simp
    _ ≤ ∏ _q ∈ n.primeFactors, (1 + 2 / p) := by
      refine prod_le_prod₀ ?_ ?_
      · intro q _
        exact div_nonneg (sum_nonneg fun j _ => pow_nonneg (Nat.cast_nonneg q) j)
          (pow_nonneg (Nat.cast_nonneg q) _)
      intro q hq
      have hq₂ := (Nat.prime_of_mem_primeFactors hq).two_le
      have hpq : p ≤ (q : ℝ) := by
        dsimp [p]; exact_mod_cast Nat.minFac_le_of_dvd hq₂ (Nat.dvd_of_mem_primeFactors hq)
      exact (geom_factor_le (by exact_mod_cast hq₂) _).trans
        (add_le_add_right (div_le_div_of_nonneg_left (by norm_num) hp₀ hpq) 1)
    _ = (1 + 2 / p) ^ n.primeFactors.card := by simp
    _ ≤ (1 + 2 / p) ^ s := pow_le_pow_right₀ (by linarith) hs
    _ ≤ 1 + 2 ^ s * (2 / p) := by
      linarith only [pow_excess_le ha ((div_le_one hp₀).mpr hp) s]
    _ = _ := by unfold ratioFactor; rw [pow_succ]; dsimp [p]; ring

/-- Passing from the abundancy `I` to the step ratio `A*I-1` preserves the
multiplicative comparison, including when `A = 1`. -/
private theorem log_ratio_near {A p I K : ℝ} (hA : 1 ≤ A) (hp : 0 < p) (hK : 1 ≤ K)
    (hl : 1 + 1 / p ≤ I) (hu : I ≤ 1 + K / p) :
    |log (A * I - 1) - log (A - 1 + A / p)| ≤ log K := by
  let B := A - 1 + A / p
  have hA₀ : 0 < A := zero_lt_one.trans_le hA
  have hB : 0 < B := add_pos_of_nonneg_of_pos (sub_nonneg.mpr hA) (div_pos hA₀ hp)
  have hlo : B ≤ A * I - 1 := calc
    _ = A * (1 + 1 / p) - 1 := by dsimp [B]; ring
    _ ≤ _ := sub_le_sub_right (mul_le_mul_of_nonneg_left hl hA₀.le) _
  have hhi : A * I - 1 ≤ K * B := calc
    _ ≤ A * (1 + K / p) - 1 := sub_le_sub_right (mul_le_mul_of_nonneg_left hu hA₀.le) _
    _ = (A - 1) + K * (A / p) := by ring
    _ ≤ K * (A - 1) + K * (A / p) := add_le_add_left
      (le_mul_of_one_le_left (sub_nonneg.mpr hA) hK) _
    _ = _ := by dsimp [B]; ring
  have hlog := log_le_log (hB.trans_le hlo) hhi
  rw [log_mul (zero_lt_one.trans_le hK).ne' hB.ne'] at hlog
  change |log (A * I - 1) - log B| ≤ log K
  rw [abs_of_nonneg (sub_nonneg.mpr (log_le_log hB hlo))]
  linarith only [hlog]

private noncomputable def stepCoeff {P : Finset ℕ} (A : ℝ) : Option P → ℝ
  | none => log (A - 1)
  | some p => log (A - 1 + A / (p.val : ℝ))

private theorem edge_near {s N : ℕ} {P : Finset ℕ} (w : Segment P N) (hs : P.card ≤ s)
    (i : ℕ) (hi : i < N) : ∃ k : Option P,
    |log (w.x (i+1)) - log (w.x i) - stepCoeff w.A k| ≤ log (ratioFactor s) := by
  have hn := (w.supp i hi.le).1
  have hy := (w.supp (i+1) hi).1
  have hnext : (w.x (i+1) : ℝ) = (w.A : ℝ) * (σ 1 (w.x i) : ℕ) - w.x i := by
    exact_mod_cast w.next i hi
  by_cases h : w.x i = 1
  · refine ⟨none, ?_⟩
    simp only [h, ArithmeticFunction.sigma_one, Nat.cast_one, mul_one] at hnext
    simpa only [stepCoeff, h, Nat.cast_one, log_one, sub_zero, hnext, sub_self, abs_zero] using
      log_nonneg (one_le_ratioFactor s)
  · let p := (w.x i).minFac
    have hp : p.Prime := Nat.minFac_prime h
    have hd : p ∣ w.x i := Nat.minFac_dvd _
    have hpP := (w.supp i hi.le).2 (Nat.mem_primeFactors.mpr ⟨hp, hd, hn.ne'⟩)
    refine ⟨some ⟨p, hpP⟩, ?_⟩
    have hn' : (w.x i : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
    rw [← log_div (Nat.cast_ne_zero.mpr hy.ne') hn', hnext, sub_div, div_self hn', mul_div_assoc]
    exact log_ratio_near (by exact_mod_cast w.one_le) (Nat.cast_pos.mpr hp.pos)
      (one_le_ratioFactor s) (abundancy_lower hn hp hd)
      (abundancy_upper hn h ((card_le_card (w.supp i hi.le).2).trans hs))

/-- Embed the prime labels and the unit label into one fixed dimension, and
extend their coefficients by zero at any spare coordinates. -/
private theorem step_model {s N : ℕ} {P : Finset ℕ} (w : Segment P N) (hs : P.card ≤ s) :
    ∃ (β : Fin (s+1) → ℝ) (c : ℕ → Fin (s+1)), ∀ i < N,
      |log (w.x (i+1)) - log (w.x i) - β (c i)| ≤ log (ratioFactor s) := by
  classical
  obtain ⟨e : Option P ↪ Fin (s+1)⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Option P) ≤ Fintype.card (Fin (s+1)) by simpa using hs)
  let β := Function.extend e (stepCoeff (P := P) w.A) (fun _ => 0)
  choose! k hk using edge_near w hs
  refine ⟨β, fun i => e (k i), fun i hi => ?_⟩
  simpa only [β, e.injective.extend_apply] using hk i hi

/-- Telescope over `[a,b)`. The coordinates of the form count the edges with
that label, so each lies in the integer box, independently of the coefficients. -/
private theorem interval_form {d N : ℕ} {T : ℕ → ℝ} {β : Fin d → ℝ} {c : ℕ → Fin d}
    {E : ℝ} (hE : 0 ≤ E) (hc : ∀ i < N, |T (i+1) - T i - β (c i)| ≤ E)
    {a b : ℕ} (hab : a ≤ b) (hb : b ≤ N) : ∃ z : Fin d → ℤ,
    (∀ k, |z k| ≤ (N : ℤ)) ∧ |T b - T a - ∑ k, β k * (z k : ℝ)| ≤ E * (N+1) := by
  classical
  let J := Ico a b
  let z (k : Fin d) : ℤ := ((J.filter fun i => c i = k).card : ℕ)
  have hJN : J.card ≤ N := by dsimp [J]; rw [Nat.card_Ico]; omega
  refine ⟨z, ?_, ?_⟩
  · intro k
    rw [abs_of_nonneg (show 0 ≤ z k by dsimp [z]; positivity)]
    dsimp only [z]
    exact_mod_cast (card_filter_le J (fun i => c i = k)).trans hJN
  have hdot : ∑ k, β k * (z k : ℝ) = ∑ i ∈ J, β (c i) := calc
    _ = ∑ k, ∑ i ∈ J, if c i = k then β k else 0 := by
      refine sum_congr rfl fun k _ => ?_
      rw [← sum_filter]
      simp [z, mul_comm]
    _ = _ := by rw [sum_comm]; simp
  calc
    _ = |∑ i ∈ J, (T (i+1) - T i - β (c i))| := by
      rw [hdot, sum_sub_distrib, sum_Ico_sub T hab]
    _ ≤ ∑ i ∈ J, |T (i+1) - T i - β (c i)| := abs_sum_le_sum_abs ..
    _ ≤ ∑ _i ∈ J, E := sum_le_sum fun i hi => hc i ((mem_Ico.mp hi).2.trans_le hb)
    _ = E * (J.card : ℝ) := by simp [mul_comm]
    _ ≤ E * (N+1) := mul_le_mul_of_nonneg_left (by exact_mod_cast (by omega : J.card ≤ N+1)) hE

/-- The larger endpoint magnitude controls the sum to a factor four. Splitting
at the doubled scale restores the factor two without taking a product of covers. -/
private theorem covers_pair {U : Finset ℝ} {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h₁ : Covers 2 U (1+a)) (h₂ : Covers 2 U (1+b)) :
    Covers 2 (U ∪ U.image (2 * ·)) (1+a+b) := by
  classical
  have hmax : Covers 2 U (1 + max a b) := by
    rcases le_total a b with h | h
    · simpa only [max_eq_right h] using h₂
    · simpa only [max_eq_left h] using h₁
  obtain ⟨u, hu, hu₀, hlu, huu⟩ := hmax
  have hsum : max a b ≤ a+b := max_le (by linarith) (by linarith)
  by_cases h : 1+a+b ≤ 2*u
  · exact ⟨u, mem_union_left _ hu, hu₀, by linarith, h⟩
  · refine ⟨2*u, mem_union_right _ (mem_image_of_mem _ hu), by positivity, by linarith, ?_⟩
    linarith only [le_max_left a b, le_max_right a b, huu]

/-- With at most `s` support primes, the two-endpoint log-size distances
occupy `O_s(ell N)` factor-two intervals, uniformly in the segment. -/
theorem sizeCover (s : ℕ) : SizeCover s := by
  classical
  obtain ⟨C, hC⟩ := linearCover (s+1) (log (ratioFactor s))
  refine ⟨2*C, ?_⟩
  intro P N w hs j hj
  let T (i : ℕ) := log (w.x i)
  obtain ⟨β, c, hc⟩ := step_model w hs
  obtain ⟨U, hU, h⟩ := hC N β
  refine ⟨U ∪ U.image (2 * ·), ?_, ?_⟩
  · calc
      _ ≤ U.card + (U.image (2 * ·)).card := card_union_le ..
      _ ≤ U.card + U.card := Nat.add_le_add_left card_image_le _
      _ ≤ _ := by rw [Nat.mul_assoc, two_mul]; exact Nat.add_le_add hU hU
  · have fwd (a b : ℕ) (hab : a ≤ b) (hb : b ≤ N) : Covers 2 U (1 + |T b - T a|) := by
      obtain ⟨z, hz, he⟩ := interval_form (T := T) (log_nonneg (one_le_ratioFactor s)) hc hab hb
      exact h z hz _ he
    have both (a b : ℕ) (ha : a ≤ N) (hb : b ≤ N) : Covers 2 U (1 + |T a - T b|) := by
      rcases le_total a b with hab | hba
      · rw [abs_sub_comm]; exact fwd a b hab hb
      · exact fwd b a hba ha
    intro i hi
    exact covers_pair (abs_nonneg _) (abs_nonneg _) (both i j hi.le hj.le)
      (both (i+1) (j+1) hi hj)

end Aliquot.Loss.Pure
