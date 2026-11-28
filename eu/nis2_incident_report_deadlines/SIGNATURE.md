# SIGNATURE — eu/nis2_incident_report_deadlines

## Public query surface (summary)

The contract predicates are:

- `report_period_end/6` (query type #15, deadline);
- `report_deadline_met/8`;
- `nis2_incident_report_deadlines_input_problems/2`.

These two contract names are fixed by THE CALLED CONTRACT, so they carry no domain prefix:

- `report_period_end`
- `report_deadline_met`

All internal predicates carry the prefix `nis2_incident_report_deadlines_`.

The scaffold facade names are kept and delegate to the contract predicates over a request term. The facade adds no rule.

**Totality:** every query yields exactly ONE solution for every input, unbound inputs included. Disjoint clause guards give this; there is no `!`, `->`, `*->` or `once/1`.

**Determinism:** clauses are mutually exclusive by guards on the step, the presence or value of the key, and integer comparisons.

## Verdict STATUS atoms (replacing `satisfied` / `not_satisfied`)

| Status | Used by | Meaning |
|---|---|---|
| `met` | `report_deadline_met/8` | Final. The submission is within the END. |
| `not_met` | `report_deadline_met/8` | Final. The submission is after the END. |
| `ends(period_end(date(Year, Month, Day), Hour))` | `report_period_end/6` | Final. `Hour` is 0 to 23 for an hour limit and 24 for a month limit. |
| `indeterminate([Key])` | both | Exactly one missing key. The bare atom `indeterminate` is never written. |
| `input_problems(Problems)` | both | Comes first, ahead of every other answer. |

- Problem terms: `wrong_type/1`, `unknown_key/1`, `duplicate_key/1`.
- Result constructors exported (never called as queries): `ends/1`, `period_end/2`, `indeterminate/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.
- `needs_legal_review` is never produced.
- STEP atoms: `early_warning`, `incident_notification`, `final_report`, `progress_report`, `final_report_after_handling`.

## Profile keys

The profile is `[attribute(Key, Value), ...]`, read only with `formalize_lib:profile_get/3`. Keys in order:

1. `trust_service_provider_incident_affects_trust_services`: crisp, `true` or `false` (Art 23(4), last sentence).
2. `public_holidays`: a proper list of `date(Year, Month, Day)` terms, each a real calendar day with Year from 1 to 9999. The list may be empty. Its order and any repeats are not read (Reg 1182/71 Art 2(1)).

Both keys are optional. An absent key is never an input problem.

Arguments, which are not profile keys:

- `Step`;
- `AnchorDate` and `ActionDate`, each `date(Year, Month, Day)`;
- `AnchorHour` and `ActionHour`, each an integer from 0 to 23. The contract types them `non_negative_integer`; the bound of 23 is an ADDED check.

## Citation-key atoms (canonical lexicon; never shortened)

- `eu_dir_2022_2555_art_23_4`
- `eu_dir_2022_2555_art_23_4_a`
- `eu_dir_2022_2555_art_23_4_b`
- `eu_dir_2022_2555_art_23_4_d`
- `eu_dir_2022_2555_art_23_4_e`
- `eu_reg_1971_1182_art_2_1`
- `eu_reg_1971_1182_art_2_2`
- `eu_reg_1971_1182_art_3_1`
- `eu_reg_1971_1182_art_3_2`
- `eu_reg_1971_1182_art_3_2_c`
- `eu_reg_1971_1182_art_3_3`
- `eu_reg_1971_1182_art_3_4`
- `eu_reg_1971_1182_art_3_5`

Each is emitted as `cite(Key)`. `citations.clausal` holds them as `citation_vocabulary` facts with their unit ids.

### The month citations

These are the citation sets for the three one-month steps.

| Step | Citations |
|---|---|
| `final_report` | `art_23_4_d`, plus the eight Reg 1182/71 atoms (2_1, 2_2, 3_1, 3_2, 3_2_c, 3_3, 3_4, 3_5) |
| `progress_report` | `art_23_4_d`, `art_23_4_e`, plus the same eight |
| `final_report_after_handling` | `art_23_4_e`, plus the same eight |

Each step-to-citation mapping is held as a fact.

## Public predicates (one line each)

- `report_period_end(Profile, Step, AnchorDate, AnchorHour, Result, Citations)`: the END of the step's period, under limbs E0 to E3. Cites Art 23(4)(a), (b), the last sentence, (d) and (e), and Reg 1182/71 Arts 2 and 3.
- `report_deadline_met(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour, Result, Citations)`: met or not_met, under limbs D0 to D3, with the same citations.
- `nis2_incident_report_deadlines_input_problems(Profile, Problems)`: THE INPUT CHECK. It returns a bare ordered list and never fails or raises. No citation.
- `decide_nis2_incident_report_deadlines(Request, Verdict)`: the facade. It takes one of two request forms:
  - `deadline_end_request(Profile, Step, AnchorDate, AnchorHour)`, giving `nis2_incident_report_deadlines_verdict(Result, Citations)` from `report_period_end/6`;
  - `deadline_met_request(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour)`, giving the verdict from `report_deadline_met/8`.
- `nis2_incident_report_deadlines_status(Request, Status)`: the `Result` component of the facade verdict only.
- `nis2_incident_report_deadlines_checklist(Request, Checklist)`: the facade checklist.
  - It returns a one-item list `[item(Step, Status, cite(PrimaryKey))]`.
  - `PrimaryKey` is the step's first citation.
  - `Status` is `met`, `unmet(not_met)`, `unknown([Key])` or `unmet(input_problems(Problems))`.
  - It is built with formalize_lib `item/3`, `unmet/1` and `unknown/1`.
- `nis2_incident_report_deadlines_what_if(Request, Key, Value, Verdict)`: re-decides the request with the profile entry `Key` replaced by `Value`, using `formalize_lib:profile_set/3`.
- Fixtures (`fixtures.clausal`): `nis2_incident_report_deadlines_fixture(Name, Request, ExpectedVerdict)`, with the named cases listed below.

## Planned reuse (manifest `uses:`)

- `formalize_lib`:
  - `profile_get/3`, the only profile reader;
  - `profile_set/3`, for what_if;
  - `item/3`, `unmet/1`, `unknown/1` and `attribute/2`, for the checklist and profile shapes;
  - `memberd/2`, for holiday membership.
- `validate_props`: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2` and `prop_missing_key_coverage/3`. Used in the tests (seven modes).
- Considered and NOT used:
  - `kit/deadline_lib`: its month semantics are the opposite of reading (8), and it carries a year risk.
  - `library(datetime)` and `date_time`: they stop at year 9999, which reading (17) forbids, and `date/3` is not registered (NOTES S4.9).
  - `kit/compliance_lib`, the planner, optimisation and rolling-window libraries: not this query shape.
- No hand-rolled clones of `check_tri`, `ratio_bps` or `eval_requirements`.

## File layout (unchanged)

| File | Contents |
|---|---|
| `kernel.clausal` | The shared floor: the Gregorian integer calendar and THE INPUT CHECK. |
| `citations.clausal` | Citation vocabulary. |
| `parameters.clausal` | Non-statutory calendar constants only: `reference_monday_day_number` (date(2001, 1, 1)), `maximum_input_year` 9999 and `end_of_day_hour` 24. Statutory figures live in the slice. |
| `nis2_incident_report_deadlines.clausal` | The determination slice. |
| `queries.clausal` | The facade. |
| `fixtures.clausal` | Named cases. |
| Package facade | Re-exports. |

### kernel.clausal: shared predicates (only these)

- `nis2_incident_report_deadlines_valid_date(Date)`: a ground `date(Y, M, D)` with integer arguments, Y from 1 to 9999, M from 1 to 12, and D from 1 to the month length. It fails safely on unbound input or non-integers, guarded by `ground/1` and `integer/1`.
- `nis2_incident_report_deadlines_valid_hour(Hour)`: an integer from 0 to 23.
- `nis2_incident_report_deadlines_month_length(Year, Month, Days)`: Gregorian, leap per reading (16). It has no year limit.
- `nis2_incident_report_deadlines_day_number(date(Y, M, D), DayNumber)` and `nis2_incident_report_deadlines_date_of_day_number(DayNumber, Date)`: the integer days-from-civil conversion and its inverse. They have no upper year limit.
- `nis2_incident_report_deadlines_weekday(Date, Weekday)`: the result is an integer from 0 (Monday) to 6 (Sunday), computed as `(DayNumber - ReferenceMondayDayNumber) mod 7`.
- `nis2_incident_report_deadlines_input_problems(Profile, Problems)`: THE INPUT CHECK, as the contract states:
  - a non-list, partial list, unbound value or non-`attribute/2` element gives `[wrong_type(profile)]`;
  - then, per contract key in order: `duplicate_key(Key)`, else `wrong_type(Key)`;
  - then `unknown_key(Key)`, once per distinct key in order of first occurrence. Distinctness uses `==`, so two distinct variables give two terms and one variable twice gives one term.
  - A non-atom key is unknown and its value is never read.
- `nis2_incident_report_deadlines_argument_problems(Step, AnchorDate, AnchorHour, Problems)` and its `/6` form with the action arguments: the E0 and D0 argument checks, appended after the profile problems in the order step, anchor_date, anchor_hour, action_date, action_hour.

The kernel uses accumulator-style disjoint clauses with no cut. Type tests are guarded with `var/1` and `nonvar/1` first, so the check never raises.

## SLICE — nis2_incident_report_deadlines.clausal

### Statutory VALUE facts owned here

- `:- constant_value(early_warning_limit_hours, 24).` (Art 23(4)(a))
- `:- constant_value(incident_notification_limit_hours, 72).` (Art 23(4)(b))
- `:- constant_value(trust_service_notification_limit_hours, 24).` (Art 23(4), last sentence)
- `:- constant_value(report_period_months, 1).` (Art 23(4)(d) and (e))
- `:- constant_value(minimum_working_days_in_period, 2).` (Reg 1182/71 Art 3(5))
- `nis2_incident_report_deadlines_step(Step)`: the five step facts.
- `nis2_incident_report_deadlines_month_step(Step)`: final_report, progress_report and final_report_after_handling.
- `nis2_incident_report_deadlines_step_citations(Step, Citations)`: the fixed citation lists from THE LIMBS, including the incident_notification lists for the `true`, `false` and met cases.

### Derived arithmetic (local to the slice)

- `hour_end(AnchorDate, AnchorHour, LimitHours, period_end(Date, Hour))`:
  - `T is AnchorHour + LimitHours`;
  - the date is the anchor day number plus `T // 24`, converted back;
  - `Hour is T mod 24`.
- `nominal_last_day(date(Y, M, D), Date)`: next month (Dec rolls to Jan of Y+1), with the day `min(D, month_length)`.
- `earliest_last_day(Nominal, Date)`: the first day at or after `Nominal` whose weekday is not 5 or 6.
- `moved_last_day(Day, Holidays, Date)`: steps forward while the day is a Saturday, a Sunday or `memberd` of `Holidays`. It terminates because the list is finite.
- `stretched_last_day(AnchorDate, Moved, Holidays, LastDay)`: counts working days in the span from FIRST to `Moved`. If there are fewer than 2, the LAST DAY is the second working day from FIRST.
- `month_end(AnchorDate, Holidays, period_end(LastDay, 24))`.
- `instant(period_end(Date, Hour), Instant)`, where `Instant is DayNumber * 24 + Hour`. With it, `within(ActionDate, ActionHour, End)` holds iff `instant(ActionDate, ActionHour + 1) =< instant(End)`.
- For month steps, use day-number comparison (`ActionDayNumber =< LastDayNumber`).

### Rules (clauses, one per disjoint route, verdict folded into the head)

**report_period_end:**

- **E0:** problems not `[]`, giving `input_problems(Problems)`, `[]`.
- **E1:** early_warning, giving `ends(HourEnd24)` with `[cite(eu_dir_2022_2555_art_23_4_a)]`.
- **E2:** incident_notification.
  - Key absent: `indeterminate([trust_service_provider_incident_affects_trust_services])`, `[]`.
  - `true`: `ends(HourEnd24)` with `[cite(eu_dir_2022_2555_art_23_4)]`.
  - `false`: `ends(HourEnd72)` with `[cite(eu_dir_2022_2555_art_23_4_b)]`.
- **E3:** a month step.
  - Key absent: `indeterminate([public_holidays])`, `[]`.
  - Otherwise: `ends(MonthEnd)` with the step's month citations.

**report_deadline_met:**

- **D0:** problems, including the action arguments.
- **D1:** early_warning. Within HourEnd24 gives `met`, otherwise `not_met`. Cites `[art_23_4_a]`.
- **D2:** incident_notification. Every final result cites `[art_23_4, art_23_4_b]`.
  - **D2a:** within the 24-hour END gives `met`.
  - **D2b:** not within the 72-hour END gives `not_met`.
  - **D2c:** between the two, the key decides: absent gives `indeterminate`, `true` gives `not_met`, `false` gives `met`.
- **D3:** a month step, with the month citations.
  - **D3a:** action day at or before the EARLIEST LAST DAY gives `met`.
  - **D3b:** otherwise, holidays absent gives `indeterminate([public_holidays])`.
  - **D3c:** otherwise, action day at or before the LAST DAY gives `met`, else `not_met`.

Routes are made disjoint by guards on the key-presence predicates and the integer comparisons. Every non-final result has `[]` citations.

### Verdict atoms of the slice

- `met`
- `not_met`
- `ends/1`
- `indeterminate/1`
- `input_problems/1`

### Shared with another slice

None. The slice imports only kernel predicates (calendar, input check) and the citation vocabulary.

### Per-rule tests (fixtures with expected results)

**report_period_end:**

| Fixture | Step | Anchor | Profile | Expected |
|---|---|---|---|---|
| `early_warning_end` | early_warning | 2025-03-14, hour 10 (Friday) | — | `ends(period_end(date(2025,3,15),10))` |
| `notification_end_standard` | incident_notification | 2025-03-14, hour 10 | trust service key `false` | `ends(period_end(date(2025,3,17),10))` |
| `notification_end_trust_service` | incident_notification | 2025-03-14, hour 10 | trust service key `true` | `ends(period_end(date(2025,3,15),10))` |
| `notification_end_missing_key` | incident_notification | 2025-03-14, hour 10 | trust service key absent | `indeterminate([trust_service_provider_incident_affects_trust_services])` |
| `final_report_plain` | final_report | 2025-03-15 | holidays `[]` | `ends(period_end(date(2025,4,15),24))` (Tuesday) |
| `final_report_short_month` | final_report | 2025-01-31 | holidays `[]` | `ends(period_end(date(2025,2,28),24))` |
| `final_report_leap_month` | final_report | 2024-01-31 | holidays `[]` | `date(2024,2,29)` |
| `final_report_saturday_move` | final_report | 2025-04-10 | holidays `[]` | nominal 2025-05-10 (Saturday), END `date(2025,5,12),24` |
| `final_report_holiday_move` | final_report | 2025-04-10 | holidays `[date(2025,5,12)]` | `date(2025,5,13),24` |
| `progress_report_same_end` | progress_report | 2025-04-10 | holidays `[]` | same END as final_report; citations add `art_23_4_e` |
| `final_report_missing_holidays` | final_report | — | holidays absent | `indeterminate([public_holidays])` |

**report_deadline_met:**

| Fixture | Step | Action and profile | Expected |
|---|---|---|---|
| `early_warning_boundary_met` | early_warning (anchor as above) | action 2025-03-15, hour 9 | `met` |
| `early_warning_boundary_late` | early_warning (anchor as above) | action 2025-03-15, hour 10 | `not_met` |
| `notification_early` | incident_notification (anchor as above) | action 2025-03-15, hour 9, trust service key absent | `met` |
| `notification_late` | incident_notification (anchor as above) | action 2025-03-17, hour 10, trust service key absent | `not_met` |
| `notification_between` | incident_notification (anchor as above) | action 2025-03-16, hour 10, trust service key absent | `indeterminate([trust_service_provider_incident_affects_trust_services])` |
| `notification_between` | incident_notification (anchor as above) | same action, trust service key `false` | `met` |
| `notification_between` | incident_notification (anchor as above) | same action, trust service key `true` | `not_met` |
| `final_report_earliest` | final_report, anchor 2025-04-10 | action 2025-05-12, holidays absent | `met` |
| `final_report_after_earliest` | final_report, anchor 2025-04-10 | action 2025-05-13, holidays absent | `indeterminate([public_holidays])` |
| `final_report_after_earliest` | final_report, anchor 2025-04-10 | same action, holidays `[]` | `not_met` |
| `final_report_after_earliest` | final_report, anchor 2025-04-10 | same action, holidays `[date(2025,5,12)]` | `met` |

**Calendar edge (year 10000):**

| Fixture | Step | Anchor | Profile | Expected |
|---|---|---|---|---|
| `year_ten_thousand_hours` | incident_notification | 9999-12-31, hour 23 | trust service key `false` | `ends(period_end(date(10000,1,3),23))` |
| `year_ten_thousand_month` | final_report | 9999-12-15 | holidays `[]` | nominal `date(10000,1,15)` (Saturday, the same weekday as 2000-01-15), END `ends(period_end(date(10000,1,17),24))` |

**Input check:**

| Profile or argument | Expected problems |
|---|---|
| `[attribute(public_holidays, [date(2025,2,30)])]` | `[wrong_type(public_holidays)]` |
| trust service key given twice | `[duplicate_key(trust_service_provider_incident_affects_trust_services)]` |
| `[attribute(colour, _)]` | `[unknown_key(colour)]` |
| profile not a list | `[wrong_type(profile)]` |
| Step `annual_report` and AnchorHour 24 | appended `wrong_type(step)` and `wrong_type(anchor_hour)` |

### Seven test modes

1. Per-rule unit tests.
2. Fixtures round-trip.
3. Totality: every generated input gives exactly one solution, counted with `findall` and `length` = 1.
4. Determinism.
5. Citation completeness: final results are cited, non-final results are `[]`.
6. Boundary coverage at each END: equal is met, one hour more is not met.
7. Missing-key coverage: each key is named only where it changes the answer.

Every `fail` test is paired with a positive test over the same case.
