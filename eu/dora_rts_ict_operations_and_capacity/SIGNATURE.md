# SIGNATURE — eu/dora_rts_ict_operations_and_capacity

Shape family: deontic.

The package layout is unchanged:

`kernel -> citations -> parameters -> dora_rts_ict_operations_and_capacity -> queries -> fixtures -> package facade`

The manifest is v2 and there are seven test modes. Every public predicate is total, and it is deterministic: exactly ONE solution per call, for every term, with no duplicate answers.

The idioms are:

- defeasible duties with cut-free guarded `once/1` defeaters;
- mutually exclusive guarded clauses with the verdict folded into the head (C17);
- open-textured judgements handed to the caller as tri-state keys.

There is no `!`, `->` or `*->`. No predicate returns a float, a string or a record.

## 1. Verdict STATUS atoms (replacing the placeholder `{ required, permitted, not_applicable }`)

### Final answers

| Answer | Kind | Query |
|---|---|---|
| `required(Duties)` | compound, arity 1 | `..._duties_required` |
| `complete` | atom | `..._duties_complete` |
| `incomplete` | atom | `..._duties_complete` |
| `none_outstanding` | atom | `..._duties_outstanding` |
| `outstanding(Duties)` | compound, arity 1 | `..._duties_outstanding` |
| `simplified_framework_entity` | atom | every query (gate true) |

### Status compounds

Every status compound has CITATIONS `[]`.

- `indeterminate([Key])`: exactly one bare key atom. The bare atom `indeterminate` is NEVER written.
- `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`: may optionally be followed by one unscored `provenance(Clause, Citations)`.
- `input_problems(Problems)`: `Problems` contains `duplicate_key(Key)`, `wrong_type(Key)` and `unknown_key(Key)`.

### Facade-only atoms

These are never mixed with the contract results:

- **Assess labels.** The labels are `labels(complete, unresolved, incomplete)`. `unresolved` is used instead of `indeterminate` to avoid the atom-shadowing trap.
- **Item statuses.** Checklist item statuses come from formalize_lib: `met`, `unmet(Reason)` and `unknown(Keys)`.
- **Compliance verdicts.** The compliance check returns compliance_lib `verdict/5` terms.

### Result constructors

These are exported and never called as queries:

`required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

The value atoms `true`, `false` and `unsure` are never pinned in `verdict_vocabulary` or `root_exports`.

## 2. Profile keys

PROFILE is `[attribute(Key, Value), ...]`. It is read ONLY through `profile_get/3`, by presence first and then by value. There are 27 keys, listed in `root_exports` and `input_contract` order. There are no numeric keys, no money and no dates.

| # | key | type | role |
|---|---|---|---|
| 1 | financial_entity_is_article_16_1_entity | fact: true/false | GATE |
| 2 | development_or_testing_performed_in_production_environment | fact: true/false | TRIGGER (PRODUCTION = true) |
| 3 | ict_operations_policies_and_procedures_developed_documented_and_implemented | judgement: true/false/unsure | duty 1 |
| 4 | ict_operations_policies_specify_operation_monitoring_control_and_restoration_of_ict_assets | judgement | duty 2 |
| 5 | ict_operations_policies_cover_secure_installation_to_deinstallation_of_ict_systems | judgement | duty 3 |
| 6 | ict_operations_policies_cover_management_of_information_assets_used_by_ict_assets | judgement | duty 4 |
| 7 | ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems | judgement | duty 5 |
| 8 | ict_operations_policies_cover_backup_and_restore_requirements | judgement | duty 6 |
| 9 | ict_operations_policies_cover_scheduling_requirements_considering_interdependencies | judgement | duty 7 |
| 10 | ict_operations_policies_cover_audit_trail_and_system_log_protocols | judgement | duty 8 |
| 11 | ict_operations_policies_cover_internal_audit_and_testing_minimising_disruption | judgement | duty 9 |
| 12 | ict_operations_policies_cover_separation_of_production_from_non_production_environments | judgement | duty 10 |
| 13 | ict_operations_policies_cover_development_and_testing_in_separated_environments | judgement | duty 11 |
| 14 | ict_operations_policies_cover_development_and_testing_in_production_environments | judgement | duty 12 |
| 15 | ict_operations_policies_cover_error_handling_procedures_and_protocols | judgement | duty 13 |
| 16 | ict_operations_policies_cover_support_and_escalation_contacts | judgement | duty 14 |
| 17 | ict_operations_policies_cover_restart_rollback_and_recovery_procedures | judgement | duty 15 |
| 18 | environment_separation_considers_all_components_of_the_environment | judgement | duty 16 |
| 19 | production_testing_instances_identified_reasoned_time_limited_and_approved | judgement | duty 17 |
| 20 | security_of_ict_systems_and_production_data_ensured_during_production_testing | judgement | duty 18 (only under PRODUCTION) |
| 21 | capacity_and_performance_management_procedures_developed_documented_and_implemented | judgement | duty 19 |
| 22 | capacity_procedures_identify_capacity_requirements_of_ict_systems | judgement | duty 20 |
| 23 | capacity_procedures_apply_resource_optimisation | judgement | duty 21 |
| 24 | capacity_monitoring_maintains_and_improves_availability_of_data_and_ict_systems | judgement | duty 22 |
| 25 | capacity_monitoring_maintains_and_improves_efficiency_of_ict_systems | judgement | duty 23 |
| 26 | capacity_monitoring_maintains_and_improves_prevention_of_ict_capacity_shortages | judgement | duty 24 |
| 27 | capacity_procedures_ensure_measures_for_long_procurement_or_resource_intensive_systems | judgement | duty 25 |

The typed `input_contract` uses two types:

- `judgement`: `one_of [boolean, unsure]`;
- `fact`: `boolean`, which means the atoms `true`/`false`, never a Python boolean.

An absent key is never an input problem.

## 3. Citation-key atoms (canonical lexicon, `_lexicon/citations.yaml`; never shortened)

### The four FIXED paragraph keys

- `eu_reg_2024_1774_art_8_1`
- `eu_reg_2024_1774_art_8_2`
- `eu_reg_2024_1774_art_9_1`
- `eu_reg_2024_1774_art_9_2`

### Article 8(2) point keys

- `eu_reg_2024_1774_art_8_2_a_i`, `eu_reg_2024_1774_art_8_2_a_ii`, `eu_reg_2024_1774_art_8_2_a_iii`
- `eu_reg_2024_1774_art_8_2_b_i`, `eu_reg_2024_1774_art_8_2_b_ii`, `eu_reg_2024_1774_art_8_2_b_iii`, `eu_reg_2024_1774_art_8_2_b_iv`, `eu_reg_2024_1774_art_8_2_b_v`, `eu_reg_2024_1774_art_8_2_b_vi`, `eu_reg_2024_1774_art_8_2_b_vii`
- `eu_reg_2024_1774_art_8_2_c_i`, `eu_reg_2024_1774_art_8_2_c_ii`, `eu_reg_2024_1774_art_8_2_c_iii`

### Article 9(1) point keys

- `eu_reg_2024_1774_art_9_1_a`, `eu_reg_2024_1774_art_9_1_b`
- `eu_reg_2024_1774_art_9_1_c_i`, `eu_reg_2024_1774_art_9_1_c_ii`, `eu_reg_2024_1774_art_9_1_c_iii`

### Gate key

- `eu_reg_2022_2554_art_16_1`

### Pinned for provenance only (never in a RESULT citation list)

- `eu_reg_2024_1774_art_28_1`

`citations.clausal` holds `citation_vocabulary` with exactly these atoms, each tied to its pinned unit id (for example `32024R1774#point_008.002_b_vii`). Every query citation is a `cite(Key)` term, and lists are set-like (each key written once).

## 4. Public predicates

### Contract queries (defined in the slice, re-exported by queries and the facade)

- `rts_ict_operations_and_capacity_duties_required(Profile, Result, Citations)`: steps R0, R-G1, R-G2, R1, R2.
  - Reads the gate and trigger only.
  - Result is `required(Duties)` in duty order: 24 duties, or 25 under PRODUCTION.
  - Otherwise the result is `simplified_framework_entity`, `indeterminate([Key])` or `input_problems/1`.
  - Cites the four FIXED keys. RTS Art 8(1), 8(2), 9(1), 9(2); DORA Art 16(1).
- `rts_ict_operations_and_capacity_duties_complete(Profile, Result, Citations)`: steps S0, S-G1, S-G2, S1 (a failing duty gives `incomplete`), S2 (absent key, per the behind test), S3 (unsure key, giving `needs_legal_review`), S4 (`complete`).
  - `complete` and `incomplete` cite the four FIXED keys. RTS Arts 8, 9; DORA Art 16(1).
- `rts_ict_operations_and_capacity_duties_outstanding(Profile, Result, Citations)`: steps M0, M-G1, M-G2, M1 (absent key, per the behind test), M2 (unsure key), M3.
  - Result is `none_outstanding` (FIXED keys) or `outstanding(Duties)`.
  - `outstanding(Duties)` cites each duty's own key, written once. RTS Arts 8, 9; DORA Art 16(1).
- `dora_rts_ict_operations_and_capacity_input_problems(Profile, Problems)`: THE INPUT CHECK. Exactly one solution. It never fails or raises. Problem order is:
  1. for each contract key in contract order, `duplicate_key` if the key repeats, else `wrong_type`;
  2. then `unknown_key` in first-occurrence order, with key identity by `==`.

  A non-attribute-list profile (unbound, partial, an unbound element, a non-`attribute/2` element) gives `[wrong_type(profile)]`. Typed `input_contract`.

### Scaffold facade (package facade module; names kept)

- `decide_dora_rts_ict_operations_and_capacity(Profile, dora_rts_ict_operations_and_capacity_verdict(Status, Citations))`: the headline compliance verdict. It wraps `rts_ict_operations_and_capacity_duties_complete/3` unchanged, so `Status` is that query's RESULT. One solution. RTS Arts 8, 9; DORA Art 16(1).
- `dora_rts_ict_operations_and_capacity_status(Profile, Status)`: projects `Status` from the decide verdict. One solution.
- `dora_rts_ict_operations_and_capacity_checklist(Profile, Assessment)`: the eligibility-style cited checklist, for query types #2 and #7.
  - Built with formalize_lib `assess(dora_rts_ict_operations_and_capacity, DutyIds, Profile, dora_rts_ict_operations_and_capacity_requirement, labels(complete, unresolved, incomplete), Assessment)`.
  - The requirement closure is called as `dora_rts_ict_operations_and_capacity_requirement(DutyAtom, Profile, Status, cite(CitationKey))`, with RequirementId first.
  - `DutyIds` are the duties that apply, or are open, after the gate and trigger. When the gate is true, the checklist is the single item `item(simplified_framework_entity, met, cite(eu_reg_2022_2554_art_16_1))`.
  - Every item, met ones included, carries `cite(...)`.
  - This is a justification surface only. The contract verdict is always the limbs.
- `dora_rts_ict_operations_and_capacity_what_if(Profile, Key, Value, Verdict)`: replaces `attribute(Key, _)` with `profile_set/3`, then calls the decide predicate. One solution.
- `dora_rts_ict_operations_and_capacity_compliance_check(Profile, Action, Verdict)`: query type #13. `Action` is `omit(DutyAtom)`: is a proposed omission of the duty allowed in the current state?
  - Input problems give `input_problems(Problems)`.
  - Gate true gives `simplified_framework_entity`.
  - A gate or trigger the answer needs, if absent, gives `indeterminate([Key])`.
  - Otherwise the verdict is compliance_lib `compliance_check(dora_rts_ict_operations_and_capacity_norm_applies, dora_rts_ict_operations_and_capacity_no_repair, deny_overrides_world, Entity, omit(DutyAtom), Profile, Verdict)`. Each applying duty is an obligation, `nm(DutyAtom, obligatory)`, so omitting it is forbidden. Omitting `security_during_production_testing` is permitted when PRODUCTION fails.
  - Cites the duty's citation key.
- Fixtures:
  - `dora_rts_ict_operations_and_capacity_fixture(Name, Profile)` gives the named profiles.
  - `dora_rts_ict_operations_and_capacity_fixture_expected(Name, Query, Result, Citations)` gives the expected results.

## 5. Planned reuse (manifest `uses:`)

### formalize_lib

Imports: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `profile_keys/2`, `check_tri/4`, `assess/6`, `eval_requirements/4`, `not_defeated/3`, `memberd/2`, `not_member/2`, `attribute/2`, `item/3`, `unmet/1`, `unknown/1`, `labels/3`, `assessment/3`.

- `check_tri/4` provides the met/unmet/unknown status of each duty key in the checklist. No C15 clone is written.
- `not_defeated/3` guards each duty against the gate defeater.

### Other modules

- **validate_props**, for the property test modes: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- **kit/compliance_lib**: `nm/2`, `compliance_check/7`, `verdict/5`, for the compliance check only.
- **kit/query_combinators**: `diff_checklists/3`, `changed_deltas/2`. Used by tests of the what-if facade, to show which checklist items a single edit flips.

### Not used

`kit/deadline_lib`, `library(datetime)`, `kit/rolling_window`, currency_vocab, vat_category, country. No dates, money, plans or places arise.

### Family backbone (`_common`)


## 6. Module sections

### 6.1 kernel.clausal (shared floor)

There is only one determination slice, so nothing domain-specific is shared. Kernel holds the domain-neutral floor:

- **Result constructor declarations** (section 1).
- **`kernel_attribute_list(Profile)`**: a proper list of `attribute/2` with no unbound element. It is guarded and cut-free.
- **`kernel_key_occurrences(Profile, Key, Count)`**: counts occurrences by `==` identity.
- **`kernel_first_occurrence_unknown_keys(Profile, ContractKeys, UnknownKeys)`**: lists unknown keys in first-occurrence order, deduplicated by `==`, including distinct unbound variables.
- **`kernel_inputs_relied_on(Profile, OrderedKeys, Pairs)`**: gives `Key-Value` pairs for the present keys, in `OrderedKeys` order, with values exactly as given.

### 6.2 citations.clausal

- `citation_vocabulary/1` holds the 20 RTS keys, the DORA key and `eu_reg_2024_1774_art_28_1`.
- `citation_unit(CitationKey, PinnedUnitId)` ties each key to its pinned unit.
- `fixed_citations([cite(eu_reg_2024_1774_art_8_1), cite(eu_reg_2024_1774_art_8_2), cite(eu_reg_2024_1774_art_9_1), cite(eu_reg_2024_1774_art_9_2)])`.

### 6.3 parameters.clausal

This order has no statutory figures: no threshold, no period and no money. The file declares no `constant_value` and states why. It keeps its module name, exports nothing domain-specific, and sits empty by design.

### 6.4 dora_rts_ict_operations_and_capacity.clausal — THE determination slice (self-contained)

#### Value facts it owns (the duty table)

- **Key order.** `contract_key(Position, Key, Type)` for the 27 keys, where `Type` is `fact` or `judgement`. This is the `root_exports` order.
- **Duty table.** `duty_row(Position, DutyAtom, ProfileKey, CitationKey, Conditions)` for the 25 duties, in DUTY ORDER.
  - `Conditions` is `[]` for 24 duties.
  - For `security_during_production_testing`, `Conditions` is `[condition(development_or_testing_performed_in_production_environment, true)]`.
  - The rows run from `duty_row(1, ict_operations_policies_and_procedures, ict_operations_policies_and_procedures_developed_documented_and_implemented, eu_reg_2024_1774_art_8_1, [])` to `duty_row(25, measures_for_long_procurement_or_resource_intensive_systems, capacity_procedures_ensure_measures_for_long_procurement_or_resource_intensive_systems, eu_reg_2024_1774_art_9_2, [])`.
  - The full table is section 2 above, read with NOTES S2.
- **Paragraph map.** `duty_paragraph(DutyAtom, ParagraphKey)` maps each duty to one of the four FIXED paragraph keys.
- **Referral citation.** `referral_citation(ProfileKey, CitationKey)` gives the 25 rows of THE LIMBS. It equals the duty's citation key.

#### Derived rules

All rules are cut-free, with guarded mutually exclusive clauses.

**Condition states.**

- `condition_holds(Profile, condition(Trigger, Value))`: the trigger is present with `Value`.
- `condition_fails(Profile, condition(Trigger, Value))`: the trigger is present with the other value.
- `condition_open(Profile, condition(Trigger, Value))`: the trigger is absent.

**Duty states.**

- `duty_applies(Profile, Duty)`: every condition holds.
- `duty_open(Profile, Duty)`: no condition fails.
- `duty_fails(Profile, Duty)`: the duty applies and its key is `false`.

**Gate defeater (defeasible).**

- `gate_defeats(Profile)` is `once(profile_get(Profile, financial_entity_is_article_16_1_entity, true))`.
- Every duty rule is guarded by `not_defeated(Duty, Profile, gate_defeater)`.


1. **T absent, K18 = false.** T decides alone and precedes every duty key, so name T.
2. **T absent, K18 absent or unsure.**
   - If any always-duty key is absent, name the first such key in key order.
   - Otherwise name T. Neither T nor K18 is behind the other; T comes first.
3. **T absent, K18 = true.** T cannot change the answer. Name the first absent always-duty key.
4. **T = true.** Name the first absent key among all 25 duty keys in key order. K18, at position 20, sits between keys 19 and 21.
5. **T = false.** Name the first absent always-duty key. K18 is ignored.

The remaining steps:

- **S3.** Name the first unsure key among the duties that apply.
  - With T absent, S3 is reachable only when K18 is `true`.
  - With T false, K18 is ignored.
- **S4.** `complete`.

**Step predicates for the outstanding query.**

1. **T absent, K18 not true.** T changes the list alone and precedes every duty key, so name T. K18 is behind T.
2. **T absent, K18 = true.** Name the first absent always-duty key.
3. **T = true.** Name the first absent key of the 25 duty keys.
4. **T = false.** Name the first absent always-duty key.

The remaining steps:

- **M2.** Name the first unsure key of an open duty.
- **M3.** `Outstanding` is the list of failing duties in duty order. Its citations are the duties' own keys, deduplicated.

**Step predicates for the required query.**

- **R1.** T absent gives `indeterminate([development_or_testing_performed_in_production_environment])`.
- **R2.** The duties that apply, with the FIXED citations.

**First-in-order selection.** Ordered selection over `contract_key/3` uses `once/1` inside a guarded clause, so each query yields exactly one solution.

**Checklist requirement.** `dora_rts_ict_operations_and_capacity_requirement(DutyAtom, Profile, Status, cite(CitationKey))` is built with `check_tri/4` on the duty's key.

#### Requirements list

There are 25 duties: 24 always apply, and 1 applies under PRODUCTION (see section 2).

#### Verdict atoms it produces

All of section 1.

#### Per-rule tests owned by the slice

Every positive test is paired with a negative over the same case. Answers are counted with `findall` and `length(..., 1)`. The tests cover:

- each duty's key false giving `incomplete`, and `outstanding([Duty])` with its own citation;
- the gate true giving `simplified_framework_entity` from all three queries;
- the gate absent named first, even with a false duty;
- trigger false and trigger true giving `required/1` lengths of 24 and 25;
- an unsure key giving `needs_legal_review`, with `Pairs` in key order covering every present key;
- input-check cases:
  - duplicate, including with equal values;
  - wrong type, including `unsure` on a fact key, a number, and an unbound value;
  - unknown keys, including a non-atom key, distinct unbound variables, and `7` versus `7.0`;
  - a non-list profile and a partial list;
- the citation set exactly as THE LIMBS fix it.

#### Predicates shared with another slice

None. This is the only slice. It uses only the kernel floor listed in 6.1.

### 6.5 queries.clausal

Re-exports the three contract queries and the input check from the slice. It adds no logic.

### 6.6 fixtures.clausal

Named profiles:

- `article_16_1_entity`;
- `gate_absent`;
- `all_performed_no_production_testing`, giving `complete` and `required` of 24;
- `all_performed_with_production_testing`, giving `complete` and `required` of 25;
- `one_duty_false_backup`, giving `incomplete` and `outstanding([backup_and_restore_requirements])`;
- `production_security_false_trigger_absent`, which names the trigger;
- `trigger_absent_always_key_absent`;
- `unsure_legacy_systems`, giving `needs_legal_review`;
- `malformed_profile`;
- `duplicate_and_unknown_keys`.

Each fixture has the expected `(Result, Citations)` for every query.

### 6.7 Package facade

The facade predicates of section 4 are thin wrappers that add no rule. Exports: the contract queries, the input check, the facade names and the result constructors.
