module

public import Aliquot.Loss.CountingData

/-! Split a term into a supported part and its complementary prime powers. -/

@[expose] public section

namespace Aliquot.Loss

open Finset

/-- Full prime powers satisfying a predicate; no primality test at larger inputs is needed. -/
noncomputable def part (s : ℕ → Prop) [DecidablePred s] (n : ℕ) : ℕ :=
  (n.factorization.filter s).prod (· ^ ·)

private theorem filtered_le (s : ℕ → Prop) [DecidablePred s] (n : ℕ) :
    n.factorization.filter s ≤ n.factorization := by
  intro p; simp only [Finsupp.filter_apply]; split <;> omega

theorem factorization_part (s : ℕ → Prop) [DecidablePred s] (n p : ℕ) :
    (part s n).factorization p = if s p then n.factorization p else 0 := by
  simp only [part, Nat.factorization_prod_pow_eq_self_of_le_factorization (filtered_le s n),
    Finsupp.filter_apply]

theorem part_dvd (s : ℕ → Prop) [DecidablePred s] (n : ℕ) : part s n ∣ n :=
  Nat.prod_pow_dvd_of_le_factorization (filtered_le s n)

theorem part_pos (s : ℕ → Prop) [DecidablePred s] {n : ℕ} (hn : 0 < n) : 0 < part s n :=
  Nat.pos_of_dvd_of_pos (part_dvd s n) hn

theorem parts_mul (s : ℕ → Prop) [DecidablePred s] {n : ℕ} (hn : 0 < n) :
    part (¬s ·) n * part s n = n := by
  rw [mul_comm, part, part, Finsupp.prod_filter_mul_prod_filter_not, Nat.prod_factorization_pow_eq_self hn.ne']

theorem part_supported (P : Finset ℕ) {n : ℕ} (hn : 0 < n) : Record.Supported P (part (· ∈ P) n) := by
  refine ⟨part_pos _ hn, fun p hp => ?_⟩
  have h := (part (· ∈ P) n).factorization.mem_support_iff.mp hp
  by_contra hne
  exact h (by simp [factorization_part, hne])

theorem outside_not_dvd (P : Finset ℕ) {n p : ℕ} (hp : p ∈ P) (hn : 0 < n) (hpr : p.Prime) :
    ¬p ∣ part (· ∉ P) n := by
  intro hd
  have h := Nat.mem_primeFactors.mpr ⟨hpr, hd, (part_pos _ hn).ne'⟩
  exact (part (· ∉ P) n).factorization.mem_support_iff.mp h (by simp [factorization_part, hp])

theorem parts_coprime (P : Finset ℕ) {n : ℕ} (hn : 0 < n) :
    (part (· ∉ P) n).Coprime (part (· ∈ P) n) := by
  by_contra h
  obtain ⟨p,hp,h₁,h₂⟩ := Nat.Prime.not_coprime_iff_dvd.mp h
  exact outside_not_dvd P ((part_supported P hn).2 (Nat.mem_primeFactors.mpr
    ⟨hp,h₂,(part_pos _ hn).ne'⟩)) hn hp h₁

/-- For a positive orbit on which no prime outside `S` loses copies, the canonical
complementary parts give an integer multiplier on every step. -/
noncomputable def pathOfMonotone {S : Finset ℕ} (hS : ∀ p ∈ S, Nat.Prime p) (n : ℕ → ℕ)
    (hpos : ∀ i, 0 < n i) (hs : ∀ i, n (i+1) = step (n i)) (hinj : Function.Injective n)
    (hmono : ∀ p ∉ S, Nat.Prime p → ∀ i, (n i).factorization p ≤ (n (i+1)).factorization p) : Path S := by
  let a i := part (· ∈ S) (n i)
  let b i := part (· ∉ S) (n i)
  have hb i : 0 < b i := part_pos _ (hpos i)
  have hd i : b i ∣ b (i+1) := by
    apply (Nat.factorization_prime_le_iff_dvd (hb i).ne' (hb (i+1)).ne').mp
    intro p hp; simp only [b, factorization_part]; split
    · exact hmono p (by assumption) hp i
    · exact le_rfl
  let k i := b (i+1) / b i
  have hk i : b i * k i = b (i+1) := Nat.mul_div_cancel' (hd i)
  exact { n := n, a := a, b := b, k := k, hn := hpos, horbit := hs, hinj := hinj,
          ha := fun i => part_supported S (hpos i), hb := hb,
          hcop := fun i p hp => outside_not_dvd S hp (hpos i) (hS p hp),
          hmul := fun i => (parts_mul (· ∈ S) (hpos i)).symm,
          hk := fun i => Nat.pos_of_mul_pos_left ((hk i).symm ▸ hb (i+1)), hnext := fun i => (hk i).symm }

end Aliquot.Loss
