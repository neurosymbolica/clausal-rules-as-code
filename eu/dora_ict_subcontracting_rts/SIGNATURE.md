# SIGNATURE — eu/dora_ict_subcontracting_rts

## Public query surface

The scored contract is three queries plus the input check. Each takes only `PROFILE` and yields EXACTLY ONE solution.

```
ict_subcontracting_duties_required(PROFILE, RESULT, CITATIONS)
ict_subcontracting_duties_complete(PROFILE, RESULT, CITATIONS)
ict_subcontracting_duties_outstanding(PROFILE, RESULT, CITATIONS)
dora_ict_subcontracting_rts_input_problems(PROFILE, PROBLEMS)
```

The facade keeps the scaffold names:

- `decide_dora_ict_subcontracting_rts(PROFILE, dora_ict_subcontracting_rts_verdict(STATUS, CITATIONS))`
- `dora_ict_subcontracting_rts_status(PROFILE, STATUS)`
- `dora_ict_subcontracting_rts_checklist(PROFILE, CHECKLIST)`
- `dora_ict_subcontracting_rts_what_if(PROFILE, KEY, VALUE, RESULT)`
- the fixtures

It adds the eligibility (query type #2) and compliance-check (query type #13) projections.

The facade's STATUS is the RESULT of `ict_subcontracting_duties_complete`, and its CITATIONS are that query's CITATIONS.

There are no statutory figures, numeric keys or dates. `parameters.clausal` declares no `constant_value`. Nothing is imported from another domain; the scope key's meaning is shared with `dora-ict-third-party-contract-provisions` by convention only.

Totality and determinism hold for every term passed as PROFILE: every public predicate is total and deterministic. This is achieved by mutually exclusive clause heads plus guarded `once/1`, with no cut, no `->` and no `*->`. The input check never fails or raises.

## Verdict STATUS atoms (replace placeholder `required/permitted/not_applicable`)

### Final RESULTs

| Query | Final RESULTs |
|---|---|
| `ict_subcontracting_duties_required` | `required(DUTIES)`, `no_critical_or_important_function_supported` |
| `ict_subcontracting_duties_complete` (and facade STATUS) | `complete`, `incomplete`, `no_critical_or_important_function_supported` |
| `ict_subcontracting_duties_outstanding` | `none_outstanding`, `outstanding(DUTIES)`, `no_critical_or_important_function_supported` |

### Status compounds

These are never final, and their CITATIONS are always `[]`.

- `indeterminate([KEY])` — exactly one bare key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])` — CONTEXT may carry one optional unscored `provenance(CLAUSE, CITATIONS)` after `inputs_relied_on`.
- `input_problems(PROBLEMS)` — PROBLEMS is built from `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)`.

### Facade projections

| Predicate | Verdicts |
|---|---|
| Eligibility | `eligible`, `ineligible`, `indeterminate` |
| Compliance check | `permitted`, `prohibited`, plus the status compounds above |
| Checklist item statuses | `met`, `unmet(duty_not_performed)`, `unknown([KEY])`, `inapplicable`, `referred(open_textured(KEY, CITE))` |

### Duty atoms (result atoms only; never profile keys), in DUTY ORDER

`size_risk_profile_and_complexity_taken_into_account`, `group_consistency_of_subcontracting_conditions`, `decision_on_permission_to_subcontract`, `provider_due_diligence_on_subcontractors`, `provider_identification_of_subcontractors`, `subcontracts_enabling_entity_compliance`, `subcontractor_access_and_inspection_rights`, `provider_ability_to_monitor_subcontractor_risks`, `entity_ability_to_monitor_subcontracted_service_risks`, `impact_of_subcontractor_failure`, `subcontractor_location_risks`, `ict_concentration_risks`, `obstacles_to_audit_inspection_and_access`, `periodic_risk_assessment`, `eligible_services_and_conditions_identified`, `provider_responsibility_for_subcontracted_services`, `provider_monitoring_of_subcontracted_services`, `provider_monitoring_and_reporting_obligations`, `provider_assessment_of_subcontractor_location_risks`, `location_of_subcontractor_data`, `subcontractor_monitoring_and_reporting_obligations`, `continuity_throughout_subcontracting_chain`, `subcontractor_contingency_plans_and_service_levels`, `subcontractor_security_standards`, `subcontractor_access_inspection_and_audit_rights`, `notification_of_material_subcontracting_changes`, `termination_right_of_financial_entity`, `timely_implementation_of_contract_changes`, `documented_implementation_timeline`, `information_on_intended_material_changes`, `notice_period_for_material_changes`, `provider_informed_of_excess_over_risk_tolerance`, `objection_and_request_for_modifications`.

The atoms `true` and `false` are NEVER pinned in `verdict_vocabulary` or `root_exports`.

## Profile keys (39; root_exports and input_contract order)

- PROFILE is `[attribute(KEY, VALUE), ...]`, read only through `profile_get/3`, by presence first and then by value.
- There are no numeric keys and no date keys. No `_eur_cents` or `date(Y, M, D)` keys are needed.
- Type `judgement` = one of the atoms `true`, `false`, `unsure`.
- Type `fact` = one of the atoms `true`, `false`. `unsure` is `wrong_type` for a fact.

| # | Key | Type |
|---|---|---|
| 1 | supports_critical_or_important_function | judgement (SCOPE) |
| 2 | financial_entity_is_responsible_parent_undertaking | fact (trigger) |
| 3 | subcontracting_of_critical_or_important_function_services_permitted | fact (trigger) |
| 4 | provider_subcontracts_critical_or_important_function_services | fact (trigger) |
| 5 | contract_changes_needed_to_comply_with_subcontracting_standards | fact (trigger) |
| 6 | financial_entity_considers_material_changes_exceed_risk_tolerance | fact (trigger) |
| 7 | financial_entity_takes_into_account_size_risk_profile_and_complexity | judgement |
| 8 | parent_ensures_subcontracting_conditions_implemented_consistently_across_group | judgement |
| 9 | permission_to_subcontract_decided_before_entering_into_arrangement | judgement |
| 10 | assessed_provider_due_diligence_selects_and_assesses_subcontractors | judgement |
| 11 | assessed_provider_identifies_and_informs_on_all_subcontractors | judgement |
| 12 | assessed_provider_subcontracts_enable_entity_compliance | judgement |
| 13 | assessed_subcontractor_grants_same_access_and_inspection_rights | judgement |
| 14 | assessed_provider_able_to_monitor_ict_risks_of_subcontractors | judgement |
| 15 | assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service | judgement |
| 16 | assessed_impact_of_possible_subcontractor_failure | judgement |
| 17 | assessed_risks_of_location_of_potential_subcontractors | judgement |
| 18 | assessed_ict_concentration_risks_at_entity_level | judgement |
| 19 | assessed_obstacles_to_audit_inspection_and_access_rights | judgement |
| 20 | risk_assessment_of_points_f_to_j_periodically_carried_out | judgement |
| 21 | contract_identifies_services_eligible_for_subcontracting_and_conditions | judgement |
| 22 | contract_specifies_provider_responsible_for_subcontracted_services | judgement |
| 23 | contract_specifies_provider_monitors_all_subcontracted_services | judgement |
| 24 | contract_specifies_provider_monitoring_and_reporting_obligations | judgement |
| 25 | contract_specifies_provider_assesses_subcontractor_location_risks | judgement |
| 26 | contract_specifies_location_of_data_processed_or_stored_by_subcontractor | judgement |
| 27 | contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations | judgement |
| 28 | contract_specifies_provider_ensures_continuity_throughout_chain | judgement |
| 29 | contract_specifies_subcontracts_contain_contingency_plans_and_service_levels | judgement |
| 30 | contract_specifies_subcontracts_specify_ict_security_standards | judgement |
| 31 | contract_specifies_subcontractor_grants_access_inspection_and_audit_rights | judgement |
| 32 | contract_specifies_provider_notifies_material_subcontracting_changes | judgement |
| 33 | contract_specifies_financial_entity_right_to_terminate | judgement |
| 34 | contract_changes_implemented_in_timely_manner | judgement |
| 35 | planned_implementation_timeline_documented | judgement |
| 36 | contract_provides_information_on_intended_material_changes_well_in_time | judgement |
| 37 | contract_contains_reasonable_notice_period_to_approve_or_object | judgement |
| 38 | provider_informed_that_changes_exceed_risk_tolerance | judgement |
| 39 | changes_objected_to_and_modifications_requested | judgement |

## Citation-key atoms (canonical `_lexicon/citations.yaml` scheme; never shortened)

### DORA

- `eu_reg_2022_2554_art_30_5` — DORA Art 30(5), unit 32022R2554#parag_030.005. This is the scope key's referral citation and the citation of the scope-false answer.

### RTS paragraph keys (the FIXED nine)

| Key | Unit |
|---|---|
| `eu_reg_2025_532_art_1` | #art_001 |
| `eu_reg_2025_532_art_2` | #art_002 |
| `eu_reg_2025_532_art_3_1` | #parag_003.001 |
| `eu_reg_2025_532_art_3_2` | #parag_003.002 |
| `eu_reg_2025_532_art_4_1` | #parag_004.001 |
| `eu_reg_2025_532_art_4_2` | #parag_004.002 |
| `eu_reg_2025_532_art_5_1` | #parag_005.001 |
| `eu_reg_2025_532_art_5_2` | #parag_005.002 |
| `eu_reg_2025_532_art_5_4` | #parag_005.004 |

### RTS point keys

- `eu_reg_2025_532_art_3_1_a` … `eu_reg_2025_532_art_3_1_j` (ten keys). Units #point_003.001_a … #point_003.001_j.
- `eu_reg_2025_532_art_4_1_a` … `eu_reg_2025_532_art_4_1_l` (twelve keys). Units #point_004.001_a … #point_004.001_l.
- `eu_reg_2025_532_art_5_4_a` and `eu_reg_2025_532_art_5_4_b`. Units #point_005.004_a and #point_005.004_b.

That makes 34 citation atoms in total. Each is declared once in `citations.clausal` with its instrument, unit id and a one-line gloss.

## Public predicates

- `ict_subcontracting_duties_required(Profile, Result, Citations)`: which duties apply. Steps R0, R-G1 to R-G3, R1, R2. Cites the paragraph of each listed duty, or `eu_reg_2022_2554_art_30_5` when the scope is false.
- `ict_subcontracting_duties_complete(Profile, Result, Citations)`: whether all applying duties are performed. Steps S0, S-G1 to S-G3, S1 to S4. Final answers cite THE FIXED CITATIONS (RTS Arts 1, 2, 3(1), 3(2), 4(1), 4(2), 5(1), 5(2), 5(4)).
- `ict_subcontracting_duties_outstanding(Profile, Result, Citations)`: which applying duties are not performed. Steps M0, M-G1 to M-G3, M1 to M3. `none_outstanding` cites the FIXED CITATIONS; `outstanding(Duties)` cites every citation of each listed duty.
- `dora_ict_subcontracting_rts_input_problems(Profile, Problems)`: the typed input check (INTERFACE - THE INPUT CHECK). Exactly one solution; never fails or raises.
- `decide_dora_ict_subcontracting_rts(Profile, Verdict)`: `Verdict = dora_ict_subcontracting_rts_verdict(Status, Citations)`, the RESULT and CITATIONS of `ict_subcontracting_duties_complete`. Cites RTS Arts 1-5 (fixed nine), or DORA Art 30(5).
- `dora_ict_subcontracting_rts_status(Profile, Status)`: the Status of `decide_dora_ict_subcontracting_rts/2`.
- `dora_ict_subcontracting_rts_checklist(Profile, Checklist)`: one `item(Duty, ItemStatus, Citations)` (formalize_lib `item/3`) per duty, in duty order. `Citations` is the duty's list of `cite(KEY)` terms. Gives `[]` on input problems and on scope false. Query type #7 justification: every item, met ones included, carries `cite(...)` provenance from the duty table.
- `dora_ict_subcontracting_rts_what_if(Profile, Key, Value, Result)`: replaces or adds `attribute(Key, Value)` with `profile_set/3` and returns the `ict_subcontracting_duties_complete` RESULT of the edited profile. The edited profile is input-checked first.
- `dora_ict_subcontracting_rts_eligibility(Profile, Verdict, Checklist)`: query type #2. Is the entity eligible to enter into the arrangement under RTS Art 3(1)? Runs the settling engine over duties 3-13.
  - `eligible` when the engine says `complete`, or when the scope is false (checklist `[item(scope_not_engaged, inapplicable, [cite(eu_reg_2022_2554_art_30_5)])]`).
  - `ineligible` when the engine says `incomplete`.
  - `indeterminate` for any status compound.
  - Checklist: the duty 3-13 items of the checklist. Cites `eu_reg_2025_532_art_3_1` and its points.
- `dora_ict_subcontracting_rts_compliance_check(Profile, Action, Verdict)`: query type #13. `Action` is the atom `enter_into_contractual_arrangement`; any other action gives `input_problems([unknown_key(Action)])`. Verdicts:
  - `permitted` when the engine says complete or the scope is false.
  - `prohibited` when the engine says incomplete.
  - otherwise the engine's status compound.
  - Cites RTS Art 3(1) (literal 'shall only enter into such contractual arrangement where it has assessed').
- `dora_ict_subcontracting_rts_fixture(Name, Profile)` and `dora_ict_subcontracting_rts_fixture_expectation(Name, Query, Result, Citations)`: the named fixtures below.

### Result constructors

These are exported and never called as queries: `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `dora_ict_subcontracting_rts_verdict/2`.

## Planned reuse (manifest `uses:`)

### formalize_lib (imported, never re-defined)

- `profile_get/3`: the only value read.
- `profile_has/2` and `profile_lacks/2`: presence tests.
- `profile_set/3`: what-if.
- `not_defeated/3`: defeasible guard. A triggered duty's applicability rule is defeated by its trigger being false.
- `check_tri/4`: the tri-state duty read into met / unmet / unknown.
- `item/3`: checklist items.
- `memberd/2` and `not_member/2`.


### validate_props (tests only)

`run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`.

### kit.query_combinators (tests only)

`diff_sets/5`, used in the what-if tests to compare outstanding lists.

### Not used, with the reason

- `kit.compliance_lib`: its modality lattice with deny-overrides under a closed-world assumption cannot express tri-state judgements or missing-key-first precedence. The compliance-check projection uses the slice engine instead.
- `deadline_lib`, `rolling_window`, `date_time`, `currency_vocab`, `vat_category`, `country`: no dates, money, plans or places are read.

## Package layout (unchanged file and module names)

```
kernel -> citations -> parameters -> dora_ict_subcontracting_rts -> queries -> fixtures -> package facade
```

- **`kernel.clausal`** — the shared floor only.
  - `dora_ict_subcontracting_rts_key_order/1`: the 39 keys in root_exports order.
  - `dora_ict_subcontracting_rts_key_type/2`: `judgement` or `fact`.
  - `dora_ict_subcontracting_rts_input_problems/2`.
  - `dora_ict_subcontracting_rts_inputs_relied_on/2`: PAIRS, every present KEY-VALUE pair in key order, the value exactly as given.
  - `dora_ict_subcontracting_rts_value_is/3`: a guarded single read through `profile_get/3`, with clauses for `absent`, `true`, `false` and `unsure`.
- **`citations.clausal`** — the 34 citation atoms (`dora_ict_subcontracting_rts_citation/3`: key, unit, gloss).
- **`parameters.clausal`** — no statutory figure exists. It keeps the module with a `% no constant_value: this order reads no number or date` comment.
- **`dora_ict_subcontracting_rts.clausal`** — the one determination slice (below).
- **`queries.clausal`** — the three contract queries and the input-check export. Each is input check first, then delegates to the slice.
- **`fixtures.clausal`** — the named profiles and their expectations.
- **Package facade** — `decide_`, `_status`, `_checklist`, `_what_if`, `_eligibility`, `_compliance_check`.

## Slice: dora_ict_subcontracting_rts.clausal

### Statutory VALUE facts it owns (all here; none in parameters or kernel)

- `dora_ict_subcontracting_rts_duty(Duty, Position, ProfileKey, Condition)`: 33 rows, Position 1-33 in DUTY ORDER, as in the NOTES list. Condition is the atom `always` (duties 1, 3, 15) or `trigger(TriggerKey)`.
- `dora_ict_subcontracting_rts_duty_citations(Duty, Citations)`: the duty table's cite lists, point key first, paragraph key LAST. The PARAGRAPH of a duty is the last element.
- `dora_ict_subcontracting_rts_referral_citation(JudgementKey, cite(CitationKey))`: 34 rows, the scope key and the 33 duty keys, as in THE LIMBS.
- `dora_ict_subcontracting_rts_trigger(TriggerKey)`: the five triggers.
- `dora_ict_subcontracting_rts_fixed_citations(Citations)`: the nine paragraph keys.
- `dora_ict_subcontracting_rts_scope_citation(cite(eu_reg_2022_2554_art_30_5))`.

### Derived rules (no arithmetic; tri-state logic)

The status of a trigger condition, `dora_ict_subcontracting_rts_condition_status(Profile, Duty, Status)`, is `holds`, `fails` or `open`, from the trigger being `true`, `false` or absent. Its clauses are mutually exclusive by head and by guarded reads; `always` gives `holds`.

From it:

- **applies**: condition holds.
- **open**: condition not fails. Implemented as the defeasible rule `not_defeated(Duty, Profile, dora_ict_subcontracting_rts_defeated)`, guarded by `once/1`. Defeater: the trigger is false.
- **fails**: applies, and the key is false.

Key predicates for the completion steps:

- `dora_ict_subcontracting_rts_can_change(Profile, Key)`: the key of an open duty, or a trigger with a governed duty key that is not true.
- `dora_ict_subcontracting_rts_decides_alone(Profile, Key)`: the key of an applying duty, or a trigger with a governed duty key that is false.
- `dora_ict_subcontracting_rts_behind(Profile, KeyX, KeyY)`: Y is absent, Y can change, Y decides alone, X does not.

The settling engine, `dora_ict_subcontracting_rts_settle(Profile, Duties, Result)`, is parametrised by the duty subset: all 33 for complete, duties 3-13 for eligibility and compliance. It returns, by mutually exclusive clauses:

- `incomplete`: some duty in the subset fails (S1).
- `complete`: no open duty of the subset has a key that is not true (S2).
- `indeterminate([Key])`: the first absent can-change key in key order that is not behind another absent can-change key. Found with `once/1` over the ordered key list (S3).
- `needs_legal_review(open_textured(Key, Cite), [inputs_relied_on(Pairs)])`: the first unsure key of an open duty (S4).

The triggers considered are only those governing a duty in the subset.

### Query bodies

**Scope gate.** Shared by all three queries; it decides by the scope value.

| Scope value | Result |
|---|---|
| false | `no_critical_or_important_function_supported` with `[cite(eu_reg_2022_2554_art_30_5)]` |
| absent | `indeterminate([supports_critical_or_important_function])` with `[]` |
| true | the inner steps |
| unsure | the inner steps; an `indeterminate` result stands, anything else becomes `needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on(Pairs)])` with `[]` |

**Required (inner steps).**

- If any trigger is absent: `indeterminate([FirstAbsentTrigger])`.
- Otherwise: `required(Duties)`, every applying duty in duty order. Citations: the distinct paragraph keys of those duties, de-duplicated with `sort/2`.

**Complete (inner steps).** `settle` over all 33 duties. Final answers cite the FIXED CITATIONS.

**Outstanding (inner steps).**

- M1: the first absent can-change key in key order. There is NO behind rule here.
- M2: otherwise, the first unsure key of an open duty.
- M3: otherwise, the failing duties in order.
  - Empty: `none_outstanding` with the FIXED CITATIONS.
  - Non-empty: `outstanding(Duties)` with the de-duplicated union of their citations.

### Checklist and verdict

`dora_ict_subcontracting_rts_requirement(Duty, Profile, Status, Citations)` gives:

- `inapplicable` when the condition fails.
- `met` when the key is true.
- `unmet(duty_not_performed)` when it applies and the key is false.
- `unknown([Key])` when the key is absent, or `unknown([Trigger])` when the trigger is absent and the key is not true.
- `referred(open_textured(Key, Cite))` when the key is unsure.

The verdict atoms are the ones listed under Verdict STATUS atoms.

### Per-rule tests (seven modes)

1. Load.
2. Per-duty met/unmet/unknown/inapplicable/referred. Each negative test is paired with a positive one over the same case.
3. Exactly-one-solution, counted with `findall` + `length(_, 1)`.
4. Citation completeness against `citations.clausal`.
5. Missing-key coverage. Each of the 39 keys is named by some fixture.
6. Completion soundness by brute force. For random partial profiles, whenever every completion of the absent and unsure keys gives one answer, the query gives that answer.
7. Input-check edge cases: duplicate with equal values; `unsure` on a trigger; `7` vs `7.0` keys; distinct versus shared unbound keys; unbound profile; partial list; non-attribute element; unbound value; float value.

### Fixtures (name: expected)

- **`scope_false`** (scope false, other keys present): all three answer `no_critical_or_important_function_supported` with `[cite(eu_reg_2022_2554_art_30_5)]`.
- **`scope_absent`**: all three answer `indeterminate([supports_critical_or_important_function])`.
- **`minimal_all_performed`** (scope true, five triggers false, keys 7, 9 and 21 true):
  - required: `required([size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified])`, citing art_1, art_3_1 and art_4_1.
  - complete: `complete`, FIXED CITATIONS.
  - outstanding: `none_outstanding`, FIXED CITATIONS.
- **`full_all_performed`** (all 39 true): required lists all 33 duties and cites the nine paragraphs; complete gives `complete`.
- **`termination_term_missing`** (scope true; trigger 3 true, other triggers false; all applying keys true except key 33 false):
  - complete: `incomplete`.
  - outstanding: `outstanding([termination_right_of_financial_entity])`, citing `eu_reg_2025_532_art_4_1_l` and `eu_reg_2025_532_art_4_1`.
- **`always_duty_absent_triggers_absent`** (scope true, only key 7 absent among the always duties, no triggers):
  - complete: `indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity])`. The triggers are behind it.
  - outstanding: `indeterminate([financial_entity_is_responsible_parent_undertaking])`.
  - required: `indeterminate([financial_entity_is_responsible_parent_undertaking])`.
- **`trigger_named_when_governed_key_false`** (scope true, triggers absent, key 33 false, key 7 absent, keys 9 and 21 true):
  - complete: `indeterminate([subcontracting_of_critical_or_important_function_services_permitted])`.
- **`scope_unsure_otherwise_complete`** (scope unsure, triggers false, keys 7, 9 and 21 true):
  - all three: `needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on(AllPresentPairs)])`.
- **`duty_unsure`** (scope true, triggers false, key 9 unsure, keys 7 and 21 true):
  - complete and outstanding: `needs_legal_review(open_textured(permission_to_subcontract_decided_before_entering_into_arrangement, cite(eu_reg_2025_532_art_3_1)), [inputs_relied_on(Pairs)])`.
- **`bad_input`** (`unknown_key` for `dora_entity_type`, a duplicated key 3, key 4 `unsure`):
  - all three: `input_problems([duplicate_key(subcontracting_of_critical_or_important_function_services_permitted), wrong_type(provider_subcontracts_critical_or_important_function_services), unknown_key(dora_entity_type)])`, CITATIONS `[]`.

### Predicates shared with another slice

There is only one slice, so it shares nothing with another slice. The kernel holds only what the queries, facade and fixtures also need: the key order, key types, input check, PAIRS builder and guarded value read.
