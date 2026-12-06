module

public import Aliquot.Loss.Parts

/-! Count actual cheap pair starts, not just local record classes. Within a fiber of
both outside multipliers one prime strictly gains at each start and never loses. -/

public section

namespace Aliquot.Loss

open Finset

namespace Path

variable {S : Finset ℕ} (w : Path S)

theorem valuation_outside {p : ℕ} (hp : p ∉ S) (i : ℕ) :
    (w.n i).factorization p = (w.b i).factorization p := by
  rw [w.hmul, Nat.factorization_mul (w.hb i).ne' (w.ha i).1.ne', Finsupp.add_apply,
    (w.a i).factorization.notMem_support_iff.mp (fun h => hp ((w.ha i).2 h)), add_zero]

theorem valuation_mono {p : ℕ} (hp : p ∉ S) : Monotone (fun i => (w.n i).factorization p) := by
  apply monotone_nat_of_le_succ; intro i
  rw [w.valuation_outside hp, w.valuation_outside hp, w.hnext,
    Nat.factorization_mul (w.hb i).ne' (w.hk i).ne', Finsupp.add_apply]
  omega

theorem valuation_strict_at_gain {i p : ℕ} (hp : p ∈ (w.k i).primeFactors) :
    p ∉ S ∧ (w.n i).factorization p < (w.n (i+1)).factorization p := by
  have hnot : p ∉ S := fun h => w.hcop (i+1) p h ((w.hnext i) ▸
    (Nat.dvd_of_mem_primeFactors hp).trans (dvd_mul_left _ _))
  refine ⟨hnot, ?_⟩
  rw [w.valuation_outside hnot, w.valuation_outside hnot, w.hnext,
    Nat.factorization_mul (w.hb i).ne' (w.hk i).ne', Finsupp.add_apply]
  have := (w.k i).factorization.mem_support_iff.mp hp; omega

private theorem outside_part_eq {P : Finset ℕ} (hs : S ⊆ P) {i : ℕ} (hk : (w.k i).primeFactors ⊆ P) :
    part (· ∉ P) (w.n i) = part (· ∉ P) (w.n (i+1)) := by
  apply Nat.factorization_inj (part_pos _ (w.hn i)).ne' (part_pos _ (w.hn (i+1))).ne'
  ext p; simp only [factorization_part]; split
  · rename_i hp
    have hps : p ∉ S := fun h => hp (hs h)
    rw [w.valuation_outside hps, w.valuation_outside hps, w.hnext,
      Nat.factorization_mul (w.hb i).ne' (w.hk i).ne', Finsupp.add_apply,
      (w.k i).factorization.notMem_support_iff.mp (fun h => hp (hk h)), add_zero]
  · rfl

/-- The stripped parts retain the full exponent at each `p ∈ P`; the same
complement appears in all three terms, independently for this start. -/
private theorem sampleAt {P : Finset ℕ} (hs : S ⊆ P) {i d : ℕ}
    (hk : (w.k i).primeFactors ⊆ P) (hk' : (w.k (i+1)).primeFactors ⊆ P)
    (h₀ : w.n i ≤ peak d) (h₁ : w.n (i+1) ≤ peak d) (h₂ : w.n (i+2) ≤ peak d) :
    ∃ t : Sample P 0 d, t.x = part (· ∈ P) (w.n i) ∧ t.y = part (· ∈ P) (w.n (i+1)) := by
  let f j := part (· ∈ P) (w.n j)
  let g j := part (· ∉ P) (w.n j)
  have hm j : g j * f j = w.n j := parts_mul (· ∈ P) (w.hn j)
  have he : g i = g (i+1) := outside_part_eq w hs hk
  have he' : g (i+1) = g (i+2) := outside_part_eq w hs hk'
  have le j : f j ≤ w.n j := Nat.le_of_dvd (w.hn j) (part_dvd _ _)
  refine ⟨{g := g i, x := f i, y := f (i+1), z := f (i+2), v := 1,
           hg := part_pos _ (w.hn i), hx := part_supported P (w.hn i),
           hy := part_supported P (w.hn (i+1)), hz := part_supported P (w.hn (i+2)),
           hv := by decide, hvH := by decide, hxH := (le i).trans h₀, hyH := (le _).trans h₁,
           hzH := (le _).trans h₂, hcx := parts_coprime P (w.hn i), hcy := he ▸ parts_coprime P (w.hn (i+1)),
           h₁ := ?_, h₂ := ?_}, rfl, rfl⟩
  · rw [hm, ← w.horbit, he, hm]
  · rw [one_mul, he, hm, ← w.horbit, he', hm]

/-- The fixed multiplier fiber injects into first records, using one fixed prime of `u`. -/
theorem card_small_fiber_le {S : Finset ℕ} (hS : ∀ p∈S, Nat.Prime p) (w : Path S)
    (hcount : LocalCount) (I : Finset ℕ) (u v d : ℕ) (hu : 1 < u)
    (hf : ∀ i ∈ I, w.k i = u ∧ w.k (i+1) = v)
    (hH : ∀ i ∈ I, w.n i ≤ peak d ∧ w.n (i+1) ≤ peak d ∧ w.n (i+2) ≤ peak d) :
    I.card ≤ recordBound (pairSupport S u v).card 0 d := by
  classical
  let P := pairSupport S u v
  have hs : S ⊆ P := subset_union_left.trans subset_union_left
  have huP : u.primeFactors ⊆ P := subset_union_right.trans subset_union_left
  have hvP : v.primeFactors ⊆ P := subset_union_right
  have hP : ∀ p ∈ P, Nat.Prime p := by
    intro p hp; rcases mem_union.mp hp with hp | hp
    · rcases mem_union.mp hp with hp | hp
      · exact hS p hp
      · exact Nat.prime_of_mem_primeFactors hp
    · exact Nat.prime_of_mem_primeFactors hp
  have hex (i : I) := w.sampleAt hs ((hf i i.property).1 ▸ huP) ((hf i i.property).2 ▸ hvP)
    (hH i i.property).1 (hH i i.property).2.1 (hH i i.property).2.2
  choose t hx hy using hex
  let result (a : Sample P 0 d) := firstRecord a.x a.y a.v
  let U := (univ : Finset I).image t
  let r := u.minFac
  have hr : r ∈ u.primeFactors := Nat.mem_primeFactors.mpr
    ⟨Nat.minFac_prime (by omega), Nat.minFac_dvd _, by omega⟩
  have hxy (i : I) : (t i).x.factorization r = (w.n i).factorization r ∧
      (t i).y.factorization r = (w.n (i+1)).factorization r := by
    simp [hx, hy, factorization_part, huP hr]
  have hrk (i : I) : r ∈ (w.k i).primeFactors := (hf i i.property).1 ▸ hr
  have hinj : Function.Injective (fun i : I => result (t i)) := by
    intro i j he
    have eq := congrArg (fun e : FirstRecord => e.2.2 r) he
    change changes _ _ r = changes _ _ r at eq
    simp only [changes, (hxy i).1, (hxy i).2, (hxy j).1, (hxy j).2,
      ite_eq_right (w.valuation_strict_at_gain (hrk i)).2.ne, ite_eq_right (w.valuation_strict_at_gain (hrk j)).2.ne,
      Option.some.injEq, Prod.mk.injEq] at eq
    have strict {a b : I} (hab : a.val < b.val) : (w.n a).factorization r < (w.n b).factorization r :=
      (w.valuation_strict_at_gain (hrk a)).2.trans_le (w.valuation_mono (w.valuation_strict_at_gain (hrk a)).1 hab)
    exact Subtype.ext (le_antisymm (not_lt.mp fun h => (strict h).ne eq.1.symm)
      (not_lt.mp fun h => (strict h).ne eq.1))
  have h := hcount P 0 d hP U
  change (U.image result).card ≤ _ at h
  simpa [U, image_image, Function.comp_def, card_image_of_injective _ hinj] using h

end Path

/-- Sum over the two actual small multipliers; no bound on the exponents in a common
factor is charged to the number of multiplier choices. -/
theorem smallStarts_le_of_recordBound {S : Finset ℕ} (hS : ∀ p ∈ S, Nat.Prime p) (w : Path S)
    (hloc : LocalCount) {T Q d B : ℕ} (hH : ∀ i ≤ T, w.n i ≤ peak d)
    (hsize : ∀ u v : ℕ, 0 < u → 0 < v → u ≤ Q → v ≤ Q →
      (Q+1)^2 * recordBound (pairSupport S u v).card 0 d ≤ B) :
    (smallStarts w.k T Q).card ≤ B := by
  classical
  let J := smallStarts w.k T Q
  let f i := (w.k i,w.k (i+1))
  let U := range (Q+1) ×ˢ range (Q+1)
  have facts {i : ℕ} (hi : i ∈ J) : i+2 ≤ T ∧ 1 < w.k i ∧ w.k i ≤ Q ∧ w.k (i+1) ≤ Q := by
    obtain ⟨a,b⟩ := mem_filter.mp hi
    have ht := mem_range.mp a
    exact ⟨by omega,b⟩
  have hmaps (i : ℕ) (hi : i ∈ J) : f i ∈ U := mem_product.mpr
    ⟨mem_range_succ_iff.mpr (facts hi).2.2.1, mem_range_succ_iff.mpr (facts hi).2.2.2⟩
  let M := (Q+1)^2
  have hp : 0 < M := by dsimp [M]; positivity
  have bound (z : ℕ × ℕ) (_hz : z ∈ U) : (J.filter (fun i => f i = z)).card ≤ B/M := by
    let F := J.filter (fun i => f i = z)
    by_cases hf : F.Nonempty
    · obtain ⟨j,hj⟩ := hf
      obtain ⟨hjJ,rz⟩ := mem_filter.mp hj
      rw [Nat.le_div_iff_mul_le hp, Nat.mul_comm]
      subst z
      have hs := hsize (w.k j) (w.k (j+1)) (w.hk _) (w.hk _) (facts hjJ).2.2.1 (facts hjJ).2.2.2
      apply le_trans (Nat.mul_le_mul_left M _) hs
      apply w.card_small_fiber_le hS hloc F _ _ d (facts hjJ).2.1
      · intro i hi; exact Prod.mk.inj (mem_filter.mp hi).2
      · intro i hi; have he := (facts (mem_filter.mp hi).1).1
        exact ⟨hH i (by omega),hH (i+1) (by omega),hH (i+2) he⟩
    · change F.card ≤ _; simp [not_nonempty_iff_eq_empty.mp hf]
  have hcard : U.card = M := by simp [U, M, sq]
  exact (card_le_mul_card_image_of_maps_to hmaps (B/M) bound).trans (hcard ▸ Nat.div_mul_le_self ..)

end Aliquot.Loss
