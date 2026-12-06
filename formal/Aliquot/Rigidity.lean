module

public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Local two-step rigidity (Omar Ismail, issue #41, §1)

Changing the three exponents at one prime across two solutions in a vanishing-subsum
class gives a Laurent-polynomial identity. We compare its coefficients directly; in
particular no choice of a positive real root or sign of an exponent is needed.
-/

@[expose] public section

namespace Aliquot

/-- The ordinary sum of proper divisors, with `step 0 = 0`. -/
def step (n : ℕ) := ∑ d ∈ n.properDivisors, d

private theorem sigma_eq (n : ℕ) : ArithmeticFunction.sigma 1 n = step n + n := by
  rw [ArithmeticFunction.sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self, step]

/-- Two actual steps cancel the common cofactor, even when it varies between triples. -/
theorem cancel_common_factor {d x y z : ℕ} (hd : 0 < d) (hx : d.Coprime x) (hy : d.Coprime y)
    (h₁ : step (d * x) = d * y) (h₂ : step (d * y) = d * z) :
    (x + y) * ArithmeticFunction.sigma 1 y = (y + z) * ArithmeticFunction.sigma 1 x := by
  have h (a b : ℕ) (hc : d.Coprime a) (hs : step (d * a) = d * b) :
      d * (a + b) = ArithmeticFunction.sigma 1 d * ArithmeticFunction.sigma 1 a := by
    rw [← ArithmeticFunction.isMultiplicative_sigma.map_mul_of_coprime hc, sigma_eq, hs]; ring
  apply Nat.eq_of_mul_eq_mul_left hd
  rw [← mul_assoc, h x y hx h₁, ← mul_assoc, h y z hy h₂]; ring

namespace Rigidity

/-- A Laurent monomial of degree `i` with rational coefficient `v`. -/
noncomputable abbrev term (i : ℤ) (v : ℚ) : AddMonoidAlgebra ℚ ℤ := .single i v

private def weight (e j : ℤ) (w : ℚ) := if e = j then w else 0

private theorem support_four {a b c d j : ℤ} {w x y z : ℚ}
    (hw : 0 < w) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) :
    0 < weight a j w + weight b j x + weight c j y + weight d j z ↔
      a = j ∨ b = j ∨ c = j ∨ d = j := by
  unfold weight; split_ifs <;> simp_all <;> linarith

/-- Coefficient rigidity. `haway` encodes the elementary arithmetic fact that multiplying
by a power of the chosen prime does not change the divisor sum of the part away from it. -/
theorem shifts {a b c : ℤ} {x y z J K lam mu : ℚ}
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) (hJ : 0 < J) (hK : 0 < K)
    (hl : 1 < lam) (hm : 1 < mu) (haway : x = mu * y → J = K)
    (h : (term a (K*x) + term b (K*y)) * (term b mu - term 0 1) =
         (term b (J*y) + term c (J*z)) * (term a lam - term 0 1)) :
    a = b ∧ b = c ∧ (a ≠ 0 → lam = mu) := by
  have coeff (j : ℤ) :
      weight (a+b) j (K*x*mu) + weight (b+b) j (K*y*mu) + weight b j (J*y) + weight c j (J*z) =
      weight (b+a) j (J*y*lam) + weight (c+a) j (J*z*lam) + weight a j (K*x) + weight b j (K*y) := by
    have h' := congrArg (fun f : AddMonoidAlgebra ℚ ℤ => f.coeff j) h
    simp only [term, add_mul, mul_sub, AddMonoidAlgebra.single_mul_single, add_zero, mul_one,
      AddMonoidAlgebra.coeff_add, AddMonoidAlgebra.coeff_sub, Finsupp.sub_apply, Finsupp.add_apply,
      AddMonoidAlgebra.coeff_single, Finsupp.single_apply] at h'
    unfold weight; linarith
  have supp (j : ℤ) :
      (a+b = j ∨ b+b = j ∨ b = j ∨ c = j) ↔ (b+a = j ∨ c+a = j ∨ a = j ∨ b = j) := by
    rw [← support_four (w := K*x*mu) (x := K*y*mu) (y := J*y) (z := J*z)
          (by positivity) (by positivity) (by positivity) (by positivity), coeff,
        support_four (by positivity) (by positivity) (by positivity) (by positivity)]
  have h₁ := (supp (b+b)).mp (Or.inr (Or.inl rfl))
  have h₂ := (supp c).mp (Or.inr (Or.inr (Or.inr rfl)))
  have h₃ := (supp (c+a)).mpr (Or.inr (Or.inl rfl))
  have h₄ := (supp a).mpr (Or.inr (Or.inr (Or.inl rfl)))
  have cases : (a = b ∧ b = c) ∨ (a = 0 ∧ b = 0) ∨ (b = 0 ∧ c = 0) ∨ (a = b+b ∧ c = b) := by omega
  rcases cases with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨ha, hc⟩
  · refine ⟨rfl, rfl, fun ha => ?_⟩
    have h₅ := coeff a
    have h₆ := coeff (a+a)
    simp [weight, ha] at h₅ h₆
    have h₇ : K*x + K*y = J*y + J*z := by linarith
    apply mul_left_cancel₀ (a := J*y + J*z) (by positivity)
    calc
      (J*y + J*z) * lam = K*x*mu + K*y*mu := by linarith
      _ = (K*x + K*y) * mu := by ring
      _ = (J*y + J*z) * mu := by rw [h₇]
  · by_cases hc : c = 0
    · simp [hc]
    have h₅ := coeff c
    simp [weight, Ne.symm hc] at h₅
    nlinarith [mul_pos (mul_pos hJ hz) (sub_pos.mpr hl)]
  · by_cases ha : a = 0
    · simp [ha]
    have h₅ := coeff 0
    simp [weight, ha] at h₅
    nlinarith [mul_pos (mul_pos hK hy) (sub_pos.mpr hm), mul_pos hJ hy, mul_pos hJ hz]
  · subst a; subst c
    by_cases hb : b = 0
    · simp [hb]
    have h₅ := coeff (b+b)
    have h₆ := coeff b
    simp [weight, show b + b + b ≠ b + b by omega, show b + (b + b) ≠ b + b by omega,
      show b ≠ b+b by omega] at h₅
    simp [weight, show b + b + b ≠ b by omega, show b + (b + b) ≠ b by omega, hb] at h₆
    have heq : x = mu * y := by
      apply mul_left_cancel₀ (a := K) hK.ne'
      linarith
    rw [haway heq] at h₆
    linarith [mul_pos hK hz]

end Rigidity
end Aliquot
