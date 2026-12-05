# Lean proofs for aliquot sequences

From the repository root, with [elan](https://lean-lang.org/install/) on `PATH`:

```sh
cd formal
lake exe cache get Mathlib.Algebra.BigOperators.Intervals Mathlib.Algebra.Ring.GeomSum \
  Mathlib.Algebra.MonoidAlgebra.Basic Mathlib.Algebra.MonoidAlgebra.MapDomain \
  Mathlib.NumberTheory.ArithmeticFunction.Misc Mathlib.Tactic.Linarith Mathlib.Tactic.Positivity Mathlib.Tactic.Ring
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

The open formalization work is to bound the **number** of vanishing classes using Amoroso–Viada, Theorem 6.2 (or a sufficient alternative), apply that bound for growing supports, and formalize the orbit-prefix counts and limits. Finiteness separately for each fixed support does not give the estimate used there. Nothing here proves or disproves Catalan–Dickson.
