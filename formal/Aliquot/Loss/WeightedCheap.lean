module

public import Aliquot.Loss.WeightedData
import Aliquot.Loss.Parts
import Aliquot.Loss.Sizes
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-! # Distinct cheap records on a positive orbit

The reduced numerator and denominator contain every prime that changes on a
step. For two consecutive steps, strip off the common cofactor outside their
joint support, and count the resulting first records, not their occurrences.
-/

public section

namespace Aliquot.Loss

open Finset
open scoped Classical

private def ratioProduct (x y : ℕ) := num x y * den x y

private theorem ratioProduct_pos {x y : ℕ} (hx : 0 < x) (hy : 0 < y) : 0 < ratioProduct x y :=
  Nat.mul_pos (Nat.div_gcd_pos_of_pos_right x hy) (Nat.div_gcd_pos_of_pos_left y hx)

/-- After cancellation of the gcd, a prime absent from both sides of the
reduced ratio had the same exponent at the two original endpoints. -/
private theorem unchanged {x y p : ℕ} (hx : 0 < x) (hy : 0 < y)
    (hp : p ∉ (ratioProduct x y).primeFactors) : x.factorization p = y.factorization p := by
  have h := (ratioProduct x y).factorization.notMem_support_iff.mp hp
  simp only [ratioProduct, num, den, Nat.factorization_mul (Nat.div_gcd_pos_of_pos_right x hy).ne'
    (Nat.div_gcd_pos_of_pos_left y hx).ne', Finsupp.add_apply,
    Nat.factorization_div (Nat.gcd_dvd_right x y), Nat.factorization_div (Nat.gcd_dvd_left x y),
    Nat.factorization_gcd hx.ne' hy.ne', Finsupp.coe_tsub, Pi.sub_apply, Finsupp.inf_apply] at h
  omega

private theorem equal_outside {P : Finset ℕ} {x y : ℕ} (hx : 0 < x) (hy : 0 < y)
    (hP : (ratioProduct x y).primeFactors ⊆ P) : part (· ∉ P) x = part (· ∉ P) y := by
  apply Nat.eq_of_factorization_eq (part_pos _ hx).ne' (part_pos _ hy).ne'
  intro p
  simp only [factorization_part]
  split
  · rename_i hp; exact unchanged hx hy fun h => hp (hP h)
  · rfl

/-- The actual outside cofactor serves in both step equations. Stripping it
preserves the ratio, and preserves both absolute exponents at every change. -/
private theorem sample_of_pair {P : Finset ℕ} {d x y z : ℕ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (s₁ : step x = y) (s₂ : step y = z) (hxH : x ≤ peak d) (hyH : y ≤ peak d) (hzH : z ≤ peak d)
    (h₁ : (ratioProduct x y).primeFactors ⊆ P) (h₂ : (ratioProduct y z).primeFactors ⊆ P) :
    ∃ a : Sample P 0 d, firstRecord a.x a.y a.v = firstRecord x y 1 := by
  let f := part (· ∈ P)
  let g := part (· ∉ P)
  have hm {w : ℕ} (hw : 0 < w) : g w * f w = w := parts_mul (· ∈ P) hw
  have le {w : ℕ} (hw : 0 < w) : f w ≤ w := Nat.le_of_dvd hw (part_dvd _ _)
  have e₁ : g x = g y := equal_outside hx hy h₁
  have e₂ : g y = g z := equal_outside hy hz h₂
  have hmy : g x * f y = y := e₁ ▸ hm hy
  have hmz : g x * f z = z := (e₁.trans e₂) ▸ hm hz
  refine ⟨{g := g x, x := f x, y := f y, z := f z, v := 1,
           hg := part_pos _ hx, hx := part_supported P hx, hy := part_supported P hy,
           hz := part_supported P hz, hv := by decide, hvH := by decide,
           hxH := (le hx).trans hxH, hyH := (le hy).trans hyH, hzH := (le hz).trans hzH,
           hcx := parts_coprime P hx, hcy := e₁ ▸ parts_coprime P hy,
           h₁ := by rw [hm hx, s₁, hmy], h₂ := by rw [hmy, s₂, one_mul, hmz]}, ?_⟩
  change firstRecord (f x) (f y) 1 = firstRecord x y 1
  refine Prod.ext rfl (Prod.ext ?_ ?_)
  · change (f y : ℚ) / f x = (y : ℚ) / x
    have hg : (g x : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (part_pos _ hx).ne'
    rw [← mul_div_mul_left (f y : ℚ) (f x : ℚ) hg, ← Nat.cast_mul, ← Nat.cast_mul, hmy, hm hx]
  · funext p
    by_cases hp : p ∈ P
    · simp [firstRecord, changes, f, factorization_part, hp]
    · simp [firstRecord, changes, f, factorization_part, hp, unchanged hx hy (fun h => hp (h₁ h))]

private theorem card_records_on_pair {n : ℕ → ℕ} (hloc : LocalCount) (hpos : ∀ i, 0 < n i)
    (hstep : ∀ i, n (i+1) = step (n i)) {I : Finset ℕ} {u v d : ℕ}
    (hpair : ∀ i ∈ I, ratioProduct (n i) (n (i+1)) = u ∧ ratioProduct (n (i+1)) (n (i+2)) = v)
    (hH : ∀ i ∈ I, n i ≤ peak d ∧ n (i+1) ≤ peak d ∧ n (i+2) ≤ peak d) :
    (I.image fun i => firstRecord (n i) (n (i+1)) 1).card ≤ recordBound (pairSupport ∅ u v).card 0 d := by
  let P := pairSupport ∅ u v
  have hu : u.primeFactors ⊆ P := subset_union_right.trans subset_union_left
  have hv : v.primeFactors ⊆ P := subset_union_right
  have hP (p : ℕ) (hp : p ∈ P) : p.Prime := by
    simp only [P, pairSupport, empty_union, mem_union] at hp
    exact hp.elim Nat.prime_of_mem_primeFactors Nat.prime_of_mem_primeFactors
  have hex (i : I) := sample_of_pair (hpos i) (hpos (i+1)) (hpos (i+2)) (hstep i).symm (hstep (i+1)).symm
    (hH i i.2).1 (hH i i.2).2.1 (hH i i.2).2.2 ((hpair i i.2).1 ▸ hu) ((hpair i i.2).2 ▸ hv)
  choose a ha using hex
  apply le_trans (card_le_card ?_) (hloc P 0 d hP (I.attach.image a))
  intro r hr
  obtain ⟨i, hi, rfl⟩ := mem_image.mp hr
  let j : I := ⟨i, hi⟩
  exact mem_image.mpr ⟨a j, mem_image_of_mem _ (mem_attach I j), ha j⟩

/-- At polynomial cutoff, the distinct first records of cheap two-step starts
fit in `3*d` bits. No injectivity or monotonicity of the orbit is required. -/
theorem cheapRecordCount_le {n : ℕ → ℕ} (hloc : LocalCount) (hpos : ∀ i, 0 < n i)
    (hstep : ∀ i, n (i+1) = step (n i)) (A : ℕ) : ∃ d₀, ∀ d ≥ d₀, ∀ T,
    (∀ i ≤ T, n i ≤ peak d) → cheapRecordCount n T ((d+2)^A) ≤ 2^(3*d) := by
  obtain ⟨d₀, hsize⟩ := recordBound_cheap ∅ (2*A)
  refine ⟨d₀, ?_⟩
  intro d hd T hT
  let Q := (d+2)^A
  let N := (d+2)^(2*A)
  let M := (N+1)^2
  let B := 2^(3*d)
  have hN : Q * Q = N := by simp only [N, Q, two_mul, pow_add]
  let J := cheapEdges n T Q
  let key (i : ℕ) := (ratioProduct (n i) (n (i+1)), ratioProduct (n (i+1)) (n (i+2)))
  let keys := J.image key
  let recAt (i : ℕ) := firstRecord (n i) (n (i+1)) 1
  let F (k : ℕ × ℕ) := J.filter fun i => key i = k
  let R (k : ℕ × ℕ) := (F k).image recAt
  have facts {i : ℕ} (hi : i ∈ J) : i+2 ≤ T ∧ (key i).1 ≤ N ∧ (key i).2 ≤ N := by
    obtain ⟨hi, hn₁, hd₁, hn₂, hd₂⟩ := mem_filter.mp hi
    have ht := mem_range.mp hi
    exact ⟨by omega, (Nat.mul_le_mul hn₁ hd₁).trans_eq hN, (Nat.mul_le_mul hn₂ hd₂).trans_eq hN⟩
  have hkeys : keys.card ≤ M := by
    let U := range (N+1) ×ˢ range (N+1)
    have hsub : keys ⊆ U := by
      intro k hk
      obtain ⟨i, hi, rfl⟩ := mem_image.mp hk
      exact mem_product.mpr ⟨mem_range_succ_iff.mpr (facts hi).2.1, mem_range_succ_iff.mpr (facts hi).2.2⟩
    exact (card_le_card hsub).trans_eq (by simp [U, M, sq])
  have cover : J.image recAt ⊆ keys.biUnion R := by
    intro r hr
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hr
    exact mem_biUnion.mpr ⟨key i, mem_image_of_mem _ hi,
      mem_image_of_mem recAt (show i ∈ F (key i) from mem_filter.mpr ⟨hi, rfl⟩)⟩
  have bound (k : ℕ × ℕ) (hk : k ∈ keys) : (R k).card ≤ B/M := by
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hk
    have hrec : (R (key i)).card ≤ recordBound (pairSupport ∅ (key i).1 (key i).2).card 0 d := by
      apply card_records_on_pair hloc hpos hstep
      · intro j hj; exact Prod.ext_iff.mp (mem_filter.mp hj).2
      · intro j hj
        have ht := (facts (mem_filter.mp hj).1).1
        exact ⟨hT j (by omega), hT (j+1) (by omega), hT (j+2) ht⟩
    have hs := hsize d hd (key i).1 (key i).2 (ratioProduct_pos (hpos _) (hpos _))
      (ratioProduct_pos (hpos _) (hpos _)) (facts hi).2.1 (facts hi).2.2
    rw [Nat.le_div_iff_mul_le (Nat.pow_pos (Nat.succ_pos N)), Nat.mul_comm]
    exact (Nat.mul_le_mul_left M hrec).trans hs
  calc
    cheapRecordCount n T Q ≤ (keys.biUnion R).card := card_le_card cover
    _ ≤ keys.card * (B/M) := card_biUnion_le_card_mul keys R _ bound
    _ ≤ M * (B/M) := Nat.mul_le_mul_right _ hkeys
    _ ≤ B := Nat.mul_div_le ..

end Aliquot.Loss
