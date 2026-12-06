module

public import Aliquot.Loss.CountingData
import Aliquot.Loss.Exit
import Aliquot.Loss.Sizes
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! # Stationary runs and repeated exits on a positive injective path

At every stationary first step the outside cofactor is already stripped off on
both sides. Such starts, including the last one before a gain, can therefore use
the *fixed* prime set `S` in the local count.
-/

public section

namespace Aliquot.Loss

open Finset
open scoped Classical ArithmeticFunction.sigma

variable {S : Finset ℕ}

private theorem inside_le (w : Path S) (j : ℕ) : w.a j ≤ w.n j := by
  rw [w.hmul]; exact Nat.le_mul_of_pos_left _ (w.hb j)

private theorem inside_coprime (w : Path S) (i j : ℕ) : (w.b i).Coprime (w.a j) :=
  Nat.coprime_of_dvd fun p hp hb ha => w.hcop i p
    ((w.ha j).2 (Nat.mem_primeFactors.mpr ⟨hp, ha, (w.ha j).1.ne'⟩)) hb

private theorem off_inside (w : Path S) {p : ℕ} (hp : p ∉ S) (i : ℕ) :
    (w.a i).factorization p = 0 :=
  (w.a i).factorization.notMem_support_iff.mp (fun h => hp ((w.ha i).2 h))

private theorem stationary_b (w : Path S) {j : ℕ} (hj : w.k j = 1) : w.b (j+1) = w.b j := by
  rw [w.hnext, hj, mul_one]

private def pathCode (w : Path S) (j : ℕ) : FirstRecord :=
  firstRecord (w.a j) (w.a (j+1)) (w.k (j+1))

private def stationarySample (w : Path S) {D d T : ℕ} (hH : ∀ i ≤ T, w.n i ≤ peak d)
    (i : ℕ) (hi : i+2 ≤ T) (hk : w.k i = 1) (hv : w.k (i+1) ≤ 2^D) : Sample S D d :=
  let hb := stationary_b w hk
  { g := w.b i, x := w.a i, y := w.a (i+1), z := w.a (i+2), v := w.k (i+1)
    hg := w.hb i, hx := w.ha i, hy := w.ha _, hz := w.ha _, hv := w.hk _, hvH := hv
    hxH := (inside_le w _).trans (hH _ (by omega)), hyH := (inside_le w _).trans (hH _ (by omega))
    hzH := (inside_le w _).trans (hH _ hi), hcx := inside_coprime w _ _, hcy := inside_coprime w _ _
    h₁ := by rw [← w.hmul, ← w.horbit, w.hmul (i+1), hb]
    h₂ := by rw [← hb, ← w.hmul, ← w.horbit, w.hmul (i+2), w.hnext (i+1), mul_assoc] }

private theorem card_pathCodes (hS : ∀ p ∈ S, Nat.Prime p) (w : Path S) (hc : LocalCount)
    {D d T : ℕ} (hH : ∀ i ≤ T, w.n i ≤ peak d) (I : Finset ℕ)
    (hI : ∀ i ∈ I, i+2 ≤ T ∧ w.k i = 1 ∧ w.k (i+1) ≤ 2^D) :
    (I.image (pathCode w)).card ≤ recordBound S.card D d := by
  let f (j : I) := stationarySample w hH j (hI _ j.2).1 (hI _ j.2).2.1 (hI _ j.2).2.2
  let t := I.attach.image f
  apply le_trans (card_le_card ?_) (hc S D d hS t)
  intro c h
  obtain ⟨j, hj, rfl⟩ := mem_image.mp h
  let a : I := ⟨j, hj⟩
  exact mem_image.mpr ⟨f a, mem_image_of_mem _ (mem_attach I a), rfl⟩

/-- The new endpoint of a changed valuation. The default for an unchanged prime
is not used; its valuation is carried forward from the preceding term. -/
private def rightEndpoint (p : ℕ) (c : FirstRecord) : ℕ := ((c.2.2 p).getD (0,0)).2

/-- Across the first `l` terms of a stationary run, each supported valuation
is either its initial value or a right endpoint from one of the first `l-1`
starts. Since `b` is constant, the resulting exponent vectors are distinct. -/
theorem run_length_le_recordBound (hS : ∀ p ∈ S, Nat.Prime p) (w : Path S) (hc : LocalCount)
    {d T : ℕ} (hH : ∀ j ≤ T, w.n j ≤ peak d) {i l : ℕ} (hi : i+l ≤ T)
    (hk : ∀ j : ℕ, i ≤ j → j < i+l → w.k j = 1) :
    l ≤ (recordBound S.card 1 d + 1)^S.card := by
  let I := Ico i (i+l-1)
  let R := I.image (pathCode w)
  have hR : R.card ≤ recordBound S.card 1 d := by
    apply card_pathCodes hS w hc hH I
    intro j hj
    obtain ⟨hlo, hhi⟩ := mem_Ico.mp hj
    exact ⟨by omega, hk j hlo (by omega), by rw [hk (j+1) (by omega) (by omega)]; decide⟩
  let E (p : S) := insert ((w.a i).factorization p) (R.image (rightEndpoint p))
  let expVec (j : ℕ) (p : S) := (w.a (i+j)).factorization p
  have hE (j : ℕ) (hj : j < l) (p : S) : expVec j p ∈ E p := by
    induction j with
    | zero => exact mem_insert_self _ _
    | succ j ih =>
      by_cases he : expVec j p = expVec (j+1) p
      · exact he ▸ ih (by omega)
      · have hcode : pathCode w (i+j) ∈ R := mem_image_of_mem _ (mem_Ico.mpr ⟨by omega, by omega⟩)
        apply mem_insert_of_mem
        refine mem_image.mpr ⟨_, hcode, ?_⟩
        change (w.a (i+j)).factorization p ≠ (w.a (i+j+1)).factorization p at he
        change rightEndpoint p (pathCode w (i+j)) = (w.a (i+j+1)).factorization p
        simp [rightEndpoint, pathCode, firstRecord, changes, he]
  have hb (j : ℕ) (hj : j ≤ l) : w.b (i+j) = w.b i := by
    induction j with
    | zero => rfl
    | succ j ih => exact (stationary_b w (hk (i+j) (by omega) (by omega))).trans (ih (by omega))
  have hinj : ∀ j < l, ∀ j' < l, expVec j = expVec j' → j = j' := by
    intro j hj j' hj' he
    have ha : w.a (i+j) = w.a (i+j') := by
      apply Nat.eq_of_factorization_eq (w.ha _).1.ne' (w.ha _).1.ne'
      intro p
      by_cases hp : p ∈ S
      · exact congrFun he ⟨p, hp⟩
      · rw [off_inside w hp, off_inside w hp]
    have h := w.hinj (show w.n (i+j) = w.n (i+j') by
      rw [w.hmul, w.hmul (i+j'), hb _ hj.le, hb _ hj'.le, ha])
    omega
  calc
    l ≤ (Fintype.piFinset E).card := le_card_of_inj_on_range expVec
      (fun j hj => Fintype.mem_piFinset.mpr (hE j hj)) hinj
    _ = ∏ p : S, (E p).card := Fintype.card_piFinset E
    _ ≤ ∏ _p : S, (recordBound S.card 1 d + 1) := prod_le_prod fun p _ =>
      (card_insert_le ..).trans (Nat.add_le_add_right (card_image_le.trans hR) 1)
    _ = _ := by simp

/-- Outside `S` the valuation of a path term equals that of its outside factor,
so the *entire* change on any step comes from its multiplier. -/
private theorem outside_next (w : Path S) {p : ℕ} (hp : p ∉ S) (j : ℕ) :
    (w.n (j+1)).factorization p = (w.n j).factorization p + (w.k j).factorization p := by
  have e (i : ℕ) : (w.n i).factorization p = (w.b i).factorization p := by
    rw [w.hmul, Nat.factorization_mul (w.hb _).ne' (w.ha _).1.ne', Finsupp.add_apply,
      off_inside w hp, add_zero]
  rw [e, e, w.hnext, Nat.factorization_mul (w.hb _).ne' (w.hk _).ne', Finsupp.add_apply]

private theorem sigma_path (w : Path S) (j : ℕ) : σ 1 (w.n j) = w.n (j+1) + w.n j := by
  rw [ArithmeticFunction.sigma_one_apply, Nat.sum_divisors_eq_sum_properDivisors_add_self, w.horbit]; rfl

/-- The ratio in the code pins the abundancy. Use the representative's
`(y+x)/x` without reducing: even this numerator is at most twice the peak. -/
private theorem same_abundancy (w : Path S) {j i : ℕ} (hk : w.k j = 1)
    (he : pathCode w j = pathCode w i) :
    σ 1 (w.n j) * w.a i = (w.a (i+1) + w.a i) * w.n j := by
  have hrat : (w.a (j+1) : ℚ) / w.a j = (w.a (i+1) : ℚ) / w.a i :=
    congrArg (fun c : FirstRecord => c.2.1) he
  have hcross : w.a (j+1) * w.a i = w.a (i+1) * w.a j := by
    exact_mod_cast (div_eq_div_iff (Nat.cast_ne_zero.mpr (w.ha j).1.ne')
      (Nat.cast_ne_zero.mpr (w.ha i).1.ne')).mp hrat
  rw [sigma_path, w.hmul (j+1), stationary_b w hk, w.hmul j]
  calc
    _ = w.b j * (w.a (j+1) * w.a i + w.a j * w.a i) := by ring
    _ = _ := by rw [hcross]; ring

/-- In a realized fiber, choose one prime in the common second multiplier.
It gains copies at *every* occurrence; `card_exits_le` counts those occurrences
on the original prefix, not just on a representative sample. -/
private theorem exit_fiber_le (w : Path S) {d T : ℕ} (hd : 1 ≤ d)
    (hH : ∀ i ≤ T, w.n i ≤ peak d) (I : Finset ℕ)
    (hI : ∀ i ∈ I, i+2 ≤ T ∧ w.k i = 1 ∧ 1 < w.k (i+1))
    (c : FirstRecord) (hc : c ∈ I.image (pathCode w)) :
    (I.filter fun j => pathCode w j = c).card ≤ (2*(S.card+4)+1) * 2^(5*d) := by
  obtain ⟨i, hi, rfl⟩ := mem_image.mp hc
  obtain ⟨hiT, _, hv⟩ := hI i hi
  let r := (w.k (i+1)).minFac
  have hr : r.Prime := Nat.minFac_prime (by omega)
  have hrd : r ∣ w.k (i+1) := Nat.minFac_dvd _
  have hrb : r ∣ w.b (i+2) := by rw [w.hnext (i+1)]; exact hrd.trans (dvd_mul_left ..)
  have hrS : r ∉ S := fun h => w.hcop _ _ h hrb
  have hrn : r ∣ w.n (i+2) := by rw [w.hmul]; exact hrb.trans (dvd_mul_right ..)
  have hscale : 2^((2^d)^6) = peak d := by rw [peak, bits, ← pow_mul, Nat.mul_comm d 6]
  have hsize : (2^d)^5 = 2^(5*d) := by rw [← pow_mul, Nat.mul_comm d 5]
  rw [← hsize]
  apply card_exits_le (u := w.n) (r := r) (a := w.a (i+1) + w.a i) (b := w.a i)
      (h := 2^d) (T := T) (Nat.le_self_pow (by omega) 2) hr hrS
  · exact fun j hj => (hI _ (mem_filter.mp hj).1).1
  · exact fun j _ => w.hn j
  · simpa only [hscale] using hH
  · intro p hp j j' h _
    apply (monotone_nat_of_le_succ (f := fun t => (w.n t).factorization p) ?_) h
    intro t; rw [outside_next w hp]; omega
  · exact add_pos (w.ha _).1 (w.ha _).1
  · rw [hscale, two_mul]
    exact Nat.add_le_add ((inside_le w _).trans (hH _ (by omega))) ((inside_le w _).trans (hH _ (by omega)))
  · rw [hscale]; exact (Nat.le_of_dvd (w.hn _) hrn).trans (hH _ hiT)
  · intro j hj
    obtain ⟨hj, he⟩ := mem_filter.mp hj
    exact same_abundancy w (hI _ hj).2.1 he
  · intro j hj
    obtain ⟨hj, _⟩ := mem_filter.mp hj
    rw [outside_next w hrS j, (hI _ hj).2.1]; simp
  · intro j hj
    obtain ⟨_, he⟩ := mem_filter.mp hj
    have heq : w.k (j+1) = w.k (i+1) := congrArg Prod.fst he
    rw [outside_next w hrS (j+1), heq]
    exact Nat.lt_add_of_pos_right (hr.factorization_pos_of_dvd (w.hk _).ne' hrd)

/-- Count eligible exits by their code, then count actual occurrences of each
realized code. In particular no factor `2^D` is charged for choosing `v`. -/
theorem exits_le_recordBound (hS : ∀ p ∈ S, Nat.Prime p) (w : Path S) (hc : LocalCount)
    {D d T : ℕ} (hd : 1 ≤ d) (hH : ∀ i ≤ T, w.n i ≤ peak d) :
    ((exits w.k T).filter fun i => w.k (i+1) ≤ 2^D).card ≤
      ((2*(S.card+4)+1) * recordBound S.card D d) * 2^(5*d) := by
  let I := (exits w.k T).filter fun i => w.k (i+1) ≤ 2^D
  have hI (i : ℕ) (hi : i ∈ I) : i+2 ≤ T ∧ w.k i = 1 ∧ 1 < w.k (i+1) ∧ w.k (i+1) ≤ 2^D := by
    obtain ⟨hi, hv⟩ := mem_filter.mp hi
    obtain ⟨hi, hk, hg⟩ := mem_filter.mp hi
    have := mem_range.mp hi
    exact ⟨by omega, hk, hg, hv⟩
  have hR := card_pathCodes hS w hc hH I (fun i hi =>
    ⟨(hI i hi).1, (hI i hi).2.1, (hI i hi).2.2.2⟩)
  have hfib := exit_fiber_le w hd hH I (fun i hi => ⟨(hI i hi).1, (hI i hi).2.1, (hI i hi).2.2.1⟩)
  calc
    I.card ≤ ((2*(S.card+4)+1) * 2^(5*d)) * (I.image (pathCode w)).card := card_le_mul_card_image I _ hfib
    _ ≤ ((2*(S.card+4)+1) * 2^(5*d)) * recordBound S.card D d := Nat.mul_le_mul_left _ hR
    _ = _ := by ac_rfl

/-- The fixed-support local count gives a polynomial bound on every stationary run. -/
theorem runCount_of_local (hS : ∀ p ∈ S, Nat.Prime p) (w : Path S) (hlocal : LocalCount) :
    RunCount w := by
  obtain ⟨C, d₀, hfix⟩ := recordBound_fixed S.card 0
  simp only [pow_zero] at hfix
  refine ⟨(C+1)*S.card, d₀, ?_⟩
  intro d hd T hH i l hi hk
  have hbase : recordBound S.card 1 d + 1 ≤ (d+2)^(C+1) := Nat.succ_le_of_lt
    ((hfix d hd).trans_lt (Nat.pow_lt_pow_right (by omega) (Nat.lt_succ_self C)))
  exact (run_length_le_recordBound hS w hlocal hH hi hk).trans
    ((Nat.pow_le_pow_left hbase S.card).trans_eq (pow_mul ..).symm)

/-- For polynomial bit bounds on the outside multiplier, the eligible exits
have at most polynomially many classes, with a uniform `O_S(2^(5*d))` fiber bound. -/
theorem exitCount_of_local (hS : ∀ p ∈ S, Nat.Prime p) (w : Path S) (hlocal : LocalCount) :
    ExitCount w := by
  intro A
  obtain ⟨C, d₀, hfix⟩ := recordBound_fixed S.card A
  let K := 2*(S.card+4)+1
  refine ⟨C+1, max d₀ K, ?_⟩
  intro d hd T hH
  have hd₀ := (le_max_left ..).trans hd
  have hdK : K ≤ d := (le_max_right ..).trans hd
  apply (exits_le_recordBound hS w hlocal (by dsimp [K] at hdK; omega) hH).trans
  rw [pow_succ (d+2) C, Nat.mul_comm ((d+2)^C) (d+2)]
  exact Nat.mul_le_mul_right _ (Nat.mul_le_mul (by omega : K ≤ d+2) (hfix d hd₀))

end Aliquot.Loss
