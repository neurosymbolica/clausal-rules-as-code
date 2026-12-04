# SIGNATURE — it/cybersecurity/nis2_decree_incident_notification

Shape family: **deontic**.

The package layout is kept exactly as scaffolded:

kernel -> citations -> parameters -> nis2_decree_incident_notification -> queries -> fixtures -> package facade

There is one determination slice, `nis2_decree_incident_notification.clausal`. It holds every legal concept of this order, because the ten queries share one ladder of scope keys, significance and outside facts. `kernel.clausal` holds only the domain-independent floor (S6).

All answers are deterministic. Each of the eleven predicates yields EXACTLY ONE solution. There is no cut, no `->`, no `*->` and no `once/1`: every route is a separate clause with a mutually exclusive guard, and ground verdicts are folded into the clause heads (C17). No query reads a clock or today's date.

## S1 Verdict / status atoms

The scaffold placeholder `{ required, permitted, not_applicable }` is replaced. The facade STATUS is the RESULT of `incident_notification_duty/4`.

### Final RESULT atoms and compounds

- **Duty**:
  - notifiable
  - not_notifiable(GROUND), with GROUND one of:
    - not_in_class
    - not_under_italian_jurisdiction
    - excluded_article_4
    - exempted_from_regulation_2022_2554_article_3_15
    - dora_sector_article_3_14
    - domain_registration_only_article_32_3
    - perimeter_system_article_33_1_b
    - obligations_not_yet_applicable
    - not_an_incident
    - not_significant
    - perimeter_notification_article_33_1_c
- **Significance**: significant, not_significant.
- **Steps**: steps(LIST) of step_due(STEP, LIMIT, csirt_italia, cite(KEY)), or no_notification_duty.
  - STEP atoms: pre_notification, incident_notification, interim_report, final_report, monthly_progress_report, final_report_after_handling.
  - LIMIT: hours_after_awareness(24 or 72), months_after_notification_transmission(1), months_after_handling_conclusion(1), no_limit_stated_in_pinned_text, monthly.
- **Content**: items(LIST) of item(NAME, QUALIFIER, cite(KEY)).
  - QUALIFIER: always, where_possible, where_available, where_known.
  - NAME atoms: whether_unlawful_or_malicious_acts, whether_cross_border_impact, update_of_pre_notification_information, initial_assessment_with_severity_and_impact, indicators_of_compromise, relevant_status_updates, detailed_description_with_severity_and_impact, type_of_threat_or_root_cause, mitigation_measures_applied_and_ongoing, cross_border_impact, progress_of_the_incident, information_to_determine_cross_border_impact.
- **Timeliness**: on_time, late(hour_limit), late(undue_delay).
- **Period**: ends(date(Y, M, D)), no_representable_end.
- **Deadline**: met, not_met, no_representable_end.
- **Recipients**: must_inform_recipients(LIST) over significant_incident, remedial_or_mitigation_measures, nature_of_threat; or no_duty.
- **Consequence**: one of:
  - sanctionable(article_38_8_a, BAND), with BAND one of essential_entity_band, important_entity_band, public_administration_essential_band, public_administration_important_band;
  - sanctionable_only_on_specific_repetition;
  - no_duty.
- **Voluntary**: possible(csirt_italia), not_provided_for.

### Status compounds (never a bare atom of the same name)

For every status compound, BASIS is [] and CITATIONS is [].

- **indeterminate([KEY])**: exactly one key.
- **needs_legal_review(open_textured(KEY, cite(C)), [inputs_relied_on(PAIRS)])**.
- **needs_legal_review(cross_reference_unresolved(cite(C), cite(TARGET)), [resolution(cite(TARGET), not_attempted), inputs_relied_on(PAIRS)])**.
- **input_problems(PROBLEMS)**, where PROBLEMS holds:
  - duplicate_key(K)
  - wrong_type(K)
  - unknown_key(K)
  - wrong_type(profile)
  - wrong_type(content_step | notification_step | hours_elapsed | report_step | start_date | action_date | subject).

### BASIS terms

- outside_fact(KEY, ATTESTED), with ATTESTED copied verbatim from the profile;
- power(verification_and_inspection_powers_for_twelve_months, cite(it_dlgs_138_2024_art_38_14)).

### Eligibility mapping (query type #2)

The facade label is derived by `labels(eligible, indeterminate, ineligible)`:

| RESULT | Facade label |
|---|---|
| notifiable | eligible (the duty is engaged) |
| not_notifiable(_) | ineligible |
| indeterminate / needs_legal_review / input_problems | indeterminate |

## S2 Profile keys (23, in root_exports / input_contract order; every key optional)

| # | Key | Type | Source |
|---|---|---|---|
| 1 | entity_class | enumeration: essential_entity, important_entity, neither | Art 6 |
| 2 | under_italian_jurisdiction | crisp | Art 5(1) |
| 3 | excluded_by_article_4 | crisp | Art 4(3) to (6) |
| 4 | exempted_from_regulation_2022_2554 | crisp | Art 3(15) |
| 5 | dora_sector_entity | crisp | Art 3(14) |
| 6 | domain_name_registration_services_only | crisp | Art 32(3) |
| 7 | perimeter_listed_system_only | crisp | Art 33(1)(b) |
| 8 | perimeter_entity_incident_notified_under_dl_105 | crisp | Art 33(1)(c) |
| 9 | recipient_information_appropriate_and_possible | judgement | Art 25(9) |
| 10 | event_is_incident | judgement | Art 2(1)(t) |
| 11 | serious_operational_disruption_or_financial_loss | judgement | Art 25(4)(a) |
| 12 | considerable_material_or_non_material_loss_to_others | judgement | Art 25(4)(b) |
| 13 | trust_service_provider | crisp | Art 2(1)(tt), 25(6) |
| 14 | incident_affects_trust_services | judgement | Art 25(6) |
| 15 | interim_report_requested | crisp | Art 25(5)(c) |
| 16 | incident_ongoing_at_final_report | crisp | Art 25(5)(e) |
| 17 | step_without_undue_delay | judgement | Art 25(5)(a), (b), (6) |
| 18 | significant_cyber_threat_to_recipients | judgement | Art 2(1)(cc), 25(10) |
| 19 | threat_nature_information_appropriate | judgement | Art 25(10) |
| 20 | public_administration_or_annex_iv_entity | crisp | Art 38(14) |
| 21 | repeated_specific_violation_within_five_years | crisp | Art 38(14) |
| 22 | article_25_obligations_apply_to_entity | outside_fact | Art 41(1), 42(1)(c) |
| 23 | acn_terms_under_article_31_differ | outside_fact | Art 25(1), 31, 32(1), (2), 40(5)(l) |

### Value types

- **crisp**: the atom true or the atom false.
- **judgement**: true, false or unsure.
- **outside_fact**: attested(true or false, attestation(BY, AT, REASON, EVIDENCE)). EVIDENCE is url(URL, RETRIEVED_AT), document(UPLOAD_ID, SHA256) or none, and is never inspected.

### Arguments (not profile keys)

- content_step (six step atoms)
- notification_step: pre_notification or incident_notification
- hours_elapsed: a non-negative integer, whole hours, a partial hour rounded up
- report_step: final_report or final_report_after_handling
- start_date and action_date: date(Year, Month, Day), three bare integers, a real Gregorian day in years 1 to 9999
- subject: incident_not_significant, cyber_threat, near_miss or significant_incident

## S3 Citation-key atoms (canonical lexicon; never shortened)

### Article 2

- it_dlgs_138_2024_art_2_1_t
- it_dlgs_138_2024_art_2_1_u
- it_dlgs_138_2024_art_2_1_bb
- it_dlgs_138_2024_art_2_1_cc
- it_dlgs_138_2024_art_2_1_i
- it_dlgs_138_2024_art_2_1_tt

### Scope and application

- it_dlgs_138_2024_art_3_14
- it_dlgs_138_2024_art_3_15
- it_dlgs_138_2024_art_4_3
- it_dlgs_138_2024_art_4_4
- it_dlgs_138_2024_art_4_5
- it_dlgs_138_2024_art_5_1
- it_dlgs_138_2024_art_6_1
- it_dlgs_138_2024_art_6_3
- it_dlgs_138_2024_art_31_2
- it_dlgs_138_2024_art_32_3
- it_dlgs_138_2024_art_33_1_b
- it_dlgs_138_2024_art_33_1_c
- it_dlgs_138_2024_art_42_1_c

### Article 25

- it_dlgs_138_2024_art_25_1
- it_dlgs_138_2024_art_25_2
- it_dlgs_138_2024_art_25_4
- it_dlgs_138_2024_art_25_4_a
- it_dlgs_138_2024_art_25_4_b
- it_dlgs_138_2024_art_25_5
- it_dlgs_138_2024_art_25_5_a
- it_dlgs_138_2024_art_25_5_b
- it_dlgs_138_2024_art_25_5_c
- it_dlgs_138_2024_art_25_5_d
- it_dlgs_138_2024_art_25_5_d_1
- it_dlgs_138_2024_art_25_5_d_2
- it_dlgs_138_2024_art_25_5_d_3
- it_dlgs_138_2024_art_25_5_d_4
- it_dlgs_138_2024_art_25_5_e
- it_dlgs_138_2024_art_25_6
- it_dlgs_138_2024_art_25_9
- it_dlgs_138_2024_art_25_10

### Article 26

- it_dlgs_138_2024_art_26_1
- it_dlgs_138_2024_art_26_1_a
- it_dlgs_138_2024_art_26_1_b

### Article 38

- it_dlgs_138_2024_art_38_8
- it_dlgs_138_2024_art_38_8_a
- it_dlgs_138_2024_art_38_9
- it_dlgs_138_2024_art_38_9_a
- it_dlgs_138_2024_art_38_9_b
- it_dlgs_138_2024_art_38_9_c
- it_dlgs_138_2024_art_38_9_d
- it_dlgs_138_2024_art_38_14

### Referral targets (lexicon entries, never in CITATIONS)

- it_dlgs_138_2024_article_25_application_statement
- it_dlgs_138_2024_acn_determination_terms_statement

### Provision markers (citations.clausal provenance only, cited by no answer)

These are the units art2-p1, art2-p1-lb, art2-p1-ld, art2-p1-lqq, art3-p1, art6-p2, art7-p2, art7-p3, art10-p1, art10-p1-lf, art15-p1-la, chp4, chp5, art33-p1, art40-p5, art40-p5-ll, art41-p1 and art42-p1. They take the same `it_dlgs_138_2024_` prefix scheme as the lexicon.

## S4 Public predicates

### Domain queries (queries.clausal re-exports the slice)

- `incident_significance(Profile, Result, Citations)`: Art 25(4) with Art 2(1)(t); the five-step ladder of THE LIMBS. CITATIONS: art_25_4, art_25_4_a, art_25_4_b, art_2_1_t.
- `incident_notification_duty(Profile, Result, Basis, Citations)`: Art 25(1) with the scope and exclusion articles; ladder steps (0) to (11), the BASIS RULE. 18 citations as THE LIMBS list (eligibility #2, obligation #14).
- `incident_notification_steps(Profile, Result, Citations)`: Art 25(5), (6); 3 to 6 step_due terms to csirt_italia. 27 citations (obligation #14, deadline #15).
- `notification_content(Profile, ContentStep, Result, Citations)`: Art 25(2), (5); a fixed item table per step, with per-step citations (obligation #14).
- `notification_step_timeliness(Profile, NotificationStep, HoursElapsed, Result, Citations)`: Art 25(5)(a), (b), (6); hour limit and undue-delay judgement (compliance #13, deadline #15).
- `report_period_end(Profile, ReportStep, StartDate, Result, Citations)`: Art 25(5)(d), (e); the calendar one-month end (deadline #15).
- `report_deadline_met(Profile, ReportStep, StartDate, ActionDate, Result, Citations)`: Art 25(5)(d), (e); the action day on or before the end gives met (compliance #13, deadline #15).
- `recipient_information_duty(Profile, Result, Basis, Citations)`: Art 25(9), (10); ladder steps (0) to (14). 21 citations (obligation #14).
- `missed_notification_consequence(Profile, Result, Basis, Citations)`: Art 38(8)(a), (9), (14); the band lettera only. 26 citations (deadline #15, the consequence of missing a limit).
- `voluntary_notification_possible(Profile, Subject, Result, Citations)`: Art 26(1)(a), (b). Citations: art_26_1, art_26_1_a, art_26_1_b, art_2_1_u, art_2_1_bb (compliance #13).
- `nis2_decree_incident_notification_input_problems(Profile, Problems)`: THE INPUT CHECK. It is total, yields one solution, never raises, and returns a bare list.

### Facade (package facade; scaffold names kept)

- `decide_nis2_decree_incident_notification(Profile, nis2_decree_incident_notification_verdict(Status, Citations))`: Status and Citations are the RESULT and CITATIONS of incident_notification_duty/4 (Art 25(1)). One solution.
- `nis2_decree_incident_notification_status(Profile, Status)`: Status alone, from the same call (Art 25(1)).
- `nis2_decree_incident_notification_checklist(Profile, Checklist)`: query types #2 and #7, the justification checklist.
  - It uses the formalize_lib `assess/6` engine with the slice's `requirement(RequirementId, Profile, Status, Citation)` closure.
  - It covers ten requirement ids, one per logical unit: entity_in_class (art_6_1), italian_jurisdiction (art_5_1), not_excluded_article_4 (art_4_3), not_exempted_regulation_2022_2554 (art_3_15), not_dora_sector (art_3_14), not_domain_registration_only (art_32_3), not_perimeter_system_only (art_33_1_b), event_is_incident (art_2_1_t), significant_impact (art_25_4), not_perimeter_notified (art_33_1_c).
  - Every item carries cite(...), met items included.
  - Judgement rows use check_tri/4, negative-polarity rows use check_tri_neg/4, and crisp rows use check_true/4 and check_false/4.
  - The checklist explains the verdict and NEVER overrides it. The verdict comes only from the ladder.
- `nis2_decree_incident_notification_what_if(Profile, Key, Value, Result)`: delegates to query_combinators `what_if/5` with the closure `nis2_decree_incident_notification_status`. Result is the status after the key is overridden.
- **fixtures** (fixtures.clausal): `nis2_decree_incident_notification_fixture(Name, Profile)` and `nis2_decree_incident_notification_expected(Name, Query, Result)`. They cover:
  - every ground, the referrals and an unsure judgement for each judgement key;
  - the trust service provider 24h case, interim and ongoing steps;
  - the boundaries 24/25 and 72/73 hours, and 31 Jan 2027, 31 Jan 2028 and 15 Mar 2027;
  - December 9999, duplicate keys, unknown keys and unbound variables;
  - every Art 38(9) band and both Art 38(14) answers;
  - the voluntary subject x class grid.

## S5 Planned reuse (manifest `uses:`)

- **formalize_lib**:
  - profile access through profile_get/3, profile_has/2 and profile_lacks/2, as the ONLY profile access;
  - assess/6, check_tri/4, check_tri_neg/4, check_true/4, check_false/4, labels/3 and item/3 for the checklist;
  - memberd/2 and not_member/2.
- **kit/deadline_lib**: month_last_day/3 for the clamped day of the one-month end, and date_on_or_before/2 where it accepts the date terms. deadline_months_after/3 is NOT used: it counts from the day after the anchor to the month end, which is not this order's same-day reading.
- **date_time / library(datetime)**: used only to check that an input date is a real Gregorian day. Native date terms are used as the engine provides them. No day count is hand-rolled; the one-month end is calendar arithmetic over (Y, M, D) integers, the only operation the reading needs.
- **kit/query_combinators**: what_if/5 for the facade what-if.
- **validate_props**: prop_totality/3, prop_determinism/3, prop_citation_complete/3 and prop_missing_key_coverage/3 in tests. They prove exactly one solution per query and that every final answer cites its fixed set.
- **Not used**: compliance_lib, rolling_window, currency_vocab, vat_category, country. No money, no planning and no windows are involved; the compliance #13 checks are the timeliness and deadline queries, which need no modality lattice.

## S6 Determination slice: nis2_decree_incident_notification.clausal

The slice is self-contained and authored from this section alone.

### Statutory VALUE facts it owns

They are declared with `:- constant_value`, read with `#Name`, and never inlined:

- pre_notification_limit_hours = 24 (Art 25(5)(a))
- incident_notification_limit_hours = 72 (Art 25(5)(b))
- trust_service_notification_limit_hours = 24 (Art 25(6))
- final_report_limit_months = 1 (Art 25(5)(d), (e))
- last_representable_year = 9999 (reading (20))

It also owns these tables:

- the scope-key table `scope_key(Order, Key, ExcludingValue, Ground)` for the seven scope keys;
- the judgement-citation table for the open_textured referrals;
- the step table and the content-item table of S1;
- the band table (class x public_administration_or_annex_iv_entity);
- the voluntary table (class x subject);
- the fixed CITATIONS list per query (and per argument);
- the contract key table, with name, type and order, for the input check.

### Rules (THE LIMBS, transcribed step by step)

1. **The input check.**
   - It first checks that the profile is an attribute list. A variable, a partial list or a non-attribute element gives [wrong_type(profile)].
   - Then, in contract order: duplicate_key, else wrong_type. Values are tested with `==` on ground atoms, and an unbound value is wrong_type.
   - Then unknown_key in order of first occurrence, identity by `==`, so unbound keys are reported as themselves.
   - Then the argument problems, in argument order.
   - It is written as total relations with exclusive guards, so it never fails or raises.
2. **Shared derived predicates of the slice**:
   - scope_excludes/2 (the first excluding ground) and first_absent_scope_key/2;
   - significance_settled/1, not_significant_settled/1 and significance_possible/1;
   - no_duty_settled/1;
   - the three outside-fact steps and the two unsure-significance steps;
   - pairs/3 (THE PAIRS RULE, in root_exports order; outside facts last as KEY-true, KEY-false or KEY-absent);
   - basis/4 (THE BASIS RULE);
   - open_textured_referral/4.
3. **The ten query ladders**: the steps exactly as THE LIMBS state them. Each step is a clause whose guard includes the negation of every earlier step's guard (precomputed step indices), so exactly one clause fires.
4. **Hours**:
   - `HoursElapsed > #incident_notification_limit_hours` gives late(hour_limit);
   - for the pre-notification, or for a trust service provider whose trust services are affected, more than 24 hours gives late(hour_limit);
   - the 24 to 72 hour band reads the trust keys;
   - then step_without_undue_delay decides.
5. **One-month end**:
   - next month M2 = M + 1, or 1 with Y + 1 when M = 12;
   - D2 = min(D, LastDay(Y2, M2)), using month_last_day/3 and int_min/3;
   - Y = 9999 with M = 12 gives no_representable_end;
   - met when (Ya, Ma, Da) is lexicographically not later than the end, compared via integer comparisons, not term order on a date compound.

### Verdict atoms

All of S1.

### Shared with another slice (kernel.clausal)

There is only one slice, so NO domain predicate must be shared. kernel.clausal keeps only the floor the scaffold places there:

- re-export of the formalize_lib profile access;
- the status-compound constructors (indeterminate/1, needs_legal_review/2, input_problems/1);
- `valid_input_date/1`, the Gregorian real-day check for years 1 to 9999, kept generic for any later date slice.

Everything legal stays in the slice.

### Tests (seven modes; v2 manifest)

- per-rule unit tests;
- exhaustive ladders against the checked counts:
  - incident_significance: 64 profiles
  - notification_step_timeliness: 468 profiles
  - voluntary_notification_possible: 16 profiles
- a solution-count test using `findall` with `length/2 = 1` on every query;
- negative tests paired with positive tests over the same case;
- citation completeness;
- what-if;
- fixtures.
