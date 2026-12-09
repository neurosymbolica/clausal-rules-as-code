# SIGNATURE — gg/gg_data_protection_law_2017_s_42_breach_notification

## Public query surface

`decide_gg_data_protection_law_2017_s_42_breach_notification(PROFILE, gg_data_protection_law_2017_s_42_breach_notification_verdict(STATUS, CITATIONS))` wraps query (A), `gg_breach_notifications_due/3`. Its CITATIONS are exactly that query's CITATIONS.

`gg_data_protection_law_2017_s_42_breach_notification_status(PROFILE, STATUS)` gives the same STATUS.

PROFILE is an attribute list `[attribute(KEY, VALUE), ...]` over the seventeen keys below. It is read only with `formalize_lib:profile_get/3`, checking presence first and then value.

Totality and determinism: every public predicate yields exactly ONE solution for every term it is given. There are no cuts, no `->` and no `*->`. Ladders are written as clauses with disjoint guards, each later step carrying the negation of earlier steps through `\+`. The input check never fails and never raises.

There are no imported figures. Every statutory figure is declared once in the slice file with `:- constant_value/2` and read with `#Name`.

## Verdict STATUS atoms

These replace the placeholder set `{ required, permitted, not_applicable }`.

| STATUS | from RESULT of query (A) |
|---|---|
| `required` | `duties_due(LIST)` |
| `not_required` | `none_required` |
| `not_a_personal_data_breach` | `not_a_personal_data_breach` |
| `indeterminate` | `indeterminate([KEY])` |
| `needs_legal_review` | `needs_legal_review(open_textured(KEY, cite(C)), [inputs_relied_on([KEY-unsure])])` |
| `input_problems` | `input_problems(PROBLEMS)` |

The eligibility labels for the checklist engine are `labels(required, indeterminate, not_required)`.

## Result atoms and constructors (exported, never called as queries)

**Final atoms:**

- `none_required`
- `not_a_personal_data_breach`
- `complete`
- `within_72_hours`
- `later_than_72_hours_not_practicable`
- `after_72_hours`
- `start_of_hour`

**Duty atoms**, in this fixed order:

1. `processor_notifies_controller`
2. `controller_notifies_authority`
3. `controller_keeps_written_record`
4. `controller_notifies_data_subject`
5. `controller_publishes_notice_or_equivalent_step`

**Failure atoms**, in this fixed order:

1. `not_in_writing`
2. `not_as_soon_as_practicable`
3. `later_than_72_hours_although_practicable`

**Item atoms:**

- `item_a_nature_of_breach`
- `item_b_contact_point`
- `item_c_likely_consequences`
- `item_d_measures_taken_or_proposed`
- `item_e_reasons_for_delay`

**Constructors:**

- `duties_due/1`
- `notice_requirements_met/1`
- `notice_requirements_not_met/1`
- `missing_item/1`
- `period_end/2`
- `drafters_reading/1`
- `indeterminate/1`
- `needs_legal_review/2`
- `open_textured/2`
- `input_problems/1`
- `unknown_key/1`
- `wrong_type/1`
- `duplicate_key/1`
- `inputs_relied_on/1`
- `provenance/2`

The bare atom `indeterminate` is never written as a RESULT.

## Profile keys (seventeen, in root_exports / input_contract order)

| # | key | kind | values |
|---|---|---|---|
| 1 | `personal_data_breach_occurred` | judgement (optional, cut-only) | `true` / `false` / `unsure` |
| 2 | `personal_data_breach` | judgement | `true` / `false` / `unsure` |
| 3 | `party_role` | crisp enum | `controller` / `processor` |
| 4 | `breach_unlikely_to_result_in_any_risk_to_significant_interests` | judgement | `true` / `false` / `unsure` |
| 5 | `breach_likely_to_pose_high_risk_to_significant_interests` | judgement | `true` / `false` / `unsure` |
| 6 | `appropriate_protection_measures_applied_to_affected_data` | judgement | `true` / `false` / `unsure` |
| 7 | `subsequent_measures_ensure_high_risk_no_longer_likely` | judgement | `true` / `false` / `unsure` |
| 8 | `communication_would_involve_disproportionate_effort` | judgement | `true` / `false` / `unsure` |
| 9 | `notification_given_in_writing` | crisp boolean | `true` / `false` |
| 10 | `notification_made_as_soon_as_practicable` | judgement | `true` / `false` / `unsure` |
| 11 | `hours_from_awareness_to_notification` | crisp non_negative_integer, unit hours | integer from 0 to 100000 (the upper bound is an ADDED CHECK) |
| 12 | `notification_within_72_hours_practicable` | judgement | `true` / `false` / `unsure` |
| 13 | `notification_describes_nature_of_breach` | crisp boolean | `true` / `false` |
| 14 | `notification_gives_contact_point` | crisp boolean | `true` / `false` |
| 15 | `notification_describes_likely_consequences` | crisp boolean | `true` / `false` |
| 16 | `notification_describes_measures_taken_or_proposed` | crisp boolean | `true` / `false` |
| 17 | `notification_explains_reasons_for_delay` | crisp boolean | `true` / `false` |

There is no date key and no money key. The unit of the hours key is carried in its name (`hours_...`). Its spelling is fixed by the interface.

**Argument names.** These are not profile keys. They appear only in `wrong_type/1`:

- `awareness_date`: a `date(Year, Month, Day)` compound of three bare integers.
- `awareness_hour`: an integer from 0 to 23.
- `hours_elapsed`: an integer from 0 to 100000.
- `profile`: names a PROFILE that is not an attribute list.

## Citation-key atoms

These are the canonical lexicon scheme from `citation_vocabulary`. Never shorten them.

**Load-bearing (appear in answers):**

- `gg_dp_law_2017_s_111_p_1_def_personaldatabreach`
- `gg_dp_law_2017_s_42_p_1`
- `gg_dp_law_2017_s_42_p_1_a`
- `gg_dp_law_2017_s_42_p_1_b`
- `gg_dp_law_2017_s_42_p_2`
- `gg_dp_law_2017_s_42_p_2_a`
- `gg_dp_law_2017_s_42_p_2_b`
- `gg_dp_law_2017_s_42_p_3`
- `gg_dp_law_2017_s_42_p_3_a`
- `gg_dp_law_2017_s_42_p_3_b`
- `gg_dp_law_2017_s_42_p_3_c`
- `gg_dp_law_2017_s_42_p_3_d`
- `gg_dp_law_2017_s_42_p_3_e`
- `gg_dp_law_2017_s_42_p_4`
- `gg_dp_law_2017_s_42_p_5`
- `gg_dp_law_2017_s_42_p_6`
- `gg_dp_law_2017_s_43_p_1`
- `gg_dp_law_2017_s_43_p_3`
- `gg_dp_law_2017_s_43_p_3_a`
- `gg_dp_law_2017_s_43_p_3_b`
- `gg_dp_law_2017_s_43_p_3_c`
- `gg_dp_law_2017_s_43_p_5`

**Traceability only (in `citations.clausal`, never in an answer):**

- The deferred units: the s 42 and s 43 headings and NOTEs, s 42(6)(a) to (d), s 43(2) with (a) to (d), s 43(4), s 43(6), and the other s 111(1) definitions.
- The Regulation 1182/71 units: Art 1, Art 3(1), Art 3(2) opening words and (a), Art 3(3) and Art 3(4).

Atoms for these are taken verbatim from `_lexicon/citations.yaml`. Where an entry is absent, P2 flags it and does NOT invent one.

## Public predicates

**Facade:**

- `decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, Verdict)`: `Verdict = gg_data_protection_law_2017_s_42_breach_notification_verdict(Status, Citations)` from query (A). It cites the CITATIONS of the (A) answer.
- `gg_data_protection_law_2017_s_42_breach_notification_status(Profile, Status)`: the STATUS atom above. It cites as (A).
- `gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Checklist)`: the justification checklist, `[item(Id, Status, cite(Key)), ...]`, built by `formalize_lib:eval_requirements/4` with the slice's `requirement/4` closure.
  - Ids, in order: `personal_data_breach` (cite s_111_p_1_def_personaldatabreach), `processor_notifies_controller` (s_42_p_1), `controller_notifies_authority` (s_42_p_2), `controller_keeps_written_record` (s_42_p_6), `controller_notifies_data_subject` (s_43_p_1), `controller_publishes_notice_or_equivalent_step` (s_43_p_5).
  - Item status for a duty: `met` when the duty is in LIST; `unmet(not_due)` when the RESULT is final and the duty is not due; `unknown([Key])` when the RESULT is `indeterminate([Key])` or refers `Key`.
  - For an input problem, the checklist is `[]`.
- `gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, Key, Value, Status)`: the STATUS after replacing or adding `attribute(Key, Value)`. It is built with `query_combinators:what_if/5` and the closure `gg_data_protection_law_2017_s_42_breach_notification_status`. If `what_if/5` cannot take an attribute list, P2 uses `formalize_lib:profile_set/3`, then the status. It cites as (A).
- `gg_data_protection_law_2017_s_42_breach_notification_fixture(Name, Profile)`: the named fixtures from `fixtures.clausal`.
- `gg_data_protection_law_2017_s_42_breach_notification_fixture_expected(Name, Query, Answer)`: the expected answer for each fixture.

**Queries:**

- `gg_breach_notifications_due(Profile, Result, Citations)`: query (A), the duty list of ss 42(1), 42(2), 42(5), 42(6), 43(1), 43(3) and 43(5). It follows ladder (0), K1 to K3, and steps (1) to (5n). It cites the per-step citations of THE LIMBS.
- `gg_breach_authority_notice_time_and_form(Profile, Result, Citations)`: query (B), form and time under s 42(2), (2)(a) and (2)(b). Every final answer cites s_42_p_2, s_42_p_2_a and s_42_p_2_b.
- `gg_breach_authority_notice_content(Profile, Result, Citations)`: query (C), content under s 42(3)(a) to (e) and s 42(4).
  - `complete` cites s_42_p_3, s_42_p_3_a to s_42_p_3_e, and s_42_p_4.
  - `missing_item(I)` cites s_42_p_3 and the item's own paragraph.
- `gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, Problems)`: query (D), the input check of THE INPUT CHECK. It has no citation.
- `gg_breach_authority_notice_period_end(AwarenessDate, AwarenessHour, PeriodEnd)`: query (E), the deadline of s 42(2)(b). `PeriodEnd` is `period_end(date(Y, M, D), EndHour)`, with D three calendar days on and `EndHour = AwarenessHour + 1`, or `input_problems(Problems)`. It has no CITATIONS output.
- `notification_period_end_other_reading(AwarenessDate, AwarenessHour, Reading, PeriodEnd)`: query (F), s 42(2)(b) under the drafter's precaution.
  - `Reading` is always `drafters_reading(start_of_hour)`.
  - For hours 1 to 23, `PeriodEnd` is three days on at the awareness hour.
  - For hour 0, it is two days on at hour 24.
  - Otherwise, it is the input problems of (E).
- `notification_position(HoursElapsed, Position, Citations)`: query (G), the consequence side of the deadline.
  - `within_72_hours` cites `[cite(gg_dp_law_2017_s_42_p_2_b)]`.
  - `after_72_hours` cites `[cite(gg_dp_law_2017_s_42_p_2_b), cite(gg_dp_law_2017_s_42_p_3_e)]`.
  - Otherwise it is `input_problems([wrong_type(hours_elapsed)])` with `[]`.
- `reporting_obligation(Profile, Obligation, Citations)`: query (H), the reporting duties of s 42(1), (2), (5) and (6) alone. It follows (0), K1 to K3, and steps (1) to (5e). Its `none_required` cites s_111 def, s_42_p_1, s_42_p_2 and s_42_p_6.

## Planned reuse (manifest `uses:`)

- `formalize_lib`:
  - `profile_get/3`, `profile_has/2` and `profile_lacks/2`, for presence-first reads;
  - `eval_requirements/4`, for the checklist (never hand-rolled: lint R1);
  - `decide_labeled/3`, `item/3`, `unmet/1`, `unknown/1`, `attribute/2` and `memberd/2`;
  - `profile_set/3`, as the what-if fallback.
  - `check_tri/4` is NOT used for the ladders: the tri-valued ladder needs step-precise naming. This is noted so that the C15 lint does not flag the ladders as a clone.
- `kit/query_combinators`: `what_if/5`, for the facade what-if.
- `kit/deadline_lib`: `month_last_day/3`, for the Gregorian validity of AWARE. Leap-year rules come from it, not hand-rolled.
- `library(datetime)` (native datetime, required): `timedelta/3`, `date_add/3` and `date_string_iso/2`.
  - The calendar arithmetic of (E) and (F) is: build the date object with `date/4` (`date(Year, Month, Day, DateObject)`); add `timedelta(3, 0, Delta)`, or 2 days for hour 0 in (F); read the result fields back through `date/4`.
  - If `date/4` cannot run in reverse, P2 reads the fields back through `date_string_iso/2` at the answer boundary.
  - Day counting is never hand-rolled.
  - The 9999 refusal is applied BEFORE any arithmetic, so that no date after 31 December 9999 is ever built.
- `validate_props` (tests only):
  - `run_props/1`;
  - `prop_totality/3` and `prop_determinism/3`, for exactly-one-solution;
  - `prop_citation_complete/3`;
  - `prop_boundary_coverage/2`, for hours 72/73, 0/100000/100001, awareness hours 0/23/24, and dates 28 Feb/29 Feb/9999-12-28/9999-12-29;
  - `prop_missing_key_coverage/3`.
- `_common`: no family backbone predicate is used. The K1 to K3 shared-key wrapper is a candidate for a future `_common` breach backbone (see NOTES).

## Module layout (kept as scaffolded)

`kernel` -> `citations` -> `parameters` -> `gg_data_protection_law_2017_s_42_breach_notification` -> `queries` -> `fixtures` -> package facade.

- **`kernel.clausal`**: the shared floor only. It holds the value-type predicates `judgement_value/1` (`true`, `false`, `unsure`), `boolean_value/1` (`true`, `false`) and `role_value/1` (`controller`, `processor`). The slice's input check uses them, and so do the fixture and test generators. There is no domain logic.
- **`citations.clausal`**: `citation_vocabulary` facts for every key above, each with its pinned unit id (for example `guernsey-dpl-2017-s42#s42_p2_b`), its source label and its traceability-only flag.
- **`parameters.clausal`**: source metadata only:
  - the text pin (consolidated v.0019, not authoritative, held by HM Greffier);
  - the amendment dates 2026-12-01, 2026-12-05 and 2026-12-08.
  - It holds NO statutory figure. The figures live in the slice.
- **`queries.clausal`**: re-exports the eight query predicates under their interface names. It holds no logic.
- **`fixtures.clausal`**: named profiles, one or more per ladder step of every query, plus the boundary cases, each with its expected answer.
- **Facade**: the decide, status, checklist, what-if and fixture predicates above.

## Slice: gg_data_protection_law_2017_s_42_breach_notification.clausal

This slice is self-contained for ss 42 and 43 together with the s 111(1) definition of personal data breach. It owns all eight queries.

### Statutory VALUE facts owned here (`:- constant_value/2`, read with `#Name`)

- `breach_notice_limit_hours` = 72 (s 42(2)(b) and s 42(3)(e); the limit is inclusive, so `Hours =< #breach_notice_limit_hours` is within).
- `hours_upper_bound` = 100000 (the ADDED CHECK on the hours key and on `hours_elapsed`).
- `awareness_hour_maximum` = 23.
- `period_calendar_day_offset` = 3 (72 hours equal three calendar days, used for (E), and for (F) at hours 1 to 23).
- `other_reading_hour_zero_day_offset` = 2 (for (F) at hour 0, with end hour 24).
- `period_end_hour_offset` = 1 (the own end is `AwarenessHour + 1`).
- `earliest_supported_year` = 1.
- `latest_supported_year` = 9999.
- `latest_refused_day_window_start` = 29 (with month 12 and year 9999: the refusal of 29 to 31 December 9999).

### Rules / requirements

1. **Input check (D).**
   - Not a proper attribute list (unbound, partial, an unbound element, or a non-`attribute/2` element) gives `[wrong_type(profile)]`.
   - Otherwise, for each contract key in key order: `duplicate_key(K)` if it occurs more than once (its values are not read), else `wrong_type(K)` if the value is outside its type (an unbound value included).
   - Then `unknown_key(K)` for each non-contract key, compared by `==` identity, in order of first occurrence. Its value is never checked.
2. **Shared key, steps K1 to K3.** A wrapper `shared_breach_key_answer(Profile, LadderAnswer, Answer, Citations)` used by (A), (B), (C) and (H):
   - K1: false gives `not_a_personal_data_breach` with the s_111 def citation.
   - K2: absent or true gives the ladder's answer unchanged.
   - K3: unsure keeps a ladder `indeterminate([K])`. Every other ladder answer becomes `needs_legal_review(open_textured(personal_data_breach_occurred, cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred-unsure])])` with `[]`.
3. **Duty ladder (A).**
   - Steps (1) to (4b): breach, then role, then processor.
   - Steps (5a) to (5n): controller. They include the 'high risk idle' guard (exception (c) false and (a) or (b) true). Missing keys are named in the order UR, HR, EC, EA, EB. Referrals follow in the order B, UR, HR, EA, EB, EC.
   - The final lists are exactly the five lists of the interface.
4. **Form and time ladder (B).**
   - Steps (1) to (5e).
   - FAILURES is built in the fixed order. `later_than_72_hours_although_practicable` is added only when the hours are 73 or more.
5. **Content ladder (C).** Steps (1) to (6). The first item not true among (a) to (d) decides first; then IE true; then the hours; then IE.
6. **Period end (E).** Step (0): the argument checks, AWARE first. Step (1): native date arithmetic, with no weekend or holiday shift.
7. **Other-reading end (F).** The same checks as (E), always with READING. Steps (1) and (2) as in the interface.
8. **Position (G).** Step (0): the type check. Steps (1) and (2): the hours against `#breach_notice_limit_hours`.
9. **Reporting ladder (H).** Steps (1) to (5e). It reads only B, R and UR.
10. **Checklist requirement** `requirement(RequirementId, Profile, Status, Citation)`. The RequirementId comes first. It projects the (A) answer onto the six checklist ids. There are exactly three mutually exclusive clauses per status class: met, unmet and unknown.

### Verdict atoms

This slice produces every result atom and constructor listed above. The facade maps them to the STATUS atoms.

### Predicates shared with another slice

None. This is the only slice. Only the value-type predicates in `kernel.clausal` are shared, with the fixtures and test generators.

## Determinism discipline

- Each ladder step is one clause.
- Its guard holds the step's condition plus `\+` of every earlier step's condition, so exactly one clause fires per profile.
- Ground results are folded into clause heads (lint C17).
- Lists such as FAILURES are built by a deterministic accumulator with one clause per present/absent case.
- `profile_get/3` is called only after the input check has returned `[]`, so a key has at most one value.
- Tests use `findall/3` plus `length(Answers, 1)` on every query to refute a duplicate solution.

## Tests (seven modes, per rule)

1. **Per-step unit tests.** One test per ladder step of (A), (B), (C), (E), (F), (G) and (H), each asserting the answer and its CITATIONS as a set.
2. **Boundary tests.**
   - Hours 72/73 and 0/100000/100001.
   - Awareness hours 0, 23, 24 and -1.
   - Dates 2024-02-28 (leap year), 2026-02-29 (invalid), 2026-12-30 (year end) and 9999-12-28 against 9999-12-29.
3. **Missing-key tests.** One test per key that each ladder names.
4. **Unsure and referral tests.** These include all of K3 and the ordering of B against UR.
5. **Input-problem tests.** Duplicates, unknown keys (unbound and repeated), partial lists, and bad values.
6. **Totality and determinism properties** over generated profiles, using `validate_props`.
7. **Agreement properties.**
   - (H) against (A), per reading (22).
   - (G) against the hours test of (B) and (C).
   - (F) is exactly one hour before (E).
   - The shared key, absent or true, never moves an answer.
