# SIGNATURE — eu/dora_incident_report_content

## 0 Public query surface (summary)

The domain has fourteen contract predicates: thirteen queries and one input check. All of them are defined in the single determination slice `dora_incident_report_content.clausal`, re-exported by `queries.clausal` and by the package facade.

Each call yields EXACTLY ONE solution. Every query has two outputs, RESULT and CITATIONS.

- **RESULT** is exactly one of:
  - a bare contract atom;
  - a result compound: `duties/1`, `notify_reclassification/1`, `inform_of_outsourcing/1`, `items/1` or `minimum_items/1`;
  - a status compound: `indeterminate([Key])`, `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])` or `input_problems(Problems)`.
- **CITATIONS** is a flat list of `cite(Key)`, compared as a set. It is `[]` for every status.

The bare atom `indeterminate` is never written. No floats, strings or records are returned.

Totality and determinism are claimed for every argument term, unbound included. They are proved in tests through `validate_props`: `prop_totality/3`, `prop_determinism/3` and `prop_citation_complete/3`.

No statutory figure exists in this order: no money, no period, no threshold. So there is no `constant_value` declaration and no numeric or date profile key. The domain computes no clock.

## 1 Verdict STATUS atoms (replacing the scaffold placeholder)

The scaffold placeholder `{required, permitted, not_applicable}` is replaced.

### Facade STATUS

`dora_incident_report_content_status/2` and `decide_dora_incident_report_content/2` summarise the seven profile-only status queries:
- `joint_submission_status`
- `recurring_incidents_status`
- `secure_channel_status`
- `reclassification_status`
- `outsourcing_notification_status`
- `aggregated_reporting_status`
- `cyber_threat_notification_duties`

The facade STATUS is one atom, taken in this precedence:

| Atom | Meaning |
|---|---|
| `profile_rejected` | the input check gives non-empty PROBLEMS |
| `facts_missing` | at least one of the seven answers is `indeterminate/1` (missing-key-first) |
| `referred_to_lawyer` | no answer is indeterminate and at least one is `needs_legal_review/2` |
| `obligations_determined` | all seven answers are final |

### Per-query RESULT atoms (from THE CALLED CONTRACT)

- `incident_field_requirement`: `required`, `may_complete_where_information_held`, `not_required`, `not_named_for_reclassification`.
- `report_field_type`: the twelve field type atoms:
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
- `incident_report_duties`: `duties(List)`. The duty atoms, in this fixed and scored order:
  1. `use_annex_i_template`
  2. `complete_required_fields`
  3. `complete_reclassification_fields`
  4. `ensure_complete_and_accurate`
  5. `provide_estimated_values`
  6. `update_previously_provided_information`
  7. `follow_annex_ii_glossary`
  8. `submit_individual_report_on_request`
- `joint_submission_status`: `may_combine`, `may_not_combine`.
- `recurring_incidents_status`: `provide_in_aggregated_form`, `no_aggregation_duty`.
- `secure_channel_status`: `use_secure_electronic_channel`, `inform_through_other_agreed_secure_means`, `resubmit_through_secure_electronic_channel`.
- `reclassification_status`: `notify_reclassification([incident_field_1_1, incident_field_2_10])`, `no_reclassification_notification`.
- `outsourcing_notification_status`: `inform_of_outsourcing([third_party_name, third_party_contact_details, third_party_identification_code])`, `inform_of_end_of_outsourcing`, `no_outsourcing_notification`.
- `aggregated_reporting_status`: `may_aggregate`, `may_not_aggregate`.
- `cyber_threat_notification_duties`: `duties([use_annex_iii_template, follow_annex_iv_glossary, ensure_complete_and_accurate])`, `no_cyber_threat_template_duty`.
- `cyber_threat_field_requirement`: `required`, `not_required`.
- `report_information_requirement`: `required`, `required_where_applicable`, `required_where_available`, `not_named_for_this_document`.
- `report_information_items`: `minimum_items(List)` or `items(List)`, where List is a list of `item(InformationItem, Qualifier)`.

### Problem terms

`duplicate_key(Key)`, `wrong_type(Key)`, `unknown_key(Key)`.

The argument problems are:
- `wrong_type(profile)`
- `wrong_type(report_type)`
- `wrong_type(incident_field)`
- `wrong_type(cyber_threat_field)`
- `wrong_type(report_field)`
- `wrong_type(document)`
- `wrong_type(information_item)`

### Result constructors

These are exported and never called as queries: `duties/1`, `notify_reclassification/1`, `inform_of_outsourcing/1`, `items/1`, `minimum_items/1`, `item/2`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## 2 Profile keys (54, in root_exports / input_contract order)

PROFILE is `[attribute(Key, Value), ...]`. It is read only with `profile_get/3`, by presence first and then by value.

There are two value types:
- `fact` = the atoms `true` / `false`;
- `judgement` = `true` / `false` / `unsure`.

No numeric keys and no date keys exist: the order states no amount and computes no clock.

### Articles 1 to 8 (24 keys)

1. `accurate_data_available` — fact. Art 1(3).
2. `previously_provided_information_changed` — fact. Art 1(4).
3. `competent_authority_requested_individual_report` — fact. Art 7(3).
4. `time_limits_met` — fact. Art 2; DR 2025/301 Art 5 is not formalised.
5. `regular_activities_recovered` — fact. Art 2.
6. `root_cause_analysis_completed` — fact. Art 2.
7. `providing_information_on_non_major_recurring_incidents` — fact. Art 3.
8. `recurring_incidents_cumulatively_meet_major_conditions` — JUDGEMENT. Art 3, resting on DR 2024/1772 Art 8(2).
9. `able_to_use_secure_electronic_channel` — fact. Art 4(1)-(2).
10. `competent_authority_requires_resubmission` — fact. Art 4(2).
11. `now_able_to_use_secure_electronic_channel` — fact. Art 4(2).
12. `incident_previously_reported_as_major` — fact. Art 5.
13. `entity_concluded_criteria_never_fulfilled` — fact. Art 5.
14. `reporting_obligation_outsourced` — fact. Art 6(1)-(2).
15. `outsourcing_ended` — fact. Art 6(3).
16. `provider_reporting_obligations_outsourced` — fact. Art 7(1) lead words.
17. `incident_originates_from_third_party_ict_service_provider` — fact. Art 7(1)(a).
18. `provider_serves_more_than_one_entity_or_group` — fact. Art 7(1)(b).
19. `classified_major_by_each_covered_entity` — fact. Art 7(1)(c).
20. `affected_entities_in_single_member_state` — fact. Art 7(1)(d), first part.
21. `covered_entities_supervised_by_same_authority` — fact. Art 7(1)(d), second part.
22. `authorities_explicitly_permitted_aggregation` — fact. Art 7(1)(e).
23. `covered_entities_include_excluded_type` — fact. Art 7(2).
24. `notifying_significant_cyber_threat` — fact. Art 8(1).

### Annex II condition keys (22 keys)

25. `affected_entity_differs_from_submitting_entity` — fact. Fields 1.5, 1.6.
26. `financial_entity_belongs_to_group` — fact. Fields 1.13, 1.14.
27. `geographical_spread_threshold_met` — JUDGEMENT. Fields 2.6, 3.18, 3.19.
28. `incident_originates_from_third_party_provider_or_other_financial_entity` — fact. Field 2.8.
29. `other_information_not_covered_by_template` — fact. Field 2.10.
30. `competent_authority_reference_code_provided` — fact. Field 3.1.
31. `incident_caused_service_downtime` — fact. Fields 3.3, 3.16.
32. `relevant_clients_or_financial_counterparts_threshold_met` — JUDGEMENT. Field 3.8.
33. `transactions_affected` — fact. Fields 3.9, 3.10, 3.11.
34. `reputational_impact_threshold_met` — JUDGEMENT. Fields 3.13, 3.14.
35. `duration_and_service_downtime_threshold_met` — JUDGEMENT. Field 3.17.
36. `data_losses_threshold_met` — JUDGEMENT. Fields 3.20, 3.21.
37. `other_incident_type_selected` — fact. Field 3.24.
38. `cybersecurity_related_incident_type_selected` — fact. Fields 3.25, 3.26, 3.35.
39. `other_threat_technique_selected` — fact. Field 3.26.
40. `infrastructure_components_affected` — fact. Field 3.29.
41. `other_authorities_informed` — fact. Field 3.32.
42. `temporary_actions_taken_or_planned` — fact. Field 3.34.
43. `other_root_cause_type_selected` — fact. Field 4.4.
44. `risk_to_critical_functions_for_resolution` — JUDGEMENT. Field 4.10.
45. `resolvability_affected` — JUDGEMENT. Field 4.11.
46. `major_incident_comprises_recurring_incidents` — fact. Fields 4.15, 4.16.

### Annex IV condition keys (8 keys)

47. `report_not_provided_by_affected_entity_directly` — fact. Field 3.
48. `notifying_entity_differs_from_submitting_entity` — fact. Fields 4, 5.
49. `second_contact_name_available` — fact. Field 9.
50. `second_contact_email_available` — fact. Field 10.
51. `second_contact_telephone_available` — fact. Field 11.
52. `other_stakeholders_informed_of_threat` — fact. Field 18.
53. `indicators_of_compromise_available` — fact. Field 19.
54. `other_threat_information_available` — fact. Field 20.

### Argument enumerations (not profile keys)

- `report_type` (4): `initial_notification`, `intermediate_report`, `final_report`, `major_incident_reclassified_as_non_major`.
- `incident_field` (76): `incident_field_1_1` .. `incident_field_1_15`, `incident_field_2_1` .. `incident_field_2_10`, `incident_field_3_1` .. `incident_field_3_35`, `incident_field_4_1` .. `incident_field_4_16`.
- `cyber_threat_field` (20): `cyber_threat_field_1` .. `cyber_threat_field_20`.
- `report_field` (96): the 76 incident fields, then the 20 cyber threat fields.
- `document` (4): `initial_notification`, `intermediate_report`, `final_report`, `voluntary_notification`.
- `information_item` (43): the atoms of THE INFORMATION TABLE, in the order of each atom's first row.

## 3 Citation-key atoms (citations.clausal, canonical lexicon scheme)

### IR 2025/302 articles

- `eu_reg_2025_302_art_1_1`
- `eu_reg_2025_302_art_1_1_a`
- `eu_reg_2025_302_art_1_1_b`
- `eu_reg_2025_302_art_1_1_c`
- `eu_reg_2025_302_art_1_2`
- `eu_reg_2025_302_art_1_3`
- `eu_reg_2025_302_art_1_4`
- `eu_reg_2025_302_art_1_5`
- `eu_reg_2025_302_art_2`
- `eu_reg_2025_302_art_3`
- `eu_reg_2025_302_art_4_1`
- `eu_reg_2025_302_art_4_2`
- `eu_reg_2025_302_art_5`
- `eu_reg_2025_302_art_6_1`
- `eu_reg_2025_302_art_6_2`
- `eu_reg_2025_302_art_6_3`
- `eu_reg_2025_302_art_7_1`
- `eu_reg_2025_302_art_7_1_a`
- `eu_reg_2025_302_art_7_1_b`
- `eu_reg_2025_302_art_7_1_c`
- `eu_reg_2025_302_art_7_1_d`
- `eu_reg_2025_302_art_7_1_e`
- `eu_reg_2025_302_art_7_2`
- `eu_reg_2025_302_art_7_3`
- `eu_reg_2025_302_art_8_1`
- `eu_reg_2025_302_art_8_2`

### IR 2025/302 annex rows

- `eu_reg_2025_302_annex_i_A_B` and `eu_reg_2025_302_annex_ii_A_B` for every incident field A.B. That is 76 + 76 keys, for A_B in 1_1..1_15, 2_1..2_10, 3_1..3_35 and 4_1..4_16. Example: `eu_reg_2025_302_annex_ii_3_26`.
- `eu_reg_2025_302_annex_iii_N` and `eu_reg_2025_302_annex_iv_N` for N in 1..20. That is 20 + 20 keys.

### DR 2025/301 lead-in keys (the Article unit with its heading and lead-in words)

- `eu_reg_2025_301_art_1`
- `eu_reg_2025_301_art_2`
- `eu_reg_2025_301_art_3`
- `eu_reg_2025_301_art_4`
- `eu_reg_2025_301_art_6`

### DR 2025/301 point keys (45)

- Art 1: `eu_reg_2025_301_art_1_a` .. `_1_g`
- Art 2: `eu_reg_2025_301_art_2_a` .. `_2_j`
- Art 3: `eu_reg_2025_301_art_3_a` .. `_3_l`
- Art 4: `eu_reg_2025_301_art_4_a` .. `_4_f`
- Art 6: `eu_reg_2025_301_art_6_a` .. `_6_j`

No shortened citation atom is ever invented.

## 4 Public predicates (one line each)

### Contract queries

- `incident_field_requirement(Profile, ReportType, IncidentField, Result, Citations)`: required / may complete in advance / not required / not named for reclassification. Steps A0-A4. Cites IR Art 1(1), its point (a), (b) or (c), Art 1(5) and the Annex I and Annex II rows. For the reclassification submission it cites Art 5 and both rows.
- `report_field_type(ReportField, Result, Citations)`: the field type atom. Takes no profile. Cites Art 1(5) and the Annex II row, or Art 8(1) and the Annex IV row.
- `incident_report_duties(Profile, ReportType, Result, Citations)`: `duties(List)` per steps C0-C3. Cites IR Art 1(1)-(5), the point of Art 1(1) and Art 7(3). For the reclassification submission it cites Art 5 and Art 1(5).
- `joint_submission_status(Profile, Result, Citations)`: may_combine or may_not_combine. Cites IR Art 2.
- `recurring_incidents_status(Profile, Result, Citations)`: provide_in_aggregated_form or no_aggregation_duty, or a referral. Cites IR Art 3.
- `secure_channel_status(Profile, Result, Citations)`: use the channel, inform by other means, or resubmit. Cites IR Art 4(1), and Art 4(2) where it applies.
- `reclassification_status(Profile, Result, Citations)`: notify_reclassification([1.1, 2.10]) or nothing to notify. Cites IR Art 5.
- `outsourcing_notification_status(Profile, Result, Citations)`: inform of the outsourcing, inform of its end, or nothing to notify. Cites IR Art 6(1)-(3).
- `aggregated_reporting_status(Profile, Result, Citations)`: may_aggregate or may_not_aggregate. Cites IR Art 7(1), its points (a) to (e), and Art 7(2).
- `cyber_threat_notification_duties(Profile, Result, Citations)`: the Art 8 duties list, or no duty. Cites IR Art 8(1)-(2).
- `cyber_threat_field_requirement(Profile, CyberThreatField, Result, Citations)`: required or not_required. Cites IR Art 8(1) and the Annex III and Annex IV rows.
- `report_information_requirement(Document, InformationItem, Result, Citations)`: the qualifier, or not_named_for_this_document. Takes no profile. Cites the DR lead-in key and the point key, or the lead-in keys of the document's Articles.
- `report_information_items(Document, Result, Citations)`: `minimum_items/1` or `items/1`. Takes no profile. Cites the DR lead-in keys and every listed point key.
- `dora_incident_report_content_input_problems(Profile, Problems)`: the bare problems list, per THE INPUT CHECK.

### Facade (scaffold names kept)

- `decide_dora_incident_report_content(Profile, dora_incident_report_content_verdict(Status, Citations))`: Status is the facade atom of section 1. Citations is the set union of the citations of the seven profile-only answers. This serves #3 status_determination.
- `dora_incident_report_content_status(Profile, Status)`: Status only. This serves #3.
- `dora_incident_report_content_checklist(Profile, Checklist)`: Checklist is `[check(QueryName, Result, Citations), ...]`, one item for each of the seven profile-only queries, in the order listed in section 1. Each item carries its own `cite(...)` list, empty for a status. This serves #7 justification and #14 obligation_surfacing.
- `dora_incident_report_content_what_if(Profile, Key, Value, Verdict)`: replaces or adds `attribute(Key, Value)` via `formalize_lib:profile_set/3`, then calls `decide_dora_incident_report_content/2`.
- `fixtures`: named example profiles and argument tuples in `fixtures.clausal`, covering the cases of readings (27) and (40).

### Query-type mapping

- #14 obligation_surfacing: `incident_report_duties/4`, `cyber_threat_notification_duties/3`, `outsourcing_notification_status/3`, `reclassification_status/3`.
- #3 status_determination: `joint_submission_status/3`, `aggregated_reporting_status/3`, `secure_channel_status/3`, `recurring_incidents_status/3` and the facade status.
- #1 factual_lookup: `report_field_type/3`, `report_information_requirement/4`, `report_information_items/3`, `incident_field_requirement/5`, `cyber_threat_field_requirement/4`.
- #7 justification: the checklist, where every item carries its `cite(...)` list.
- Open-textured idiom: the eight JUDGEMENT keys. `unsure` gives `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`. No crisp test is invented.

## 5 Planned reuse (manifest `uses:`)

- `formalize_lib`: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3` (what-if), `profile_keys/2` (input check), `memberd/2`, `not_member/2`, `attribute/2`.
  - `check_tri/4` is NOT used for the condition test. The order needs `indeterminate([K])` with exactly the missing key, and a referral with a row-specific citation, so these statuses are built from row facts rather than from the kit's `unknown/1` shape.
  - `assess/6` is NOT used. The contract results are not the met/unmet/unknown checklist, so wrapping them would change the scored shapes.
- `validate_props` (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- `kit/query_combinators`: not needed. `override_key/4` works on dicts, and the profile is an attribute list, so `profile_set/3` is used instead.
- Not used:
  - `deadline_lib`, `rolling_window` and `date_time` — no clock (reading (26));
  - `currency_vocab` and `country` — no value checked (reading (17));
  - `compliance_lib` — the deontic results are the contract's own atoms, not the modality lattice;
- `list_item/3`: not needed, because lists are built in table order through ordered facts.

## 6 File layout (unchanged)

The chain is: `kernel` -> `citations` -> `parameters` -> `dora_incident_report_content` -> `queries` -> `fixtures` -> package facade.

- **kernel.clausal** — the SHARED floor:
  - the typed input contract facts `contract_key(Key, Type)`, 54 rows in order;
  - `key_type_accepts(Type, Value)`;
  - the profile input check `dora_incident_report_content_input_problems/2`. It is used by every PROFILE query in the slice and by the facade.

  It also holds the shared lookup `key_value_state(Profile, Key, State)`, where State is one of:
  - `absent`
  - `value(true)`
  - `value(false)`
  - `value(unsure)`

  Only these predicates live here.
- **citations.clausal** — `citation_vocabulary/1` facts for every key in section 3, with no rules.
- **parameters.clausal** — intentionally holds no `constant_value`, because the order contains no statutory figure. A comment states this. The tables are statutory VALUE facts that live in the slice, per the slice rule.
- **queries.clausal** — re-exports the thirteen queries and the input check.
- **fixtures.clausal** — named cases.
- **Facade** — the five scaffold names.

## 7 Determination slice: dora_incident_report_content.clausal

### 7.1 Statutory VALUE facts owned here

**Field table, incident fields.** `incident_field_row(Field, InitialColumn, IntermediateColumn, FinalColumn, ConditionKeys, FieldType)` — 76 rows transcribed from THE FIELD TABLE.
- Each column is `yes`, `no` or `yes_if`.
- ConditionKeys is `[]` when no column is yes_if, `[Key]` for one key, or `[cybersecurity_related_incident_type_selected, other_threat_technique_selected]` for `incident_field_3_26`.
- The order of the rows is the order of the incident_field enumeration.

**Field table, cyber threat fields.** `cyber_threat_field_row(Field, Column, ConditionKeys, FieldType)` — 20 rows; Column is `yes` or `yes_if`.

**Field citations.** `field_number_key(Field, AnnexTemplateKey, AnnexGlossaryKey)` gives:
- the Annex I / Annex II citation keys of each incident field;
- the Annex III / Annex IV citation keys of each cyber threat field.

**Report columns and points.** `report_column(ReportType, ColumnPosition, PointKey)`:
- `initial_notification`: position 1, `eu_reg_2025_302_art_1_1_a`;
- `intermediate_report`: position 2, `eu_reg_2025_302_art_1_1_b`;
- `final_report`: position 3, `eu_reg_2025_302_art_1_1_c`.

**Judgement keys.** `judgement_key/1` lists the 8 judgement keys. Its type information is also in the kernel contract and must agree with it; a test checks this.

**Referral rows.** `referral_row(Query, Subject, Key, Citation, Inputs)`:
- 11 rows for `incident_field_requirement`, one for each judgement-conditioned field: 2.6, 3.8, 3.13, 3.14, 3.17, 3.18, 3.19, 3.20, 3.21, 4.10, 4.11. In each, Citation is the field's Annex II cite and Inputs is `[Key]`.
- 1 row for `recurring_incidents_status`, with Citation `cite(eu_reg_2025_302_art_3)` and Inputs `[providing_information_on_non_major_recurring_incidents, recurring_incidents_cumulatively_meet_major_conditions]`.
- PAIRS is built from Inputs in root_exports order, with the values as given in the profile.

**Information table.** `information_row(Article, PointLetter, InformationItem, Qualifier, PointCitationKey)` — 45 rows in the order of the law, copied from THE INFORMATION TABLE.

**Article lead-in keys.** `article_lead_in(Article, LeadInKey)`, for Articles 1, 2, 3, 4 and 6.

**Document articles.** `document_article(Document, Article)`, in order:
- `initial_notification`: 1, 2;
- `intermediate_report`: 1, 3;
- `final_report`: 1, 4;
- `voluntary_notification`: 6.

**List functor per document.** `document_list_kind(Document, Kind)`, with Kind `minimum` for initial_notification and intermediate_report, and `closed` for final_report and voluntary_notification.

**Information item enumeration.** `information_item_atom/1` — 43 atoms in first-row order. This is derived and checked: each of the 43 atoms has exactly one first row, and no document has two rows for one atom.

**Fixed result lists.** Duty order facts `duty_rank(Duty, Rank)`. The fixed lists of reclassification fields, outsourcing items and cyber threat duties are written directly in the clause heads.

### 7.2 Rules / requirements

**Shared step 0.** Each PROFILE query begins with the kernel input check, then appends the argument problems in argument order. If the problems are non-empty, the answer is `input_problems(P)` with `[]`.

The disjoint final clauses are guarded by `Problems == []`, written as unification with `[]`. This disjointness is enforced without cuts.

**Condition test.** `condition_test(Profile, Field, Outcome)`, where Outcome is one of:
- `holds(true)`
- `holds(false)`
- `status(indeterminate([Key]))`
- `status(needs_legal_review(...))`

With one key:
- true gives holds(true);
- false gives holds(false);
- absent gives indeterminate;
- unsure (judgement keys only) gives a referral from the referral row.

With the two keys of field 3.26:
- either key false gives holds(false);
- otherwise the first absent key in order gives indeterminate;
- otherwise holds(true).

**Requirement rules (one rule per contract step).**

- **incident_field_requirement** A0-A4.
  - The later-column search for A4 is `first_later_column(Position, Row, LaterColumn)`.
  - A check fact asserts the table invariant: a yes_if later column has yes_if in every later column, with the same keys.
- **report_field_type** B0-B1.
- **incident_report_duties** C0-C3. The allowed keys per report type are given by `duty_key_allowed(ReportType, Key)`. The duty list is built in the fixed rank order through ordered facts. No sorting at runtime is needed.
- **joint_submission_status** D0-D3.
- **recurring_incidents_status** E0-E5. The missing key is named before the referral.
- **secure_channel_status** F0-F5. The two later keys are BEHIND `able_to_use_secure_electronic_channel`.
- **reclassification_status** G0-G3.
- **outsourcing_notification_status** H0-H5. `outsourcing_ended` is BEHIND `reporting_obligation_outsourced`.
- **aggregated_reporting_status** I0-I3. Any blocking value decides alone; otherwise the first absent key of the eight, in their order, is named.
- **cyber_threat_notification_duties** J0-J3.
- **cyber_threat_field_requirement** K0-K2. It never reads `notifying_significant_cyber_threat`.
- **report_information_requirement** M0-M2. The argument check gives `wrong_type(document)` and then `wrong_type(information_item)`. An unbound argument is caught with a `var/1` guard and is never enumerated.
- **report_information_items** N0-N1. LIST is built by an ordered walk over `document_article` and `information_row`. Citations are the lead-in keys plus the point keys, each written once.

### 7.3 Style constraints for the author

- Ground verdicts go in clause heads (C17). There is one clause per disjoint route.
- Do not use `!`, `->`, `*->` or `once/1`.
- Booleans are the atoms `true` / `false`.
- Write one goal per line and use full-word identifiers. Avoid the segments 'info', 'desc', 'requirement' short forms and similar. Contract atoms such as `lei_code`, `iso_8601_utc_date_time` and `ict` are fixed by the order and kept as given.
- Every query yields exactly one solution.

### 7.4 Verdict atoms of this slice

All the RESULT atoms and compounds of section 1, per query. The facade STATUS atoms belong to the facade, not to this slice.

### 7.5 Predicates shared with another slice (in kernel.clausal only)

- `contract_key/2`
- `key_type_accepts/2`
- `key_value_state/3`
- `dora_incident_report_content_input_problems/2`

Nothing else is shared: the field table, the information table and the referral rows stay in the slice.

### 7.6 Tests (seven modes, per-rule)

**Field and type coverage.**
- Every incident field is asked of `incident_field_requirement` with every report type.
- Every Annex II condition key is tested set true and set false. Each judgement key is also tested absent and unsure, with the exact PAIRS.
- All 96 fields are asked of `report_field_type`.
- All 20 fields are asked of `cyber_threat_field_requirement`.

**Information queries.**
- All 59 named pairs.
- A sample of the pairs not named, including both sides of each shared atom.
- The four lists.
- The argument faults: each argument alone, both together, unbound, and the reclassification atom given as a DOCUMENT.

**Input check.**
- duplicate_key, wrong_type and unknown_key, in the scored order.
- Distinct unbound keys and the same unbound key twice.
- A non-list profile and a partial list.
- An unbound value.

**Order and solution count.**
- The scored list orders.
- The exactly-one-solution count via `findall` + `length(_, 1)`.
- Every negative test is paired with a positive test over the same case.
