# SIGNATURE — eu/dora_incident_report_deadlines

This is the authoring plan for phases P2 onward. File names, module names and the package layout are unchanged:

`kernel -> citations -> parameters -> dora_incident_report_deadlines -> queries -> fixtures -> package facade`

The public surface has 15 contract queries (14 names; `notification_period_end_other_reading` has arities 10 and 7). It also has the profile check `dora_incident_report_deadlines_input_problems/2` and the scaffold facade:

- `decide_dora_incident_report_deadlines(PROFILE, dora_incident_report_deadlines_verdict(STATUS, CITATIONS))`
- `dora_incident_report_deadlines_status(PROFILE, STATUS)`
- `dora_incident_report_deadlines_checklist(PROFILE, CHECKLIST)`
- `dora_incident_report_deadlines_what_if(PROFILE, KEY, VALUE, STATUS)`
- fixtures

The contract query names are kept verbatim from THE CALLED CONTRACT (non-negotiable), so they carry no prefix. Every internal helper carries the prefix `dora_incident_report_deadlines_`.

**Totality and determinism.** Every call of every public predicate yields EXACTLY ONE solution, for every term, and never raises. Tests assert this with `findall(..., Goal, Answers), length(Answers, 1)`.

**Statutory figures** are declared once with `:- constant_value(...)` inside the determination slice and read with `#Name`. Nothing is imported or re-declared elsewhere.

## Verdict STATUS atoms (replacing `satisfied` / `not_satisfied`)

### Contract queries (the determination slice)

Final answers:

- `ends(period_end(DATE, HOUR, MINUTE))`: from the period-end, other-reading and delay-notice period-end queries.
- `met` and `not_met`: from the six deadline queries.
- `duties([inform_competent_authority_of_inability, explain_reasons_for_delay])`: from `delay_notice_duty_content/3`.
- `drafters_reading(start_of_hour)`: the READING output of both `notification_period_end_other_reading` queries, on every call.

Status compounds (CITATIONS `[]`):

- `indeterminate([KEY])`: exactly one bare key atom. The bare atom `indeterminate` is NEVER written.
- `input_problems(PROBLEMS)`, where PROBLEMS holds items of these forms:
  - `duplicate_key(KEY)`
  - `wrong_type(KEY)`
  - `unknown_key(KEY)`
  - in the six deadline queries only, at most one trailing `contradictory_inputs([StartArgument, MomentArgument])`.

Result constructors are exported, never queried: `ends/1`, `period_end/3`, `drafters_reading/1`, `duties/1`, `indeterminate/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `contradictory_inputs/1`. The atoms `true` and `false` are never pinned in `verdict_vocabulary` or `root_exports`.

### Facade status (profile-only; the scope of Art 5(4) under Art 5(5) and 5(6))

- `weekend_relief_for_every_report`: both fact keys present and `false`.
- `weekend_relief_for_final_report_only`: either fact key present and `true`. This is settled before an absent key is named.
- `indeterminate([KEY])`: the first absent fact key, in key order, when neither key is `true`.
- `input_problems(PROBLEMS)`: profile problems.

Facade citations are `[cite(eu_reg_2025_301_art_5_4)]` for a final status and `[]` for a status compound. Art 5(5) and 5(6) have no key in `citation_vocabulary` that THE LIMBS use, and no citation atom is invented. If `_lexicon/citations.yaml` already holds canonical keys for Art 5(5) and 5(6), phase 2 adds them to the facade citations only.

## Profile keys (in this order: `root_exports` and `input_contract`)

1. `entity_excluded_from_weekend_relief`
   - Type: fact, `boolean` (the atoms `true` / `false`).
   - Meaning: `true` when the entity is one of those listed in Art 5(5) (credit institution, CCP, trading venue operator, NIS2 essential or important entity).
2. `competent_authority_decision_notified`
   - Type: fact, `boolean`.
   - Meaning: `true` when an Art 5(6) decision was notified to the entity and the incident was reported after the date of that notification.
3. `bank_holidays`
   - Type: `holiday_list` = `list(date)`.
   - Value: a proper list of ground `date(Year, Month, Day)` terms of real days in years 1 to 9999. `[]` is allowed. Order and repeats are not read.

There is no judgement key, no attested wrapper (RULINGS ruling 2 is not used), no numeric key and no money.

## Argument names (the names used in `wrong_type(...)` and `contradictory_inputs(...)`)

- Date arguments (built-in `date`):
  - `awareness_date`
  - `classification_date`
  - `initial_notification_date`
  - `intermediate_report_date`
  - `latest_intermediate_report_date`
  - `final_report_date`
  - `delay_notice_date`
- Hour arguments (`non_negative_integer`, plus the ADDED check that each is at most 23):
  - `awareness_hour`
  - `classification_hour`
  - `initial_notification_hour`
  - `intermediate_report_hour`
  - `final_report_hour`
  - `delay_notice_hour`
- Minute arguments (`non_negative_integer`, plus the ADDED check that each is at most 59):
  - `awareness_minute`
  - `classification_minute`
  - `initial_notification_minute`
  - `intermediate_report_minute`
  - `final_report_minute`
  - `delay_notice_minute`
- `argument_constraints` (top level, DATE half of reading (17) only): each start date is not later than its submission or notice date.

## Citation-key atoms (canonical lexicon scheme, `citation_vocabulary`; never shortened)

- `eu_reg_2025_301_art_5_1_a`: Delegated Regulation 2025/301 Art 5(1)(a), initial notification.
- `eu_reg_2025_301_art_5_1_b`: Art 5(1)(b), intermediate report.
- `eu_reg_2025_301_art_5_1_c`: Art 5(1)(c), final report.
- `eu_reg_2025_301_art_5_2`: Art 5(2), late classification.
- `eu_reg_2025_301_art_5_3`: Art 5(3), notice of a delay.
- `eu_reg_2025_301_art_5_4`: Art 5(4), weekend and bank holiday relief.
- `eu_reg_1971_1182_art_3_1`: Regulation 1182/71 Art 3(1), the day of the event not counted.
- `eu_reg_1971_1182_art_3_2_c`: Regulation 1182/71 Art 3(2)(c), end of a period in months.

Citations are written as `cite(KEY)`. Each list is set-like: each key appears once, and the order is not scored.

## Public predicates (one line each)

### Contract queries

- `initial_notification_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Result, Citations)`: the END of the initial notification. Cites 5_1_a, 5_2, 5_4.
- `initial_notification_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations)`: met or not_met for the initial notification. Cites 5_1_a, 5_2, 5_4.
- `intermediate_report_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations)`: the END of the intermediate report, 72 hours after the initial notification. Cites 5_1_b, 5_4.
- `intermediate_report_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, IntermediateReportDate, IntermediateReportHour, IntermediateReportMinute, Result, Citations)`: met or not_met for the intermediate report. Cites 5_1_b, 5_4.
- `final_report_period_end(Profile, LatestIntermediateReportDate, Result, Citations)`: the END of the final report, one month later. Cites 5_1_c, 1182 3_1, 1182 3_2_c, 5_4.
- `final_report_deadline_met(Profile, LatestIntermediateReportDate, FinalReportDate, FinalReportHour, FinalReportMinute, Result, Citations)`: met or not_met for the final report. Same citations as `final_report_period_end`.
- `notification_period_end_other_reading(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Reading, Result, Citations)`: the start_of_hour second END of the initial notification. Same citations as `initial_notification_period_end`.
- `notification_period_end_other_reading(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Reading, Result, Citations)`: the start_of_hour second END of the intermediate report. Same citations as `intermediate_report_period_end`.
- `initial_notification_delay_notice_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Result, Citations)`: the END for the notice of a delay = the initial notification END. Cites 5_1_a, 5_2, 5_4, 5_3.
- `initial_notification_delay_notice_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, DelayNoticeDate, DelayNoticeHour, DelayNoticeMinute, Result, Citations)`: whether the notice was given no later than that END. Cites 5_1_a, 5_2, 5_4, 5_3.
- `intermediate_report_delay_notice_period_end(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, Result, Citations)`: the END for the notice of a delay = the intermediate report END. Cites 5_1_b, 5_4, 5_3.
- `intermediate_report_delay_notice_deadline_met(Profile, InitialNotificationDate, InitialNotificationHour, InitialNotificationMinute, DelayNoticeDate, DelayNoticeHour, DelayNoticeMinute, Result, Citations)`: whether that notice was in time. Cites 5_1_b, 5_4, 5_3.
- `final_report_delay_notice_period_end(Profile, LatestIntermediateReportDate, Result, Citations)`: the END for the notice of a delay = the final report END. Cites 5_1_c, 1182 3_1, 1182 3_2_c, 5_4, 5_3.
- `final_report_delay_notice_deadline_met(Profile, LatestIntermediateReportDate, DelayNoticeDate, DelayNoticeHour, DelayNoticeMinute, Result, Citations)`: whether that notice was in time. Same citations as `final_report_delay_notice_period_end`.
- `delay_notice_duty_content(Profile, Result, Citations)`: `duties([inform_competent_authority_of_inability, explain_reasons_for_delay])`, ordered and scored. Cites 5_3. Never gives `indeterminate`.
- `dora_incident_report_deadlines_input_problems(Profile, Problems)`: the profile-only input check. It never fails and never gives `contradictory_inputs`.

### Facade (package facade, kernel input check, formalize_lib)

- `decide_dora_incident_report_deadlines(Profile, dora_incident_report_deadlines_verdict(Status, Citations))`: the facade verdict on the scope of Art 5(4). Cites 5_4.
- `dora_incident_report_deadlines_status(Profile, Status)`: the Status of the facade verdict.
- `dora_incident_report_deadlines_checklist(Profile, Checklist)`: obligation surfacing (query type #14). The checklist is produced by `eval_requirements/4` over the requirement predicate `dora_incident_report_deadlines_requirement(RequirementId, Profile, Status, Citation)`, with two requirements:
  - `entity_not_excluded_from_weekend_relief`: `check_false/4` on `entity_excluded_from_weekend_relief`.
  - `no_competent_authority_decision_notified`: `check_false/4` on `competent_authority_decision_notified`.
  Both requirements cite `eu_reg_2025_301_art_5_4`. A profile with problems gives `input_problems(PROBLEMS)` in place of the checklist.
- `dora_incident_report_deadlines_what_if(Profile, Key, Value, Status)`: the facade status after overriding Key with Value. It uses `what_if/5` with the closure `dora_incident_report_deadlines_status`. If `what_if/5` turns out not to accept attribute lists, it uses `profile_set/3` and then the status instead.
- `dora_incident_report_deadlines_fixture(FixtureName, Profile)`: the named profiles of the fixtures layer.

The facade status is derived from the checklist with three disjoint clauses:

- `has_unmet` gives `weekend_relief_for_final_report_only`.
- No unmet and no unknown gives `weekend_relief_for_every_report`.
- No unmet but some unknown gives `indeterminate([FirstMissingKey])`, the first key in profile key order.

### Mapping to the required query types

- #13 compliance_check: the six `*_deadline_met` predicates (is a submission or notice at this moment in time?).
- #14 obligation_surfacing: `delay_notice_duty_content/3` and `dora_incident_report_deadlines_checklist/2`.
- #15 deadline: the six `*_period_end` predicates and both `notification_period_end_other_reading` queries. The consequence of missing a deadline is surfaced as `not_met`, together with the Art 5(3) notice duty.

## Planned reuse (manifest `uses:`)

- `formalize_lib`: `profile_get/3`, `profile_lacks/2`, `profile_has/2`, `profile_set/3`, `check_false/4`, `eval_requirements/4`, `has_unmet/1`, `has_unknown/1`, `memberd/2`, `not_member/2`, `int_min/3` (not used for ENDs; ENDs use the kernel comparison).
- `library(datetime)`, the native datetime idiom: `datetime/7`, `date_of/2`, `timedelta/3`, `date_add/3`, `weekday/2`, `date_string_iso/2`, `ordinal/2`. These are all wrapped by the kernel calendar bridge.
- `kit/deadline_lib`: `month_last_day/3`, for the clamp of the one month and for date validity. `deadline_months_after/3` is deliberately NOT used: it counts to the last day of the month (Australian rule), not the same day of the next month.
- `kit/query_combinators`: `what_if/5`, for the facade what-if.
- `validate_props`: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`. These are used in tests only.
- Not used, and why:
  - `kit/compliance_lib`: its modality lattice does not fit a crisp temporal comparison. Compliance is the deadline test.
  - `kit/rolling_window`: not applicable.
  - `currency_vocab`, `vat_category`, `country`: no money and no country key. The Member State is implicit in the caller's `bank_holidays`.

## kernel.clausal — the shared floor

The kernel holds only what both the determination slice and the facade or queries need. It holds no statutory figure.

### Input check

`dora_incident_report_deadlines_input_problems(Profile, Problems)`:

- A profile that is unbound, a partial list, holds an unbound element, or holds a non-`attribute/2` element gives `[wrong_type(profile)]`.
- For each contract key, in key order: `duplicate_key(Key)` when the key repeats (by `==`, values never read); otherwise `wrong_type(Key)` when its value is outside its type.
- Then `unknown_key(Key)` for each distinct non-contract key, in the order of first occurrence. Identity is by `==`, so distinct variables are distinct keys. The value of an unknown key is never checked.
- The check never binds anything in the profile.

### Argument type checks

- `dora_incident_report_deadlines_date_problem(ArgumentName, Term, Problems)`: `[]` or `[wrong_type(ArgumentName)]`. A date must be ground, `date/3`, have integer fields, have Year from 1 to 9999 and Month from 1 to 12, and have Day from 1 to the month's last day (`month_last_day/3`).
- `dora_incident_report_deadlines_hour_problem(ArgumentName, Term, Problems)`: integer from 0 to 23.
- `dora_incident_report_deadlines_minute_problem(ArgumentName, Term, Problems)`: integer from 0 to 59.
- `dora_incident_report_deadlines_argument_problems(Checks, Problems)`: concatenates the problems in argument order.

### Calendar bridge (native datetime)

- `dora_incident_report_deadlines_add_days(date(Year, Month, Day), Days, date(NewYear, NewMonth, NewDay))`: uses `date_add/3` with `timedelta(Days, 0, Delta)`. A year above 9999 is first shifted down by 400 years and shifted back afterwards (146097 days = 20871 weeks).
- `dora_incident_report_deadlines_weekday(Date, WeekdayNumber)`: uses `weekday/2`, with the same 400-year shift. Anchor test: 1 January 2001 is a Monday.
- `dora_incident_report_deadlines_day_kind(Date, Holidays, Kind)`: `Kind` is `weekend`, `bank_holiday` or `working`. The three clauses are mutually exclusive, use `memberd/2` and `not_member/2`, and give one solution even for a weekend day that is also listed, or a holiday listed twice.
- `dora_incident_report_deadlines_next_working_day(Date, Holidays, NextDate)`: recursion on `day_kind/3` over two disjoint clauses. It terminates because the holiday list is finite.
- `dora_incident_report_deadlines_first_weekday(Date, NextDate)`: the first day after Date that is not a Saturday or a Sunday.

### Moment arithmetic

These are shared by the slice's three report families and by the two other-reading queries.

- `dora_incident_report_deadlines_date_key(Date, Key)`: `Year*372 + Month*31 + Day`. All date ordering goes through this key; no `@<` on compound terms.
- `dora_incident_report_deadlines_add_hours(Date, Hour, Minute, Hours, period_end(EndDate, EndHour, EndMinute))`: the formula of reading (6), with constants `#minutes_per_hour` and `#minutes_per_day`.
- `dora_incident_report_deadlines_not_later_than(Date, Hour, Minute, period_end(EndDate, EndHour, EndMinute))` and `dora_incident_report_deadlines_later_than/4`. These are disjoint. The second clause of not-later-than covers 24:00 = 00:00 of the next day.
- `dora_incident_report_deadlines_earlier_end(EndOne, EndTwo, Earlier)`: two disjoint clauses, with ties going to the first.
- `dora_incident_report_deadlines_moment_before(StartMoment, Moment, Field)`: Field is `date`, `hour` or `minute`, giving the first field that differs. The predicate fails when Moment is not before StartMoment.

Calendar constants live in the kernel and are not statutory: `:- constant_value(minutes_per_hour, 60).` and `:- constant_value(minutes_per_day, 1440).`

## Slice: dora_incident_report_deadlines.clausal

This is the single self-contained determination: the time limits of the three reports, with Art 5(3) to (6).

### Statutory VALUE facts owned by this slice (`constant_value`, read with `#Name`)

- `initial_notification_classification_limit_hours` = 4 (Art 5(1)(a), Art 5(2)).
- `initial_notification_awareness_limit_hours` = 24 (Art 5(1)(a), Art 5(2)).
- `intermediate_report_limit_hours` = 72 (Art 5(1)(b)).
- `final_report_period_months` = 1 (Art 5(1)(c)).
- `weekend_relief_end_hour` = 12 and `weekend_relief_end_minute` = 0 (Art 5(4), noon).
- The duty list `delay_notice_duty(1, inform_competent_authority_of_inability)` and `delay_notice_duty(2, explain_reasons_for_delay)` (Art 5(3)), collected in index order.
- The citation lists per query family, as fact rows `dora_incident_report_deadlines_family_citations(Family, Citations)` with these families:
  - `initial_notification`
  - `intermediate_report`
  - `final_report`
  - `initial_notification_delay_notice`
  - `intermediate_report_delay_notice`
  - `final_report_delay_notice`
  - `delay_notice_duty`

### Derived arithmetic

- **Initial notification END0.**
  - FOUR = `add_hours(Classification, #initial_notification_classification_limit_hours)`.
  - DAY_LIMIT = `add_hours(Awareness, #initial_notification_awareness_limit_hours)`.
  - Two disjoint clauses: classification later than DAY_LIMIT gives FOUR; otherwise `earlier_end(FOUR, DAY_LIMIT)`.
- **Intermediate report END0.** `add_hours(InitialNotification, #intermediate_report_limit_hours)`.
- **Final report END0.**
  - The next month is computed with two disjoint clauses (Month < 12, or Month = 12 giving January of Year + 1).
  - The day is clamped with `month_last_day/3` and `int_min/3`.
  - The result is `period_end(date(Year2, Month2, Day2), 24, 0)`.
- **Other reading.**
  - FOUR_S and DAY_LIMIT_S use the moment with Minute 0.
  - The Art 5(2) test uses the exact DAY_LIMIT.
  - D stays the date of the own END0.

### Rules / requirements (steps of THE LIMBS; each a family of mutually exclusive clauses; verdict constants folded into heads, C17)

- **Step 0: input problems.** Profile problems come first, then argument problems in argument order. In the six deadline queries, when no argument is at fault, one `contradictory_inputs` item is added from `moment_before/3`:
  - initial notification and its notice: awareness first, then classification;
  - intermediate report and its notice: the initial notification moment;
  - final report and its notice: dates only, against `latest_intermediate_report_date`.
  Non-empty problems give `input_problems(Problems)` with `[]`.
- **Relief for period ENDs, R1 to R7** (initial notification, intermediate report, both other readings, both delay-notice period ENDs):
  - R1: `entity_excluded_from_weekend_relief` true gives END0.
  - R2: `competent_authority_decision_notified` true gives END0.
  - R3: `bank_holidays` present and D working gives END0.
  - R4 to R6: an absent key gives `indeterminate` naming it, in key order.
  - R7: otherwise `period_end(NextWorkingDay, 12, 0)`.
  - The guards repeat the negations of the earlier steps. For example, R3 requires each fact key to be absent or `false`.
- **Deadline tests, S1 to S9** (initial notification, intermediate report and their notices):
  - S1: a moment not later than END0 is `met`.
  - S2 / S3: a true fact key gives `not_met`.
  - S4: D working on the given list gives `not_met`.
  - S5: later than noon of the next working day on the given list gives `not_met`.
  - S6 / S7: an absent fact key gives `indeterminate`.
  - S8: `bank_holidays` absent gives `met` if D is a weekend day and the moment is not later than noon of the first weekday; otherwise `indeterminate([bank_holidays])`.
  - S9: otherwise `met`.
- **Final report, F1 to F3 and G1 to G4.** The fact keys are never read.
  - F1: D working gives END0.
  - F2: absent holidays give `indeterminate([bank_holidays])`.
  - F3: otherwise noon of the next working day.
  - G1: not later than END0 gives `met`.
  - G2: D working gives `not_met`.
  - G3: compare with noon of the next working day.
  - G4: absent holidays, a weekend D and the first-weekday-noon test give `met`; otherwise `indeterminate`.
- **Delay notices.** These are the same step families, called with the notice moment, plus the family citation list containing 5_3. No END is computed again.
- **Duty content.** Profile problems give `input_problems`. Otherwise the result is `duties([...])` with `[cite(eu_reg_2025_301_art_5_3)]`.

### Verdict atoms of this slice

`ends/1` with `period_end/3`, `met`, `not_met`, `duties/1`, `drafters_reading(start_of_hour)`, `indeterminate/1`, `input_problems/1`, and the problem terms `duplicate_key/1`, `wrong_type/1`, `unknown_key/1`, `contradictory_inputs/1`.

### Predicates this slice SHARES (and therefore draws from kernel.clausal)

Only those listed under the kernel:

- the input check;
- argument type checks;
- the calendar bridge;
- moment arithmetic.

Nothing else is shared.

### Per-rule tests (in this slice; seven test modes)

- **Unit.** All dates below are in 2025 unless stated.
  - Awareness 1 Dec 09:00, classification 1 Dec 20:30: `ends(period_end(date(2025,12,2),0,30))` (Tuesday). The other reading gives `period_end(date(2025,12,1),24,0)`.
  - Classification at exactly 24 hours (2 Dec 09:00): END = 2 Dec 09:00.
  - Classification 3 Dec 10:15, beyond 24 hours (Art 5(2)): END = 3 Dec 14:15.
  - Awareness Friday 5 Dec 00:00: `period_end(date(2025,12,5),24,0)`. No relief (Q5).
  - Initial notification 1 Dec 10:30: intermediate END = 4 Dec 10:30. The other reading gives 4 Dec 10:00.
  - Initial notification Wednesday 3 Dec 14:00: END0 = Saturday 6 Dec. The result is Monday 8 Dec 12:00 with `[]`, or Tuesday 9 Dec 12:00 with `[date(2025,12,8)]`.
  - Final report: 31 Jan 2025 gives 28 Feb 2025 24:00; 31 Jan 2028 gives 29 Feb 2028 24:00; 15 Mar 2025 gives 15 Apr 2025 24:00.
  - Awareness 31 Dec 9999 23:00: `period_end(date(10000,1,1),23,0)`.
- **Boundary.**
  - 14:00 vs 14:01 against a 14:00 END: `met` / `not_met`.
  - Rounding up: 23h50 is within, 24h01 is not.
  - 24:00 vs next-day 00:00 is `met`.
  - Noon vs 12:01 on the next working day.
  - A same-minute start is not contradictory, and a minute earlier is.
- **Missing key.** Each R, S, F and G step that names a key is tested, including the S8 / G4 weekend shortcut.
- **Input problems.** Each argument fault, in order. Profile shapes: duplicates, unknown variables, a partial list, `date(2025,2,29)` in `bank_holidays`, hour 24, minute 60, 5.0. Contradictory-input items for date, hour and minute, after profile problems.
- **Determinism / totality.** `findall` with length 1 for every predicate, including a duplicated holiday and a weekend holiday. Uses `prop_determinism`.
- **Relation.** The other reading equals the own END rounded down, and a status compound is unchanged.
- **Citations.** Each final answer carries its family list, and every status compound has `[]`. Uses `prop_citation_complete`.

Every negative test (`fail`) is paired with a positive test over the same case.

## Other layer files (kept, content only)

- **citations.clausal**: one fact per citation key above. Each fact holds the instrument, the article, the unit id and the pinned verbatim excerpt.
- **parameters.clausal**: holds no statutory figure; the figures live in the slice. It re-exports the slice constants for inspection only.
- **queries.clausal**: re-exports the 15 contract queries and the input check from the slice and the kernel. It defines the facade's `dora_incident_report_deadlines_checklist/2`, `dora_incident_report_deadlines_status/2` and `dora_incident_report_deadlines_what_if/4`.
- **fixtures.clausal**: `dora_incident_report_deadlines_fixture/2` with the named profiles below.
  - `ordinary_entity_no_holidays`: both fact keys `false`, `[]`.
  - `ordinary_entity_italy_december`: both `false`, `[date(2025,12,8), date(2025,12,25), date(2025,12,26)]`.
  - `credit_institution`: excluded `true`, decision `false`, `[]`.
  - `systemic_entity_with_decision`: excluded `false`, decision `true`, `[]`.
  - `profile_missing_everything`: `[]`.
  - `profile_with_problems`: a duplicate key plus an unknown key.
- **package facade**: `decide_dora_incident_report_deadlines/2` gives `dora_incident_report_deadlines_verdict(Status, Citations)` from the status and checklist, with the four facade status forms above.
