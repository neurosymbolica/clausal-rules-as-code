# SIGNATURE — eu/dora_incident_report_deadlines

## Public query surface

The CALLED CONTRACT is sixteen predicates: fifteen queries, under fourteen names, plus the input check. They answer the END of the DORA Art 19(4) reports and whether a submission or a delay notice met it. Delegated Reg 2025/301 Art 5 and Reg 1182/71 Art 3 apply.

The scaffold facade is kept:

- `decide_dora_incident_report_deadlines/2`
- `dora_incident_report_deadlines_status/2`
- `dora_incident_report_deadlines_checklist/2`
- `dora_incident_report_deadlines_what_if/4`
- `dora_incident_report_deadlines_fixture/3`

The facade takes a REQUEST term `request(Profile, Question)` in its first argument, because every determination needs moments as well as the profile. Question is the called query's name with its input arguments. Example: `final_report_deadline_met(date(2025, 11, 6), date(2025, 12, 8), 11, 0)`.

**Determinism.** Every predicate is total and yields EXACTLY ONE solution for any input, including:

- unbound or ill-typed arguments;
- unbound or ill-typed profiles;
- years up to 10000 in ENDs.

Rules for achieving this:

- No `!`, `->` or `*->`.
- Routing is by mutually exclusive guard clauses, with ground verdicts folded into heads (C17).
- List membership uses deterministic `memberd/2` and `not_member/2`.
- `profile_get/3` is only reached after the input check has excluded duplicate keys.

No statutory figure is imported from another domain. All figures are declared in the slice.

## Verdict STATUS atoms (replace placeholder satisfied / not_satisfied)

**Final answers**

- `met`: the submission or notice moment is NOT LATER THAN the END.
- `not_met`: the submission or notice moment is LATER than the END.
- `ends(period_end(Date, Hour, Minute))`: the END of a period.
- `duties([inform_competent_authority_of_inability, explain_reasons_for_delay])`: the content of the Art 5(3) duty.

**Status compounds** (their CITATIONS are always `[]`)

- `indeterminate([Key])`: exactly one bare key atom. The bare atom `indeterminate` is never written.
- `input_problems(Problems)`: Problems are `duplicate_key(K)`, `wrong_type(K)` and `unknown_key(K)`, in the scored order.

**READING constant of the two other-reading queries**

- `drafters_reading(start_of_hour)`, on every call.

**Result constructors** (exported, never queried)

`ends/1`, `period_end/3`, `drafters_reading/1`, `duties/1`, `indeterminate/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

**Never emitted**

- `needs_legal_review`
- `unsure`
- `true` and `false` as verdicts

## Profile keys (in root_exports and input_contract order)

1. `entity_excluded_from_weekend_relief`
   - Type: fact, the atom `true` or `false` (typed `boolean`).
   - Source: Delegated Reg 2025/301 Art 5(5).
   - Read for the initial notification and the intermediate report only.
2. `competent_authority_decision_notified`
   - Type: fact, the atom `true` or `false` (typed `boolean`).
   - Source: Delegated Reg 2025/301 Art 5(6).
   - Meaning: the decision was notified AND the incident was reported after that notification.
   - Read for the initial notification and the intermediate report only.
3. `bank_holidays`
   - Type: `holiday_list` = `list(date)`, a proper list of ground `date(Year, Month, Day)` terms of real days in years 1..9999.
   - `[]` is allowed, and order and repeats are not read.
   - Source: Art 5(4), the bank holidays of the entity's Member State.

**Query arguments** (not profile keys)

| Argument | Typed as | Bound |
|---|---|---|
| Dates: `awareness_date`, `classification_date`, `initial_notification_date`, `intermediate_report_date`, `latest_intermediate_report_date`, `final_report_date`, `delay_notice_date` | built-in `date` | real Gregorian day, years 1..9999 |
| Hours: `awareness_hour`, `classification_hour`, `initial_notification_hour`, `intermediate_report_hour`, `final_report_hour`, `delay_notice_hour` | `non_negative_integer` | ADDED check: at most 23 |
| Minutes: `awareness_minute`, `classification_minute`, `initial_notification_minute`, `intermediate_report_minute`, `final_report_minute`, `delay_notice_minute` | `non_negative_integer` | ADDED check: at most 59 |

## Citation-key atoms (canonical lexicon, verbatim, never shortened further)

| Atom | Provision |
|---|---|
| `eu_reg_2025_301_art_5_1_a` | Delegated Reg 2025/301 Art 5(1)(a), initial notification: 4 h and 24 h |
| `eu_reg_2025_301_art_5_1_b` | Art 5(1)(b), intermediate report: 72 h |
| `eu_reg_2025_301_art_5_1_c` | Art 5(1)(c), final report: one month |
| `eu_reg_2025_301_art_5_2` | Art 5(2), classification later than 24 h: 4 h only |
| `eu_reg_2025_301_art_5_3` | Art 5(3), notice of a delay |
| `eu_reg_2025_301_art_5_4` | Art 5(4), weekend and bank holiday relief (with 5(5) and 5(6) read through the keys) |
| `eu_reg_1971_1182_art_3_1` | Reg 1182/71 Art 3(1), day of the event not counted |
| `eu_reg_1971_1182_art_3_2_c` | Reg 1182/71 Art 3(2)(c), end of a month period |

**Fixed CITATIONS sets.** Order is not scored, and each atom appears once.

| Name | Citations |
|---|---|
| INITIAL | `[cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]` |
| INTERMEDIATE | `[cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]` |
| FINAL | `[cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]` |
| DELAY add-on | `cite(eu_reg_2025_301_art_5_3)`, appended to the report's set |
| DUTY | `[cite(eu_reg_2025_301_art_5_3)]` |

## Public predicates (the called contract)

All moments are (Date, Hour, Minute). Every status compound has CITATIONS `[]`.

### Period-end queries (#15 deadline)

- `initial_notification_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Result, Citations)`
  - (A) Own END of the initial notification.
  - Rule: END0 per Art 5(1)(a) and 5(2), then relief steps R1 to R7.
  - Cites INITIAL.
- `intermediate_report_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations)`
  - (C) Own END: initial notification + 72 h, then steps R1 to R7.
  - Cites INTERMEDIATE.
- `final_report_period_end(Profile, LatestIntermediateReportDate, Result, Citations)`
  - (E) One month under Reg 1182/71 Art 3(1) and 3(2)(c), then steps F1 to F3. The fact keys are never read.
  - Cites FINAL.
- `notification_period_end_other_reading(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Reading, Result, Citations)`
  - (G, arity 10) start_of_hour END of the initial notification.
  - Equals (A) with ends(E) rounded down to the full hour.
  - Reading is `drafters_reading(start_of_hour)`.
  - Cites INITIAL.
- `notification_period_end_other_reading(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Reading, Result, Citations)`
  - (H, arity 7) start_of_hour END of the intermediate report.
  - Equals (C) rounded down to the full hour.
  - Cites INTERMEDIATE.

### Deadline-met queries (#13 compliance check)

- `initial_notification_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations)`
  - (B) Result is `met` or `not_met`, by steps S1 to S9.
  - Cites INITIAL.
- `intermediate_report_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, IntermediateReportDate, IntermediateReportHour, IntermediateReportMinute, Result, Citations)`
  - (D) Steps S1 to S9 on END0 = initial notification + 72 h.
  - Cites INTERMEDIATE.
- `final_report_deadline_met(Profile, LatestIntermediateReportDate, FinalReportDate, FinalReportHour, FinalReportMinute, Result, Citations)`
  - (F) Steps G1 to G4, with no rounding.
  - Cites FINAL.

### Delay-notice queries (#15 deadline and #13 compliance check)

- `initial_notification_delay_notice_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Result, Citations)`
  - (I) Result of (A) copied.
  - Cites INITIAL + DELAY.
- `initial_notification_delay_notice_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, DelayNoticeDate, DelayNoticeHour, DelayNoticeMinute, Result, Citations)`
  - (J) Steps S1 to S9 with the notice moment.
  - Cites INITIAL + DELAY.
- `intermediate_report_delay_notice_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations)`
  - (K) Result of (C) copied.
  - Cites INTERMEDIATE + DELAY.
- `intermediate_report_delay_notice_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, DelayNoticeDate, DelayNoticeHour, DelayNoticeMinute, Result, Citations)`
  - (L) Steps S1 to S9 with the notice moment.
  - Cites INTERMEDIATE + DELAY.
- `final_report_delay_notice_period_end(Profile, LatestIntermediateReportDate, Result, Citations)`
  - (M) Result of (E) copied.
  - Cites FINAL + DELAY.
- `final_report_delay_notice_deadline_met(Profile, LatestIntermediateReportDate, DelayNoticeDate, DelayNoticeHour, DelayNoticeMinute, Result, Citations)`
  - (N) Steps G1 to G4 with the notice moment.
  - Cites FINAL + DELAY.

### Obligation query (#14 obligation surfacing)

- `delay_notice_duty_content(Profile, Result, Citations)`
  - (O) Result is `duties([inform_competent_authority_of_inability, explain_reasons_for_delay])`.
  - Only profile problems are checked. It never gives `indeterminate`.
  - Cites DUTY.

### Input check

- `dora_incident_report_deadlines_input_problems(Profile, Problems)`
  - (P) The input check on the profile alone. It never fails or raises.
  - Problems are, in this order:
    1. per contract key: `duplicate_key` / `wrong_type`;
    2. `unknown_key`, in order of first occurrence;
    3. `[wrong_type(profile)]` instead of the above for a non-attribute list.

### Facade (scaffold names, kept)

- `decide_dora_incident_report_deadlines(Request, dora_incident_report_deadlines_verdict(Status, Citations))`
  - Request is `request(Profile, Question)`.
  - Dispatches Question to the matching called query. Status is that query's Result, and Citations is its Citations.
  - For the other-reading questions, Status is `reading(drafters_reading(start_of_hour), Result)`.
  - Cites as the routed query.
- `dora_incident_report_deadlines_status(Request, Status)`
  - Status projection of decide.
- `dora_incident_report_deadlines_checklist(Request, Checklist)`
  - Checklist is a list of `item(RequirementId, Status, cite(Key))` built with `formalize_lib:eval_requirements/4`, using the slice's `requirement/4`.
  - Each item has status `met`, `unmet(Reason)` or `unknown([Key])`.
  - Requirement ids:
    - `end_before_relief_computed`, cite 5(1)(a), 5(1)(b) or 5(1)(c) by report;
    - `relief_not_excluded_by_statute`, cite `eu_reg_2025_301_art_5_4`;
    - `relief_not_excluded_by_authority`, cite `eu_reg_2025_301_art_5_4`;
    - `limit_falls_on_non_working_day`, cite `eu_reg_2025_301_art_5_4`;
    - `submission_not_later_than_end`, cite by report.
  - Informational only. The verdict comes from the called query, never from assess.
- `dora_incident_report_deadlines_what_if(Request, Key, Value, Verdict)`
  - Re-decides with the profile key overridden, via `query_combinators:what_if/5` with the closure `decide_on_profile(Question)`.
- `dora_incident_report_deadlines_fixture(Name, Request, ExpectedStatus)`
  - The worked examples below.

## Planned reuse (manifest `uses:`)

**`formalize_lib`**

- `profile_get/3`: the ONLY way a key is read, by presence then by value.
- `profile_lacks/2`: guards for the absent-key steps.
- `profile_set/3`: what-if.
- `memberd/2` and `not_member/2`: bank-holiday membership and the input check.
- `eval_requirements/4`, `item/3`, `unmet/1`, `unknown/1`: the checklist.
- `int_min/3`: clamp of the month day.

**`library(datetime)`** (native datetime, the required idiom)

- `ordinal/2`: date to day number, years 1..9999.
- `date_add/3` and `timedelta/3`: day addition within range.
- `weekday/2`: weekday within range (0 = Monday).
- Dates are constructed through the date/4 form until date/3 lands.

**`kit/deadline_lib`**

- `month_last_day/3`: the real-day check and the month-end clamp of Reg 1182/71 Art 3(2)(c).
- `deadline_months_after/3` is deliberately NOT used: it means the last day of the month.

**`kit/query_combinators`**

- `what_if/5`: the facade what-if.

**`validate_props`**

- `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`: in the tests.

**Not used**

- `kit/compliance_lib`: the #13 answer is a crisp met / not_met on one deadline, with no modality lattice.
- `rolling_window`, `currency_vocab`, `vat_category`, `country`.

## kernel.clausal (the shared floor; only predicates the slice and the query or facade layers share)

No statutory figure lives here. It holds calendar and moment primitives, and the argument checks.

**Validation**

- `real_gregorian_date(Date)`
  - Ground `date(Y, M, D)`, integers, `1 =< Y =< 9999`, `1 =< M =< 12`, `1 =< D =< month_last_day`.
  - Fails, never raises, otherwise. Guarded by `ground/1` and `integer/1` before arithmetic.
- `argument_problem(ArgumentName, Kind, Value, Problems)`
  - Kind is `date`, `hour` or `minute`.
  - Gives `[]` or `[wrong_type(ArgumentName)]`, with two exclusive clauses each.
- `argument_problems(Pairs, Problems)`
  - Folds the problems in argument order.

**Day numbers**

- `day_number(Date, Number)`
  - Native `ordinal/2` for years 1..9999.
  - For year 10000 (output side only): 3652059 + day of year, 10000 being a leap year.
- `date_from_day_number(Number, Date)`
  - Native up to 3652059 (31 Dec 9999).
  - Beyond that, the year 10000 month table.
  - Never raises.
- `add_days(Date, Days, NewDate)`
- `weekend_day(Date)`
  - `(Number - 1) mod 7` is 5 or 6. Ordinal 1 is a Monday, consistent with 1 Jan 2001 being a Monday.
- `weekday_day(Date)`: the complement of `weekend_day`.

**Moments and ENDs**

- `add_hours_to_moment(Date, Hour, Minute, Hours, period_end(EndDate, EndHour, EndMinute))`
  - Reading (6), with T, R, `//` and `mod` as defined there.
- `moment_not_later_than(Date, Hour, Minute, period_end(EndDate, EndHour, EndMinute))`
  - Compare day numbers, then `H*60+MI`.
  - Also covers the 24:00 equals next day 00:00 clause.
- `moment_later_than/4`: the exact complement, written as disjoint clauses.
- `earlier_end(EndOne, EndTwo, Earlier)`
  - Day number, then `Hour*60+Minute`.
  - Ties give one solution: the guards are `=<` and `>`.
- `end_rounded_down_to_hour(End, Rounded)`
  - Used only by the tests checking THE RELATION, not by the queries.

**Working days**

- `non_working_day(Date, Holidays)`
  - Two exclusive clauses: a weekend day; or a weekday that is a `memberd` of Holidays.
- `working_day(Date, Holidays)`
  - A weekday that is a `not_member` of Holidays.
- `next_working_day(Date, Holidays, Next)`
  - Walks day by day. It terminates because the holidays list is finite.
- `first_weekday_after(Date, First)`

## SLICE — dora_incident_report_deadlines.clausal

This slice is self-contained for the whole determination. It holds the public contract, the input check, the steps, the checklist requirements and the per-rule tests in `tests/`.

### Statutory VALUE facts owned here (`:- constant_value`, read with `#Name`)

| Constant | Value | Source |
|---|---|---|
| `initial_notification_hours_after_classification` | 4 | Art 5(1)(a) and 5(2) |
| `initial_notification_hours_after_awareness` | 24 | Art 5(1)(a); also the 5(2) test |
| `intermediate_report_hours_after_initial_notification` | 72 | Art 5(1)(b) |
| `final_report_months_after_intermediate_report` | 1 | Art 5(1)(c) |
| `relief_noon_hour` | 12 | Art 5(4) |
| `relief_noon_minute` | 0 | Art 5(4) |
| `end_of_day_hour` | 24 | Reg 1182/71 Art 3(2)(c), expiry of the last hour |
| `minutes_per_hour` | 60 | calendar constant |
| `minutes_per_day` | 1440 | calendar constant |

The contract key order and fact types are NOT here. They are in `parameters.clausal`.

Plus ground facts:

- `profile_contract_key(Position, Key, Type)`, for the three keys in order.
- `report_citations(Report, CitationList)`, for `initial_notification`, `intermediate_report` and `final_report`.
- `delay_notice_citation(cite(eu_reg_2025_301_art_5_3))`.
- `delay_notice_duty(1, inform_competent_authority_of_inability)` and `delay_notice_duty(2, explain_reasons_for_delay)`.

### Rules and requirements (each a separate predicate with exclusive clauses)

1. **Input check: `dora_incident_report_deadlines_input_problems/2`**
   - Two top-level shape clauses:
     - an attribute list, tested by a proper-list walk where each element is nonvar and `attribute(_, _)`;
     - not an attribute list, giving `[wrong_type(profile)]`.
   - Then a per-contract-key clause triple:
     - a duplicate, counted with `==`;
     - a single occurrence with an ill-typed value (fact type is the atom `true` or `false`; `holiday_list` is a proper list of `real_gregorian_date` items);
     - fine, or absent.
   - Then unknown keys, from first occurrences with `==` dedup, keeping variables as given.
   - Query-level `query_input_problems(Profile, ArgumentPairs, Problems)` appends the argument problems.
2. **`initial_notification_end_before_relief(AwarenessMoment, ClassificationMoment, EndZero)`**
   - FOUR and DAY_LIMIT via `add_hours_to_moment`.
   - Clause 1: the classification is LATER than DAY_LIMIT, giving FOUR.
   - Clause 2: otherwise `earlier_end(FOUR, DAY_LIMIT)`.
3. **`initial_notification_end_start_of_hour(AwarenessMoment, ClassificationMoment, EndStart)`**
   - The same as rule 2 with minute 0 on the starts.
   - The Art 5(2) guard still uses the exact moments and the exact DAY_LIMIT.
4. **`intermediate_report_end_before_relief(InitialNotificationMoment, EndZero)`**: + 72 h.
   - The start_of_hour twin is `intermediate_report_end_start_of_hour/2`.
5. **`final_report_end_before_relief(LatestIntermediateReportDate, EndZero)`**
   - Next month: `(Y, M+1)` with two clauses for `M < 12` and `M = 12`.
   - The day is `int_min(D, month_last_day)`.
   - The hour is 24 and the minute is 0.
   - Year 10000 is allowed: `month_last_day` for year 10000 January is 31, served by the kernel table.
6. **`relief_period_end(Profile, Day, EndBeforeRelief, Result)`**: steps R1 to R7 as seven guarded clauses.
   - Each guard tests presence and value by `profile_get/3`, and absence by `profile_lacks/2`.
   - Mutual exclusion is achieved by carrying the negations of the earlier steps into each later clause.
   - EndBeforeRelief is END0 for the own queries, and END_S with Day still the own D for the other-reading queries.
7. **`relief_deadline_met(Profile, EndZero, Day, Moment, Result)`**: steps S1 to S9.
   - The S8 clause splits into a met branch (weekend D and moment not later than `period_end(FirstWeekday, 12, 0)`) and an indeterminate branch (its complement).
8. **`final_relief_period_end/3`**: steps F1 to F3.
9. **`final_relief_deadline_met/5`**: steps G1 to G4.
   - G3 splits into a met clause and a not_met clause.
   - G4 splits into a met clause and an indeterminate clause.
10. **The fifteen query predicates.** Each query has:
    - Step 0: an input_problems clause where Problems is non-empty, with CITATIONS `[]`.
    - A Problems-empty clause that computes END0 and routes.
    - Status results carry `[]`, through a `result_citations(Result, FixedCitations, Citations)` with two exclusive clauses: status compound or final.
    - The delay-notice period-end queries call their own query's steps 1 and 2. The delay-notice deadline queries call `relief_deadline_met` or `final_relief_deadline_met` with the notice moment.
11. **`requirement(RequirementId, Profile, Status, Citation)`**
    - Head in this exact argument order, for the facade checklist.
    - Three exclusive clauses per requirement: met, unmet or unknown.

### Verdict atoms of this slice

- `met` and `not_met`
- `ends/1` with `period_end/3`
- `duties/1`
- `drafters_reading(start_of_hour)`
- `indeterminate/1` and `input_problems/1`
- Problem terms `duplicate_key/1`, `wrong_type/1` and `unknown_key/1`

### Predicates shared with another layer (live in kernel.clausal, not here)

`real_gregorian_date/1`, `argument_problem/4`, `argument_problems/2`, `day_number/2`, `date_from_day_number/2`, `add_days/3`, `weekend_day/1`, `weekday_day/1`, `add_hours_to_moment/5`, `moment_not_later_than/4`, `moment_later_than/4`, `earlier_end/3`, `end_rounded_down_to_hour/2`, `non_working_day/2`, `working_day/2`, `next_working_day/3`, `first_weekday_after/2`.

There is only one determination slice. These are shared with `queries.clausal`, `fixtures.clausal` and the tests, which reuse the calendar floor.

## Other layers

- **`citations.clausal`**
  - `citation_vocabulary/1` holds the eight atoms above.
  - `citation_text(Key, UnitId)` maps to the pinned units, for example `eu_reg_2025_301_art_5_1_a` to `32025R0301#point_005.001_a`.
- **`parameters.clausal`**
  - `input_contract` in key order: `entity_excluded_from_weekend_relief: boolean`, `competent_authority_decision_notified: boolean`, `bank_holidays: holiday_list`.
  - Argument types, plus the added bounds 23 and 59.
- **`queries.clausal`**
  - Query-type adapters only, with no new logic:
    - `dora_incident_report_deadlines_deadline/3` (#15) maps a Question to its period-end Result;
    - `dora_incident_report_deadlines_compliance_check/3` (#13) maps to met or not_met;
    - `dora_incident_report_deadlines_obligations/2` (#14) maps to `delay_notice_duty_content`.
- **`fixtures.clausal`**: the worked examples below.
- **Package facade**: the re-exports and the facade predicates listed above.

## Fixtures (worked examples; dates checked: 1 Dec 2025 is a Monday)

**Final report**

| # | Profile | Question | Expected |
|---|---|---|---|
| 1 | `[attribute(bank_holidays, [])]` | `final_report_period_end(date(2025, 1, 31))` | `ends(period_end(date(2025, 2, 28), 24, 0))`, a Friday, cites FINAL |
| 2 | same | `final_report_period_end(date(2028, 1, 31))` | `ends(period_end(date(2028, 2, 29), 24, 0))`, a Tuesday |
| 3 | same | `final_report_period_end(date(2025, 3, 15))` | `ends(period_end(date(2025, 4, 15), 24, 0))` |
| 4 | same | `final_report_period_end(date(2025, 11, 6))` | END0 6 Dec 2025 is a Saturday, giving `ends(period_end(date(2025, 12, 8), 12, 0))` |
| 5 | `[attribute(bank_holidays, [date(2025, 12, 8)])]` | as #4 | `ends(period_end(date(2025, 12, 9), 12, 0))` |
| 6 | `[]` | as #4 | `indeterminate([bank_holidays])`, citations `[]` |
| 7 | `[]` | `final_report_deadline_met(date(2025, 11, 6), date(2025, 12, 8), 11, 0)` | `met` (step G4) |

**Initial notification**

| # | Profile | Question | Expected |
|---|---|---|---|
| 8 | both fact keys false and `bank_holidays []` | `initial_notification_period_end(date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30)` | FOUR 2 Dec 00:30 and DAY_LIMIT 2 Dec 09:00, giving `ends(period_end(date(2025, 12, 2), 0, 30))` |
| 9 | as #8 | other reading of the same moments | `drafters_reading(start_of_hour)` and `ends(period_end(date(2025, 12, 1), 24, 0))` |
| 10 | as #8 | awareness 1 Dec 09:00, classification 3 Dec 10:15 | Art 5(2) applies: `ends(period_end(date(2025, 12, 3), 14, 15))` |
| 11 | as #8 | awareness 1 Dec 09:00, classification 2 Dec 07:00 | `ends(period_end(date(2025, 12, 2), 9, 0))`; DAY_LIMIT is earlier |

**Rounding** (awareness and classification both 1 Dec 2025 09:00; END0 is 1 Dec 13:00, a Monday)

| # | Profile | Submission | Expected |
|---|---|---|---|
| 12 | `[]` | 13:00 | `met` (step S1) |
| 13 | `[attribute(bank_holidays, [])]` | 13:01 | `not_met` (step S4, before the absent fact keys) |
| 14 | `[]` | 13:01 | `indeterminate([entity_excluded_from_weekend_relief])` |

**Intermediate report**

| # | Profile | Question | Expected |
|---|---|---|---|
| 15 | as #8 | initial notification 1 Dec 2025 10:30 | `ends(period_end(date(2025, 12, 4), 10, 30))`; other reading `ends(period_end(date(2025, 12, 4), 10, 0))` |
| 16 | as #8 | initial notification 2 Dec 2025 00:00 | `ends(period_end(date(2025, 12, 4), 24, 0))` |
| 17 | as #8 | initial notification 3 Dec 2025 00:00 | `ends(period_end(date(2025, 12, 5), 24, 0))`; Friday midnight does not fall on the weekend (Q5) |
| 18 | `[]` | initial notification 3 Dec 2025 10:00, END0 Sat 6 Dec 10:00 | `indeterminate([entity_excluded_from_weekend_relief])` |
| 19 | both fact keys false, no list | as #18 | `indeterminate([bank_holidays])` |
| 20 | both fact keys false and `bank_holidays []` | as #18 | `ends(period_end(date(2025, 12, 8), 12, 0))`; the other reading gives the same END |
| 21 | `[attribute(entity_excluded_from_weekend_relief, true)]` | as #18 | `ends(period_end(date(2025, 12, 6), 10, 0))` |
| 22 | both fact keys false, no list | as #18, submission Mon 8 Dec 11:00 | `met` (step S8) |
| 23 | as #8 | initial notification 2 Dec 2025 00:30 | Own END Fri 5 Dec 00:30. Other reading `ends(period_end(date(2025, 12, 4), 24, 0))`, relief read on D = Fri 5 Dec (Q15) |

**Delay notice and duty content**

| # | Profile | Question | Expected |
|---|---|---|---|
| 24 | as #20 | `intermediate_report_delay_notice_period_end`, initial notification 3 Dec 2025 10:00 | `ends(period_end(date(2025, 12, 8), 12, 0))`, cites INTERMEDIATE + `eu_reg_2025_301_art_5_3` |
| 25 | as #20 | the matching deadline-met query, notice 8 Dec 12:01 | `not_met` |
| 26 | `[]` | `delay_notice_duty_content` | `duties([inform_competent_authority_of_inability, explain_reasons_for_delay])`, cites `[cite(eu_reg_2025_301_art_5_3)]` |

**Input check**

| # | Input | Expected |
|---|---|---|
| 27 | `[attribute(foo, 1), attribute(bank_holidays, [date(2025, 2, 29)])]` | `[wrong_type(bank_holidays), unknown_key(foo)]` |
| 28 | `[attribute(entity_excluded_from_weekend_relief, true), attribute(entity_excluded_from_weekend_relief, true)]` | `[duplicate_key(entity_excluded_from_weekend_relief)]` |
| 29 | `not_a_list` | `[wrong_type(profile)]` |
| 30 | `intermediate_report_period_end([], date(2025, 12, 1), 24, 60)` | `input_problems([wrong_type(initial_notification_hour), wrong_type(initial_notification_minute)])`, citations `[]` |
| 31 | other reading, arity 7, profile `not_a_list` | Reading `drafters_reading(start_of_hour)`, `input_problems([wrong_type(profile)])` |

**Year range**

| # | Profile | Question | Expected |
|---|---|---|---|
| 32 | `[attribute(entity_excluded_from_weekend_relief, true)]` | awareness 31 Dec 9999 23:00, classification 31 Dec 9999 23:00 | `ends(period_end(date(10000, 1, 1), 3, 0))`; the four hours are earlier, and there is no error |

## Totality and determinism claims (tested with validate_props)

1. Every predicate yields exactly one solution, compared with `findall` + `length(Solutions, 1)`. This covers:
   - all fixtures;
   - the property generators: eight days D times seven END instants times 60 profile states, and eleven moments per END;
   - malformed terms: unbound arguments, floats, `date(2024.0, 1, 1)`, partial lists, variable keys.
2. Every final answer carries exactly its fixed CITATIONS set, and every status compound carries `[]`.
3. THE RELATION: the other-reading Result equals the own Result rounded down to the full hour, and is never later.
4. Each delay-notice period-end Result equals its own query's Result.
