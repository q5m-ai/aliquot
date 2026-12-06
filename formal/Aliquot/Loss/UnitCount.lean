module

public import Aliquot.Loss.ExchangeHeight
public import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.NumberTheory.Padics.PadicVal.Basic

/-! # Finite-height count for a nondegenerate moving-coefficient unit equation

`card_normalized_unit_solutions_le` proves the nondegenerate block estimate of
`research/PRIME-LOSS-FINITE-HEIGHT.md` for a `Finset` of normalized rational vectors.

We box the integral scores on **all** column-exchange edges. Using `⌊log₂ p⌋` as the
weight of `v_p` costs at most a factor of two in reconstructing heights. The least
dyadic scale containing a point is part of its code. In a noninitial shell, a whole
code fiber cannot have full rank: normalizing at one of its points and applying the
exchange-minor bound puts that point in the preceding shell.
-/

namespace Aliquot.Loss

open Finset Matrix

/-! ### Heights and the weighted exponent lattice -/

/-- A positive rational `P`-unit, written without duplicate prime labels. -/
@[expose] public def PositivePUnit (P : Finset ℕ) (q : ℚ) : Prop :=
  ∃ e : P → ℤ, q = ∏ p : P, (p.val : ℚ) ^ e p

public theorem height_mul (x y : ℚ) : naiveHeight (x * y) ≤ naiveHeight x * naiveHeight y := by
  unfold naiveHeight
  apply max_le
  · rw [Rat.mul_num]
    exact (Int.natAbs_ediv_le_natAbs ..).trans <| by
      rw [Int.natAbs_mul]
      exact Nat.mul_le_mul (le_max_left ..) (le_max_left ..)
  · rw [Rat.mul_den]
    exact (Nat.div_le_self ..).trans (Nat.mul_le_mul (le_max_right ..) (le_max_right ..))

private theorem height_prod {ι : Type*} (s : Finset ι) (f : ι → ℚ) :
    naiveHeight (∏ i ∈ s, f i) ≤ ∏ i ∈ s, naiveHeight (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [naiveHeight]
  | insert i s hi ih =>
    simp only [prod_insert hi]
    exact (height_mul ..).trans (Nat.mul_le_mul_left _ ih)

private theorem height_prime_zpow {p : ℕ} (hp : p.Prime) (z : ℤ) :
    naiveHeight ((p : ℚ) ^ z) ≤ p ^ z.natAbs := by
  have h (n : ℕ) : 1 ≤ p ^ n := Nat.one_le_pow _ _ hp.pos
  cases z with
  | ofNat n =>
    change naiveHeight ((p : ℚ) ^ (n : ℤ)) ≤ _
    rw [zpow_natCast, ← Nat.cast_pow]
    simp [naiveHeight, h]
  | negSucc n =>
    rw [zpow_negSucc, ← Nat.cast_pow]
    have hpos : 0 < (p : ℤ) ^ (n + 1) := pow_pos (Int.natCast_pos.mpr hp.pos) _
    simp [naiveHeight, hp.ne_zero, Int.sign_eq_one_of_pos hpos, h]

private noncomputable def weight (p : ℕ) (x : ℚ) : ℤ := padicValRat p x * (Nat.log 2 p : ℤ)

private theorem weight_bound {p : ℕ} (hp : p.Prime) {x : ℚ} {h : ℕ}
    (hx : naiveHeight x ≤ 2 ^ h) : |weight p x| ≤ (h : ℤ) := by
  have aux {n : ℕ} (hn : n ≤ 2 ^ h) : multiplicity p n * Nat.log 2 p ≤ h := by
    by_cases hn₀ : n = 0
    · simp [hn₀]
    apply (Nat.pow_le_pow_iff_right (a := 2) (by decide)).mp
    rw [Nat.mul_comm, pow_mul]
    exact (Nat.pow_le_pow_left (Nat.pow_log_le_self 2 hp.ne_zero) _).trans <|
      (Nat.le_of_dvd (Nat.pos_of_ne_zero hn₀) (pow_multiplicity_dvd ..)).trans hn
  have hnum := aux (max_le_iff.mp hx).1
  have hden := aux (max_le_iff.mp hx).2
  unfold weight padicValRat padicValInt
  rw [sub_mul, ← Nat.cast_mul, ← Nat.cast_mul, abs_le]
  omega

private theorem weight_exchange {p : ℕ} (hp : p.Prime) {g a b : ℚ}
    (hg : g ≠ 0) (ha : a ≠ 0) (hb : b ≠ 0) :
    weight p (g * a / b) = weight p g + weight p a - weight p b := by
  let _ : Fact p.Prime := ⟨hp⟩
  simp only [weight, padicValRat.div (mul_ne_zero hg ha) hb, padicValRat.mul hg ha, sub_mul, add_mul]

private theorem unit_pos {P : Finset ℕ} (hp : ∀ p : P, p.val.Prime) {q : ℚ}
    (hq : PositivePUnit P q) : 0 < q := by
  obtain ⟨e, rfl⟩ := hq
  exact prod_pos fun p _ => zpow_pos (Nat.cast_pos.mpr (hp p).pos) _

private theorem unit_repr {P : Finset ℕ} (hp : ∀ p : P, p.val.Prime) {q : ℚ}
    (hq : PositivePUnit P q) : q = ∏ p : P, (p.val : ℚ) ^ padicValRat p q := by
  classical
  obtain ⟨e, he⟩ := hq
  have hv (p : P) : padicValRat p q = e p := by
    let _ : Fact p.val.Prime := ⟨hp p⟩
    have hprod (s : Finset P) : padicValRat p (∏ t ∈ s, (t.val : ℚ) ^ e t) =
        ∑ t ∈ s, padicValRat p ((t.val : ℚ) ^ e t) := by
      have hn (t : P) : (t.val : ℚ) ^ e t ≠ 0 := zpow_ne_zero _ (Nat.cast_ne_zero.mpr (hp t).ne_zero)
      induction s using Finset.induction_on with
      | empty => simp
      | insert i s hi ih => rw [prod_insert hi, sum_insert hi, padicValRat.mul (hn i)
          (prod_ne_zero_iff.mpr fun j _ => hn j), ih]
    rw [he, hprod, Fintype.sum_eq_single p]
    · simp [padicValRat.self (hp p).one_lt]
    · intro t ht
      have hn : ¬ p.val ∣ t.val := fun h => ht (Subtype.ext (((Nat.prime_dvd_prime_iff_eq
        (hp p) (hp t)).mp h).symm))
      simp [multiplicity_eq_zero_of_not_dvd hn]
  simpa only [hv] using he

/-- Recover a multiplicative height bound from a box in the weighted exponent lattice. -/
private theorem ratio_height {P : Finset ℕ} (hp : ∀ p : P, p.val.Prime) {x y : ℚ}
    (hx : PositivePUnit P x) (hy : PositivePUnit P y) {t : ℕ}
    (hxy : ∀ p : P, |weight p x - weight p y| ≤ (t : ℤ)) :
    naiveHeight (x / y) ≤ 2 ^ (2 * P.card * t) := by
  let z (p : P) := padicValRat p x - padicValRat p y
  have heq : x / y = ∏ p : P, (p.val : ℚ) ^ z p := by
    conv_lhs => rw [unit_repr hp hx, unit_repr hp hy, ← prod_div_distrib]
    exact prod_congr rfl fun p _ => (zpow_sub₀ (Nat.cast_ne_zero.mpr (hp p).ne_zero) ..).symm
  have hb (p : P) : naiveHeight ((p.val : ℚ) ^ z p) ≤ 2 ^ (2 * t) := by
    have hw := hxy p
    change |padicValRat p x * _ - padicValRat p y * _| ≤ _ at hw
    rw [← sub_mul, abs_mul, abs_of_nonneg (Int.natCast_nonneg _), ← Int.natCast_natAbs] at hw
    have hz : (z p).natAbs * Nat.log 2 p ≤ t := by exact_mod_cast hw
    have hlog := Nat.log_pos (b := 2) (by decide) (hp p).two_le
    have hpow : p.val ≤ 2 ^ (2 * Nat.log 2 p) := (Nat.lt_pow_succ_log_self (by decide : 1 < 2) p.val).le.trans
      (Nat.pow_le_pow_right (by decide) (by omega))
    refine (height_prime_zpow (hp p) _).trans <| (Nat.pow_le_pow_left hpow _).trans ?_
    rw [← pow_mul]
    apply Nat.pow_le_pow_right (by decide)
    nlinarith only [hz]
  rw [heq]
  refine (height_prod ..).trans <| (prod_le_pow_card _ _ _ fun p _ => hb p).trans_eq ?_
  rw [card_univ, Fintype.card_coe, ← pow_mul]
  congr 1
  ring

private theorem unit_eq_of_weights {P : Finset ℕ} (hp : ∀ p : P, p.val.Prime) {x y : ℚ}
    (hx : PositivePUnit P x) (hy : PositivePUnit P y) (he : ∀ p : P, weight p x = weight p y) :
    x = y := by
  calc x = _ := unit_repr hp hx
       _ = _ := prod_congr rfl fun p _ => congrArg ((p.val : ℚ) ^ ·) <|
         mul_right_cancel₀ (Int.natCast_ne_zero.mpr (Nat.log_pos (by decide) (hp p).two_le).ne') (he p)
       _ = y := (unit_repr hp hy).symm

/-! ### Column exchange and propagation from the reference label -/

/-- A zero sum with no nonempty proper vanishing subsum. -/
@[expose] public def NondegenerateZeroSum {J : Type*} [Fintype J] (v : J → ℚ) : Prop :=
  (∑ j, v j) = 0 ∧ ∀ s : Finset J, s.Nonempty → s ≠ univ → ∑ j ∈ s, v j ≠ 0

/-- Coordinates for a node: a column basis and the exchange coefficients on that basis. -/
public structure Columns {I J : Type*} [Fintype J] (Y : Matrix I J ℚ) (d : ℕ) where
  b : Fin d → J
  g : Matrix (Fin d) J ℚ
  ind : LinearIndependent ℚ (Y.submatrix id b).col
  fac : Y = (Y.submatrix id b) * g

public theorem columns_exist {I J : Type*} [Fintype I] [Fintype J] (Y : Matrix I J ℚ) :
    Nonempty (Columns Y Y.rank) := by
  classical
  have h := Submodule.exists_fun_fin_finrank_span_eq ℚ (Set.range Y.col)
  rw [← Y.rank_eq_finrank_span_cols] at h
  obtain ⟨v, hv, hspan, hi⟩ := h
  choose b hb using hv
  have hg (j : J) : ∃ g : Fin Y.rank → ℚ, ∑ i, g i • v i = Y.col j := by
    apply (Submodule.mem_span_range_iff_exists_fun ℚ).mp
    rw [hspan]
    exact Submodule.subset_span (Set.mem_range_self j)
  choose g hg using hg
  refine ⟨⟨b, Matrix.of (fun i j => g j i), ?_, ?_⟩⟩
  · rwa [show (Y.submatrix id b).col = v from funext hb]
  · ext i j
    have hh := congrFun (hg j) i
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, ← hb] at hh
    simpa only [Matrix.mul_apply, of_apply, submatrix_apply, id_eq, col_apply, mul_comm] using hh.symm

namespace Columns

variable {I J : Type*} [Fintype J] {Y : Matrix I J ℚ} {d : ℕ} (C : Columns Y d)

public theorem expand (i : I) (j : J) : Y i j = ∑ k : Fin d, C.g k j * Y i (C.b k) := by
  simpa only [Matrix.mul_apply, submatrix_apply, id_eq, mul_comm] using
    congrArg (fun M : Matrix I J ℚ => M i j) C.fac

/-- If restricting the rows loses no rank, there is a nonsingular minor in those
rows on the *old* column basis. Thus we need not compare two choices of basis. -/
public theorem minor {K : Type*} [Fintype K] (r : K → I) (hr : d ≤ (Y.submatrix r id).rank) :
    ∃ k : Fin d → K, (Y.submatrix (r ∘ k) C.b).det ≠ 0 := by
  classical
  let A := Y.submatrix r C.b
  have hf : Y.submatrix r id = A * C.g := by
    ext i j
    simpa only [Matrix.mul_apply, A, submatrix_apply, id_eq, mul_comm] using C.expand (r i) j
  have hd : A.rank = d := le_antisymm (by simpa using A.rank_le_card_width) (by
    rw [hf] at hr
    exact hr.trans (rank_mul_le_left ..))
  have h := Submodule.exists_fun_fin_finrank_span_eq ℚ (Set.range A.row)
  rw [← A.rank_eq_finrank_span_row, hd] at h
  obtain ⟨v, hv, -, hi⟩ := h
  choose k hk using hv
  let M := Y.submatrix (r ∘ k) C.b
  have hM : M.row = v := funext hk
  exact ⟨k, isUnit_iff_ne_zero.mp (M.isUnit_iff_isUnit_det.mp
    (linearIndependent_row_iff_isUnit.mp (hM ▸ hi)))⟩

/-- A union of exchange-graph components cuts out a vanishing subsum. -/
public theorem sum_closed (c : J → ℚ) (hzero : Y *ᵥ c = 0) (i : I) (s : Finset J)
    (hc : ∀ (b : Fin d) (j : J), C.g b j ≠ 0 → (C.b b ∈ s ↔ j ∈ s)) : ∑ j ∈ s, Y i j * c j = 0 := by
  classical
  let v (j : J) := if j ∈ s then c j else 0
  have hg : C.g *ᵥ c = 0 := by
    apply mulVec_injective_iff.mpr C.ind
    rw [mulVec_mulVec, ← C.fac, hzero, mulVec_zero]
  have hgv : C.g *ᵥ v = 0 := by
    funext b
    have ht (j : J) : C.g b j * v j = if C.b b ∈ s then C.g b j * c j else 0 := by
      by_cases h : C.g b j = 0
      · simp [h]
      · simp [v, ← hc b j h, mul_ite]
    change (∑ j, C.g b j * v j) = 0
    simp_rw [ht]
    split_ifs
    · exact congrFun hg b
    · simp
  have hy : Y *ᵥ v = 0 := by conv_lhs => rw [C.fac, ← mulVec_mulVec, hgv, mulVec_zero]
  simpa [mulVec, dotProduct, v, mul_ite] using congrFun hy i

/-- Discrete path estimate, without choosing paths. A ball containing the root
must grow by a vertex at each step until it is all of `J`; otherwise it is closed. -/
private theorem spread (c : J → ℚ) (hn : ∀ i, NondegenerateZeroSum (fun j => Y i j * c j))
    (i : I) (ref : J) (f : J → ℤ) (h0 : f ref = 0) {t : ℕ}
    (hedge : ∀ (b : Fin d) (j : J), C.g b j ≠ 0 → |f (C.b b) - f j| ≤ (t : ℤ)) (j : J) :
    |f j| ≤ (Fintype.card J * t : ℕ) := by
  classical
  let ball (n : ℕ) := univ.filter fun k => |f k| ≤ (n * t : ℕ)
  have mem (k : J) (n : ℕ) : k ∈ ball n ↔ |f k| ≤ (n * t : ℕ) := by simp [ball]
  have root (n : ℕ) : ref ∈ ball n := (mem ..).mpr (by rw [h0, abs_zero]; positivity)
  have mono (n : ℕ) : ball n ⊆ ball (n + 1) := fun k hk => (mem ..).mpr <|
    ((mem ..).mp hk).trans (Int.ofNat_le.mpr (Nat.mul_le_mul_right _ n.le_succ))
  have step (n : ℕ) (h : ball n ≠ univ) : (ball n).card < (ball (n + 1)).card := by
    apply card_lt_card
    apply (mono n).ssubset_of_ne
    intro he
    apply (hn i).2 (ball n) ⟨ref, root n⟩ h
    apply C.sum_closed c (funext fun l => (hn l).1)
    have hop (a b : J) (hab : |f a - f b| ≤ (t : ℤ)) (hb : b ∈ ball n) : a ∈ ball n := by
      rw [he, mem, Nat.succ_mul, Nat.cast_add]
      have := (mem ..).mp hb
      linarith [abs_sub_abs_le_abs_sub (f a) (f b)]
    intro b k hg
    have hk := hedge b k hg
    exact ⟨hop k (C.b b) ((abs_sub_comm ..).trans_le hk), hop (C.b b) k hk⟩
  have size (n : ℕ) : ball n = univ ∨ n < (ball n).card := by
    induction n with
    | zero => exact Or.inr (card_pos.mpr ⟨ref, root 0⟩)
    | succ n ih =>
      by_cases h : ball n = univ
      · exact Or.inl (eq_univ_of_forall fun k => mono n (h ▸ mem_univ k))
      · exact Or.inr (lt_of_le_of_lt (ih.resolve_left h) (step n h))
  have he := (size (Fintype.card J)).resolve_right (not_lt.mpr (card_le_univ _))
  exact (mem ..).mp (he ▸ mem_univ j)

end Columns

/-! ### Scores on a finite family of rows -/

private theorem exchange_bits {d m : ℕ} (hd : d ≤ m) (h : ℕ) :
    d.factorial * (2 ^ h) ^ (d * (d + 1)) ≤ 2 ^ ((m + 1) ^ 2 * (1 + h)) := by
  calc _ ≤ (2 ^ d) ^ d * (2 ^ h) ^ (d * (d + 1)) := Nat.mul_le_mul_right _ <|
             d.factorial_le_pow.trans (Nat.pow_le_pow_left Nat.lt_two_pow_self.le _)
       _ = 2 ^ (d * d + h * (d * (d + 1))) := by rw [← pow_mul, ← pow_mul, ← pow_add]
       _ ≤ _ := by
         apply Nat.pow_le_pow_right (by decide)
         calc _ ≤ m * m + h * (m * (m + 1)) := by gcongr
              _ ≤ _ := by nlinarith

/-- An indexed family only to facilitate restriction to a code fiber. The `x` rows,
not the `u*x` rows or the witnesses, are the objects required to be distinct. -/
private structure Family (I J : Type) [Fintype J] (P : Finset ℕ) (ref : J) (c : J → ℚ) (D L : ℕ) where
  x : Matrix I J ℚ
  u : Matrix I J ℚ
  distinct : Function.Injective x.row
  unit : ∀ i j, PositivePUnit P (x i j)
  norm : ∀ i, x i ref = 1
  smallX : ∀ i j, naiveHeight (x i j) ≤ 2 ^ L
  smallU : ∀ i j, naiveHeight (u i j) ≤ 2 ^ D
  nd : ∀ i, NondegenerateZeroSum (fun j => (u i j * x i j) * c j)

namespace Family

variable {I J : Type} [Fintype J] {P : Finset ℕ} {ref : J} {c : J → ℚ} {D L : ℕ}
    (F : Family I J P ref c D L)

private def rows := Matrix.of fun i j => F.u i j * F.x i j

private def restrict {K : Type} (r : K ↪ I) : Family K J P ref c D L where
  x := F.x.submatrix r id
  u := F.u.submatrix r id
  distinct := F.distinct.comp r.injective
  unit i := F.unit (r i)
  norm i := F.norm (r i)
  smallX i := F.smallX (r i)
  smallU i := F.smallU (r i)
  nd i := F.nd (r i)

variable {d : ℕ} (C : Columns F.rows d)

private noncomputable def score (i : I) (e : Fin d × J × P) : ℤ :=
  weight e.2.2 (C.g e.1 e.2.1 * F.x i (C.b e.1) / F.x i e.2.1)

/-- The minor bound after normalization at `i₀`. The old basis remains usable
as long as the restricted row matrix still has rank at least `d`. -/
private theorem score_bound (hp : ∀ p : P, p.val.Prime) (hd : d ≤ Fintype.card J)
    {K : Type} [Fintype K] (r : K → I) (hr : d ≤ (F.rows.submatrix r id).rank) (i₀ : I) {t : ℕ}
    (hc : ∀ i j (p : P), |weight p (F.x (r i) j) - weight p (F.x i₀ j)| ≤ (t : ℤ))
    (e : Fin d × J × P) : |F.score C i₀ e| ≤ ((Fintype.card J + 1) ^ 2 * (1 + D + 2 * P.card * t) : ℕ) := by
  classical
  obtain ⟨k, hk⟩ := C.minor r hr
  have hsmall (i : Fin d) (j : J) : naiveHeight (F.rows (r (k i)) j / F.x i₀ j) ≤
      2 ^ (D + 2 * P.card * t) := by
    change naiveHeight ((F.u _ j * F.x _ j) / _) ≤ _
    rw [mul_div_assoc, pow_add]
    exact (height_mul ..).trans <| Nat.mul_le_mul (F.smallU ..)
      (ratio_height hp (F.unit ..) (F.unit ..) (hc (k i) j))
  obtain ⟨b, j, p⟩ := e
  apply weight_bound (hp p)
  have hx (l : J) : F.x i₀ l ≠ 0 := (unit_pos hp (F.unit ..)).ne'
  have h := naiveHeight_exchange_le (F.rows.submatrix (r ∘ k) C.b)
    (fun i => F.rows (r (k i)) j) (fun l => C.g l j) (fun l => F.x i₀ (C.b l)) (F.x i₀ j)
    (fun l => hx (C.b l)) (hx j) hk (fun i => C.expand (r (k i)) j)
    (fun i l => hsmall i (C.b l)) (fun i => hsmall i j) b
  exact h.trans (by simpa only [Nat.add_assoc] using exchange_bits hd (D + 2 * P.card * t))

/-- Equal-box control on the scores propagates to every normalized coordinate. -/
private theorem coords_close (hp : ∀ p : P, p.val.Prime) (i i₀ : I) {t : ℕ}
    (hc : ∀ e, |F.score C i e - F.score C i₀ e| ≤ (t : ℤ)) (j : J) (p : P) :
    |weight p (F.x i j) - weight p (F.x i₀ j)| ≤ (Fintype.card J * t : ℕ) := by
  apply C.spread c F.nd i₀ ref (fun l => weight p (F.x i l) - weight p (F.x i₀ l))
  · simp [F.norm]
  · intro b l hg
    have hx (k : I) (z : J) : F.x k z ≠ 0 := (unit_pos hp (F.unit ..)).ne'
    have he := hc (b, l, p)
    simp only [score, weight_exchange (hp p) hg (hx _ _) (hx _ _)] at he
    convert he using 2
    ring

end Family

/-! ### Dyadic shells and integral boxes -/

private def shells (L : ℕ) := 2 + Nat.log 2 (L + 1)
private def radius (m k D : ℕ) := (m + 1) ^ 2 * (D + 1 + 4 * (k + 1) * (m + 1))

private theorem room_global (m k D L : ℕ) :
    (m + 1) ^ 2 * (1 + D + 2 * k * (2 * L)) ≤ radius m k D * (L + 1) := by
  unfold radius
  rw [mul_assoc ((m + 1) ^ 2)]
  apply Nat.mul_le_mul_left
  ring_nf
  omega

private theorem room_local (m k D n : ℕ) :
    (m + 1) ^ 2 * (1 + D + 2 * k * (m * 2 ^ (n + 1))) ≤ radius m k D * 2 ^ n := by
  unfold radius
  rw [mul_assoc ((m + 1) ^ 2), pow_succ 2 n]
  apply Nat.mul_le_mul_left
  have hh := Nat.mul_le_mul_left (D + 1) (Nat.one_le_two_pow (n := n))
  nlinarith only [hh, Nat.zero_le (4 * k * 2 ^ n), Nat.zero_le (4 * m * 2 ^ n), Nat.zero_le (4 * 2 ^ n)]

/-- Translate the symmetric interval before taking an integer quotient. -/
private def slot {w U : ℕ} (hw : 0 < w) (z : ℤ) (hz : |z| ≤ (U * w : ℕ)) : Fin (2 * U + 1) :=
  ⟨(z + ↑(U * w)).toNat / w, by
    apply (Nat.div_lt_iff_lt_mul hw).mpr
    have h := abs_le.mp hz
    rw [Nat.add_mul, one_mul, Nat.mul_assoc]
    omega⟩

private theorem slot_close {w U : ℕ} (hw : 0 < w) {x y : ℤ} (hx : |x| ≤ (U * w : ℕ))
    (hy : |y| ≤ (U * w : ℕ)) (he : slot hw x hx = slot hw y hy) : |x - y| ≤ ((w - 1 : ℕ) : ℤ) := by
  let a := (x + ↑(U * w)).toNat
  let b := (y + ↑(U * w)).toNat
  have he' : a / w = b / w := congrArg Fin.val he
  have ha := Nat.mod_add_div a w
  have hb := Nat.mod_add_div b w
  rw [he'] at ha
  have hma := Nat.mod_lt a hw
  have hmb := Nat.mod_lt b hw
  have hx' := abs_le.mp hx
  have hy' := abs_le.mp hy
  change |x - y| ≤ _
  rw [abs_le]
  dsimp only [a, b] at *
  omega

/-- Construct the shell and box maps. The minimality condition is what forces
rank loss; it is asserted only for *smaller* scales, never for the initial shell. -/
private theorem box_scores {I E : Type} (z : I → E → ℤ) {U L : ℕ}
    (h : ∀ i e, |z i e| ≤ (U * (L + 1) : ℕ)) :
    ∃ (a : I → Fin (shells L)) (box : I → E → Fin (2 * U + 1)),
      (∀ i n, n < (a i).val → ¬ ∀ e, |z i e| ≤ (U * 2 ^ n : ℕ)) ∧
      ∀ i i₀, a i = a i₀ → box i = box i₀ → ∀ e, |z i e - z i₀ e| ≤ ((2 ^ (a i₀).val - 1 : ℕ) : ℤ) := by
  classical
  let fits (i : I) (n : ℕ) := ∀ e, |z i e| ≤ (U * 2 ^ n : ℕ)
  have htop (i : I) : fits i (Nat.log 2 (L + 1) + 1) := fun e => (h i e).trans <| Int.ofNat_le.mpr <|
    Nat.mul_le_mul_left U (Nat.lt_pow_succ_log_self (by decide) _).le
  let hex (i : I) : ∃ n, fits i n := ⟨_, htop i⟩
  let a (i : I) : Fin (shells L) := ⟨Nat.find (hex i), by
    have := Nat.find_min' (hex i) (htop i)
    unfold shells
    omega⟩
  have hf (i : I) : fits i (a i).val := Nat.find_spec (hex i)
  let box (i : I) (e : E) := slot (w := 2 ^ (a i).val) (by positivity) (z i e) (hf i e)
  refine ⟨a, box, fun i _ hn => Nat.find_min (hex i) hn, ?_⟩
  intro i i₀ ha hb e
  have hi : fits i (a i₀).val := ha ▸ hf i
  exact slot_close (by positivity) (hi e) (hf i₀ e) (by
    have he := congrFun hb e
    simpa only [box, ha] using he)

/-! ### Rank descent and counting -/

private abbrev Code (J : Type) [Fintype J] (P : Finset ℕ) (d D L : ℕ) :=
  Fin (shells L) × ((Fin d × J × P) → Fin (2 * radius (Fintype.card J) P.card D + 1))

private def branching (m k D L : ℕ) := shells L * (2 * radius m k D + 1) ^ (m * (m * k))

open scoped Classical in
private theorem card_code {J : Type} [Fintype J] {P : Finset ℕ} {d D L : ℕ} (hd : d ≤ Fintype.card J) :
    Fintype.card (Code J P d D L) ≤ branching (Fintype.card J) P.card D L := by
  classical
  simp only [Code, branching, Fintype.card_prod, Fintype.card_fun, Fintype.card_fin, Fintype.card_coe]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by omega) (Nat.mul_le_mul_right _ hd))

/-- The rank-drop step for an actual finite family, with a *single* coefficient
witness per point. Even when two distinct points give the same row, both are counted. -/
private theorem Family.partition {I J : Type} [Fintype I] [Fintype J] {P : Finset ℕ} {ref : J}
    {c : J → ℚ} {D L d : ℕ} (F : Family I J P ref c D L) (hp : ∀ p : P, p.val.Prime)
    (C : Columns F.rows d) (hd : d ≤ Fintype.card J) (hr : d ≤ F.rows.rank) :
    ∃ code : I → Code J P d D L, ∀ q,
      Subsingleton {i // code i = q} ∨
        (F.rows.submatrix (Subtype.val : {i // code i = q} → I) id).rank < d := by
  classical
  let m := Fintype.card J
  let U := radius m P.card D
  have global (i : I) (e : Fin d × J × P) : |F.score C i e| ≤ (U * (L + 1) : ℕ) := by
    apply le_trans _ (Int.ofNat_le.mpr (room_global ..))
    apply F.score_bound C hp hd id hr i (t := 2 * L) _ e
    intro l j p
    have h1 := abs_le.mp (weight_bound (hp p) (F.smallX l j))
    have h2 := abs_le.mp (weight_bound (hp p) (F.smallX i j))
    dsimp only [id_eq]
    rw [abs_le]
    omega
  obtain ⟨a, box, hmin, hdiam⟩ := box_scores (F.score C) global
  let code (i : I) : Code J P d D L := (a i, box i)
  refine ⟨code, fun q => ?_⟩
  let K := {i // code i = q}
  let r : K → I := Subtype.val
  change Subsingleton K ∨ (F.rows.submatrix r id).rank < d
  by_cases hfull : d ≤ (F.rows.submatrix r id).rank
  · left
    constructor
    intro v v₀
    have scale (k : K) : a (r k) = q.1 := congrArg Prod.fst k.property
    have bins (k : K) : box (r k) = q.2 := congrArg Prod.snd k.property
    have near (k : K) (j : J) (p : P) : |weight p (F.x (r k) j) - weight p (F.x (r v₀) j)| ≤
        (m * (2 ^ q.1.val - 1) : ℕ) := by
      apply F.coords_close C hp
      intro e
      simpa only [scale v₀] using hdiam (r k) (r v₀) ((scale k).trans (scale v₀).symm)
        ((bins k).trans (bins v₀).symm) e
    cases hq : q.1.val with
    | zero =>
      -- Width one: integral scores, hence all normalized exponents, agree exactly.
      apply Subtype.ext
      apply F.distinct
      funext j
      apply unit_eq_of_weights hp (F.unit _ j) (F.unit _ j)
      intro p
      simpa [hq, r, sub_eq_zero] using near v j p
    | succ n =>
      -- The fiber would give bounded normalized entries on a full minor.
      exfalso
      apply hmin (r v₀) n (by rw [scale v₀, hq]; omega)
      intro e
      refine (F.score_bound C hp hd r hfull (r v₀) (t := m * 2 ^ (n + 1)) ?_ e).trans
        (Int.ofNat_le.mpr (room_local m P.card D n))
      intro k j p
      refine (near k j p).trans (Int.ofNat_le.mpr (Nat.mul_le_mul_left _ ?_))
      rw [hq]
      exact Nat.sub_le ..
  · exact Or.inr (lt_of_not_ge hfull)

private theorem count_by_rank {J : Type} [Fintype J] {P : Finset ℕ} {ref : J} {c : J → ℚ} {D L : ℕ}
    (hp : ∀ p : P, p.val.Prime) (n : ℕ) : ∀ (I : Type) [Fintype I] (F : Family I J P ref c D L),
    F.rows.rank = n → Fintype.card I ≤ (branching (Fintype.card J) P.card D L) ^ (n + 1) := by
  classical
  let B := branching (Fintype.card J) P.card D L
  have hB : 0 < B := by dsimp [B, branching, shells]; positivity
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro I _ F hn
    have hd := F.rows.rank_le_card_width
    obtain ⟨C⟩ := columns_exist F.rows
    obtain ⟨code, hcode⟩ := F.partition hp C hd le_rfl
    have fiber (q) : Fintype.card {i // code i = q} ≤ B ^ n := by
      rcases hcode q with hs | hl
      · exact (Fintype.card_le_one_iff_subsingleton.mpr hs).trans (Nat.one_le_pow _ _ hB)
      · let r : {i // code i = q} ↪ I := ⟨Subtype.val, Subtype.val_injective⟩
        let F' := F.restrict r
        have hlt : F'.rows.rank < n := hn ▸ hl
        exact (ih _ hlt _ F' rfl).trans (Nat.pow_le_pow_right hB hlt)
    calc Fintype.card I = ∑ q, Fintype.card {i // code i = q} := by
            rw [← Fintype.card_sigma, Fintype.card_congr (Equiv.sigmaFiberEquiv code)]
         _ ≤ ∑ _ : Code J P F.rows.rank D L, B ^ n := sum_le_sum fun q _ => fiber q
         _ = Fintype.card (Code J P F.rows.rank D L) * B ^ n := by simp
         _ ≤ B * B ^ n := Nat.mul_le_mul_right _ (card_code hd)
         _ = _ := (pow_succ' B n).symm

private theorem branching_bound (m k D L : ℕ) :
    (branching m k D L) ^ (m + 1) ≤ ((D + 2) * (2 + Nat.log 2 (L + 1))) ^ ((m + k + 2) ^ 4) *
      2 ^ (16 * (m + k + 2) ^ 8) := by
  let N := m + k + 2
  let e := m * (m * k)
  let A := (D + 2) * shells L
  let T := 16 * N ^ 4
  have hS : shells L ≤ A := by dsimp [A]; exact Nat.le_mul_of_pos_left _ (by omega)
  have hD : D + 2 ≤ A := by dsimp [A]; exact Nat.le_mul_of_pos_right _ (by unfold shells; omega)
  have hA : 0 < A := lt_of_lt_of_le (by omega : 0 < D + 2) hD
  have hslot : 2 * radius m k D + 1 ≤ A * 2 ^ T := by
    calc _ ≤ (D + 2) * T := by dsimp [T, N, radius]; ring_nf; omega
         _ ≤ _ := Nat.mul_le_mul hD Nat.lt_two_pow_self.le
  have he : e + 1 ≤ N ^ 3 := by dsimp [e, N]; ring_nf; omega
  have hm : m + 1 ≤ N := by dsimp [N]; omega
  have h₁ : (e + 1) * (m + 1) ≤ N ^ 4 := (Nat.mul_le_mul he hm).trans_eq (pow_succ N 3).symm
  have h₂ : T * e * (m + 1) ≤ 16 * N ^ 8 := by
    calc _ ≤ T * N ^ 3 * N := Nat.mul_le_mul (Nat.mul_le_mul_left T (by omega)) hm
         _ = _ := by dsimp [T]; ring
  calc (branching m k D L) ^ (m + 1) ≤ (A * (A * 2 ^ T) ^ e) ^ (m + 1) :=
         Nat.pow_le_pow_left (Nat.mul_le_mul hS (Nat.pow_le_pow_left hslot _)) _
       _ = A ^ ((e + 1) * (m + 1)) * 2 ^ (T * e * (m + 1)) := by
         rw [mul_pow A (2 ^ T), ← mul_assoc, ← pow_succ', mul_pow, ← pow_mul, ← pow_mul, ← pow_mul,
           Nat.mul_assoc T]
       _ ≤ _ := Nat.mul_le_mul (Nat.pow_le_pow_right hA h₁) (Nat.pow_le_pow_right (by decide) h₂)

/-- **Finite-height unit count, nondegenerate case of (1).** In a fixed hyperplane
with coefficients `c`, each distinct normalized vector is counted just once. The
witness `u` may depend on the entire vector. The estimate is uniform in `c` and in
the sizes of the primes; `D` and `L` are base-two logarithmic height bounds.

No primitivity condition on `c` or extra rank hypothesis is needed. -/
public theorem card_normalized_unit_solutions_le {m : ℕ} (P : Finset ℕ) (hp : ∀ p ∈ P, p.Prime)
    (ref : Fin m) (c : Fin m → ℚ) (D L : ℕ) (s : Finset (Fin m → ℚ))
    (hs : ∀ x ∈ s, x ref = 1 ∧ (∀ j, PositivePUnit P (x j) ∧ naiveHeight (x j) ≤ 2 ^ L) ∧
      ∃ u : Fin m → ℚ, (∀ j, u j ≠ 0 ∧ naiveHeight (u j) ≤ 2 ^ D) ∧
        NondegenerateZeroSum (fun j => c j * u j * x j)) :
    s.card ≤ ((D + 2) * (2 + Nat.log 2 (L + 1))) ^ ((m + P.card + 2) ^ 4) *
      2 ^ (16 * (m + P.card + 2) ^ 8) := by
  classical
  choose u hu using fun i : s => (hs i.val i.property).2.2
  let F : Family s (Fin m) P ref c D L := {
    x := Matrix.of fun i j => i.val j
    u := Matrix.of u
    distinct := Subtype.val_injective
    unit i j := ((hs i.val i.property).2.1 j).1
    norm i := (hs i.val i.property).1
    smallX i j := ((hs i.val i.property).2.1 j).2
    smallU i j := ((hu i).1 j).2
    nd i := by simpa only [of_apply, mul_comm, mul_left_comm, mul_assoc] using (hu i).2 }
  have hd : F.rows.rank ≤ m := by simpa using F.rows.rank_le_card_width
  calc s.card ≤ (branching m P.card D L) ^ (F.rows.rank + 1) := by
         simpa only [Fintype.card_coe, Fintype.card_fin] using
           count_by_rank (fun p => hp p p.property) F.rows.rank s F rfl
       _ ≤ (branching m P.card D L) ^ (m + 1) := Nat.pow_le_pow_right
         (by unfold branching shells; positivity) (by omega)
       _ ≤ _ := branching_bound ..

end Aliquot.Loss
