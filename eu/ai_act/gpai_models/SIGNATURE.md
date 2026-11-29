# SIGNATURE — eu/ai_act/gpai_models

## Public query surface (summary)

### The scored contract

The contract is five predicates. Each yields exactly ONE solution for every call.

| Predicate | What it answers |
|---|---|
| `systemic_risk_classification_status/4` | whether the model has systemic risk on a day |
| `systemic_risk_notification_status/5` | whether the notification came within the time limit |
| `provider_obligation_status/5` | whether one obligation applies on a day |
| `documentation_elements/3` | the Annex XI and Annex XII element lists |
| `gpai_models_input_problems/2` | the input check of a profile |

### The scaffold facade

The facade keeps the scaffold names and wraps the contract, adding no rule:

- `decide_gpai_models/2`
- `gpai_models_status/2`
- `gpai_models_checklist/2`
- `gpai_models_what_if/4`
- the fixtures

Its first argument is a QUERY term, because the dates and the obligation are arguments, never profile keys:

- `classification(PROFILE, ASSESSMENT_DATE)`
- `notification(PROFILE, TRIGGER_DATE, NOTIFICATION_DATE)`
- `obligation(PROFILE, OBLIGATION, ASSESSMENT_DATE)`
- `documentation(DOCUMENT)`

### The profile

PROFILE is `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`.

- The ten keys are listed below.
- Dates are ground `date(Year, Month, Day)` terms.
- Statutory figures are declared once, as integer `constant_value` facts inside the slice.
- Nothing is imported from another domain.

### Totality and determinism

- Every query has exactly one solution, `input_problems` included, and never raises.
- There is no cut and no if-then-else.
- Each route is a separate clause with its ground RESULT in the head.
- Defeaters are guarded with `once/1`.

## Verdict STATUS atoms (replace placeholder `{required, permitted, not_applicable}`)

**`systemic_risk_classification_status/4`**

- `not_applicable_on_date`
- `not_a_general_purpose_ai_model`
- `general_purpose_ai_model_with_systemic_risk`
- `general_purpose_ai_model_without_systemic_risk`

**`systemic_risk_notification_status/5`**

- `not_a_general_purpose_ai_model`
- `no_notification_duty`
- `notification_after_the_time_limit`
- `notification_within_the_time_limit`

**`provider_obligation_status/5`**

- `not_applicable_on_date`
- `not_a_general_purpose_ai_model`
- `obligation_does_not_apply`
- `compliance_required_by_2_august_2027`
- `obligation_applies`

**Not-final status compounds (all three status queries; CITATIONS always `[]`)**

- `indeterminate([KEY])`. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITE)), [inputs_relied_on(PAIRS)])`. An unscored trailing `provenance(CLAUSE, CITATIONS)` is optional.
- `input_problems(PROBLEMS)`

**`documentation_elements/3`**

ELEMENTS is a list of element atoms, or `input_problems([wrong_type(document)])`.

**Result constructors (exported, never queried)**

`date/3`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Profile keys

The keys are listed in root_exports and input_contract order, which is also the DECISION ORDER.

| # | Key | Type | Read by |
|---|---|---|---|
| 1 | `general_purpose_ai_model` | judgement: `true`, `false` or `unsure` | classification, notification, obligation |
| 2 | `used_for_research_development_or_prototyping_before_being_placed_on_the_market` | crisp: `true` or `false` | classification, obligation |
| 3 | `cumulative_training_computation_in_floating_point_operations` | `non_negative_integer`, any size; unit: floating-point operations | classification, notification, obligation |
| 4 | `high_impact_capabilities` | judgement | classification, notification, obligation |
| 5 | `designated_by_a_commission_decision_as_a_model_with_systemic_risk` | crisp | classification, obligation |
| 6 | `commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks` | crisp | classification, obligation |
| 7 | `released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution` | judgement | obligation |
| 8 | `parameters_weights_architecture_and_usage_information_made_publicly_available` | crisp | obligation |
| 9 | `provider_established_in_a_third_country` | crisp | obligation |
| 10 | `placed_on_the_market_before_2_august_2025` | crisp | notification, obligation |

**THE QUERY'S KEYS**

- classification: keys 1 to 6;
- notification: keys 1, 3, 4 and 10;
- obligation: keys 1 to 10, the same for every OBLIGATION.

**Argument atoms**

OBLIGATION is one of:

- `technical_documentation`
- `information_for_downstream_providers`
- `copyright_policy`
- `training_content_summary`
- `cooperation_with_authorities`
- `authorised_representative`
- `model_evaluation`
- `systemic_risk_assessment_and_mitigation`
- `serious_incident_reporting`
- `cybersecurity_protection`

DOCUMENT is one of:

- `technical_documentation`
- `additional_technical_documentation_for_models_with_systemic_risk`
- `information_for_downstream_providers`

## Citation-key atoms (canonical lexicon; never shortened)

**Definition, classification and notification**

- `eu_reg_2024_1689_art_3_63`
- `eu_reg_2024_1689_art_51_1`, `eu_reg_2024_1689_art_51_1_a`, `eu_reg_2024_1689_art_51_1_b`, `eu_reg_2024_1689_art_51_2`
- `eu_reg_2024_1689_art_52_1`, `eu_reg_2024_1689_art_52_2`, `eu_reg_2024_1689_art_52_3`, `eu_reg_2024_1689_art_52_4`

**Obligations**

- `eu_reg_2024_1689_art_53_1`, `eu_reg_2024_1689_art_53_1_a`, `eu_reg_2024_1689_art_53_1_b`, `eu_reg_2024_1689_art_53_1_b_i`, `eu_reg_2024_1689_art_53_1_b_ii`, `eu_reg_2024_1689_art_53_1_c`, `eu_reg_2024_1689_art_53_1_d`
- `eu_reg_2024_1689_art_53_2`, `eu_reg_2024_1689_art_53_3`
- `eu_reg_2024_1689_art_54_1`, `eu_reg_2024_1689_art_54_2`, `eu_reg_2024_1689_art_54_6`
- `eu_reg_2024_1689_art_55_1`, `eu_reg_2024_1689_art_55_1_a`, `eu_reg_2024_1689_art_55_1_b`, `eu_reg_2024_1689_art_55_1_c`, `eu_reg_2024_1689_art_55_1_d`

**Dates**

- `eu_reg_2024_1689_art_111_3`
- `eu_reg_2024_1689_art_113_b`

**Annex XI**

- `eu_reg_2024_1689_annex_xi`
- `eu_reg_2024_1689_annex_xi_section_1`
- `eu_reg_2024_1689_annex_xi_section_1_1`, `eu_reg_2024_1689_annex_xi_section_1_1_a`, `eu_reg_2024_1689_annex_xi_section_1_1_b`, `eu_reg_2024_1689_annex_xi_section_1_1_c`, `eu_reg_2024_1689_annex_xi_section_1_1_d`, `eu_reg_2024_1689_annex_xi_section_1_1_e`, `eu_reg_2024_1689_annex_xi_section_1_1_f`
- `eu_reg_2024_1689_annex_xi_section_1_2`, `eu_reg_2024_1689_annex_xi_section_1_2_a`, `eu_reg_2024_1689_annex_xi_section_1_2_b`, `eu_reg_2024_1689_annex_xi_section_1_2_c`, `eu_reg_2024_1689_annex_xi_section_1_2_d`, `eu_reg_2024_1689_annex_xi_section_1_2_e`
- `eu_reg_2024_1689_annex_xi_section_2`, `eu_reg_2024_1689_annex_xi_section_2_1`, `eu_reg_2024_1689_annex_xi_section_2_2`, `eu_reg_2024_1689_annex_xi_section_2_3`

**Annex XII**

- `eu_reg_2024_1689_annex_xii`
- `eu_reg_2024_1689_annex_xii_1`, `eu_reg_2024_1689_annex_xii_1_a`, `eu_reg_2024_1689_annex_xii_1_b`, `eu_reg_2024_1689_annex_xii_1_c`, `eu_reg_2024_1689_annex_xii_1_d`, `eu_reg_2024_1689_annex_xii_1_e`, `eu_reg_2024_1689_annex_xii_1_f`, `eu_reg_2024_1689_annex_xii_1_g`, `eu_reg_2024_1689_annex_xii_1_h`
- `eu_reg_2024_1689_annex_xii_2`, `eu_reg_2024_1689_annex_xii_2_a`, `eu_reg_2024_1689_annex_xii_2_b`, `eu_reg_2024_1689_annex_xii_2_c`

**Where they live**

- `citations.clausal` holds `citation_vocabulary/1` facts for exactly these atoms, each with its pinned unit id (for example `02024R1689-20260727#parag_051.002`).
- `parameters.clausal` keeps its scaffold file but declares no statutory figure; the slice owns them.

**Referral rows (`referral(Query, JudgementKey, Citation)`)**

| Queries | Judgement key | Citation |
|---|---|---|
| classification, notification, obligation | `general_purpose_ai_model` | `eu_reg_2024_1689_art_3_63` |
| classification, notification, obligation | `high_impact_capabilities` | `eu_reg_2024_1689_art_51_1_a` |
| obligation (every OBLIGATION) | `released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution` | `eu_reg_2024_1689_art_53_2` |

The `inputs` of each row are the judgement keys among THE QUERY'S KEYS, in root_exports order.

## Public predicates

### The scored contract

- `systemic_risk_classification_status(Profile, AssessmentDate, Result, Citations)`: Is the model a general-purpose AI model with systemic risk on AssessmentDate? Steps (0) to (4) of THE LIMBS, then THE STATUS RULE. Cites Art 3(63), Art 51(1), (1)(a), (1)(b) and (2), Art 52(2), (3) and (4), and Art 113(b).
- `systemic_risk_notification_status(Profile, TriggerDate, NotificationDate, Result, Citations)`: Was the Art 52(1) notification within the two-week outer limit? THE LATE TEST includes the Art 111(3) transitional rule. Cites Art 3(63), Art 51(1)(a) and (2), Art 52(1), Art 111(3) and Art 113(b).
- `provider_obligation_status(Profile, Obligation, AssessmentDate, Result, Citations)`: Does one of the ten obligations apply on AssessmentDate? Takes THE EXCEPTION TEST, then the transitional step, then 'applies'. Cites Art 53(1) and its points, Art 53(2) and (3), Art 54(1), (2) and (6), Art 55(1) and its points, Art 51(1), Art 111(3) and Art 113(b).
- `documentation_elements(Document, Elements, Citations)`: The fixed lists of minimum elements, in Annex order. Cites Annex XI Sections 1 and 2 and Annex XII, with every point.
- `gpai_models_input_problems(Profile, Problems)`: THE INPUT CHECK. Gives a bare list of problems in this order:
  1. `duplicate_key` or `wrong_type`, per contract key in contract order;
  2. then `unknown_key`, in order of first occurrence;
  3. `[wrong_type(profile)]` alone for a non-attribute-list.

  The input contract (no provision cited).

### Element atoms of documentation_elements/3 (pinned names; one line each)

These eighteen names are the element atoms the scorer reads VERBATIM in the ELEMENTS list of `documentation_elements/3`. Each is a bare atom in that list (never a compound in the scored output); the line form `name(Document)` below states the DOCUMENT lists the atom belongs to, as the slice's `element_of(Document, Element)` membership reading of THE ELEMENT LISTS. Spelled exactly; never renamed, abbreviated or folded.

- `intended_tasks_and_type_and_nature_of_ai_systems_for_integration(Document)`: the tasks the model is intended to perform and the type and nature of AI systems it can be integrated in; Document technical_documentation or information_for_downstream_providers. Cites `eu_reg_2024_1689_annex_xi_section_1_1_a`, `eu_reg_2024_1689_annex_xii_1_a`.
- `acceptable_use_policies(Document)`: the acceptable use policies applicable; Document technical_documentation or information_for_downstream_providers. Cites `eu_reg_2024_1689_annex_xi_section_1_1_b`, `eu_reg_2024_1689_annex_xii_1_b`.
- `date_of_release_and_methods_of_distribution(Document)`: the date of release and methods of distribution; Document technical_documentation or information_for_downstream_providers. Cites `eu_reg_2024_1689_annex_xi_section_1_1_c`, `eu_reg_2024_1689_annex_xii_1_c`.
- `architecture_and_number_of_parameters(Document)`: the architecture and number of parameters; Document technical_documentation or information_for_downstream_providers. Cites `eu_reg_2024_1689_annex_xi_section_1_1_d`, `eu_reg_2024_1689_annex_xii_1_f`.
- `modality_and_format_of_inputs_and_outputs(Document)`: the modality (e.g. text, image) and format of inputs and outputs; Document technical_documentation or information_for_downstream_providers. Cites `eu_reg_2024_1689_annex_xi_section_1_1_e`, `eu_reg_2024_1689_annex_xii_1_g`.
- `licence(Document)`: the licence (for the model); Document technical_documentation or information_for_downstream_providers. Cites `eu_reg_2024_1689_annex_xi_section_1_1_f`, `eu_reg_2024_1689_annex_xii_1_h`.
- `technical_means_required_for_integration(Document)`: the technical means (instructions of use, infrastructure, tools) required for integration into AI systems; Document technical_documentation or information_for_downstream_providers. Cites `eu_reg_2024_1689_annex_xi_section_1_2_a`, `eu_reg_2024_1689_annex_xii_2_a`.
- `design_specifications_of_the_model_and_training_process(Document)`: the design specifications of the model and training process, methodologies, key design choices and rationale; Document technical_documentation. Cites `eu_reg_2024_1689_annex_xi_section_1_2_b`.
- `detailed_information_on_training_testing_and_validation_data(Document)`: information on the training, testing and validation data, with type, provenance, curation, data points and bias-detection measures (where applicable); Document technical_documentation. Cites `eu_reg_2024_1689_annex_xi_section_1_2_c`.
- `computational_resources_used_for_training(Document)`: the computational resources used to train the model (e.g. floating-point operations), training time and related details; Document technical_documentation. Cites `eu_reg_2024_1689_annex_xi_section_1_2_d`.
- `known_or_estimated_energy_consumption(Document)`: known or estimated energy consumption of the model; Document technical_documentation. Cites `eu_reg_2024_1689_annex_xi_section_1_2_e`.
- `evaluation_strategies_and_results(Document)`: a detailed description of the evaluation strategies, including results, criteria, metrics and the methodology on limitations; Document additional_technical_documentation_for_models_with_systemic_risk. Cites `eu_reg_2024_1689_annex_xi_section_2_1`.
- `adversarial_testing_and_model_adaptation_measures(Document)`: where applicable, the measures for internal and/or external adversarial testing (e.g. red teaming) and model adaptations, including alignment and fine-tuning; Document additional_technical_documentation_for_models_with_systemic_risk. Cites `eu_reg_2024_1689_annex_xi_section_2_2`.
- `system_architecture(Document)`: where applicable, the system architecture explaining how software components build or feed into each other; Document additional_technical_documentation_for_models_with_systemic_risk. Cites `eu_reg_2024_1689_annex_xi_section_2_3`.
- `interaction_with_hardware_or_software_outside_the_model(Document)`: how the model interacts, or can be used to interact, with hardware or software not part of the model (where applicable); Document information_for_downstream_providers. Cites `eu_reg_2024_1689_annex_xii_1_d`.
- `versions_of_relevant_software(Document)`: the versions of relevant software related to the use of the model (where applicable); Document information_for_downstream_providers. Cites `eu_reg_2024_1689_annex_xii_1_e`.
- `modality_format_and_maximum_size_of_inputs_and_outputs(Document)`: the modality and format of inputs and outputs and their maximum size (e.g. context window length); Document information_for_downstream_providers. Cites `eu_reg_2024_1689_annex_xii_2_b`.
- `information_on_training_testing_and_validation_data(Document)`: information on the training, testing and validation data (where applicable), type, provenance and curation methodologies; Document information_for_downstream_providers. Cites `eu_reg_2024_1689_annex_xii_2_c`.

### Facade

- `decide_gpai_models(Query, gpai_models_verdict(Status, Citations))`: dispatches the QUERY term to the matching contract predicate.
  - Status is that predicate's RESULT and Citations its CITATIONS.
  - For `documentation(Document)`, Status is the ELEMENTS list or its `input_problems`.
  - Citations are the same as the wrapped query's.
- `gpai_models_status(Query, Status)`: the Status of `decide_gpai_models/2` only. Citations are the same as the wrapped query's.
- `gpai_models_checklist(Query, Checklist)`: the justification (#7). Checklist is a list of `item(StepId, Status, cite(Key))`, one item per ladder step reached.
  - Each Status is `met`, `unmet(Reason)` or `unknown(Keys)`.
  - Every item, met ones included, carries its citation.
  - Built with `formalize_lib:eval_requirements/4` over the slice's `requirement/4`; the item builder is never hand-rolled.
- `gpai_models_what_if(Query, Key, Value, Status)`: the Status after overriding Key with Value in the query's profile.
  - The override uses `formalize_lib:profile_set/3`.
  - The rerun uses `kit/query_combinators:what_if/5` with the closure `gpai_models_status_of(Query)`.
- `fixtures.clausal` exports `gpai_models_fixture(Name, Query, ExpectedStatus, ExpectedCitations)` rows covering:
  - every RESULT of every query;
  - the boundaries:
    - computation 10^25 against 10^25 + 1;
    - 2025-08-01 against 2025-08-02;
    - the TWO-WEEK DAY against the day after it;
    - 2027-08-01 against 2027-08-02 and the day after 2027-08-02;
  - the trigger before 2 August 2025, which gives the TWO-WEEK DAY 2025-08-16;
  - notification earlier than trigger;
  - each `indeterminate` key;
  - each referral;
  - each input-problem shape, including duplicate, unbound value, non-atom key, partial list, and a profile that is an unbound variable.

### Query types served

| Query type | Served by |
|---|---|
| #3 status_determination | `systemic_risk_classification_status/4` |
| #14 obligation_surfacing | `provider_obligation_status/5` |
| #15 deadline | `systemic_risk_notification_status/5` (plus the TWO-WEEK DAY helper, exported for the checklist) |
| #1 factual_lookup | `documentation_elements/3` |
| #7 justification | `gpai_models_checklist/2` |

## Planned reuse (manifest `uses:`)

**`formalize_lib`**

- `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3` and `profile_keys/2`.
- `check_true/4`, `check_false/4` and `check_tri/4`, for tri-valued judgement items in the checklist.
- `eval_requirements/4`, `item/3`, `unmet/1`, `unknown/1` and `attribute/2`.
- `not_defeated/3`, for the exception defeaters.
- `memberd/2` and `not_member/2`.

**`kit/deadline_lib`**

- `deadline/4`, as `deadline(eu_reg_2024_1689_art_52_1, #notification_period_days, StartDay, TwoWeekDay)`.
- `date_before/2` and `date_after/2`, for every calendar comparison. These wrap `library(datetime)`, so there are no hand-rolled day counts and no `@<` on compounds whose arguments compare as strings.
- `month_last_day/3`, for the real-calendar-day check.

**`kit/query_combinators`**

- `what_if/5`.

**`validate_props`**

- `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2` and `prop_missing_key_coverage/3`, used in the tests.

**Not used**

- `kit/compliance_lib`. The deontic answer here is 'applies or does not apply', not a modality lattice. Recorded so the choice is visible.

**Local helper**

- `gpai_models_later_date/3`, the later of two dates. It is flagged in NOTES as a kit candidate.

## Slice: gpai_models.clausal

This is the only determination slice. It is self-contained: value facts, tests, ladders, status rule, checklist and verdict.

### Value facts owned (integer `constant_value` facts; never inlined)

- `:- constant_value(high_impact_presumption_threshold_floating_point_operations, 10000000000000000000000000).` (Art 51(2); strictly greater.)
- `:- constant_value(notification_period_days, 14).` (Art 52(1), two weeks.)
- Dates, as ground facts:
  - `chapter_five_application_date(date(2025, 8, 2))` (Art 113(b));
  - `transitional_compliance_date(date(2027, 8, 2))` (Art 111(3)).
- Tables:
  - `obligation_atom/1`, ten rows;
  - `document_atom/1`, three rows;
  - `exception_test_of(Obligation, TestName)`, ten rows: `open_source_without_systemic_risk`, `none`, `open_source_or_union_establishment`, or `no_systemic_risk`;
  - `applying_citations(Obligation, Citations)`, ten rows, exactly as THE APPLYING CITATIONS;
  - `not_applying_citations(Obligation, Citations)`, seven rows, exactly as THE NOT-APPLYING CITATIONS;
  - `element_list(Document, Elements, Citations)`, three rows, exactly as THE ELEMENT LISTS, holding the eighteen element atoms listed under Element atoms of documentation_elements/3;
  - the referral rows above.

### Rules / requirements

**Named tests**

Each named test is evaluated on a COMPLETE profile and gives `met` or `failed`:

- `general_purpose_ai_model_test`: ALL of (`general_purpose_ai_model true`, the research key `false`).
- `high_impact_test`: ANY of (computation `>` `#high_impact_presumption_threshold_floating_point_operations`, `high_impact_capabilities true`).
- `systemic_risk_test`: ANY of (designation `true`, ALL of (`high_impact_test`, accepted arguments `false`)).
- `open_source_test`: ALL of (licence `true`, publicly available `true`).
- `late_test`: ALL of (NotificationDate after the TWO-WEEK DAY, ANY of (placed before 2 August 2025 `false`, NotificationDate after 2027-08-02)).

The TWO-WEEK DAY is `deadline/4` applied to `gpai_models_later_date(TriggerDate, date(2025, 8, 2))` plus 14.

**Ladders**

- `classification_answer(CompleteProfile, Date, Result, Citations)`, `notification_answer/5` and `obligation_answer/5` are the ladders of THE LIMBS.
- There is one clause per disjoint route, with the ground RESULT and CITATIONS in the head.
- Each later step is guarded by the failure of the earlier tests, written as explicit `failed` outcomes, not by negation-as-failure plus cut.
- The exception step is a defeater: `obligation_defeated(Obligation, Profile)` is wrapped in `once/1` and consulted through `not_defeated/3` for the transitional and applying routes. This keeps exactly one solution when two defeaters hold together (open source plus Union establishment).

**Step (0) argument checks**

- `real_calendar_date/1`: Y, M and D are integers, Y is from 1 to 9999, M is from 1 to 12, and D is from 1 to `month_last_day`.
- `wrong_type(obligation)`, `wrong_type(assessment_date)`, `wrong_type(trigger_date)` and `wrong_type(notification_date)`, including notification earlier than trigger, appended after the profile problems in the stated order.

**THE STATUS RULE: `resolve_status(Query, KeysInOrder, Result, Citations)`**

1. Build the value domain of each key:
   - absent crisp or judgement key: `[true, false]`;
   - unsure judgement: `[true, false]`;
   - absent integer key: the representatives `[10000000000000000000000000, 10000000000000000000000001]`;
   - present key: its given value.
2. Compute every completion and its answer. There are at most 2^10 completions; answers are collected with `findall`.
3. Apply the first rule that fits:
   - **S1:** if all answers are equal, with citations compared as sets (sorted), give that answer.
   - **S2:** otherwise, if some absent key matters, name it, giving `indeterminate([K])`. K is the first absent key in decision order that matters and is not BEHIND another absent key. 'Behind' is computed from the witness pairs exactly as INTERFACE - THE STATUSES defines it.
   - **S3:** otherwise, refer the first unsure judgement in decision order that matters, giving `needs_legal_review(open_textured(J, cite(C)), [inputs_relied_on(Pairs)])`. Pairs are the PRESENT judgement keys of THE QUERY'S KEYS, as `KEY-VALUE`, in root_exports order.

A single deterministic top clause, guarded with `once/1`, ensures one solution.

**Checklist requirements**

- `requirement(RequirementId, Profile, Status, Citation)`, with RequirementId FIRST.
- The identifiers:
  - `general_purpose_ai_model_definition`
  - `research_exception`
  - `computation_presumption`
  - `high_impact_judgement`
  - `commission_designation`
  - `accepted_arguments`
  - `open_source_licence`
  - `public_parameters`
  - `third_country_establishment`
  - `transitional_placement`
- Each has three exclusive clauses: met, unmet and unknown.
- Each cites its row of the citation table.

### Verdict atoms

As listed under Verdict STATUS atoms, together with the status compounds.

### Shared with kernel.clausal (and only this)

- `contract_key_type(Key, Type)`: ten rows in contract order, with Type `judgement`, `crisp` or `non_negative_integer`.
- `gpai_models_input_problems/2`: THE INPUT CHECK. It is shared because the slice, the queries module and the facade all call it.
- Nothing else is shared. The kernel holds no statutory figure.

### Tests owned by the slice (seven modes, v2 manifest)

1. **unit:** one test per ladder route of each query, with positive and negative tests paired over the same case.
2. **boundary:** 10^25 against 10^25 + 1; 2025-08-01 against 2025-08-02; the TWO-WEEK DAY against the day after it; 2027-08-01 against 2027-08-02; trigger 2025-07-01 giving 2025-08-16.
3. **missing-key:** each key named by S2, with the 'behind' cases.
4. **referral:** each judgement row, the licence row for `authorised_representative` included.
5. **input:** every problem shape and its order.
6. **counting:** `findall` length 1 for every query, including two simultaneous defeaters.
7. **properties:** totality, determinism and citation-completeness through `validate_props`.
