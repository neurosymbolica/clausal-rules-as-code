# SIGNATURE — eu/dora_rts_simplified_policies_and_controls

Shape family: deontic.

The package keeps the scaffold layout unchanged:
`kernel -> citations -> parameters -> dora_rts_simplified_policies_and_controls -> queries -> fixtures -> package facade`.

There is ONE determination slice, `dora_rts_simplified_policies_and_controls.clausal`, and it owns all domain content.

## 1. Query surface (summary)

Every public predicate yields exactly ONE solution for every input. Each one is cut-free and if-then-else-free, with disjoint routes and guarded `once/1`.

### The four contract predicates

The order fixes these names. They do not carry the package prefix, and they are kept exactly as given, with a lint pragma `% lint: contract-name`.

* `simplified_policies_and_controls_duties_required/3`
* `simplified_policies_and_controls_duties_complete/3`
* `simplified_policies_and_controls_duties_outstanding/3`
* `dora_rts_simplified_policies_and_controls_input_problems/2`

### The scaffold facade

* `decide_dora_rts_simplified_policies_and_controls/2`
* `dora_rts_simplified_policies_and_controls_status/2`
* `dora_rts_simplified_policies_and_controls_checklist/2`
* `dora_rts_simplified_policies_and_controls_what_if/4`
* the fixtures

The facade also serves query types #13 (compliance check), #2 (eligibility) and #7 (justification).

No figure is imported or declared: the order has no thresholds, periods or amounts. `parameters.clausal` therefore declares no `constant_value`.

## 2. Verdict STATUS atoms

These atoms replace the placeholders `required | permitted | not_applicable`.

### Final answers

* `required(DUTIES)`, an arity-1 compound returned by the required query;
* `complete`, `incomplete`;
* `none_outstanding`, `outstanding(DUTIES)`, an arity-1 compound;
* `not_article_16_1_entity`, returned by all three queries.

### Status compounds

Each status compound has CITATIONS `[]`:

* `indeterminate([KEY])`;
* `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`;
* `input_problems(PROBLEMS)`, where PROBLEMS holds `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)` terms.

The bare atom `indeterminate` is NEVER written, to avoid atom-shadowing.

### Checklist and eligibility labels

The facade labels are `labels(complete, undetermined, incomplete)`. The middle label is `undetermined`, never the bare atom `indeterminate`. Checklist item statuses come from formalize_lib: `met`, `unmet(REASON)` and `unknown([KEY])`.

### Compliance verdict

The compliance check returns the verdict term of `kit/compliance_lib`. Its modalities are `obligatory`, `forbidden` and `permitted`, combined deny-overrides.

## 3. Profile keys

PROFILE is `[attribute(KEY, VALUE), ...]`, read ONLY with `profile_get/3`, by presence first and then by value. There are fifty-two keys, in root_exports / input_contract order.

* No key is numeric, so none carries a unit suffix.
* No key is a date.
* Type `fact` is `boolean`, meaning the atoms `true` and `false`.
* Type `judgement` is `one_of(boolean, unsure)`, meaning `true`, `false` or `unsure`.

### Gate

Key 1 is the gate. The other fifty-one are judgements, and duty *n* has key *n+1*.

| # | key | type |
|---|---|---|
| 1 | financial_entity_is_article_16_1_entity | fact (true/false) |

### Duty keys, judgement (true/false/unsure)

| # | key | duty atom (result only) | citation keys |
|---|---|---|---|
| 2 | simplified_internal_governance_and_control_framework_in_place | internal_governance_and_control_framework | eu_reg_2024_1774_art_28_1 |
| 3 | management_body_bears_overall_responsibility_for_simplified_framework | management_body_overall_responsibility | eu_reg_2024_1774_art_28_2 |
| 4 | management_body_set_ict_roles_and_responsibilities | ict_roles_and_responsibilities | eu_reg_2024_1774_art_28_2 |
| 5 | management_body_set_information_security_objectives_and_ict_requirements | information_security_objectives_and_ict_requirements | eu_reg_2024_1774_art_28_2 |
| 6 | management_body_approves_and_reviews_classification_risks_and_impact_analysis | approval_of_classification_risks_and_impact_analysis | eu_reg_2024_1774_art_28_2 |
| 7 | management_body_approves_and_reviews_continuity_plans_and_recovery_measures | approval_of_continuity_plans_and_recovery_measures | eu_reg_2024_1774_art_28_2 |
| 8 | management_body_allocates_and_reviews_resilience_budget_yearly | yearly_digital_operational_resilience_budget | eu_reg_2024_1774_art_28_2 |
| 9 | management_body_specifies_and_implements_title_iii_policies_and_measures | policies_and_measures_of_title_iii | eu_reg_2024_1774_art_28_2 |
| 10 | management_body_identifies_and_implements_asset_protection_procedures | asset_protection_procedures_protocols_and_tools | eu_reg_2024_1774_art_28_2 |
| 11 | management_body_keeps_staff_ict_risk_knowledge_up_to_date | staff_ict_risk_knowledge_and_skills | eu_reg_2024_1774_art_28_2 |
| 12 | management_body_established_reporting_arrangements | reporting_arrangements_to_management_body | eu_reg_2024_1774_art_28_2 |
| 13 | control_and_internal_audit_functions_segregated_and_independent | segregation_and_independence_of_control_functions | eu_reg_2024_1774_art_28_4 |
| 14 | simplified_framework_subject_to_internal_audit | internal_audit_of_simplified_framework | eu_reg_2024_1774_art_28_5 |
| 15 | critical_ict_audit_findings_verified_and_remediated | remediation_of_critical_audit_findings | eu_reg_2024_1774_art_28_6 |
| 16 | information_security_policy_developed_documented_and_implemented | information_security_policy | eu_reg_2024_1774_art_29_1 |
| 17 | ict_security_measures_established_and_implemented | ict_security_measures | eu_reg_2024_1774_art_29_2 |
| 18 | critical_functions_and_supporting_assets_identified_classified_and_documented | classification_of_functions_and_assets | eu_reg_2024_1774_art_30_1 |
| 19 | critical_functions_supported_by_third_party_providers_identified | functions_supported_by_third_party_providers | eu_reg_2024_1774_art_30_2 |
| 20 | framework_determines_ict_risk_tolerance_levels | risk_tolerance_levels | eu_reg_2024_1774_art_31_1 |
| 21 | framework_identifies_and_assesses_ict_risks | identification_and_assessment_of_ict_risks | eu_reg_2024_1774_art_31_1 |
| 22 | framework_specifies_mitigation_strategies | mitigation_strategies | eu_reg_2024_1774_art_31_1 |
| 23 | framework_monitors_mitigation_effectiveness | monitoring_of_mitigation_effectiveness | eu_reg_2024_1774_art_31_1 |
| 24 | framework_assesses_risks_from_changes_tests_and_incidents | assessment_of_change_test_and_incident_risks | eu_reg_2024_1774_art_31_1 |
| 25 | ict_risk_assessment_carried_out_and_documented_periodically | periodic_ict_risk_assessment | eu_reg_2024_1774_art_31_2 |
| 26 | threats_and_vulnerabilities_monitored_and_risk_scenarios_reviewed | threat_and_vulnerability_monitoring | eu_reg_2024_1774_art_31_3 |
| 27 | incident_response_alert_thresholds_and_criteria_set | incident_response_alert_thresholds | eu_reg_2024_1774_art_31_4 |
| 28 | physical_security_measures_identified_and_implemented | physical_security_measures | eu_reg_2024_1774_art_32_1 |
| 29 | premises_and_data_centres_protected | protection_of_premises_and_data_centres | eu_reg_2024_1774_art_32_2, eu_reg_2024_1774_art_32_3 |
| 30 | access_control_procedures_developed_enforced_and_reviewed | access_control_procedures | eu_reg_2024_1774_art_33 |
| 31 | access_rights_managed_on_need_to_know_and_least_privilege | need_to_know_access_rights | eu_reg_2024_1774_art_33 |
| 32 | user_accountability_ensured | user_accountability | eu_reg_2024_1774_art_33 |
| 33 | account_management_procedures_in_place | account_management_procedures | eu_reg_2024_1774_art_33 |
| 34 | authentication_methods_commensurate_and_strong_where_required | authentication_methods | eu_reg_2024_1774_art_33 |
| 35 | access_rights_reviewed_and_withdrawn_when_not_required | periodic_review_of_access_rights | eu_reg_2024_1774_art_33 |
| 36 | ict_asset_lifecycle_monitored_and_managed | lifecycle_of_ict_assets | eu_reg_2024_1774_art_34 |
| 37 | third_party_support_of_ict_assets_monitored | third_party_support_of_ict_assets | eu_reg_2024_1774_art_34 |
| 38 | ict_capacity_requirements_and_availability_measures_identified | capacity_management | eu_reg_2024_1774_art_34 |
| 39 | vulnerability_scanning_performed_and_patches_deployed | vulnerability_scanning_and_patching | eu_reg_2024_1774_art_34 |
| 40 | legacy_and_unsupported_ict_asset_risks_managed | legacy_ict_asset_risks | eu_reg_2024_1774_art_34 |
| 41 | access_operations_and_change_events_logged | event_logging | eu_reg_2024_1774_art_34 |
| 42 | anomalous_activities_monitored_and_analysed | anomalous_activity_monitoring | eu_reg_2024_1774_art_34 |
| 43 | cyber_threat_information_monitored | cyber_threat_information_monitoring | eu_reg_2024_1774_art_34 |
| 44 | leakages_malicious_code_and_vulnerabilities_identified | leakage_malicious_code_and_vulnerability_detection | eu_reg_2024_1774_art_34 |
| 45 | network_and_data_security_safeguards_developed_and_implemented | network_and_data_safeguards | eu_reg_2024_1774_art_35 |
| 46 | data_in_use_in_transit_and_at_rest_protected | protection_of_data_in_use_transit_and_rest | eu_reg_2024_1774_art_35 |
| 47 | software_storage_media_and_endpoint_security_measures_implemented | security_of_software_media_systems_and_endpoints | eu_reg_2024_1774_art_35 |
| 48 | unauthorised_connections_prevented_and_network_traffic_secured | prevention_of_unauthorised_connections | eu_reg_2024_1774_art_35 |
| 49 | data_secured_during_network_transmissions | security_of_network_transmissions | eu_reg_2024_1774_art_35 |
| 50 | secure_data_deletion_process_in_place | secure_data_deletion | eu_reg_2024_1774_art_35 |
| 51 | secure_storage_device_disposal_process_in_place | secure_disposal_of_storage_devices | eu_reg_2024_1774_art_35 |
| 52 | teleworking_and_private_device_measures_implemented | teleworking_and_private_devices | eu_reg_2024_1774_art_35 |

Not contract keys (each is `unknown_key`): `financial_entity_is_microenterprise`, `dora_entity_type`, `authority_requested_framework_review_report`.

The atoms `true` and `false` are never pinned in `verdict_vocabulary` or `root_exports`.

## 4. Citation-key atoms

There are twenty keys, with the canonical lexicon scheme (`_lexicon/citations.yaml`). Never shorten them. In this order, they are THE FIXED CITATIONS:

1. `eu_reg_2022_2554_art_16_1`, DORA Art 16(1), first subparagraph: the gate.
2. `eu_reg_2024_1774_art_28_1`
3. `eu_reg_2024_1774_art_28_2`
4. `eu_reg_2024_1774_art_28_4`
5. `eu_reg_2024_1774_art_28_5`
6. `eu_reg_2024_1774_art_28_6`
7. `eu_reg_2024_1774_art_29_1`
8. `eu_reg_2024_1774_art_29_2`
9. `eu_reg_2024_1774_art_30_1`
10. `eu_reg_2024_1774_art_30_2`
11. `eu_reg_2024_1774_art_31_1`
12. `eu_reg_2024_1774_art_31_2`
13. `eu_reg_2024_1774_art_31_3`
14. `eu_reg_2024_1774_art_31_4`
15. `eu_reg_2024_1774_art_32_1`
16. `eu_reg_2024_1774_art_32_2`
17. `eu_reg_2024_1774_art_32_3`
18. `eu_reg_2024_1774_art_33`, covering the lead words, points (a) to (e) and the closing paragraphs.
19. `eu_reg_2024_1774_art_34`, covering the lead words, points (a) to (i) and the closing paragraph.
20. `eu_reg_2024_1774_art_35`, covering the first sentence and points (a) to (g).

The pinned unit ids map one-to-one, for example `32024R1774#parag_028.002`, `32024R1774#art_033` and `32022R2554#parag_016.001`.

`citations.clausal` holds a `citation_unit(KEY, UNIT)` catalogue row for each key, and nothing else. Art 28(3) and DORA Art 16(1) second subparagraph to Art 16(3) are deferred: pinned, never cited.

## 5. Public predicates

### Contract queries

* `simplified_policies_and_controls_duties_required(Profile, Result, Citations)`
  * Reads the gate only, in steps R0, R-G1, R-G2, R1.
  * Result is `required(AllFiftyOneDutiesInDutyOrder)` with THE FIXED CITATIONS, or `not_article_16_1_entity` with `[cite(eu_reg_2022_2554_art_16_1)]`, or `indeterminate([financial_entity_is_article_16_1_entity])` with `[]`, or `input_problems(P)` with `[]`.
  * It never refers.
  * Cites DORA Art 16(1) and RTS Art 28 to 35.
* `simplified_policies_and_controls_duties_complete(Profile, Result, Citations)`
  * Steps S0, S-G1, S-G2.
  * S1: if any duty key is false, the result is `incomplete` with THE FIXED CITATIONS.
  * S2: otherwise the first absent duty key gives `indeterminate([K])`.
  * S3: otherwise the first unsure duty key gives `needs_legal_review(open_textured(K, cite(FirstCitation)), [inputs_relied_on(Pairs)])`.
  * S4: otherwise the result is `complete` with THE FIXED CITATIONS.
  * Cites RTS Art 28 to 35.
* `simplified_policies_and_controls_duties_outstanding(Profile, Result, Citations)`
  * Steps M0, M-G1, M-G2.
  * M1: the first absent duty key gives `indeterminate([K])`. A false key does NOT stop this step.
  * M2: the first unsure duty key gives `needs_legal_review(...)`.
  * M3: the failing duties, in duty order, give `outstanding(Duties)`. Its Citations are the union of those duties' citation keys, deduplicated in first-appearance order.
  * When no duty fails, M3 gives `none_outstanding` with THE FIXED CITATIONS.
  * Cites RTS Art 28 to 35.
* `dora_rts_simplified_policies_and_controls_input_problems(Profile, Problems)`
  * The input check of section 7. It yields exactly one solution, never fails and never raises.

### Facade

* `decide_dora_rts_simplified_policies_and_controls(Profile, dora_rts_simplified_policies_and_controls_verdict(Status, Citations))`
  * Status and Citations are exactly those of `simplified_policies_and_controls_duties_complete/3`.
  * This is the eligibility verdict (#2): `complete` stands for eligible, `incomplete` for ineligible, and `indeterminate([K])` or `needs_legal_review` for undetermined.
  * Cites RTS Art 28 to 35.
* `dora_rts_simplified_policies_and_controls_status(Profile, Status)`
  * The Status of the decide query, without citations. It has arity 2, so it can serve as the DECIDE closure for what-if.
* `dora_rts_simplified_policies_and_controls_checklist(Profile, Checklist)`
  * The justification checklist (#7): one `item(DutyAtom, ItemStatus, cite(FirstCitationKey))` per duty, in duty order.
  * It is built by `eval_requirements/4` over `requirement/4`.
  * When the gate is false, every item is `inapplicable`, through the defeater. Otherwise ItemStatus comes from `check_tri/4`: `met` for true, `unmet(duty_not_performed(DutyAtom))` for false, and `unknown([Key])` for unsure or absent.
  * Every item carries `cite(...)`, met items included.
  * Cites the duty's own article.
* `dora_rts_simplified_policies_and_controls_what_if(Profile, Key, Value, Status)`
  * The status after overriding one key.
  * Uses `what_if/5` with the closure `dora_rts_simplified_policies_and_controls_status`. The profile is replaced with `profile_set/3` if `what_if/5`'s `override_key` is dict-only; P2 verifies which.
* `dora_rts_simplified_policies_and_controls_compliance_check(Profile, Action, Verdict)`
  * The compliance check (#13). Action is `omit(DutyAtom)` or `perform(DutyAtom)`.
  * It uses `compliance_check/7` of kit/compliance_lib, with one norm row per duty, `nm(DutyAtom, obligatory)`.
  * The Applies closure holds when the gate is true and the duty is not defeated, so omitting is `forbidden` and performing is `permitted`.
  * When the gate is false, no norm applies, so the action is `permitted`.
  * There are no repair rows: the text names no contrary-to-duty repair.
  * Cites the duty's own article.

### Fixtures

`dora_rts_simplified_policies_and_controls_fixture(Name, Profile)` and `dora_rts_simplified_policies_and_controls_fixture_expected(Name, Query, Result, Citations)` cover at least:

* `gate_false`, which also shows `not_article_16_1_entity` from all three queries;
* `gate_absent`;
* `gate_absent_with_false_duty`, still `indeterminate` on the gate;
* `all_true`: `complete` and `none_outstanding`;
* `one_false_rest_absent`: complete gives `incomplete`, outstanding gives `indeterminate` on the first absent key;
* `first_absent_key`;
* `unsure_with_absent_later`: complete names the absent key first;
* `unsure_only`: `needs_legal_review`, with PAIRS in root_exports order;
* `false_and_unsure`: complete gives `incomplete`, outstanding refers;
* `several_false`: `outstanding` in duty order, with deduplicated citations including both `32_2` and `32_3`;
* `unknown_microenterprise_key`;
* `duplicate_key`;
* `wrong_type_gate_unsure`;
* `non_list_profile`;
* `unbound_key_variables`;
* `float_value`.

Result constructors are exported and never called as queries: `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## 6. Planned reuse (manifest `uses:`)

### formalize_lib

* `profile_get/3`, `profile_has/2`, `profile_lacks/2`: all profile reads.
* `check_tri/4`: the tri-valued status of each duty in the checklist. It is not cloned (C15). If `check_tri` does not map `unsure` to `unknown`, the referral logic in the slice still reads `unsure` via `profile_get/3`.
* `eval_requirements/4`: the checklist. It is not hand-rolled (R1).
* `assess/6` with `labels(complete, undetermined, incomplete)`: the eligibility assessment term.
* `not_defeated/3`: the gate defeater.
* `memberd/2`.
* `item/3`, `attribute/2`.

### kit/compliance_lib

* `nm/2`, `compliance_check/7`, `verdict/5`.

### kit/query_combinators

* `what_if/5`.

### validate_props (tests)

* `run_props/1`, `prop_totality/3`, `prop_determinism/3`.
* `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.

### Not used


### Local helpers in the slice

These are domain-specific, with no kit equivalent:

* `identical_member/2` and `identical_count/3`, which compare by `==` without findall copying, so unbound variable keys survive.
* `first_absent_duty_key/2`, `first_unsure_duty_key/2`, `failing_duties/2`, `citations_of_duties/2` and `present_pairs/2`.

## 7. Slice: dora_rts_simplified_policies_and_controls.clausal

This is the only determination slice, and it is self-contained.

### Value facts owned

There are no numeric statutory figures, so there is no `constant_value`. The slice owns its tables:

* `gate_key(financial_entity_is_article_16_1_entity)`.
* `duty(Position, DutyAtom, ProfileKey, CitationKeys)`: fifty-one rows exactly as in section 3. Position runs 1 to 51 in duty order, and CitationKeys is a list. Only duty 28 has two keys, `[eu_reg_2024_1774_art_32_2, eu_reg_2024_1774_art_32_3]`.
* `contract_key(Position, Key, Type)`: fifty-two rows in root_exports order. Type is `fact` for the gate and `judgement` for the rest.
* `fixed_citations(List)`: the twenty `cite/1` terms of section 4.
* `referral(ProfileKey, cite(FirstCitationKey), Inputs)`: one row per judgement key. Inputs are all fifty-two keys.

### Rules

1. **Gate.** Gate status is `gate_false`, `gate_true` or `gate_absent`. These are three disjoint clauses, by `profile_get/3` and `profile_lacks/2`, and each is a head-folded route.
2. **Defeater.** `duty_defeated(DutyAtom, Profile) :- once(profile_get(Profile, financial_entity_is_article_16_1_entity, false)).` It is consumed through `not_defeated/3`.
3. **Requirement.** `requirement(DutyAtom, Profile, Status, cite(Key))` has the RequirementId FIRST. It uses `check_tri/4` on the duty's key, and Key is the first citation key of the duty.
4. **Some duty fails.** `some_duty_fails(Profile) :- once((duty(_, _, Key, _), profile_get(Profile, Key, false))).` The negative case is written as `\+ some_duty_fails(Profile)`.
5. **First absent duty key.** `first_absent_duty_key(Profile, Key)` is the minimum Position whose key is absent, guarded by `once/1` over position order.
6. **First unsure duty key.** `first_unsure_duty_key(Profile, Key)` works the same way, for keys with the value `unsure`.
7. **Failing duties.** `failing_duties(Profile, Duties)` returns, in Position order, every duty whose key is false.
8. **Citations of duties.** `citations_of_duties(Duties, Cites)` concatenates the duties' keys and deduplicates them, keeping first appearance.
9. **Present pairs.** `present_pairs(Profile, Pairs)` returns each present contract key in contract order as `Key-Value`, with the value exactly as given.

### Query routes

Each route is one clause with the result folded into the head, made disjoint by guards:

* required: R0, R-G1, R-G2, R1;
* complete: S0, S-G1, S-G2, S1, S2, S3, S4;
* outstanding: M0, M-G1, M-G2, M1, M2, M3a (`none_outstanding`), M3b (`outstanding`).

### Input check

The check proceeds in this order:

1. If Profile is not a proper list (unbound, partial, or with an unbound tail), or holds any element that is not `attribute(_, _)` (an unbound element included), the result is `[wrong_type(profile)]`.
2. Otherwise, for each contract key in contract order:
   * if it occurs two or more times by `==`, the problem is `duplicate_key(K)`, and its values are not read;
   * else, if it is present with a value outside its type, the problem is `wrong_type(K)`. That covers an unbound value, a number (float or integer), a string, a compound, or `unsure` for the gate.
3. Then `unknown_key(K)` is added once for each non-contract key, in first-occurrence order, deduplicated by `==`. This covers non-atom keys and unbound-variable keys, which are returned as the same variable. Values beside unknown keys are never checked.

Absence is never a problem. Nothing is contradictory.

### Verdict atoms

The slice uses every atom of section 2: `required/1`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`, `not_article_16_1_entity`, plus the status compounds.

### Shared predicates

The slice SHARES NONE: it is the only slice. `kernel.clausal` keeps only the scaffold floor (module header and re-exports of formalize_lib profile access) and gains no domain predicate. `queries.clausal` re-exports the four contract predicates. `parameters.clausal` stays without figures and carries a comment explaining why.

### Tests

There are seven test modes:

* unit rules;
* per-route queries;
* the input check, including variables, floats and duplicates;
* counting: `findall` plus `length(L, 1)` for every query and fixture;
* citations, compared as a set against `fixed_citations`;
* properties via validate_props;
* fixtures against expected results.

Every `test(_, fail)` is paired with a positive test on the same case.
