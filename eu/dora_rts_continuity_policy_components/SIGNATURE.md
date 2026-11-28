# SIGNATURE — eu/dora_rts_continuity_policy_components

The package layout is unchanged:

`kernel -> citations -> parameters -> dora_rts_continuity_policy_components -> queries -> fixtures -> package facade`

Predicate prefix: `dora_rts_continuity_policy_components_`. Shape family: deontic.

The public surface is as follows.

- **Three contract queries**, each taking `(PROFILE, RESULT, CITATIONS)`: `rts_continuity_policy_components_duties_required/3`, `rts_continuity_policy_components_duties_complete/3` and `rts_continuity_policy_components_duties_outstanding/3`.
- **The input check** `dora_rts_continuity_policy_components_input_problems/2`.
- **The facade**, with these predicates:
  - `decide_dora_rts_continuity_policy_components(PROFILE, dora_rts_continuity_policy_components_verdict(STATUS, CITATIONS))`;
  - `dora_rts_continuity_policy_components_status(PROFILE, STATUS)`;
  - `dora_rts_continuity_policy_components_checklist(PROFILE, ASSESSMENT)`;
  - `dora_rts_continuity_policy_components_what_if(PROFILE, KEY, VALUE, STATUS)`;
  - `dora_rts_continuity_policy_components_compliance_check(PROFILE, ACTION, VERDICT)` (query type #13);
  - `dora_rts_continuity_policy_components_eligibility(PROFILE, VERDICT)` (query type #2);
  - the fixtures.

**Totality and determinism.** Every public predicate yields EXACTLY ONE solution for every term, including ill-formed profiles. Every route of every query after the first is guarded by `input_problems(Profile, [])`, and the routes are disjoint guards with ground statuses folded into the heads (C17). There is no cut, `->` or `*->`. `once/1` is used only for guarded defeaters and first-witness searches.

**Figures.** No statutory figure is computed. The '2 hours' and 'close to zero' figures are caller-judged content (reading (8)). So `parameters.clausal` declares no `constant_value`, and no figure is imported or re-declared.

## Verdict STATUS atoms (these replace `required / permitted / not_applicable`)

Final answers:

- `required(DUTIES)`, a compound;
- `complete`;
- `incomplete`;
- `none_outstanding`;
- `outstanding(DUTIES)`, a compound;
- `simplified_framework_entity`.

Status compounds. These are never final, and their CITATIONS are always `[]`.

- `indeterminate([KEY])`. The list holds exactly one key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`. An unscored `provenance(CLAUSE, CITATIONS)` may optionally follow the `inputs_relied_on` item.
- `input_problems(PROBLEMS)`. PROBLEMS is an ordered list of `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)`.

The facade STATUS is the RESULT of `rts_continuity_policy_components_duties_complete/3`.

Result constructors are exported but never called as queries: `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1` and `duplicate_key/1`.

The compliance-check verdict atoms are:

- `permitted(CITATIONS)`;
- `forbidden(CITATIONS)`;
- `indeterminate([KEY])`;
- `input_problems(PROBLEMS)`;
- `simplified_framework_entity`.

The eligibility labels are `labels(complete, indeterminate, incomplete)`.

## Profile keys

PROFILE is an attribute list `[attribute(KEY, VALUE), ...]`. It is read only with `profile_get/3`. No key is numeric or a date, so no unit suffix is needed. The keys below are in root_exports and input_contract order.

1. `financial_entity_is_article_16_1_entity`: fact, `true` or `false` only.
2. `dora_entity_type`: one of 29 atoms:
   - `credit_institution`, `institution_exempted_pursuant_to_directive_2013_36`;
   - `payment_institution`, `exempted_payment_institution`, `account_information_service_provider`;
   - `electronic_money_institution`, `exempted_electronic_money_institution`;
   - `investment_firm`, `crypto_asset_service_provider`, `issuer_of_asset_referenced_tokens`;
   - `central_securities_depository`, `central_counterparty`, `trading_venue`, `trade_repository`;
   - `manager_of_alternative_investment_funds`, `management_company`, `data_reporting_service_provider`;
   - `insurance_undertaking`, `reinsurance_undertaking`, `insurance_intermediary`, `reinsurance_intermediary`, `ancillary_insurance_intermediary`;
   - `institution_for_occupational_retirement_provision`;
   - `credit_rating_agency`, `administrator_of_critical_benchmarks`, `crowdfunding_service_provider`, `securitisation_repository`;
   - `ict_third_party_service_provider`, `none_of_the_listed_types`.
3. to 29. The duty keys. Each is a judgement: `true`, `false` or `unsure`.
   - 3 `continuity_policy_describes_objectives`
   - 4 `continuity_policy_describes_scope_including_limitations_and_exclusions`
   - 5 `continuity_policy_describes_timeframe`
   - 6 `continuity_policy_describes_activation_and_deactivation_criteria`
   - 7 `continuity_policy_provides_for_governance_and_organisation`
   - 8 `continuity_policy_provides_for_alignment_on_failure_scenarios`
   - 9 `continuity_policy_provides_for_alignment_on_recovery_objectives`
   - 10 `continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation`
   - 11 `continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans`
   - 12 `continuity_policy_provides_for_review_of_effectiveness`
   - 13 `continuity_policy_aligned_to_communication_policy`
   - 14 `continuity_policy_aligned_to_communication_and_crisis_communication_actions`
   - 15 `central_counterparty_maximum_recovery_time_not_longer_than_two_hours`
   - 16 `central_counterparty_policy_takes_into_account_external_links_and_interdependencies`
   - 17 `central_counterparty_continuity_arrangements_based_on_disaster_scenarios`
   - 18 `central_counterparty_identical_secondary_processing_site`
   - 19 `central_counterparty_secondary_business_site`
   - 20 `central_counterparty_need_for_additional_processing_sites_considered`
   - 21 `central_counterparty_end_of_day_procedures_and_payments_completed`
   - 22 `central_securities_depository_policy_takes_into_account_links_and_interdependencies`
   - 23 `central_securities_depository_recovery_time_objective_not_longer_than_two_hours`
   - 24 `trading_venue_trading_resumable_within_or_close_to_two_hours`
   - 25 `trading_venue_data_loss_close_to_zero`
   - 26 `crisis_communication_plans_in_place`
   - 27 `communication_policies_for_internal_staff_and_external_stakeholders`
   - 28 `staff_communication_policies_differentiate_between_staff`
   - 29 `person_tasked_with_communication_strategy_and_public_and_media_function`

The typed input_contract has three types:

- `judgement`: one_of boolean or unsure;
- `fact`: boolean;
- `entity_type`: an enum of the 29 atoms.

Here `boolean` means the atoms `true` and `false`. The atoms `true` and `false` are never pinned in verdict_vocabulary or root_exports.

## Citation-key atoms

These are the canonical `_lexicon/citations.yaml` keys. They are used verbatim, never shortened.

RTS Article 24:

- Paragraphs: `eu_reg_2024_1774_art_24_1`, `eu_reg_2024_1774_art_24_2`, `eu_reg_2024_1774_art_24_3`, `eu_reg_2024_1774_art_24_4`.
- Points of paragraph 1, point (a): `eu_reg_2024_1774_art_24_1_a_i`, `eu_reg_2024_1774_art_24_1_a_ii`, `eu_reg_2024_1774_art_24_1_a_iii`, `eu_reg_2024_1774_art_24_1_a_iv`.
- Points of paragraph 1, point (b): `eu_reg_2024_1774_art_24_1_b_i`, `eu_reg_2024_1774_art_24_1_b_ii_1`, `eu_reg_2024_1774_art_24_1_b_ii_2`, `eu_reg_2024_1774_art_24_1_b_iii`, `eu_reg_2024_1774_art_24_1_b_iv`, `eu_reg_2024_1774_art_24_1_b_v`, `eu_reg_2024_1774_art_24_1_b_vi_1`, `eu_reg_2024_1774_art_24_1_b_vi_2`.
- Points of paragraph 2: `eu_reg_2024_1774_art_24_2_a`, `eu_reg_2024_1774_art_24_2_b`, `eu_reg_2024_1774_art_24_2_c_i`, `eu_reg_2024_1774_art_24_2_c_ii`, `eu_reg_2024_1774_art_24_2_c_iii`, `eu_reg_2024_1774_art_24_2_c_iv`.
- Points of paragraph 3: `eu_reg_2024_1774_art_24_3_a`, `eu_reg_2024_1774_art_24_3_b`.
- Points of paragraph 4: `eu_reg_2024_1774_art_24_4_a`, `eu_reg_2024_1774_art_24_4_b`.

DORA:

- Article 14: `eu_reg_2022_2554_art_14_1`, `eu_reg_2022_2554_art_14_2`, `eu_reg_2022_2554_art_14_3`.
- The gate: `eu_reg_2022_2554_art_16_1`.

Deferred provisions get no citation atom in citation_vocabulary, because no limb cites them: DORA Art 15, DORA Art 4, RTS Art 1 and RTS Art 28.

## Public predicates

**Contract queries:**

- `rts_continuity_policy_components_duties_required(Profile, Result, Citations)`: steps R0, R-G1, R-G2, R1, R2.
  - R2 gives `required(Duties)` in duty order. Citations: the paragraph of each listed duty. Cites RTS Art 24(1)-(4) and DORA Art 14(1)-(3). R-G1 cites DORA Art 16(1).
  - Cites THE FIXED CITATIONS for final answers, and DORA Art 16(1) for the gate.
- `rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations)`: steps M0, M-G1, M-G2, M1, M2, M3.
  - M3 gives `none_outstanding` (with THE FIXED CITATIONS) or `outstanding(Duties)` (with every citation of each outstanding duty).

**Input check:**

- `dora_rts_continuity_policy_components_input_problems(Profile, Problems)`: THE INPUT CHECK.
  - In key order, each key gets `duplicate_key` or else `wrong_type`. Then come the `unknown_key` problems in first-occurrence order, with keys compared by `==`.
  - A non-attribute-list, a partial list or an unbound profile gives `[wrong_type(profile)]`.
  - It never fails or raises. It cites nothing, because it is structural.

**Facade:**

- `decide_dora_rts_continuity_policy_components(Profile, dora_rts_continuity_policy_components_verdict(Status, Citations))`: the RESULT and CITATIONS of `rts_continuity_policy_components_duties_complete/3`. Cites RTS Art 24 and DORA Art 14.
- `dora_rts_continuity_policy_components_status(Profile, Status)`: the Status of the decide predicate, without citations.
- `dora_rts_continuity_policy_components_checklist(Profile, Assessment)` (justification, query type #7):
  - It returns `assessment(Subject, Decision, Checklist)` via `assess/6`, with the closure `dora_rts_continuity_policy_components_requirement` and `labels(complete, indeterminate, incomplete)`.
  - Each item is `item(DutyAtom, Status, cite(ReferralKey))`. Status is `met`, `unmet(not_performed)` or `unknown([Key])`. Items cover the open duties only.
  - When the gate is true or the input check fails, it yields the single item `item(gate, ..., cite(eu_reg_2022_2554_art_16_1))` or `item(input, unknown([...]), cite(...))`.
- `dora_rts_continuity_policy_components_eligibility(Profile, Verdict)` (query type #2): the Decision of the checklist (`complete`, `indeterminate` or `incomplete`), or `simplified_framework_entity` or `input_problems(P)`.
  - It agrees with S1 and S2: any unmet item means `incomplete`; otherwise any unknown item means `indeterminate`.
- `dora_rts_continuity_policy_components_what_if(Profile, Key, Value, Status)`: the facade Status after overriding Key with Value. It uses kit `what_if/5` with the closure `dora_rts_continuity_policy_components_status`.
- `dora_rts_continuity_policy_components_compliance_check(Profile, Action, Verdict)` (query type #13). Action is `omit_duty(DutyAtom)`.
  - The verdict is `forbidden(DutyCitations)` when the duty applies.
  - It is `permitted([cite(eu_reg_2022_2554_art_16_1)])` when the gate is true.
  - It is `permitted(ParagraphCitations)` when the duty's condition fails.
  - It is `indeterminate([Key])` when the gate or the needed type is absent.
  - It is `input_problems(P)` when the input check fails.

**Fixtures:**

- `dora_rts_continuity_policy_components_fixture(Name, Profile)`;
- `dora_rts_continuity_policy_components_fixture_expected(Name, Query, Result, Citations)`.

## Planned reuse (manifest `uses:`)

From **formalize_lib**:

- `profile_get/3`, `profile_has/2`, `profile_lacks/2`;
- `check_tri/4`: true gives met, false gives unmet, unsure or absent gives unknown;
- `assess/6`, `eval_requirements/4`, `decide_labeled/3`, `has_unmet/1`, `has_unknown/1`;
- `not_defeated/3`: the gate is the defeater, guarded by `once/1`;
- `not_member/2`, `memberd/2`, `first_applicable/2`;
- the constructors `attribute/2`, `item/3`, `unmet/1`, `unknown/1`, `labels/3`, `assessment/3`.

The domain must not hand-roll `check_tri` (lint C15) or `eval_requirements` (lint R1).

From **kit.query_combinators**:

- `what_if/5` and `override_key/4`, for the what-if facade;
- `failing_ids/4`, as a cross-check in the tests.

From **validate_props**, in the tests:

- `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_consistency/4`;
- `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.

**kit.compliance_lib is not used.** Its deny-overrides lattice adds nothing to a single-obligation 'omit a duty' check. The compliance check is local and routed through the same duty table.

These modules are not used: `currency_vocab`, `vat_category`, `country`, `date_time`, `deadline_lib`, `rolling_window`. No money, date or country is read.

## Slice: dora_rts_continuity_policy_components.clausal

This slice is self-contained for the whole determination. It owns all value facts and all rules.

### Value facts

The facts live in this file, not in `parameters.clausal`.

`dora_rts_continuity_policy_components_key_order(Keys)` is the 29 keys in root_exports order. The input check in the kernel reads the same list, which is why the list is SHARED (see the kernel section).

`dora_rts_continuity_policy_components_duty(Position, DutyAtom, ProfileKey, Condition, Citations)` holds 27 rows in duty order.

- Condition is `always`, `entity_type(central_counterparty)`, `entity_type(central_securities_depository)` or `entity_type(trading_venue)`.
- Citations is the list of `cite/1` terms. The referral citation is its first element. The paragraph is its last element.

The 27 rows:

| # | Duty atom | Profile key | Condition | Citations |
|---|---|---|---|---|
| 1 | `description_of_continuity_policy_objectives` | `continuity_policy_describes_objectives` | always | `art_24_1_a_i`, `art_24_1` |
| 2 | `description_of_continuity_scope` | `continuity_policy_describes_scope_including_limitations_and_exclusions` | always | `art_24_1_a_ii`, `art_24_1` |
| 3 | `description_of_continuity_timeframe` | `continuity_policy_describes_timeframe` | always | `art_24_1_a_iii`, `art_24_1` |
| 4 | `description_of_activation_and_deactivation_criteria` | `continuity_policy_describes_activation_and_deactivation_criteria` | always | `art_24_1_a_iv`, `art_24_1` |
| 5 | `provisions_on_governance_and_organisation` | `continuity_policy_provides_for_governance_and_organisation` | always | `art_24_1_b_i`, `art_24_1` |
| 6 | `provisions_on_alignment_on_failure_scenarios` | `continuity_policy_provides_for_alignment_on_failure_scenarios` | always | `art_24_1_b_ii_1`, `art_24_1` |
| 7 | `provisions_on_alignment_on_recovery_objectives` | `continuity_policy_provides_for_alignment_on_recovery_objectives` | always | `art_24_1_b_ii_2`, `art_24_1` |
| 8 | `provisions_on_severe_disruption_plans_and_prioritisation` | `continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation` | always | `art_24_1_b_iii`, `art_24_1` |
| 9 | `provisions_on_response_and_recovery_plans` | `continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans` | always | `art_24_1_b_iv`, `art_24_1` |
| 10 | `provisions_on_review_of_effectiveness` | `continuity_policy_provides_for_review_of_effectiveness` | always | `art_24_1_b_v`, `art_24_1` |
| 11 | `alignment_to_communication_policy` | `continuity_policy_aligned_to_communication_policy` | always | `art_24_1_b_vi_1`, `art_24_1` |
| 12 | `alignment_to_communication_and_crisis_communication_actions` | `continuity_policy_aligned_to_communication_and_crisis_communication_actions` | always | `art_24_1_b_vi_2`, `art_24_1` |
| 13 | `central_counterparty_maximum_recovery_time` | key 15 | `central_counterparty` | `art_24_2_a`, `art_24_2` |
| 14 | `central_counterparty_external_links_and_interdependencies` | key 16 | `central_counterparty` | `art_24_2_b`, `art_24_2` |
| 15 | `central_counterparty_disaster_scenario_arrangements` | key 17 | `central_counterparty` | `art_24_2_c_i`, `art_24_2` |
| 16 | `central_counterparty_secondary_processing_site` | key 18 | `central_counterparty` | `art_24_2_c_ii`, `art_24_2` |
| 17 | `central_counterparty_access_to_secondary_business_site` | key 19 | `central_counterparty` | `art_24_2_c_iii`, `art_24_2` |
| 18 | `central_counterparty_additional_processing_sites` | key 20 | `central_counterparty` | `art_24_2_c_iv`, `art_24_2` |
| 19 | `central_counterparty_end_of_day_procedures_and_payments` | key 21 | `central_counterparty` | `art_24_2` only |
| 20 | `central_securities_depository_links_and_interdependencies` | key 22 | `central_securities_depository` | `art_24_3_a`, `art_24_3` |
| 21 | `central_securities_depository_recovery_time_objective` | key 23 | `central_securities_depository` | `art_24_3_b`, `art_24_3` |
| 22 | `trading_venue_resumption_of_trading` | key 24 | `trading_venue` | `art_24_4_a`, `art_24_4` |
| 23 | `trading_venue_data_loss` | key 25 | `trading_venue` | `art_24_4_b`, `art_24_4` |
| 24 | `crisis_communication_plans` | key 26 | always | `eu_reg_2022_2554_art_14_1` |
| 25 | `communication_policies` | key 27 | always | `eu_reg_2022_2554_art_14_2` |
| 26 | `differentiation_of_staff_in_communication_policies` | key 28 | always | `eu_reg_2022_2554_art_14_2` |
| 27 | `communication_strategy_and_public_and_media_function` | key 29 | always | `eu_reg_2022_2554_art_14_3` |

In the table, 'key N' means the profile key at position N of the key list above. Every RTS citation `art_24_...` abbreviates the full atom `eu_reg_2024_1774_art_24_...`; the real fact always writes the full atom. The DORA citations are written in full.

The remaining value facts:

- `dora_rts_continuity_policy_components_fixed_citations(Citations)`: the seven paragraph cites.
- `dora_rts_continuity_policy_components_gate_citation(cite(eu_reg_2022_2554_art_16_1))`.
- `dora_rts_continuity_policy_components_entity_type_atom(Atom)`: 29 facts.

### Derived predicates

Each of these is a three-way disjoint definition with no cut.

- `dora_rts_continuity_policy_components_gate_defeats(Profile)`: `once(profile_get(Profile, financial_entity_is_article_16_1_entity, true))`. It is the defeater, and it is consumed through `not_defeated/3`.
- `condition_holds/2`, `condition_fails/2` and `condition_open/2` take Profile and Condition. They are defined as in THE LIMBS: `always` always holds; a type condition is open when the type is absent.
- `duty_applies/2` and `duty_open/2` take Profile and Duty. `duty_fails/2` holds when the duty applies and its key is false.
- `key_true/2`, `key_false/2`, `key_unsure/2` and `key_absent/2` take Profile and Key.
- `dora_rts_continuity_policy_components_requirement(DutyAtom, Profile, Status, Citation)`: the requirement closure for `assess/6`, with RequirementId first. It delegates to `check_tri/4` over the duty key.

### Rules

The rules are the steps of the order, one clause per disjoint route, with statuses folded into the heads.

**R (`duties_required`):**

1. The gate is true: `simplified_framework_entity`, citing DORA Art 16(1).
2. The gate is absent: `indeterminate([financial_entity_is_article_16_1_entity])`.
3. The type is absent: `indeterminate([dora_entity_type])`.
4. Otherwise: `required(Duties)`, listing the applying duties in position order. Citations: the distinct paragraphs of the listed duties.

**S (`duties_complete`):**

1. S1: some duty fails. Result `incomplete`, with the fixed citations.
2. S2: no open duty has a key that is not true. Result `complete`, with the fixed citations.
3. S3: the missing-key step.
   - The candidates are:
     - (a) the absent key of an open duty D where no duty with a false key has D's condition (this never stops an always-duty);
     - (b) `dora_entity_type`, when it is absent and some type-duty key is not true.
   - A candidate DECIDES ALONE when it is the key of an applying duty, or when it is the type and some type-duty key is false.
   - The named key is the first candidate in key order that decides alone. If no candidate decides alone, it is the first candidate.
   - Result `indeterminate([Key])`.
4. S4: the first unsure key satisfying candidate test (a). Result `needs_legal_review(open_textured(Key, Referral), [inputs_relied_on(Pairs)])`.

**M (`duties_outstanding`):**

1. M1: the first absent key in key order that is either an open-duty key, or the type when some type-duty key is not true. Result `indeterminate([Key])`.
2. M2: the first unsure key of an open duty. Result `needs_legal_review(...)`.
3. M3: the failing duties in order. Result `none_outstanding` with the fixed citations, or `outstanding(Duties)` with the union of those duties' citations, deduplicated.

**PAIRS:** every present `Key-Value` pair, in key order, with the value as given and the unsure key included.

### Verdict atoms

The slice produces: `required/1`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`, `simplified_framework_entity`, `indeterminate/1` and `needs_legal_review/2` with `open_textured/2` and `inputs_relied_on/1`.

### Tests

Per-rule tests live in `tests/`:

- one test per duty for applies and does-not-apply;
- S1 before absent keys;
- citation-set checks;
- an exactly-one-solution count, using `findall` and `length/2` = 1, for each query on every fixture.

Every `fail` test is paired with a positive test over the same case.

## kernel.clausal (shared floor only)

The kernel holds only what the slice SHARES with `queries.clausal` and the facade.

- **The contract key order** `dora_rts_continuity_policy_components_key_order/1` and the key typing `dora_rts_continuity_policy_components_key_type(Key, Type)`. Type is `fact`, `entity_type` or `judgement`.
- **The input check** `dora_rts_continuity_policy_components_input_problems/2`.
  - It tests the attribute-list shape with no binding: a proper list, every element `attribute(_, _)`, no unbound tail.
  - It finds duplicates and unknown keys with `==` identity.
  - It finds wrong types by checking the value against the key's type, with an unbound value counting as wrong.
  - Its output order is fixed. It yields one solution and never raises.

The slice imports both from the kernel. Nothing else is shared.

## citations.clausal / parameters.clausal / queries.clausal / fixtures

- **citations.clausal**: citation_vocabulary, the 31 atoms listed above with their pinned unit ids.
- **parameters.clausal**: no figures, by reading (8). It keeps its scaffold module and exports nothing load-bearing.
- **queries.clausal**: re-exports the three contract queries, the eligibility, compliance-check and what-if adapters, and the checklist.
- **fixtures.clausal** holds these cases:

| Fixture | Profile | Expected result |
|---|---|---|
| `fixture_simplified_framework_entity` | gate true | `simplified_framework_entity` from every query |
| `fixture_gate_absent` | gate absent | `indeterminate([financial_entity_is_article_16_1_entity])` |
| `fixture_credit_institution_complete` | 16 always-keys true | `complete`, `required` listing 16 duties, `none_outstanding` |
| `fixture_central_counterparty_end_of_day_outstanding` | all true except key 21 false | `incomplete`; outstanding list is the end-of-day duty only, citing `art_24_2` alone |
| `fixture_type_absent_type_duty_false` | type absent, always-keys true, key 15 false | `duties_complete` gives `indeterminate([dora_entity_type])` |
| `fixture_always_key_absent_before_type` | type absent, key 3 absent, key 15 false | `indeterminate([continuity_policy_describes_objectives])` |
| `fixture_trading_venue_unsure_data_loss` | all other trading-venue keys true, key 25 unsure | `needs_legal_review(open_textured(trading_venue_data_loss_close_to_zero, cite(eu_reg_2024_1774_art_24_4_b)), [inputs_relied_on(Pairs)])` |
| `fixture_input_problems` | duplicate gate, numeric judgement, `financial_entity_is_microenterprise` | `input_problems([duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(continuity_policy_describes_objectives), unknown_key(financial_entity_is_microenterprise)])` |

## Test modes (v2 manifest, seven)

1. Load.
2. Per-rule unit tests.
3. Fixtures against expected results.
4. Properties: totality, determinism, citation completeness and missing-key coverage, via validate_props.
5. Completion soundness. Over the absent and unsure keys, the answer equals the unanimous answer of all completions whenever they agree.
6. Input-check edge cases: unbound profile, partial list, unbound key, `7` against `7.0`, float values.
