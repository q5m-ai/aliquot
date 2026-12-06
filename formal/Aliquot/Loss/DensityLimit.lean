module

public import Aliquot.Loss.DensityData
import Aliquot.Loss.WeightedLimit
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! # Density of lost copies outside retrospectively omitted primes

The least scale covering a prefix supplies both a growth bound on every term
and a term exceeding the previous peak. Together these absorb the cheap-record
bound into a small fraction of the prefix length, uniformly in the omitted set.
-/

namespace Aliquot.Loss

open Finset Real

/-- Choose one changing step in each complete block. Dividing its index by
`r` recovers the block number, so no step is counted twice. -/
private theorem blocks_le_outsideChanges {n : ℕ → ℕ} {T r : ℕ} {S : Finset ℕ} (hr : 0 < r)
    (run : ∀ i : ℕ, ∃ j, i ≤ j ∧ j < i+r ∧ outsidePart S (n j) ≠ outsidePart S (n (j+1))) :
    T/r ≤ (outsideChanges n T S).card := by
  choose f hlo hhi hc using fun b : ℕ => run (b*r)
  have hend (b : ℕ) : f b < (b+1)*r := by simpa [Nat.add_mul] using hhi b
  have recover (b : ℕ) : f b / r = b := Nat.div_eq_of_lt_le (hlo b) (hend b)
  rw [← card_range (T/r)]
  apply card_le_card_of_injOn f
  · intro b hb
    have hfull := (Nat.le_div_iff_mul_le hr).mp (Nat.succ_le_of_lt (mem_range.mp hb))
    exact mem_filter.mpr ⟨mem_range.mpr ((hend b).trans_le hfull), hc b⟩
  · intro a _ b _ hab
    exact (recover a).symm.trans ((congrArg (· / r) hab).trans (recover b))

/-- Sum the single-step logarithmic growth bound up to any index of the
covered prefix, not necessarily the last or largest term. -/
private theorem log_le_of_cover {n : ℕ → ℕ} (hstep : ∀ i, n (i+1) = step (n i))
    (hpos : ∀ i, 0 < n i) {d T : ℕ} (hd : 1 ≤ d) (hcover : ∀ i ≤ T, n i ≤ peak d)
    (i : ℕ) (hi : i ≤ T) : log (n i) ≤ log (n 0) + 48*(i : ℝ)*log ((d : ℝ)+2) := by
  induction i with
  | zero => simp
  | succ i ih =>
    have h := step_log_growth (hpos i) (hpos (i+1)) (hstep i) hd (hcover i (by omega))
    push_cast
    linarith only [ih (by omega), h]

/-- A uniform bound on runs, the cheap-record count at polynomial cutoff,
and the finite-prefix loss inequality give positive density in *copies*.
The length threshold is chosen before the set `S` of omitted primes. -/
public theorem loss_density_of_bounds (s r : ℕ) (hr : 0 < r) (run : UniformRun s r)
    {n : ℕ → ℕ} (hstep : ∀ i, n (i+1) = step (n i)) (hpos : ∀ i, 0 < n i)
    (hinj : Function.Injective n)
    (hcheap : ∀ A : ℕ, ∃ d₀, ∀ d ≥ d₀, ∀ T, (∀ i ≤ T, n i ≤ peak d) →
      ∀ S : Finset ℕ, S.card ≤ s → (∀ p ∈ S, Nat.Prime p) →
        cheapOutsideCount n T ((d+2)^A) S ≤ 2^(3*d))
    («prefix» : ∀ (T Q : ℕ) (S : Finset ℕ), 1 < Q →
      ((outsideChanges n T S).card : ℝ) ≤ 1 + 4*(lostCopies n T S : ℝ) +
        2*log (n T)/log Q + cheapOutsideCount n T Q S) :
    ∃ T₀ : ℕ, ∀ T ≥ T₀, ∀ S : Finset ℕ, S.card ≤ s → (∀ p ∈ S, Nat.Prime p) →
      (T : ℝ)/(8*r) ≤ lostCopies n T S := by
  -- A step costs at most 48 L, and eventually the seed at most L, where
  -- L = log (d+2). Taking A = 8*49*r makes log(n_i)/log Q ≤ T/(8r).
  let A := 392*r
  obtain ⟨d₀, hcount⟩ := hcheap A
  obtain ⟨k₀, herr⟩ := record_error 0 le_rfl A (show (0 : ℝ) < 1 by norm_num)
  refine ⟨peak (n 0 + d₀ + k₀) + 16*r, fun T hT => ?_⟩
  obtain ⟨k, hk, hcover, j, hj, hcross⟩ :=
    prefix_scale hinj (show peak (n 0 + d₀ + k₀) < T by omega)
  let d := k+1
  let L := log ((d : ℝ)+2)
  let Q := (d+2)^A
  let B := (T : ℝ)/(8*r)
  have hrR := Nat.cast_pos (α := ℝ).mpr hr
  have hQ : 1 < Q := Nat.one_lt_pow (by dsimp [A]; omega) (by dsimp [d]; omega)
  have hlQ : 0 < log Q := log_pos (by exact_mod_cast hQ)
  have hq : log Q = A * L := by simp [Q, L, log_pow]
  have hL : 0 ≤ L := log_nonneg (by dsimp [d]; push_cast; linarith)
  have hseed : log (n 0) ≤ L := log_le_log (Nat.cast_pos.mpr (hpos 0))
    (by exact_mod_cast (show n 0 ≤ d+2 by dsimp [d]; omega))
  have hbudget (i : ℕ) (hi : i ≤ T) : log (n i) ≤ B * log Q := calc
    _ ≤ log (n 0) + 48*i*L := log_le_of_cover hstep hpos (Nat.succ_pos k) hcover i hi
    _ ≤ L + 48*(T : ℝ)*L := by gcongr
    _ ≤ (49*T)*L := by
      have ht : (1 : ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T by omega)
      linarith only [le_mul_of_one_le_left hL ht]
    _ = _ := by rw [hq]; dsimp [B, A]; push_cast; field_simp [hrR.ne']; ring
  -- At this scale, even charging log Q for each of 2^(3d) records fits
  -- under the previous log peak, hence under the budget of the crossing term.
  have hrecords : (2 : ℝ)^(3*d) ≤ B := (mul_le_mul_iff_left₀ hlQ).mp <| calc
    _ = ((2 : ℝ)^(3*d) * A)*L := by rw [hq]; ring
    _ ≤ ((2 : ℝ)^(3*d) * A + 48)*L := by gcongr; linarith
    _ ≤ log (peak k) := by
      simpa [L, d, add_assoc, show (1 : ℝ) + 2 = 3 by norm_num] using herr k (by omega)
    _ ≤ log (n j) := log_le_log (by dsimp [peak]; positivity) (Nat.cast_le.mpr hcross.le)
    _ ≤ _ := hbudget j hj
  have hend : log (n T)/log Q ≤ B := (div_le_iff₀ hlQ).mpr (hbudget T le_rfl)
  have htwo : 2 ≤ B := (le_div_iff₀ (by positivity : 0 < 8*(r : ℝ))).mpr
    (by exact_mod_cast (show 2*(8*r) ≤ T by omega))
  have hround : 8*B ≤ ((T/r : ℕ) : ℝ) + 1 := calc
    _ = (T : ℝ)/r := by dsimp [B]; field_simp [hrR.ne']
    _ ≤ _ := by rw [div_le_iff₀ hrR, mul_comm]; exact_mod_cast (Nat.lt_mul_div_succ T hr).le
  intro S hs hprime
  have hc : (cheapOutsideCount n T Q S : ℝ) ≤ B := le_trans (by
    exact_mod_cast hcount d (by dsimp [d]; omega) T hcover S hs hprime) hrecords
  have hb : ((T/r : ℕ) : ℝ) ≤ (outsideChanges n T S).card := by
    exact_mod_cast blocks_le_outsideChanges hr (run n hstep hpos hinj S hs hprime)
  -- The floor and the unpaired last step cost at most 2 ≤ B together;
  -- the endpoint and the cheap records cost at most 2*B + B.
  change B ≤ (lostCopies n T S : ℝ)
  have hp := «prefix» T Q S hQ
  rw [mul_div_assoc] at hp
  linarith only [hround, hb, hp, hend, hc, htwo]

end Aliquot.Loss
