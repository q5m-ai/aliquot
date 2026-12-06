import Aliquot
import Lean.Util.CollectAxioms

-- Audit the transitive dependencies of the mathematical results, not just the text of the files.
open Lean in
run_cmd do
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  for decl in [``Aliquot.exists_prime_exponent_drop, ``Aliquot.cancel_common_factor,
      ``Aliquot.Record.balanced_self_of_steps,
      ``Aliquot.Record.vanishing_block, ``Aliquot.Record.tag_mul, ``Aliquot.Record.determines_record,
      ``Aliquot.Loss.naiveHeight_coeff_le, ``Aliquot.Loss.naiveHeight_exchange_le,
      ``Aliquot.Loss.card_pow_sub_one_dvd_le, ``Aliquot.Loss.card_exits_le,
      ``Aliquot.Loss.sigma_div_le_polylog, ``Aliquot.Loss.log_prefix_max_le,
      ``Aliquot.Loss.card_normalized_unit_solutions_le, ``Aliquot.Loss.exists_block_records,
      ``Aliquot.Loss.Expansion.sum_eq_zero_of_steps, ``Aliquot.Loss.Expansion.balanced_of_fixed_exit,
      ``Aliquot.Loss.Expansion.determines_record_of_same_ratios, ``Aliquot.Loss.localCount,
      ``Aliquot.exists_prime_exponent_drop_outside, ``Aliquot.infinite_losing_primes,
      ``Aliquot.terminates_or_cycles_of_finite_losing_primes, ``Aliquot.weighted_loss_ge_lcm,
      ``Aliquot.Loss.uniformRun_one, ``Aliquot.retrospective_loss_density_of_uniform_run,
      ``Aliquot.retrospective_loss_density_one, ``Aliquot.retrospective_loss_density_of_uniform_units,
      ``Aliquot.Loss.pure_segment_length_bounded, ``Aliquot.Loss.exists_uniformRun,
      ``Aliquot.retrospective_loss_density, ``Aliquot.retrospective_loss_density_liminf] do
    let extra := (← collectAxioms decl).filter (!allowed.contains ·)
    unless extra.isEmpty do throwError "{decl} uses unapproved axioms: {extra}"
