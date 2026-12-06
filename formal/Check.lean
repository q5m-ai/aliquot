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
      ``Aliquot.Loss.sigma_div_le_polylog, ``Aliquot.Loss.log_prefix_max_le] do
    let extra := (← collectAxioms decl).filter (!allowed.contains ·)
    unless extra.isEmpty do throwError "{decl} uses unapproved axioms: {extra}"
