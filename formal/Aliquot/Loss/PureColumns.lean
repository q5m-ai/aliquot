module

public import Aliquot.Loss.PureHeight
public import Aliquot.Loss.UnitCount

/-! # Source column bases and local heights of their exchanges

The reference row need not belong to the set providing the minor. The same
original column basis works for all restrictions that lose no rank.
-/

@[expose] public section

namespace Aliquot.Loss.Pure

open Finset Matrix
open scoped Classical

/-- A target column given by a linear combination of the source columns can
be omitted when choosing the basis, even though it occurs in the exchanges. -/
theorem columns_source_exist {I J : Type*} [Fintype I] [Fintype J] (Y : Matrix I (Option J) ℚ)
    (hc : ∃ a : J → ℚ, ∀ i, Y i none = ∑ b : J, a b * Y i (some b)) :
    ∃ C : Columns Y Y.rank, ∀ k, C.b k ≠ none := by
  classical
  obtain ⟨a, ha⟩ := hc
  let Z := Y.submatrix id some
  let L : Matrix J (Option J) ℚ := Matrix.of fun b j => j.elim (a b) ((1 : Matrix J J ℚ) b)
  have hz : Y = Z * L := by
    ext i j
    cases j with
    | none =>
      change Y i none = ∑ b, Y i (some b) * a b
      simpa only [mul_comm] using ha i
    | some j =>
      change Y i (some j) = (Z * (1 : Matrix J J ℚ)) i j
      rw [Matrix.mul_one]; rfl
  have hr : Y.rank = Z.rank := le_antisymm ((congrArg Matrix.rank hz).le.trans (rank_mul_le_left ..))
    (Y.rank_submatrix_le id some)
  obtain ⟨C⟩ := columns_exist Z
  rw [hr]
  refine ⟨⟨some ∘ C.b, C.g * L, C.ind, ?_⟩, fun k => Option.some_ne_none _⟩
  exact hz.trans ((congrArg (· * L) C.fac).trans (Matrix.mul_assoc ..))

/-- A loose bound for the factorial and the number of row denominators in a minor. -/
def minorHeightConst (m : ℕ) := m.factorial + m * (m+1)

/-- Uniform coefficient height constant for a support of size at most `s`. -/
def exchangeConst (s : ℕ) : ℕ := minorHeightConst (2^s+1)

private theorem lh_bound_of_minor {q : ℚ} {d m B : ℕ} {t : ℝ} (hd : d ≤ m) (ht : 0 ≤ t)
    (hB : 0 < B) (hBt : Real.log (B : ℝ) ≤ t)
    (hq : naiveHeight q ≤ d.factorial * B ^ (d * (d+1))) :
    lh q ≤ (minorHeightConst m : ℝ) * (1+t) := by
  have hp : 0 < naiveHeight q := q.den_pos.trans_le (le_max_right ..)
  have h := Real.log_le_log (Nat.cast_pos.mpr hp : (0:ℝ) < _) (Nat.cast_le (α := ℝ).mpr hq)
  rw [Nat.cast_mul, Nat.cast_pow, Real.log_mul (Nat.cast_ne_zero.mpr d.factorial_pos.ne')
    (pow_ne_zero _ (Nat.cast_ne_zero.mpr hB.ne')), Real.log_pow] at h
  have hf : Real.log (d.factorial : ℝ) ≤ (m.factorial : ℝ) :=
    (Real.log_le_self (Nat.cast_nonneg _)).trans (Nat.cast_le.mpr (Nat.factorial_le hd))
  have he : ((d * (d+1) : ℕ) : ℝ) ≤ ((m * (m+1) : ℕ) : ℝ) :=
    Nat.cast_le.mpr (Nat.mul_le_mul hd (Nat.succ_le_succ hd))
  calc lh q ≤ (m.factorial : ℝ) + ((m * (m+1) : ℕ) : ℝ) * t :=
         h.trans (add_le_add hf ((mul_le_mul_of_nonneg_left hBt (Nat.cast_nonneg _)).trans
           (mul_le_mul_of_nonneg_right he ht)))
       _ ≤ _ := by
         dsimp only [minorHeightConst]
         rw [Nat.cast_add]
         nlinarith only [Nat.cast_nonneg (m * (m+1)) (α := ℝ),
           mul_nonneg (Nat.cast_nonneg m.factorial : (0:ℝ) ≤ _) ht]

/-- Augmented-minor estimate in logarithmic form. The scaling values `z` may
come from any reference row, including one outside the restriction `r`. -/
theorem lh_exchange_of_height {I J K : Type*} [Fintype J] [Fintype K]
    {Y : Matrix I J ℚ} {d m : ℕ} (C : Columns Y d) (r : K → I)
    (hr : d ≤ (Y.submatrix r id).rank) (hd : d ≤ m) (z : J → ℚ) (hz : ∀ c, z c ≠ 0)
    {t : ℝ} (ht : 0 ≤ t) (hnear : ∀ k c, lh (Y (r k) c / z c) ≤ t) (b : Fin d) (c : J) :
    lh (C.g b c * z (C.b b) / z c) ≤ (minorHeightConst m : ℝ) * (1+t) := by
  classical
  let B := ⌊Real.exp t⌋₊
  have hB : 0 < B := Nat.floor_pos.mpr (Real.one_le_exp_iff.mpr ht)
  have hBt : Real.log (B : ℝ) ≤ t := by
    rw [Real.log_le_iff_le_exp (Nat.cast_pos.mpr hB)]
    exact Nat.floor_le (Real.exp_pos _).le
  obtain ⟨f, hf⟩ := C.minor r hr
  have hsmall (k : K) (c : J) : naiveHeight (Y (r k) c / z c) ≤ B :=
    Nat.le_floor ((Real.log_le_iff_le_exp (Nat.cast_pos.mpr
      ((Y (r k) c / z c).den_pos.trans_le (le_max_right ..)))).mp (hnear k c))
  apply lh_bound_of_minor hd ht hB hBt
  exact naiveHeight_exchange_le (Y.submatrix (r ∘ f) C.b) (fun l => Y (r (f l)) c) (fun e => C.g e c)
    (fun e => z (C.b e)) (z c) (fun e => hz _) (hz c) hf (fun l => C.expand _ c)
    (fun l e => hsmall (f l) (C.b e)) (fun l => hsmall (f l) c) b

/-- A full-rank set of edges inside a ball bounds every coefficient of the old
basis after normalizing at the center. The center need not lie in `I` or `K`. -/
theorem lh_exchange_le {P : Finset ℕ} {N : ℕ} (w : Segment P N) {s : ℕ} (hs : P.card ≤ s)
    {I K : Finset ℕ} {d : ℕ} (C : Columns (matrix w I) d) (hK : K ⊆ I) (hKN : K ⊆ range N)
    (hr : d ≤ (matrix w K).rank) {j : ℕ} (hj : j < N) {t : ℝ} (ht : 0 ≤ t)
    (hnear : ∀ k ∈ K, dist w k j ≤ t) (b : Fin d) (c : Col P) :
    lh (C.g b c * row w j (C.b b) / row w j c) ≤ (exchangeConst s : ℝ) * (1+t) := by
  classical
  let r (k : K) : I := ⟨k.val, hK k.property⟩
  have hd : d ≤ 2^s+1 := by
    refine (hr.trans (matrix w K).rank_le_card_width).trans ?_
    simp only [Col, Fintype.card_option, Fintype.card_finset, Fintype.card_coe]
    exact Nat.succ_le_succ (Nat.pow_le_pow_right (by decide) hs)
  exact lh_exchange_of_height C r hr hd (row w j) (fun c => (row_pos w hj c).ne') ht
    (fun k c => (lh_row_div_le_dist w (mem_range.mp (hKN k.property)) hj c).trans
      (hnear _ k.property)) b c

end Aliquot.Loss.Pure
