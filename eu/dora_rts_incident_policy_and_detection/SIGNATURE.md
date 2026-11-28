# SIGNATURE — eu/dora_rts_incident_policy_and_detection

## Contents

- Public query surface
- Verdict status atoms
- Profile keys
- Citation-key atoms
- Public predicates
- Planned reuse (manifest `uses:`)
- Determination slices
- Tests and fixtures
- Totality and determinism claims

## Public query surface

The contract queries each take `PROFILE` and return `RESULT` and `CITATIONS`:

- `rts_incident_policy_and_detection_duties_required/3`
- `rts_incident_policy_and_detection_duties_complete/3`
- `rts_incident_policy_and_detection_duties_outstanding/3`

The input check is `dora_rts_incident_policy_and_detection_input_problems/2`.

The scaffold facade wraps the `complete` query:

- `decide_dora_rts_incident_policy_and_detection(PROFILE, dora_rts_incident_policy_and_detection_verdict(STATUS, CITATIONS))`
- `dora_rts_incident_policy_and_detection_status(PROFILE, STATUS)`

Shared properties:

- `PROFILE` is an attribute list `[attribute(KEY, VALUE), ...]`, read only through `profile_get/3`.
- Every public call yields exactly ONE solution.
- No figures are imported or declared. This order has no thresholds, periods or amounts, so it needs no `constant_value`.
- No date is read. No value is a float, a string or a record.

## Verdict status atoms (replacing `required / permitted / not_applicable`)

### Final answers

| Atom | Meaning |
|---|---|
| `required(DUTIES)` | Arity 1. DUTIES is all seventeen duty atoms in DUTY ORDER. |
| `complete` | Every duty is judged performed. |
| `incomplete` | At least one duty key is `false`. |
| `none_outstanding` | No duty fails. |
| `outstanding(DUTIES)` | Arity 1. DUTIES is the failing duties in DUTY ORDER, non-empty. |
| `simplified_framework_entity` | The gate is `true`: an entity of DORA Art 16(1). |

### Status compounds (CITATIONS always `[]`)

- `indeterminate([KEY])`: exactly one bare key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION)), [inputs_relied_on(PAIRS)])`. An unscored `provenance(CLAUSE, CITATIONS)` item may follow `inputs_relied_on` in the context list.
- `input_problems(PROBLEMS)`. PROBLEMS terms are `duplicate_key/1`, `wrong_type/1` and `unknown_key/1`.

### Facade STATUS

The facade STATUS is the `complete` query's RESULT: `complete`, `incomplete`, `simplified_framework_entity`, or one of the status compounds.

The eligibility mapping (query type #2) uses `labels(complete, indeterminate, incomplete)` in the checklist view.

### Result constructors (exported, never queried)

`required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Profile keys (root_exports and input_contract order)

| # | Key | Type |
|---|---|---|
| 1 | `financial_entity_is_article_16_1_entity` | fact: boolean, the atoms `true` and `false` only |
| 2 | `ict_related_incident_policy_developed_documented_and_implemented` | judgement: `true`, `false` or `unsure` |
| 3 | `ict_related_incident_management_process_documented` | judgement |
| 4 | `list_of_relevant_internal_and_external_contacts_established` | judgement |
| 5 | `technical_organisational_and_operational_incident_management_mechanisms_operated` | judgement |
| 6 | `incident_evidence_retained_for_a_period_no_longer_than_necessary` | judgement |
| 7 | `mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented` | judgement |
| 8 | `incident_evidence_retained_in_a_secure_manner` | judgement |
| 9 | `clear_roles_and_responsibilities_for_detection_and_response_set` | judgement |
| 10 | `factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed` | judgement |
| 11 | `anomalous_activities_identified_and_alerting_tools_implemented` | judgement |
| 12 | `alerts_prioritised_within_expected_resolution_time` | judgement |
| 13 | `information_on_anomalous_activities_recorded_analysed_and_evaluated` | judgement |
| 14 | `alerting_tools_include_automated_alerts_on_data_source_and_log_integrity` | judgement |
| 15 | `records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access` | judgement |
| 16 | `information_on_each_detected_anomalous_activity_logged` | judgement |
| 17 | `criteria_triggering_incident_detection_and_response_considered` | judgement |
| 18 | `criticality_of_affected_services_considered` | judgement |

- No numeric keys and no date keys.
- The attested wrapper is not used: these are plain caller statements (ruling 2 does not apply).
- `true` and `false` are never pinned in verdict_vocabulary or root_exports.

## Citation-key atoms (canonical lexicon scheme; never shortened)

### Gate

- `eu_reg_2022_2554_art_16_1`: DORA Art 16(1), first subparagraph.

### RTS Article 22

- `eu_reg_2024_1774_art_22`: lead words and second subparagraph.
- `eu_reg_2024_1774_art_22_a`: point (a).
- `eu_reg_2024_1774_art_22_b`: point (b).
- `eu_reg_2024_1774_art_22_c`: point (c).
- `eu_reg_2024_1774_art_22_d`: point (d).
- `eu_reg_2024_1774_art_22_e`: point (e).

### RTS Article 23

- `eu_reg_2024_1774_art_23_1`: paragraph 1.
- `eu_reg_2024_1774_art_23_2`: second subparagraph of paragraph 2. It is also the fixed citation of the whole paragraph.
- `eu_reg_2024_1774_art_23_2_a`, `eu_reg_2024_1774_art_23_2_b`, `eu_reg_2024_1774_art_23_2_c`, `eu_reg_2024_1774_art_23_2_d`: paragraph 2, points (a) to (d).
- `eu_reg_2024_1774_art_23_3`, `eu_reg_2024_1774_art_23_4`, `eu_reg_2024_1774_art_23_5`, `eu_reg_2024_1774_art_23_6`: paragraphs 3 to 6.

### Fixed citations

`[cite(eu_reg_2024_1774_art_22), cite(eu_reg_2024_1774_art_23_1), cite(eu_reg_2024_1774_art_23_2), cite(eu_reg_2024_1774_art_23_3), cite(eu_reg_2024_1774_art_23_4), cite(eu_reg_2024_1774_art_23_5), cite(eu_reg_2024_1774_art_23_6)]`

## Public predicates

### Contract queries

- `rts_incident_policy_and_detection_duties_required(Profile, Result, Citations)` reads the gate only. The steps are R0, R-G1, R-G2, R1:
  - R0: input problems give `input_problems(PROBLEMS)` with `[]`.
  - R-G1: gate `true` gives `simplified_framework_entity` with `[cite(eu_reg_2022_2554_art_16_1)]`.
  - R-G2: gate absent gives `indeterminate([financial_entity_is_article_16_1_entity])` with `[]`.
  - R1: otherwise `required(AllSeventeenDuties)` with the FIXED CITATIONS (RTS Art 22, Art 23(1) to (6)).
  - It never refers.
- `rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations)` takes steps S0 to S4:
  - S0, S-G1, S-G2: as for the `required` query.
  - S1: any duty key `false` gives `incomplete` with the FIXED CITATIONS.
  - S2: the first absent duty key in key order gives `indeterminate([Key])` with `[]`.
  - S3: the first unsure duty key gives `needs_legal_review(open_textured(Key, cite(DutyCitation)), [inputs_relied_on(Pairs)])` with `[]`.
  - S4: otherwise `complete` with the FIXED CITATIONS (RTS Art 22, Art 23).
- `rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations)` takes steps M0 to M3:
  - M0, M-G1, M-G2: as above.
  - M1: the first absent duty key gives `indeterminate([Key])`. A `false` key does not end this query.
  - M2: the first unsure key gives `needs_legal_review(...)`.
  - M3: no failing duty gives `none_outstanding` with the FIXED CITATIONS. Otherwise `outstanding(FailingDuties)`, citing each failing duty's citation once (RTS Art 22, Art 23).
- `dora_rts_incident_policy_and_detection_input_problems(Profile, Problems)` is the typed input check (THE INPUT CHECK):
  - PROBLEMS order: for each contract key in key order, `duplicate_key(Key)`, else `wrong_type(Key)`; then `unknown_key(Key)` in order of first occurrence (`==` identity).
  - A profile that is not an attribute list gives `[wrong_type(profile)]`.
  - It never fails and never raises. It lives in kernel.clausal.

### Scaffold facade

- `decide_dora_rts_incident_policy_and_detection(Profile, Verdict)`: `Verdict = dora_rts_incident_policy_and_detection_verdict(Status, Citations)`, where Status and Citations are those of the `complete` query (RTS Art 22, Art 23; DORA Art 16(1)).
- `dora_rts_incident_policy_and_detection_status(Profile, Status)` projects the Status of the decide predicate (RTS Art 22, Art 23; DORA Art 16(1)).
- `dora_rts_incident_policy_and_detection_checklist(Profile, Checklist)` (justification, query type #7) gives one `item(DutyAtom, Status, cite(CitationKey))` per duty, in duty order:
  - Status is `met` (`true`), `unmet(not_performed)` (`false`) or `unknown([Key])` (absent or `unsure`, through `check_tri/4`).
  - It is built by `assess/6` with the requirement closure `dora_rts_incident_policy_and_detection_requirement` and `labels(complete, indeterminate, incomplete)`.
  - With the gate `true`, every item is `item(Duty, inapplicable, cite(eu_reg_2022_2554_art_16_1))`, through the defeater.
  - With input problems, the checklist is `[]`.
  - Citations: RTS Art 22, Art 23 per item.
- `dora_rts_incident_policy_and_detection_what_if(Profile, Key, Value, Status)` overrides one key with `override_key`-style replacement (through `what_if/5` of kit/query_combinators, with the closure `dora_rts_incident_policy_and_detection_status`) and returns the resulting Status. One solution (RTS Art 22, Art 23).
- `dora_rts_incident_policy_and_detection_compliance_check(Profile, Duty, Verdict)` (query type #13): is the proposed action 'omit Duty' allowed in the current state?
  - Each duty is an obligatory norm `nm(Duty, obligatory)` through `compliance_check/7` of kit/compliance_lib, with deny-overrides.
  - Verdict is `forbidden` when the gate is `false` (every duty applies always), `permitted` when the gate is `true` (the norm is defeated; DORA Art 16(1)), and `indeterminate([financial_entity_is_article_16_1_entity])` when the gate is absent.
  - An unknown Duty atom gives `input_problems([unknown_key(Duty)])`.
  - Citation: the duty's own key.

### Fixtures

- `dora_rts_incident_policy_and_detection_fixture(Name, Profile)`: named profiles for tests, examples and what-if (see the fixtures slice below).

## Planned reuse (manifest `uses:`)

| Module | What is used |
|---|---|
| `formalize_lib` | `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_keys/2`, `check_tri/4`, `assess/6`, `eval_requirements/4`, `not_defeated/3`, `labels/3`, `item/3`, `unmet/1`, `unknown/1`, `attribute/2`, `memberd/2`, `not_member/2` |
| `kit/query_combinators` | `what_if/5`, `override_key/4`, `failing_ids/4` (the latter cross-checks the `outstanding` list in tests) |
| `kit/compliance_lib` | `nm/2`, `compliance_check/7` (query type #13) |
| `validate_props` | `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1` (property tests) |

Not used, with reason:

- `kit/deadline_lib`, `library(datetime)`, `kit/rolling_window`: no dates are read.
- `currency_vocab`, `vat_category`, `country`: no money and no place.

The family backbone `_common` (deontic) supplies no predicate here. If it exports a shared `inputs_relied_on` builder, use that instead of the local one.

## Determination slices

### kernel.clausal (shared floor)

kernel.clausal holds ONLY what more than one file needs: the slice, queries.clausal and the facade.

- `dora_rts_incident_policy_and_detection_contract_key(Order, Key, Type)`: eighteen rows. Type is `fact` for key 1 and `judgement` for keys 2 to 18.
- `dora_rts_incident_policy_and_detection_input_problems(Profile, Problems)`, the input check:
  - It first checks for an attribute list: a proper list whose every element is a nonvar `attribute(_, _)`.
  - It then scans the contract keys in order, counting occurrences with `==` key identity.
  - Unknown keys are collected in order of first occurrence, with `==` deduplication.
  - Value typing: `fact` accepts the atoms `true` and `false`; `judgement` accepts `true`, `false` and `unsure`. A nonvar guard comes first, so an unbound value is `wrong_type`.
  - It is cut-free, with exactly one solution.
- `dora_rts_incident_policy_and_detection_inputs_relied_on(Profile, Pairs)`: every present contract key as `Key-Value`, in contract order, with the value as given.

kernel.clausal holds no statutory value facts.

### dora_rts_incident_policy_and_detection.clausal (the one determination slice)

The slice is self-contained for RTS Arts 22 and 23 with the DORA Art 16(1) gate.

**Value facts it owns** (no thresholds, periods or tables of figures):

- `dora_rts_incident_policy_and_detection_duty(Order, Duty, ProfileKey, CitationKey)`: seventeen rows in DUTY ORDER, exactly as in NOTES S1:
  - `duty(1, ict_related_incident_policy, ict_related_incident_policy_developed_documented_and_implemented, eu_reg_2024_1774_art_22)`
  - continuing through
  - `duty(17, consideration_of_criticality_of_affected_services, criticality_of_affected_services_considered, eu_reg_2024_1774_art_23_6)`.
- `dora_rts_incident_policy_and_detection_fixed_citations(Citations)`: the seven-element list.
- `dora_rts_incident_policy_and_detection_gate_citation(cite(eu_reg_2022_2554_art_16_1))`.
- `dora_rts_incident_policy_and_detection_referral(Key, cite(CitationKey), Inputs)`:
  - one row per judgement key;
  - its citation equals that duty's citation;
  - Inputs is all eighteen contract keys.

**Rules and requirements:**

- `dora_rts_incident_policy_and_detection_requirement(Duty, Profile, Status, Citation)`: the assess/6 closure, RequirementId first.
  - Defeasible: the duty holds only when `not_defeated(Duty, Profile, dora_rts_incident_policy_and_detection_defeater)` succeeds.
  - The defeater `dora_rts_incident_policy_and_detection_defeater(Duty, Profile)` is guarded `once(profile_get(Profile, financial_entity_is_article_16_1_entity, true))`. It is cut-free.
  - Three mutually exclusive clauses (`met` / `unmet` / `unknown`) through `check_tri/4` on the duty's key, plus one `inapplicable` clause when the gate is `true`.
  - Unsure and absent both give `unknown([Key])` in the checklist. The contract queries distinguish them.
- Gate classification `gate_state(Profile, State)` in `{article_16_1_entity, other_entity, absent}`: three disjoint clauses.
- `first_failing_duty_exists(Profile)`: some duty key `= false`.
- `first_absent_duty_key(Profile, Key)`: recursion over the duty rows in order with `profile_lacks/2`. It takes the first match only, guarded by `\+` on earlier rows. No cut.
- `first_unsure_duty_key(Profile, Key)`: the same shape for the value `unsure`.
- `failing_duties(Profile, Duties)`: all duty atoms whose key is `false`, in order.
- `citations_of_duties(Duties, Citations)`: the deduplicated `cite/1` list.

Precedence follows THE LIMBS exactly (R*, S*, M*). Each step is a separate clause whose guards exclude every earlier step, with the ground RESULT folded into the head (C17).

**Verdict atoms owned:** `required/1`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`, `simplified_framework_entity`. The status compounds come from the queries.

**Shared with another slice:** nothing. There is only one slice. The input check and the PAIRS builder live in kernel.clausal because queries.clausal and the facade use them too.

### citations.clausal / parameters.clausal

- `citations.clausal` lists the eighteen citation-key atoms of the vocabulary, with their unit ids (for example `eu_reg_2024_1774_art_23_2_b` with `32024R1774#point_023.002_b`).
- `parameters.clausal` stays empty of figures, with a comment saying that no statutory figure exists.

### queries.clausal

queries.clausal holds the three contract queries and the compliance check. Each first calls the kernel input check; when PROBLEMS is non-empty, the head answers `input_problems(Problems)` with `[]`.

### fixtures.clausal

| Fixture | Profile | Expected result |
|---|---|---|
| `article_16_1_entity` | gate `true` | `simplified_framework_entity` |
| `gate_absent` | no gate key | `indeterminate([financial_entity_is_article_16_1_entity])` |
| `all_performed` | gate `false`, 17 keys `true` | `complete` / `none_outstanding` |
| `one_false_others_absent` | gate `false`, key 6 `false` | complete query: `incomplete`; outstanding query: `indeterminate([ict_related_incident_policy_developed_documented_and_implemented])` |
| `two_false` | keys 8 and 18 `false` | `outstanding([secure_retention_of_incident_evidence, consideration_of_criticality_of_affected_services])`, citing `art_22` and `art_23_6` |
| `secure_and_lead_false` | keys 2 and 8 `false` | `outstanding` with `cite(eu_reg_2024_1774_art_22)` once |
| `one_unsure` | key 12 `unsure`, others `true` | `needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(AllEighteenPairs)])` |
| `bad_profile` | not an attribute list | `[wrong_type(profile)]` |
| `wrong_type_gate_unsure` | gate `unsure` | `[wrong_type(financial_entity_is_article_16_1_entity)]` |
| `duplicate_and_unknown` | a contract key twice, plus an unknown key | `[duplicate_key(Key), unknown_key(Unknown)]` |
| `unbound_key_variables` | two distinct unbound keys | two `unknown_key` problems |

## Tests and fixtures (seven test modes)

| Mode | Coverage |
|---|---|
| Per-rule unit | Each duty: `true`, `false`, `unsure`, absent. |
| Precedence | A `false` key beats an absent key in `complete` but not in `outstanding`; absent beats unsure; gate `true` beats everything but input problems. |
| Input check | Every PROBLEMS-ordering rule. |
| Determinism | `findall`/`length` 1 for every query on every fixture. |
| Totality | `prop_totality/3`, `prop_determinism/3`. |
| Citation completeness | `prop_citation_complete/3`, with `bad_citation/1` empty. |
| Missing-key coverage and what-if | `prop_missing_key_coverage/3`; what-if flips `one_unsure` to `complete` / `incomplete`. |

Every `fail` test is paired with a positive test over the same case.

## Totality and determinism claims

For every term Profile, each of the four contract predicates and every facade predicate succeeds exactly once and never raises. There is no cut, `->` or `*->`; `once/1` appears only as the guarded defeater.
