# SIGNATURE — gg/gg_data_protection_law_2017_s_42_breach_notification

This is the authoring plan for phases P2 onward. The package layout is unchanged:

`kernel -> citations -> parameters -> gg_data_protection_law_2017_s_42_breach_notification -> queries -> fixtures -> package facade`

There is one determination slice: `gg_data_protection_law_2017_s_42_breach_notification.clausal`. It owns all the value facts, the ladders, the input check and the period-end arithmetic. The other files keep their scaffold roles:

| File | Role |
|---|---|
| `kernel.clausal` | Stays the shared floor. No domain predicate is shared, because there is only one slice. |
| `citations.clausal` | Holds `citation_vocabulary`. |
| `parameters.clausal` | Stays empty of statutory figures. Those live in the slice. |
| `queries.clausal` | Re-exports the public predicates. |
| `fixtures.clausal` | Holds the named profiles. |
| The facade | Exposes the scaffold facade names. |

The manifest is v2, with seven test modes.

## Verdict STATUS atoms (replacing the placeholder `required, permitted, not_applicable`)

`gg_data_protection_law_2017_s_42_breach_notification_status/2` maps the RESULT of `gg_breach_notifications_due/3` to one coarse atom:

| RESULT of query A | STATUS | Eligibility reading (#2) |
|---|---|---|
| `duties_due(LIST)` | `notification_duties_arise` | eligible: duties arise |
| `none_required` | `no_notification_duty` | ineligible |
| `not_a_personal_data_breach` | `not_a_personal_data_breach` | ineligible |
| `indeterminate([KEY])` | `facts_missing` | indeterminate |
| `needs_legal_review(REASON, CONTEXT)` | `referred_to_lawyer` | indeterminate (open-textured, handed to the user) |
| `input_problems(PROBLEMS)` | `input_rejected` | none, because the input is refused |

The bare atom `indeterminate` is never used as a STATUS. Only the arity-1 compound `indeterminate/1` exists, as a RESULT.

### Query RESULT atoms and compounds (the interface, verbatim)

**Query A, `gg_breach_notifications_due`**
- Bare atoms: `none_required`, `not_a_personal_data_breach`.
- Compound: `duties_due(LIST)`. LIST is exactly one of:
  - `[processor_notifies_controller]`
  - `[controller_keeps_written_record]`
  - `[controller_notifies_authority, controller_keeps_written_record]`
  - `[controller_notifies_authority, controller_keeps_written_record, controller_notifies_data_subject]`
  - `[controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step]`

**Query B, `gg_breach_authority_notice_time_and_form`**
- Bare atom: `not_a_personal_data_breach`.
- `notice_requirements_met(within_72_hours | later_than_72_hours_not_practicable)`.
- `notice_requirements_not_met(FAILURES)`. FAILURES is non-empty and ordered:
  - `not_in_writing`
  - `not_as_soon_as_practicable`
  - `later_than_72_hours_although_practicable`

**Query C, `gg_breach_authority_notice_content`**
- Bare atoms: `complete`, `not_a_personal_data_breach`.
- `missing_item(ITEM)`, where ITEM is one of:
  - `item_a_nature_of_breach`
  - `item_b_contact_point`
  - `item_c_likely_consequences`
  - `item_d_measures_taken_or_proposed`
  - `item_e_reasons_for_delay`

**Queries E and F (the period-end queries)**
- `period_end(date(Y, M, D), END_HOUR)`, with END_HOUR from 1 to 24.
- `drafters_reading(start_of_hour)`, the READING output of query F.

**Statuses**
- `indeterminate([KEY])`
- `needs_legal_review(open_textured(KEY, cite(CITATION)), [inputs_relied_on([KEY-unsure])])`
- `input_problems(PROBLEMS)`, where PROBLEMS holds:
  - `wrong_type(KEY)`
  - `duplicate_key(KEY)`
  - `unknown_key(KEY)`
  - `wrong_type(profile)`
  - `wrong_type(awareness_date)`
  - `wrong_type(awareness_hour)`

## Profile keys (seventeen, in root order)

Read ONLY with `profile_get/3`. Check presence first with `profile_has/2` or `profile_lacks/2`, then read the value.

| # | Key | Kind | Values | Read by |
|---|---|---|---|---|
| 1 | `personal_data_breach_occurred` | judgement (optional, cut-only) | true / false / unsure | A, B, C |
| 2 | `personal_data_breach` | judgement | true / false / unsure | A |
| 3 | `party_role` | crisp enum | controller / processor | A |
| 4 | `breach_unlikely_to_result_in_any_risk_to_significant_interests` | judgement | true / false / unsure | A |
| 5 | `breach_likely_to_pose_high_risk_to_significant_interests` | judgement | true / false / unsure | A |
| 6 | `appropriate_protection_measures_applied_to_affected_data` | judgement | true / false / unsure | A |
| 7 | `subsequent_measures_ensure_high_risk_no_longer_likely` | judgement | true / false / unsure | A |
| 8 | `communication_would_involve_disproportionate_effort` | judgement | true / false / unsure | A |
| 9 | `notification_given_in_writing` | crisp boolean | true / false | B |
| 10 | `notification_made_as_soon_as_practicable` | judgement | true / false / unsure | B |
| 11 | `hours_from_awareness_to_notification` | crisp integer, unit hours | 0 to 100000, both ends (added check) | B, C |
| 12 | `notification_within_72_hours_practicable` | judgement | true / false / unsure | B |
| 13 | `notification_describes_nature_of_breach` | crisp boolean | true / false | C |
| 14 | `notification_gives_contact_point` | crisp boolean | true / false | C |
| 15 | `notification_describes_likely_consequences` | crisp boolean | true / false | C |
| 16 | `notification_describes_measures_taken_or_proposed` | crisp boolean | true / false | C |
| 17 | `notification_explains_reasons_for_delay` | crisp boolean | true / false | C |

There is no date key in the profile, and no money key. Queries E and F take arguments, not a PROFILE:
- `AWARE` (argument name `awareness_date`): a ground `date(Year, Month, Day)` term, in UTC.
- `AWARENESS_HOUR` (argument name `awareness_hour`): an integer from 0 to 23, in UTC.

## Citation-key atoms (canonical lexicon; never shortened, never invented)

**s 111(1)**
- `gg_dp_law_2017_s_111_p_1_def_personaldatabreach`

**s 42**
- `gg_dp_law_2017_s_42_p_1`, `gg_dp_law_2017_s_42_p_1_a`, `gg_dp_law_2017_s_42_p_1_b`
- `gg_dp_law_2017_s_42_p_2`, `gg_dp_law_2017_s_42_p_2_a`, `gg_dp_law_2017_s_42_p_2_b`
- `gg_dp_law_2017_s_42_p_3`, `gg_dp_law_2017_s_42_p_3_a`, `gg_dp_law_2017_s_42_p_3_b`, `gg_dp_law_2017_s_42_p_3_c`, `gg_dp_law_2017_s_42_p_3_d`, `gg_dp_law_2017_s_42_p_3_e`
- `gg_dp_law_2017_s_42_p_4`
- `gg_dp_law_2017_s_42_p_5`
- `gg_dp_law_2017_s_42_p_6`

**s 43**
- `gg_dp_law_2017_s_43_p_1`
- `gg_dp_law_2017_s_43_p_3`, `gg_dp_law_2017_s_43_p_3_a`, `gg_dp_law_2017_s_43_p_3_b`, `gg_dp_law_2017_s_43_p_3_c`
- `gg_dp_law_2017_s_43_p_5`

All are listed in `citation_vocabulary`. Regulation 1182/71 has no citation output, because queries E and F carry no CITATIONS. It is recorded in NOTES.md and in the manifest sources only.

## Public predicates

### Queries

- `gg_breach_notifications_due(Profile, Result, Citations)`: query A. It gives the duties of one party for one breach under ss 42(1), 42(2), 42(5), 42(6), 43(1), 43(3) and 43(5), with s 111(1) personal data breach. It runs the input check, then K1 to K3, then steps 1 to 5n. Citations are per step, for example:
  - `none_required` cites s 111(1) def, s 42(1), s 42(2), s 42(6) and s 43(1);
  - `[processor_notifies_controller]` cites s 42(1), s 42(1)(a) and s 42(1)(b).
- `gg_breach_authority_notice_time_and_form(Profile, Result, Citations)`: query B. It tests the form and time of the s 42(2) notice. Every final RESULT cites s 42(2), s 42(2)(a) and s 42(2)(b).
- `gg_breach_authority_notice_content(Profile, Result, Citations)`: query C. It tests the content under s 42(3)(a) to (e) and s 42(4).
  - `complete` cites s 42(3), s 42(3)(a) to (e) and s 42(4).
  - `missing_item(X)` cites s 42(3) and s 42(3)(x).
- `gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, Problems)`: query D. It is the typed input check against `input_contract`, with exactly one solution, and it never raises. There is no citation.
- `gg_breach_authority_notice_period_end(Aware, AwarenessHour, PeriodEnd)`: query E. It is the deadline (#15) and the order's own legal end of the 72 hours of s 42(2)(b), the end_of_hour reading. It gives `period_end(Aware + 3 days, AwarenessHour + 1)` or `input_problems(...)`. Its basis is s 42(2)(b), with 1182/71 Art 3 by analogy.
- `notification_period_end_other_reading(Aware, AwarenessHour, Reading, PeriodEnd)`: query F. It is the start_of_hour precaution under s 42(2)(b), and it is not a legal end. `Reading` is always `drafters_reading(start_of_hour)`.

### Facade (scaffold names kept)

- `decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, Verdict)`: `Verdict = gg_data_protection_law_2017_s_42_breach_notification_verdict(Result, Citations)`, where Result and Citations are exactly those of query A. It gives one solution, and the citations come from query A's step.
- `gg_data_protection_law_2017_s_42_breach_notification_status(Profile, Status)`: the STATUS atom of the table above, taken from query A's RESULT. One clause per RESULT shape, with the ground status in the head (C17).
- `gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Checklist)`: the justification (#7). It returns five `item(DutyId, Status, cite(Key))` in the fixed duty order. It is built with `eval_requirements/4` over the closure `duty_requirement`.
  - **The requirement head.** `duty_requirement(DutyId, Profile, Status, Citation)`, with RequirementId FIRST.
  - **Status values:**
    - `met`: the duty is in `duties_due(LIST)`;
    - `unmet(not_due)`: the duty is not in the list, or the RESULT is `none_required`;
    - `unmet(not_a_personal_data_breach)`: under K1;
    - `unknown([Key])`: under `indeterminate([Key])`, or under `needs_legal_review(open_textured(Key, _), _)`, naming the referred key;
    - under `input_problems(_)`, the checklist is `[]`.
  - **Item citations:**

    | Duty | Citation |
    |---|---|
    | `processor_notifies_controller` | `gg_dp_law_2017_s_42_p_1` |
    | `controller_notifies_authority` | `gg_dp_law_2017_s_42_p_2` |
    | `controller_keeps_written_record` | `gg_dp_law_2017_s_42_p_6` |
    | `controller_notifies_data_subject` | `gg_dp_law_2017_s_43_p_1` |
    | `controller_publishes_notice_or_equivalent_step` | `gg_dp_law_2017_s_43_p_5` |

  - Every item carries a citation, met items included.
- `gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, Key, Value, Verdict)`: counterfactual.
  - It replaces or adds `attribute(Key, Value)` with `profile_set/3`, then calls the decide predicate.
  - It gives the same Verdict shape as the decide predicate, with one solution. An override that creates a bad value surfaces as `input_problems`.
- `gg_data_protection_law_2017_s_42_breach_notification_fixture(Name, Profile)` and `gg_data_protection_law_2017_s_42_breach_notification_period_fixture(Name, Aware, AwarenessHour)` (in `fixtures.clausal`): named profiles and arguments. There is at least one per ladder step, plus these boundaries:
  - hours 72, 73, 0, 100000 and 100001;
  - 28 February 2027 to 3 March;
  - 29 February 2028;
  - 31 December 2026, hour 23;
  - 28 December 9999 and 29 December 9999;
  - hours 0, 23 and 24.

### Result constructors (exported, never called as queries)

`duties_due/1`, `notice_requirements_met/1`, `notice_requirements_not_met/1`, `missing_item/1`, `period_end/2`, `drafters_reading/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `inputs_relied_on/1`, `provenance/2`.

## Planned reuse (manifest `uses:`)

**`formalize_lib`**
- `profile_get/3`, `profile_has/2` and `profile_lacks/2`: all profile reads.
- `profile_set/3`: what_if.
- `eval_requirements/4`, `item/3`, `unmet/1`, `unknown/1` and `attribute/2`: the checklist.
- `memberd/2`: duty membership in the checklist.
- Not used: `check_tri/4` and `assess/6`. The ladders have a precedence that differs from a flat Kleene checklist, the cut-only key, and idle keys. The ladders read judgement values directly and do not clone `check_tri`. The decision is a mapping of query A's RESULT, not an all-met aggregation.

**`library(datetime)`** (native date logic)
- `timedelta/3` and `date_add/3`, through the `date/4` constructor (`date(Y, M, D, Object)`), add 2 or 3 calendar days.
- The result's Y, M and D are read back through `date/4`.
- If the build does not support `date/4` in that mode, `date_string_iso/2` is used. Hand-rolled day counts are never used.
- `date/4` is only called after validity has been proven, so the call never raises.

**`kit/deadline_lib`**
- `month_last_day/3`: validates the day of `AWARE`, including leap years, without raising, before any datetime object is built.

**`validate_props`** (tests)
- `prop_totality/3` and `prop_determinism/3`: exactly one solution per query over the fixture generators.
- `prop_citation_complete/3`: every final RESULT has non-empty citations from `citation_vocabulary`; non-final results have `[]`.
- `prop_boundary_coverage/2`: the hours 72/73 and 100000/100001, the awareness hours 23/24, and the 9999 limit.
- `prop_missing_key_coverage/3`.
- `run_props/1`.

No `_common` family-backbone predicate is needed for the deontic family here. The kit has no hour-period module, so this stays local (noted in NOTES.md as likely to recur).

## Slice: `gg_data_protection_law_2017_s_42_breach_notification.clausal`

The slice is self-contained. It imports `formalize_lib`, `library(datetime)` and `kit/deadline_lib` by name and arity. No `!`, `->` or `*->` is used, and each verdict is ground in a clause head with one clause per disjoint route.

### Statutory VALUE facts it owns

These are declared once and read with `#Name`. No figure is inlined.

| Constant | Value | Basis |
|---|---|---|
| `authority_notice_period_hours` | 72 | s 42(2)(b), s 42(3)(e) |
| `hours_per_day` | 24 | Period days = `#authority_notice_period_hours // #hours_per_day` = 3. Hour 0 under the other reading uses period days − 1. |
| `hours_from_awareness_upper_bound` | 100000 | added input check |
| `latest_awareness_hour` | 23 | added input check |
| `earliest_calendar_year` | 1 | date representation |
| `latest_calendar_year` | 9999 | date representation |
| `last_refused_days_of_latest_year` | 29 to 31 December | AWARE in this range is refused, because the third following day exceeds the latest year |

The input contract is held as facts:
- `input_contract_key(Position, Key, Type)` for the seventeen keys, with Type one of `judgement`, `role`, `hours` and `boolean`;
- `judgement_value/1`: true, false, unsure;
- `boolean_value/1`: true, false;
- `role_value/1`: controller, processor.

The slice also holds:
- `referral_citation(Key, CitationAtom)` for the nine judgements;
- `item_key(Letter, Key, ItemAtom, CitationAtom)` for items a to e;
- `duty_citation(DutyId, CitationAtom)` for the checklist.

### Rules and requirements (in order)

**1. Input check `..._input_problems/2`**
- **The profile shape.** The profile is an attribute list. Each element is tested only after `is_list/1` has succeeded on a proper list, and after `nonvar` on every element.
- **Duplicates.** A contract key that appears more than once gives `duplicate_key(KEY)`. Duplicates are counted with `==` and their values are not read.
- **Wrong types.** Otherwise `wrong_type(KEY)` is given for a bad value, including an unbound value.
- **Hours.** For hours, the value must satisfy `integer/1`, `>= 0` and `=< #hours_from_awareness_upper_bound`.
- **Unknown keys.** Then `unknown_key(KEY)` is given once per non-contract key, by identity `==` at first occurrence. Variable keys are allowed. Unknown values are never checked.
- **Bad profiles.** A non-list, a partial list, or a list with a bad element gives `[wrong_type(profile)]`.
- **Determinism.** The check uses `findall` and `\+`, has no cut, and yields exactly one solution.

**2. Shared breach key, steps K1, K2 and K3**
- **K1.** If K is false, the RESULT is `not_a_personal_data_breach` with `[cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]`.
- **K2.** If K is absent or true, the RESULT is the ladder's RESULT.
- **K3.** If K is unsure, the ladder is run as if K were absent:
  - `indeterminate([KEY])` passes through;
  - anything else becomes `needs_legal_review(open_textured(personal_data_breach_occurred, cite(...def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred-unsure])])` with `[]` citations.
- **Shared by A, B and C.** Each profile query is `run_input_check`, then `apply_shared_breach_key(LadderClosure, Profile, Result, Citations)`. This helper is local to the slice.

**3. Ladder A**
- **Steps.** The steps run in order: 1, 2, 3, 4a, 4b, then 5a to 5n.
- **Helpers.**
  - `high_risk_idle(Profile)`: EC is false, and EA or EB is true.
  - `value_not_true(Profile, Key)`: the key is absent, false or unsure.
- **Encoding.** Each step is a clause guarded by the failure of the earlier conditions, which makes the ladder disjoint.
- **Step 5n** has three disjoint clauses:
  - HR true and EC true;
  - HR true and EC, EA and EB all false;
  - the default: HR false, or HR idle, or HR true with EC false and (EA or EB) true.

**4. Ladder B**
- **Steps.** 1 (W), 2 (SP), 3a, 3b, 3c (H absent), 4a, 4b, 4c (H `=< #authority_notice_period_hours`), and 5a to 5e (H `> #authority_notice_period_hours`).
- **Building FAILURES.** FAILURES is built by `failure_list(Profile, HoursBeyond, Failures)`. It appends, in this fixed order:
  - `not_in_writing` if W is false;
  - `not_as_soon_as_practicable` if SP is false;
  - `later_than_72_hours_although_practicable`, only when H is beyond the limit and FE is true.
  
  The list is built deterministically, with each element added by a clause pair that has disjoint guards.

**5. Ladder C**
- **Step 1.** Items a to d come first. At the first item that is not true, the RESULT is `missing_item(ITEM)` if the key is false, or `indeterminate([KEY])` if it is absent.
- **Steps 2 to 6.** Then:
  - IE true gives `complete`;
  - H absent gives `indeterminate([hours_from_awareness_to_notification])`;
  - H `=< 72` gives `complete`;
  - IE absent gives `indeterminate([notification_explains_reasons_for_delay])`;
  - otherwise the RESULT is `missing_item(item_e_reasons_for_delay)`.

**6. Period-end argument check `period_argument_problems(Aware, AwarenessHour, Problems)`**
- **AWARE.** `wrong_type(awareness_date)` unless all of these hold:
  - `ground(Aware)`;
  - `Aware = date(Y, M, D)` with integers;
  - `Y` between `#earliest_calendar_year` and `#latest_calendar_year`;
  - `M` from 1 to 12;
  - `D` from 1 to the result of `month_last_day(Y, M, Last)`;
  - and not (Y = 9999, M = 12, D >= 29).
- **AWARENESS_HOUR.** Then `wrong_type(awareness_hour)` unless `integer(AwarenessHour)` and 0 `=< AwarenessHour =< #latest_awareness_hour`.
- **Robustness.** The check never raises, because the type tests come before any arithmetic.

**7. Query E**
- **Input problems.** If there are problems, the answer is `input_problems(Problems)`.
- **Otherwise.** The answer is `period_end(Day, EndHour)`:
  - Day = `add_calendar_days(Aware, PeriodDays)`, using datetime `timedelta/3` and `date_add/3`;
  - EndHour = AwarenessHour + 1.

**8. Query F**
- **The READING output.** READING is always `drafters_reading(start_of_hour)`.
- **Input problems.** These are the same as for query E.
- **Hours 1 to 23.** The end is `period_end(Aware + PeriodDays, AwarenessHour)`.
- **Hour 0.** The end is `period_end(Aware + (PeriodDays − 1), 24)`.

### Verdict atoms of this slice

All the RESULT atoms and compounds listed above, plus the facade STATUS atoms:
- `notification_duties_arise`
- `no_notification_duty`
- `not_a_personal_data_breach`
- `facts_missing`
- `referred_to_lawyer`
- `input_rejected`

### Predicates shared with another slice (belong in `kernel.clausal`)

None. This is the only determination slice. The kernel keeps its scaffold floor unchanged. `apply_shared_breach_key` would move to the kernel only if a second breach slice were later added to this package.

### Tests planned (seven modes, v2 manifest)

- **Per-rule unit tests.** One per ladder step of A, B and C, plus K1, K2 and K3 on each profile query.
- **Input-check tests.** Duplicate keys, variable keys, an unbound profile, a partial list, hours of 100001, a float, the string "true", and unsure on a boolean.
- **Period-end tests.** Month ends, year ends, leap days, hours 0, 23 and 24, and the 9999 refusal.
- **Property tests.** Exactly one solution per call, and F's end exactly one hour before E's.
- **Negative tests.** Each is paired with a positive test over the same case.
- **Result collection.** Results are collected with `findall` and their length is checked as 1, never suppressed with `once/1`.
