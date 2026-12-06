module

public import Aliquot.Loss.PureColumns
public import Aliquot.Loss.PureRow
public import Aliquot.Loss.PureTags

/-! # Rank descent: detection of endpoint displacements by column exchanges

At a prime `p`, the source columns containing `p`, the other source columns,
and the target form three tags. Every proper nonempty union of tags contributes
a nonzero subsum to the original row relation. Therefore the exchanges of *any*
column basis connect the three tags. Weighted valuation differences propagate
across each exchange with cost at most the sum of two normalized heights.
-/

@[expose] public section

namespace Aliquot.Loss.Pure

open Finset Matrix
open scoped Classical

variable {P : Finset ℕ} {N d : ℕ} {I : Finset ℕ}

/-- Maximum logarithmic height of a normalized exchange at row `i`. Including
zero in the maximum does not change any bound and also handles an empty basis. -/
noncomputable def exchangeScore (w : Segment P N) (C : Columns (matrix w I) d) (i : ℕ) : ℝ :=
  let entries := univ.image fun e : Fin d × Col P =>
    lh (C.g e.1 e.2 * row w i (C.b e.1) / row w i e.2)
  (insert 0 entries).max' (insert_nonempty ..)

private theorem exchangeScore_le_iff (w : Segment P N) (C : Columns (matrix w I) d) (i : ℕ)
    {H : ℝ} : exchangeScore w C i ≤ H ↔
    0 ≤ H ∧ ∀ b c, lh (C.g b c * row w i (C.b b) / row w i c) ≤ H := by
  simp only [exchangeScore, max'_le_iff, forall_mem_insert, forall_mem_image, mem_univ,
    forall_const, Prod.forall]

/-- Project a purported closed cut of the tags back to the labelled columns.
The basis equations would make the restricted sum zero, contradicting the
original coefficients evaluated on row `k`. -/
private theorem no_tag_cut (w : Segment P N) (C : Columns (matrix w I) d)
    (hI : I ⊆ range N) (k : I) (p : P) (S : Finset (Fin 3))
    (hne : S.Nonempty) (hproper : S ≠ univ) :
    ¬ ∀ b c, C.g b c ≠ 0 → (tag p (C.b b) ∈ S ↔ tag p c ∈ S) := by
  intro hclosed
  have hrel : matrix w I *ᵥ g w = 0 := by
    funext l
    change (∑ c, row w l c * g w c) = 0
    simpa only [mul_comm] using sum_g_row w (mem_range.mp (hI l.property))
  let T := univ.filter (fun c : Col P => tag p c ∈ S)
  have hzero := C.sum_closed (g w) hrel k T (fun b c hbc => by simpa [T] using hclosed b c hbc)
  apply sum_tag_ne_zero w (mem_range.mp (hI k.property)) p S hne hproper
  simpa only [T, matrix, mul_comm] using hzero

private noncomputable def tagChange (w : Segment P N) (i j : ℕ) (p : P) (a : Fin 3) : ℝ :=
  if a = 0 then 0 else if a = 1 then disp w i j p else disp w (i+1) (j+1) p

private theorem tagChange_eq (w : Segment P N) (i j : ℕ) (p : P) (c : Col P) :
    tagChange w i j p (tag p c) = primeWeight p (row w i c) - primeWeight p (row w j c) := by
  cases c with
  | none => simp [tagChange, primeWeight_target_sub]
  | some Q =>
    rw [tag_some, primeWeight_source_sub]
    by_cases hp : p ∈ Q <;> simp [hp, tagChange]

/-- The fixed coefficient of an exchange cancels in its weighted valuation
change from `j` to `i`. -/
private theorem edge_change_le (w : Segment P N) (C : Columns (matrix w I) d)
    {i j : ℕ} (hi : i < N) (hj : j < N) (p : P) (b : Fin d) (c : Col P) (hbc : C.g b c ≠ 0) :
    |tagChange w i j p (tag p (C.b b)) - tagChange w i j p (tag p c)| ≤
      exchangeScore w C i + exchangeScore w C j := by
  let e (k : ℕ) := C.g b c * row w k (C.b b) / row w k c
  have he (k : ℕ) (hk : k < N) : primeWeight p (e k) =
      primeWeight p (C.g b c) + primeWeight p (row w k (C.b b)) - primeWeight p (row w k c) :=
    primeWeight_exchange (w.prime p p.property) hbc (row_pos w hk _).ne' (row_pos w hk _).ne'
  have bound (k : ℕ) : |primeWeight p (e k)| ≤ exchangeScore w C k :=
    (abs_padicValRat_mul_log_le_lh (w.prime p p.property) (e k)).trans
      (((exchangeScore_le_iff w C k).mp le_rfl).2 b c)
  calc
    _ = |primeWeight p (e i) - primeWeight p (e j)| := by
      rw [tagChange_eq, tagChange_eq, he i hi, he j hj]; ring_nf
    _ ≤ |primeWeight p (e i)| + |primeWeight p (e j)| := abs_sub ..
    _ ≤ _ := add_le_add (bound i) (bound j)

/-- Inequality (3), coordinate by coordinate, for both endpoints. -/
theorem disp_le_exchangeScore (w : Segment P N) (C : Columns (matrix w I) d)
    (hI : I ⊆ range N) {i j : ℕ} (hi : i ∈ I) (hj : j ∈ I) (p : P) :
    |disp w i j p| ≤ 2 * (exchangeScore w C i + exchangeScore w C j) ∧
    |disp w (i+1) (j+1) p| ≤ 2 * (exchangeScore w C i + exchangeScore w C j) := by
  have h := threeTag_spread (fun b => tag p (C.b b)) (tag p) (fun b c => C.g b c ≠ 0)
    (no_tag_cut w C hI ⟨i, hi⟩ p) (tagChange w i j p) (by simp [tagChange])
    (add_nonneg ((exchangeScore_le_iff w C i).mp le_rfl).1 ((exchangeScore_le_iff w C j).mp le_rfl).1)
    (edge_change_le w C (mem_range.mp (hI hi)) (mem_range.mp (hI hj)) p)
  exact ⟨by simpa [tagChange] using h 1, by simpa [tagChange] using h 2⟩

/-- `dist` uses sums, rather than maxima, over the primes. -/
private theorem dist_le_exchangeScore (w : Segment P N) (C : Columns (matrix w I) d)
    (hI : I ⊆ range N) {i j : ℕ} (hi : i ∈ I) (hj : j ∈ I) :
    dist w i j ≤ P.card * (2 * (exchangeScore w C i + exchangeScore w C j)) := by
  have h := disp_le_exchangeScore w C hI hi hj
  apply max_le
  · simpa [nsmul_eq_mul] using sum_le_card_nsmul univ _ _ (fun (p : P) _ => (h p).1)
  · simpa [nsmul_eq_mul] using sum_le_card_nsmul univ _ _ (fun (p : P) _ => (h p).2)

/-- Choose the minimum-score reference **before** restricting the rows. A
full-rank restriction in a ball bounds the old score at the ball's center by
the normalized minor estimate; (3) then bounds its distance to the reference. -/
theorem rankGap (s : ℕ) : RankGap s := by
  classical
  refine ⟨4 * s * exchangeConst s + 1, by omega, ?_⟩
  intro P N w hs I hI hne
  obtain ⟨C⟩ := columns_exist (matrix w I)
  obtain ⟨j, hj, hmin⟩ := I.exists_min_image (exchangeScore w C) hne
  refine ⟨j, hj, ?_⟩
  intro K hK i hi t ht hnear hr
  have hiI := hK hi
  have hscore : exchangeScore w C i ≤ (exchangeConst s : ℝ) * (1+t) :=
    (exchangeScore_le_iff w C i).mpr ⟨by positivity,
      lh_exchange_le w hs C hK (hK.trans hI) hr (mem_range.mp (hI hiI)) ht hnear⟩
  calc
    dist w i j ≤ P.card * (2 * (exchangeScore w C i + exchangeScore w C j)) :=
      dist_le_exchangeScore w C hI hiI hj
    _ ≤ P.card * (4 * ((exchangeConst s : ℝ) * (1+t))) :=
      mul_le_mul_of_nonneg_left (by linarith [hmin i hiI]) (by positivity)
    _ ≤ (s : ℝ) * (4 * ((exchangeConst s : ℝ) * (1+t))) :=
      mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hs) (by positivity)
    _ ≤ _ := by push_cast; nlinarith

end Aliquot.Loss.Pure
