module

public import Aliquot.Loss.CountingData
import Aliquot.Loss.OrbitHeight
import Mathlib.Analysis.SpecificLimits.Normed

/-! # The prefix counting contradiction

An injective path crosses every height. At the first crossing of the square root
of `peak d`, its log height controls the outside multipliers, while the orbit
growth estimate gives a lower bound for the length of the prefix. -/

public section

namespace Aliquot.Loss

open Finset Real Filter

/-- Steps whose multiplier exceeds a given cutoff (including the final step). -/
private def largeSteps (k : ℕ → ℕ) (T Q : ℕ) := (range T).filter fun i => Q < k i

/-- Except at the end of the prefix, a nonstationary step either starts a
small pair or has a large multiplier at one of the two adjacent positions. -/
private theorem cover_steps (k : ℕ → ℕ) (hk : ∀ i, 0 < k i) (T Q : ℕ) :
    T ≤ ((range T).filter fun i => k i = 1).card + (smallStarts k T Q).card +
      2 * (largeSteps k T Q).card + 1 := by
  classical
  let O := (range T).filter fun i => k i = 1
  let B := largeSteps k T Q
  let A := smallStarts k T Q
  have h : range T ⊆ insert (T-1) (((O ∪ A) ∪ B) ∪ B.image (· - 1)) := by
    intro i hi
    have hiT := mem_range.mp hi
    by_cases hlast : i = T-1
    · exact mem_insert.mpr (.inl hlast)
    apply mem_insert_of_mem
    by_cases ho : k i = 1
    · exact mem_union_left _ (mem_union_left _ (mem_union_left _ (mem_filter.mpr ⟨hi, ho⟩)))
    by_cases hb : Q < k i
    · exact mem_union_left _ (mem_union_right _ (mem_filter.mpr ⟨hi, hb⟩))
    by_cases hn : Q < k (i+1)
    · exact mem_union_right _ (mem_image.mpr ⟨i+1, mem_filter.mpr
        ⟨mem_range.mpr (by omega), hn⟩, by simp⟩)
    have hki := hk i
    exact mem_union_left _ (mem_union_left _ (mem_union_right _ (mem_filter.mpr
      ⟨mem_range.mpr (by omega), by omega, by omega, by omega⟩)))
  have hh := (card_le_card h).trans (card_insert_le ..)
  have h₁ := card_union_le (O ∪ A ∪ B) (B.image (· - 1))
  have h₂ := card_union_le (O ∪ A) B
  have h₃ := card_union_le O A
  have h₄ : (B.image (· - 1)).card ≤ B.card := card_image_le
  rw [card_range] at hh
  change T ≤ O.card + A.card + 2*B.card + 1
  omega

/-- Charge each stationary step to the last index of its run, and to its
distance from that index. Only the trailing run need not finish in an exit. -/
private theorem stationary_le (k : ℕ → ℕ) (hk : ∀ i, 0 < k i) (T P : ℕ)
    (hr : ∀ i l : ℕ, i+l ≤ T → (∀ j : ℕ, i ≤ j → j < i+l → k j = 1) → l ≤ P) :
    ((range T).filter fun i => k i = 1).card ≤ ((exits k T).card + 1) * P := by
  classical
  let O := (range T).filter fun i => k i = 1
  have ex (i : ℕ) : ∃ j, T ≤ j ∨ (i ≤ j ∧ k j ≠ 1) := ⟨T, .inl le_rfl⟩
  let stop (i : ℕ) := Nat.find (ex i)
  have stop_le (i : ℕ) : stop i ≤ T := Nat.find_min' (ex i) (.inl le_rfl)
  have stop_spec (i : ℕ) : T ≤ stop i ∨ (i ≤ stop i ∧ k (stop i) ≠ 1) := Nat.find_spec (ex i)
  have to_stop {i} (hi : i ∈ O) : i < stop i := by
    obtain ⟨hiT, hi₁⟩ := mem_filter.mp hi
    have hi' := mem_range.mp hiT
    rcases stop_spec i with h | ⟨h,h'⟩
    · omega
    · exact lt_of_le_of_ne h (fun he => h' ((congrArg k he).symm.trans hi₁))
  have before {i j} (hij : i ≤ j) (hj : j < stop i) : k j = 1 := by
    by_contra h
    exact Nat.find_min (ex i) hj (.inr ⟨hij, h⟩)
  let f (i : ℕ) := (stop i - 1, stop i - 1 - i)
  have bound : O.card ≤ ((insert (T-1) (exits k T)) ×ˢ range P).card := by
    apply card_le_card_of_injOn f
    · intro i hi
      have hlt := to_stop hi
      have hle := stop_le i
      have hl := hr i (stop i - i) (by omega) (fun _ hij hj => before hij (by omega))
      refine mem_product.mpr ⟨?_, mem_range.mpr (show stop i - 1 - i < P by omega)⟩
      by_cases ht : stop i = T
      · exact mem_insert.mpr (.inl (by simp [f, ht]))
      · have hne : k (stop i) ≠ 1 := ((stop_spec i).resolve_left (by omega)).2
        have hpos := hk (stop i)
        apply mem_insert_of_mem
        change stop i - 1 ∈ (range (T-1)).filter _
        refine mem_filter.mpr ⟨mem_range.mpr (by omega), before (i := i) (by omega) (by omega), ?_⟩
        rw [show stop i - 1 + 1 = stop i by omega]
        omega
    · intro i hi j hj he
      have h₁ : stop i - 1 = stop j - 1 := congrArg Prod.fst he
      have h₂ : stop i - 1 - i = stop j - 1 - j := congrArg Prod.snd he
      have hli := to_stop hi
      have hlj := to_stop hj
      omega
  rw [card_product, card_range] at bound
  exact bound.trans (Nat.mul_le_mul_right _ (card_insert_le ..))

/-- Each exit missing the cutoff is followed by a distinct large step. -/
private theorem cover_exits (k : ℕ → ℕ) (T Q : ℕ) :
    (exits k T).card ≤ ((exits k T).filter fun i => k (i+1) ≤ Q).card +
      (largeSteps k T Q).card := by
  classical
  let B := largeSteps k T Q
  let E := (exits k T).filter fun i => k (i+1) ≤ Q
  have h : exits k T ⊆ E ∪ B.image (· - 1) := by
    intro i hi
    by_cases hc : k (i+1) ≤ Q
    · exact mem_union_left _ (mem_filter.mpr ⟨hi,hc⟩)
    have hiT : i < T-1 := mem_range.mp (mem_filter.mp hi).1
    exact mem_union_right _ (mem_image.mpr ⟨i+1, mem_filter.mpr
      ⟨mem_range.mpr (by omega), by omega⟩, by simp⟩)
  exact (card_le_card h).trans ((card_union_le ..).trans (Nat.add_le_add_left card_image_le _))

/-- The multipliers telescope in the outside cofactor. Any subset of large
steps pays its full threshold cost, even when the cofactor at time zero is not one. -/
private theorem large_cost {S} (w : Path S) (T Q : ℕ) :
    Q ^ (largeSteps w.k T Q).card ≤ w.n T := by
  have hb (t : ℕ) : (∏ i ∈ range t, w.k i) ≤ w.b t := by
    induction t with
    | zero => simpa using Nat.succ_le_of_lt (w.hb 0)
    | succ t ih => rw [prod_range_succ, w.hnext]; exact Nat.mul_le_mul_right _ ih
  calc
    _ = ∏ _i ∈ largeSteps w.k T Q, Q := by simp
    _ ≤ ∏ i ∈ largeSteps w.k T Q, w.k i := prod_le_prod fun i hi => (mem_filter.mp hi).2.le
    _ ≤ ∏ i ∈ range T, w.k i := prod_le_prod_of_subset_of_one_le (filter_subset ..)
      fun i _ _ => w.hk i
    _ ≤ w.b T := hb T
    _ ≤ w.n T := Nat.le_of_dvd (w.hn _) ⟨w.a _, w.hmul _⟩


private theorem step_le_square (n : ℕ) : step n ≤ n^2 := by
  have hs : n.properDivisors ⊆ range n := fun i hi => mem_range.mpr (Nat.mem_properDivisors.mp hi).2
  calc
    step n ≤ ∑ _i ∈ n.properDivisors, n := sum_le_sum fun _ hi => (Nat.mem_properDivisors.mp hi).2.le
    _ = n.properDivisors.card * n := by simp
    _ ≤ (range n).card * n := Nat.mul_le_mul_right _ (card_le_card hs)
    _ = _ := by rw [card_range, pow_two]

/-- At the first crossing of `R` even the new term is at most `R²`. -/
private theorem first_crossing {S} (w : Path S) {R : ℕ} (hR : w.n 0 < R) :
    ∃ T : ℕ, 0 < T ∧ R ≤ w.n T ∧ ∀ i ≤ T, w.n i ≤ R^2 := by
  classical
  have ex : ∃ i, R ≤ w.n i := by
    by_contra! h
    have hcard := card_le_card_of_injOn (s := range (R+1)) (t := range R) w.n
      (fun i _ => mem_range.mpr (h i)) w.hinj.injOn
    simp only [card_range] at hcard
    omega
  let T := Nat.find ex
  have reach : R ≤ w.n T := Nat.find_spec ex
  have start : 0 < T := Nat.pos_of_ne_zero (fun h => hR.not_ge (h ▸ reach))
  have low {i} (hi : i < T) : w.n i < R := lt_of_not_ge (Nat.find_min ex hi)
  refine ⟨T, start, reach, fun i hi => ?_⟩
  by_cases h : i < T
  · exact (low h).le.trans (Nat.le_self_pow (by decide : 2 ≠ 0) R)
  · have eq : i = T := by omega
    rw [eq]
    calc
      w.n T = w.n (T-1+1) := congrArg w.n (by omega)
      _ = step (w.n (T-1)) := w.horbit _
      _ ≤ (w.n (T-1)) ^ 2 := step_le_square _
      _ ≤ _ := Nat.pow_le_pow_left (low (by omega)).le _

/-- The crossing prefix is long, but only a small fraction of its multipliers
can exceed `(d+2)^10000`. For the latter statement we use the *actual* maximum,
bounded above by the growth estimate rather than just by the allowed height. -/
private theorem crossing_bounds {S} (w : Path S) (d : ℕ) (hd : 10 ≤ d) (h₀ : w.n 0 ≤ d) :
    ∃ T : ℕ, (∀ i ≤ T, w.n i ≤ peak d) ∧ bits d ≤ 400*T*(d+2) ∧
      100 * (largeSteps w.k T ((d+2)^10000)).card ≤ T := by
  let e := 2^(6*d-1)
  have he : bits d = e + e := by
    unfold bits
    conv_lhs => rw [show 6*d = 6*d-1+1 by omega, pow_succ]
    dsimp [e]; omega
  have hde : d ≤ e := le_trans (show d ≤ 6*d-1 by omega) (6*d-1).lt_two_pow_self.le
  obtain ⟨T,hT,hcross,hpre⟩ := first_crossing w (h₀.trans_lt (hde.trans_lt e.lt_two_pow_self))
  have hpeak : ∀ i ≤ T, w.n i ≤ peak d := by simpa only [peak, he, pow_add, pow_two] using hpre
  let M := (range (T+1)).sup w.n
  have hnM : w.n T ≤ M := le_sup (f := w.n) (mem_range_succ_iff.mpr le_rfl)
  have hMpos : 0 < (M : ℝ) := Nat.cast_pos.mpr ((w.hn T).trans_le hnM)
  have hMpeak : M ≤ peak d := Finset.sup_le fun i hi => hpeak i (mem_range_succ_iff.mp hi)
  have hl₂ : 1/2 ≤ log 2 := by
    convert one_sub_inv_le_log_of_pos (x := 2) (by norm_num) using 1; norm_num
  have hu₂ : log 2 ≤ 1 := by linarith [log_le_sub_one_of_pos (x := 2) (by norm_num)]
  have hlogM : log M ≤ (bits d : ℝ) := calc
    _ ≤ log (peak d) := log_le_log hMpos (Nat.cast_le.mpr hMpeak)
    _ = (bits d : ℝ)*log 2 := by simp [peak, log_pow]
    _ ≤ _ := mul_le_of_le_one_right (Nat.cast_nonneg _) hu₂
  have hb₀ : 10 ≤ bits d := (show 10 ≤ 2^4 by decide).trans (Nat.pow_le_pow_right (by decide) (by omega))
  have hg := log_prefix_max_le_of_height (u := w.n) (T := T) (H := bits d)
    (fun i _ => w.hn i) (fun i _ => w.horbit i) (by exact_mod_cast hb₀) hlogM
  let q := d+2
  let L := log (q : ℝ)
  have hq : (q : ℝ) = d+2 := by simp [q]
  have hL : 1/2 ≤ L := hl₂.trans (log_le_log (by norm_num) (by rw [hq]; linarith [Nat.cast_nonneg (α := ℝ) d]))
  have hLp : 0 < L := by linarith only [hL]
  have hll : log (log (bits d : ℝ)) ≤ 2*L := calc
    _ ≤ log ((q : ℝ)^2) := log_le_log (log_pos (by exact_mod_cast (by omega : 1 < bits d))) (by
      have hx : log (bits d : ℝ) = 6*(d:ℝ)*log 2 := by simp [bits, log_pow]
      rw [hx]
      calc
        _ ≤ 6*(d:ℝ) := mul_le_of_le_one_right (by positivity) hu₂
        _ ≤ _ := by rw [hq]; nlinarith only [sq_nonneg ((d:ℝ)-1)])
    _ = _ := by rw [log_pow]; norm_num [L]
  have hlog₀ : log (w.n 0) ≤ L := log_le_log (Nat.cast_pos.mpr (w.hn 0))
    (Nat.cast_le.mpr (show w.n 0 ≤ q by dsimp [q]; omega))
  have hT₁ : (1:ℝ) ≤ T := by exact_mod_cast Nat.succ_le_of_lt hT
  have hgrow : log M ≤ 100*(T:ℝ)*L := calc
    _ ≤ log (w.n 0) + 24*T*(1+log (log (bits d : ℝ))) := hg
    _ ≤ L + 24*(T:ℝ)*(4*L) := add_le_add hlog₀ (mul_le_mul_of_nonneg_left
      (by linarith only [hll, hL]) (by positivity))
    _ ≤ _ := by nlinarith only [le_mul_of_one_le_left hLp.le hT₁, hLp.le]
  have hlow : (e : ℝ)*log 2 ≤ log M := calc
    _ = log ((2^e : ℕ) : ℝ) := by simp [log_pow]
    _ ≤ _ := log_le_log (by positivity) (Nat.cast_le.mpr (hcross.trans hnM))
  have hbM : (bits d : ℝ) ≤ 4*log M := by
    rw [he, Nat.cast_add]
    linarith only [mul_le_mul_of_nonneg_left hl₂ (Nat.cast_nonneg e), hlow]
  have hLq : L ≤ q := by dsimp [L]; linarith [log_le_sub_one_of_pos (x := (q:ℝ)) (by rw [hq]; positivity)]
  have hlen : (bits d : ℝ) ≤ 400*T*q := calc
    _ ≤ 4*log M := hbM
    _ ≤ 4*(100*(T:ℝ)*L) := by linarith only [hgrow]
    _ = 400*(T:ℝ)*L := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hLq (by positivity)
  let B := (largeSteps w.k T (q^10000)).card
  have hc : (q^10000)^B ≤ M := (large_cost w T (q^10000)).trans hnM
  have hcost : (B:ℝ)*(10000*L) ≤ log M := by
    have hp : 0 < (q^10000)^B := by dsimp [q]; positivity
    simpa only [Nat.cast_pow, log_pow, Nat.cast_ofNat, L] using
      log_le_log (Nat.cast_pos.mpr hp) (Nat.cast_le (α := ℝ).mpr hc)
  have hB : (100*(B:ℝ))*L ≤ (T:ℝ)*L := by linarith only [hcost, hgrow]
  have hBnat : 100 * B ≤ T := by exact_mod_cast (mul_le_mul_iff_left₀ hLp).mp hB
  exact ⟨T, hpeak, by exact_mod_cast hlen, by simpa only [B, q] using hBnat⟩


/-- The exit multiplier may be doubly large, but the *product* of such
multipliers still fits in `peak d`. Even after allowing one run per such
multiplier these exits account for at most one eighth of the steps. -/
private theorem huge_budget {S} (w : Path S) {d T : ℕ} (C : ℕ) (hd : 3200 ≤ d)
    (hpeak : w.n T ≤ peak d) (hlen : bits d ≤ 400*T*(d+2)) :
    8*((d+2)^C * (largeSteps w.k T (2^((d+2)^(C+3)))).card) ≤ T := by
  let q := d+2
  let U := (largeSteps w.k T (2^(q^(C+3)))).card
  have hc : (2^(q^(C+3)))^U ≤ peak d := (large_cost w T _).trans hpeak
  have hbits : q^(C+3)*U ≤ bits d := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
    (by simpa only [pow_mul, peak] using hc)
  have hq : 3200 ≤ q^2 := (show 3200 ≤ q by dsimp [q]; omega).trans (Nat.le_self_pow (by decide) q)
  have h : 400*(8*(q^C*U))*q ≤ 400*T*q := calc
    _ = ((q^C*U)*3200)*q := by ring
    _ ≤ ((q^C*U)*q^2)*q := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hq)
    _ = q^(C+3)*U := by rw [pow_add]; ring
    _ ≤ bits d := hbits
    _ ≤ _ := hlen
  exact Nat.le_of_mul_le_mul_left (Nat.le_of_mul_le_mul_right h (by dsimp [q]; omega)) (by decide)

/-- Exponential domination only enters after the three count thresholds and
both polynomial exponents have been fixed. -/
private theorem choose_scale (s d₀ : ℕ) : ∃ d ≥ d₀, 6400*(d+2)^s < 2^d := by
  have ev := (tendsto_pow_const_div_const_pow_of_one_lt s (by norm_num : 1 < (2:ℝ))).eventually_lt_const
    (by norm_num : 0 < (1/25600 : ℝ))
  obtain ⟨m,hm⟩ := eventually_atTop.mp ev
  let d := max m d₀
  have h := hm (d+2) ((le_max_left m d₀).trans (Nat.le_add_right d 2))
  change ((d+2 : ℕ) : ℝ)^s / (2:ℝ)^(d+2) < 1/25600 at h
  rw [div_lt_div_iff₀ (by positivity) (by norm_num), pow_add] at h
  refine ⟨d, le_max_right .., ?_⟩
  have h' : 6400 * ((d+2 : ℕ) : ℝ)^s < (2:ℝ)^d := by linarith only [h]
  exact_mod_cast h'

private theorem fixed_budget {d s T : ℕ} (hsep : 6400*(d+2)^(s+1) < 2^d)
    (hlen : bits d ≤ 400*T*(d+2)) : 16*((d+2)^s * 2^(5*d)) < T := by
  apply Nat.lt_of_mul_lt_mul_left (a := 400)
  apply Nat.lt_of_mul_lt_mul_right (a := d+2)
  refine lt_of_lt_of_le ?_ hlen
  calc
    _ = (6400*(d+2)^(s+1))*2^(5*d) := by rw [pow_succ]; ring
    _ < 2^d * 2^(5*d) := Nat.mul_lt_mul_of_pos_right hsep (by positivity)
    _ = bits d := by rw [← pow_add, bits, show d+5*d = 6*d by omega]

/-- The three finite-prefix counts are incompatible with a positive injective
aliquot path having nondecreasing outside cofactor. -/
theorem no_path_of_counts {S : Finset ℕ} (w : Path S) (hs : SmallCount w) (hr : RunCount w)
    (he : ExitCount w) : False := by
  obtain ⟨C,dR,hR⟩ := hr
  obtain ⟨dS,hS⟩ := hs 10000
  obtain ⟨K,dE,hE⟩ := he (C+3)
  obtain ⟨d, hd, hsep⟩ := choose_scale (C+K+1) (3200 + w.n 0 + dS + dR + dE)
  obtain ⟨T,hpeak,hlen,hfew⟩ := crossing_bounds w d (by omega) (by omega)
  let q := d+2
  let P := q^C
  let B := (largeSteps w.k T (q^10000)).card
  let U := (largeSteps w.k T (2^(q^(C+3)))).card
  let X := q^(C+K) * 2^(5*d)
  have hU : 8*(P*U) ≤ T := huge_budget w C (by omega) (hpeak T le_rfl) hlen
  have hX : 16*X < T := fixed_budget hsep hlen
  have hcheap : (smallStarts w.k T (q^10000)).card ≤ X := calc
    _ ≤ 2^(3*d) := by simpa only [q] using hS d (by omega) T hpeak
    _ ≤ 2^(5*d) := Nat.pow_le_pow_right (by decide) (by omega)
    _ ≤ X := Nat.le_mul_of_pos_left _ (by dsimp [q]; positivity)
  have hq : 0 < q := by dsimp [q]; omega
  have hP : P ≤ X := (Nat.pow_le_pow_right hq (Nat.le_add_right C K)).trans
    (Nat.le_mul_of_pos_right _ (by positivity))
  have hX₀ : 0 < X := by dsimp [X]; positivity
  have hexit : (exits w.k T).card ≤ q^K*2^(5*d) + U :=
    (cover_exits w.k T (2^(q^(C+3)))).trans (Nat.add_le_add_right (hE d (by omega) T hpeak) _)
  have hone : ((range T).filter fun i => w.k i = 1).card ≤ X + P*U + P := calc
    _ ≤ ((exits w.k T).card + 1)*P := stationary_le w.k w.hk T P (hR d (by omega) T hpeak)
    _ ≤ (q^K*2^(5*d) + U + 1)*P := Nat.mul_le_mul_right _ (Nat.add_le_add_right hexit 1)
    _ = X + P*U + P := by dsimp [X, P]; rw [pow_add]; ring
  have hcover := cover_steps w.k w.hk T (q^10000)
  change T ≤ _ + _ + 2*B + 1 at hcover
  have hB : 100*B ≤ T := by simpa only [B, q] using hfew
  omega

end Aliquot.Loss
