# SIGNATURE — uk/uk_nis_regulations_incident_reporting

The public query surface consists of:

- **Contract queries (the six below):** `incident_significance/3`, `incident_reporting_steps/2`, `reporting_step_timeliness/4`, `incident_notification_content_check/3`, `incident_notification_period_end/3` and `notification_period_end_other_reading/4`.
- **Input check:** `uk_nis_regulations_incident_reporting_input_problems/2`.
- **Scaffold facade:**
  - `decide_uk_nis_regulations_incident_reporting(PROFILE, uk_nis_regulations_incident_reporting_verdict(STATUS, CITATIONS))`, for query type #2 eligibility: is a notification due;
  - `uk_nis_regulations_incident_reporting_status(PROFILE, STATUS)`;
  - `uk_nis_regulations_incident_reporting_checklist(PROFILE, CHECKLIST)`;
  - `uk_nis_regulations_incident_reporting_what_if(PROFILE, KEY, VALUE, VERDICT)`;
  - the fixtures.
- **Query-type #15 convenience:** `uk_nis_regulations_incident_reporting_deadline/4`, which combines the steps and the own period end.

PROFILE is an attribute list read only with `profile_get/3`. It holds the fifteen optional keys below.

- **Totality:** every query is total on every input. Malformed input gives `input_problems(PROBLEMS)`; nothing raises.
- **Determinism:** every query yields exactly ONE solution.
- **Figures:** no figure is imported. The limit of 72 hours, the day offsets and the hour range are value facts of the slice.

## 1 Verdict and status atoms (replacing the placeholders satisfied / not_satisfied)

**Facade eligibility STATUS** (decide / status):

- `notification_due`
- `notification_not_due`
- `indeterminate([KEY])`
- `needs_legal_review(open_textured(KEY, cite(CITE)), [inputs_relied_on(PAIRS)])`
- `input_problems(PROBLEMS)`

**Contract result atoms and constructors:**

- **incident_significance:** `significant`, `not_significant`.
- **incident_reporting_steps:** a list `[step_due(incident_notification, RECIPIENT, hours_after_awareness(72), cite(KEY))]` or `[]`.
  - RECIPIENT is `designated_competent_authority` or `information_commission`.
- **reporting_step_timeliness:** `on_time`, `late(hour_limit)`, `late(without_undue_delay)`.
- **incident_notification_content_check:** `all_requirements_met`, `requirements_not_met(ITEMS)`.
  - The item atoms are `in_writing`, `name_and_services`, `time_incident_occurred`, `duration_of_incident`, `nature_and_impact_of_incident`, `cross_border_impact_information`, `other_helpful_information`, `form_and_manner_determined_by_competent_authority` (OES only) and `sufficient_information_on_cross_border_significance` (RDSP only).
- **period ends:** `period_end(date(Y, M, D), END_HOUR)` and `drafters_reading(start_of_hour)`.
- **non-final statuses:** `indeterminate/1` (exactly one key; the bare atom indeterminate is never written), `needs_legal_review/2` with `open_textured/2` and `inputs_relied_on/1`, plus an optional unscored `provenance/2`.
- **input problems:** `input_problems/1` holding `unknown_key/1`, `wrong_type/1` and `duplicate_key/1`.

**Deadline convenience:**

- `notification_deadline(incident_notification, RECIPIENT, period_end(DAY, END_HOUR), if_missed(late(hour_limit)), cite(KEY))`
- `no_notification_due`
- or a status compound.

## 2 Profile keys (all optional, in this order — the order of root_exports and input_contract)

| # | Key | Type | Values | Read by |
|---|---|---|---|---|
| 1 | `entity_class` | enumeration | `operator_of_essential_services`, `relevant_digital_service_provider` | all profile queries |
| 2 | `significant_impact_on_continuity_of_essential_service` | judgement | true, false, unsure | significance, steps (OES; class absent) |
| 3 | `substantial_impact_on_provision_of_digital_service` | judgement | true, false, unsure | significance, steps (RDSP; class absent) |
| 4 | `digital_service_provider_has_information_to_assess_impact` | crisp | true, false | steps (RDSP; class absent) |
| 5 | `operator_notification_without_undue_delay` | judgement | true, false, unsure | timeliness (OES; class absent) |
| 6 | `provider_notification_without_undue_delay` | judgement | true, false, unsure | timeliness (RDSP; class absent) |
| 7 | `notification_made_in_writing` | crisp | true, false | content (both) |
| 8 | `notification_gives_name_and_services` | judgement | true, false, unsure | content (both) |
| 9 | `notification_gives_time_incident_occurred` | judgement | true, false, unsure | content (both) |
| 10 | `notification_gives_duration_of_incident` | judgement | true, false, unsure | content (both) |
| 11 | `notification_gives_nature_and_impact_of_incident` | judgement | true, false, unsure | content (both) |
| 12 | `notification_gives_cross_border_impact_information` | judgement | true, false, unsure | content (both) |
| 13 | `notification_gives_other_helpful_information` | judgement | true, false, unsure | content (both) |
| 14 | `notification_in_form_and_manner_determined_by_competent_authority` | crisp | true, false | content (OES) |
| 15 | `notification_sufficient_to_determine_cross_border_significance` | judgement | true, false, unsure | content (RDSP) |

The following are arguments, not profile keys:

- STEP: the atom `incident_notification`.
- HOURS_ELAPSED: a non-negative integer, with any part of an hour rounded up by the caller.
- AWARE (`awareness_date`): a `date(Year, Month, Day)` term of bare integers naming a real Gregorian day in the years 1 to 9999, excluding 29, 30 and 31 December 9999.
- AWARENESS_HOUR (`awareness_hour`): an integer from 0 to 23, in UTC.

There is no money and no numeric profile key, so no unit suffix is needed.

## 3 Citation-key atoms (canonical scheme, _lexicon/citations.yaml; never shortened)

**Emitted by contract answers:**

- **OES:** `uk_si_2018_506_reg_11_1`, `uk_si_2018_506_reg_11_2`, `uk_si_2018_506_reg_11_3_a`, `uk_si_2018_506_reg_11_3_a_i` to `uk_si_2018_506_reg_11_3_a_vi`, `uk_si_2018_506_reg_11_3_b_i`, `uk_si_2018_506_reg_11_3_b_ii`, `uk_si_2018_506_reg_11_4`.
- **RDSP:** `uk_si_2018_506_reg_12_3`, `uk_si_2018_506_reg_12_5`, `uk_si_2018_506_reg_12_5_a` to `uk_si_2018_506_reg_12_5_f`, `uk_si_2018_506_reg_12_6_a`, `uk_si_2018_506_reg_12_6_b`, `uk_si_2018_506_reg_12_7`.

**Emitted by facade checklist and verdict citations only:**

- `uk_si_2018_506_reg_1_2`
- `uk_si_2018_506_reg_1_3_e`
- `uk_si_2018_506_reg_12_4`

These three are to be confirmed present in _lexicon/citations.yaml before use. If one is absent, that item cites the nearest emitted key instead, and the gap is noted.

**Recorded in citations.clausal as pinned provenance, never emitted:**

- reg 1(3)(d), reg 11(3) lead-in, reg 11(12), reg 12(1), reg 12(6) lead-in;
- Regulation 1182/71 Art 3(1), 3(2)(a), 3(3), 3(4) and the deferred Art 3(5);
- deferred reg 12(9).

Their atoms follow the same lexicon scheme and are taken from the lexicon verbatim, never invented.

## 4 Public predicates (one line each)

- `incident_significance(Profile, Status, Citations)`: the class's impact test. Steps: (0) input problems; (1) class absent; (2) OES on the SO key, citing reg 11(1) and 11(2); (3) RDSP on the SR key, citing reg 12(3) and 12(7).
- `incident_reporting_steps(Profile, Steps)`: the notification due, as a single list. Steps (4) to (6d). The OES step cites reg 11(3)(b)(i); the RDSP step cites reg 12(6)(a). Reg 12(4) is the information condition.
- `reporting_step_timeliness(Profile, Step, HoursElapsed, Result)`: steps (7) to (9). Over 72 is `late(hour_limit)`. Within 72, the class's without-undue-delay key decides, citing reg 11(3)(b)(i) or reg 12(6)(a).
- `incident_notification_content_check(Profile, Result, Citations)`: steps (10) to (13). The class list covers reg 11(1), (3)(a), (3)(b)(ii) and (4) for an OES, and reg 12(3), (5) and (6)(b) for a RDSP.
- `incident_notification_period_end(AwarenessDate, AwarenessHour, PeriodEnd)`: steps (P0) and (P1). This is the own legal end: AWARE + 3 days, at hour + 1. Reg 11(3)(b)(i) and reg 12(6)(a), with Reg 1182/71 Art 3 read by analogy.
- `notification_period_end_other_reading(AwarenessDate, AwarenessHour, Reading, PeriodEnd)`: steps (R0) and (R1). This is the start-of-hour end, one hour earlier. Reading is always `drafters_reading(start_of_hour)`.
- `uk_nis_regulations_incident_reporting_input_problems(Profile, Problems)`: THE INPUT CHECK. Problems is a bare list, `[]` when the profile is well-formed.
- `decide_uk_nis_regulations_incident_reporting(Profile, uk_nis_regulations_incident_reporting_verdict(Status, Citations))`: query type #2 eligibility, derived from `incident_reporting_steps`.
  - **Notification due:** `[step_due(...)]` gives `notification_due`.
    - OES cites reg 11(1), 11(2) and 11(3)(b)(i).
    - RDSP cites reg 12(3), 12(4), 12(7) and 12(6)(a).
  - **Notification not due:** `[]` gives `notification_not_due`. One route per case:
    - OES with SO false: reg 11(1), 11(2);
    - RDSP with SR false: reg 12(3), 12(7);
    - RDSP with SR not false and INF false: reg 12(3), 12(4);
    - class absent: reg 11(1), 11(2), 12(3).
  - **Non-final:** a status compound passes through, with Citations `[]`.
- `uk_nis_regulations_incident_reporting_status(Profile, Status)`: the Status of the verdict above.
- `uk_nis_regulations_incident_reporting_checklist(Profile, Checklist)`: the cited checklist.
  - Built with `eval_requirements/4` over the slice's `requirement/4`.
  - The requirement ids depend on the class:
    - class absent: `[entity_class_stated]`;
    - OES: `[entity_class_stated, impact_test_met]`;
    - RDSP: `[entity_class_stated, impact_test_met, information_condition_met]`.
  - Each item is `item(Id, met | unmet(Reason) | unknown([Key]), cite(KEY))`. An unsure judgement shows as `unknown([Key])`.
  - On input problems the Checklist is `input_problems(Problems)`.
- `uk_nis_regulations_incident_reporting_what_if(Profile, Key, Value, Verdict)`: sets `attribute(Key, Value)` with `profile_set/3`, then gives the decide verdict for the new profile. It yields one solution.
- `uk_nis_regulations_incident_reporting_deadline(Profile, AwarenessDate, AwarenessHour, Deadline)`: query type #15.
  - **Input problems first:** profile problems, then `wrong_type(awareness_date)`, then `wrong_type(awareness_hour)`.
  - **Steps `[]`:** `no_notification_due`.
  - **Steps a status compound:** passes through.
  - **Otherwise:** `notification_deadline(incident_notification, RECIPIENT, PERIOD_END_OWN, if_missed(late(hour_limit)), CITE)`.
- `uk_nis_regulations_incident_reporting_fixture(Name, Profile)` and `uk_nis_regulations_incident_reporting_fixture_expected(Name, Verdict)`: the named cases of section 7.6.

## 5 Planned reuse (manifest uses:)

- **formalize_lib:** `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `check_tri/4` (checklist judgement items, if its unsure mapping is `unknown([Key])`; verify at authoring), `check_true/4`, `eval_requirements/4`, `item/3`, `unmet/1`, `unknown/1`, `attribute/2`.
- **kit/deadline_lib:** `month_last_day/3`, for real-day validation including leap years.
- **library(datetime):** `timedelta/3` and `date_add/3`. The date object is built with `date/4`; `date_string_iso/2` is the read-back fallback. There is no hand-rolled day count.
- **kit/query_combinators:** `what_if/5`, if it accepts attribute-list profiles; otherwise use `profile_set/3` and then decide.
- **validate_props:** `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `prop_boundary_coverage/2`.
- **Not used, as not applicable:** compliance_lib, rolling_window, currency_vocab, vat_category, country.
- **Family backbone (_common, temporal):** none required. The hour-granular period helper is slice-local and noted in NOTES S5 as a kit candidate.

## 6 Package layout (unchanged file and module names)

- **kernel.clausal:** keeps its scaffold floor. No domain predicate moves there, because there is only one slice and nothing is shared.
- **citations.clausal:** the citation-key facts of section 3, with the pinned unit ids.
- **parameters.clausal:** holds no figure for this domain. All value facts live in the slice.
- **uk_nis_regulations_incident_reporting.clausal:** the slice, covering every rule (section 7).
- **queries.clausal:** re-exports the six contract queries and the input check, and defines `uk_nis_regulations_incident_reporting_deadline/4`.
- **fixtures:** the named profiles and their expected answers.
- **package facade:** re-exports the six contract queries, the input check, decide, status, checklist, what_if, deadline and the fixtures, plus the result constructors.

## 7 Slice — uk_nis_regulations_incident_reporting.clausal

### 7.1 Statutory value facts owned here

- `:- constant_value(notification_hour_limit, 72).` Reg 11(3)(b)(i) and reg 12(6)(a).
- `:- constant_value(period_end_offset_days, 3).` The own end, and the other reading for hours 1 to 23.
- `:- constant_value(other_reading_offset_days_at_hour_zero, 2).` Reading (25).
- `:- constant_value(latest_awareness_hour, 23).`
- `:- constant_value(end_of_day_hour, 24).`
- `:- constant_value(earliest_calendar_year, 1).`
- `:- constant_value(latest_calendar_year, 9999).`
- `:- constant_value(last_month_of_year, 12).`
- `:- constant_value(first_refused_december_day_of_latest_year, 29).`

### 7.2 Tables (facts) owned here

- `contract_key_type(Key, Type)`: the fifteen rows, in contract order. Type is `enumeration`, `judgement` or `crisp`.
- `allowed_value(Type, Value)`:
  - enumeration: `operator_of_essential_services`, `relevant_digital_service_provider`;
  - judgement: true, false, unsure;
  - crisp: true, false.
- `class_recipient(Class, Recipient)`: OES to `designated_competent_authority`; RDSP to `information_commission`.
- `class_impact_key(Class, Key, ReferralCitation)`:
  - OES: `significant_impact_on_continuity_of_essential_service`, `uk_si_2018_506_reg_11_1`;
  - RDSP: `substantial_impact_on_provision_of_digital_service`, `uk_si_2018_506_reg_12_3`.
- `class_impact_citations(Class, Citations)`: OES `[reg_11_1, reg_11_2]`; RDSP `[reg_12_3, reg_12_7]`, using the full atoms.
- `class_step_citation(Class, Citation)`: OES `uk_si_2018_506_reg_11_3_b_i`; RDSP `uk_si_2018_506_reg_12_6_a`.
- `class_delay_key(Class, Key, Citation)`:
  - OES: `operator_notification_without_undue_delay`, `uk_si_2018_506_reg_11_3_b_i`;
  - RDSP: `provider_notification_without_undue_delay`, `uk_si_2018_506_reg_12_6_a`.
- `content_item(Class, Position, Key, Item, ItemCitation)`: sixteen rows, eight per class, positions 1 to 8.
  - Item (a), `notification_made_in_writing`, cites reg 11(1) or 12(3).
  - Items (b) to (g) cite reg 11(3)(a)(i) to (vi), or reg 12(5)(a) to (f).
  - Item (h) differs by class:
    - OES: `notification_in_form_and_manner_determined_by_competent_authority`, item `form_and_manner_determined_by_competent_authority`, citing reg 11(3)(b)(ii);
    - RDSP: `notification_sufficient_to_determine_cross_border_significance`, item `sufficient_information_on_cross_border_significance`, citing reg 12(6)(b).
- `content_citations(Class, Citations)`:
  - OES: `[uk_si_2018_506_reg_11_1, uk_si_2018_506_reg_11_3_a, uk_si_2018_506_reg_11_3_b_ii, uk_si_2018_506_reg_11_4]`;
  - RDSP: `[uk_si_2018_506_reg_12_3, uk_si_2018_506_reg_12_5, uk_si_2018_506_reg_12_6_b]`.

### 7.3 Rules and requirements (authoring order; no cut, no if-then-else, ground outputs in heads)

1. **Input check.** `uk_nis_regulations_incident_reporting_input_problems/2`.
   - The PROFILE must be a proper list whose every element is `attribute(_, _)`. Otherwise `[wrong_type(profile)]`.
   - Per contract key, in order, emit one of:
     - `duplicate_key(Key)` when it occurs more than once;
     - `wrong_type(Key)` when it occurs once with a value that is not an atom in `allowed_value(Type, _)`. An unbound value counts as wrong.
   - Then emit `unknown_key(Key)` for each distinct non-contract key, by first occurrence. Identity uses `==`, so a variable key is reported as that same variable.
   - Argument checks:
     - step: `wrong_type(step)` unless the atom is `incident_notification`;
     - hours: `wrong_type(hours_elapsed)` unless it is an integer of at least 0;
     - awareness date: `wrong_type(awareness_date)` unless it is ground `date(Y, M, D)` with integer arguments, Y from 1 to 9999, M from 1 to 12, D from 1 to `month_last_day(Y, M)`, and not 29 to 31 December 9999;
     - awareness hour: `wrong_type(awareness_hour)` unless it is an integer from 0 to 23.
2. **Key state.** `key_state(Profile, Key, absent)` or `key_state(Profile, Key, present(Value))`, called only after the profile check is `[]`.
3. **incident_significance.** Routes in order:
   - problems;
   - class absent;
   - per class: true, false, absent, unsure.
   - PAIRS is `[ImpactKey-unsure]`.
4. **incident_reporting_steps.**
   - **Problems.**
   - **Class absent:**
     - closed when SO is present(false) and the provider route is closed;
     - the provider route is closed when SR is present(false), or SR is not present(false) and INF is present(false). This gives two disjoint clauses.
     - otherwise `indeterminate([entity_class])`.
   - **OES:** SO true gives the step; false gives `[]`; absent gives `indeterminate`; unsure gives a referral.
   - **RDSP:**
     - (6a) closed by the same two disjoint clauses: `[]`;
     - (6b) SR absent and not closed: `indeterminate([SR key])`; SR not absent (true or unsure) and INF absent: `indeterminate([INF key])`;
     - (6c) SR unsure with INF true: referral;
     - (6d) SR true with INF true: the step.
5. **reporting_step_timeliness.**
   - Problems: profile problems, then step, then hours.
   - HoursElapsed greater than `#notification_hour_limit`: `late(hour_limit)`.
   - At or under the limit with the class absent:
     - WO and WR both present(true): `on_time`;
     - both present(false): `late(without_undue_delay)`;
     - every other combination: `indeterminate([entity_class])`. These are enumerated as disjoint clauses over the two key states.
   - At or under the limit with the class present: W true, false, absent or unsure, with the class citation.
6. **incident_notification_content_check.**
   - Problems give Citations `[]`.
   - Class absent: `indeterminate([entity_class])`.
   - `first_absent_item_key(Class, Profile, Key)` is the lowest position whose key is absent, using a position-ordered recursion over the content_item rows.
   - Else `first_unsure_item_key` gives a referral with `cite(ItemCitation)`, and PAIRS is every judgement key of the list that is present, with its value, in list order.
   - Else ITEMS is the false items in position order. An empty list gives `all_requirements_met`; otherwise `requirements_not_met(ITEMS)`. Both carry the class's `content_citations`.
7. **incident_notification_period_end.**
   - Problems give `input_problems`.
   - Otherwise: convert AWARE to a native date, add `timedelta(#period_end_offset_days, 0)`, read back to `date(Y, M, D)`, and give `period_end(Day, AwarenessHour + 1)`.
8. **notification_period_end_other_reading.**
   - Reading is `drafters_reading(start_of_hour)` in every clause head.
   - Problems give `input_problems`.
   - Hour 1 to 23: `period_end(AWARE + 3 days, AwarenessHour)`.
   - Hour 0: `period_end(AWARE + 2 days, 24)`.
9. **requirement/4.**
   - The order of arguments is `requirement(RequirementId, Profile, Status, Citation)`.
   - `entity_class_stated`: met when present, citing reg 1(2) for an OES or reg 1(3)(e) for a RDSP; `unknown([entity_class])` when absent, citing reg 1(2).
   - `impact_test_met`: through `check_tri` on the class's impact key, citing reg 11(1) or 12(3).
   - `information_condition_met`: through `check_true` on INF, citing reg 12(4).
10. **Facade verdict.** The verdict clauses of section 4, each in its own disjoint head.

### 7.4 Verdict atoms of this slice

- significant, not_significant
- on_time, late(hour_limit), late(without_undue_delay)
- all_requirements_met, requirements_not_met(ITEMS)
- step_due/4 lists
- period_end/2, drafters_reading(start_of_hour)
- notification_due, notification_not_due
- the status compounds of section 1

### 7.5 Predicates shared with another slice

None. This is the only slice, so nothing goes into kernel.clausal.

### 7.6 Per-rule tests and boundary cases (fixtures named in brackets)

**Input check:**

- `[]`: problems `[]`.
- `[attribute(entity_class, x)]`: `[wrong_type(entity_class)]`.
- Duplicates: `duplicate_key` only, never also `wrong_type`.
- `[attribute(foo, 1), attribute(foo, 2)]`: `[unknown_key(foo)]`.
- Two distinct variable keys give two `unknown_key` terms; the same variable twice gives one.
- Partial list, unbound list, or a non-attribute element: `[wrong_type(profile)]`.
- `notification_made_in_writing` with value unsure: `wrong_type`.

**incident_significance:**

- class absent with both impact keys true: `indeterminate([entity_class])`.
- OES true: significant (`operator_significant_incident`).
- OES false: not_significant.
- OES absent: indeterminate.
- OES unsure: referral, PAIRS `[significant_impact_on_continuity_of_essential_service-unsure]`.
- The RDSP cases mirror these.

**incident_reporting_steps:**

- class absent, SO false, SR false: `[]` (`class_absent_nothing_due`).
- class absent, SO false, INF false: `[]`.
- class absent, SO false, SR true, INF true: `indeterminate([entity_class])` (`class_absent_needs_class`).
- RDSP, SR unsure, INF absent: `indeterminate([digital_service_provider_has_information_to_assess_impact])` (`provider_unsure_information_absent`).
- RDSP, SR absent, INF false: `[]`.
- RDSP, SR unsure, INF true: referral.
- RDSP, SR true, INF true: information_commission step (`provider_substantial_with_information`).
- RDSP, INF false: `[]` (`provider_without_information`).

**reporting_step_timeliness:**

- 72 with WO true: on_time.
- 73: late(hour_limit), with no key read.
- 0: valid.
- -1, 2.5 or unbound: `wrong_type(hours_elapsed)`.
- step foo: `wrong_type(step)`.
- class absent, WO true, WR true: on_time.
- class absent, WO false, WR false: late(without_undue_delay).
- class absent, WO true, WR false: `indeterminate([entity_class])`.
- class absent, WO unsure: `indeterminate([entity_class])`.

**Content check:**

- OES all true: all_requirements_met (`notification_complete_operator`).
- RDSP with writing and duration false: `requirements_not_met([in_writing, duration_of_incident])` (`notification_missing_items_provider`).
- An absent key beside an unsure one: the absent key is named.
- All present, two unsure: the first is referred, with seven PAIRS for a RDSP.
- An OES with key 15 present is not read for the result, but is still type-checked.
- class absent: `indeterminate([entity_class])`.

**Own period end:**

- `date(2026, 12, 1)` hour 10: `period_end(date(2026, 12, 4), 11)`.
- Hour 23: end hour 24.
- `date(2026, 12, 30)` hour 5: `period_end(date(2027, 1, 2), 6)`.
- `date(2028, 2, 26)` hour 0: `period_end(date(2028, 2, 29), 1)`.
- `date(2027, 2, 26)`: day `date(2027, 3, 1)`.
- `date(9999, 12, 28)` hour 23: `period_end(date(9999, 12, 31), 24)`.
- `date(9999, 12, 29)`: `wrong_type(awareness_date)`.
- `date(1900, 2, 29)`: wrong_type. `date(2000, 2, 29)`: valid.
- Hour 24, -1 or 10.0: `wrong_type(awareness_hour)`.
- Both at fault: `[wrong_type(awareness_date), wrong_type(awareness_hour)]`.

**Other reading:**

- `date(2026, 12, 1)` hour 10: `period_end(date(2026, 12, 4), 10)`.
- Hour 0: `period_end(date(2026, 12, 3), 24)`.
- `date(9999, 12, 29)` hour 0: wrong_type, with Reading still `drafters_reading(start_of_hour)`.
- Property: for every valid input, this end is exactly one hour before the own end.

**Facade:**

- Decide verdicts for each fixture.
- what_if turning SO from false to true flips the verdict to notification_due.
- Deadline convenience: due, not due, and pass-through cases.

**Properties (validate_props):**

- totality and determinism (exactly one solution, by findall length 1) over generated profiles of all key states and classes;
- citation completeness;
- missing-key coverage for every key each query reads;
- boundary coverage at 72 and 73, the month ends, 29 February, and the year-9999 edge.

## 8 Claims

- **Total:** every query answers every input, including malformed input, without error.
- **Deterministic:** exactly ONE solution per call.
- **Faithful:** the precedence of THE STATUSES is realised through the disjoint routes of section 7.3.
- **Unsure judgements:** no route answers an unsure judgement with a crisp verdict.
- **Out-of-range dates:** no date after 9999-12-31 is ever constructed.
