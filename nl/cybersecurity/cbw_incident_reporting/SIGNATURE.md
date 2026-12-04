# SIGNATURE — nl/cybersecurity/cbw_incident_reporting

This is the authoring plan for the later phases. The package layout stays exactly as scaffolded: `kernel.clausal`, then `citations.clausal`, then `parameters.clausal`, then `cbw_incident_reporting.clausal` (the only determination slice), then `queries.clausal`, then `fixtures.clausal`, then the package facade. There are seven test modes and a v2 manifest. No file or module is renamed.

The public query surface is the ten contract queries plus the input check, all defined in the slice and re-exported by `queries.clausal`. The facade wraps `incident_reporting_duty/4`. Every query yields exactly ONE solution. Every query is total over every term given (step (0) is the input check). No query reads a clock, `today/1` or `now/1`.

## 1. Verdict STATUS atoms (facade; replace the placeholder `{ required, permitted, not_applicable }`)

`cbw_incident_reporting_status(Profile, Status)` maps the RESULT of `incident_reporting_duty/4` to one of five status atoms. The head is folded for each route, so there is one clause per disjoint route.

| RESULT of `incident_reporting_duty/4` | Status atom |
|---|---|
| `reportable` | `report_required` |
| `not_reportable(Ground)` | `report_not_required` |
| `indeterminate([Key])` | `facts_missing` |
| `needs_legal_review(Reason, Context)` | `referred_to_lawyer` |
| `input_problems(Problems)` | `input_rejected` |

The bare atom `indeterminate` is never used as a status: that is the atom-shadowing trap against `indeterminate/1`.

The domain result atoms (not facade statuses) are the ones THE RESULT FORM fixes:
- `significant`, `not_significant`
- `reportable`, `not_reportable/1` with grounds `not_in_class`, `out_of_scope_article_4`, `excluded_article_5`, `excluded_article_6`, `excluded_article_7`, `exempted_article_32`, `sector_specific_act_article_31`, `not_an_incident`, `not_significant`
- `steps/1`, `no_reporting_duty`
- `items/1`
- `on_time`, `late/1` with `hour_limit` or `without_delay`
- `ends/1`, `no_representable_end`, `met`, `not_met`
- `must_inform_recipients_without_delay`, `must_inform_recipients/1`, `no_duty`
- `possible/1`
- status compounds `indeterminate/1`, `needs_legal_review/2`, `input_problems/1`

## 2. Profile keys

There are twenty-four keys, in root_exports and input_contract order. All are optional. The value atoms are bare.

**Enumeration key (1)**
1. `entity_class`: `essential_entity`, `important_entity` or `neither`.

**Crisp keys `true` / `false` (positions 2 to 8)**
2. `within_dutch_scope_under_article_4`
3. `public_body_excluded_by_article_5`
4. `root_name_server`
5. `excluded_from_regulation_2022_2554_by_article_2_4`
6. `exempted_by_ministerial_decision_under_article_32`
7. `acts_as_open_trust_service_provider`
8. `event_is_incident`

**Judgement keys `true` / `false` / `unsure` (positions 9 and 10)**
9. `severe_operational_disruption_or_financial_loss`
10. `considerable_damage_to_other_entities`

**Crisp keys (positions 11 and 12)**
11. `wbni_notification_made_before_article_106`
12. `provides_trust_service`

**Judgement key (position 13)**
13. `incident_affects_trust_service_provision`

**Crisp keys (positions 14 and 15)**
14. `interim_report_requested`
15. `incident_ongoing_when_final_report_due`

**Judgement keys (positions 16 to 21)**
16. `early_warning_without_delay_or_not_possible_earlier`
17. `notification_without_delay_or_not_possible_earlier`
18. `incident_may_adversely_affect_service_provision`
19. `significant_cyber_threat`
20. `recipients_possibly_affected_by_threat`
21. `threat_notice_needed`

**Crisp key (position 22)**
22. `competent_authority_ordered_threat_information`

**Outside-fact keys (positions 23 and 24)**

Each is `attested(true|false, attestation(By, At, Reason, Evidence))`; the fetcher is `none`.

23. `equivalent_sector_specific_union_reporting_act`
24. `significance_criteria_not_pinned_apply`

**Query arguments (INPUT, not profile keys)**
- `ReportStep`: `early_warning`, `incident_notification`, `interim_report`, `final_report`, `progress_report` or `final_report_after_handling`.
- `TimedStep`: `early_warning` or `incident_notification`.
- `MonthStep`: `final_report`, `progress_report` or `final_report_after_handling`.
- `Subject`: `significant_incident`, `incident`, `near_incident` or `cyber_threat`.
- `HoursElapsed`: a non-negative integer of whole hours, a partial hour rounded UP. The unit is in the argument name.
- `StartDate`, `ActionDate`: ground `date(Year, Month, Day)` with three bare integers, a real Gregorian day in the years 1 to 9999.

There is no money and no other numeric profile key.

## 3. Citation-key atoms

These are canonical lexicon atoms (`_lexicon/citations.yaml`). No shortened atom is ever invented. Each is a `cite(Key)` term in `citations.clausal`, with a `citation_unit/2` fact mapping it to its pinned unit id.

**Cbw Art 1 definitions**

| Atom | Pinned unit |
|---|---|
| nl_cbw_1_essential_entity | art1-d29 |
| nl_cbw_1_important_entity | art1-d4 |
| nl_cbw_1_incident | art1-d35 |
| nl_cbw_1_near_incident | art1-d9 |
| nl_cbw_1_significant_incident | art1-d54 |
| nl_cbw_1_competent_authority | art1-d7 |
| nl_cbw_1_csirt | art1-d15 |
| nl_cbw_1_cyber_threat | art1-d19 |
| nl_cbw_1_significant_cyber_threat | art1-d55 |
| nl_cbw_1_trust_service_provider | art1-d56 |
| nl_cbw_1_trust_service | art1-d62 with la to ln |

**Cbw scope, exclusions and CSIRT**

| Atom | Pinned unit |
|---|---|
| nl_cbw_4 | art4-p1 to p6 |
| nl_cbw_5_1 | art5-p1 with la to lf |
| nl_cbw_5_2 | art5-p2 |
| nl_cbw_6 | art6-a1 |
| nl_cbw_7 | art7-a1 |
| nl_cbw_16_1 | art16-p1 |

**Cbw Art 25: duty and significance**

| Atom | Pinned unit |
|---|---|
| nl_cbw_25_1 | art25-p1 |
| nl_cbw_25_2 | art25-p2 |
| nl_cbw_25_2_a | art25-p2-la |
| nl_cbw_25_2_b | art25-p2-lb |
| nl_cbw_25_3 | art25-p3 |
| nl_cbw_25_4 | art25-p4 |

**Cbw Arts 26 to 29: the reports**

| Atom | Pinned unit |
|---|---|
| nl_cbw_26_1 | art26-p1 |
| nl_cbw_26_2 | art26-p2 |
| nl_cbw_26_2_a, nl_cbw_26_2_b, nl_cbw_26_2_c | art26-p2-la, lb, lc |
| nl_cbw_27_1 | art27-p1 |
| nl_cbw_27_1_a, nl_cbw_27_1_b, nl_cbw_27_1_c, nl_cbw_27_1_d | art27-p1-la to ld |
| nl_cbw_27_2 | art27-p2 |
| nl_cbw_28 | art28-a1 |
| nl_cbw_29_1 | art29-p1 |
| nl_cbw_29_1_a, nl_cbw_29_1_b, nl_cbw_29_1_c, nl_cbw_29_1_d | art29-p1-la to ld |
| nl_cbw_29_2 | art29-p2 |

**Cbw Arts 30 to 38, 95 and 107**

| Atom | Pinned unit |
|---|---|
| nl_cbw_30_1 | art30-p1 |
| nl_cbw_30_2 | art30-p2 |
| nl_cbw_31_1 | art31-p1 |
| nl_cbw_31_2 | art31-p2 |
| nl_cbw_32_1 | art32-p1 |
| nl_cbw_32_2 | art32-p2 |
| nl_cbw_33_1 | art33-p1 |
| nl_cbw_33_1_a | art33-p1-la |
| nl_cbw_33_1_b | art33-p1-lb |
| nl_cbw_38 | art38-a1 |
| nl_cbw_95_2 | art95-p2 |
| nl_cbw_107 | art107-a1 |

**Besluit**

| Atom | Pinned unit |
|---|---|
| nl_cbesluit_2_1 | art2-p1 |
| nl_cbesluit_23_1 | art23-p1 |
| nl_cbesluit_23_2 | art23-p2 |
| nl_cbesluit_24 | art24-a1 |
| nl_cbesluit_24_a, nl_cbesluit_24_b, nl_cbesluit_24_c, nl_cbesluit_24_d | art24-la to ld |
| nl_cbesluit_25 | art25-a1 |
| nl_cbesluit_35 | art35-a1 |

**Referral TARGET atoms**

These are lexicon entries, used only inside `cross_reference_unresolved/2` and `resolution/2`, never in any CITATIONS list:
- `nl_cbw_31_equivalent_union_reporting_act_statement`
- `nl_cbw_25_significance_criteria_statement`

Deferred provision markers get no citation atom: Cbw art1-a1, Besluit art1-a1 and art1-d2, Besluit art2-p2, Cbw art35-a1 and Besluit art26-a1.

## 4. Public predicates

The ten contract queries are fixed by the order and keep their names. The prefix rule applies to the facade and helper predicates.

**Contract queries**

- `incident_significance(Profile, Result, Basis, Citations)`: `significant` / `not_significant` / status compound. Cites nl_cbw_25_2 (a, b) with nl_cbw_1_incident and the not-pinned criteria cites.
- `incident_reporting_duty(Profile, Result, Basis, Citations)`: `reportable` / `not_reportable(Ground)` / status compound. Cites nl_cbw_25_1 with Arts 4, 5, 6, 7, 31, 32, 107 and Besluit 35. Query types #2 and #14.
- `incident_reporting_steps(Profile, Result, Citations)`: `steps(List)` of `step_due/4` terms in the fixed order, or `no_reporting_duty`, or a status compound. Cites nl_cbw_26_1 to nl_cbw_29_2, nl_cbw_95_2, nl_cbesluit_2_1 and nl_cbesluit_25. Query types #14 and #15.
- `report_content(Profile, ReportStep, Result, Citations)`: `items(List)` of `item/3` terms in text order, or `input_problems/1`. Cites nl_cbw_26_2, nl_cbesluit_24, nl_cbw_27_1, nl_cbw_28, nl_cbw_29_1 and nl_cbw_29_2. Query type #14.
- `reporting_step_timeliness(Profile, TimedStep, HoursElapsed, Result, Citations)`: `on_time` / `late(hour_limit)` / `late(without_delay)` / status compound. Cites nl_cbw_26_1, nl_cbw_27_1 and nl_cbw_27_2. Query types #13 and #15.
- `report_period_end(Profile, MonthStep, StartDate, Result, Citations)`: `ends(date(Year, Month, Day))` / `no_representable_end` / `input_problems/1`. Cites nl_cbw_29_1 and nl_cbw_29_2. Query type #15.
- `report_deadline_met(Profile, MonthStep, StartDate, ActionDate, Result, Citations)`: `met` / `not_met` / `no_representable_end` / `input_problems/1`. Cites nl_cbw_29_1 and nl_cbw_29_2. Query types #13 and #15.
- `recipient_incident_information_duty(Profile, Result, Basis, Citations)`: `must_inform_recipients_without_delay` / `no_duty` / status compound. Cites nl_cbw_30_1 with the duty cites. Query type #14.
- `recipient_threat_information_duty(Profile, Result, Basis, Citations)`: `must_inform_recipients(List)` / `no_duty` / status compound. Cites nl_cbw_30_2, nl_cbw_38 and the scope cites. Query type #14.
- `voluntary_report_possible(Profile, Subject, Result, Citations)`: `possible([its_own_csirt, any_csirt])` / `possible([any_csirt])` / `indeterminate/1` / `input_problems/1`. Cites nl_cbw_33_1 (a, b). Query type #13 (is a proposed voluntary report permitted, and to whom).
- `cbw_incident_reporting_input_problems(Profile, Problems)`: the bare problems list, built in this order:
  - `[wrong_type(profile)]` when the profile is not an attribute list; otherwise
  - for each contract key in contract order, `duplicate_key(Key)`, or else `wrong_type(Key)`;
  - then `unknown_key(Key)` in order of first occurrence, with identity compared by `==`.

**Facade predicates**

- `decide_cbw_incident_reporting(Profile, cbw_incident_reporting_verdict(Status, Citations))`: Status as in section 1. Citations are the duty query's CITATIONS for a final answer, and `[]` otherwise. Cites nl_cbw_25_1. Query type #2.
- `cbw_incident_reporting_status(Profile, Status)`: the status atom only. Cites nl_cbw_25_1.
- `cbw_incident_reporting_checklist(Profile, Checklist)`: the justification view. `Checklist` is a list of `item(RequirementId, Status, cite(Key))`, built by `formalize_lib:eval_requirements/4` over `cbw_incident_reporting_requirement/4`. Requirement ids, each with its citation:
  - `entity_in_class` (nl_cbw_25_1)
  - `within_territorial_scope` (nl_cbw_4)
  - `not_excluded_by_article_5` (nl_cbw_5_1)
  - `not_root_name_server` (nl_cbw_6)
  - `not_excluded_by_article_7` (nl_cbw_7)
  - `not_exempted_by_article_32` (nl_cbw_32_1)
  - `no_equivalent_sector_specific_act` (nl_cbw_31_1)
  - `event_is_an_incident` (nl_cbw_1_incident)
  - `incident_is_significant` (nl_cbw_25_2)

  Each item status is `met`, `unmet(Reason)` or `unknown([Key])`. An unsure judgement, or the criteria fact attested true, gives `unknown`. The checklist explains the verdict and NEVER decides it: the verdict follows THE STATUS RULE. Query type #7.
- `cbw_incident_reporting_what_if(Profile, Key, Value, Status)`: the status after replacing every `attribute(Key, _)` by `attribute(Key, Value)`, through `query_combinators:what_if/5` with the closure `cbw_incident_reporting_status`. The existing entries for Key are removed first, so that no `duplicate_key` is created. Cites nl_cbw_25_1.
- `cbw_incident_reporting_fixture(Name, Profile)`: named fixture profiles in `fixtures.clausal`, for the seven test modes. Examples: `essential_reportable`, `neither_class`, `public_body_open_trust`, `root_name_server_entity`, `article_31_attested_true`, `criteria_attested_true`, `near_miss`, `trust_service_24_hours`, `wbni_early_warning`, `ongoing_at_final_report`, `all_absent` and `unsure_point_a`.

**Query-type coverage**

| Query type | Served by |
|---|---|
| #2 eligibility | decide and status |
| #7 justification | checklist with cite per item |
| #13 compliance_check | timeliness, deadline_met, voluntary_report_possible |
| #14 obligation_surfacing | duty, steps, report_content and the two recipient duties |
| #15 deadline | steps limits, timeliness, period_end, deadline_met |

## 4a. Pinned vocabulary of the order (atoms and constructors, spelled exactly)

These names are pinned by THE LIMBS and THE RESULT FORM and are scored verbatim. They are data (atoms or result constructors), never called as queries; each line gives its arity, its one-line meaning and its citation.

**Qualifier atoms** (argument 2 of `item(Name, Qualifier, cite(Key))` in `report_content/4`; reading (12))

- `always/0`: the text attaches no condition to the item. Cites the item's own point.
- `if_applicable/0`: the item is due 'indien van toepassing' (if applicable). Cites nl_cbw_27_1_a, nl_cbw_27_1_b.
- `if_applicable_and_available/0`: the item is due 'indien van toepassing en beschikbaar' (if applicable and available). Cites nl_cbw_27_1_c.
- `where_possible/0`: the item is due 'zo mogelijk' (where possible). Cites nl_cbesluit_24_b, nl_cbesluit_24_c, nl_cbesluit_24_d.
- `where_relevant/0`: the item is due 'in voorkomend geval' (where relevant). Cites nl_cbw_29_1_d.

**Item-name atoms** (argument 1 of `item/3`, in text order; the content_item/5 table of section 7.1)

Early warning (`early_warning`):
- `suspected_unlawful_or_malicious_cause/0`: whether the significant incident is suspected of being caused by an unlawful or malicious act; qualifier `always`. Cites nl_cbw_26_2_a.
- `possible_cross_border_impact/0`: whether the significant incident could have a cross-border impact; qualifier `always`. Cites nl_cbw_26_2_b.
- `contact_details_of_responsible_officer/0`: contact details of the officer responsible for the report; qualifier `always`. Cites nl_cbw_26_2_c.
- `presumed_start_time_of_incident/0`: the presumed time at which the significant incident began; qualifier `always`. Cites nl_cbesluit_24_a.
- `nature_and_noticeable_effects_of_incident/0`: the nature and the effects noticeable at that moment; qualifier `where_possible`. Cites nl_cbesluit_24_b.
- `forecast_of_recovery_time/0`: a forecast of the recovery time; qualifier `where_possible`. Cites nl_cbesluit_24_c.
- `measures_to_limit_effects_or_prevent_recurrence/0`: measures planned or taken to limit the effects or prevent recurrence; qualifier `where_possible`. Cites nl_cbesluit_24_d.

Incident notification (`incident_notification`, also under Art 27(2)):
- `update_of_early_warning_information/0`: an update of the information of Art 26; qualifier `if_applicable`. Cites nl_cbw_27_1_a.
- `initial_assessment_with_severity_and_impact/0`: an initial assessment of the significant incident, with its severity and impact; qualifier `if_applicable`. Cites nl_cbw_27_1_b.
- `indicators_of_compromise/0`: the indicators of compromise; qualifier `if_applicable_and_available`. Cites nl_cbw_27_1_c.
- `available_information_on_cross_border_impact/0`: all available information enabling the CSIRT and the competent authority to determine any cross-border impact; qualifier `always`. Cites nl_cbw_27_1_d.

Interim report (`interim_report`):
- `relevant_updates_of_the_situation/0`: relevant updates of the situation; qualifier `always`. Cites nl_cbw_28.

Final report, progress report and final report after handling (`final_report`, `progress_report`, `final_report_after_handling`; the same four aspects):
- `detailed_description_with_severity_and_impact/0`: a detailed description of the incident, its severity and impact; qualifier `always`. Cites nl_cbw_29_1_a (progress report also nl_cbw_29_2).
- `type_of_threat_or_root_cause/0`: the type of threat or root cause that likely triggered the incident; qualifier `always`. Cites nl_cbw_29_1_b.
- `mitigation_measures_applied_and_ongoing/0`: applied and ongoing mitigation measures; qualifier `always`. Cites nl_cbw_29_1_c.
- `cross_border_impact/0`: the cross-border impact of the incident; qualifier `where_relevant`. Cites nl_cbw_29_1_d.

**Evidence constructors** (argument 4 of `attestation(By, At, Reason, Evidence)` inside an outside-fact value; copied verbatim into BASIS, never read, compared or computed with; INTERFACE - THE OUTSIDE FACTS)

- `url(Url, RetrievedAt)`: the attestation rests on a web source retrieved at RetrievedAt. Cites nl_cbw_31_1 (fact equivalent_sector_specific_union_reporting_act) or nl_cbw_25_3 (fact significance_criteria_not_pinned_apply).
- `document(UploadIdentifier, Sha256)`: the attestation rests on an uploaded document with that hash. Cites nl_cbw_31_1 or nl_cbw_25_3, as for `url/2`.

**Referral context constructor** (INTERFACE - THE RESULT FORM (6); THE PAIRS RULE)

- `inputs_relied_on(Pairs)`: the CONTEXT element of every `needs_legal_review/2`, Pairs the flat `Key-Value` list of THE PAIRS RULE (present read-list profile keys in root_exports order, then each outside fact of the read list as `Key-true`, `Key-false` or `Key-absent`; for timeliness led by `timed_step-TimedStep` and `hours_elapsed-HoursElapsed`). Cites the referral's own citation: nl_cbw_31_1, nl_cbw_25_3 or the judgement key's citation of THE LIMBS.

## 5. Planned reuse (manifest `uses:`)

- **formalize_lib**: `profile_get/3` (the ONLY profile reader), `profile_has/2`, `profile_lacks/2`, `eval_requirements/4`, `item/3`, `unmet/1`, `unknown/1` and `attribute/2`. `eval_requirements` builds the checklist, so the C14, C15 and R1 lint rules (reinventing ratio_bps, check_tri and eval_requirements) are not triggered. `check_tri/4` is NOT used in the verdict path, because tri-state with `unsure` and referral needs the completion engine. It may be used in a checklist row for a judgement key, with `unsure` mapped to `unknown`.
- **kit.deadline_lib**: `month_last_day/3`, for the month length, the leap rule and the validation of an input date. `deadline_months_after/3` is deliberately NOT used: it is the AU s 36 'last day of a period counted from the day after' rule, and Art 29 means the same day of the next month, clamped.
- **kit.query_combinators**: `what_if/5`, for the facade what-if.
- **validate_props**: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2` and `prop_missing_key_coverage/3`. These are used in the property-test mode.
- **date_time** (`library(datetime)`): no clock predicate is imported (`now`, `today`). The date logic is month-calendar arithmetic, not a day count, so `date_add` and `days_between` are not needed. Dates stay the INPUT `date(Year, Month, Day)` terms of the contract, and they are compared through the kernel integer-triple helper. This follows the date_time note that `msort` on a compound date compares arguments as strings.
- **kit.compliance_lib**: deliberately NOT used. Type #13 answers are fixed single-solution atoms of the contract, and the deny-overrides modality lattice adds nothing. This is recorded in NOTES.

## 6. kernel.clausal — shared floor only

The kernel holds only predicates shared by the slice with `queries.clausal`, `fixtures.clausal` and the tests:

- `cbw_incident_reporting_attribute_list(Term)`: a proper list whose elements are each `attribute(_, _)`. It is safe on an unbound term, a partial list and unbound elements, using `is_list` and `nonvar` guards in disjoint clauses.
- `cbw_incident_reporting_input_date(Term)`: a ground `date(Year, Month, Day)` with integers, Year from 1 to 9999, Month from 1 to 12, and Day from 1 to `month_last_day(Year, Month)`.
- `cbw_incident_reporting_date_not_later(DateOne, DateTwo)`: integer-triple order on (Year, Month, Day), in disjoint clauses for year less, year equal with month less, and year equal, month equal with day less-or-equal.
- `cbw_incident_reporting_profile_value(Profile, Key, Value)`: a thin wrapper over `profile_get/3`, used after the input check guarantees there are no duplicates.

There is nothing domain-legal in the kernel.

## 7. Slice — cbw_incident_reporting.clausal

This slice is self-contained. It holds all value facts, the reasoning, the ten queries, the input check and the per-rule tests, checklist and verdict.

### 7.1 Statutory VALUE facts (they live here, not in parameters.clausal)

- `:- constant_value(early_warning_limit_hours, 24).` (nl_cbw_26_1)
- `:- constant_value(incident_notification_limit_hours, 72).` (nl_cbw_27_1)
- `:- constant_value(trust_service_notification_limit_hours, 24).` (nl_cbw_27_2)
- `:- constant_value(final_report_period_months, 1).` (nl_cbw_29_1, nl_cbw_29_2; used in the labels `months_after_notification(1)` and `months_after_handling(1)`)
- `:- constant_value(latest_input_year, 9999).` and `:- constant_value(earliest_input_year, 1).` (date range)
- **Tables:**
  - `step_order/2`: early_warning 1, incident_notification 2, interim_report 3, final_report 4, progress_report 4, final_report_after_handling 5.
  - `content_item/5` (Step, Position, Name, Qualifier, Citation): the six item lists of reading (12), verbatim from THE LIMBS (names and qualifiers as section 4a lists them).
  - `query_citations/2`: the fixed CITATIONS list of each query and route.
  - `judgement_citation/2`: one row per judgement key, giving its open_textured citation.
  - `root_export_position/2`: the 24 keys in order.
  - `key_type/2`: `enumeration`, `crisp`, `judgement` or `outside_fact`.
  - `read_list/2`: per query, and per TimedStep for timeliness.
- `parameters.clausal` keeps only provenance metadata: the figures are effective from 15 August 2026 (nl_cbesluit_35). It holds no figures and no gate.

### 7.2 Rules and requirements

**R0 — Input check, step (0) of every query.** First the profile problems, then the argument problems in argument order:
- `wrong_type(report_step)`
- `wrong_type(timed_step)`, then `wrong_type(hours_elapsed)` (not an integer, or an integer below 0; a float is at fault)
- `wrong_type(month_step)`, then `wrong_type(start_date)`
- `wrong_type(action_date)`
- `wrong_type(subject)`

There are disjoint clauses for the empty and non-empty problem lists. A non-empty list gives `input_problems(Problems)`, `Basis = []` and `Citations = []`.

**R1 — Grounds (g1) to (g9) on a COMPLETE assignment.** `complete_ground(Assignment, Ground)` has one clause per ground, guarded so that exactly the FIRST holding ground answers. Each clause carries the negations of the earlier grounds. When none holds, `complete_ground(Assignment, none)` answers.

**R2 — SIGNIFICANT on a complete assignment.**
- With `event_is_incident` false: false.
- With the criteria fact attested true: true under way `a`, false under way `b`, and under way `c` the same as with the fact attested false.
- With the criteria fact attested false: point a OR point b.

**R3 — Outcome tables, one `outcome/3` per query** (Query, Assignment, Outcome), exactly as in THE LIMBS:
- The steps list is built in fixed order.
- The threat list is built in fixed order.
- Timeliness: `HoursElapsed > N` gives late(hour_limit); otherwise K true gives on_time and K false gives late(without_delay). N is read with `#early_warning_limit_hours` and so on.

**R4 — THE STATUS RULE engine.** It is local, and a candidate kit module (NOTES S3).
- `completions(Query, Profile, Completions)` enumerates the values of each READ LIST key that is absent, of each judgement that is absent or unsure, of each outside fact that is absent, and, when the criteria fact is attested true, the three ways. Each completion is paired with its outcome through `findall`.
- `key_matters(Key, Pairs)`: group the completions by everything except Key (msort of `Rest-Outcome`), and test whether two outcomes differ. For the referral way, the comparison is within the same way.
- `behind(K, L, Pairs)`: exactly the BEHIND definition.
- Case selection is by disjoint guards on the computed sets, with no cut and no if-then-else:
  - (i) the outcome set is a singleton: SETTLED;
  - (ii) the first absent profile key that matters and is not behind another such key: `indeterminate([Key])`;
  - (iii) the Art 31 absent-fact referral, then the CRITERIA REFERRAL, then the CRITERIA ABSENT-FACT REFERRAL;
  - (iv) the first unsure judgement that matters: `open_textured`.
- Performance guard: a test runs the empty profile for every query under a time budget. If the guard is exceeded, the later phase adds a ground-wise staged evaluator for the four duty queries, and pins it to this engine by a property test.

**R5 — THE BASIS RULE.** A present outside fact is RELIED ON when removing it and re-running R4 gives a set of more than one outcome. BASIS holds `outside_fact(Key, Attested)` with Attested the value verbatim (its `url/2` or `document/2` evidence included), in root_exports order.

**R6 — THE PAIRS RULE.** PAIRS (the argument of `inputs_relied_on/1`) holds the present non-outside-fact READ LIST keys as `Key-Value`, then every outside fact of the READ LIST as `Key-true`, `Key-false` or `Key-absent`. For timeliness, PAIRS starts with `[timed_step-Step, hours_elapsed-Hours]`. An optional `provenance/2` element is NOT emitted.

**R7 — Month end, without the engine.**
- With Month < 12: the next month is (Year, Month + 1). With Month = 12 and Year < 9999: the next month is (Year + 1, 1). With Month = 12 and Year = 9999: `no_representable_end`.
- The END day is the start day if it is at most the next month's last day, and that last day otherwise. There are two disjoint clauses, comparing the start day with `month_last_day`.
- `report_deadline_met` gives `met` or `not_met` through `cbw_incident_reporting_date_not_later/2` and its strict complement.

**R8 — report_content.** `findall` over `content_item/5`, sorted by position, wrapped in `items/1`, with the step's citations.

**R9 — voluntary_report_possible.** It reads only `entity_class`:
- With SUBJECT `significant_incident`: `possible([any_csirt])`, whatever the profile.
- With SUBJECT `incident`, `near_incident` or `cyber_threat`: `essential_entity` or `important_entity` gives `possible([its_own_csirt, any_csirt])`; `neither` gives `possible([any_csirt])`; an absent class gives `indeterminate([entity_class])`.

**R10 — Facade and checklist.** As in section 4. Each checklist requirement has three mutually exclusive clauses (met, unmet, unknown), with `RequirementId` first in the head.

### 7.3 Verdict atoms of this slice

The verdict atoms are all the domain result atoms of section 1, plus the facade statuses `report_required`, `report_not_required`, `facts_missing`, `referred_to_lawyer` and `input_rejected`.

### 7.4 Predicates shared with another file

None of the slice's legal predicates is shared. The slice uses only the kernel predicates of section 6.

### 7.5 Tests (seven modes)

1. **Load.**
2. **Unit per rule.**
   - Each ground (g1) to (g9) is a positive case paired with its negative case.
   - Each boundary: 24 and 25 hours, 72 and 73, 31 Jan 2027 to 28 Feb 2027, 31 Jan 2028 to 29 Feb 2028, 15 Mar 2027 to 15 Apr 2027, the END day itself met and END + 1 not_met, and December 9999.
3. **Fixtures**, giving the expected full results.
4. **Status rule.**
   - One missing key is named.
   - The BEHIND test case: public_body_excluded_by_article_5, acts_as_open_trust_service_provider and exempted_by_ministerial_decision_under_article_32 absent gives a later scope key.
   - Referral order: Art 31 absent, criteria true, criteria absent, unsure.
5. **Input check.** Duplicate keys, unbound keys and values, `7` vs `7.0`, attestation arity, a partial list, an unbound profile.
6. **Properties** (validate_props). Totality, exactly one solution counted with `findall` plus `length(Solutions, 1)`, citation completeness, and BASIS invariance under flipping a fact that is not relied on.
7. **Facade and what-if.**
