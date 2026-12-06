module

public import Aliquot.Loss.DensityData

/-! # Outside valuation levels on a finite prefix

A level `l` at `p` is present at time `i` if `1 ≤ l ≤ (n i).factorization p`.
A removed level can pay for two steps: its removal and its last addition before
that removal. Levels added on good steps have no removal on the prefix.
-/

public section

namespace Aliquot.Loss

open Finset
open scoped Classical

/-- No outside valuation decreases on step `i`, and at each strict outside gain
all the levels just added remain present through time `T` (inclusive). -/
@[expose] def Good (n : ℕ → ℕ) (T : ℕ) (S : Finset ℕ) (i : ℕ) : Prop :=
  ∀ p ∉ S, (n i).factorization p ≤ (n (i+1)).factorization p ∧
    ((n i).factorization p < (n (i+1)).factorization p →
      ∀ j, i+1 ≤ j → j ≤ T → (n (i+1)).factorization p ≤ (n j).factorization p)

private theorem factorization_den_apply {x y : ℕ} (hx : 0 < x) (hy : 0 < y) (p : ℕ) :
    (den x y).factorization p = x.factorization p - y.factorization p := by
  simp only [den, Nat.factorization_div (Nat.gcd_dvd_left x y), Nat.factorization_gcd hx.ne' hy.ne',
    Finsupp.coe_tsub, Pi.sub_apply, Finsupp.inf_apply]
  omega

private theorem factorization_num_apply {x y : ℕ} (hx : 0 < x) (hy : 0 < y) (p : ℕ) :
    (num x y).factorization p = y.factorization p - x.factorization p := by
  simp only [num, Nat.factorization_div (Nat.gcd_dvd_right x y), Nat.factorization_gcd hx.ne' hy.ne',
    Finsupp.coe_tsub, Pi.sub_apply, Finsupp.inf_apply]
  omega

theorem outsideFactor_pos (S : Finset ℕ) {x y : ℕ} (hx : 0 < x) (hy : 0 < y) :
    0 < outsideFactor S x y :=
  part_pos _ (Nat.mul_pos (Nat.div_gcd_pos_of_pos_right x hy) (Nat.div_gcd_pos_of_pos_left y hx))

theorem factorization_outsideFactor_apply (S : Finset ℕ) {x y : ℕ} (hx : 0 < x) (hy : 0 < y) (p : ℕ) :
    (outsideFactor S x y).factorization p = if p ∉ S then
      (y.factorization p - x.factorization p) + (x.factorization p - y.factorization p) else 0 := by
  have hn : num x y ≠ 0 := (Nat.div_gcd_pos_of_pos_right x hy).ne'
  have hd : den x y ≠ 0 := (Nat.div_gcd_pos_of_pos_left y hx).ne'
  simp only [outsideFactor, outsidePart, factorization_part, Nat.factorization_mul hn hd,
    Finsupp.add_apply, factorization_num_apply hx hy, factorization_den_apply hx hy]

/-! ## Charging bad steps -/

/-- A triple `(removal step, prime, absolute level)`. Nested sigma finsets count
multiplicities at each prime and step without any global bound on primes. -/
private abbrev Removal := Σ _k : ℕ, Σ _p : ℕ, ℕ

private def removals (n : ℕ → ℕ) (T : ℕ) (S : Finset ℕ) : Finset Removal :=
  (range T).sigma fun k => ((den (n k) (n (k+1))).primeFactors \ S).sigma fun p =>
    Ioc ((n (k+1)).factorization p) ((n k).factorization p)

private theorem card_removals {n : ℕ → ℕ} {T : ℕ} (hpos : ∀ i ≤ T, 0 < n i) (S : Finset ℕ) :
    (removals n T S).card = lostCopies n T S := by
  simp only [removals, card_sigma, Nat.card_Ioc, lostCopies]
  refine sum_congr rfl fun i hi => sum_congr rfl fun p _ => ?_
  exact (factorization_den_apply (hpos i (mem_range.mp hi).le) (hpos (i+1) (mem_range.mp hi)) p).symm

private theorem mem_removals {n : ℕ → ℕ} {T k p l : ℕ} {S : Finset ℕ}
    (hpos : ∀ i ≤ T, 0 < n i) (hk : k < T) (hp : p ∉ S)
    (hl : (n (k+1)).factorization p < l) (hu : l ≤ (n k).factorization p) :
    (⟨k, p, l⟩ : Removal) ∈ removals n T S := by
  refine mem_sigma.mpr ⟨mem_range.mpr hk, mem_sigma.mpr ⟨mem_sdiff.mpr ⟨?_, hp⟩, mem_Ioc.mpr ⟨hl, hu⟩⟩⟩
  apply (den (n k) (n (k+1))).factorization.mem_support_iff.mpr
  rw [factorization_den_apply (hpos k hk.le) (hpos (k+1) hk)]
  exact (Nat.sub_pos_of_lt (hl.trans_le hu)).ne'

/-- Recover a marked addition from its removal by looking for the last time at
which its level was absent. The default for a level present initially and never
previously absent is immaterial: only an upper bound on the image is used. -/
private def additionAt (n : ℕ → ℕ) (r : Removal) : ℕ :=
  Nat.findGreatest (fun t => (n t).factorization r.2.1 < r.2.2) r.1

private theorem first_removal {v : ℕ → ℕ} {i T l : ℕ} (h₀ : v i < l) (h₁ : l ≤ v (i+1))
    (h : ∃ j, i+1 ≤ j ∧ j ≤ T ∧ v j < l) :
    ∃ k < T, v (k+1) < l ∧ l ≤ v k ∧ Nat.findGreatest (fun t => v t < l) k = i := by
  have hs := Nat.find_spec h
  cases he : Nat.find h with
  | zero => rw [he] at hs; omega
  | succ k =>
    rw [he] at hs
    obtain ⟨hstart, hend, hlow⟩ := hs
    have hik : i < k := by
      refine lt_of_le_of_ne (Nat.succ_le_succ_iff.mp hstart) ?_
      rintro rfl
      exact hlow.not_ge h₁
    have live (t : ℕ) (hit : i < t) (ht : t ≤ k) : l ≤ v t := by
      by_contra! hlt
      have hmin := Nat.find_min' h (show i+1 ≤ t ∧ t ≤ T ∧ v t < l from ⟨hit, by omega, hlt⟩)
      omega
    exact ⟨k, hend, hlow, live k hik le_rfl, Nat.findGreatest_eq_iff.mpr
      ⟨hik.le, fun _ => h₀, fun ⦃t⦄ hit ht => (live t hit ht).not_gt⟩⟩

/-- A losing step charges a removal at that step. A failed gain charges the
first later removal of the top level it added. That triple recovers its unique
adding step via `additionAt`, even if the same level is added again later. -/
theorem card_not_good_le {n : ℕ → ℕ} {T : ℕ} (hpos : ∀ i ≤ T, 0 < n i) (S : Finset ℕ) :
    ((range T).filter fun i => ¬ Good n T S i).card ≤ 2 * lostCopies n T S := by
  let R := removals n T S
  have cover : (range T).filter (fun i => ¬ Good n T S i) ⊆ R.image Sigma.fst ∪ R.image (additionAt n) := by
    intro i hi
    obtain ⟨ht, hbad⟩ := mem_filter.mp hi
    simp only [Good, not_forall, exists_prop, not_and_or, not_le] at hbad
    obtain ⟨p, hp, h | ⟨hg, h⟩⟩ := hbad
    · exact mem_union_left _ (mem_image.mpr ⟨⟨i, p, (n i).factorization p⟩,
        mem_removals hpos (mem_range.mp ht) hp h le_rfl, rfl⟩)
    · obtain ⟨k, hk, hl, hu, ha⟩ := first_removal (v := fun t => (n t).factorization p) hg le_rfl h
      exact mem_union_right _ (mem_image.mpr ⟨⟨k, p, (n (i+1)).factorization p⟩,
        mem_removals hpos hk hp hl hu, ha⟩)
  calc
    _ ≤ (R.image Sigma.fst ∪ R.image (additionAt n)).card := card_le_card cover
    _ ≤ (R.image Sigma.fst).card + (R.image (additionAt n)).card := card_union_le ..
    _ ≤ R.card + R.card := Nat.add_le_add card_image_le card_image_le
    _ = 2 * lostCopies n T S := by rw [two_mul, ← card_removals hpos S]

/-! ## Surviving levels -/

/-- For one valuation, the intervals of levels added on the selected steps are
disjoint subsets of the levels present at `T`. Empty intervals cost nothing. -/
private theorem sum_surviving_gains_le {v : ℕ → ℕ} {T : ℕ} {A : Finset ℕ}
    (hT : ∀ i ∈ A, i < T)
    (hs : ∀ i ∈ A, v i < v (i+1) → ∀ j, i+1 ≤ j → j ≤ T → v (i+1) ≤ v j) :
    ∑ i ∈ A, (v (i+1) - v i) ≤ v T := by
  let levels i := Ioc (v i) (v (i+1))
  have apart {i j : ℕ} (hi : i ∈ A) (hj : j ∈ A) (hlt : i < j) : Disjoint (levels i) (levels j) := by
    apply disjoint_left.mpr
    intro l h₁ h₂
    obtain ⟨ha, hb⟩ := mem_Ioc.mp h₁
    have h := hs i hi (ha.trans_le hb) j hlt (hT j hj).le
    exact (mem_Ioc.mp h₂).1.not_ge (hb.trans h)
  have disj : (↑A : Set ℕ).PairwiseDisjoint levels := by
    intro i hi j hj hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact apart hi hj h
    · exact (apart hj hi h).symm
  have sub : A.biUnion levels ⊆ Ioc 0 (v T) := by
    intro l hl
    obtain ⟨i, hi, hil⟩ := mem_biUnion.mp hl
    obtain ⟨ha, hb⟩ := mem_Ioc.mp hil
    exact mem_Ioc.mpr ⟨Nat.zero_lt_of_lt ha, hb.trans (hs i hi (ha.trans_le hb) T (hT i hi) le_rfl)⟩
  simpa only [card_biUnion disj, levels, Nat.card_Ioc, Nat.sub_zero] using card_le_card sub

/-- All outside factors on any subset of good steps divide the endpoint
*jointly*, with multiplicity. No orbit equation or injectivity is needed. -/
theorem prod_outsideFactor_dvd_of_good {n : ℕ → ℕ} {T : ℕ} {S A : Finset ℕ}
    (hpos : ∀ i ≤ T, 0 < n i) (hA : A ⊆ (range T).filter (Good n T S)) :
    (∏ i ∈ A, outsideFactor S (n i) (n (i+1))) ∣ n T := by
  let f i := outsideFactor S (n i) (n (i+1))
  have ht i (hi : i ∈ A) : i < T := mem_range.mp (mem_filter.mp (hA hi)).1
  have hg i (hi : i ∈ A) : Good n T S i := (mem_filter.mp (hA hi)).2
  have hf i (hi : i ∈ A) : f i ≠ 0 :=
    (outsideFactor_pos S (hpos i (ht i hi).le) (hpos (i+1) (ht i hi))).ne'
  apply (Nat.factorization_le_iff_dvd (prod_ne_zero_iff.mpr hf) (hpos T le_rfl).ne').mp
  intro p
  rw [Nat.factorization_prod_apply hf]
  by_cases hp : p ∈ S
  · simp [f, outsideFactor, outsidePart, factorization_part, hp]
  · calc
      _ = ∑ i ∈ A, ((n (i+1)).factorization p - (n i).factorization p) := by
        apply sum_congr rfl
        intro i hi
        simp [f, factorization_outsideFactor_apply S (hpos i (ht i hi).le) (hpos (i+1) (ht i hi)),
          hp, Nat.sub_eq_zero_of_le (hg i hi p hp).1]
      _ ≤ _ := sum_surviving_gains_le (v := fun t => (n t).factorization p) ht fun i hi => (hg i hi p hp).2

/-- Counting form of `prod_outsideFactor_dvd_of_good` for good steps above a
cutoff. This also holds for `Q = 0` with Lean's convention `Real.log 0 = 0`. -/
theorem card_large_good_mul_log_le {n : ℕ → ℕ} {T : ℕ} (hpos : ∀ i ≤ T, 0 < n i) (S : Finset ℕ) (Q : ℕ) :
    (((range T).filter fun i => Good n T S i ∧ Q < outsideFactor S (n i) (n (i+1))).card : ℝ) *
      Real.log Q ≤ Real.log (n T) := by
  let E := (range T).filter fun i => Good n T S i ∧ Q < outsideFactor S (n i) (n (i+1))
  change (E.card : ℝ) * Real.log Q ≤ _
  obtain rfl | hQ := Nat.eq_zero_or_pos Q
  · simp [Real.log_natCast_nonneg]
  have hE : E ⊆ (range T).filter (Good n T S) := fun i hi =>
    mem_filter.mpr ⟨(mem_filter.mp hi).1, (mem_filter.mp hi).2.1⟩
  have hpow : Q ^ E.card ≤ n T :=
    (pow_card_le_prod E (fun i => outsideFactor S (n i) (n (i+1))) Q fun i hi => (mem_filter.mp hi).2.2.le).trans
      (Nat.le_of_dvd (hpos T le_rfl) (prod_outsideFactor_dvd_of_good hpos hE))
  simpa only [Nat.cast_pow, Real.log_pow] using
    Real.log_le_log (Nat.cast_pos.mpr (Nat.pow_pos hQ)) (Nat.cast_le.mpr hpow)

/-! ## Distinguishing records -/

theorem Good.exists_gain_of_outsideChange {n : ℕ → ℕ} {T i : ℕ} {S : Finset ℕ}
    (hi : Good n T S i) (hx : 0 < n i) (hy : 0 < n (i+1))
    (hc : outsidePart S (n i) ≠ outsidePart S (n (i+1))) :
    ∃ p ∉ S, (n i).factorization p < (n (i+1)).factorization p := by
  by_contra! h
  apply hc
  apply Nat.eq_of_factorization_eq (part_pos _ hx).ne' (part_pos _ hy).ne'
  intro p
  simp only [factorization_part]
  split
  · rename_i hp; exact ((hi p hp).1).antisymm (h p hp)
  · rfl

/-- The changed prime records its *old* exponent. On every later step of the
prefix that exponent is already too small, since the gain survived. -/
theorem Good.firstRecord_ne_of_outsideChange {n : ℕ → ℕ} {T i j u v : ℕ} {S : Finset ℕ}
    (hi : Good n T S i) (hpos : ∀ t ≤ T, 0 < n t)
    (hc : outsidePart S (n i) ≠ outsidePart S (n (i+1))) (hij : i < j) (hj : j ≤ T) :
    firstRecord (n i) (n (i+1)) u ≠ firstRecord (n j) (n (j+1)) v := by
  obtain ⟨p, hp, hgain⟩ := hi.exists_gain_of_outsideChange (hpos i (hij.le.trans hj)) (hpos (i+1) (hij.trans_le hj)) hc
  have hlt := hgain.trans_le ((hi p hp).2 hgain j hij hj)
  intro he
  have e : changes (n i) (n (i+1)) p = changes (n j) (n (j+1)) p :=
    congrArg (fun c : FirstRecord => c.2.2 p) he
  by_cases same : (n j).factorization p = (n (j+1)).factorization p
  · simp [changes, hgain.ne, same] at e
  · simp [changes, hgain.ne, same] at e
    exact hlt.ne e.1

/-- Injectivity in the form used to count distinct first records of cheap pairs. -/
theorem firstRecord_injOn_good_outsideChanges {n : ℕ → ℕ} {T : ℕ} (hpos : ∀ i ≤ T, 0 < n i) (S : Finset ℕ) :
    Set.InjOn (fun i => firstRecord (n i) (n (i+1)) 1) ↑((outsideChanges n T S).filter (Good n T S)) := by
  let A := (outsideChanges n T S).filter (Good n T S)
  have apart {i j : ℕ} (hi : i ∈ A) (hj : j ∈ A) (hij : i < j) :
      firstRecord (n i) (n (i+1)) 1 ≠ firstRecord (n j) (n (j+1)) 1 := by
    obtain ⟨hic, hig⟩ := mem_filter.mp hi
    exact Good.firstRecord_ne_of_outsideChange hig hpos (mem_filter.mp hic).2 hij
      (mem_range.mp (mem_filter.mp (mem_filter.mp hj).1).1).le
  intro i hi j hj he
  rcases lt_trichotomy i j with h | h | h
  · exact (apart hi hj h he).elim
  · exact h
  · exact (apart hj hi h he.symm).elim

end Aliquot.Loss
