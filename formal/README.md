# Lean proofs for aliquot sequences

**[Issue #41](https://github.com/q5m-ai/aliquot/issues/41), distinct losing primes: proved in Lean.** On every positive, nonrepeating aliquot orbit, infinitely many different primes decrease in exponent, even if observations start after an arbitrary cutoff. Equivalently, a trajectory with only finitely many losing primes must terminate or have a periodic tail. This does not assert that any escaping orbit exists or settle Catalan–Dickson.

## Reproduce

From the repository root, with [elan](https://lean-lang.org/install/) on `PATH`:

```sh
cd formal
lake build
lake env lean Check.lean
```

`lean-toolchain` selects Lean 4.36.0; `lake-manifest.json` locks mathlib and its dependencies. For a cold checkout, the targeted `lake exe cache get` command in [Lean CI](../.github/workflows/lean.yml) avoids recompiling the mathlib imports. `Check.lean` rejects transitive dependencies outside `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` or number-theoretic axiom is allowed.

## Theorems

- [`Aliquot.exists_prime_exponent_drop_outside`](Aliquot/Loss/DistinctPrimes.lean): for **every** finite set `S` and **every** cutoff `N`, there are `i ≥ N` and a prime `p ∉ S` whose exponent at `u (i+1)` is smaller than at `u i`. The only hypotheses on `u` are the aliquot recurrence, positivity and injectivity.
- [`Aliquot.infinite_losing_primes`](Aliquot/Loss/DistinctPrimes.lean) states the result directly as `Set.Infinite`. [`Aliquot.terminates_or_cycles_of_finite_losing_primes`](Aliquot/Loss/DistinctPrimes.lean) gives either an actual zero or an explicitly periodic tail.
- [`Aliquot.weighted_loss_ge_lcm`](Aliquot/Loss/WeightedLimit.lean) proves the issue's weighted estimate for **all sufficiently large prefixes**: for each `ε > 0`, the sum of the logarithms of the reduced step denominators is at least `(1-ε)*log(lcm(n₀,…,n_T))`. It has no local counting hypothesis. See the [finite prefix inequality](Aliquot/Loss/WeightedPrefix.lean).
- The earlier [`exists_prime_exponent_drop`](Aliquot/DivisibleTail.lean) only gives infinitely many *steps*. That weaker statement does not imply either theorem above.

The formal proof follows the [finite-height argument](../research/PRIME-LOSS-FINITE-HEIGHT.md), not an assumed infinite-height unit-equation bound:

| Component | Lean declarations and sources |
|---|---|
| Nondegenerate unit count allowing moving coefficients | [`card_normalized_unit_solutions_le`](Aliquot/Loss/UnitCount.lean), using [`naiveHeight_exchange_le`](Aliquot/Loss/ExchangeHeight.lean) |
| Labelled minimal vanishing blocks, expansion and rigidity | [`exists_block_records`](Aliquot/Loss/BlockCount.lean), [Expansion](Aliquot/Loss/Expansion.lean), [TwoStepRecord](Aliquot/TwoStepRecord.lean), [Rigidity](Aliquot/Rigidity.lean) |
| Count of actual first-step records, including a moving exit multiplier | [`localCount`](Aliquot/Loss/LocalCount.lean) (a theorem, not an axiom) and [size estimates](Aliquot/Loss/Sizes.lean) |
| Prefix growth, sparse divisors, repeated exits | [`log_prefix_max_le`](Aliquot/Loss/OrbitHeight.lean), [`card_pow_sub_one_dvd_le`](Aliquot/Loss/PowerDivisors.lean), [`card_exits_le`](Aliquot/Loss/Exit.lean) |
| Monotone outside parts, small multipliers, stationary runs, final contradiction | [Parts](Aliquot/Loss/Parts.lean), [SmallStarts](Aliquot/Loss/SmallStarts.lean), [Stationary](Aliquot/Loss/Stationary.lean), [`no_path_of_counts`](Aliquot/Loss/Contradiction.lean) |

## Positive density after omitting primes ([#43](https://github.com/q5m-ai/aliquot/issues/43))

**Arbitrarily many omitted primes: proved in Lean.** [`Aliquot.retrospective_loss_density`](Aliquot/Loss/Retrospective.lean) proves that for every `s` there is a seed-independent `c > 0` such that every sufficiently long prefix of every positive injective orbit loses at least `c*T` prime copies outside **any** set of at most `s` primes. The cutoff comes before the choice of primes. [`Aliquot.retrospective_loss_density_liminf`](Aliquot/Loss/Retrospective.lean) takes the lower limit of the [minimum over sets of exactly `s` primes](Aliquot/Loss/DensityMinimum.lean). Both use the exponents of the reduced denominators (`Bᵢ = nᵢ/gcd(nᵢ,nᵢ₊₁)`), not indicators of disappearance. For `s ≤ 1`, [`Aliquot.retrospective_loss_density_one`](Aliquot/Loss/Retrospective.lean) gives the explicit bound `T/24`.

The [one-prime run bound](Aliquot/Loss/DensitySingle.lean) is elementary. In a run changing only `p`, successive terms have shape `b*p^e`, `b*p^f` with a fixed `b` coprime to `p` and `e ≠ f`. Taking the `p`-exponent in `b*(p^e+p^f) = σ(b)*σ(p^e)` gives `min(e,f) = v_p(σ(b))`. The first and third edges in a three-edge run would therefore contain the same term, contradicting injectivity.

For general `s`, the [occupied-scale proof](../research/RETROSPECTIVE-PRIME-LOSS.md) gives a [height-independent run bound](Aliquot/Loss/PureRun.lean). On one segment with fixed outside cofactor, the reduced recurrence bounds the [occupied scales of real sizes](Aliquot/Loss/PureSize.lean). A nonzero face in the [divisor product](Aliquot/Loss/PureRow.lean) bounds [redistributions between prime exponents](Aliquot/Loss/PureSpan.lean). [Rank descent on these scales](Aliquot/Loss/PurePack.lean) bounds the segment length solely in terms of `s`. This is stronger on one segment than `RunCount` in the distinct-primes proof, which also depends on height.

With `r(s)` such that every `r(s)` steps change something outside the omitted set, the density proof gives `c_s = 1/(8r(s))`. It [charges temporary additions to removals](Aliquot/Loss/DensityLevels.lean), bounds [distinct cheap records uniformly over omitted sets](Aliquot/Loss/DensityCheap.lean), and proves the [finite-prefix inequality](Aliquot/Loss/DensityPrefix.lean). There are no counting hypotheses in the result. A separate [conditional route](Aliquot/Loss/UniformUnits.lean) shows how the [original argument](../research/PRIME-EXPONENT-LOSSES.md#3-losses-outside-the-most-frequently-losing-primes) uses the uniform unit-equation count from Amoroso–Viada. The unconditional Lean proof neither assumes nor formalizes that full Diophantine theorem.
