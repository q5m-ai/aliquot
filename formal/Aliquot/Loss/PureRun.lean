module

public import Aliquot.Loss.PureOrbit
import Aliquot.Loss.PurePack
import Aliquot.Loss.PurePivot
import Aliquot.Loss.PureRank
import Aliquot.Loss.PureSize
import Aliquot.Loss.PureSpan

/-! # Height-independent length bound for a run on fixed support

Only scales occupied by this single segment are counted. The size recurrence
bounds real-size scales, the divisor product bounds hidden prime-exponent
scales, and an exchange gap forces rank to drop inside each small box.
-/

public section

namespace Aliquot.Loss

open Aliquot.Loss.Pure

/-- Uniform in the prime values, the fixed rational coefficient, and the
initial exponents (no upper height bound on the terms). -/
theorem pure_segment_length_bounded (s : ℕ) :
    ∃ R : ℕ, ∀ {P N}, Segment P N → P.card ≤ s → N ≤ R :=
  segmentBound_of_covers s (distCover_of_span s (sizeCover s) (spanControl s)) (rankGap s)

/-- Every `r(s)`-step interval of a positive injective orbit changes the
outside part, for any choice of at most `s` omitted primes. -/
theorem exists_uniformRun (s : ℕ) : ∃ r > 0, UniformRun s r := by
  obtain ⟨R, bound⟩ := pure_segment_length_bounded s
  exact ⟨R+1, Nat.succ_pos _, uniformRun_of_segmentBound s R bound⟩

end Aliquot.Loss
