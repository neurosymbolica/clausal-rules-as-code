# SIGNATURE — je/je_data_protection_law_2018_art_20_breach_notification

Shape family: deontic. Layout:

kernel -> citations -> parameters -> breach_notification_verdict -> queries -> fixtures -> package facade

Keep every file name and module name. The predicate prefix is `je_data_protection_law_2018_art_20_breach_notification_`.

**Answer rules for every query**

- Every query yields EXACTLY ONE solution (COUNTING).
- Disjoint clause guards are used instead of `!`, `->` or `*->`.
- Ground outputs are folded into clause heads (C17).

## Verdict STATUS atoms

These replace the placeholder `{ required, permitted, not_applicable }`.

**VERDICT of `breach_notification_verdict/4`** is exactly one of:

- `eligible`
- `ineligible`
- `notification_requirement_not_met(in_writing)`
- `notification_requirement_not_met(without_undue_delay)`
- `notification_requirement_not_met(reasons_for_delay)`
- `not_a_personal_data_breach`
- `indeterminate([Key])`
- `needs_legal_review(open_textured(Key, cite(CitationKey)), Context)`
- `input_problems(Problems)`

**STATUS of `breach_notification_verdict_status/2`** is the projection to one bare atom:

- `eligible`
- `ineligible`
- `notification_requirement_not_met`
- `not_a_personal_data_breach`
- `indeterminate`
- `needs_legal_review`
- `input_problems`

**Other outputs**

- **OBLIGATION** is one of:
  - a list of duty terms built from: `no_notification_required/1`, `notify_supervisory_authority/1`, `notify_controller/1`, `document_breach/1`, `communicate_to_data_subject/1`, `no_communication_required/1`, `public_communication_or_similar_measure/1`;
  - `not_a_personal_data_breach`;
  - `indeterminate/1`, `needs_legal_review/2` or `input_problems/1`.
- **RESULT** is one of:
  - `all_requirements_met`;
  - `not_a_personal_data_breach`;
  - `requirements_not_met(Items)`;
  - `information_to_follow_in_phases(Items)` (notification check only);
  - a status.
- **PERIOD_END** is `period_end(date(Year, Month, Day), EndHour)` or `input_problems(Problems)`.
- **READING** is always `drafters_reading(start_of_hour)`.
- **POSITION** is `within_72_hours`, `after_72_hours` or `input_problems([wrong_type(hours_elapsed)])`.

**Item atoms**

- Notification check: `nature_of_breach`, `categories_and_approximate_numbers`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`.
- Communication check: `without_undue_delay`, `nature_of_breach_in_clear_and_plain_language`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`.

**Problem terms:** `duplicate_key/1`, `wrong_type/1`, `unknown_key/1`, `contradictory_inputs/1`.

**Context terms:** `inputs_relied_on/1` and the optional, unscored `provenance/2`.

## Profile keys

There are twenty-seven keys, in root_exports / input_contract order. PROFILE is `[attribute(Key, Value), ...]` and is read only with `profile_get/3`. Every key is optional.

Type legend:

- **judgement**: true | false | unsure
- **crisp**: true | false

| # | Key | Type |
|---|-----|------|
| 1 | `personal_data_breach_occurred` | judgement; optional per the behind test |
| 2 | `breach_unlikely_to_result_in_risk` | judgement (J1) |
| 3 | `breach_likely_to_result_in_high_risk` | judgement (J2) |
| 4 | `delay_justified_by_reasons` | judgement |
| 5 | `party_role` | enumeration: controller, processor |
| 6 | `notification_made_without_undue_delay` | judgement |
| 7 | `notification_accompanied_by_reasons_for_delay` | crisp |
| 8 | `notification_made_in_writing` | crisp |
| 9 | `supervisory_authority_decision_on_communication` | enumeration: no_decision, required_communication, decided_point_a_condition_met, decided_point_b_condition_met, decided_point_c_condition_met |
| 10 | `proportionate_protection_measures_applied_to_affected_data` | judgement (A) |
| 11 | `subsequent_measures_ensure_high_risk_no_longer_likely` | judgement (B) |
| 12 | `communication_would_involve_disproportionate_effort` | judgement (C) |
| 13 | `notification_describes_nature_of_breach` | crisp |
| 14 | `notification_gives_categories_and_approximate_numbers` | crisp |
| 15 | `categories_and_approximate_numbers_possible` | judgement |
| 16 | `notification_gives_contact_point` | crisp |
| 17 | `notification_describes_likely_consequences` | crisp |
| 18 | `notification_describes_measures_taken_or_proposed` | crisp |
| 19 | `notification_describes_mitigation_measures` | crisp |
| 20 | `mitigation_measures_appropriate` | judgement |
| 21 | `information_not_possible_to_provide_at_the_same_time` | judgement |
| 22 | `communication_made_without_undue_delay` | judgement |
| 23 | `communication_describes_nature_in_clear_and_plain_language` | judgement |
| 24 | `communication_gives_contact_point` | crisp |
| 25 | `communication_describes_likely_consequences` | crisp |
| 26 | `communication_describes_measures_taken_or_proposed` | crisp |
| 27 | `communication_describes_mitigation_measures` | crisp |

**Arguments that are not profile keys.** Their names appear only in `wrong_type/1` and in the TIMING CONTEXT.

- `hours_elapsed`: a non-negative integer of whole hours, with a partial hour rounded UP. No upper bound.
- `awareness_date`: a `date(Year, Month, Day)` term of bare integers. It must be a real Gregorian day in years 1 to 9999 whose third following day is also in range.
- `awareness_hour`: an integer from 0 to 23. The bound 23 is an ADDED check.

No key is numeric money; no unit suffix applies.

## Citation-key atoms

These live in `citations.clausal`, with canonical lexicon scheme, as `cite(Key)` terms. Never invent a short form.

**Data Protection (Jersey) Law 2018, Art 20**

- `je_dp_law_2018_art_20_p_1`
- `je_dp_law_2018_art_20_p_2`
- `je_dp_law_2018_art_20_p_3`
- `je_dp_law_2018_art_20_p_3_a`
- `je_dp_law_2018_art_20_p_3_b`
- `je_dp_law_2018_art_20_p_3_c`
- `je_dp_law_2018_art_20_p_3_d`
- `je_dp_law_2018_art_20_p_4`
- `je_dp_law_2018_art_20_p_5`
- `je_dp_law_2018_art_20_p_6`
- `je_dp_law_2018_art_20_p_6_a`
- `je_dp_law_2018_art_20_p_6_b`
- `je_dp_law_2018_art_20_p_6_c`
- `je_dp_law_2018_art_20_p_7`
- `je_dp_law_2018_art_20_p_7_a`
- `je_dp_law_2018_art_20_p_7_b`
- `je_dp_law_2018_art_20_p_7_c`
- `je_dp_law_2018_art_20_p_8`

**Art 22**

- `je_dp_law_2018_art_22_p_1`
- `je_dp_law_2018_art_22_p_1_g`

**Art 1(1)**

- `je_dp_law_2018_art_1_p_1_def_personaldatabreach`
- `je_dp_law_2018_art_1_p_1_def_authority`
- `je_dp_law_2018_art_1_p_1_def_authoritylaw`
- `je_dp_law_2018_art_1_p_1_def_supervisoryauthority`
- `je_dp_law_2018_art_1_p_1_def_controller` (deferred)
- `je_dp_law_2018_art_1_p_1_def_processor` (deferred)

**Regulation (EEC, Euratom) No 1182/71, counting reading only**

- `eu_regulation_1971_1182_art_3_p_1`
- `eu_regulation_1971_1182_art_3_p_2_a`
- `eu_regulation_1971_1182_art_3_p_3`
- `eu_regulation_1971_1182_art_3_p_4`

**Load-bearing citations** (appear in answers):

- Art 20: p_1, p_2, p_3_a, p_3_d, p_4, p_5, p_6, p_6_a, p_6_b, p_7, p_7_a, p_7_b, p_7_c, p_8
- Art 22: p_1_g
- Art 1(1): def_personaldatabreach

The rest are pinned for `citation_vocabulary` and provenance.

## Public predicates

**Contract queries**

- `breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites)`: scores the controller's Art 20(1) notification to the Authority. Steps V0, V0a, V1 to V5 in that order. Cites:
  - `[]` for statuses;
  - `[cite(je_dp_law_2018_art_20_p_1)]` for final verdicts of V2, V3 and V4;
  - `[cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]` for final verdicts of V5;
  - `[cite(je_dp_law_2018_art_1_p_1_def_personaldatabreach)]` for `not_a_personal_data_breach`.
  - Grounds: Art 20(1), Art 20(2), Art 1(1).
- `notification_obligation(Profile, Obligation)`: one list of exactly three controller duty terms in article order, or the one-term processor list, or `not_a_personal_data_breach`, or a status. Steps O0, O0a, O1 to O6. Grounds: Art 20(1), (5), (6), (7), (8) and Art 22(1)(g).
- `authority_notification_content_check(Profile, Result)`: checks a notification against Art 20(3)(a) to (d) and Art 20(4). Steps N0, N0a, N1 to N5.
- `data_subject_communication_check(Profile, Result)`: checks a communication against Art 20(6)(a) to (c), with Art 20(3)(b) to (d). Steps S0, S0a, S1 to S3.
- `je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems)`: THE INPUT CHECK. One solution, never fails; `[]` when the profile is well-formed. Ground: the typed input_contract.
- `authority_notification_period_end(AwarenessDate, AwarenessHour, PeriodEnd)`: the order's own legal end (reading (17)), `period_end(ThirdDayAfter, AwarenessHour + 1)`, or `input_problems`. Grounds: Art 20(1), with the counting reading of Regulation 1182/71 Art 3(1) first subparagraph, 3(2)(a), 3(3) and 3(4).
- `notification_period_end_other_reading(AwarenessDate, AwarenessHour, Reading, PeriodEnd)`: Reading is always `drafters_reading(start_of_hour)`. The end is one hour before the own end. Hour 0 gives `period_end(SecondDayAfter, 24)`. Ground: Art 20(1), reading (19).
- `notification_position(HoursElapsed, Position, Cites)`:
  - `within_72_hours` with `[cite(je_dp_law_2018_art_20_p_1)]`;
  - `after_72_hours` with `[cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]`;
  - or `input_problems([wrong_type(hours_elapsed)])` with `[]`.
  - Grounds: Art 20(1), (2), reading (21).

**Package facade** (scaffold names kept)

- `decide_breach_notification_verdict(Request, breach_notification_verdict(Verdict, Cites))`: Request is `verdict_request(Profile, HoursElapsed)`. Delegates to `breach_notification_verdict/4`. Grounds: Art 20(1), (2).
- `breach_notification_verdict_status(Request, Status)`: projects the verdict to its STATUS atom. Grounds: Art 20(1), (2).
- `breach_notification_verdict_checklist(Request, Checklist)`: an explanatory cited checklist of `item(StepIdentifier, Status, cite(Key))` rows.
  - Steps: `input_check`, `breach_key`, `risk_judgement`, `in_writing`, `timing`.
  - Built with `eval_requirements/4` over the closure `verdict_requirement`, called as `verdict_requirement(RequirementIdentifier, Profile, Status, Citation)`.
  - The verdict governs; the checklist never changes it.
- `je_data_protection_law_2018_art_20_breach_notification_what_if(Request, Key, Value, Verdict)`: re-runs the verdict with Key set to Value. Uses `what_if/5` with closure `verdict_of_profile(HoursElapsed)`, called as `verdict_of_profile(HoursElapsed, Profile, Verdict)`.
- `fixtures`: `fixture(FixtureName, Request)` and `fixture_expectation(FixtureName, Verdict, Cites)`. Covers the processor, controller final lists, every V-step, the boundaries 72/73, the breach key (false/unsure/absent), the period-end calendar examples of readings (17) and (19), and the date-range refusals.

## Planned reuse (manifest `uses:`)

**formalize_lib**

- `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_keys/2`: presence first, then value.
- `memberd/2`, `not_member/2`.
- `eval_requirements/4` and `item/3`: checklist facade only.
- `missing_keys/3`: not used for naming, because exactly one key is named by gating order.
- `check_tri/4` is NOT used in the limbs: the tri-state handling is ordered and step-specific, but no clone of it is written.

**library(datetime)**: `timedelta/3` and `date_add/3`, with the `date/4` constructor to build and decompose date objects.

**kit/deadline_lib**: `month_last_day/3`, for AWARE validation before any date object is built.

**kit/query_combinators**: `what_if/5`.

**validate_props** (tests):

- `run_props/1`
- `prop_totality/3`, `prop_determinism/3`: exactly one solution.
- `prop_boundary_coverage/2`: HOURS_ELAPSED 72 and 73; AWARENESS_HOUR 0, 23 and 24; 28 December 9999 vs 29 December 9999.
- `prop_missing_key_coverage/3`
- `prop_citation_complete/3`

**Not used:** kit/compliance_lib (reason in NOTES), rolling_window, currency_vocab, vat_category, country.

## kernel.clausal — shared floor

Only predicates shared by the slice and queries/fixtures belong here.

- **`je_data_protection_law_2018_art_20_breach_notification_input_problems/2`**:
  - `wrong_type(profile)` alone for a non-attribute list. This covers a variable, a partial list, a non-`attribute/2` element, an unbound element, or a compound key holding a variable.
  - Otherwise, per contract key in key order: `duplicate_key` (its values not read) or else `wrong_type`.
  - Then `unknown_key(Key)` in order of first occurrence. Identity is `==`, so distinct variables are distinct keys. The value is never checked.
  - Then `contradictory_inputs` for the two pairs, only when each key occurs once with a well-typed value.
- **`key_type/2` and `contract_key_order/1`**: the 27 keys and their types.
- **`breach_key_step/2`**: classifies K as `continue` (absent or true), `final_not_breach` (false) or `refer_unless_missing` (unsure).
- **`judgement_pairs/3`**: builds PAIRS from the judgement keys read, in root_exports order. K enters only in its own referral.
- **`hours_elapsed_well_typed/1`**: bare integer >= 0. Shared by the verdict and the position query.
- **`awareness_arguments_problems/3`**: shared by both period queries.

## parameters.clausal

Holds no statutory figure; the figures live in the slice. Holds only the enumeration vocabularies:

- `party_role` atoms;
- the five decision atoms;
- the item atoms;
- the three `notification_requirement_not_met` reasons.

## Slice: breach_notification_verdict.clausal

This slice is self-contained for the legal concept 'notification of a personal data breach under Art 20 / Art 22(1)(g)'. It hosts all eight contract queries' logic. `queries.clausal` re-exports them by query type: #2 verdict, #14 obligation, #15 period end, other reading and position.

### Statutory value facts (declared here only)

Each is declared as `:- constant_value(Name, Value).` and read with `#Name`.

| Name | Value | Meaning |
|------|-------|---------|
| `notification_period_hours` | 72 | Art 20(1). Within means HOURS_ELAPSED =< #notification_period_hours; after means HOURS_ELAPSED > #notification_period_hours, so 73 is first. |
| `notification_period_calendar_days` | 3 | 72 / 24. The own end is on day AWARE + 3, built with `timedelta(#notification_period_calendar_days, 0, Delta)`. |
| `other_reading_hour_zero_calendar_days` | 2 | Hour 0 in the other reading: AWARE + 2 at hour 24. |
| `first_clock_hour` | 0 | Bound on AWARENESS_HOUR. |
| `last_clock_hour` | 23 | Added bound on AWARENESS_HOUR. |
| `end_of_day_hour` | 24 | Written end of a day. |
| `first_calendar_year` | 1 | Date range. |
| `last_calendar_year` | 9999 | Date range. |
| `last_admissible_december_day_of_last_year` | 28 | 29 to 31 December 9999 are refused. |

### Rules / requirements

**V: verdict**

1. **V0**: input problems. Profile problems, then `wrong_type(hours_elapsed)`. Cites `[]`.
2. **V0a**: breach key.
   - False gives `not_a_personal_data_breach` with Art 1(1) cite.
   - Unsure: if a true K would give `indeterminate`, that stands; otherwise refer on K with context `[inputs_relied_on([personal_data_breach_occurred-unsure])]` and cites `[]`.
3. **V1**: J1 absent gives `indeterminate([breach_unlikely_to_result_in_risk])`.
4. **V2**: J1 true gives `ineligible` with `[p_1]`.
5. **V3**: written form.
   - `notification_made_in_writing` absent gives `indeterminate`.
   - False with J1 unsure refers on J1.
   - False with J1 false gives `notification_requirement_not_met(in_writing)` with `[p_1]`.
6. **V4**: HOURS_ELAPSED =< 72.
   - `notification_made_without_undue_delay` absent gives `indeterminate`.
   - J1 unsure refers on J1.
   - Unsure refers with TIMING CONTEXT `[inputs_relied_on([hours_elapsed-HoursElapsed | Pairs])]`.
   - True gives `eligible` with `[p_1]`.
   - False gives `notification_requirement_not_met(without_undue_delay)` with `[p_1]`.
7. **V5**: HOURS_ELAPSED > 72.
   - Reasons key absent gives `indeterminate`.
   - False refers on J1 when J1 is unsure, or gives `notification_requirement_not_met(reasons_for_delay)` with `[p_1, p_2]`.
   - True: `delay_justified_by_reasons` absent gives `indeterminate`.
   - Then J1 unsure refers on J1.
   - True gives `eligible` with `[p_1, p_2]`.
   - False or unsure refers on `delay_justified_by_reasons` with cite `p_2` and TIMING CONTEXT.

**O: obligation**

1. **O0**: input problems.
2. **O0a**: breach key.
3. **O1**: `party_role`.
   - Absent gives `indeterminate([party_role])`.
   - Processor gives `[notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]`.
4. **O2**: J1 absent, otherwise the decision key absent.
5. **O3**: J2 is read only when the decision is `no_decision` and J1 is false or unsure.
   - J2 absent gives `indeterminate`.
   - J2 false skips O4.
6. **O4**: the Art 20(7) conditions.
   - A or B true gives `no_communication_required(cite(p_7))`.
   - Otherwise the first absent of A, B, C is named.
   - Otherwise any unsure goes on to O5.
   - C true gives `public_communication_or_similar_measure(cite(p_7_c))`.
   - C false gives `communicate_to_data_subject(cite(p_6))`.
7. **O5**: refer on the first unsure judgement read, in the order J1 (`p_1`), J2 (`p_6`), A (`p_7_a`), B (`p_7_b`), C (`p_7_c`).
8. **O6**: the final list.
   - First term: `no_notification_required(p_1)` or `notify_supervisory_authority(p_1)`.
   - Second term: `document_breach(p_5)`.
   - Third term, the communication:
     - from the decision: `required_communication` gives `communicate_to_data_subject(p_8)`; the (a) or (b) decision gives `no_communication_required(p_8)`; the (c) decision gives `public_communication_or_similar_measure(p_8)`;
     - with `no_decision`: `no_communication_required(p_6)` when J1 is true or J2 is false, or the O4 term.

**N: notification content**

1. **N0, N0a**: input problems, then the breach key.
2. **N1**: name the first absent key in root_exports order among the independently read keys, under the could-be-included / already-included conditions.
3. **N2**: the phases key for a single item waiting on an unsure judgement.
4. **N3**: refer on the first unsure needed judgement. Cite `p_3_a` for categories and `p_3_d` for mitigation.
5. **N4**: build Items.
6. **N5**: read the phases judgement.
   - Unsure refers with cite `p_4`.
   - True gives `information_to_follow_in_phases(Items)`.
   - False gives `requirements_not_met(Items)`.
   - Items empty gives `all_requirements_met`.

**S: communication content**

1. **S0, S0a**: input problems, then the breach key.
2. **S1**: name the first absent key; the mitigation judgement is behind its crisp key.
3. **S2**: refer on the first unsure judgement. Cites: `p_3_d` (mitigation), `p_6_a` (undue delay), `p_6_b` (clear and plain).
4. **S3**: `requirements_not_met(Items)` or `all_requirements_met`.

**P, R: period ends**

1. **P0 / R1**: argument problems, `wrong_type(awareness_date)` then `wrong_type(awareness_hour)`.
2. **P1 / R2**:
   - Validate AWARE with integer checks, the year range and `month_last_day/3`.
   - Build `date(Year, Month, Day, AwareObject)`.
   - Build `timedelta(Days, 0, Delta)`.
   - `date_add(AwareObject, Delta, EndObject)`.
   - Decompose with `date(EndYear, EndMonth, EndDay, EndObject)`.
   - P1: Days 3, EndHour = AwarenessHour + 1.
   - R2, hours 1 to 23: Days 3, EndHour = AwarenessHour.
   - R2, hour 0: Days 2, EndHour 24.
   - R0: Reading is always `drafters_reading(start_of_hour)`.

**H: position**

1. **H0**: bad argument gives `input_problems([wrong_type(hours_elapsed)])` with `[]`.
2. **H1**: =< 72 gives `within_72_hours`.
3. **H2**: > 72 gives `after_72_hours`.

### PAIRS rule

- PAIRS holds the judgement keys read, in root_exports order, up to and including the unsure one that refers.
- Crisp and enumeration keys never enter PAIRS.
- The TIMING CONTEXT never carries provenance.
- The CONTEXT may end with one unscored `provenance(Clause, Citations)`.

### Verdict atoms of this slice

All atoms listed under 'Verdict STATUS atoms' above.

### Shared with other files (kernel only)

- `je_data_protection_law_2018_art_20_breach_notification_input_problems/2`
- `breach_key_step/2`
- `judgement_pairs/3`
- `hours_elapsed_well_typed/1`
- `awareness_arguments_problems/3`
- `key_type/2`

Nothing else is shared.

## Test modes (v2 manifest, seven modes)

1. Load.
2. Per-rule unit tests per step, V0 to V5, O0 to O6, N0 to N5, S0 to S3, P, R, H. Each negative test is paired with a positive test on the same case.
3. Fixtures against expectations.
4. Properties: totality, single-solution determinism counted with `findall` + `length(Solutions, 1)`, and citation completeness.
5. Boundaries:
   - HOURS_ELAPSED 72 and 73;
   - hours 0 and 23 vs 24;
   - 31 October 2025, 27 and 29 February 2032, 30 December 2025;
   - 28 vs 29 December 9999.
6. Input check: duplicates, unbound keys and values, unknown keys, the contradictory pairs, `wrong_type(profile)`.
7. Breach-key regression: absent and true K reproduce every answer of order 9f1cf637; false gives `not_a_personal_data_breach`; unsure refers or names the missing key.
