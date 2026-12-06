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

**At most one omitted prime: proved in Lean.** [`Aliquot.retrospective_loss_density_one`](Aliquot/Loss/Retrospective.lean) gives at least `T/24` lost copies outside the omitted set for every sufficiently long prefix. The length threshold is chosen **before** the set, so the omitted prime may be the one that lost the most copies in that very prefix. [`lostCopies`](Aliquot/Loss/DensityData.lean) sums the exponents of the reduced step denominators, not indicators of prime disappearance.

The [one-prime run bound](Aliquot/Loss/DensitySingle.lean) is elementary. In a run changing only `p`, successive terms have shape `b*p^e`, `b*p^f` with a fixed `b` coprime to `p` and `e ≠ f`. Taking the `p`-exponent in `b*(p^e+p^f) = σ(b)*σ(p^e)` gives `min(e,f) = v_p(σ(b))`. The first and third edges in a three-edge run would therefore contain the same term, contradicting injectivity.

**Arbitrary `s`: reduction, not yet an unconditional Lean theorem.** [`Aliquot.retrospective_loss_density_of_uniform_run`](Aliquot/Loss/Retrospective.lean) proves the estimate with `c_s = 1/(8r)` if every `r`-step block changes a prime outside the omitted set. There is no additional counting or asymptotic premise. Lean [charges transient additions to removals](Aliquot/Loss/DensityLevels.lean), bounds [distinct cheap records uniformly over the omitted sets](Aliquot/Loss/DensityCheap.lean), and proves the [finite-prefix inequality](Aliquot/Loss/DensityPrefix.lean). [`Aliquot.retrospective_loss_density_of_uniform_units`](Aliquot/Loss/Retrospective.lean) goes one step further: its only premise besides `s` is the [uniform count for normalized rational unit solutions](Aliquot/Loss/UniformUnits.lean). This count is an explicit argument, **not** an axiom in the project. The [original proof](../research/PRIME-EXPONENT-LOSSES.md#3-losses-outside-the-most-frequently-losing-primes) obtains it from Amoroso–Viada, Theorem 6.2. `RunCount` in the elementary distinct-primes proof grows with the prefix height and cannot replace it.
