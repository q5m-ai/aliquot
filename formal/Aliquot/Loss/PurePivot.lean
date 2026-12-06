module

public import Aliquot.Loss.PureData
import Aliquot.Loss.PureHeight

/-! # From row-span control to occupied distance scales

As the distance from a reference edge increases, the filtered set of rows grows.
For each attained rank, retain just its first radius. These thresholds play the
role of the radii of a greedy row basis; ties require no ordering of the rows.
-/

namespace Aliquot.Loss.Pure

open Finset

variable {P : Finset ℕ} {N : ℕ}

/-- The absolute change in log size at each endpoint is bounded by its total
absolute weighted exponent change. -/
private theorem sizeDist_le (w : Segment P N) {i j : ℕ} (hi : i < N) (hj : j < N) :
    sizeDist w i j ≤ 1 + 2 * dist w i j := by
  have endpoint {a b : ℕ} (ha : a ≤ N) (hb : b ≤ N) :
      |Real.log (w.x a) - Real.log (w.x b)| ≤ ∑ p : P, |disp w a b p| := by
    rw [log_x_sub_log_x w ha hb]
    exact abs_sum_le_sum_abs _ _
  have h₁ : |Real.log (w.x i) - Real.log (w.x j)| ≤ dist w i j :=
    (endpoint hi.le hj.le).trans (le_max_left ..)
  have h₂ : |Real.log (w.x (i+1)) - Real.log (w.x (j+1))| ≤ dist w i j :=
    (endpoint hi hj).trans (le_max_right ..)
  unfold sizeDist
  linarith only [h₁, h₂]

private theorem rank_mono_rows (w : Segment P N) {I J : Finset ℕ} (h : I ⊆ J) :
    (matrix w I).rank ≤ (matrix w J).rank :=
  (matrix w J).rank_submatrix_le (fun i : I => (⟨i, h i.2⟩ : J)) (id : Col P → Col P)

/-- Pick a row of least radius at each attained rank of a closed ball. The
ball through this pivot is nonempty, and inserting the queried row into it
does not increase its rank. -/
private theorem rank_pivots (w : Segment P N) (D : ℕ → ℝ) :
    ∃ R : Finset ℕ, R.card ≤ Fintype.card (Col P) + 1 ∧
      ∀ i < N, ∃ k ∈ R, D k ≤ D i ∧ ∃ K ⊆ range N, K.Nonempty ∧
        (∀ a ∈ K, D a ≤ D k) ∧ (matrix w (insert i K)).rank ≤ (matrix w K).rank := by
  classical
  let ball (k : ℕ) := (range N).filter fun a => D a ≤ D k
  let r (k : ℕ) := (matrix w (ball k)).rank
  let levels := (range N).image r
  let fiber (t : levels) := (range N).filter fun a => r a = t
  have pick (t : levels) : ∃ k ∈ fiber t, ∀ a ∈ fiber t, D k ≤ D a := by
    apply exists_min_image
    obtain ⟨a, ha, hrat⟩ := mem_image.mp t.2
    exact ⟨a, mem_filter.mpr ⟨ha, hrat⟩⟩
  choose k hk hmin using pick
  refine ⟨levels.attach.image k, ?_, ?_⟩
  · have hlevels : levels ⊆ range (Fintype.card (Col P) + 1) := by
      intro t ht
      obtain ⟨a, _, rfl⟩ := mem_image.mp ht
      exact mem_range_succ_iff.mpr (matrix w (ball a)).rank_le_card_width
    calc
      _ ≤ levels.attach.card := card_image_le
      _ = levels.card := card_attach
      _ ≤ _ := (card_le_card hlevels).trans_eq (card_range _)
  · intro i hi
    let t : levels := ⟨r i, mem_image_of_mem r (mem_range.mpr hi)⟩
    have hki := hmin t i (mem_filter.mpr ⟨mem_range.mpr hi, rfl⟩)
    obtain ⟨hkN, hkt⟩ := mem_filter.mp (hk t)
    refine ⟨k t, mem_image_of_mem k (mem_attach _ t), hki, ball (k t), filter_subset ..,
      ⟨k t, mem_filter.mpr ⟨hkN, le_rfl⟩⟩, fun a ha => (mem_filter.mp ha).2, ?_⟩
    have hsub : insert i (ball (k t)) ⊆ ball i := by
      apply insert_subset (show i ∈ ball i from mem_filter.mpr ⟨mem_range.mpr hi, le_rfl⟩)
      intro a ha
      obtain ⟨haN, hda⟩ := mem_filter.mp ha
      exact mem_filter.mpr ⟨haN, hda.trans hki⟩
    exact (rank_mono_rows w hsub).trans_eq hkt.symm

/-- Refine each interval `[u, M*u]` by finitely many successive doublings.
The deliberately loose bound `M` suffices because `k < 2^k`. -/
private theorem refine_dyadic (M : ℕ) (U : Finset ℝ) :
    ∃ V : Finset ℝ, V.card ≤ M * U.card ∧ ∀ x, Covers M U x → Covers 2 V x := by
  classical
  let scale (p : ℕ × ℝ) := (2 : ℝ) ^ p.1 * p.2
  refine ⟨((range M) ×ˢ U).image scale, ?_, ?_⟩
  · simpa only [card_product, card_range] using
      (card_image_le : (((range M) ×ˢ U).image scale).card ≤ ((range M) ×ˢ U).card)
  · rintro x ⟨u, hu, hu0, hux, hxu⟩
    obtain ⟨k, hk, hk'⟩ := exists_nat_pow_near ((one_le_div hu0).mpr hux) (by norm_num : (1:ℝ) < 2)
    have hkM : 2 ^ k ≤ M := by exact_mod_cast hk.trans ((div_le_iff₀ hu0).mpr hxu)
    have hkm := Nat.lt_two_pow_self.trans_le hkM
    refine ⟨scale (k, u), mem_image_of_mem scale (mem_product.mpr ⟨mem_range.mpr hkm, hu⟩),
      mul_pos (pow_pos (by norm_num) _) hu0, (le_div_iff₀ hu0).mp hk, ?_⟩
    calc
      x ≤ (2 : ℝ) ^ (k+1) * u := (div_le_iff₀ hu0).mp hk'.le
      _ = 2 * scale (k, u) := by dsimp [scale]; rw [pow_succ]; ring

/-- Around every reference edge, the occupied distance scales consist of the
rank pivots and the size scales, up to a bounded number of dyadic shifts. -/
public theorem distCover_of_span (s : ℕ) (sizes : SizeCover s) (spanB : SpanControl s) :
    DistCover s := by
  classical
  obtain ⟨A, hsizes⟩ := sizes
  obtain ⟨B, _, hspan⟩ := spanB
  refine ⟨(5*B) * (2^s + 2 + A), ?_⟩
  intro P N w hs j hj
  obtain ⟨U, hUcard, hU⟩ := hsizes w hs j hj
  let D i := dist w i j
  have hD (i : ℕ) : 0 ≤ D i := (sum_nonneg fun p _ => abs_nonneg _).trans (le_max_left ..)
  obtain ⟨R, hRcard, hpiv⟩ := rank_pivots w D
  have hR : R.card ≤ 2^s + 2 := by
    simp only [Col, Fintype.card_option, Fintype.card_finset, Fintype.card_coe] at hRcard
    have := Nat.pow_le_pow_right (by decide : 0 < 2) hs
    omega
  let H := R.image fun k => 1 + D k
  let L := U.image fun u => u / 2
  let V := H ∪ L
  have hV : V.card ≤ (2^s + 2 + A) * ell N := calc
    _ ≤ H.card + L.card := card_union_le _ _
    _ ≤ R.card + U.card := Nat.add_le_add card_image_le card_image_le
    _ ≤ (2^s + 2) * ell N + A * ell N := Nat.add_le_add
      (hR.trans (Nat.le_mul_of_pos_right _ (by unfold ell; omega))) hUcard
    _ = _ := (add_mul ..).symm
  obtain ⟨W, hW, hcover⟩ := refine_dyadic (5*B) V
  refine ⟨W, (hW.trans (Nat.mul_le_mul_left _ hV)).trans_eq (Nat.mul_assoc ..).symm, ?_⟩
  intro i hi
  apply hcover
  obtain ⟨k, hk, hki, K, hKN, hne, hnear, hr⟩ := hpiv i hi
  have hbound := hspan w hs j hj K hKN hne i hi (D k) (hD k) hnear hr
  obtain ⟨u, hu, hu0, hus, hsu⟩ := hU i hi
  -- Halve the size scale: unlike the pivot, `u` itself might exceed `1 + D i`.
  let b := max (1 + D k) (u / 2)
  have h₁ : 1 + D k ≤ b := le_max_left ..
  have h₂ : u / 2 ≤ b := le_max_right ..
  refine ⟨b, ?_, (by linarith only [hD k] : 0 < 1 + D k).trans_le h₁, ?_, ?_⟩
  · rcases max_choice (1 + D k) (u / 2) with he | he
    · rw [show b = 1 + D k from he]
      exact mem_union_left _ (mem_image_of_mem _ hk)
    · rw [show b = u / 2 from he]
      exact mem_union_right _ (mem_image_of_mem _ hu)
  · change max (1 + D k) (u / 2) ≤ 1 + D i
    refine max_le (add_le_add le_rfl hki) ?_
    have hsize : sizeDist w i j ≤ 1 + 2 * D i := sizeDist_le w hi hj
    linarith only [hus, hsize]
  · push_cast
    calc
      1 + dist w i j ≤ (B : ℝ) * (D k + sizeDist w i j) := hbound
      _ ≤ (B : ℝ) * (5*b) := mul_le_mul_of_nonneg_left (by linarith only [hsu, h₁, h₂]) (by positivity)
      _ = _ := by ring

end Aliquot.Loss.Pure
