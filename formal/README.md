# Lean proofs for aliquot sequences

From the repository root, with [elan](https://lean-lang.org/install/) on `PATH`:

```sh
cd formal
lake exe cache get Mathlib.Algebra.BigOperators.Intervals Mathlib.Algebra.Ring.GeomSum \
  Mathlib.Algebra.MonoidAlgebra.Basic Mathlib.Algebra.MonoidAlgebra.MapDomain \
  Mathlib.NumberTheory.ArithmeticFunction.Misc Mathlib.Algebra.GCDMonoid.Finset \
  Mathlib.Order.Interval.Finset.Nat Mathlib.Data.Nat.GCD.Basic Mathlib.Data.Rat.Lemmas \
  Mathlib.LinearAlgebra.Matrix.Determinant.Basic Mathlib.NumberTheory.Chebyshev Mathlib.Tactic.Linarith Mathlib.Tactic.Positivity Mathlib.Tactic.Ring
lake build
lake env lean Check.lean
```

`lean-toolchain` selects Lean 4.36.0; `lake-manifest.json` locks mathlib and its dependencies. The cache is optional: it avoids recompiling the mathlib imports. `Check.lean` rejects transitive theorem dependencies on anything except `propext`, `Classical.choice`, and `Quot.sound` (in particular `sorryAx` is not allowed).

## Coverage of [#41](https://github.com/q5m-ai/aliquot/issues/41)

The [paper proof](../research/PRIME-EXPONENT-LOSSES.md) uses a published uniform unit-equation bound. **This project does not yet contain a Lean proof of the full orbit theorem.** It proves the following results with no number-theoretic axioms:

- [`exists_prime_exponent_drop`](Aliquot/DivisibleTail.lean) proves that on *every* positive nonrepeating orbit, after *every* cutoff some prime exponent decreases. This is a whole-orbit result, but it allows the same prime to witness every cutoff and does **not** give a linear loss count.

- [`cancel_common_factor`](Aliquot/Rigidity.lean) eliminates the common cofactor from two *actual* aliquot steps; `balanced_self_of_steps` recovers the cleared divisor-sum identity for the supported triple.
- [`vanishing_block`](Aliquot/TwoStepRecord.lean) preserves a zero sum when each monomial is tagged by its prime-exponent changes between two solutions with identical normalized monomial ratios. `tag_mul` makes this tagging compatible with products.
- [`determines_record`](Aliquot/TwoStepRecord.lean) proves that a pair of supported triples with this graded cancellation (`Balanced`) has the same two step ratios and the same **absolute** exponents at both ends of every prime change on the first step. [`shifts`](Aliquot/Rigidity.lean) is the Laurent coefficient argument. `Balanced` is an arithmetic condition on two solutions, **not** an assertion that every two triples satisfy it.

The [finite-height proof](../research/PRIME-LOSS-FINITE-HEIGHT.md) offers a route to the headline that does **not** require formalizing Amoroso–Viada. The following parts are checked:

- [`naiveHeight_exchange_le`](Aliquot/Loss/ExchangeHeight.lean): after normalizing the columns, Cramer's rule bounds the height of a basis-exchange coefficient by `d! * B^(d*(d+1))` from an entry bound `B`.
- [`log_prefix_max_le`](Aliquot/Loss/OrbitHeight.lean) proves the prefix growth estimate from the orbit law. Its arithmetic input is `σ(n)/n ≤ (1+log H)^24` for `0 < n ≤ exp H`, `H ≥ 10`.
- [`card_pow_sub_one_dvd_le`](Aliquot/Loss/PowerDivisors.lean): for `h ≥ 2`, `r ≥ 2` and `0 < Y ≤ 2^(A*h^6)`, at most `(2*A+1)*h^5` positive exponents `j ≤ h^6+1` satisfy `r^j-1 ∣ Y`.
- [`card_exits_le`](Aliquot/Loss/Exit.lean) applies this to a prefix with nondecreasing valuations outside `S`. At fixed abundancy and with a stationary step followed by an increase at the same outside prime `r`, it bounds the number of such indices by `(2*(S.card+4)+1)*h^5` when the prefix terms are at most `2^(h^6)`. This counts *all* such indices in the prefix, not just consecutive occurrences.

The Cramer bound is not the full finite-height class count: the valuation boxes, rank descent, and their application to cheap records and exit pairs must still be connected to the orbit contradiction. The positive lower density uniform in retrospectively chosen primes additionally needs a height-independent bound on runs. The original proof gets this from Amoroso–Viada, Theorem 6.2. Nothing here proves or disproves Catalan–Dickson.
