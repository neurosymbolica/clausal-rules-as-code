# SIGNATURE — eu/dora_incident_report_deadlines

The package layout is kept as scaffolded:

`kernel -> citations -> parameters -> dora_incident_report_deadlines -> queries -> fixtures -> package facade`

The predicate prefix is `dora_incident_report_deadlines_`. There is one determination slice, `dora_incident_report_deadlines.clausal`.

Determinism is required. Every public predicate yields EXACTLY ONE solution for every input. This is achieved by disjoint clause guards: no cut, no `->`, no `*->`, no `once/1`. Ground verdicts are folded into clause heads, with one clause per disjoint route (C17).

## 1. Verdict / status atoms (replace placeholder `satisfied` / `not_satisfied`)

- **Deadline-met result atoms:** `met`, `not_met`. `met` is also a formalize_lib vocabulary atom.
- **Period-end result:** `ends(period_end(DATE, HOUR, MINUTE))`. `ends/1` and `period_end/3` are result constructors.
- **Status compounds** (never bare atoms):
  - `indeterminate([KEY])`, a list of exactly one bare key atom;
  - `input_problems(PROBLEMS)`.
- **Problem terms:** `duplicate_key(KEY)`, `wrong_type(KEY)`, `unknown_key(KEY)`.
- **Never used:** `needs_legal_review`, `unsure`, the bare `indeterminate`. `true` / `false` are never pinned in `verdict_vocabulary` or `root_exports`.
- **verdict_vocabulary:** `met`, `not_met`, `ends/1`, `period_end/3`, `indeterminate/1`, `input_problems/1`.

## 2. Profile keys (in `root_exports` / `input_contract` order)

1. `entity_excluded_from_weekend_relief` — fact, typed `boolean` (the atoms `true` / `false`). Delegated Regulation 2025/301 Art 5(5).
2. `competent_authority_decision_notified` — fact, typed `boolean` (the atoms `true` / `false`). Art 5(6). True means the decision was notified AND the incident was reported after the notification date.
3. `bank_holidays` — `holiday_list` = `list(date)`. A proper list of ground `date(Y, M, D)` terms, each a real Gregorian day in years 1-9999. `[]` is allowed; order and repeats are not read.

No attested wrapper is used (RULINGS ruling 2 not engaged). There are no numeric keys, so no unit suffix is needed.

The moments are query ARGUMENTS, not keys:

- **Date arguments** (built-in `date` type):
  - `awareness_date`
  - `classification_date`
  - `initial_notification_date`
  - `intermediate_report_date`
  - `latest_intermediate_report_date`
  - `final_report_date`
- **Hour arguments** (`non_negative_integer`, ADDED CHECK `=< 23`):
  - `awareness_hour`
  - `classification_hour`
  - `initial_notification_hour`
  - `intermediate_report_hour`
  - `final_report_hour`
- **Minute arguments** (`non_negative_integer`, ADDED CHECK `=< 59`):
  - `awareness_minute`
  - `classification_minute`
  - `initial_notification_minute`
  - `intermediate_report_minute`
  - `final_report_minute`

## 3. Citation-key atoms (canonical lexicon scheme, `citations.clausal`)

- `eu_reg_2025_301_art_5_1_a` — initial notification limits (4h / 24h).
- `eu_reg_2025_301_art_5_1_b` — intermediate report, 72h.
- `eu_reg_2025_301_art_5_1_c` — final report, one month.
- `eu_reg_2025_301_art_5_2` — late classification: 4h only.
- `eu_reg_2025_301_art_5_4` — weekend / bank holiday relief, with its exclusions 5(5) and (6) read under it.
- `eu_reg_1971_1182_art_3_1` — day of the event not counted.
- `eu_reg_1971_1182_art_3_2_c` — end of a period in months.

CITATIONS are fixed per query:

| Query | CITATIONS |
|---|---|
| initial notification (both queries) | `[cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]` |
| intermediate report (both queries) | `[cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]` |
| final report (both queries) | `[cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]` |
| every status compound | `[]` |

## 4. Public predicates (one line each)

The contract queries are exported by `queries.clausal` and re-exported by the facade.

- `initial_notification_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Result, Citations)`: END of the initial notification limit, steps (0), (1), (R1)-(R7). Query #15. Cites art_5_1_a, art_5_2, art_5_4.
- `initial_notification_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations)`: `met` / `not_met` for the submission, steps (0), (1), (S1)-(S9). Query #13. Same citations.
- `intermediate_report_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations)`: END0 = initial notification + 72h, then (R1)-(R7). Query #15. Cites art_5_1_b, art_5_4.
- `intermediate_report_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, IntermediateReportDate, IntermediateReportHour, IntermediateReportMinute, Result, Citations)`: steps (S1)-(S9) on that END0. Query #13. Cites art_5_1_b, art_5_4.
- `final_report_period_end(Profile, LatestIntermediateReportDate, Result, Citations)`: same-date-next-month 24:00, then (F1)-(F3). The fact keys are never read. Query #15. Cites art_5_1_c, 1182 art_3_1, 1182 art_3_2_c, art_5_4.
- `final_report_deadline_met(Profile, LatestIntermediateReportDate, FinalReportDate, FinalReportHour, FinalReportMinute, Result, Citations)`: steps (G1)-(G4), with no rounding. Query #13. Same citations.
- `dora_incident_report_deadlines_input_problems(Profile, Problems)`: profile-only typed check (THE INPUT CHECK). It never fails or raises. Cites none.
- `decide_dora_incident_report_deadlines(Case, dora_incident_report_deadlines_verdict(Result, Citations))`: facade.
  - `Case` is one of the six query terms without its two outputs, for example `initial_notification_period_end(Profile, AwarenessDate, ..., ClassificationMinute)`, `final_report_deadline_met(Profile, LatestIntermediateReportDate, FinalReportDate, FinalReportHour, FinalReportMinute)`, and so on.
  - It dispatches by head, with one clause per query functor, so the result is deterministic.
  - A `Case` that is not one of the six gives `dora_incident_report_deadlines_verdict(input_problems([wrong_type(case)]), [])`.
  - Citations are those of the query.
- `dora_incident_report_deadlines_status(Case, Result)`: the Result alone of `decide_…/2`.
- `dora_incident_report_deadlines_checklist(Case, Checklist)`: the trace of the deciding step as formalize_lib `item(StepId, Status, Citation)` rows. For example, `item(end_before_relief, value(period_end(...)), cite(...))`, then `item(weekend_relief, met | unmet(...) | unknown([Key]), cite(eu_reg_2025_301_art_5_4))`. It gives exactly one list, and the decision is never re-derived from it.
- `dora_incident_report_deadlines_what_if(Case, Key, Value, Verdict)`: replaces (or adds) `attribute(Key, Value)` in the Case's profile via formalize_lib `profile_set/3`, then calls `decide_…/2`. The kit `what_if/5` is not used, because its `override_key/4` works on dicts and the profile is an attribute list.
- **Fixtures** (`fixtures.clausal`): `dora_incident_report_deadlines_fixture(Name, Case, ExpectedResult, ExpectedCitations)`, as listed in §6.

## 5. Planned reuse (manifest `uses:`)

- **formalize_lib:** `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `profile_keys/2`, `memberd/2`, `not_member/2`, `item/3`, `value/1`, `unmet/1`, `unknown/1`, `attribute/2`. Keys are read by presence first (`profile_has` / `profile_lacks`), then by value (`profile_get`).
- **library(datetime):**
  - `date_add/3` and `timedelta/3` (adding K days, in range);
  - `weekday/2` (Monday = 0, pinned by a test on 1 Jan 2001);
  - `days_between/3` (test cross-checks only).
  
  Native datetime is used for all in-range date logic (the required idiom).
- **kit/deadline_lib:**
  - `next_day/2` (day stepping, in range);
  - `month_last_day/3` (calendar validity and month-end clamp);
  - `date_on_or_before/2` (date comparison of input-range dates).
  
  `deadline_months_after/3` is NOT used; it has the wrong rule (see NOTES S1 gaps).
- **validate_props:** `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`, used in the property test mode.
- **Not used, with reason:**
  - `kit/compliance_lib`: its modality lattice adds nothing. The compliance answer (#13) is a crisp `not later than` test, so the three `*_deadline_met` queries ARE the #13 predicates.
  - `kit/query_combinators`: dict-based.
  - `rolling_window`: not relevant.
  - `currency_vocab`, `vat_category`, `country`: no money and no country key; the Member State is implicit in `bank_holidays`.

## 6. kernel.clausal — the shared floor (calendar, moments, input types)

The kernel holds no statutory figure. It holds the calendar and type floor that the slice and the input check share.

**Validity and stepping**

- `dora_incident_report_deadlines_real_date(Date)`:
  - ground `date(Y, M, D)` with bare integers;
  - `1 =< Y =< 9999`, `1 =< M =< 12`, `1 =< D =< LastDay` from `month_last_day/3`.
  
  Floats, unbound terms and `date(2025, 2, 29)` fail. The check is semidet, with no raise (it guards with `integer/1` before arithmetic).
- `dora_incident_report_deadlines_day_after(Date, NextDate)`:
  - in years 1-9999 except 31 Dec 9999, `next_day/2` (native);
  - from `date(9999, 12, 31)` to `date(10000, 1, 1)`;
  - inside year 10000, a local Gregorian successor. Year 10000 is a leap year by the 400 rule; only January can be reached.
- `dora_incident_report_deadlines_add_days(Date, Count, Result)`: Count `>= 0`, stepping `day_after` Count times. Count is at most a few days. Disjoint clauses: `Count =:= 0` / `Count > 0`.

**Day of the week**

- `dora_incident_report_deadlines_day_of_week(Date, Weekday)`: Monday = 0 … Sunday = 6.
  - Native `weekday/2` for years 1-9999.
  - For year 10000, `(4 + days after 9999-12-31) mod 7`, since 31 Dec 9999 was a Friday.
- `dora_incident_report_deadlines_weekend_day(Date)`: Weekday 5 or 6.
- `dora_incident_report_deadlines_weekday(Date)`: Weekday 0-4.

**Order of dates**

- `dora_incident_report_deadlines_date_earlier(DateA, DateB)` and `…_date_same_or_earlier/2`: lexicographic comparison of the integer fields (Y, then M, then D), with three disjoint clauses.
- This is chosen over `@<` because of the date_time module's warning that compound `date` terms may sort by string. It works the same for year 10000.
- A kernel test pins `date(2025, 1, 2)` before `date(2025, 1, 15)`.

**Argument types**

- `dora_incident_report_deadlines_valid_hour(Hour)`: `integer(Hour)`, `0 =< Hour =< 23`.
- `dora_incident_report_deadlines_valid_minute(Minute)`: `integer(Minute)`, `0 =< Minute =< 59`.
- `dora_incident_report_deadlines_holiday_list(Value)`: a proper list (checked without binding a partial tail; `is_list/1` first), every element ground and passing `real_date`.
- `dora_incident_report_deadlines_boolean_fact(Value)`: `Value == true` or `Value == false`.

**THE INPUT CHECK** (deterministic, built with findall over the contract key order):

- `dora_incident_report_deadlines_profile_problems(Profile, Problems)`.
- `dora_incident_report_deadlines_argument_problems(ArgumentNamesAndValues, Problems)`. Its input is a list of `argument(Name, Kind, Value)` with Kind `date` / `hour` / `minute`, in query argument order. It emits `wrong_type(Name)` for each failing argument.

**Profile problems, in order**

1. **Not an attribute list.** The profile is not a proper list, is unbound, is a partial list, has an unbound element, or has an element that is not `attribute(_, _)`. The result is `[wrong_type(profile)]` alone, followed by the argument problems.
2. **Contract keys.** For each contract key in order (entity_excluded_from_weekend_relief, competent_authority_decision_notified, bank_holidays):
   - occurrences counted with `==` on the key: 2 or more gives `duplicate_key(K)`, and no value is read;
   - exactly 1 with its value outside its type gives `wrong_type(K)`;
   - 0 gives nothing.
3. **Unknown keys.** Each distinct non-contract key (identity `==`, unbound variables included as themselves, non-atoms as given), in order of first occurrence, gives `unknown_key(K)` once. Its value is never checked.

**Final result:** `Problems = ProfileProblems ++ ArgumentProblems`.

**Moments and ENDs** (shared by every report; the arithmetic floor, no statutory figure):

- `dora_incident_report_deadlines_add_hours(Date, Hour, Minute, Hours, End)`: ADDING N HOURS. Using `#minutes_per_hour` / `#minutes_per_day` from the slice would invert the layering, so the kernel declares its own clock constants:
  - `:- constant_value(minutes_per_hour, 60).`
  - `:- constant_value(minutes_per_day, 1440).`
  
  These are clock facts, not statutory figures.
- `dora_incident_report_deadlines_moment_not_later(Date, Hour, Minute, period_end(EndDate, EndHour, EndMinute))`. Three disjoint success routes:
  - Date earlier than EndDate, but not the day after under the 24:00 rule (the 24:00 route is separate and covers d = day after; the first route is d strictly earlier than EndDate);
  - Date = EndDate and `H*60+MI =< EH*60+EM`;
  - EndHour 24, Date = day after EndDate, H 0, MI 0.
- `dora_incident_report_deadlines_moment_later(Date, Hour, Minute, End)`: the exact complement, written as its own disjoint clauses (no `\+` over an impure goal).
- `dora_incident_report_deadlines_earlier_end(EndA, EndB, Earlier)`: earlier date, or same date with the smaller `HOUR*60+MINUTE`. EndA is chosen on a tie (equal ENDs are identical), with disjoint clauses.

**Relief floor**

- `dora_incident_report_deadlines_nonworking_day(Date, BankHolidays)`: a weekend day, or a weekday that is `memberd` of BankHolidays. Disjoint clauses so a Saturday in the list answers once.
- `dora_incident_report_deadlines_working_day(Date, BankHolidays)`: a weekday and `not_member` of BankHolidays.
- `dora_incident_report_deadlines_next_working_day(Date, BankHolidays, Next)`: step `day_after`; stop at the first working day. It terminates because the list is finite.
- `dora_incident_report_deadlines_first_weekday_after(Date, First)`: step until the day is a weekday.

## 7. Slice — dora_incident_report_deadlines.clausal

### 7.1 Statutory VALUE facts owned by this slice

- `:- constant_value(initial_notification_classification_hours, 4).` — Art 5(1)(a), Art 5(2).
- `:- constant_value(initial_notification_awareness_hours, 24).` — Art 5(1)(a); the trigger of Art 5(2).
- `:- constant_value(intermediate_report_hours, 72).` — Art 5(1)(b).
- `:- constant_value(final_report_months, 1).` — Art 5(1)(c). Only the value 1 is implemented; a test pins it.
- `:- constant_value(relief_noon_hour, 12).` — Art 5(4) 'noon'.
- `:- constant_value(relief_noon_minute, 0).` — Art 5(4) 'noon'.

Every figure is read with `#Name`. None is inlined.

### 7.2 Rules / requirements (the derived arithmetic)

**END BEFORE RELIEF predicates**

- `dora_incident_report_deadlines_initial_end_before_relief(AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, EndBeforeRelief)`:
  - FOUR = classification + `#initial_notification_classification_hours`;
  - DayLimit = awareness + `#initial_notification_awareness_hours`;
  - clause A: classification `moment_later` than DayLimit gives FOUR (Art 5(2));
  - clause B: classification `moment_not_later` than DayLimit gives `earlier_end(FOUR, DayLimit)` (Art 5(1)(a); Q2).
- `dora_incident_report_deadlines_intermediate_end_before_relief(Date, Hour, Minute, EndBeforeRelief)`: `add_hours` with `#intermediate_report_hours`.
- `dora_incident_report_deadlines_final_end_before_relief(date(Y, M, D), period_end(date(NextYear, NextMonth, EndDay), 24, 0))`:
  - month step, two disjoint clauses:
    - `M < 12` gives (Y, M+1);
    - `M =:= 12` gives (Y+1, 1);
  - clamp to the month end, two disjoint clauses:
    - `D =< LastDay` gives D;
    - `D > LastDay` gives LastDay.
  
  LastDay comes from `month_last_day/3` in range; January of year 10000 is 31.

**Relief routes for the initial and intermediate report**

`dora_incident_report_deadlines_relief_period_end(Profile, EndBeforeRelief, Result)` has one clause per route (R1)-(R7). The guards are mutually exclusive. Write X for `entity_excluded_from_weekend_relief`, C for `competent_authority_decision_notified`, B for `bank_holidays`, and 'D working' for B present and `working_day(D, B)`:

| Route | Guard | Result |
|---|---|---|
| R1 | X = true | `ends(END0)` |
| R2 | X absent or false; C = true | `ends(END0)` |
| R3 | X, C each absent or false; D working | `ends(END0)` |
| R4 | X absent; C absent or false; not D working (B absent, or D nonworking) | `indeterminate([entity_excluded_from_weekend_relief])` |
| R5 | X false; C absent; not D working | `indeterminate([competent_authority_decision_notified])` |
| R6 | X false; C false; B absent | `indeterminate([bank_holidays])` |
| R7 | X false; C false; B present; D nonworking | `ends(period_end(NEXT, #relief_noon_hour, #relief_noon_minute))` |

**Deadline routes for the initial and intermediate report**

`dora_incident_report_deadlines_relief_deadline_met(Profile, EndBeforeRelief, SubmissionDate, SubmissionHour, SubmissionMinute, Result)` has routes (S1)-(S9). Abbreviations: S1 is `moment_not_later(submission, END0)`; L is its complement (`moment_later`); NOON = noon of NEXT; FIRSTNOON = noon of the first weekday after D.

| Route | Guard | Result |
|---|---|---|
| S1 | submission not later than END0 | `met` |
| S2 | L; X true | `not_met` |
| S3 | L; X not true; C true | `not_met` |
| S4 | L; X, C not true; D working | `not_met` |
| S5 | L; X, C not true; B present; D nonworking; later than NOON | `not_met` |
| S6 | L; X absent; C not true; not (S4/S5 bank condition) | `indeterminate([entity_excluded_from_weekend_relief])` |
| S7 | L; X false; C absent; same bank condition | `indeterminate([competent_authority_decision_notified])` |
| S8a | L; X, C false; B absent; D weekend; not later than FIRSTNOON | `met` |
| S8b | L; X, C false; B absent; (D weekday, or later than FIRSTNOON) | `indeterminate([bank_holidays])` |
| S9 | L; X, C false; B present; D nonworking; not later than NOON | `met` |

**Routes for the final report** (`final_relief_period_end/3` and `final_relief_deadline_met/6`; only B is read)

Period end:

| Route | Guard | Result |
|---|---|---|
| F1 | B present; D working | `ends(END0)` |
| F2 | B absent | `indeterminate([bank_holidays])` |
| F3 | B present; D nonworking | `ends(period_end(NEXT, 12, 0))` |

Deadline met:

| Route | Guard | Result |
|---|---|---|
| G1 | submission not later than END0 | `met` |
| G2 | L; D working | `not_met` |
| G3a | L; B present; D nonworking; not later than NOON | `met` |
| G3b | L; B present; D nonworking; later than NOON | `not_met` |
| G4a | L; B absent; D weekend; not later than FIRSTNOON | `met` |
| G4b | L; B absent; otherwise | `indeterminate([bank_holidays])` |

**Per-query determination predicates**

The six `…_determination(…, Result, Citations)` predicates:

- step (0): `input_problems(P)` with `[]` when `P \== []`;
- otherwise: the END0 rule, then the relief route, with the query's fixed CITATIONS in the clause head.

`queries.clausal` exports them under the contract names in §4.

### 7.3 Verdict atoms of this slice

`met`, `not_met`, `ends/1`, `period_end/3`, `indeterminate/1`, `input_problems/1`.

### 7.4 Predicates shared with the kernel

The slice SHARES nothing with another slice; it is the only one. It consumes the kernel floor of §6. Nothing statutory lives in the kernel.

### 7.5 Per-rule tests

These tests live in the slice tests and also serve as fixtures. Weekdays: 3 Mar 2025 is a Monday, 7 Mar 2025 a Friday, 8 Mar 2025 a Saturday, 15 Apr 2025 a Tuesday, 28 Feb 2025 a Friday and 29 Feb 2028 a Tuesday. Abbreviations below: 'excl' is `entity_excluded_from_weekend_relief`, 'decision' is `competent_authority_decision_notified`, 'bank' is `bank_holidays`.

**Initial notification, period end**

- Awareness 3 Mar 2025 10:00, classification 3 Mar 12:30: `period_end(date(2025, 3, 3), 16, 30)`. With bank `[]`, this gives `ends` whatever the fact keys are (R3).
- Classification exactly at +24h (4 Mar 10:00): `period_end(date(2025, 3, 4), 10, 0)`, the classification moment (Q2).
- Classification 5 Mar 09:00, later than DayLimit: `period_end(date(2025, 3, 5), 13, 0)` (Art 5(2)).
- Classification 7 Mar 2025 20:00: `period_end(date(2025, 3, 7), 24, 0)`, a Friday, so there is no relief (Q5).
- Classification 7 Mar 2025 20:01: END0 `period_end(date(2025, 3, 8), 0, 1)`, a Saturday.
  - Both fact keys false and bank `[]`: `ends(period_end(date(2025, 3, 10), 12, 0))`.
  - excl true: `ends(END0)`.
  - excl absent: `indeterminate([entity_excluded_from_weekend_relief])`.
  - Both fact keys false and bank absent: `indeterminate([bank_holidays])`.

**Initial notification, deadline met**

- END0 4 Mar 10:00: a submission at 10:00 is `met`; at 10:01 with bank `[]` it is `not_met` (rounding: 24h 1min counts as 25).
- Saturday END0 with both fact keys false and bank absent:
  - submission Mon 10 Mar 11:59: `met` (S8a);
  - submission 12:01: `indeterminate([bank_holidays])`.
- Submission at 00:00 of the day after an END of 24:00: `met`.

**Intermediate report**

- Initial notification Wed 5 Mar 2025 14:00: END0 `period_end(date(2025, 3, 8), 14, 0)`.
  - Both fact keys false and bank `[]`: `ends(period_end(date(2025, 3, 10), 12, 0))`.
  - decision true: `ends(END0)`.

**Final report**

- 31 Jan 2025: `period_end(date(2025, 2, 28), 24, 0)`.
- 31 Jan 2028: `period_end(date(2028, 2, 29), 24, 0)`.
- 15 Mar 2025 with bank `[]`: `ends(period_end(date(2025, 4, 15), 24, 0))`.
- 15 Mar 2025 with bank `[date(2025, 4, 15)]`: `ends(period_end(date(2025, 4, 16), 12, 0))`.
- Fact keys present or absent never change a final answer.

**Year range**

- Awareness and classification 31 Dec 9999 23:00: END0 `period_end(date(10000, 1, 1), 3, 0)`, a Saturday.
  - Both fact keys false and bank `[]`: `ends(period_end(date(10000, 1, 3), 12, 0))`.
- 24h end from awareness 31 Dec 9999 23:00: `period_end(date(10000, 1, 1), 23, 0)` (Q13).

**Input check**

- `[attribute(bank_holidays, [date(2025, 2, 29)])]`: `[wrong_type(bank_holidays)]`.
- A duplicated fact key with equal values: `[duplicate_key(K)]` only.
- `[attribute(X, 1), attribute(Y, 2), attribute(X, 3)]` with X, Y unbound: `[unknown_key(X), unknown_key(Y)]`.
- `[foo]`: `[wrong_type(profile)]`.
- A query with hour 24 and minute 60: `input_problems([wrong_type(awareness_hour), wrong_type(awareness_minute)])`, CITATIONS `[]`.
- `[wrong_type(profile)]` is followed by the argument problems.

**Counting**

Every test of a query collects all solutions with findall and asserts `length(_, 1)`.

### 7.6 Checklist of this slice

The checklist items are `end_before_relief` and `weekend_relief`, and, for the deadline queries, `submission_not_later`. Each is an `item(Id, Status, cite(Key))` with formalize_lib statuses. Unknown items carry `unknown([Key])` for the one key the route names.

## 8. Other files

- `citations.clausal`: the seven `citation(Key, Instrument, Unit, PinFolder)` facts of §3. Unit ids are the pinned unit ids, and the pin folder is `eu/dora_incident_report_deadlines/sources/`.
- `parameters.clausal`: `input_contract` and the key order of §2 (types `boolean`, `holiday_list`, `date`, `non_negative_integer` plus the added bounds). It holds no statutory figure; those live in the slice.
- `queries.clausal`: the six contract queries and the input check of §4.
- `fixtures.clausal`: the cases of §7.5.
- Package facade: `decide_…/2`, `…_status/2`, `…_checklist/2`, `…_what_if/4`, fixtures re-export.
- Manifest v2 `root_exports` order, after the queries:
  1. the six queries;
  2. the input check;
  3. the facade predicates;
  4. the result constructors `ends/1`, `period_end/3`, `indeterminate/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

**Seven test modes:** load, unit (per rule, §7.5), fixtures, input-check, determinism / counting (exactly one solution), properties (validate_props: totality, determinism, citation completeness, missing-key coverage), and boundary (the midnight / 24:00 cases, month-end clamps, year 10000, rounding at +N h 0 min versus +N h 1 min).
