# SIGNATURE — eu/dora_incident_report_content

This is the authoring plan for Commission Implementing Regulation (EU) 2025/302, Arts 1–8 and Annexes I–IV. Package `eu/dora_incident_report_content`; predicate prefix `dora_incident_report_content_`; shape family deontic.

The layout is not changed:

`kernel -> citations -> parameters -> dora_incident_report_content -> queries -> fixtures -> package facade`

- There is ONE determination slice, `dora_incident_report_content.clausal`. It owns every value fact (THE FIELD TABLE and the key contract) and every limb.
- `kernel.clausal` holds only the shared floor (section 7).
- `parameters.clausal` declares no statutory figure, because the order has none: no threshold, no period, no amount. It only re-exports the slice's table predicates for the queries layer.

**Contract guarantees:**
- Each public call yields exactly ONE solution (totality and determinism).
- There is no cut, no `->` and no `*->`; disjoint clause heads carry ground results (C17).
- CITATIONS is a set of `cite(KEY)` terms, and `[]` for every status compound.
- There are no floats, strings or records in any output.
- Nothing is imported from another domain; no figure is re-declared.

## 1. Verdict STATUS atoms

These replace the placeholder `{ required, permitted, not_applicable }`.

**Field requirement**
- `required`
- `may_complete_where_information_held`
- `not_required`
- `not_named_for_reclassification`

**Field types** (twelve)
- `alphanumeric`
- `choice_single`
- `choice_multiple`
- `choice_multiple_iso_3166_country_codes`
- `choice_iso_4217_currency_code`
- `lei_code`
- `iso_8601_utc_date_time`
- `boolean_yes_or_no`
- `numerical_integer`
- `percentage`
- `monetary`
- `duration_days_hours_minutes`

**Duty list compound:** `duties(DUTIES)`. The duty atoms, in the fixed and scored order:
1. `use_annex_i_template`
2. `complete_required_fields`
3. `complete_reclassification_fields`
4. `ensure_complete_and_accurate`
5. `provide_estimated_values`
6. `update_previously_provided_information`
7. `follow_annex_ii_glossary`
8. `submit_individual_report_on_request`

The cyber threat duties list is `[use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate]`.

**Status atoms of the other questions**
- Joint submission: `may_combine`, `may_not_combine`.
- Recurring incidents: `provide_in_aggregated_form`, `no_aggregation_duty`.
- Secure channels: `use_secure_electronic_channel`, `inform_through_other_agreed_secure_means`, `resubmit_through_secure_electronic_channel`.
- Reclassification: `notify_reclassification([incident_field_1_1, incident_field_2_10])`, `no_reclassification_notification`.
- Outsourcing: `inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code])`, `inform_of_end_of_outsourcing`, `no_outsourcing_notification`.
- Aggregated reporting: `may_aggregate`, `may_not_aggregate`.
- Cyber threat duties: `duties([...])` or `no_cyber_threat_template_duty`.

**Status compounds** (never final; CITATIONS `[]`)
- `indeterminate([KEY])`: exactly one bare key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`. This may be followed by an unscored `provenance(CLAUSE, CITATIONS)`, which this domain does not emit.
- `input_problems(PROBLEMS)`. PROBLEMS holds `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)` terms.

**Result constructors** (exported, never queries): `duties/1`, `notify_reclassification/1`, `inform_of_outsourcing/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## 2. Profile keys

PROFILE is `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`, presence first.
- There are no numeric keys and no dates, so there are no unit suffixes and no `date(Y,M,D)` terms. The order computes no clock.
- FACT means the atom `true` or `false`.
- JUDGEMENT means `true`, `false` or `unsure`.

The fifty-four keys, in root_exports / input_contract order:

**Articles 1 to 8**
1. `accurate_data_available` (fact) — Art 1(3)
2. `previously_provided_information_changed` (fact) — Art 1(4)
3. `competent_authority_requested_individual_report` (fact) — Art 7(3)
4. `time_limits_met` (fact) — Art 2
5. `regular_activities_recovered` (fact) — Art 2
6. `root_cause_analysis_completed` (fact) — Art 2
7. `providing_information_on_non_major_recurring_incidents` (fact) — Art 3
8. `recurring_incidents_cumulatively_meet_major_conditions` (JUDGEMENT) — Art 3
9. `able_to_use_secure_electronic_channel` (fact) — Art 4(1), (2)
10. `competent_authority_requires_resubmission` (fact) — Art 4(2)
11. `now_able_to_use_secure_electronic_channel` (fact) — Art 4(2)
12. `incident_previously_reported_as_major` (fact) — Art 5
13. `entity_concluded_criteria_never_fulfilled` (fact) — Art 5
14. `reporting_obligation_outsourced` (fact) — Art 6(1), (2)
15. `outsourcing_ended` (fact) — Art 6(3)
16. `provider_reporting_obligations_outsourced` (fact) — Art 7(1)
17. `incident_originates_from_third_party_ict_service_provider` (fact) — Art 7(1)(a)
18. `provider_serves_more_than_one_entity_or_group` (fact) — Art 7(1)(b)
19. `classified_major_by_each_covered_entity` (fact) — Art 7(1)(c)
20. `affected_entities_in_single_member_state` (fact) — Art 7(1)(d)
21. `covered_entities_supervised_by_same_authority` (fact) — Art 7(1)(d)
22. `authorities_explicitly_permitted_aggregation` (fact) — Art 7(1)(e)
23. `covered_entities_include_excluded_type` (fact) — Art 7(2)
24. `notifying_significant_cyber_threat` (fact) — Art 8(1)

**Annex II conditions**
25. `affected_entity_differs_from_submitting_entity` (fact) — fields 1.5, 1.6
26. `financial_entity_belongs_to_group` (fact) — fields 1.13, 1.14
27. `geographical_spread_threshold_met` (JUDGEMENT) — fields 2.6, 3.18, 3.19
28. `incident_originates_from_third_party_provider_or_other_financial_entity` (fact) — field 2.8
29. `other_information_not_covered_by_template` (fact) — field 2.10
30. `competent_authority_reference_code_provided` (fact) — field 3.1
31. `incident_caused_service_downtime` (fact) — fields 3.3, 3.16
32. `relevant_clients_or_financial_counterparts_threshold_met` (JUDGEMENT) — field 3.8
33. `transactions_affected` (fact) — fields 3.9, 3.10, 3.11
34. `reputational_impact_threshold_met` (JUDGEMENT) — fields 3.13, 3.14
35. `duration_and_service_downtime_threshold_met` (JUDGEMENT) — field 3.17
36. `data_losses_threshold_met` (JUDGEMENT) — fields 3.20, 3.21
37. `other_incident_type_selected` (fact) — field 3.24
38. `cybersecurity_related_incident_type_selected` (fact) — fields 3.25, 3.26, 3.35
39. `other_threat_technique_selected` (fact) — field 3.26
40. `infrastructure_components_affected` (fact) — field 3.29
41. `other_authorities_informed` (fact) — field 3.32
42. `temporary_actions_taken_or_planned` (fact) — field 3.34
43. `other_root_cause_type_selected` (fact) — field 4.4
44. `risk_to_critical_functions_for_resolution` (JUDGEMENT) — field 4.10
45. `resolvability_affected` (JUDGEMENT) — field 4.11
46. `major_incident_comprises_recurring_incidents` (fact) — fields 4.15, 4.16

**Annex IV conditions**
47. `report_not_provided_by_affected_entity_directly` (fact) — field 3
48. `notifying_entity_differs_from_submitting_entity` (fact) — fields 4, 5
49. `second_contact_name_available` (fact) — field 9
50. `second_contact_email_available` (fact) — field 10
51. `second_contact_telephone_available` (fact) — field 11
52. `other_stakeholders_informed_of_threat` (fact) — field 18
53. `indicators_of_compromise_available` (fact) — field 19
54. `other_threat_information_available` (fact) — field 20

**Argument atoms**
- REPORT_TYPE ∈ {`initial_notification`, `intermediate_report`, `final_report`, `major_incident_reclassified_as_non_major`}.
- INCIDENT_FIELD ∈ `incident_field_1_1` … `incident_field_1_15`, `incident_field_2_1` … `incident_field_2_10`, `incident_field_3_1` … `incident_field_3_35`, `incident_field_4_1` … `incident_field_4_16` (seventy-six).
- CYBER_THREAT_FIELD ∈ `cyber_threat_field_1` … `cyber_threat_field_20`.
- REPORT_FIELD is the ninety-six of both, incident fields first.

## 3. Citation-key atoms

The keys use the canonical scheme of `_lexicon/citations.yaml`, written as `cite(KEY)`. They live in `citations.clausal`.

**Articles:**
- `eu_reg_2025_302_art_1_1`, `eu_reg_2025_302_art_1_1_a`, `eu_reg_2025_302_art_1_1_b`, `eu_reg_2025_302_art_1_1_c`
- `eu_reg_2025_302_art_1_2`, `eu_reg_2025_302_art_1_3`, `eu_reg_2025_302_art_1_4`, `eu_reg_2025_302_art_1_5`
- `eu_reg_2025_302_art_2`, `eu_reg_2025_302_art_3`
- `eu_reg_2025_302_art_4_1`, `eu_reg_2025_302_art_4_2`
- `eu_reg_2025_302_art_5`
- `eu_reg_2025_302_art_6_1`, `eu_reg_2025_302_art_6_2`, `eu_reg_2025_302_art_6_3`
- `eu_reg_2025_302_art_7_1`, `eu_reg_2025_302_art_7_1_a`, `eu_reg_2025_302_art_7_1_b`, `eu_reg_2025_302_art_7_1_c`, `eu_reg_2025_302_art_7_1_d`, `eu_reg_2025_302_art_7_1_e`
- `eu_reg_2025_302_art_7_2`, `eu_reg_2025_302_art_7_3`
- `eu_reg_2025_302_art_8_1`, `eu_reg_2025_302_art_8_2`

**Annex rows:**
- `eu_reg_2025_302_annex_i_A_B` and `eu_reg_2025_302_annex_ii_A_B` for each incident field A.B (`_1_1` … `_1_15`, `_2_1` … `_2_10`, `_3_1` … `_3_35`, `_4_1` … `_4_16`).
- `eu_reg_2025_302_annex_iii_N` and `eu_reg_2025_302_annex_iv_N` for N = 1 … 20.

No shortened citation atom is ever invented.

## 4. Public predicates

**The eleven questions**
- `incident_field_requirement(Profile, ReportType, IncidentField, Result, Citations)`: must, may or need the report complete the field. Limbs (A0)–(A4). Cites Art 1(1) with point (a), (b) or (c), Art 1(5), Art 5, and the Annex I and II rows.
- `report_field_type(ReportField, Result, Citations)`: the field type atom. Cites Art 1(5) and the Annex II row, or Art 8(1) and the Annex IV row.
- `incident_report_duties(Profile, ReportType, Result, Citations)`: `duties(DUTIES)` in the fixed order. Cites Art 1(1)–(5), Art 5 and Art 7(3).
- `joint_submission_status(Profile, Result, Citations)`: `may_combine` / `may_not_combine`. Cites Art 2.
- `recurring_incidents_status(Profile, Result, Citations)`: `provide_in_aggregated_form` / `no_aggregation_duty`; may refer. Cites Art 3.
- `secure_channel_status(Profile, Result, Citations)`: which channel duty applies. Cites Art 4(1), (2).
- `reclassification_status(Profile, Result, Citations)`: `notify_reclassification([...])` / `no_reclassification_notification`. Cites Art 5.
- `outsourcing_notification_status(Profile, Result, Citations)`: `inform_of_outsourcing([...])` / `inform_of_end_of_outsourcing` / `no_outsourcing_notification`. Cites Art 6(1)–(3).
- `aggregated_reporting_status(Profile, Result, Citations)`: `may_aggregate` / `may_not_aggregate`. Cites Art 7(1)(a)–(e) and Art 7(2).
- `cyber_threat_notification_duties(Profile, Result, Citations)`: `duties([...])` / `no_cyber_threat_template_duty`. Cites Art 8(1), (2).
- `cyber_threat_field_requirement(Profile, CyberThreatField, Result, Citations)`: `required` / `not_required`. Cites Art 8(1) and the Annex III and IV rows.

**The input check**
- `dora_incident_report_content_input_problems(Profile, Problems)`: the BARE problems list, per THE INPUT CHECK. It never fails and never raises. Cites input_contract.

**Facade** (the scaffold names are kept). REQUEST is one of the eleven question terms with its inputs, for example `incident_field_requirement(Profile, ReportType, IncidentField)`, `report_field_type(ReportField)`, `joint_submission_status(Profile)`.
- `decide_dora_incident_report_content(Request, Verdict)`: `Verdict = dora_incident_report_content_verdict(Result, Citations)`, dispatched to the matching question. One solution. Cites the question's citations.
- `dora_incident_report_content_status(Request, Status)`: the Result of `decide` alone. Status is a result atom or compound, or a status compound.
- `dora_incident_report_content_checklist(Request, Checklist)`: the justification for query type #7.
  - It is a list of `item(LimbId, Status, cite(KEY))`, one per limb that the question evaluated, met items included. Status is `met`, `unmet(Reason)` or `unknown([KEY])`.
  - It is built with formalize_lib `eval_requirements/4` over the slice's `requirement/4`.
  - It is `[]` when the input has problems.
- `dora_incident_report_content_what_if(Request, Key, Value, Verdict)`: the verdict of Request after `attribute(Key, Value)` replaces Key in its profile, via `profile_set/3`. `report_field_type` requests are unchanged. Cites as `decide`.
- `dora_incident_report_content_fixture(Name, Request, ExpectedVerdict)`: named worked cases (fixtures layer), used by the tests and the seven test modes.

**Query types served**
- #14 obligation surfacing: `incident_report_duties`, `cyber_threat_notification_duties`, `outsourcing_notification_status`, `reclassification_status`.
- #3 status determination: `joint_submission_status`, `aggregated_reporting_status`, `secure_channel_status`, `recurring_incidents_status`, `incident_field_requirement`.
- #1 factual lookup: `report_field_type` and the field table rows.
- #7 justification: `dora_incident_report_content_checklist/2`.
- Open-textured judgements go to the user as `needs_legal_review(open_textured(...))`. No crisp test is invented.

## 5. Planned reuse (manifest `uses:`)

- `formalize_lib`: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `attribute/2`, `item/3`, `eval_requirements/4`, `memberd/2`, `not_member/2`, and the vocabulary `met`, `applicable`, `inapplicable`.
  - `check_tri/4` is NOT used, because the results are domain atoms and not met/unmet. The tri-state handling of judgement keys is the CONDITION TEST below. It is NOT a clone of `check_tri`: it yields a referral compound, not a Kleene status.
- `kit/query_combinators`: `override_key/4` is not used (the profile is not a dict). The facade `what_if` uses formalize_lib `profile_set/3`, then `decide`.
- `validate_props` (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- `list_item/3` (built-in) is used only if a positional read is needed. Column selection by report type is done by head pattern, so it is not expected.
- Not used:
  - `deadline_lib`, `rolling_window`, `date_time`: the order has no clock.
  - `currency_vocab`, `country`: no value is checked.
  - `compliance_lib`.
- `_common` family backbone: none is imported. The local input check is a candidate for formalize_lib (NOTES §S3).

## 6. Slice — `dora_incident_report_content.clausal`

### 6.1 Value facts owned (here, not in a shared constants file)

**Key contract**
- `contract_key(Key, Type)`: the fifty-four keys of §2 in order, with Type `fact` or `judgement`.
- `contract_key_order(Keys)`: the list in root_exports order.

**Argument atoms**
- `report_type_atom/1`: four clauses.
- `report_type_column(ReportType, Position)`:
  - `initial_notification` → `first`
  - `intermediate_report` → `second`
  - `final_report` → `third`
- `report_type_point(ReportType, CiteKey)`: `eu_reg_2025_302_art_1_1_a` / `_b` / `_c`.

**THE FIELD TABLE.** Columns are `yes`, `no` or `yes_if`.
- `incident_field_row(Field, Initial, Intermediate, Final, ConditionKeys, FieldType, AnnexOneCite, AnnexTwoCite)`. ConditionKeys is `[]` when no column is `yes_if`.
- `cyber_threat_field_row(Field, Column, ConditionKeys, FieldType, AnnexThreeCite, AnnexFourCite)`.

Incident rows (cite keys follow the field number):
```
1_1  yes yes yes []  choice_single
1_2  yes yes yes []  alphanumeric
1_3  yes yes yes []  alphanumeric
1_4  yes yes yes []  choice_multiple
1_5  yes_if yes_if yes_if [affected_entity_differs_from_submitting_entity] alphanumeric
1_6  yes_if yes_if yes_if [affected_entity_differs_from_submitting_entity] lei_code
1_7  yes yes yes []  alphanumeric
1_8  yes yes yes []  alphanumeric
1_9  yes yes yes []  alphanumeric
1_10 yes yes yes []  alphanumeric
1_11 yes yes yes []  alphanumeric
1_12 yes yes yes []  alphanumeric
1_13 yes_if yes_if yes_if [financial_entity_belongs_to_group] alphanumeric
1_14 yes_if yes_if yes_if [financial_entity_belongs_to_group] lei_code
1_15 yes yes yes []  choice_iso_4217_currency_code
2_1  yes yes yes []  alphanumeric
2_2  yes yes yes []  iso_8601_utc_date_time
2_3  yes yes yes []  iso_8601_utc_date_time
2_4  yes yes yes []  alphanumeric
2_5  yes yes yes []  choice_multiple
2_6  yes_if yes_if yes_if [geographical_spread_threshold_met] choice_multiple_iso_3166_country_codes
2_7  yes yes yes []  choice_single
2_8  yes_if yes_if yes_if [incident_originates_from_third_party_provider_or_other_financial_entity] alphanumeric
2_9  yes yes yes []  boolean_yes_or_no
2_10 yes_if yes_if yes_if [other_information_not_covered_by_template] alphanumeric
3_1  no yes_if yes_if [competent_authority_reference_code_provided] alphanumeric
3_2  no yes yes []  iso_8601_utc_date_time
3_3  no yes_if yes_if [incident_caused_service_downtime] iso_8601_utc_date_time
3_4  no yes yes []  numerical_integer
3_5  no yes yes []  percentage
3_6  no yes yes []  numerical_integer
3_7  no yes yes []  percentage
3_8  no yes_if yes_if [relevant_clients_or_financial_counterparts_threshold_met] boolean_yes_or_no
3_9  no yes_if yes_if [transactions_affected] numerical_integer
3_10 no yes_if yes_if [transactions_affected] percentage
3_11 no yes_if yes_if [transactions_affected] monetary
3_12 no yes yes []  choice_multiple
3_13 no yes_if yes_if [reputational_impact_threshold_met] choice_multiple
3_14 no yes_if yes_if [reputational_impact_threshold_met] alphanumeric
3_15 no yes yes []  duration_days_hours_minutes
3_16 no yes_if yes_if [incident_caused_service_downtime] duration_days_hours_minutes
3_17 no yes_if yes_if [duration_and_service_downtime_threshold_met] choice_single
3_18 no yes_if yes_if [geographical_spread_threshold_met] choice_multiple
3_19 no yes_if yes_if [geographical_spread_threshold_met] alphanumeric
3_20 no yes_if yes_if [data_losses_threshold_met] choice_multiple
3_21 no yes_if yes_if [data_losses_threshold_met] alphanumeric
3_22 no yes yes []  alphanumeric
3_23 no yes yes []  choice_multiple
3_24 no yes_if yes_if [other_incident_type_selected] alphanumeric
3_25 no yes_if yes_if [cybersecurity_related_incident_type_selected] choice_multiple
3_26 no yes_if yes_if [cybersecurity_related_incident_type_selected, other_threat_technique_selected] alphanumeric
3_27 no yes yes []  alphanumeric
3_28 no yes yes []  choice_single
3_29 no yes_if yes_if [infrastructure_components_affected] alphanumeric
3_30 no yes yes []  choice_single
3_31 no yes yes []  choice_multiple
3_32 no yes_if yes_if [other_authorities_informed] alphanumeric
3_33 no yes yes []  boolean_yes_or_no
3_34 no yes_if yes_if [temporary_actions_taken_or_planned] alphanumeric
3_35 no yes_if yes_if [cybersecurity_related_incident_type_selected] alphanumeric
4_1  no no yes []  choice_multiple
4_2  no no yes []  choice_multiple
4_3  no no yes []  choice_multiple
4_4  no no yes_if [other_root_cause_type_selected] alphanumeric
4_5  no no yes []  alphanumeric
4_6  no no yes []  alphanumeric
4_7  no no yes []  iso_8601_utc_date_time
4_8  no no yes []  iso_8601_utc_date_time
4_9  no no yes []  alphanumeric
4_10 no no yes_if [risk_to_critical_functions_for_resolution] alphanumeric
4_11 no no yes_if [resolvability_affected] alphanumeric
4_12 no no yes []  alphanumeric
4_13 no no yes []  monetary
4_14 no no yes []  monetary
4_15 no no yes_if [major_incident_comprises_recurring_incidents] alphanumeric
4_16 no no yes_if [major_incident_comprises_recurring_incidents] iso_8601_utc_date_time
```
Cyber threat rows:
```
1  yes    []  alphanumeric
2  yes    []  alphanumeric
3  yes_if [report_not_provided_by_affected_entity_directly] choice_multiple
4  yes_if [notifying_entity_differs_from_submitting_entity] alphanumeric
5  yes_if [notifying_entity_differs_from_submitting_entity] lei_code
6  yes    []  alphanumeric
7  yes    []  alphanumeric
8  yes    []  alphanumeric
9  yes_if [second_contact_name_available] alphanumeric
10 yes_if [second_contact_email_available] alphanumeric
11 yes_if [second_contact_telephone_available] alphanumeric
12 yes    []  iso_8601_utc_date_time
13 yes    []  alphanumeric
14 yes    []  alphanumeric
15 yes    []  choice_multiple
16 yes    []  choice_single
17 yes    []  alphanumeric
18 yes_if [other_stakeholders_informed_of_threat] alphanumeric
19 yes_if [indicators_of_compromise_available] alphanumeric
20 yes_if [other_threat_information_available] alphanumeric
```

**Table invariants (tests)**
- There are 76 + 20 rows.
- No `final` column is `no`.
- The first later column that is not `no` and is `yes_if` makes every later column `yes_if` with the same keys.
- Every condition key is a contract key.
- Every Annex IV key is a fact key.
- The referral citation of a judgement key for a field is that field's Annex II cite.

### 6.2 Rules / requirements

**THE CONDITION TEST**
- `condition_test(Profile, Field, Value)` has `Value ∈ {true, false, indeterminate([K]), needs_legal_review(open_textured(K, cite(AnnexTwoCite)), [inputs_relied_on([K-unsure])])}`.
- Single-key clauses are disjoint: K true; K false; K absent; K unsure, which is reachable only for a judgement key.
- Field 3.26 clauses:
  - either key false gives false;
  - otherwise, if `cybersecurity_related_incident_type_selected` is absent, `indeterminate` of it;
  - otherwise, if `other_threat_technique_selected` is absent, `indeterminate` of it;
  - otherwise (both true) true.
- Do NOT write the 3.26 'either false' as two overlapping clauses, because both-false would answer twice. Split the clauses so that each profile matches exactly one:
  - first key false;
  - first key true or absent, and second key false.

**incident_field_requirement**
- (A0) Input problems: the profile problems, then `wrong_type(report_type)`, then `wrong_type(incident_field)`.
- (A1) Reclassification:
  - fields 1.1 and 2.10 are `required`;
  - every other field is `not_named_for_reclassification`;
  - CITATIONS `[art_5, I, II]`.
- (A2) Column `yes`: `required`.
- (A3) Column `yes_if`: the condition test; true gives `required`, false gives `not_required`, a status passes through.
- (A4) Column `no`, with LATER the first later column that is not `no`:
  - LATER `yes`: `may_complete_where_information_held`;
  - LATER `yes_if`: the condition test; true gives `may_complete_where_information_held`, false gives `not_required`.
- Final CITATIONS for (A2)–(A4): `[art_1_1, POINT, art_1_5, I, II]`.

**report_field_type**
- (B0) `[wrong_type(report_field)]`.
- (B1) The table type, with cites `[art_1_5, II]` or `[art_8_1, IV]`.

**incident_report_duties**
- (C0) Input problems.
- (C1) Reclassification: `duties([use_annex_i_template, complete_reclassification_fields, follow_annex_ii_glossary])`, cites `[art_5, art_1_5]`.
- (C2) The first absent of the keys REPORT_TYPE allows:
  - initial: `accurate_data_available`, `competent_authority_requested_individual_report`;
  - intermediate: all three;
  - final: `previously_provided_information_changed`, `competent_authority_requested_individual_report`.
- (C3) The ordered list. CITATIONS are fixed per report type, as in THE LIMBS.
- Build the list by a deterministic, head-folded helper per optional duty: `estimate_duty/3`, `update_duty/3`, `individual_duty/2`. Each yields `[Atom]` or `[]`, then the lists are appended.

**joint_submission_status**
- (D0) Input problems.
- (D1) `may_not_combine` if `time_limits_met` is false, or both recovery keys are false.
- (D2) `may_combine` if time limits are met and one recovery key is true.
- (D3) The first absent of `time_limits_met`, `regular_activities_recovered`, `root_cause_analysis_completed`.
- Cite `[art_2]`.

**recurring_incidents_status**
- (E0) Input problems.
- (E1) Either key false gives `no_aggregation_duty`.
- (E2) Providing key absent: `indeterminate`.
- (E3) Judgement absent: `indeterminate`.
- (E4) Judgement unsure: `needs_legal_review(open_textured(recurring_incidents_cumulatively_meet_major_conditions, cite(eu_reg_2025_302_art_3)), [inputs_relied_on([providing_information_on_non_major_recurring_incidents-true, recurring_incidents_cumulatively_meet_major_conditions-unsure])])`.
- (E5) `provide_in_aggregated_form`.
- Cite `[art_3]`.

**secure_channel_status**
- (F0) Input problems.
- (F1) Able: `use_secure_electronic_channel` `[art_4_1]`.
- (F2) Able key absent: `indeterminate`. The keys behind it are not named.
- (F3) Unable, and resubmission false or now-able false: `inform_through_other_agreed_secure_means` `[art_4_1, art_4_2]`.
- (F4) The first absent of the two behind keys.
- (F5) `resubmit_through_secure_electronic_channel`.

**reclassification_status**
- (G0) Input problems.
- (G1) Either key false: `no_reclassification_notification`.
- (G2) The first absent key.
- (G3) `notify_reclassification([incident_field_1_1, incident_field_2_10])`.
- Cite `[art_5]`.

**outsourcing_notification_status**
- (H0) Input problems.
- (H1) Outsourced: `inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code])` `[art_6_1, art_6_2]`.
- (H2) Outsourced key absent: `indeterminate`.
- (H3) Ended: `inform_of_end_of_outsourcing` `[art_6_3]`.
- (H4) Ended key absent: `indeterminate`.
- (H5) `no_outsourcing_notification` `[art_6_1, art_6_3]`.

**aggregated_reporting_status**
- (I0) Input problems.
- (I1) Any of the seven conditions false, or the excluded type true: `may_not_aggregate`.
- (I2) The first absent of the eight keys.
- (I3) `may_aggregate`.
- Cites `[art_7_1, art_7_1_a … art_7_1_e, art_7_2]`.
- The 'any' test is one clause through a deterministic `blocking_value_present/1`, so several false keys still give one answer.

**cyber_threat_notification_duties**
- (J0) Input problems.
- (J1) False: `no_cyber_threat_template_duty` `[art_8_1]`.
- (J2) Absent: `indeterminate`.
- (J3) `duties([use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate])` `[art_8_1, art_8_2]`.

**cyber_threat_field_requirement**
- (K0) Input problems: the profile problems, then `wrong_type(cyber_threat_field)`.
- (K1) Column `yes`: `required`.
- (K2) Column `yes_if`: the condition test.
- Cites `[art_8_1, III, IV]`.

**Determinism discipline**
- 'Either / any is false' tests must not yield one solution per witness. Express them through a single deterministic helper over the key list: the first blocking key in order, with mutually exclusive clauses.
- Never use `once/1`, cut or if-then-else.

**`requirement(RequirementId, Profile, Status, Citation)`**
- This supplies the checklist. There is one requirement id per limb of each question, for example `article_2_time_limits_met`, `article_2_recovery_or_root_cause`, `article_7_1_a_third_party_origin`.
- Each has three exclusive clauses (met / unmet / unknown) and a cite.

### 6.3 Verdict atoms of this slice

All the atoms of §1. This slice is their only producer.

### 6.4 Shared with another slice

None. There is no second slice. `kernel.clausal` carries only domain-neutral floor predicates, and nothing statutory.

## 7. kernel.clausal (shared floor)

- `attribute_list(Profile)`: true for a proper list whose every element is `attribute(_, _)`. Unbound, partial, or an unbound element gives false. It is safe on any term.
- `key_occurrences(Profile, Key, Count)`: counts by `==`.
- `distinct_unknown_keys(Profile, ContractKeys, UnknownKeys)`: first-occurrence order, by `==`. Unbound-variable keys are kept as the same variable.
- `value_has_type(Type, Value)`:
  - `fact` takes `true` / `false`;
  - `judgement` additionally takes `unsure`;
  - an unbound value fails the check (wrong_type), tested with `nonvar` first.
- `profile_problems(Profile, Problems)`: `[wrong_type(profile)]` for a non-list. Otherwise, in contract-key order, `duplicate_key` or `wrong_type`; then the `unknown_key`s.
- `dora_incident_report_content_input_problems/2` calls `profile_problems/2` with the slice's `contract_key/2`. The argument problems are appended by each query's step 0.
