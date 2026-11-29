# SIGNATURE — eu/ai_act/high_risk_requirements

## Public query surface (summary)

The CALLED CONTRACT is three predicates. Their argument shapes are not negotiable.

- `high_risk_requirement_status(Profile, Requirement, AssessmentDate, Result, Citations)`
- `documentation_element_status(Profile, Element, Result, Citations)`
- `high_risk_requirements_input_problems(Profile, Problems)`

The scaffold facade predicates keep their names and delegate to the contract. Their first argument is a CASE term:
- `requirement_case(Profile, Requirement, AssessmentDate)`, or
- `element_case(Profile, Element)`.

A term that is neither gives `input_problems([wrong_type(case)])`.

Totality: every call of every public predicate yields EXACTLY ONE solution and never raises.

Determinism: each answer is yielded once. This holds by construction: the ladder is a cut-free defeasible chain, and each step's defeater is guarded with `once/1`.

The statutory dates are declared once, in the slice, as `constant_value/2`. No figure is imported from another domain.

## Verdict STATUS atoms (replace placeholder `{required, permitted, not_applicable}`)

### RESULT of `high_risk_requirement_status/5`

The final atoms:
- `not_applicable_on_date`
- `not_a_high_risk_ai_system`
- `requirement_does_not_apply`
- `compliance_required_by_31_december_2030`
- `existing_system_without_significant_changes_not_covered`
- `compliance_required_by_2_august_2030`
- `requirement_applies_to_testing_data_sets_only`
- `requirement_applies_and_the_simplified_form_may_be_used`
- `requirement_applies`

### RESULT of `documentation_element_status/4`

The final atoms:
- `element_not_required`
- `element_required_subject_to_an_open_condition`
- `element_required`

### Not-final status compounds

A not-final answer is the compound ITSELF, with Citations `[]`:
- `indeterminate([Key])`: exactly one bare key. The bare atom `indeterminate` is NEVER written.
- `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`: `Pairs` is a list of `Key-Value` pairs in root_exports order.
- `input_problems(Problems)`.

### Problem terms and constructors

Problem terms:
- `unknown_key(Key)`
- `wrong_type(Key)`
- `duplicate_key(Key)`
- `wrong_type(profile)`, `wrong_type(requirement)`, `wrong_type(assessment_date)`, `wrong_type(element)`
- `wrong_type(case)`: facade only.

Exported result constructors, which are never queries:
- `date/3`, `cite/1`, `attribute/2`
- `inputs_relied_on/1`, `open_textured/2`, `provenance/2`
- `indeterminate/1`, `needs_legal_review/2`, `input_problems/1`
- `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`

## Profile keys (root_exports / input_contract order; fourteen)

All values are the atoms `true` or `false`. Judgement keys also take `unsure`. No key is numeric, so no key carries a unit suffix. The assessment day is an ARGUMENT, `date(Year, Month, Day)`, not a key.

| # | Key | Type | Read by |
|---|---|---|---|
| 1 | system_is_a_high_risk_ai_system_listed_in_annex_iii | crisp | requirement |
| 2 | system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i | crisp | requirement |
| 3 | system_listed_under_point_1_a_of_annex_iii | crisp | requirement |
| 4 | used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum | crisp | requirement |
| 5 | union_or_national_law_considers_the_separate_verification_disproportionate | crisp | requirement |
| 6 | uses_techniques_involving_the_training_of_ai_models_with_data | crisp | requirement |
| 7 | provider_is_an_sme_including_a_start_up_or_an_smc | crisp | requirement |
| 8 | component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027 | crisp | requirement |
| 9 | placed_on_the_market_or_put_into_service_before_the_chapter_iii_date | crisp | requirement |
| 10 | significant_changes_in_design_as_from_the_chapter_iii_date | judgement | requirement |
| 11 | intended_to_be_used_by_public_authorities | judgement | requirement |
| 12 | system_is_a_component_of_products | crisp | element |
| 13 | pre_determined_changes_to_the_system_and_its_performance | crisp | element |
| 14 | related_to_a_product_covered_by_annex_i_section_a | crisp | element |

The PROFILE is read ONLY with `formalize_lib:profile_get/3`, after the input check has excluded duplicates.

## Argument atoms

REQUIREMENT (nine):
- `risk_management_system`
- `data_and_data_governance`
- `technical_documentation`
- `record_keeping`
- `minimum_logging_capabilities_for_point_1_a_systems`
- `transparency_and_instructions_for_use`
- `human_oversight`
- `separate_verification_by_at_least_two_natural_persons`
- `accuracy_robustness_and_cybersecurity`

ELEMENT (thirty-seven):
- Annex IV point 1: `annex_iv_point_1_a`, `annex_iv_point_1_b`, `annex_iv_point_1_c`, `annex_iv_point_1_d`, `annex_iv_point_1_e`, `annex_iv_point_1_f`, `annex_iv_point_1_g`, `annex_iv_point_1_h`
- Annex IV point 2: `annex_iv_point_2_a`, `annex_iv_point_2_b`, `annex_iv_point_2_c`, `annex_iv_point_2_d`, `annex_iv_point_2_e`, `annex_iv_point_2_f`, `annex_iv_point_2_g`, `annex_iv_point_2_h`
- Annex IV points 3-9: `annex_iv_point_3`, `annex_iv_point_4`, `annex_iv_point_5`, `annex_iv_point_6`, `annex_iv_point_7`, `annex_iv_point_8`, `annex_iv_point_9`
- Art 11(2): `article_11_2_information_under_annex_i_section_a_legislation`
- Art 13(3): `article_13_3_point_a`, `article_13_3_point_b_i`, `article_13_3_point_b_ii`, `article_13_3_point_b_iii`, `article_13_3_point_b_iv`, `article_13_3_point_b_v`, `article_13_3_point_b_vi`, `article_13_3_point_b_vii`, `article_13_3_point_c`, `article_13_3_point_d`, `article_13_3_point_e`, `article_13_3_point_f`
- Art 15(3): `article_15_3_levels_of_accuracy_and_accuracy_metrics`

## Citation-key atoms (citations.clausal, `citation_vocabulary/1`; canonical lexicon scheme, never shortened)

- Articles:
  - `eu_reg_2024_1689_art_8_1`, `eu_reg_2024_1689_art_9_1`
  - `eu_reg_2024_1689_art_10_1`, `eu_reg_2024_1689_art_10_6`
  - `eu_reg_2024_1689_art_11_1`, `eu_reg_2024_1689_art_11_2`
  - `eu_reg_2024_1689_art_12_1`, `eu_reg_2024_1689_art_12_3`
  - `eu_reg_2024_1689_art_13_1`, `eu_reg_2024_1689_art_13_2`, `eu_reg_2024_1689_art_13_3`
  - `eu_reg_2024_1689_art_14_1`, `eu_reg_2024_1689_art_14_5`
  - `eu_reg_2024_1689_art_15_1`, `eu_reg_2024_1689_art_15_3`
  - `eu_reg_2024_1689_art_111_1`, `eu_reg_2024_1689_art_111_2`
  - `eu_reg_2024_1689_art_113_c`, `eu_reg_2024_1689_art_113_c_i`, `eu_reg_2024_1689_art_113_c_ii`
- Points of Art 13(3):
  - `eu_reg_2024_1689_art_13_3_a`
  - `eu_reg_2024_1689_art_13_3_b_i`, `eu_reg_2024_1689_art_13_3_b_ii`, `eu_reg_2024_1689_art_13_3_b_iii`, `eu_reg_2024_1689_art_13_3_b_iv`, `eu_reg_2024_1689_art_13_3_b_v`, `eu_reg_2024_1689_art_13_3_b_vi`, `eu_reg_2024_1689_art_13_3_b_vii`
  - `eu_reg_2024_1689_art_13_3_c`, `eu_reg_2024_1689_art_13_3_d`, `eu_reg_2024_1689_art_13_3_e`, `eu_reg_2024_1689_art_13_3_f`
- Annex IV:
  - `eu_reg_2024_1689_annex_iv_1_a` through `eu_reg_2024_1689_annex_iv_1_h`
  - `eu_reg_2024_1689_annex_iv_2_a` through `eu_reg_2024_1689_annex_iv_2_h`
  - `eu_reg_2024_1689_annex_iv_3` through `eu_reg_2024_1689_annex_iv_9`
- Referral rows (`referral_row(Query, JudgementKey, CitationKey, Inputs)`):
  - significant_changes_in_design_as_from_the_chapter_iii_date: `eu_reg_2024_1689_art_111_2`
  - intended_to_be_used_by_public_authorities: `eu_reg_2024_1689_art_111_2`
  - Inputs: both judgement keys, in root_exports order.

## Public predicates (one line each)

### Contract

- `high_risk_requirement_status(Profile, Requirement, AssessmentDate, Result, Citations)`: the ladder steps (0)-(10) under the status rule. It answers #3 status_determination, #14 obligation_surfacing and #15 deadline (the transitional atoms). Citations: Arts 8(1), 9(1)-15(1), 111(1), (2), 113(c).
- `documentation_element_status(Profile, Element, Result, Citations)`: element ladder (0)-(3). Citations: Art 11(1), (2), Annex IV, Art 13(3), Art 15(3).
- `high_risk_requirements_input_problems(Profile, Problems)`: the typed input check. Problems is a bare flat list, `[]` when the profile is well-formed. It needs no citation: it is the input contract.

### Facade (package facade, scaffold names kept)

- `decide_high_risk_requirements(Case, high_risk_requirements_verdict(Result, Citations))`: delegates to the contract query named by Case. The verdict term is a facade wrapper only; the contract queries are never wrapped. Citations: as the delegated query.
- `high_risk_requirements_status(Case, Result)`: #3 status_determination. Result is a contract atom or a status compound. Citations: as the delegated query.
- `high_risk_requirements_checklist(Case, Checklist)`: #7 justification.
  - For `requirement_case(Profile, _, Date)`: the list `item(Requirement, Result, Citations)` for all nine requirements, in contract order, built with `formalize_lib:eval_requirements/4` over `requirement/4`.
  - For `element_case(Profile, _)`: the list for all thirty-seven elements.
  - Every item carries its `cite(...)` list. A not-final item has `[]`, as the contract says.
- `high_risk_requirements_what_if(Case, Key, Value, Result)`: the Result of Case with `attribute(Key, Value)` overriding the profile through `formalize_lib:profile_set/3`. An override that makes the profile malformed gives `input_problems(...)`. Citations: as the delegated query.
- `high_risk_requirements_obligations(Case, Requirements)`: #14 obligation_surfacing. It gives, for `requirement_case`, the requirement atoms whose Result is one of these, in contract order:
  - `requirement_applies`
  - `requirement_applies_to_testing_data_sets_only`
  - `requirement_applies_and_the_simplified_form_may_be_used`
  - `compliance_required_by_31_december_2030`
  - `compliance_required_by_2_august_2030`

  The Requirement argument of the Case is ignored. A case with input problems gives `input_problems(...)`.
- `high_risk_requirements_deadline(Case, Deadline, Citations)`: #15 deadline. Deadline is one of:
  - `date(2030, 12, 31)` for `compliance_required_by_31_december_2030`;
  - `date(2030, 8, 2)` for `compliance_required_by_2_august_2030`;
  - the Chapter III date for `not_applicable_on_date`: `date(2027, 12, 2)` or `date(2028, 8, 2)`, and for an unclassified system before 2 December 2027, `date(2027, 12, 2)`;
  - the atom `no_deadline` for every other final Result;
  - the not-final status compound itself.

  Consequence of missing the date: the requirement applies from that day (reading (2), (10), (11)). Citations: those of the Result.
- `high_risk_requirements_fixture(Name, Case)`: the named fixture cases (fixtures.clausal).

## Planned reuse (manifest `uses:`)

- `formalize_lib`:
  - `profile_get/3`: the only profile reader.
  - `profile_set/3`: used by what-if.
  - `not_defeated/3`: the defeasible ladder. A step fires only when `not_defeated(Step, Query, earlier_step_met)` holds, with the defeater guarded by `once/1`.
  - `eval_requirements/4`, `item/3`: the checklist. There is no hand-rolled findall row helper (R1).
  - `attribute/2`.
- `kit/deadline_lib`: `month_last_day/3`, the real-calendar-day check (proleptic Gregorian, years 1-9999).
- `validate_props`: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- Not used, with the reason:
  - `assess/6`: the met/unmet/unknown lattice does not fit a nine-valued ladder.
  - `compliance_lib`: no modality conflict.
  - `query_combinators:what_if/5`: it is Dict-based, and the profile is an attribute list.
  - `library(datetime)` date/4: construction would raise on invalid days. The input check must never raise.

## Layout (do not restructure)

`kernel -> citations -> parameters -> high_risk_requirements -> queries -> fixtures -> package facade`

- **kernel.clausal**: only what is SHARED between the slice and the query/facade layer.
  - `high_risk_requirements_input_problems/2`, with its helpers. The helpers are an attribute-list test with `nonvar` per element, an `==`-identity member test, and contract-key-order duplicate and wrong_type scans.
  - `real_calendar_day/1`: ground, integer arguments, `1 =< Y =< 9999`, `1 =< M =< 12`, `1 =< D =< LastDay` from `month_last_day/3`.
  - `day_key/2`: `Y*10000 + M*100 + D`, valid days only.
  - `day_before/2`: compares day keys.
  - The generic status-rule engine `status_rule(Query, Profile, Ladder, QueryKeys, Result, Citations)`. It covers completions, `matters`, `behind`, and S1/S2/S3. `Ladder` is a closure called with `(CompleteProfile, Result, Citations)`. Citations are compared as `sort/2` sets.
- **citations.clausal**: `citation_vocabulary/1` for every key above. It also holds the `referral_row/4` facts.
- **parameters.clausal**: the typed `input_contract` (key, type) in root_exports order, and `root_exports`. It holds NO statutory figures: those live in the slice.
- **queries.clausal**: the contract predicates. Each runs step (0) and then `status_rule` over the slice ladder.
- **fixtures.clausal**, **package facade**: as listed above.

## Slice: high_risk_requirements.clausal

### Statutory VALUE facts owned (declared once, read with `#Name`)

- `:- constant_value(chapter_iii_annex_iii_application_date, date(2027, 12, 2)).`: Art 113(c)(i).
- `:- constant_value(chapter_iii_annex_i_application_date, date(2028, 8, 2)).`: Art 113(c)(ii).
- `:- constant_value(annex_x_compliance_date, date(2030, 12, 31)).`: Art 111(1).
- `:- constant_value(public_authorities_compliance_date, date(2030, 8, 2)).`: Art 111(2), second sentence.
- `:- constant_value(annex_x_placement_cutoff_date, date(2027, 8, 2)).`: Art 111(1). Informational only: the caller states the key against this date.

Tables (facts in this file):
- `requirement_atom/1` (9)
- `requirement_citations/2`
- `not_applying_citations/2` (the 2 point 1(a) requirements)
- `element_atom/1` (37)
- `element_citations/2`
- `element_condition_key/2` (4 rows: 1_f, 2_f, 11_2, 13_3_c)
- `open_element/1` (7 rows)

### Rules (ladder of a COMPLETE profile)

Each rule is one clause with the RESULT folded into the head (C17), one clause per disjoint route. A rule fires when its test is MET and `not_defeated/3` shows that no earlier step's test is MET (guarded `once/1`).

Requirement ladder `requirement_ladder(Requirement, AssessmentDate, CompleteProfile, Result, Citations)`:

| Step | Test | Result | Citations |
|---|---|---|---|
| (1) | date before 2027-12-02 | `not_applicable_on_date` | art_113_c, art_113_c_i, art_113_c_ii |
| (2) | NOT HIGH-RISK | `not_a_high_risk_ai_system` | art_8_1 |
| (3) | ANNEX I ONLY and date before 2028-08-02 | `not_applicable_on_date` | art_113_c, art_113_c_ii |
| (4) | NOT-APPLYING test of the requirement (logging; separate verification incl. the both-conditions exception) | `requirement_does_not_apply` | art_12_3 / art_14_5 |
| (5) | ANNEX X test (key true and date before 2030-12-31) | `compliance_required_by_31_december_2030` | art_111_1 + requirement citations |
| (6) | NOT COVERED test | `existing_system_without_significant_changes_not_covered` | art_111_2 |
| (7) | PUBLIC AUTHORITIES test (date before 2030-08-02) | `compliance_required_by_2_august_2030` | art_111_2 + requirement citations |
| (8) | data governance, no training | `requirement_applies_to_testing_data_sets_only` | art_8_1, art_10_6 |
| (9) | technical documentation, SME/SMC | `requirement_applies_and_the_simplified_form_may_be_used` | art_8_1, art_11_1 |
| (10) | otherwise | `requirement_applies` | requirement citations |

Element ladder `element_ladder(Element, CompleteProfile, Result, Citations)`:

| Step | Test | Result |
|---|---|---|
| (1) | the element's condition key is false | `element_not_required` |
| (2) | the element is an open element | `element_required_subject_to_an_open_condition` |
| (3) | otherwise | `element_required` |

The element ladder always cites the element citations.

Query keys handed to the kernel `status_rule`:
- for the requirement query: keys 1-11;
- for the element query: keys 12-14.

The Requirement and Element atoms never select the key set.

### Worked status-rule checks (become tests)

1. **Missing key.**
   - Case: `[]`, `technical_documentation`, `date(2028, 1, 1)`.
   - Answer: `indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii])`.
   - Why: it matters in both values of the Annex I key, so it is not behind it.
2. **Settled despite absent keys.**
   - Case: Annex III `true`, point 1(a) `false`, `minimum_logging_capabilities_for_point_1_a_systems`, `date(2029, 1, 1)`.
   - Answer: `requirement_does_not_apply` with `[cite(eu_reg_2024_1689_art_12_3)]`.
3. **Referral.**
   - Case: every crisp key set; Annex X `false`; placed before the Chapter III date `true`; significant changes `unsure`; public authorities `false`; `human_oversight`; `date(2029, 1, 1)`.
   - Answer: `needs_legal_review(open_textured(significant_changes_in_design_as_from_the_chapter_iii_date, cite(eu_reg_2024_1689_art_111_2)), [inputs_relied_on([significant_changes_in_design_as_from_the_chapter_iii_date-unsure, intended_to_be_used_by_public_authorities-false])])`.
   - Case: the same as check 3, but with the public authorities key absent.
   - Answer: `indeterminate([intended_to_be_used_by_public_authorities])`.
   - Why: a missing key is named before an unsure judgement is referred.

### Verdict atoms of this slice

The nine requirement RESULT atoms and the three element RESULT atoms listed above.

### Shared with another slice

This slice shares none of its statutory content with another slice. It CONSUMES from the kernel:
- `real_calendar_day/1`
- `day_before/2`
- `status_rule/6`
- `high_risk_requirements_input_problems/2`

## Tests (seven modes; v2 manifest)

1. **unit**: every ladder step, with a positive test and a paired negative over the same case.
2. **boundary**:
   - 2027-12-01 / 2027-12-02
   - 2028-08-01 / 2028-08-02
   - 2030-08-01 / 2030-08-02
   - 2030-12-30 / 2030-12-31
   - 2000-02-29 valid; 1500-02-29 and 1900-02-29 are input problems
   - Y 0 and Y 10000 are input problems
3. **status rule**: the worked checks 1-4, and the behind test.
4. **input check**:
   - duplicates and their order;
   - unknown keys: non-atom, unbound, repeated;
   - an unbound value;
   - a partial list;
   - a non-attribute element;
   - an unbound Requirement, Element or Date.
5. **citation completeness**: `prop_citation_complete/3` with `bad_citation/1`.
6. **totality and determinism**: `prop_totality/3` and `prop_determinism/3` over the generated cases. Exactly one solution per call.
7. **facade**: the checklist, what-if, obligations and deadline predicates, and the fixtures.
