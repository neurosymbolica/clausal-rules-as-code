# SIGNATURE — eu/dora_tlpt_identification_and_organisation

Shape family: deontic. Predicate prefix: `dora_tlpt_identification_and_organisation_`.

## Layout

The layout is kernel -> citations -> parameters -> dora_tlpt_identification_and_organisation -> queries -> fixtures -> package facade. File names, module names and the package layout are unchanged.

## Totality and determinism

- Every public predicate is total on any term and yields exactly ONE solution. Counting is scored, so a duplicate solution is wrong.
- No cut, `->` or `*->` is used.
- Disjoint routes are folded into clause heads (C17).
- Defeaters are guarded with `once/1` over pure deterministic tests.
- No query takes or reads a date.
- No float or string is ever produced or accepted.

## Verdict STATUS atoms (replace placeholder `{ required, permitted, not_applicable }`)

### Identification (`tlpt_identification_status`)

Final RESULT values:

- `shall_be_required_to_perform_tlpt(Point)`, with Point one of `point_a`, `point_b`, `point_c`, `point_d`, `point_e`, `point_f`, `point_g`
- `tlpt_not_justified_on_assessment`
- `individual_requirement_not_relevant`
- `individual_requirement_awaits_decision`
- `left_to_assessment_under_article_2_1`

### Duties

- `required(Duties)`
- `complete`
- `incomplete`
- `none_outstanding`
- `outstanding(Duties)`

The duty atoms are, in DUTY ORDER:

1. `control_team_lead_appointment`
2. `need_to_know_access_limitation`
3. `consultation_of_test_managers_before_involving_blue_team`
4. `detection_information_and_escalation_containment`
5. `secrecy_arrangements`
6. `information_to_test_managers_on_request`
7. `code_name_use`
8. `assessment_of_risks_of_testing_live_production_systems`
9. `review_of_potential_impacts_throughout_testing`
10. `risk_type_access_to_sensitive_information`
11. `risk_type_non_compliance_resulting_in_lack_of_attestation`
12. `risk_type_crisis_and_incident_escalation`
13. `risk_type_active_red_team_phase`
14. `risk_type_blue_team_activity`
15. `risk_type_incomplete_restoration_of_systems`
16. `own_risk_assessment`
17. `own_risk_management_measures`
18. `assessment_of_risks_of_involving_multiple_financial_entities`
19. `cooperation_with_control_team_of_designated_financial_entity`
20. `management_of_tlpt_risks`
21. `restoration_procedures_by_testers_and_threat_intelligence_provider`
22. `additional_restoration_procedures_by_testers`
23. `prohibited_activities_not_performed`
24. `record_of_provider_documentation`
25. `following_each_step_of_articles_9_to_15`

### Selection

- `selection_requirements_met`
- `contracting_permitted_by_exception(Unmet)`
- `selection_requirements_not_met(Unmet)`

The requirement atoms are, in SELECTION ORDER:

1. `selection_point_a_threat_intelligence_provider`
2. `selection_point_a_external_testers`
3. `selection_point_b_threat_intelligence_provider`
4. `selection_point_b_external_testers`
5. `selection_point_c`
6. `selection_point_d`
7. `selection_point_e_i`
8. `selection_point_e_ii`
9. `selection_point_e_iii`
10. `selection_point_e_iv`
11. `selection_point_e_v`
12. `selection_point_f_i`
13. `selection_point_f_ii`
14. `selection_point_f_iii`
15. `selection_point_f_iv`
16. `selection_point_f_v`

### Authority reference

- `lead_tlpt_authority`
- `tlpt_authority_of_the_financial_entity`

### Statuses (all queries)

- `indeterminate([Key])`. The bare atom `indeterminate` is NEVER written.
- `needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])`
- `input_problems(Problems)`, with Problems items `duplicate_key(Key)`, `wrong_type(Key)` and `unknown_key(Key)`.

Every status compound has CITATIONS `[]`.

### Result constructors

These are exported and never called as queries:

- `shall_be_required_to_perform_tlpt/1`
- `required/1`
- `outstanding/1`
- `contracting_permitted_by_exception/1`
- `selection_requirements_not_met/1`
- `indeterminate/1`
- `needs_legal_review/2`
- `open_textured/2`
- `inputs_relied_on/1`
- `provenance/2`
- `input_problems/1`
- `unknown_key/1`
- `wrong_type/1`
- `duplicate_key/1`

The atoms `true` and `false` are never pinned in `verdict_vocabulary` or `root_exports`.

## Profile keys

PROFILE is `[attribute(Key, Value), ...]`, read only with `profile_get/3`. Every key is optional. There are sixty-eight keys, listed here in KEY ORDER, which is also the order of `input_contract` and `root_exports`.

Euro figures are whole euro, non-negative integers with the `_eur` suffix (fixed by the contract). No key is a date.

Value types:

- J (judgement): `true`, `false` or `unsure`.
- C (crisp): `true` or `false`.
- N (non-negative integer).
- E (enumeration).

### Identification keys (1) to (17), read by `tlpt_identification_status`

1. `dora_entity_type`, E. One of the twenty-nine atoms:
   - `credit_institution`
   - `institution_exempted_pursuant_to_directive_2013_36`
   - `payment_institution`
   - `exempted_payment_institution`
   - `account_information_service_provider`
   - `electronic_money_institution`
   - `exempted_electronic_money_institution`
   - `investment_firm`
   - `crypto_asset_service_provider`
   - `issuer_of_asset_referenced_tokens`
   - `central_securities_depository`
   - `central_counterparty`
   - `trading_venue`
   - `trade_repository`
   - `manager_of_alternative_investment_funds`
   - `management_company`
   - `data_reporting_service_provider`
   - `insurance_undertaking`
   - `reinsurance_undertaking`
   - `insurance_intermediary`
   - `reinsurance_intermediary`
   - `ancillary_insurance_intermediary`
   - `institution_for_occupational_retirement_provision`
   - `credit_rating_agency`
   - `administrator_of_critical_benchmarks`
   - `crowdfunding_service_provider`
   - `securitisation_repository`
   - `ict_third_party_service_provider`
   - `none_of_the_listed_types`
2. `credit_institution_is_or_is_part_of_g_sii_or_o_sii`, C
3. `payment_transactions_total_value_eur_first_preceding_calendar_year`, N
4. `payment_transactions_total_value_eur_second_preceding_calendar_year`, N
5. `outstanding_electronic_money_eur_first_preceding_calendar_year`, N
6. `outstanding_electronic_money_eur_second_preceding_calendar_year`, N
7. `trading_venue_has_electronic_trading_system`, C
8. `trading_venue_has_highest_national_turnover_share_in_both_preceding_years`, C
9. `trading_venue_union_turnover_share_exceeds_5_percent_in_both_preceding_years`, C
10. `insurance_undertaking_activities`, E: `life_only`, `life_and_non_life` or `non_life_only`
11. `gross_written_premium_eur`, N
12. `technical_provisions_eur`, N
13. `total_assets_eur`, N
14. `member_state_insurance_sector_total_assets_eur`, N
15. `tlpt_authority_assessment_indicates_tlpt_not_justified`, C
16. `several_group_entities_meet_article_2_2_criteria`, C
17. `tlpt_authorities_decision_on_individual_requirement`, E: `individual_requirement_relevant`, `individual_requirement_not_relevant` or `not_yet_decided`

### Duty triggers and query switches (18) to (22)

18. `tlpt_form`, E: `individual`, `pooled` or `joint`
19. `financial_entity_is_designated_entity_for_pooled_or_joint_tlpt`, C
20. `lead_tlpt_authority_decided_otherwise_on_following_each_step`, C
21. `external_testers_used`, C
22. `several_tlpt_authorities_involved`, C

### Duty judgements (23) to (47)

All are J, one per duty, in DUTY ORDER:

23. `control_team_lead_appointed`
24. `measures_ensure_access_to_tlpt_information_limited_on_need_to_know_basis`
25. `measures_ensure_control_team_consults_test_managers_before_involving_blue_team`
26. `measures_ensure_control_team_informed_of_detection_and_contains_escalation`
27. `measures_ensure_secrecy_arrangements_in_place`
28. `measures_ensure_control_team_provides_information_to_test_managers_on_request`
29. `measures_ensure_tlpt_referred_to_by_code_name_where_possible`
30. `risks_of_testing_live_production_systems_assessed`
31. `potential_impacts_reviewed_throughout_testing`
32. `risk_type_taken_into_account_access_to_sensitive_information`
33. `risk_type_taken_into_account_non_compliance_resulting_in_lack_of_attestation`
34. `risk_type_taken_into_account_crisis_and_incident_escalation`
35. `risk_type_taken_into_account_active_red_team_phase`
36. `risk_type_taken_into_account_blue_team_activity`
37. `risk_type_taken_into_account_incomplete_restoration_of_systems`
38. `own_risk_assessment_conducted`
39. `own_risk_management_measures_established`
40. `risks_of_involving_multiple_financial_entities_assessed`
41. `control_team_cooperates_with_control_team_of_designated_financial_entity`
42. `measures_taken_to_manage_tlpt_risks`
43. `restoration_procedures_by_testers_and_threat_intelligence_provider_ensured`
44. `additional_restoration_procedures_by_testers_ensured`
45. `prohibited_activities_not_performed_ensured`
46. `record_of_provider_documentation_kept`
47. `each_step_of_articles_9_to_15_followed`

### Selection keys (48) to (65)

48. `threat_intelligence_provider_provided_curriculum_vitae_and_appropriate_certifications`, J
49. `external_testers_provided_curriculum_vitae_and_appropriate_certifications`, J
50. `threat_intelligence_provider_covered_by_professional_indemnity_insurance`, J
51. `external_testers_covered_by_professional_indemnity_insurance`, J
52. `threat_intelligence_provider_references_number`, N
53. `external_testers_references_number`, N
54. `threat_intelligence_manager_experience_years`, N
55. `threat_intelligence_additional_members_with_at_least_two_years_experience_number`, N
56. `threat_intelligence_staff_displays_appropriate_knowledge_and_skills`, J
57. `threat_intelligence_staff_combined_previous_assignments_number`, N
58. `threat_intelligence_staff_performs_no_blue_team_tasks_or_conflicting_services`, J
59. `threat_intelligence_staff_separated_from_and_not_reporting_to_external_testers_staff`, J
60. `red_team_manager_experience_years`, N
61. `red_team_additional_testers_with_at_least_two_years_experience_number`, N
62. `red_team_displays_appropriate_knowledge_and_skills`, J
63. `red_team_combined_previous_assignments_number`, N
64. `red_team_not_employed_by_or_serving_threat_intelligence_provider_performing_blue_team_tasks`, J
65. `red_team_separated_from_threat_intelligence_staff_of_same_provider`, J

### Exception keys (66) to (68)

66. `exceptional_circumstances_for_contracting`, J
67. `appropriate_risk_mitigation_measures_adopted`, J
68. `risk_mitigation_measures_recorded`, C

### Totals

- 37 judgement keys
- 11 crisp keys
- 16 integer keys
- 4 enumeration keys

In the typed `input_contract`, judgement is `one_of boolean or unsure` and fact is `boolean`. Here boolean means the atoms `true` and `false`, and `non_negative_integer` is never a float.

## Citation keys

The keys use the canonical lexicon scheme and are emitted as `cite(Key)`. Never shorten them.

### Article 2

- `eu_reg_2025_1190_art_2_1`
- `eu_reg_2025_1190_art_2_2`
- `eu_reg_2025_1190_art_2_2_a`
- `eu_reg_2025_1190_art_2_2_b`
- `eu_reg_2025_1190_art_2_2_c`
- `eu_reg_2025_1190_art_2_2_d`
- `eu_reg_2025_1190_art_2_2_e`
- `eu_reg_2025_1190_art_2_2_f`
- `eu_reg_2025_1190_art_2_2_g`
- `eu_reg_2025_1190_art_2_3`

### Article 4

- `eu_reg_2025_1190_art_4_1`
- `eu_reg_2025_1190_art_4_2`
- `eu_reg_2025_1190_art_4_2_a`
- `eu_reg_2025_1190_art_4_2_b`
- `eu_reg_2025_1190_art_4_2_c`
- `eu_reg_2025_1190_art_4_2_d`
- `eu_reg_2025_1190_art_4_2_e`
- `eu_reg_2025_1190_art_4_2_f`

### Article 5

- `eu_reg_2025_1190_art_5_1`
- `eu_reg_2025_1190_art_5_2`
- `eu_reg_2025_1190_art_5_2_a`
- `eu_reg_2025_1190_art_5_2_b`
- `eu_reg_2025_1190_art_5_2_c`
- `eu_reg_2025_1190_art_5_2_d`
- `eu_reg_2025_1190_art_5_2_e`
- `eu_reg_2025_1190_art_5_2_f`

### Article 6

- `eu_reg_2025_1190_art_6_1`
- `eu_reg_2025_1190_art_6_2`

### Article 7

- `eu_reg_2025_1190_art_7_1`
- `eu_reg_2025_1190_art_7_1_g`
- `eu_reg_2025_1190_art_7_1_h`
- `eu_reg_2025_1190_art_7_1_i`
- `eu_reg_2025_1190_art_7_2`

### Article 8

- `eu_reg_2025_1190_art_8_1`
- `eu_reg_2025_1190_art_8_2`

### Fixed citation lists

- **THE FIXED DUTY CITATIONS** (nine): `art_4_1`, `art_4_2`, `art_5_1`, `art_5_2`, `art_6_1`, `art_6_2`, `art_7_1`, `art_7_2`, `art_8_1`, each with the prefix `eu_reg_2025_1190_`.
- **Selection finals:** `[cite(eu_reg_2025_1190_art_7_1), cite(eu_reg_2025_1190_art_7_2)]`.
- **Authority reference finals:** `[cite(eu_reg_2025_1190_art_8_2)]`.

CITATIONS are set-like: each key is written once and the order is not scored.

## Public predicates

### The six contract queries

- `tlpt_identification_status(Profile, Result, Citations)`: status determination (#3) of the Art 2(2) list, the 'unless' defeater and Art 2(3), by steps A0 to A10. Cites `eu_reg_2025_1190_art_2_1`, `art_2_2`, `art_2_2_a` to `art_2_2_g` and `art_2_3`.
- `tlpt_organisation_duties_required(Profile, Result, Citations)`: obligation surfacing (#14). The applying duties come from the three triggers, by steps B0 to B5. Cites each applying duty's citation keys, once each (Arts 4 to 8(1)).
- `tlpt_organisation_duties_complete(Profile, Result, Citations)`: compliance check (#13) over the duties, by steps C0 to C4, using trigger completions DEAD, CLEAR and OPEN. Cites THE FIXED DUTY CITATIONS.
- `tlpt_organisation_duties_outstanding(Profile, Result, Citations)`: obligation surfacing (#14) of the unperformed duties, by steps D0 to D3. Cites the outstanding duties' citations, or THE FIXED DUTY CITATIONS for `none_outstanding`.
- `tlpt_provider_selection_status(Profile, Result, Citations)`: compliance check (#13). Is contracting these providers allowed under Art 7(1)(a) to (f) and Art 7(2)? Steps E0 to E7. Cites `art_7_1` and `art_7_2`.
- `tlpt_authority_reference(Profile, Result, Citations)`: status determination of Art 8(2), by steps F0 to F5. Cites `art_8_2`.

### Input check

`dora_tlpt_identification_and_organisation_input_problems(Profile, Problems)` checks the profile against the typed contract and never fails or raises. Problems are listed in this order:

1. For each contract key in KEY ORDER: `duplicate_key(Key)` if the key repeats, otherwise `wrong_type(Key)` if its value has the wrong type.
2. Then `unknown_key(Key)` for each key outside the contract, in order of first occurrence, compared by `==`. Variables are kept as given.

A profile that is not an attribute list gives `[wrong_type(profile)]`. The check is not tied to one article; it cites none.

### Facade (scaffold names kept)

- `decide_dora_tlpt_identification_and_organisation(Profile, Verdict)`: Verdict is `dora_tlpt_identification_and_organisation_verdict(Result, Citations)`, the identification verdict, delegating to `tlpt_identification_status/3`. Cites as A2 to A10.
- `dora_tlpt_identification_and_organisation_status(Profile, Status)`: Status is the Result of `tlpt_identification_status/3` alone (#3). Cites Art 2.
- `dora_tlpt_identification_and_organisation_checklist(Profile, Checklist)`: justification (#7). Checklist is a list of `item(Duty, Status, cite(ReferralKey))` for every duty that applies under the given triggers, in DUTY ORDER. Status is `met`, `unmet(judged_false)` or `unknown([Key])`; an unsure judgement gives `unknown([Key])`, and an absent trigger gives `unknown([Trigger])` items for the conditional duties. Every item carries its `cite(...)`, met items included. Cites Arts 4 to 8(1).
- `dora_tlpt_identification_and_organisation_what_if(Profile, Key, Value, Verdict)`: overrides Key with Value (via `kit/query_combinators` `what_if/5` with the closure `decide_dora_tlpt_identification_and_organisation`) and returns the identification verdict for the edited profile. An override that produces a duplicate or wrong type yields `input_problems`. Cites as decide.
- **Fixtures:** `dora_tlpt_identification_and_organisation_fixture(Name, Profile)` gives named profiles. `dora_tlpt_identification_and_organisation_fixture_expected(Name, Query, Result, Citations)` gives their expected answers. There are fixtures for:
  - each point a to g, met and not met, including the boundary at equality and at limit + 1;
  - (c) with mixed measures;
  - (g) for non-life and reinsurers;
  - the share tests with sector 0 and sector 10;
  - the 'unless' defeater;
  - the three Art 2(3) outcomes;
  - individual, pooled, joint, designated and non-designated tests;
  - Art 8(1) decided otherwise;
  - complete, incomplete, outstanding and none outstanding;
  - selection met, the exception, not met, and no external testers;
  - both authority references;
  - each input problem kind.

## Planned reuse (manifest `uses:`)

### formalize_lib

Imported predicates:

- `profile_get/3`, the only profile reader
- `profile_has/2`
- `profile_lacks/2`
- `profile_set/3`
- `item/3`
- `unmet/1`
- `unknown/1`
- `memberd/2`
- `not_member/2`
- `not_defeated/3`, for the defeasible 'unless' and Art 2(3) defeaters

Vocabulary atom `met`.

Deliberately NOT used:

- `ratio_bps/4` and `check_ratio_gte/6`: floor division would blur the exact share tests. The domain uses an integer product comparison instead, which is not a clone of ratio_bps.
- `assess/6`: the steps are ordered limbs, not a uniform checklist verdict.

### kit/query_combinators

`what_if/5`, for the facade what-if.

### validate_props (tests)

- `run_props/1`
- `prop_totality/3`
- `prop_determinism/3`, for exactly one solution per query
- `prop_citation_complete/3`
- `prop_boundary_coverage/2`, for the limits and limit + 1, the 3.5 % and 10 % products, and counts at n-1 and n
- `prop_missing_key_coverage/3`

### Not used

- `kit/deadline_lib`, `kit/rolling_window` and `library(datetime)`: no date is read.
- `currency_vocab`: the unit is in the key name, so no currency atom is needed.
- `kit/compliance_lib`: the compliance answers are fixed by THE LIMBS, not by a modality lattice.
- `country`.

### No kit module (local, likely to recur)


## Slices

### kernel.clausal (shared floor; only what more than one module needs)

- `contract_key(Key, Type)`: sixty-eight facts in KEY ORDER, with Type one of `judgement`, `crisp`, `non_negative_integer`, or `enumeration(Atoms)`.
- `value_has_type(Type, Value)`.
- The input check body for `dora_tlpt_identification_and_organisation_input_problems/2`.
- `query_keys(Query, Keys)` and `inputs_relied_on_pairs(Profile, Keys, Pairs)`. Pairs are `Key-Value` in KEY ORDER, values as given.
- `judgement_state(Profile, Key, State)`, with State one of `true`, `false`, `unsure` or `absent`. It is used by the duty and selection logic and by the facade checklist.

### citations.clausal

- `citation_key/1` facts for the thirty-five keys above.
- `duty_citations(Duty, Keys)`.
- `duty_referral_citation(Duty, Key)`.
- `fixed_duty_citations(Citations)`.

### parameters.clausal

No date-effective parameters. Statutory VALUE facts live in the slice, not here; this file only re-exports nothing time-varying.

### dora_tlpt_identification_and_organisation.clausal (the one determination slice)

#### Statutory VALUE facts it owns

Each figure is declared once with `:- constant_value(Name, Value).` and read with `#Name`:

| Constant | Value |
|---|---|
| `payment_transactions_threshold_eur` | 150000000000 |
| `outstanding_electronic_money_threshold_eur` | 40000000000 |
| `subset_gross_written_premium_threshold_eur` | 1500000000 |
| `subset_technical_provisions_threshold_eur` | 10000000000 |
| `second_list_gross_written_premium_threshold_eur` | 3000000000 |
| `second_list_technical_provisions_threshold_eur` | 30000000000 |
| `subset_asset_share_numerator` | 35 |
| `subset_asset_share_denominator` | 1000 |
| `second_list_asset_share_multiplier` | 10 |
| `threat_intelligence_references_minimum_number` | 3 |
| `external_testers_references_minimum_number` | 5 |
| `manager_experience_minimum_years` | 5 |
| `threat_intelligence_additional_members_minimum_number` | 1 |
| `red_team_additional_testers_minimum_number` | 2 |
| `threat_intelligence_assignments_minimum_number` | 3 |
| `red_team_assignments_minimum_number` | 5 |

#### Tables

- `type_point(TypeAtom, Point)`: eight facts. A type with no point has no fact, and `type_has_no_point/2` is decided by membership against the twenty-nine-atom type set.
- `point_keys(Type, Keys)` in KEY ORDER, as THE LIST TABLE gives.
- `point_citation(Point, Key)`.
- `duty(Number, Duty, JudgementKey, Applicability)`: twenty-five facts. Applicability is one of:
  - `always`
  - `pooled_or_joint`
  - `pooled_or_joint_designated`
  - `pooled_or_joint_not_designated`
  - `pooled_or_joint_not_decided_otherwise`
- `selection_requirement(Number, Requirement, Applicability, Test)`: sixteen facts. Applicability is `always` or `external_testers`; Test is `judgement(Key)`, `at_least(Key, ConstantName)` or `both_at_least(KeyOne, ConstantOne, KeyTwo, ConstantTwo)`.

#### Rules

**R-list.** `point_met(Type, Profile)` follows the LIST TABLE, with strict `>` on limits.

- Point (c) is a per-year disjunction.
- Point (f) is `electronic and (national or union)`.
- Point (g) is `subset and second list`. (g)(iii) is applied only for an insurance undertaking with activities `life_only` or `life_and_non_life`.
- `over_three_and_a_half_percent(Total, Sector)` holds when `Total * 1000 > Sector * 35`.
- `over_ten_percent(Total, Sector)` holds when `Total * 10 > Sector`.

**R-settle.** THE POINT RULE over finite REPRESENTATIVE completions.

- A limit key takes the representatives `Limit` and `Limit + 1`.
- A crisp key takes `true` and `false`.
- `insurance_undertaking_activities` takes its three atoms.
- The share pair takes these representatives:
  - Sector absent, Total ≥ 1: Sector in `[Total * 1000, Total * 10, 0]`, giving both fail, only 3.5 % and both hold.
  - Sector absent, Total = 0: Sector `0`; both tests fail in every completion.
  - Total absent, Sector present: Total in `[0, Sector + 1]`, plus `Sector // 10` when Sector ≥ 10.
  - Both absent: pairs `(0, 1)`, `(1, 10)` and `(1, 0)`.

The settled outcome is `met`, `not_met` or `unsettled(Key)`. Key is the first candidate in KEY ORDER that is not behind another candidate, or the first candidate when every candidate is behind another.

**R-identify.** Steps A0 to A10, in that order, with ground results in the clause heads.

- The default rule is point MET gives `shall_be_required_to_perform_tlpt(Point)`.
- Defeater 1 is the 'unless' words (A5), guarded with `once/1`.
- Defeater 2 is Art 2(3) when the group fact is true (A8 to A10).
- The defeaters are checked with `not_defeated/3` and contain no cut.

**R-duties.**

- `trigger_completion(Profile, Completion)` generates at most twelve completions.
- `duty_applies(Duty, Completion)`.
- `completion_state(Profile, Completion, State)`, with State one of `dead`, `clear` or `open`.
- Steps B0 to B5, C0 to C4 and D0 to D3, as THE LIMBS give them, including the decisive-key rule of C3 and the change-the-list rule of D1.

**R-selection.**

- `requirement_state(Profile, Requirement, State)`, with State one of `met`, `unmet` or `unknown`. Counts use `>=`. A failing key masks the requirement's other key.
- Steps E0 to E7, including the E1 rule (read `external_testers_used` only when one of the eight external-tester requirements is not MET).
- A false exception key short-circuits the other exception keys.

**R-reference.** Steps F0 to F5: a false `several_tlpt_authorities_involved` decides before `tlpt_form`.

#### Verdict atoms

All RESULT atoms and compounds listed under Verdict STATUS atoms are produced here.

#### Shared predicates

Used from the kernel, not defined here: `judgement_state/3`, `inputs_relied_on_pairs/3`, `query_keys/2` and `contract_key/2`. Nothing in this slice is needed by another slice, so nothing else moves to the kernel.

### queries.clausal

Thin public wrappers. Each runs the kernel input check first (step 0), then delegates to the slice. `once/1` guards make the single solution structural.

### fixtures.clausal

Named profiles and expected answers, listed above.

### Package facade

Re-exports the six queries, the input check, the four facade predicates and the result constructors, in `root_exports` KEY ORDER.
