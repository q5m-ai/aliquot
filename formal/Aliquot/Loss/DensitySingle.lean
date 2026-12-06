module

public import Aliquot.Loss.DensityData

/-! # Stationary runs with at most one omitted prime

With a fixed outside part `b`, every step between distinct terms `b * p^e`
and `b * p^f` has the same smaller exponent: the exponent of `p` in `σ 1 b`.
The first and third steps of a stationary run would therefore repeat a term.
-/

public section

namespace Aliquot.Loss

open Finset
open scoped ArithmeticFunction.sigma

private theorem split_singleton (p : ℕ) {x : ℕ} (hx : 0 < x) :
    x = outsidePart {p} x * p ^ x.factorization p := by
  have inside : part (· ∈ ({p} : Finset ℕ)) x = p ^ x.factorization p := by simp [part]
  simpa only [outsidePart, inside] using (parts_mul (· ∈ ({p} : Finset ℕ)) hx).symm

private theorem factorization_pow_add_pow {p e f : ℕ} (hp : p.Prime) (hne : e ≠ f) :
    (p ^ e + p ^ f).factorization p = min e f := by
  wlog hlt : e < f generalizing e f
  · rw [add_comm, min_comm]
    exact this hne.symm (by omega)
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hlt
  have hsum : p ^ e + p ^ (e + k + 1) = p ^ e * (p * p ^ k + 1) := by
    rw [pow_succ, pow_add, mul_add, mul_one]; ac_rfl
  rw [min_eq_left hlt.le, hsum,
    Nat.factorization_mul (pow_ne_zero _ hp.ne_zero) (Nat.succ_ne_zero _), Finsupp.add_apply,
    Nat.factorization_pow_self hp, Nat.factorization_eq_zero_of_remainder _ hp.not_dvd_one, add_zero]

/-- Taking `p`-exponents in `b * (p^e + p^f) = σ 1 b * σ 1 (p^e)` pins
one endpoint of a stationary edge, independently of its direction. -/
private theorem edge_min {p b e f : ℕ} (hp : p.Prime) (hb : 0 < b) (hpb : ¬p ∣ b)
    (hne : e ≠ f) (hs : step (b * p ^ e) = b * p ^ f) :
    min e f = (σ 1 b).factorization p := by
  have hσ : b * (p ^ e + p ^ f) = σ 1 b * σ 1 (p ^ e) := by
    rw [← ArithmeticFunction.isMultiplicative_sigma.map_mul_of_coprime (hp.coprime_pow_of_not_dvd hpb),
      ArithmeticFunction.sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self]
    change b * (p ^ e + p ^ f) = step (b * p ^ e) + b * p ^ e
    rw [hs, mul_add, add_comm]
  have hσpow : (σ 1 (p ^ e)).factorization p = 0 := by
    rw [ArithmeticFunction.sigma_one_apply_prime_pow hp, geom_sum_succ]
    exact Nat.factorization_eq_zero_of_remainder _ hp.not_dvd_one
  have hsum := Nat.add_pos_left (pow_pos hp.pos e) (p ^ f)
  simpa only [Nat.factorization_mul hb.ne' hsum.ne',
    Nat.factorization_mul (ArithmeticFunction.sigma_pos 1 b hb.ne').ne'
      (ArithmeticFunction.sigma_pos 1 _ (pow_ne_zero e hp.ne_zero)).ne',
    Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd hpb, factorization_pow_add_pow hp hne,
    hσpow, zero_add, add_zero] using congrArg (fun x : ℕ => x.factorization p) hσ

/-- In any three consecutive steps of a positive injective orbit, some step
changes the outside part, even after omitting any one prime. -/
theorem uniformRun_one : UniformRun 1 3 := by
  intro n hs hpos hinj S hcard hprime i
  by_contra! hstat
  rcases Nat.eq_zero_or_pos S.card with hzero | hnonempty
  · obtain rfl := card_eq_zero.mp hzero
    apply hinj.ne (Nat.lt_succ_self i).ne
    apply Nat.eq_of_factorization_eq (hpos i).ne' (hpos (i+1)).ne'
    intro q
    simpa [outsidePart, factorization_part] using
      congrArg (fun x : ℕ => x.factorization q) (hstat i le_rfl (by omega))
  obtain ⟨p, rfl⟩ := card_eq_one.mp (show S.card = 1 by omega)
  have hp := hprime p (mem_singleton_self p)
  let b := outsidePart {p} (n i)
  let e (j : ℕ) := (n (i+j)).factorization p
  have hb : 0 < b := part_pos _ (hpos i)
  have hpb : ¬p ∣ b := outside_not_dvd {p} (mem_singleton_self _) (hpos i) hp
  have fixed (j : ℕ) (hj : j ≤ 3) : outsidePart {p} (n (i+j)) = b := by
    induction j with
    | zero => rfl
    | succ j ih => exact (hstat (i+j) (by omega) (by omega)).symm.trans (ih (by omega))
  have term (j : ℕ) (hj : j ≤ 3) : n (i+j) = b * p ^ e j := by
    rw [← fixed j hj]; exact split_singleton p (hpos _)
  have inj {j k : ℕ} (hj : j ≤ 3) (hk : k ≤ 3) (he : e j = e k) : j = k :=
    Nat.add_left_cancel (hinj (by rw [term j hj, term k hk, he]))
  have endpoint (j : ℕ) (hj : j < 3) :
      ∃ t, j ≤ t ∧ t ≤ j+1 ∧ e t = (σ 1 b).factorization p := by
    have hne : e j ≠ e (j+1) := fun h => (Nat.lt_succ_self j).ne (inj hj.le hj h)
    have hmin := edge_min hp hb hpb hne (by
      rw [← term j hj.le, ← term (j+1) hj]; exact (hs (i+j)).symm)
    rcases min_choice (e j) (e (j+1)) with h | h
    · exact ⟨j, le_rfl, Nat.le_succ _, h.symm.trans hmin⟩
    · exact ⟨j+1, Nat.le_succ _, le_rfl, h.symm.trans hmin⟩
  obtain ⟨t, _, ht, het⟩ := endpoint 0 (by decide)
  obtain ⟨u, hu, hu', heu⟩ := endpoint 2 (by decide)
  have htu : t = u := inj (by omega) hu' (het.trans heu.symm)
  omega

end Aliquot.Loss
