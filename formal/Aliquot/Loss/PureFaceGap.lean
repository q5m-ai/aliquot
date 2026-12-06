module

public import Aliquot.Loss.PureData

/-! # Separating a monomial face by a gap in coordinate magnitudes -/

public section

namespace Aliquot.Loss.Pure.FaceGap

open Finset

variable {ι : Type*} [Fintype ι]

/-- Some interval `(u,Bu]` among the first `s+1` such intervals is empty. -/
theorem exists_gap (v : ι → ℝ) {s : ℕ} (hs : Fintype.card ι ≤ s) {B G : ℝ}
    (hB : 1 ≤ B) (hG : 0 ≤ G) :
    ∃ u, G ≤ u ∧ u ≤ B^s * G ∧ ∀ p, v p ≤ u ∨ B*u < v p := by
  classical
  let r (k : ℕ) := B^k * G
  have mono : Monotone r := fun _ _ h => mul_le_mul_of_nonneg_right (pow_le_pow_right₀ hB h) hG
  have step (k : ℕ) : r (k+1) = B * r k := by simp [r, pow_succ', mul_assoc]
  by_contra! h
  have occ (k : Fin (s+1)) : ∃ p, r k < v p ∧ v p ≤ r (k+1) := by
    have h₀ : G ≤ r k := by simpa [r] using mono (Nat.zero_le k.val)
    simpa [step] using h (r k) h₀ (mono (show k.val ≤ s by omega))
  choose p h₁ h₂ using occ
  have ne (a b : Fin (s+1)) (hab : a < b) : p a ≠ p b := by
    intro he
    have hh : r (a.val+1) ≤ r b.val := mono hab
    exact ((h₂ a).trans hh).not_gt (he ▸ h₁ b)
  have hcard := Fintype.card_le_of_injective p (fun a b he =>
    le_antisymm (le_of_not_gt fun h => ne b a h he.symm) (le_of_not_gt fun h => ne a b h he))
  simp only [Fintype.card_fin] at hcard
  omega

theorem sum_le (t : Finset ι) (f : ι → ℝ) {s : ℕ} (hs : Fintype.card ι ≤ s)
    {u : ℝ} (hu : 0 ≤ u) (hf : ∀ p ∈ t, f p ≤ u) : ∑ p ∈ t, f p ≤ s * u := by
  calc
    _ ≤ (t.card : ℝ) * u := by simpa using sum_le_card_nsmul t f u hf
    _ ≤ _ := mul_le_mul_of_nonneg_right (Nat.cast_le.mpr ((card_le_univ t).trans hs)) hu

private theorem one_loss (f : ι → ℝ) {s : ℕ} (hs : Fintype.card ι ≤ s)
    {u H : ℝ} (hu : 0 ≤ u) (hf : ∀ p, f p ≤ u) {q : ι} (hq : f q ≤ -H) :
    ∑ p, f p ≤ s * u - H := by
  classical
  have := sum_le (univ.erase q) f hs hu (fun p _ => hf p)
  linarith only [this, sum_erase_add univ f (mem_univ q), hq]

/-- If all coordinates avoid a gap and their sum is controlled, a coordinate
above the gap forces a *positive* one above it. Applying this also to `-d`
gives both signs, not just a large coordinate of unspecified sign. -/
private theorem exists_rising (d : ι → ℝ) {s : ℕ} (hs : Fintype.card ι ≤ s)
    {u B : ℝ} (hu : 0 < u) (hB : (s : ℝ) + 2 ≤ B) (hsum : -u ≤ ∑ p, d p)
    (gap : ∀ p, |d p| ≤ u ∨ B*u < |d p|) (big : ∃ p, u < |d p|) : ∃ p, B*u < d p := by
  by_contra! h
  have le (p : ι) : d p ≤ u := by
    rcases gap p with hp | hp
    · exact (le_abs_self _).trans hp
    · rw [lt_abs] at hp
      rcases hp with hp | hp
      · exact False.elim ((h p).not_gt hp)
      · linarith [mul_nonneg (show 0 ≤ B by linarith [Nat.cast_nonneg (α := ℝ) s]) hu.le]
  obtain ⟨q, hq⟩ := big
  have hq' := (gap q).resolve_left (not_le.mpr hq)
  have hneg := (lt_abs.mp hq').resolve_left (not_lt.mpr (h q))
  have hh := one_loss d hs hu.le le (q := q) (H := B*u) (by linarith)
  nlinarith only [hh, hsum, mul_le_mul_of_nonneg_right hB hu.le, hu]

/-- The signed large sets for a supercritical coordinate separated by the
chosen gap. Their complement consists only of small coordinates. -/
theorem choose_face (d : ι → ℝ) {s : ℕ} (hs : Fintype.card ι ≤ s) {B G : ℝ}
    (hB : (s : ℝ)+2 ≤ B) (hG : 0 < G) (ht : |∑ p, d p| ≤ G)
    (hbig : ∃ p, B^s * G < |d p|) :
    ∃ (u : ℝ) (A C : Finset ι), G ≤ u ∧ A.Nonempty ∧ C.Nonempty ∧ Disjoint A C ∧
      (∀ p ∈ A, B*u < d p) ∧ (∀ p ∈ C, d p < -(B*u)) ∧
      ∀ p ∉ A, p ∉ C → |d p| ≤ u := by
  classical
  have hB₁ : 1 ≤ B := by linarith [Nat.cast_nonneg (α := ℝ) s]
  obtain ⟨u, hu, hus, gap⟩ := exists_gap (fun p => |d p|) hs hB₁ hG.le
  have hu₀ := hG.trans_le hu
  have big : ∃ p, u < |d p| := hbig.imp (fun _ hp => hus.trans_lt hp)
  obtain ⟨a, ha⟩ := exists_rising d hs hu₀ hB (by linarith [(abs_le.mp ht).1]) gap big
  obtain ⟨b, hb⟩ := exists_rising (fun p => -d p) hs hu₀ hB
    (by rw [sum_neg_distrib]; linarith [(abs_le.mp ht).2]) (by simpa using gap) (by simpa using big)
  let A := univ.filter (fun p => B*u < d p)
  let C := univ.filter (fun p => d p < -(B*u))
  have hA (p) : p ∈ A ↔ B*u < d p := by simp [A]
  have hC (p) : p ∈ C ↔ d p < -(B*u) := by simp [C]
  refine ⟨u, A, C, hu, ⟨a, (hA _).2 ha⟩, ⟨b, (hC _).2 (by linarith)⟩, ?_,
    fun p hp => (hA _).1 hp, fun p hp => (hC _).1 hp, ?_⟩
  · refine disjoint_left.mpr fun p hp hc => ?_
    linarith [(hA p).1 hp, (hC p).1 hc, mul_nonneg (by linarith : 0 ≤ B) hu₀.le]
  · intro p ha hc
    apply (gap p).resolve_right
    rw [lt_abs]
    exact not_or.mpr ⟨fun h => ha ((hA p).2 h), fun h => hc ((hC p).2 (by linarith))⟩

/-- Every off-face source misses a large positive coordinate or includes a
large negative one. In either case it loses `B*u`, against at most `s*u`
from all the remaining coordinates. -/
theorem score_drop (d : ι → ℝ) {s : ℕ} (hs : Fintype.card ι ≤ s) {B u : ℝ}
    (hu : 0 ≤ u) (hB : 0 ≤ B) {A C Q : Finset ι} (hAC : Disjoint A C)
    (hA : ∀ p ∈ A, B*u < d p) (hC : ∀ p ∈ C, d p < -(B*u))
    (hsmall : ∀ p ∉ A, p ∉ C → |d p| ≤ u) (hoff : ¬(A ⊆ Q ∧ Disjoint Q C)) :
    (∑ p ∈ Q, d p) - ∑ p ∈ A, d p ≤ s*u - B*u := by
  classical
  let f (p : ι) := (if p ∈ Q then d p else 0) - (if p ∈ A then d p else 0)
  have hBu := mul_nonneg hB hu
  have le (p) : f p ≤ u := by
    by_cases ha : p ∈ A
    · by_cases hq : p ∈ Q <;> simp [f, ha, hq] <;> linarith [hA p ha]
    · by_cases hq : p ∈ Q
      · simp [f, ha, hq]; by_cases hc : p ∈ C
        · linarith [hC p hc]
        · exact (abs_le.mp (hsmall p ha hc)).2
      · simpa [f, ha, hq] using hu
  have loss : ∃ q, f q ≤ -(B*u) := by
    by_cases h : A ⊆ Q
    · obtain ⟨q, hq, hc⟩ := not_disjoint_iff.mp (fun hd => hoff ⟨h, hd⟩)
      have ha : q ∉ A := fun h => disjoint_left.mp hAC h hc
      exact ⟨q, by simpa [f, hq, ha] using (hC q hc).le⟩
    · obtain ⟨q, ha, hq⟩ := not_subset.mp h
      exact ⟨q, by simp [f, hq, ha]; linarith [hA q ha]⟩
  obtain ⟨q, hq⟩ := loss
  simpa [f, sum_sub_distrib, sum_ite_mem] using one_loss f hs hu le hq

end Aliquot.Loss.Pure.FaceGap
