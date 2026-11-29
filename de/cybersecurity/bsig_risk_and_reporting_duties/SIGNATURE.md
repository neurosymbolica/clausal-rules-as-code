# SIGNATURE — de/cybersecurity/bsig_risk_and_reporting_duties

Public surface: the eleven queries of THE CALLED CONTRACT, the input check `bsig_risk_and_reporting_duties_input_problems/2`, and the scaffold facade `decide_bsig_risk_and_reporting_duties(PROFILE, bsig_risk_and_reporting_duties_verdict(STATUS, CITATIONS))`, `bsig_risk_and_reporting_duties_status(PROFILE, STATUS)`, `bsig_risk_and_reporting_duties_checklist(PROFILE, CHECKLIST)`, `bsig_risk_and_reporting_duties_what_if(PROFILE, KEY, VALUE, VERDICT)`. PROFILE is an attribute list `[attribute(KEY, VALUE), ...]` read only with `profile_get/3`. TOTALITY: every predicate yields a result for every term it is given (the input check never fails and never raises). DETERMINISM: every call yields exactly ONE solution (counted, not deduplicated), by disjoint step guards, never by `!`, `->`, `*->`, `once/1` or findall tricks. No query reads a clock or today's date. No figure is imported: the three statutory figures are declared in the slice.

Layout (unchanged): `kernel -> citations -> parameters -> bsig_risk_and_reporting_duties -> queries -> fixtures -> package facade`; every file name and module name of the scaffold is kept; the seven test modes and the v2 manifest are kept.

## 1 Verdict STATUS atoms (replace the placeholder `{ required, permitted, not_applicable }`)

Final RESULT atoms (bare atoms):
`applies`, `applies_with_priority_of_commission_implementing_act`, `does_not_apply`, `significant`, `not_significant`, `no_reporting_duty`, `on_time`, `met`, `not_met`, `must_inform_recipients_without_undue_delay`, `must_inform_recipients_and_bundesamt`, `no_duty`, `liable_under_company_law_rules`, `liable_under_this_act`, `no_liability_under_section_38`.

Final RESULT compounds: `steps(LIST)` with `step_due(STEP, LIMIT, cite(KEY))`; `late(hour_limit)`, `late(without_undue_delay)`; `ends(date(Y, M, D))` (Y from 1 to 10000).

Step atoms in LIST: `early_initial_report`, `incident_report`, `interim_report`, `final_report`, `progress_report`, `final_report_after_handling`, `critical_facility_information`.
LIMIT terms: `hours_after_awareness(24)`, `hours_after_awareness(72)`, `months_after_incident_report(1)`, `on_request_of_bundesamt`, `at_final_report_due`, `after_final_handling_no_period_stated`, `with_the_reports`.

Status compounds (never final; BASIS [] and CITATIONS []):
- `indeterminate([KEY])` — exactly one bare key; the bare atom `indeterminate` is NEVER written.
- `needs_legal_review(open_textured(KEY, cite(CITATION)), [inputs_relied_on(PAIRS)])`.
- `needs_legal_review(cross_reference_unresolved(cite(de_bsig_2_nr_11_schlussteil), cite(bsig_section_56_absatz_5_regulation_definition_statement)), [resolution(cite(bsig_section_56_absatz_5_regulation_definition_statement), not_attempted), inputs_relied_on(PAIRS)])` — THE REGULATION REFERRAL / THE ABSENT-FACT REFERRAL (differ only in the last PAIRS element). An optional `provenance(CLAUSE, CITATIONS)` CONTEXT element is not written by this package.
- `input_problems(PROBLEMS)` with problem terms `duplicate_key(KEY)`, `wrong_type(KEY)`, `unknown_key(KEY)`, and argument terms `wrong_type(profile)`, `wrong_type(step)`, `wrong_type(hours_elapsed)`, `wrong_type(incident_report_date)`, `wrong_type(action_date)`.

BASIS terms: `measure(NAME, cite(KEY))`, `duty(NAME, cite(KEY))`, `permitted_way(publication_on_the_entity_website, cite(de_bsig_35_1_3))`, `outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, ATTESTED)`.

Facade STATUS (eligibility, query type #2): the RESULT of `risk_management_measures_duty`, i.e. `applies` | `applies_with_priority_of_commission_implementing_act` | `does_not_apply` | `indeterminate([KEY])` | `input_problems(PROBLEMS)`; labels for summaries `labels(applies, indeterminate, does_not_apply)`.

## 2 Profile keys (twenty-one, root_exports and input_contract order; all optional)

| # | Key | Type | Values |
|---|---|---|---|
| 1 | `entity_class` | enumeration | `besonders_wichtige_einrichtung`, `wichtige_einrichtung`, `neither` |
| 2 | `einrichtungsart_named_in_section_30_absatz_3` | crisp | `true`, `false` |
| 3 | `entity_of_the_federal_administration` | crisp | `true`, `false` |
| 4 | `event_is_security_incident` | crisp | `true`, `false` |
| 5 | `reporting_channel_established` | crisp | `true`, `false` |
| 6 | `bundesamt_ordered_recipient_information` | crisp | `true`, `false` |
| 7 | `severe_operational_disruption_or_financial_loss` | judgement | `true`, `false`, `unsure` |
| 8 | `considerable_damage_to_other_persons` | judgement | `true`, `false`, `unsure` |
| 9 | `bundesamt_requested_interim_report` | crisp | `true`, `false` |
| 10 | `incident_ongoing_at_final_report_due` | crisp | `true`, `false` |
| 11 | `operator_of_critical_facility` | crisp | `true`, `false` |
| 12 | `incident_affects_or_could_affect_operated_critical_facility` | judgement | `true`, `false`, `unsure` |
| 13 | `early_initial_report_without_undue_delay` | judgement | `true`, `false`, `unsure` |
| 14 | `incident_report_without_undue_delay` | judgement | `true`, `false`, `unsure` |
| 15 | `entity_in_a_sector_named_in_section_35_absatz_2` | crisp | `true`, `false` |
| 16 | `significant_cyber_threat` | judgement | `true`, `false`, `unsure` |
| 17 | `recipient_interests_prevail` | judgement | `true`, `false`, `unsure` |
| 18 | `management_duty_breached` | crisp | `true`, `false` |
| 19 | `damage_culpably_caused` | judgement | `true`, `false`, `unsure` |
| 20 | `company_law_contains_liability_rule` | crisp | `true`, `false` |
| 21 | `significant_incident_defined_by_regulation_under_section_56_absatz_5` | outside_fact | `attested(true or false, attestation(BY, AT, REASON, EVIDENCE))` |

Query arguments (not profile keys): STEP `early_initial_report` | `incident_report`; HOURS_ELAPSED non-negative integer (whole hours, partial hour rounded UP by the caller); INCIDENT_REPORT_DATE and ACTION_DATE ground `date(Year, Month, Day)` of three bare integers, a real Gregorian day in years 1 to 9999. No money and no other numeric key. `true`/`false` are never pinned in verdict_vocabulary or root_exports. outside_facts: one row, kind attested (fetcher none), key 21.

## 3 Citation-key atoms (canonical lexicon scheme, `_lexicon/citations.yaml`)

`de_bsig_2_nr_6`, `de_bsig_2_nr_10`, `de_bsig_2_nr_11`, `de_bsig_2_nr_11_a`, `de_bsig_2_nr_11_b`, `de_bsig_2_nr_11_schlussteil`, `de_bsig_2_nr_13`, `de_bsig_2_nr_22`, `de_bsig_2_nr_40`, `de_bsig_2_nr_41`,
`de_bsig_30_1_1`, `de_bsig_30_1_2`, `de_bsig_30_1_3`, `de_bsig_30_2_1`, `de_bsig_30_2_2`, `de_bsig_30_2_2_nr_1`, `de_bsig_30_2_2_nr_2`, `de_bsig_30_2_2_nr_3`, `de_bsig_30_2_2_nr_4`, `de_bsig_30_2_2_nr_5`, `de_bsig_30_2_2_nr_6`, `de_bsig_30_2_2_nr_7`, `de_bsig_30_2_2_nr_8`, `de_bsig_30_2_2_nr_9`, `de_bsig_30_2_2_nr_10`, `de_bsig_30_3_1`,
`de_bsig_31_1_1`, `de_bsig_31_2_1`, `de_bsig_31_2_2`, `de_bsig_31_2_3`, `de_bsig_31_2_4`, `de_bsig_31_2_5`,
`de_bsig_32_1_1`, `de_bsig_32_1_1_nr_1`, `de_bsig_32_1_1_nr_2`, `de_bsig_32_1_1_nr_3`, `de_bsig_32_1_1_nr_4`, `de_bsig_32_1_2`, `de_bsig_32_2_1`, `de_bsig_32_2_2`, `de_bsig_32_3_1`,
`de_bsig_35_1_1`, `de_bsig_35_1_3`, `de_bsig_35_2_1`, `de_bsig_35_2_2`, `de_bsig_35_2_3`,
`de_bsig_38_1_1`, `de_bsig_38_2_1`, `de_bsig_38_2_2`, `de_bsig_38_3_1`.
Lexicon TARGET (never in CITATIONS): `bsig_section_56_absatz_5_regulation_definition_statement`. Each maps to its pinned unit id (`de-bsig-2025#sec2-s1-i6` … `#sec38-p3-s1`) in `citations.clausal`. Never a shortened atom.

## 4 Public predicates

- `risk_management_measures_duty(Profile, Result, Basis, Citations)`: § 30 duty; THE MEASURES LIST of fourteen `measure/2` terms; citations § 30 Absatz 1 Satz 1 to 3, Absatz 2 Satz 1, Satz 2 with Nr. 1 to 10, Absatz 3 (`de_bsig_30_*`).
- `critical_facility_operator_duties(Profile, Result, Basis, Citations)`: § 31; six `measure/2` terms; `de_bsig_31_1_1`, `de_bsig_31_2_1` to `_5`, `de_bsig_2_nr_22`, `de_bsig_2_nr_41`.
- `incident_significance(Profile, Result, Basis, Citations)`: § 2 Nr. 11 with Nr. 40; `de_bsig_2_nr_11`, `_a`, `_b`, `_schlussteil`, `de_bsig_2_nr_40`.
- `incident_reporting_steps(Profile, Result, Citations)`: § 32 Absatz 1 to 3, staged reports with limit labels (query type #14); fourteen fixed citations of § 32 and § 2 Nr. 11 / Nr. 40.
- `reporting_step_timeliness(Profile, Step, HoursElapsed, Result, Citations)`: compliance check (#13) of Nr. 1 (24 h) or Nr. 2 (72 h) with unverzüglich; `[cite(de_bsig_32_1_1_nr_1)]` or `[cite(de_bsig_32_1_1_nr_2)]`.
- `final_report_period_end(Profile, IncidentReportDate, Result, Citations)`: deadline (#15), `ends(END)`; `de_bsig_32_1_1_nr_4`, `de_bsig_32_2_1`.
- `final_report_deadline_met(Profile, IncidentReportDate, ActionDate, Result, Citations)`: compliance check (#13) and consequence of missing the month; `met` / `not_met`; same citations.
- `incident_recipient_information_duty(Profile, Result, Basis, Citations)`: § 35 Absatz 1; `de_bsig_35_1_1`, `de_bsig_35_1_3`, `de_bsig_2_nr_11`, `_a`, `_b`, `_schlussteil`, `de_bsig_2_nr_40`.
- `cyber_threat_information_duty(Profile, Result, Basis, Citations)`: § 35 Absatz 2; `de_bsig_35_2_1` to `_3`, `de_bsig_2_nr_10`, `de_bsig_2_nr_6`.
- `management_duties(Profile, Result, Basis, Citations)`: § 38 Absatz 1 and 3; `de_bsig_38_1_1`, `de_bsig_38_3_1`, `de_bsig_2_nr_13`.
- `management_liability(Profile, Result, Citations)`: § 38 Absatz 2; `de_bsig_38_2_1`, `de_bsig_38_2_2`.
- `bsig_risk_and_reporting_duties_input_problems(Profile, Problems)`: THE INPUT CHECK, bare list; no citation.
- `decide_bsig_risk_and_reporting_duties(Profile, Verdict)`: `Verdict = bsig_risk_and_reporting_duties_verdict(Status, Citations)` with Status and Citations those of `risk_management_measures_duty` (§ 30 Absatz 1 Satz 1; eligibility #2).
- `bsig_risk_and_reporting_duties_status(Profile, Status)`: the Status of the verdict alone.
- `bsig_risk_and_reporting_duties_checklist(Profile, Checklist)`: justification (#7): fixed-order list of eight `item(QueryName, Result, Citations)` (formalize_lib `item/3`) for the eight profile-only queries: `risk_management_measures_duty`, `critical_facility_operator_duties`, `incident_significance`, `incident_reporting_steps`, `incident_recipient_information_duty`, `cyber_threat_information_duty`, `management_duties`, `management_liability`; each item's citations are that query's CITATIONS (or [] for a status compound).
- `bsig_risk_and_reporting_duties_what_if(Profile, Key, Value, Verdict)`: `profile_set(Profile, attribute(Key, Value), Overridden)` then `decide_bsig_risk_and_reporting_duties(Overridden, Verdict)`; one solution.
- Fixtures (`fixtures.clausal`): `bsig_risk_and_reporting_duties_fixture(Name, Profile)` and `bsig_risk_and_reporting_duties_expected(Name, Query, Result)` rows covering every final atom, every status compound, both referrals, every BASIS RULE case, the hour boundaries 24/25 and 72/73, month ends 31 January 2027 -> 28 February 2027, 31 January 2028 -> 29 February 2028, 15 March 2027 -> 15 April 2027, 15 December 9999 -> date(10000, 1, 15), END day itself `met`, END+1 `not_met`, and the input-check edge cases (duplicate, unbound key, unbound value, partial list, 2027-02-29, 2027.0, 5.0 hours, negative hours).

## 4a BASIS NAME atoms and the evidence constructor (pinned spellings)

These names are pinned by the order. Each BASIS NAME atom is written inside its BASIS term (`measure(NAME, cite(KEY))` or `duty(NAME, cite(KEY))`); the line shows it with its one argument, the citation it carries, in the order of THE LIMBS. They are data atoms, not called predicates.

THE MEASURES LIST (§ 30; BASIS of `risk_management_measures_duty`):
- `appropriate_proportionate_and_effective_measures(Citation)`: the general duty to take appropriate, proportionate and effective technical and organisational measures; `cite(de_bsig_30_1_1)` (BSIG § 30 Absatz 1 Satz 1).
- `proportionality_factors(Citation)`: risk exposure, size, cost, likelihood, severity and effects weighed as ONE item; `cite(de_bsig_30_1_2)` (BSIG § 30 Absatz 1 Satz 2).
- `documentation_of_compliance(Citation)`: the entity documents compliance; `cite(de_bsig_30_1_3)` (BSIG § 30 Absatz 1 Satz 3).
- `state_of_the_art_standards_and_all_hazards_approach(Citation)`: state of the art, standards and all-hazards approach as ONE item; `cite(de_bsig_30_2_1)` (BSIG § 30 Absatz 2 Satz 1).
- `risk_analysis_and_information_security_concepts(Citation)`: concepts for risk analysis and IT security; `cite(de_bsig_30_2_2_nr_1)` (BSIG § 30 Absatz 2 Satz 2 Nr. 1).
- `handling_of_security_incidents(Citation)`: handling of security incidents; `cite(de_bsig_30_2_2_nr_2)` (BSIG § 30 Absatz 2 Satz 2 Nr. 2).
- `business_continuity_and_crisis_management(Citation)`: maintaining operations, backup, recovery and crisis management; `cite(de_bsig_30_2_2_nr_3)` (BSIG § 30 Absatz 2 Satz 2 Nr. 3).
- `supply_chain_security(Citation)`: security of the supply chain; `cite(de_bsig_30_2_2_nr_4)` (BSIG § 30 Absatz 2 Satz 2 Nr. 4).
- `security_in_acquisition_development_and_maintenance(Citation)`: security in acquisition, development and maintenance, with vulnerability management and disclosure; `cite(de_bsig_30_2_2_nr_5)` (BSIG § 30 Absatz 2 Satz 2 Nr. 5).
- `assessment_of_the_effectiveness_of_measures(Citation)`: concepts and procedures to assess the effectiveness of risk-management measures; `cite(de_bsig_30_2_2_nr_6)` (BSIG § 30 Absatz 2 Satz 2 Nr. 6).
- `basic_training_and_awareness(Citation)`: basic training and awareness-raising; `cite(de_bsig_30_2_2_nr_7)` (BSIG § 30 Absatz 2 Satz 2 Nr. 7).
- `cryptographic_procedures(Citation)`: concepts and processes for cryptography; `cite(de_bsig_30_2_2_nr_8)` (BSIG § 30 Absatz 2 Satz 2 Nr. 8).
- `personnel_security_access_control_and_management_of_ict_systems(Citation)`: personnel security, access control and ICT management; `cite(de_bsig_30_2_2_nr_9)` (BSIG § 30 Absatz 2 Satz 2 Nr. 9).
- `authentication_and_secured_communication(Citation)`: multi-factor or continuous authentication and secured communication; `cite(de_bsig_30_2_2_nr_10)` (BSIG § 30 Absatz 2 Satz 2 Nr. 10).

The § 31 list (BASIS of `critical_facility_operator_duties`):
- `further_measures_count_as_proportionate(Citation)`: measures beyond the protection level count as proportionate where the effort is not out of proportion; `cite(de_bsig_31_1_1)` (BSIG § 31 Absatz 1).
- `use_of_systems_for_attack_detection(Citation)`: operators must use systems for attack detection; `cite(de_bsig_31_2_1)` (BSIG § 31 Absatz 2 Satz 1).
- `continuous_and_automatic_capture_and_evaluation(Citation)`: those systems capture and evaluate continuously and automatically; `cite(de_bsig_31_2_2)` (BSIG § 31 Absatz 2 Satz 2).
- `identifying_and_avoiding_threats_and_remedying_disruptions(Citation)`: they should identify and avoid threats and provide remedies; `cite(de_bsig_31_2_3)` (BSIG § 31 Absatz 2 Satz 3).
- `state_of_the_art(Citation)`: the state of the art shall be complied with; `cite(de_bsig_31_2_4)` (BSIG § 31 Absatz 2 Satz 4).
- `effort_not_disproportionate(Citation)`: the effort shall not be out of proportion; `cite(de_bsig_31_2_5)` (BSIG § 31 Absatz 2 Satz 5).

The § 35 Absatz 2 duties (BASIS of `cyber_threat_information_duty`):
- `communicate_measures_to_recipients_and_bundesamt(Citation)`: communicate measures or remedies to the potentially affected recipients and to the Bundesamt; `cite(de_bsig_35_2_1)` (BSIG § 35 Absatz 2 Satz 1).
- `inform_recipients_of_the_threat(Citation)`: inform those recipients of the significant cyber threat itself; `cite(de_bsig_35_2_2)` (BSIG § 35 Absatz 2 Satz 2).

The § 38 duties (BASIS of `management_duties`):
- `implement_risk_management_measures(Citation)`: management bodies implement the § 30 risk-management measures; `cite(de_bsig_38_1_1)` (BSIG § 38 Absatz 1).
- `oversee_implementation(Citation)`: management bodies oversee their implementation; `cite(de_bsig_38_1_1)` (BSIG § 38 Absatz 1).
- `attend_regular_training(Citation)`: management bodies take part in training regularly; `cite(de_bsig_38_3_1)` (BSIG § 38 Absatz 3).

Evidence constructor of the attested outside fact (copied, never read):
- `url(Url, RetrievedAt)`: the EVIDENCE form of `attestation(BY, AT, REASON, EVIDENCE)` naming a web source and its retrieval time, beside `document(UploadId, Sha256)` and the atom `none`; carried unread into `outside_fact(significant_incident_defined_by_regulation_under_section_56_absatz_5, ATTESTED)`; `cite(de_bsig_2_nr_11_schlussteil)` (BSIG § 2 Nr. 11 closing words).

## 5 Planned reuse (manifest `uses:`)

- `formalize_lib`: `profile_get/3`, `profile_lacks/2`, `profile_has/2`, `profile_set/3`, `attribute/2`, `item/3`, `value/1`, `absent/1`, `labels/3`. (`check_tri/4` was weighed for the judgement keys; the order's step precedence — false-settles first, missing second, referral third, unsure last — is cross-key, so the judgements are read as key states and matched in disjoint step heads; no clone of `check_tri` is written.)
- `validate_props` (tests): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- `kit/query_combinators`: not used for what_if (it takes a dict; the profile is an attribute list, so `profile_set/3` is used).
- Not used, with reason: `kit/deadline_lib` `deadline_months_after/3` (last day of a period counted from the day after; this order means the same day number next month) and `month_last_day/3` (the END may lie in year 10000; a local integer month-length table is used); `library(datetime)` (`date/3` objects not available, inputs are plain `date(Y, M, D)` terms compared by their integers per reading (15)); `kit/compliance_lib` (no modality lattice: each compliance answer is one limit test).
- Family backbone (`_common`, deontic): none needed beyond formalize_lib.

## 6 Determination slice: `bsig_risk_and_reporting_duties.clausal`

The only slice; self-contained for all five duty groups.

### 6.1 Value facts owned here

```
:- constant_value(early_initial_report_hour_limit, 24).
:- constant_value(incident_report_hour_limit, 72).
:- constant_value(final_report_period_months, 1).
```
Month-length table `days_in_month(Month, Days)` for the eleven fixed months (31: 1, 3, 5, 7, 8, 10, 12; 30: 4, 6, 9, 11) and `february_days(Year, Days)` (29 when leap, else 28; leap = divisible by 4 and not by 100, or by 400; two disjoint clauses by integer guards). Step-to-limit facts: `step_hour_limit(early_initial_report, early_initial_report_hour_limit, early_initial_report_without_undue_delay, de_bsig_32_1_1_nr_1)` and `step_hour_limit(incident_report, incident_report_hour_limit, incident_report_without_undue_delay, de_bsig_32_1_1_nr_2)`. Judgement-citation facts: the eight rows of THE LIMBS table (e.g. `judgement_citation(severe_operational_disruption_or_financial_loss, de_bsig_2_nr_11_a)`). Contract-key facts: `contract_key(Position, Key, Type)` for the twenty-one keys (types `entity_class_type`, `boolean`, `judgement`, `outside_fact`). Fixed lists: THE MEASURES LIST, the § 31 list, the § 35 Absatz 2 duties, the § 38 duties (section 4a spellings), and each query's CITATIONS list.

### 6.2 Rules / requirements (each query in step order; first step that answers decides; every step after the first restates the negation of every earlier guard so exactly one clause fires)

Shared mechanics inside the slice:
- `key_state(Profile, Key, State)`: `value(V)` when present, `absent` when `profile_lacks/2`; for the outside fact `value(attested(V, A))`.
- `not_significant_is_settled(States)`: event false; or both letters false and outside fact attested false.
- `relied_on_pairs(ReadList, States, Pairs)`: THE PAIRS RULE in root_exports order; outside fact always last as `-true`/`-false`/`-absent`.
- `open_textured_referral(Key, Pairs, needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)]))`.
- `regulation_referral(Pairs, Result)`: the cross_reference_unresolved term.
- `outside_fact_basis(States, ...)`: THE BASIS RULE.

Per query (from THE LIMBS, verbatim in order): (A) neither -> does_not_apply; class absent; Einrichtungsart absent; true -> applies_with_priority_of_commission_implementing_act / false -> applies with MEASURES LIST. (B) operator absent; false; true with six measures. (C) settled not_significant; event absent; a letter true -> significant / regulation referral / absent-fact referral; letter a absent; letter b absent; attested true referral; absent referral; first unsure letter. (D) steps (1)–(14) including the letter-gate of step (5), the owner rule of step (8) (affects not false) and step (9); LIST built in fixed order, three to six terms. (E) hours > N late(hour_limit); K false; K absent; K unsure (PAIRS `[step-STEP, hours_elapsed-HOURS, K-unsure]`); K true on_time. (F) END by next month with clamp, January 10000 allowed. (G) lexicographic integer comparison of (Y, M, D): not later -> met, else not_met. (H) steps (1)–(10) with BASIS RULE. (I) steps (1)–(4). (J) steps (1)–(4). (K) steps (1)–(4).

Input check (step 0 of every query): profile problems in contract key order (duplicate_key by `==` count, else wrong_type), then unknown_key by first occurrence with `==` identity (distinct unbound variables are distinct keys; non-atom keys are unknown); a non-attribute-list, unbound, partial or unbound-element profile gives `[wrong_type(profile)]`; then argument problems in argument order. Non-empty -> `input_problems(PROBLEMS)`, BASIS [], CITATIONS []. Uses only `var/1`, `nonvar/1`, `ground/1`, `integer/1`, `atom/1`, `==`, `\==` so it never binds and never raises.

### 6.3 Verdict atoms of this slice

All atoms and compounds of section 1, and the BASIS NAME atoms of section 4a.

### 6.4 Predicates shared with another slice (kernel.clausal)

None: there is one determination slice. `kernel.clausal` keeps its scaffold floor (module header and the input check); no domain logic moves into it. `queries.clausal` re-exports the eleven queries and the input check; the package facade defines the four facade predicates over them.

### 6.5 Tests (seven modes)

Per-rule unit tests for every step of every query (each negative test paired with a positive one over the same case); exactly-one-solution tests with `findall` + `length(Solutions, 1)`; boundary tests (hours N/N+1, month clamps, leap years 1900/2000/2028, year 10000); input-check tests; citation-completeness and BASIS-order tests; what_if and checklist tests; fixture round-trip tests.
