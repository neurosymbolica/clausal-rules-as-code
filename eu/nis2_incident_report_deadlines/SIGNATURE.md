# SIGNATURE — eu/nis2_incident_report_deadlines

## Public query surface

The domain answers the deadline query type #15.

### The called contract

Every query yields exactly ONE solution. Rules are written without cut and without if-then-else: one clause per disjoint route, with the ground verdict folded into the head.

- `report_period_end(Profile, Step, AnchorDate, AnchorHour, Result, Citations)`
- `report_deadline_met(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour, Result, Citations)`
- `notification_period_end_other_reading(Profile, Step, AnchorDate, AnchorHour, Reading, Result, Citations)`
- `nis2_incident_report_deadlines_input_problems(Profile, Problems)`

### The scaffold facade

The facade keeps the scaffold names and wraps the called contract over one case term.

**The case term:**

- `deadline_case(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour)` for a timeliness question;
- `period_case(Profile, Step, AnchorDate, AnchorHour)` for an END question.

**The facade predicates:**

- `decide_nis2_incident_report_deadlines(Case, nis2_incident_report_deadlines_verdict(Status, Citations))`
- `nis2_incident_report_deadlines_status(Case, Status)`

### Totality and determinism

- **Totality:** every query has one solution for every term, ill-formed input included. Ill-formed input gives `input_problems(...)`.
- **Determinism:** the rule routes are mutually exclusive. Tests count solutions with `findall` and `length/2`. A duplicate is a refutation.

### Imported figures

No figure is imported from another domain. Every statutory figure is declared in the slice.

## Verdict STATUS atoms (replacing satisfied / not_satisfied)

**Final results:**

- `met`
- `not_met`
- `ends(period_end(date(Y, M, D), Hour))`
  - Hour is 0 to 23 for an hour limit.
  - Hour is 24 for a one-month limit.

**Results that are not final (their Citations are `[]`):**

- `indeterminate([Key])`, a list of exactly one bare key atom. The bare atom `indeterminate` is never written.
- `input_problems(Problems)`, ordered as follows:
  1. the profile problems;
  2. then `wrong_type(step)`, `wrong_type(anchor_date)`, `wrong_type(anchor_hour)`, `wrong_type(action_date)`, `wrong_type(action_hour)`;
  3. then, for `report_deadline_met` only, at most one item: `contradictory_inputs([anchor_date, action_date])` or `contradictory_inputs([anchor_hour, action_hour])`.

**Other result terms:**

- The profile problem terms are `duplicate_key(Key)`, `wrong_type(Key)`, `unknown_key(Key)` and `wrong_type(profile)`.
- The reading atom is `end_of_hour`. It is the Reading output on every call of the other-reading query.
- `needs_legal_review` is never produced.
- The result constructors are exported and never called as queries: `ends/1`, `period_end/2`, `indeterminate/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `contradictory_inputs/1`.

## Profile keys (input_contract order = root_exports order)

1. `trust_service_provider_incident_affects_trust_services` is crisp: the atom `true` or the atom `false`. Source: Art 23(4) last sentence.
2. `public_holidays` is a proper list, possibly empty, of `date(Year, Month, Day)` terms of real calendar days, with Year from 1 to 9999. Source: Regulation 1182/71 Art 2(1). Its order and repeats are not read.

**Arguments (not profile keys):**

- `Step` is one of `early_warning`, `incident_notification`, `final_report`, `progress_report`, `final_report_after_handling`.
- `AnchorDate` and `ActionDate` are `date(Year, Month, Day)` terms.
  - The type word is date.
  - Added check: a real calendar day, Year from 1 to 9999.
- `AnchorHour` and `ActionHour` are integers.
  - The type word is `non_negative_integer`.
  - Added check: at most 23.


## Citation-key atoms (canonical lexicon; never shortened)

**Directive (EU) 2022/2555:**

- `eu_dir_2022_2555_art_23_4`: Art 23(4) last sentence, trust service providers.
- `eu_dir_2022_2555_art_23_4_a`: early warning, 24 hours.
- `eu_dir_2022_2555_art_23_4_b`: incident notification, 72 hours.
- `eu_dir_2022_2555_art_23_4_d`: final report, one month.
- `eu_dir_2022_2555_art_23_4_e`: progress report and final report after handling.

**Regulation (EEC, Euratom) No 1182/71:**

- `eu_reg_1971_1182_art_2_1`: public holidays.
- `eu_reg_1971_1182_art_2_2`: working days.
- `eu_reg_1971_1182_art_3_1`: the anchor hour or day is not counted.
- `eu_reg_1971_1182_art_3_2`: lead-in to the start and end rules.
- `eu_reg_1971_1182_art_3_2_a`: an hour period ends with the expiry of its last hour. Used by the other reading only.
- `eu_reg_1971_1182_art_3_2_c`: month periods.
- `eu_reg_1971_1182_art_3_3`: periods include weekends and holidays.
- `eu_reg_1971_1182_art_3_4`: move off a weekend or holiday.
- `eu_reg_1971_1182_art_3_5`: at least two working days.

### MONTH CITATIONS (as sets)

- **`final_report`:**
  - `art_23_4_d`;
  - the Regulation 1182/71 provisions Art 2(1), 2(2), 3(1), 3(2), 3(2)(c), 3(3), 3(4), 3(5).
- **`progress_report`:**
  - `art_23_4_d` and `art_23_4_e`;
  - the same Regulation 1182/71 provisions.
- **`final_report_after_handling`:**
  - `art_23_4_e`;
  - the same Regulation 1182/71 provisions.

## Public predicates

- `report_period_end(Profile, Step, AnchorDate, AnchorHour, Result, Citations)`: the book's own legal END of Step (E0 to E3). Citations: E1 `art_23_4_a`; E2 `art_23_4` (TSP true) or `art_23_4_b` (TSP false); E3 the MONTH CITATIONS.
- `report_deadline_met(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour, Result, Citations)`: `met` or `not_met` for a submission (D0 to D3). Citations: D1 `art_23_4_a`; D2 [`art_23_4`, `art_23_4_b`] for every final result; D3 the MONTH CITATIONS.
- `notification_period_end_other_reading(Profile, Step, AnchorDate, AnchorHour, Reading, Result, Citations)`: Reading is always `end_of_hour`; the END is counted from the end of the anchor hour (O0 to O3). Citations: O1 and O2 the E-citation plus `eu_reg_1971_1182_art_3_1`, `_art_3_2`, `_art_3_2_a`; O3 as E3.
- `nis2_incident_report_deadlines_input_problems(Profile, Problems)`: the bare problem list, `[]` when the profile is well-formed. It never fails and never raises. Citation: none (a structural check).
- `decide_nis2_incident_report_deadlines(Case, nis2_incident_report_deadlines_verdict(Status, Citations))`: dispatches a `deadline_case/6` to `report_deadline_met/8` and a `period_case/4` to `report_period_end/6`. Citations as for the query it dispatches to.
- `nis2_incident_report_deadlines_status(Case, Status)`: the Status of `decide_nis2_incident_report_deadlines/2`. Citations as for decide.
- `nis2_incident_report_deadlines_checklist(Case, Checklist)`: one `item(Step, Status, Citations)` row per STEP, in STEP order.
  - For a `deadline_case`, each row is `report_deadline_met` for that STEP with the case's anchor and action.
  - For a `period_case`, each row is `report_period_end`.
  - The caller reads the row of the step that is due (reading 14).
  - Citations as for each row's query.
- `nis2_incident_report_deadlines_what_if(Case, Key, Value, Status)`: re-decides with the profile key Key set to Value, using `formalize_lib:profile_set/3`. For example, it shows how `trust_service_provider_incident_affects_trust_services` or `public_holidays` changes the answer. Citations as for decide.
- `nis2_incident_report_deadlines_fixture(Name, Case, ExpectedStatus)`: the worked checks of NOTES S4, plus boundary and status cases.
  - Hour boundaries: the action in the last hour before the END, and in the hour at the END.
  - Incident notification: TSP absent with the action inside 24 hours; TSP absent between 24 and 72 hours.
  - One-month steps: PH absent on or before the EARLIEST LAST DAY; PH absent after it.
  - Before the anchor: an earlier date; the same date at an earlier hour.
  - At the anchor: the same date and hour.
  - Problems: a duplicate key; an unknown key; an invalid date `date(2025, 2, 29)`; hour 24.
  - Ends after the year 9999: hour 23 of 31 Dec 9999 plus 72 hours.

## Planned reuse (manifest `uses:`)

### Used

- **`formalize_lib`:**
  - `profile_get/3`: every profile read, presence then value.
  - `profile_has/2` and `profile_lacks/2`: absent-key routes.
  - `profile_set/3`: what_if.
  - `memberd/2`: holiday membership and the STEP atom set.
  - `not_member/2`: the not-a-holiday test.
  - `int_min/3` and `int_max/3`, if needed.
- **`validate_props` (tests):**
  - `run_props/1`;
  - `prop_totality/3` and `prop_determinism/3`: one solution per query;
  - `prop_citation_complete/3`;
  - `prop_boundary_coverage/2`: the END hour and the EARLIEST LAST DAY;
  - `prop_missing_key_coverage/3`: TSP and PH.
- **`list_item/3` (built in):** used only if positional access is needed.

### Deliberately NOT used (see NOTES S3)

- **`library(datetime)`:**
  - Native `datetime.date` caps at year 9999, and reading 17 forbids it for the END.
  - All calendar work is integer arithmetic over a proleptic Gregorian day number.
  - Day numbers also order dates; never `@<` on the `date/3` compound.
- **`kit/deadline_lib`:**
  - `deadline_months_after/3` counts from the day after the anchor, to the last day, under the AU rule. It is the wrong rule.
  - `month_last_day/3`: its year bound is not advertised, so a local, unbounded month length is used.
- **The `assess/6` checklist engine:** the verdicts are computed values (ENDs), not met or unmet requirement lists. The checklist is the per-STEP row list above.

A year-unbounded calendar helper is flagged in NOTES as a candidate kit module.

## Determination slice: nis2_incident_report_deadlines.clausal

This one file owns the whole legal concept. kernel.clausal receives NOTHING new: there is only one slice, so no predicate is shared across slices. The layers of the package are:

- `citations.clausal` holds the citation vocabulary.
- `parameters.clausal` re-exports the slice's constants for tests only. It declares none of its own.
- `queries.clausal` and the package facade re-export the four public queries and the facade predicates.
- `fixtures.clausal` holds the fixture rows.

### Value facts owned (declared once with `:- constant_value(...)`, read with `#Name`)

- `early_warning_limit_hours`: 24. Source: Art 23(4)(a).
- `incident_notification_limit_hours`: 72. Source: Art 23(4)(b).
- `trust_service_provider_notification_limit_hours`: 24. Source: Art 23(4) last sentence.
- `report_period_months`: 1. Source: Art 23(4)(d) and (e).
- `minimum_working_days_in_period`: 2. Source: Regulation 1182/71 Art 3(5).
- `end_of_day_hour`: 24. This is the form of a one-month END.
- `hours_per_day`: 24.
- `maximum_input_hour`: 23.
- `minimum_input_year`: 1, and `maximum_input_year`: 9999.
- `reference_monday_date`: `date(2001, 1, 1)`. Source: reading 16.
- `days_per_week`: 7.
- STEP table facts:
  - `step_atom/1`: the five atoms, in order.
  - `step_unit/2`: `hours` or `month`.
  - `month_step_citations/2`: the three MONTH CITATIONS lists.

### Local calendar arithmetic (year-unbounded integers, never a date library)

- `leap_year(Year)`: divisible by 4 and not by 100, or by 400.
- `month_length(Year, Month, Days)`: the number of days in the month.
- `valid_input_date(Term)`: ground `date(Y, M, D)` with integer arguments, Y from 1 to 9999, M from 1 to 12, D from 1 to the month length.
- `valid_input_hour(Term)`: an integer from 0 to 23.
- `day_number(Date, Number)` and `date_from_day_number(Number, Date)`: civil-from-days and days-from-civil integer algorithms with no upper year limit.
- `date_plus_days(Date, Days, Later)`.
- `weekday_index(Date, Index)`: 0 is Monday. Computed as the difference from `reference_monday_date`, modulo 7.
- `date_not_later(Earlier, Later)`: compared by day number.
- `instant_not_later(period_end(DateA, HourA), period_end(DateB, HourB))`: on the absolute hour `day_number * 24 + Hour`, which makes hour 24 equal to the next day's hour 0.

### Rules and requirements (THE LIMBS, verbatim order)

**Problem lists:**

- `profile_problems/2` implements THE INPUT CHECK.
  - Not an attribute list (unbound, partial, an unbound element, or a non-attribute element) gives `[wrong_type(profile)]`.
  - Otherwise, per contract key in order: `duplicate_key` (no value read) or `wrong_type`.
  - Then `unknown_key` for each non-contract key, in order of first occurrence. A key's identity is tested with `==`, so one unbound variable counts once and two distinct variables count twice.
  - It never fails and never raises: type tests are guarded with `var` and `nonvar`.
- `argument_problems/5` gives the E0 and O0 items.
- `action_problems/3` gives the extra D0 items.

**Hour ENDs:**

- `hour_end(AnchorDate, AnchorHour, Hours, End)`: T = AnchorHour + Hours; the END is `period_end(AnchorDate + T // 24, T mod 24)`.
- `other_hour_end(AnchorDate, AnchorHour, Hours, End)`: T2 = AnchorHour + 1 + Hours.

**Month ENDs:**

- `nominal_last_day(AnchorDate, Day)`: the same day number next month, clamped to the month length; December rolls into January of Year + 1.
- `earliest_last_day(Nominal, Day)`: skip Saturday and Sunday only.
- `moved_last_day(Nominal, Holidays, Day)`: Art 3(4) loop.
- `last_day(AnchorDate, Holidays, Day)`: Art 3(4), then the Art 3(5) two-working-days stretch counted from the day after the anchor.
- `month_end(AnchorDate, Holidays, period_end(LastDay, 24))`.

**The action test:**

- `within(ActionDate, ActionHour, End)`: `instant_not_later(period_end(ActionDate, ActionHour + 1), End)`.

**Query routes (one clause per disjoint route, verdicts in the head):**

- E0 to E3, D0 and D1, D2a/b/c, D3a/b/c, and O0 to O3, as in THE LIMBS.
- Missing keys: TSP is read only in E2, O2 and D2c. PH is read only in E3, O3, D3b and D3c.

### Verdict atoms of this slice

- `met`, `not_met`, `ends(period_end(Date, Hour))`.
- `indeterminate([trust_service_provider_incident_affects_trust_services])`.
- `indeterminate([public_holidays])`.
- `input_problems(Problems)`.
- Reading atom: `end_of_hour`.

### Per-rule tests (seven test modes)

1. **Load.**
2. **Per-limb unit tests.** Cover E1 to E3, D1 to D3c and O1 to O3, each with a positive and a paired negative over the same case.
3. **Boundaries.**
   - Hour limits: the action in hour END-1 gives `met`; the action in the END hour gives `not_met`.
   - The nominal, earliest and moved last day.
   - December to January.
   - 31 January and 29 February.
   - Year 10000.
4. **Statuses and missing keys.** Including D2a and D2b not reading TSP, and D3a not reading PH.
5. **The input check.** Ordering, duplicates, unbound keys and values, and `wrong_type(profile)`.
6. **The pair rule.** Report_period_end against the other reading over the five steps and all hours 0 to 23.
7. **Properties.** Via `validate_props`: totality, determinism (exactly one solution, counted with findall and `length/2`), and citation completeness.

### Predicates shared with another slice (kernel.clausal)

None. This is the only determination slice. The calendar helpers are local to this slice. They are flagged in NOTES as a candidate kit module, not as kernel content.
