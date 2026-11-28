# SIGNATURE — eu/dora_rts_projects_and_development

Predicate prefix: `dora_rts_projects_and_development_`.

The package layout is: kernel, then citations, then parameters, then `dora_rts_projects_and_development`, then queries, then fixtures, then the package facade.

The public query surface is formed by:
- the three contract queries,
- the input check, and
- the scaffold facade (`decide_dora_rts_projects_and_development/2`, `dora_rts_projects_and_development_status/2`, `dora_rts_projects_and_development_checklist/2`, `dora_rts_projects_and_development_what_if/4`, fixtures).

Every public predicate is TOTAL (it never fails or raises on any term) and DETERMINISTIC (exactly one solution per call, as the scorer counts every solution). No cut, no `->`, no `*->`: selection uses disjoint clause guards and guarded `once/1`.

There are no numeric statutory figures and no dates, so no `constant_value` is declared and no figure is imported.

## 1. Verdict STATUS atoms (replacing the placeholder `{ required, permitted, not_applicable }`)

### Final answers

| Status term | Kind | Returned by |
|---|---|---|
| `complete` | atom | complete query |
| `incomplete` | atom | complete query |
| `simplified_framework_entity` | atom | all three queries (gate true) |
| `none_outstanding` | atom | outstanding query |
| `required(Duties)` | compound, arity 1 | required query; Duties a non-empty list in DUTY ORDER |
| `outstanding(Duties)` | compound, arity 1 | outstanding query; Duties a non-empty list in DUTY ORDER |

### Statuses (non-final; Citations always `[]`)

- `indeterminate([Key])`: exactly one bare key atom. The bare atom `indeterminate` is NEVER written.
- `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`: an optional unscored `provenance(Clause, Citations)` may follow inside the context list.
- `input_problems(Problems)`.

### Result constructors

These are exported and never called as queries: `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

### Facade verdict wrapper and other vocabulary

- Facade verdict wrapper: `dora_rts_projects_and_development_verdict(Status, Citations)`.
- Assessment labels (eligibility view, query type #2): `labels(complete, indeterminate, incomplete)`. complete is the positive (eligible) label, indeterminate the indeterminate label, and incomplete the negative (ineligible) label.
- The atoms `true`, `false` and `unsure` are values, never pinned in verdict_vocabulary or root_exports.

## 2. Profile keys

PROFILE is `[attribute(Key, Value), ...]`, read ONLY with `profile_get/3`, presence first and then value. There are thirty-six keys, in root_exports / input_contract order. No key is numeric or a date, so no unit suffix applies.

### Gate, type and trigger

1. `financial_entity_is_article_16_1_entity`: fact, `true | false`. This is the GATE.
2. `dora_entity_type`: entity_type, the closed enum of twenty-nine atoms:
   - `credit_institution`, `institution_exempted_pursuant_to_directive_2013_36`, `payment_institution`, `exempted_payment_institution`, `account_information_service_provider`, `electronic_money_institution`, `exempted_electronic_money_institution`, `investment_firm`;
   - `crypto_asset_service_provider`, `issuer_of_asset_referenced_tokens`, `central_securities_depository`, `central_counterparty`, `trading_venue`, `trade_repository`, `manager_of_alternative_investment_funds`, `management_company`;
   - `data_reporting_service_provider`, `insurance_undertaking`, `reinsurance_undertaking`, `insurance_intermediary`, `reinsurance_intermediary`, `ancillary_insurance_intermediary`, `institution_for_occupational_retirement_provision`;
   - `credit_rating_agency`, `administrator_of_critical_benchmarks`, `crowdfunding_service_provider`, `securitisation_repository`, `ict_third_party_service_provider`, `none_of_the_listed_types`.
3. `has_ict_systems_developed_or_managed_outside_ict_function`: fact, `true | false`. This is the TRIGGER.

### Duty keys (judgement keys 4–36)

Each takes `true | false | unsure`, in DUTY ORDER:

4. `ict_project_management_policy_developed_documented_and_implemented`
5. `project_policy_specifies_elements_for_effective_management_of_ict_projects`
6. `project_policy_contains_ict_project_objectives`
7. `project_policy_contains_ict_project_governance_with_roles_and_responsibilities`
8. `project_policy_contains_ict_project_planning_timeframe_and_steps`
9. `project_policy_contains_ict_project_risk_assessment`
10. `project_policy_contains_relevant_milestones`
11. `project_policy_contains_change_management_requirements`
12. `project_policy_contains_testing_of_all_requirements_and_approval_process`
13. `project_policy_ensures_information_and_expertise_from_impacted_business_areas`
14. `project_policy_provides_reporting_of_projects_to_management_body`
15. `project_reporting_individual_or_aggregated_by_importance_and_size`
16. `project_reporting_periodic_and_event_driven_where_necessary`
17. `ict_systems_acquisition_development_and_maintenance_policy_developed_documented_and_implemented`
18. `acquisition_policy_identifies_security_practices_and_methodologies`
19. `acquisition_policy_requires_identification_of_technical_specifications`
20. `acquisition_policy_requires_identification_and_approval_of_ict_security_requirements`
21. `acquisition_policy_specifies_measures_against_alteration_and_manipulation`
22. `ict_systems_testing_and_approval_procedure_developed_documented_and_implemented`
23. `testing_commensurate_to_criticality_and_designed_to_verify_adequacy`
24. `central_counterparty_involves_listed_parties_in_testing`
25. `central_securities_depository_involves_listed_parties_in_testing`
26. `procedure_contains_static_and_dynamic_source_code_reviews`
27. `procedure_contains_security_testing_of_internet_exposed_systems`
28. `source_code_vulnerabilities_and_anomalies_identified_and_analysed`
29. `action_plan_adopted_for_source_code_vulnerabilities_and_anomalies`
30. `implementation_of_action_plan_monitored`
31. `procedure_contains_security_testing_of_software_packages_by_integration_phase`
32. `non_production_environments_store_only_anonymised_pseudonymised_or_randomised_data`
33. `integrity_and_confidentiality_of_non_production_data_protected`
34. `procedure_contains_controls_protecting_source_code_integrity`
35. `proprietary_and_third_party_source_code_analysed_and_tested_before_deployment`
36. `paragraphs_1_to_8_applied_to_systems_outside_ict_function`

### Typed input_contract types

- `judgement` = one_of boolean or unsure;
- `fact` = boolean, where boolean means the atoms `true`/`false`, never a Python boolean;
- `entity_type` = the enum above.

## 3. Citation-key atoms (canonical scheme, `_lexicon/citations.yaml`; never shortened)

### Paragraph keys

These also form THE FIXED CITATIONS, fourteen keys:

- `eu_reg_2024_1774_art_15_1`, `eu_reg_2024_1774_art_15_2`, `eu_reg_2024_1774_art_15_3`, `eu_reg_2024_1774_art_15_4`, `eu_reg_2024_1774_art_15_5`
- `eu_reg_2024_1774_art_16_1`, `eu_reg_2024_1774_art_16_2`, `eu_reg_2024_1774_art_16_3`, `eu_reg_2024_1774_art_16_4`, `eu_reg_2024_1774_art_16_5`, `eu_reg_2024_1774_art_16_6`, `eu_reg_2024_1774_art_16_7`, `eu_reg_2024_1774_art_16_8`, `eu_reg_2024_1774_art_16_9`

### Point keys (each with its paragraph)

- `eu_reg_2024_1774_art_15_3_a` … `eu_reg_2024_1774_art_15_3_g`: paragraph `eu_reg_2024_1774_art_15_3`
- `eu_reg_2024_1774_art_15_5_a`, `eu_reg_2024_1774_art_15_5_b`: paragraph `eu_reg_2024_1774_art_15_5`
- `eu_reg_2024_1774_art_16_1_a`, `eu_reg_2024_1774_art_16_1_b_i`, `eu_reg_2024_1774_art_16_1_b_ii`, `eu_reg_2024_1774_art_16_1_c`: paragraph `eu_reg_2024_1774_art_16_1`
- `eu_reg_2024_1774_art_16_3_a`, `eu_reg_2024_1774_art_16_3_b`, `eu_reg_2024_1774_art_16_3_c`: paragraph `eu_reg_2024_1774_art_16_3`
- `eu_reg_2024_1774_art_16_5_a`, `eu_reg_2024_1774_art_16_5_b`: paragraph `eu_reg_2024_1774_art_16_5`

### Gate key

- `eu_reg_2022_2554_art_16_1`

### Reading-only provisions (no limb cites them)

RTS Art 1, RTS Art 28(1), DORA Art 4(1) and DORA Art 15 are quoted for readings only. They mint NO citation atom in citation_vocabulary, and they appear only as deferred-set debt rows (partial: true, debt: true).

## 4. Public predicates

- `ict_project_and_systems_development_duties_required(Profile, Result, Citations)`:
  - Steps R0 (input problems), then R-G1 (gate true, `simplified_framework_entity` with `[cite(eu_reg_2022_2554_art_16_1)]`), then R-G2 (gate absent, indeterminate), then R1 (first absent condition key of an open duty: type, then trigger), then R2 (`required(Duties)`, with the paragraphs of the listed duties each once).
  - It never refers. Citation: RTS Art 15, RTS Art 16, DORA Art 16(1).
- `ict_project_and_systems_development_duties_complete(Profile, Result, Citations)`:
  - Citation: RTS Art 15(1)–(5), 16(1)–(9), DORA Art 16(1).
- `ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations)`:
  - Steps M0, then M-G1, then M-G2, then M1 (first absent key that can still change the list), then M2 (first unsure key of an open duty: needs_legal_review), then M3 (`none_outstanding` with the FIXED CITATIONS, or `outstanding(Duties)` with each listed duty's own keys).
  - Citation: RTS Art 15, RTS Art 16, DORA Art 16(1).
- `dora_rts_projects_and_development_input_problems(Profile, Problems)`:
  - THE INPUT CHECK, as in the order:
    1. For each contract key in contract order: `duplicate_key(Key)` (values unread), else `wrong_type(Key)`.
    2. Then `unknown_key(Key)` for non-contract keys, in order of first occurrence, with identity by `==`.
  - Edge cases:
    - a non-attribute-list profile, an unbound profile, a partial list or an unbound element gives `[wrong_type(profile)]`;
    - an unbound value of a contract key gives `wrong_type(Key)`;
    - numbers are always wrong_type for contract keys.
  - It never fails or raises, and gives one solution. Citation: the input_contract (no legal citation).
- `decide_dora_rts_projects_and_development(Profile, dora_rts_projects_and_development_verdict(Status, Citations))`:
  - Status and Citations are exactly the Result and Citations of `ict_project_and_systems_development_duties_complete/3` (compliance_check #13, the deontic verdict).
  - Citation: as the complete query.
- `dora_rts_projects_and_development_status(Profile, Status)`:
  - Status only, from `decide_dora_rts_projects_and_development/2`.
  - Citation: as the complete query.
- `dora_rts_projects_and_development_checklist(Profile, Checklist)`:
  - Justification (#7): a list of `item(Requirement, ItemStatus, cite(Key))`.
  - When the gate is true: `[item(article_16_1_entity_gate, met, cite(eu_reg_2022_2554_art_16_1))]`.
  - When the gate is absent: `[item(article_16_1_entity_gate, unknown([financial_entity_is_article_16_1_entity]), cite(eu_reg_2022_2554_art_16_1))]`.
  - Otherwise, the result of `eval_requirements/4` over the open duties in DUTY ORDER, with `requirement/4`. Each item cites the duty's first citation key; duty 29 cites `eu_reg_2024_1774_art_16_5_a`, and its second key is carried by the outstanding query.
  - On invalid input: `[]`, since the input check is reported by the queries.
  - Citation: per item.
- `dora_rts_projects_and_development_assessment(Profile, Assessment)`:
  - Eligibility (#2): `assessment(dora_entity, Decision, Checklist)`.
  - Normally via `assess/6` with `labels(complete, indeterminate, incomplete)`.
  - When the gate is true: `assessment(dora_entity, simplified_framework_entity, Checklist)`.
  - The assessment Decision equals the complete query's Result whenever that Result is complete or incomplete, and is indeterminate otherwise. The contract query remains authoritative for which key is named.
  - Citation: per checklist item.
- `dora_rts_projects_and_development_what_if(Profile, Key, Value, Result)`:
  - Compliance check of a proposed change (#13): the Result of the complete query on `Profile` with `attribute(Key, Value)` set via `profile_set/3`.
  - Example: 'if we adopt the action plan, are the duties complete?'
  - Citation: as the complete query.
- `dora_rts_projects_and_development_fixture(Name, Profile)` and `dora_rts_projects_and_development_expected(Name, Query, Result, Citations)`: fixtures (section 6).

## 5. Planned reuse (manifest `uses:`)

### formalize_lib

- `profile_get/3`: the only profile reader.
- `profile_set/3`: what_if.
- `check_tri/4`: tri-valued item status for each duty key.
- `eval_requirements/4`: checklist; the injected `requirement/4` has the RequirementId first.
- `assess/6`, `labels/3`, `assessment/3`, `item/3`, `unknown/1`, `unmet/1`: the eligibility view.
- `not_defeated/3`: the gate as defeater of each duty.
- `memberd/2`: deterministic membership.
- `first_applicable/2`: picking the first route where it fits.

### validate_props

- `run_props/1`;
- `prop_totality/3` and `prop_determinism/3`, over generated profiles;
- `prop_citation_complete/3`: every cite in citation_vocabulary;
- `prop_missing_key_coverage/3`: each key, when absent, can be named.

### Modules not used, and why

- `kit/compliance_lib`: the deny-overrides modality lattice adds nothing to a single-modality order with one defeater. The facade gives the compliance verdict directly; this is noted in NOTES.
- `kit/query_combinators` `what_if/5`: it overrides dict keys, while this profile is an attribute list, so `profile_set/3` is used.
- deadline_lib, date_time, rolling_window: there are no dates or plans.
- currency_vocab, vat_category, country: no money or countries.
- `_common` family backbone: no deontic backbone predicate fits the single-condition duty table; nothing is imported.

### Local, domain-specific code

The duty table, condition tests, the 'can still change', 'decides alone' and 'behind' tests, and the input check are local. The input check and the missing-key selection are flagged in NOTES as recurring-module candidates.

## 6. Slice: `dora_rts_projects_and_development.clausal` (the one determination slice)

This slice is self-contained for the legal concept 'duties of RTS Arts 15 and 16 for one entity'.

### Statutory VALUE facts owned here

There are no thresholds, periods or money. The value facts are tables.

#### The duty table

`duty(Position, DutyAtom, ProfileKey, CitationKeys, Condition)` has thirty-three rows in DUTY ORDER. `Condition` is one of:
- `always`,
- `entity_type(central_counterparty)`,
- `entity_type(central_securities_depository)`,
- `trigger(has_ict_systems_developed_or_managed_outside_ict_function)`.

The rows:

| Pos | Duty atom | Profile key | Citation keys | Condition |
|---|---|---|---|---|
| 1 | `ict_project_management_policy` | key 4 | `[eu_reg_2024_1774_art_15_1]` | always |
| 2 | `elements_for_effective_project_management` | key 5 | `[eu_reg_2024_1774_art_15_2]` | always |
| 3 | `ict_project_objectives` | key 6 | `[eu_reg_2024_1774_art_15_3_a]` | always |
| 4 | `ict_project_governance` | key 7 | `[eu_reg_2024_1774_art_15_3_b]` | always |
| 5 | `ict_project_planning` | key 8 | `[eu_reg_2024_1774_art_15_3_c]` | always |
| 6 | `ict_project_risk_assessment` | key 9 | `[eu_reg_2024_1774_art_15_3_d]` | always |
| 7 | `relevant_milestones` | key 10 | `[eu_reg_2024_1774_art_15_3_e]` | always |
| 8 | `change_management_requirements` | key 11 | `[eu_reg_2024_1774_art_15_3_f]` | always |
| 9 | `testing_and_approval_of_requirements` | key 12 | `[eu_reg_2024_1774_art_15_3_g]` | always |
| 10 | `business_information_and_expertise` | key 13 | `[eu_reg_2024_1774_art_15_4]` | always |
| 11 | `reporting_of_projects_to_management_body` | key 14 | `[eu_reg_2024_1774_art_15_5]` | always |
| 12 | `individual_or_aggregated_reporting` | key 15 | `[eu_reg_2024_1774_art_15_5_a]` | always |
| 13 | `periodic_and_event_driven_reporting` | key 16 | `[eu_reg_2024_1774_art_15_5_b]` | always |
| 14 | `acquisition_development_and_maintenance_policy` | key 17 | `[eu_reg_2024_1774_art_16_1]` | always |
| 15 | `security_practices_and_methodologies` | key 18 | `[eu_reg_2024_1774_art_16_1_a]` | always |
| 16 | `identification_of_technical_specifications` | key 19 | `[eu_reg_2024_1774_art_16_1_b_i]` | always |
| 17 | `identification_and_approval_of_security_requirements` | key 20 | `[eu_reg_2024_1774_art_16_1_b_ii]` | always |
| 18 | `measures_against_alteration_and_manipulation` | key 21 | `[eu_reg_2024_1774_art_16_1_c]` | always |
| 19 | `testing_and_approval_procedure` | key 22 | `[eu_reg_2024_1774_art_16_2]` | always |
| 20 | `commensurate_testing_verifying_adequacy` | key 23 | `[eu_reg_2024_1774_art_16_2]` | always |
| 21 | `central_counterparty_parties_in_testing` | key 24 | `[eu_reg_2024_1774_art_16_2]` | `entity_type(central_counterparty)` |
| 22 | `central_securities_depository_parties_in_testing` | key 25 | `[eu_reg_2024_1774_art_16_2]` | `entity_type(central_securities_depository)` |
| 23 | `static_and_dynamic_source_code_reviews` | key 26 | `[eu_reg_2024_1774_art_16_3]` | always |
| 24 | `security_testing_of_internet_exposed_systems` | key 27 | `[eu_reg_2024_1774_art_16_3]` | always |
| 25 | `analysis_of_source_code_vulnerabilities` | key 28 | `[eu_reg_2024_1774_art_16_3_a]` | always |
| 26 | `action_plan_for_vulnerabilities` | key 29 | `[eu_reg_2024_1774_art_16_3_b]` | always |
| 27 | `monitoring_of_action_plan` | key 30 | `[eu_reg_2024_1774_art_16_3_c]` | always |
| 28 | `security_testing_of_software_packages` | key 31 | `[eu_reg_2024_1774_art_16_4]` | always |
| 29 | `only_masked_data_in_non_production` | key 32 | `[eu_reg_2024_1774_art_16_5_a, eu_reg_2024_1774_art_16_6]` | always |
| 30 | `protection_of_data_in_non_production` | key 33 | `[eu_reg_2024_1774_art_16_5_b]` | always |
| 31 | `source_code_integrity_controls` | key 34 | `[eu_reg_2024_1774_art_16_7]` | always |
| 32 | `analysis_of_third_party_and_open_source_code` | key 35 | `[eu_reg_2024_1774_art_16_8]` | always |
| 33 | `user_developed_systems_covered` | key 36 | `[eu_reg_2024_1774_art_16_9]` | `trigger(has_ict_systems_developed_or_managed_outside_ict_function)` |

#### Other tables

- `paragraph_of(CitationKey, ParagraphKey)`: one row per citation key. A paragraph key maps to itself, and each point key maps to its paragraph (section 3).
- `referral_citation(JudgementKey, cite(Key))`: thirty-three rows, exactly as THE LIMBS list. Duties 21 and 22 refer to `eu_reg_2024_1774_art_16_2`; duty 29 refers to `eu_reg_2024_1774_art_16_5_a` only.
- `fixed_citations(Citations)`: the fourteen paragraph cites.
- `gate_citation(cite(eu_reg_2022_2554_art_16_1))`.

### Rules / requirements

- **Defeasible applicability.**
  - `duty_defeated(DutyAtom, Profile)` holds when the gate is true.
  - Each duty's applicability is guarded by `not_defeated(DutyAtom, Profile, duty_defeated)`.
  - Gate handling precedes all duty logic, so the defeater is a guard, never a cut.
- **Condition evaluation.** `condition_state(Condition, Profile, State)`, with State in `{holds, fails, open}`, has three disjoint clauses per condition form, by `profile_get/3` presence and value. `always` always holds.
- **Duty states.**
  - `duty_open(Profile, Duty)`: the condition does not fail.
  - `duty_applies(Profile, Duty)`: the condition holds.
  - `duty_fails(Profile, Duty)`: the duty applies and its key is `false`.
  - `key_not_true(Profile, Key)`: the key is false, unsure or absent.
- **Required.** `required_duties(Profile, Duties)` lists the duties that apply, in order. `required_citations(Duties, Citations)` gives their paragraphs, de-duplicated.
- **Complete.**
  - `some_duty_fails/1` (S1) and `no_open_duty_not_true/1` (S2).
  - `can_still_change_answer(Profile, Key)` implements (S3)(a) for duty keys and (S3)(b) for the type and trigger, with W ranging over the key's value set.
  - `first_named_absent_key(Profile, Key)`: the walk over root_exports order picks the first absent key that can still change the answer and is not behind another absent such key, guarded with `once/1`.
  - `first_referable_unsure_key/2` (S4).
- **Outstanding.**
  - `can_still_change_list(Profile, Key)`: the key of an open duty, or a condition key of an open duty whose key is not true.
  - `first_unsure_open_duty_key/2` (M2).
  - `outstanding_duties/2` (M3), with `duty_own_citations/2`.
- **Pairs.** `inputs_relied_on_pairs(Profile, Pairs)`: every present key as `Key-Value`, in root_exports order, with the value as given.
- **Requirements for the checklist.** `requirement(DutyAtom, Profile, Status, Citation)` has three disjoint clauses:
  - condition holds: Status from `check_tri(Profile, Key, Reason, Status)`;
  - condition open and duty key true: `met`;
  - condition open and key not true: `unknown([ConditionKey])`.
  - Duties whose condition fails are not listed.
- **Verdict clauses.** Each verdict route is one clause, with the ground result folded into the head (C17).

### Verdict atoms of this slice

`complete`, `incomplete`, `simplified_framework_entity`, `none_outstanding`, `required/1` and `outstanding/1`, with the statuses `indeterminate/1`, `needs_legal_review/2` and `input_problems/1`.

### Tests owned by this slice

- **Unit tests, one per duty row:** applies, fails and cites. Each negative test is paired with a positive test.
- **Gate tests:** true, false, absent; with the gate true, other keys are unread even when they are invalid-free.
- **CCP and CSD:** the type tests, including that duty 21 is not named while an always-duty key is absent.
- **Trigger:** the trigger tests.
- **Derogation citation:** duty 29 cites 16(5)(a) and 16(6) in outstanding, and 16(5) and 16(6) in required.
- **Precedence:** a false value beats an absent key in complete; an absent key beats an unsure key.
- **Exactly one solution** for each query, collected with findall and checked with `length/2`.
- **Completion-oracle property:** on small generated profiles, whenever all completions agree, the query gives that answer.

### Predicates SHARED with another slice

None. There is only one slice, so the kernel holds only what the queries module and the facade also need:
- `dora_rts_projects_and_development_contract_key(Position, Key, Type)`: thirty-six rows in root_exports order;
- `dora_rts_projects_and_development_value_has_type(Type, Value)`;
- the input check predicate `dora_rts_projects_and_development_input_problems/2`.

The citations module holds citation_vocabulary rows. The parameters module declares no figures and states so in a comment. The queries module re-exports the three contract queries. The fixtures module holds named profiles with expected results for each of the three queries:
- gate true;
- gate absent;
- all thirty-one non-CCP duties true for a credit institution, giving complete;
- a CCP with duty 21 false, giving incomplete and `outstanding([central_counterparty_parties_in_testing])`;
- the trigger absent with all other keys true, giving indeterminate on the trigger;
- one unsure key, giving needs_legal_review;
- an unknown key, a duplicate key and a wrong type, giving input_problems.
