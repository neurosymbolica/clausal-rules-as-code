# SIGNATURE — je/je_data_protection_law_2018_art_20_breach_notification

This is the authoring plan for the later phases. Package prefix: `je_data_protection_law_2018_art_20_breach_notification_`.

Files and modules are kept exactly as scaffolded:

- `kernel.clausal`
- `citations.clausal`
- `parameters.clausal`
- `breach_notification_verdict.clausal`
- `queries.clausal`
- `fixtures.clausal`
- the package facade
- `tests/`

Seven test modes; v2 manifest.

## Public query surface

Six contract queries plus the input check, all with EXACTLY ONE solution per call (COUNTING):

- `breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations)`
- `notification_obligation(Profile, Obligation)`
- `authority_notification_content_check(Profile, Result)`
- `data_subject_communication_check(Profile, Result)`
- `authority_notification_period_end(AwarenessDate, AwarenessHour, PeriodEnd)`
- `notification_period_end_other_reading(AwarenessDate, AwarenessHour, Reading, PeriodEnd)`
- `je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems)`

The scaffold facade predicates wrap the verdict over a request term `notification_request(Profile, HoursElapsed)`:

- `decide_breach_notification_verdict/2`
- `breach_notification_verdict_status/2`
- `breach_notification_verdict_checklist/2`
- `je_data_protection_law_2018_art_20_breach_notification_what_if/4`
- the fixtures

Totality: every query yields exactly one answer for every input, including malformed ones. Malformed input gives `input_problems(...)`. Determinism: the route clauses are mutually exclusive.

Imported figures: none. The only statutory figure, 72, is declared once in the verdict slice.

## Verdict STATUS atoms

These replace the placeholder `{ required, permitted, not_applicable }`.

**VERDICT** (`breach_notification_verdict/4`, facade status), final values:

- `eligible`
- `ineligible`
- `notification_requirement_not_met(in_writing | without_undue_delay | reasons_for_delay)`
- `not_a_personal_data_breach`

**VERDICT**, non-final values:

- `indeterminate([Key])`
- `needs_legal_review(open_textured(Key, cite(CitationKey)), Context)`
- `input_problems(Problems)`

**OBLIGATION** (`notification_obligation/2`) is one of:

- a three-term controller list;
- the processor list `[notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]`;
- the bare atom `not_a_personal_data_breach`;
- `indeterminate/1`;
- `needs_legal_review/2`;
- `input_problems/1`.

The duty constructors are:

- `no_notification_required/1`
- `notify_supervisory_authority/1`
- `notify_controller/1`
- `document_breach/1`
- `communicate_to_data_subject/1`
- `no_communication_required/1`
- `public_communication_or_similar_measure/1`

**RESULT** (the content checks) is one of:

- `all_requirements_met`
- `not_a_personal_data_breach`
- `requirements_not_met(Items)`
- `information_to_follow_in_phases(Items)` (notification check only)
- `indeterminate/1`, `needs_legal_review/2` or `input_problems/1`

The item atoms are:

- Notification: `nature_of_breach`, `categories_and_approximate_numbers`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`.
- Communication: `without_undue_delay`, `nature_of_breach_in_clear_and_plain_language`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`.

**PERIOD_END** is `period_end(date(Year, Month, Day), EndHour)` or `input_problems(Problems)`. **READING** is always `drafters_reading(start_of_hour)`.

**PROBLEMS** items are:

- `duplicate_key/1`
- `wrong_type/1`
- `unknown_key/1`
- `contradictory_inputs/1`

The non-key names used in `wrong_type/1` are `profile`, `hours_elapsed`, `awareness_date` and `awareness_hour`.

Result constructors are exported and never called as queries:

- the seven duty constructors above;
- `notification_requirement_not_met/1`, `period_end/2`, `drafters_reading/1`;
- `requirements_not_met/1`, `information_to_follow_in_phases/1`;
- `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`;
- `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `contradictory_inputs/1`.

The atoms `true` and `false` are never listed in `verdict_vocabulary` or `root_exports`.

## Profile keys

PROFILE is `[attribute(Key, Value), ...]`, read ONLY with `profile_get/3`, `profile_has/2` and `profile_lacks/2`. Every key is optional and none is defaulted. There are TWENTY-SEVEN keys, listed here in root_exports / input_contract order. That order is load-bearing for MISSING_KEYS and PAIRS.

| # | Key | Type | Source |
|---|---|---|---|
| 1 | `personal_data_breach_occurred` | judgement (true/false/unsure), OPTIONAL gate | Art 1(1) def |
| 2 | `breach_unlikely_to_result_in_risk` (J1) | judgement | Art 20(1) |
| 3 | `breach_likely_to_result_in_high_risk` (J2) | judgement | Art 20(6) |
| 4 | `delay_justified_by_reasons` | judgement | Art 20(2) |
| 5 | `party_role` | enumeration: `controller`, `processor` | Art 20 / Art 22(1)(g) |
| 6 | `notification_made_without_undue_delay` | judgement | Art 20(1) |
| 7 | `notification_accompanied_by_reasons_for_delay` | crisp (true/false) | Art 20(2) |
| 8 | `notification_made_in_writing` | crisp | Art 20(1) |
| 9 | `supervisory_authority_decision_on_communication` (AUTHORITY) | enumeration: `no_decision`, `required_communication`, `decided_point_a_condition_met`, `decided_point_b_condition_met`, `decided_point_c_condition_met` | Art 20(8) |
| 10 | `proportionate_protection_measures_applied_to_affected_data` (A) | judgement | Art 20(7)(a) |
| 11 | `subsequent_measures_ensure_high_risk_no_longer_likely` (B) | judgement | Art 20(7)(b) |
| 12 | `communication_would_involve_disproportionate_effort` (C) | judgement | Art 20(7)(c) |
| 13 | `notification_describes_nature_of_breach` | crisp | Art 20(3)(a) |
| 14 | `notification_gives_categories_and_approximate_numbers` | crisp | Art 20(3)(a) |
| 15 | `categories_and_approximate_numbers_possible` | judgement | Art 20(3)(a) |
| 16 | `notification_gives_contact_point` | crisp | Art 20(3)(b) |
| 17 | `notification_describes_likely_consequences` | crisp | Art 20(3)(c) |
| 18 | `notification_describes_measures_taken_or_proposed` | crisp | Art 20(3)(d) |
| 19 | `notification_describes_mitigation_measures` | crisp | Art 20(3)(d) |
| 20 | `mitigation_measures_appropriate` | judgement | Art 20(3)(d) |
| 21 | `information_not_possible_to_provide_at_the_same_time` | judgement | Art 20(4) |
| 22 | `communication_made_without_undue_delay` | judgement | Art 20(6)(a) |
| 23 | `communication_describes_nature_in_clear_and_plain_language` | judgement | Art 20(6)(b) |
| 24 | `communication_gives_contact_point` | crisp | Art 20(6)(c)+(3)(b) |
| 25 | `communication_describes_likely_consequences` | crisp | Art 20(6)(c)+(3)(c) |
| 26 | `communication_describes_measures_taken_or_proposed` | crisp | Art 20(6)(c)+(3)(d) |
| 27 | `communication_describes_mitigation_measures` | crisp | Art 20(6)(c)+(3)(d) |

There are thirteen judgements, twelve crisp keys and two enumerations. No money and no measured quantities live in PROFILE.

The arguments that are NOT profile keys are:

- `HoursElapsed`: a non-negative integer, whole hours with a partial hour rounded UP. Its name is `hours_elapsed`.
- `AwarenessDate`: a `date(Year, Month, Day)` term with bare integers, the UTC calendar day of awareness. Its name is `awareness_date`.
- `AwarenessHour`: an integer 0..23, the UTC clock hour of awareness. Its name is `awareness_hour`.

There are no attested outside facts. Values are never strings or Python booleans.

## Citation-key atoms

These are registered in `citations.clausal` (`citation_vocabulary`). They use the canonical lexicon scheme and are never shortened.

**Emitted in answers:**

- `je_dp_law_2018_art_20_p_1`
- `je_dp_law_2018_art_20_p_2`
- `je_dp_law_2018_art_20_p_3_a`
- `je_dp_law_2018_art_20_p_3_d`
- `je_dp_law_2018_art_20_p_4`
- `je_dp_law_2018_art_20_p_5`
- `je_dp_law_2018_art_20_p_6`
- `je_dp_law_2018_art_20_p_6_a`
- `je_dp_law_2018_art_20_p_6_b`
- `je_dp_law_2018_art_20_p_7`
- `je_dp_law_2018_art_20_p_7_a`
- `je_dp_law_2018_art_20_p_7_b`
- `je_dp_law_2018_art_20_p_7_c`
- `je_dp_law_2018_art_20_p_8`
- `je_dp_law_2018_art_22_p_1_g`
- `je_dp_law_2018_art_1_p_1_def_personaldatabreach`

**Registered for traceability and the checklist view, never emitted by the six queries:**

- `je_dp_law_2018_art_20_p_3`
- `je_dp_law_2018_art_20_p_3_b`
- `je_dp_law_2018_art_20_p_3_c`
- `je_dp_law_2018_art_20_p_6_c`
- `je_dp_law_2018_art_22_p_1`
- `je_dp_law_2018_art_1_p_1_def_authority`
- `eu_regulation_1971_1182_article_3` (counting reading)

Each registry row carries:

- the pinned unit id (for example `jersey-dpl-2018-art20#art20_p1`, `31971R1182#parag_003.001`);
- the consolidated-version label ('Showing the law from 2 October 2026 to Current');
- the fetch date (2026-11-27, or 2026-11-05 for the Formex extract).

## Public predicates (one line each)

- `breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations)`: scores the controller's Art 20(1) notification to the Authority through steps V0–V5. It returns one VERDICT and its CITES. Cites `je_dp_law_2018_art_20_p_1`, `je_dp_law_2018_art_20_p_2`, `je_dp_law_2018_art_1_p_1_def_personaldatabreach`.
- `notification_obligation(Profile, Obligation)`: returns the duties of a controller (three terms in article order) or a processor (one term), through steps O0–O6. Cites Art 20(1), (5), (6), (7), (7)(c), (8) and Art 22(1)(g).
- `authority_notification_content_check(Profile, Result)`: checks a notification against Art 20(3)(a)–(d) and Art 20(4), through steps N0–N5. Cites `je_dp_law_2018_art_20_p_3_a`, `_p_3_d`, `_p_4`.
- `data_subject_communication_check(Profile, Result)`: checks a communication against Art 20(6)(a)–(c), through steps S0–S3. Cites `je_dp_law_2018_art_20_p_6_a`, `_p_6_b`, `_p_3_d`.
- `authority_notification_period_end(AwarenessDate, AwarenessHour, PeriodEnd)`: the own legal end of the 72 hours. That is day +3 at `AwarenessHour + 1` UTC, through steps P0–P1. Cites Art 20(1), with Reg 1182/71 Art 3 as the counting reading.
- `notification_period_end_other_reading(AwarenessDate, AwarenessHour, Reading, PeriodEnd)`: the end counted from the start of the hour of awareness, through steps R0–R2. It is exactly one hour earlier. `Reading` is `drafters_reading(start_of_hour)`. Cites Art 20(1) (drafter's reading).
- `je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems)`: the typed input check, which never fails. Cites the input contract.
- `decide_breach_notification_verdict(Request, je_data_protection_law_2018_art_20_breach_notification_verdict(Verdict, Citations))`: facade over `breach_notification_verdict/4` for `Request = notification_request(Profile, HoursElapsed)`. Cites Art 20(1), (2).
- `breach_notification_verdict_status(Request, Verdict)`: facade that returns the VERDICT only. Cites Art 20(1), (2).
- `breach_notification_verdict_checklist(Request, Checklist)`: an explanatory checklist of `item(RequirementId, Status, cite(Key))` built with `eval_requirements/4`. It is for display only and is NEVER used to decide the verdict. Cites Art 20(1), (2).
- `je_data_protection_law_2018_art_20_breach_notification_what_if(Request, Key, Value, Verdict)`: the verdict after overriding one profile key, via `what_if/5`. Cites as the verdict.
- Fixtures: `fixture(Name, Request)` and `expected_verdict(Name, Verdict, Citations)` in `fixtures.clausal`, plus obligation, content and period fixtures with their expectations.

If Request is not `notification_request(Profile, HoursElapsed)`, the facade answers `input_problems([wrong_type(profile)])` with CITES `[]`. The facade stays total.

## Planned reuse (manifest `uses:`)

**`formalize_lib`**:

- `profile_get/3`, `profile_has/2`, `profile_lacks/2`
- `profile_set/3`, `profile_keys/2`
- `memberd/2`, `not_member/2`
- `check_tri/4`, `check_true/4`, `check_false/4`
- `eval_requirements/4`
- `attribute/2`, `item/3`

`check_tri/4` and `check_true/4` are used only for the facade checklist rows, so there is no hand-rolled clone (C15). `eval_requirements/4` is used instead of a findall row-helper (R1). `assess/6` and `decide_labeled/3` are deliberately NOT used to decide the verdict. The verdict has more than three outcomes, and a stepwise precedence that a three-label checklist cannot express.

**`library(datetime)`**: `timedelta/3` and `date_add/3`. A day is built with `date/4` and the object is carried; `date/3` construction is not used until it lands. Components are read back for the `date(Y, M, D)` answer term.

**`kit/deadline_lib`**: `month_last_day/3`, used by the AWARE validity check, including leap years. `deadline/4` is not used: its period is in days, while Art 20(1) counts hours.

**`kit/query_combinators`**: `what_if/5` for the facade what-if. The closure is `verdict_for_hours(HoursElapsed)`.

**`validate_props`** (tests only):

- `run_props/1`
- `prop_totality/3`
- `prop_determinism/3`
- `prop_citation_complete/3`
- `prop_boundary_coverage/2` for HoursElapsed 72/73, hour 0/23/24, day 9999-12-28/29
- `prop_missing_key_coverage/3`

List positions use the built-in `list_item/3`; there is no nth helper.

The following are NOT used, and need no import:

- `compliance_lib`: the modality lattice does not fit the stepwise precedence.
- `rolling_window`.
- `currency_vocab`, `vat_category`, `country`.

## Shared kernel (`kernel.clausal`): only predicates shared by more than one module

These predicates are shared by the slice, `queries.clausal` and the facade:

- `profile_problems(Profile, Problems)`: the input check (THE INPUT CHECK).
  - Not an attribute list gives `[wrong_type(profile)]`. This covers a variable, a partial list, a non-`attribute/2` element, an unbound element, and a compound key holding a variable.
  - Otherwise the problems are listed in this order:
    1. per contract key in key order: `duplicate_key(Key)` if it repeats (values not read), else `wrong_type(Key)` if it is ill-typed or holds a variable;
    2. `unknown_key(Key)`, as given, in first-occurrence order. Keys are compared with `==`, so two distinct variables are two keys. The value is never checked.
    3. `contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])`, then `contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])`. Each is listed when both keys occur once with well-typed values true/true or true/false respectively.
  - The facade input-check query delegates here.
- `argument_problems(AwarenessDate, AwarenessHour, Problems)`: `wrong_type(awareness_date)`, then `wrong_type(awareness_hour)`. It is shared by both period queries. Disjoint clauses cover 'well-formed' and each fault.
- `hours_elapsed_problems(HoursElapsed, Problems)`: `[]`, or `[wrong_type(hours_elapsed)]` for a non-integer, a negative or an unbound value.
- `breach_key_state(Profile, State)`: `absent_or_true`, `false` or `unsure`, by presence then value.
- `breach_key_wrap(Inner, Outer)`: applies the unsure-K rule. `indeterminate(Keys)` passes through. Any other answer kind becomes `needs_legal_review(open_textured(personal_data_breach_occurred, cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)), [inputs_relied_on([personal_data_breach_occurred-unsure])])`. It works through `answer_kind/2`, with one clause per answer constructor, so there is no negation and no cut.
- `judgement_pairs(Profile, ReadKeys, Pairs)`: the Key-Value pairs of the judgement keys read, in root_exports order (filtered through `root_key_order/1`). K is never included.
- `referral_context(Pairs, Context)` gives `[inputs_relied_on(Pairs)]`. `timing_context(HoursElapsed, Pairs, Context)` gives `[inputs_relied_on([hours_elapsed-HoursElapsed | Pairs])]`.
- `root_key_order(Keys)`: the twenty-seven keys in order. It is read from `parameters.clausal`.

`parameters.clausal` holds the typed input contract, not statutory figures:

- `contract_key(Key, Type)`, in order;
- `judgement_value/1`: `true`, `false`, `unsure`;
- `crisp_value/1`: `true`, `false`;
- `party_role_value/1`;
- `authority_decision_value/1`;
- `contradictory_combination(KeyOne, ValueOne, KeyTwo, ValueTwo)`.

The date-range and hour-range bounds are type bounds, kept in the kernel next to `argument_problems/3`:

- `:- constant_value(first_year, 1).`
- `:- constant_value(last_year, 9999).`
- `:- constant_value(last_clock_hour, 23).`

## Slice: `breach_notification_verdict.clausal`

This slice is self-contained for the Art 20 breach-notification determination. It owns the verdict and also the obligation, content and period determinations that share its value facts. `queries.clausal` re-exports them under the contract names and adds no logic.

### Value facts owned here (never in a shared constants file)

- `:- constant_value(notification_period_hours, 72).` Art 20(1); boundary `HoursElapsed =< #notification_period_hours` is in time.
- `:- constant_value(period_end_day_offset, 3).` 72 hours = 3 calendar days, so the own end falls on AWARE + 3 days.
- `:- constant_value(other_reading_midnight_day_offset, 2).` For hour 0, the other reading gives AWARE + 2 days at hour 24.
- `:- constant_value(end_hour_after_awareness_hour, 1).` The own end is at `AwarenessHour + 1`.
- `:- constant_value(midnight_end_hour, 24).`

The days are computed with `timedelta(Days, 0, Delta)` and `date_add/3`.

### Rules: `breach_notification_verdict/4`

Each row is one clause per disjoint route, with ground outputs in the head. The verdict never reads J2, `party_role`, AUTHORITY or the Art 20(6) and (7) keys.

| Step | Guard | VERDICT | CITES |
|---|---|---|---|
| V0 | profile problems ++ hours problems non-empty | `input_problems(P)` | `[]` |
| V0a | K false | `not_a_personal_data_breach` | `[cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)]` |
| V0a | K unsure, inner not indeterminate | K referral | `[]` |
| V1 | J1 absent | `indeterminate([breach_unlikely_to_result_in_risk])` | `[]` |
| V2 | J1 true (any hours) | `ineligible` | `[cite(je_dp_law_2018_art_20_p_1)]` |
| V3 | J1 false/unsure, writing absent | `indeterminate([notification_made_in_writing])` | `[]` |
| V3 | J1 unsure, writing false | referral on J1, CONTEXT `[inputs_relied_on([breach_unlikely_to_result_in_risk-unsure])]` | `[]` |
| V3 | J1 false, writing false | `notification_requirement_not_met(in_writing)` | `[cite(p_1)]` |
| V4 | writing true, H =< 72, undue-delay absent | `indeterminate([notification_made_without_undue_delay])` | `[]` |
| V4 | J1 unsure (undue-delay present) | referral on J1 | `[]` |
| V4 | J1 false, undue-delay unsure | referral on `notification_made_without_undue_delay` (p_1), TIMING CONTEXT `[hours_elapsed-H, breach_unlikely_to_result_in_risk-false, notification_made_without_undue_delay-unsure]` | `[]` |
| V4 | J1 false, undue-delay true | `eligible` | `[cite(p_1)]` |
| V4 | J1 false, undue-delay false | `notification_requirement_not_met(without_undue_delay)` | `[cite(p_1)]` |
| V5 | writing true, H > 72, reasons absent | `indeterminate([notification_accompanied_by_reasons_for_delay])` | `[]` |
| V5 | reasons false, J1 unsure | referral on J1 | `[]` |
| V5 | reasons false, J1 false | `notification_requirement_not_met(reasons_for_delay)` | `[cite(p_1), cite(p_2)]` |
| V5 | reasons true, justified absent | `indeterminate([delay_justified_by_reasons])` | `[]` |
| V5 | reasons true, justified present, J1 unsure | referral on J1 | `[]` |
| V5 | J1 false, justified true | `eligible` | `[cite(p_1), cite(p_2)]` |
| V5 | J1 false, justified false/unsure | referral on `delay_justified_by_reasons` (p_2), TIMING CONTEXT `[hours_elapsed-H, breach_unlikely_to_result_in_risk-false, delay_justified_by_reasons-V]` | `[]` |

Note: the V5 row 'reasons false, J1 false' is unreachable with justified true, because the input check refuses that pair.

### Rules: `notification_obligation/2` (O0–O6)

**O0** is the input check. **O0a** is the K gate.

**O1** reads `party_role`:

- absent gives `indeterminate([party_role])`;
- `processor` gives `[notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]`;
- `controller` goes on.

**O2** reads J1, then AUTHORITY:

- J1 absent gives `indeterminate([breach_unlikely_to_result_in_risk])`;
- otherwise AUTHORITY absent gives `indeterminate([supervisory_authority_decision_on_communication])`.

**O3** decides whether J2 is read:

- AUTHORITY is a decision, or AUTHORITY is `no_decision` with J1 true: skip J2 and the Art 20(7) keys.
- Otherwise J2 absent gives `indeterminate([breach_likely_to_result_in_high_risk])`.
- J2 false skips O4.
- J2 true or unsure goes to O4.

**O4** (`art_20_7_term/2`) reads the Art 20(7) conditions:

- A true or B true gives the term `no_communication_required(cite(p_7))`.
- Otherwise the first absent of A, B, C gives `indeterminate([Key])`.
- Otherwise any unsure one gives no term.
- Otherwise C true gives `public_communication_or_similar_measure(cite(p_7_c))`.
- Otherwise (C false) gives `communicate_to_data_subject(cite(p_6))`.

**O5** refers on the first unsure judgement read, in the order J1, J2, A, B, C. The citations are:

| Judgement | Citation |
|---|---|
| J1 | `p_1` |
| J2 | `p_6` |
| A | `p_7_a` |
| B | `p_7_b` |
| C | `p_7_c` |

A, B and C count only if O4 read them and no true A or B decided. PAIRS hold the judgements read up to and including the referring one.

**O6** builds the final list `[Art20_1_Term, document_breach(cite(p_5)), CommunicationTerm]`. The Art 20(1) term is:

- `no_notification_required(cite(p_1))` when J1 is true;
- `notify_supervisory_authority(cite(p_1))` when J1 is false.

The communication term follows AUTHORITY:

| AUTHORITY | Condition | Communication term |
|---|---|---|
| `required_communication` | | `communicate_to_data_subject(cite(p_8))` |
| `decided_point_a_condition_met` or `decided_point_b_condition_met` | | `no_communication_required(cite(p_8))` |
| `decided_point_c_condition_met` | | `public_communication_or_similar_measure(cite(p_8))` |
| `no_decision` | J1 true, or J2 false | `no_communication_required(cite(p_6))` |
| `no_decision` | J2 true | the O4 term |

### Rules: `authority_notification_content_check/2` (N0–N5)

The helper `notification_item_state(Profile, Item, State)` gives the state of each item: `already_included`, `could_be_included` or `ruled_out`.

**N1** finds the needed keys, and the first absent one in root order. The needed keys are:

- the four plain crisp keys, always;
- the categories crisp key, unless `categories_and_approximate_numbers_possible` is present and false;
- the mitigation crisp key, unless `mitigation_measures_appropriate` is present and false;
- each judgement, when its crisp key is false;
- the phases key, when at least one item is already included or at least two items could be included.

The phases key is not named when only one item could be included and that item needs an absent key.

**N2** names the phases key when it is absent and the lone possible item waits on an unsure judgement.

**N3** refers on the first unsure needed judgement:

- `categories_and_approximate_numbers_possible` cites `p_3_a`;
- `mitigation_measures_appropriate` cites `p_3_d`.

**N4** builds ITEMS in this fixed order: `nature_of_breach`, `categories_and_approximate_numbers`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`. An empty list gives `all_requirements_met`.

**N5** reads the phases key (`p_4`) when ITEMS is not empty:

- unsure gives a referral;
- true gives `information_to_follow_in_phases(Items)`;
- false gives `requirements_not_met(Items)`.

### Rules: `data_subject_communication_check/2` (S0–S3)

**S1** finds the needed keys, and the first absent one in root order. The needed keys are keys 22–26, always; key 27, unless `mitigation_measures_appropriate` is present and false; and key 20, when key 27 is false. Key 20 comes BEFORE 22–27 in root order.

**S2** refers on the first unsure needed judgement in root order, which is also 20, 22, 23:

- `mitigation_measures_appropriate` cites `p_3_d`;
- `communication_made_without_undue_delay` cites `p_6_a`;
- `communication_describes_nature_in_clear_and_plain_language` cites `p_6_b`.

**S3** builds ITEMS in this order: `without_undue_delay`, `nature_of_breach_in_clear_and_plain_language`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`. The result is `all_requirements_met` or `requirements_not_met(Items)`.

Neither check reads J1, J2, `party_role`, AUTHORITY or writing.

### Rules: the period ends

Neither period query has a PROFILE, CITES, indeterminate or referral.

**P0** gives `input_problems(P)` when the arguments are malformed. **P1** gives `period_end(Day3, AwarenessHour + 1)`, where Day3 = AWARE + `timedelta(3, 0, _)`.

**R0** sets Reading to `drafters_reading(start_of_hour)` always. **R1** gives `input_problems(P)`, as in P0. **R2** has two clauses:

- Hour 1..23: `period_end(Day3, AwarenessHour)`.
- Hour 0: `period_end(Day2, 24)`.

Worked expectations:

| Awareness | Own legal end (P1) | Other reading (R2) |
|---|---|---|
| 2025-10-31 hour 10 | `period_end(date(2025,11,3), 11)` | `period_end(date(2025,11,3), 10)` |
| 2032-02-27 hour 10 | `period_end(date(2032,3,1), 11)` | |
| 2025-12-30 hour 23 | `period_end(date(2026,1,2), 24)` | `period_end(date(2026,1,2), 23)` |
| 2032-02-27 hour 0 | | `period_end(date(2032,2,29), 24)` |
| 2032-02-29 hour 5 | | `period_end(date(2032,3,3), 5)` |
| 2025-12-30 hour 0 | | `period_end(date(2026,1,1), 24)` |
| 9999-12-29 (any hour) | `input_problems([wrong_type(awareness_date)])` | the same |

### Shared with other modules (and therefore in kernel only)

The slice shares exactly these kernel predicates:

- `profile_problems/2`
- `hours_elapsed_problems/2`
- `argument_problems/3`
- `breach_key_state/2`
- `breach_key_wrap/2`
- `judgement_pairs/3`
- `referral_context/2`
- `timing_context/3`
- `root_key_order/1`

Nothing else in this slice is shared. `queries.clausal` and the facade only re-export or wrap.

## Facade checklist requirement ids (display only)

`requirement(RequirementId, Profile, Status, Citation)` has one clause set per requirement id:

- `notification_duty_arises` (J1 via `check_tri_neg`-style reading, `p_1`)
- `made_in_writing` (`p_1`)
- `made_without_undue_delay` (`p_1`)
- `reasons_for_delay_given` (`p_2`)
- `delay_justified` (`p_2`)

The items are built with `eval_requirements/4`. The checklist never changes the verdict.

## Tests and fixtures plan (seven modes)

1. **load**
2. **per-rule unit tests.** One positive and one paired negative per route row above.
3. **fixtures.** All worked examples of readings (17) and (19), and the boundary cases at H = 72 and 73.
4. **COUNTING.** `findall` length is 1 for every query and fixture.
5. **properties.** Via `validate_props`: totality, determinism, citation completeness, missing-key coverage, and boundaries.
6. **input-check cases.** Duplicate key, unbound key, distinct unbound keys, compound key with a variable, unknown key with an ill-typed value, both contradictory pairs, K false plus a problem.
7. **what-if / facade.** Including the rule that K absent equals K true, for every fixture.
