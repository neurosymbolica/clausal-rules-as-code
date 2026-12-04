# SIGNATURE — si/zdijz_request_deadlines

Public query surface:

- **Eight contract queries.** They are listed in section 4. Their names are fixed by the brief, are exempt from the package prefix, and are exported as-is.
- **The input check:** `zdijz_request_deadlines_input_problems/2`.
- **The package facade:**
  - `decide_zdijz_request_deadlines(PROFILE, zdijz_request_deadlines_verdict(RESULT, CITATIONS))`
  - `zdijz_request_deadlines_status(PROFILE, RESULT)`

**Shared rules for every public predicate:**

- **PROFILE.** An attribute list `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`.
- **Totality.** Every public predicate yields EXACTLY ONE solution for every term, an unbound or malformed PROFILE included. It never fails and never raises.
- **Determinism.** It holds by disjoint clause guards only: no `!`, no `->`, no `*->`, no `once/1`.
- **Values.** All figures are value facts of the slice; none is imported from a sibling. The work-free days are a caller list sourced from si/work_free_days.
- **Not the official version.** The texts are pinned from PISRS (see NOTES.md).

## 1. Verdict / RESULT atoms (replace the placeholder `satisfied` / `not_satisfied`)

**Final result forms**

| Form | Arity | Meaning | Queries |
|---|---|---|---|
| `ends(DATE)` | 1 | the LAST day of a period | A, B, C, G, H |
| `window(opens(DATE1), ends(DATE2))` | 2 (`opens`/1, `ends`/1) | appeal window | F |
| `window(opens(DATE), needs_legal_review(silence_appeal_end, [inputs_relied_on(PAIRS)]))` | 2 | silence window | F |
| `window_not_computed(served_before_zup_i)` | 1 | own atom | F |
| `refusal_day_not_computed(letter_sending_date_not_in_profile)` | 1 | own atom | E |
| `deemed_refused(DATE)` | 1 | the FIRST day of refusal | E |

**Bare atoms**

| Atom | Queries |
|---|---|
| `not_in_scope` | A–G |
| `no_extension`, `exceeds_limit`, `resolution_late`, `not_served`, `within_limit` | D |
| `not_deemed_refused` | E |
| `no_refusal` | F |
| `no_supplement_requested` | G |

**Statuses (ruling 3), always with CITATIONS `[]` when at the top of RESULT**

| Status | Notes |
|---|---|
| `indeterminate([KEY])` | exactly one bare key |
| `needs_legal_review(extension_validity(FAILS), [inputs_relied_on(PAIRS)])` | E, F |
| `input_problems(PROBLEMS)` | always first |

- **FAILS**: an ordered sub-list of `[exceeds_limit, resolution_late, not_served]`.
- **PAIRS**: `KEY-VALUE` terms in root_exports key order (THE PAIRS RULE).
- **Problem terms:**
  - `duplicate_key(KEY)`, `wrong_type(KEY)`, `wrong_type(profile)`, `unknown_key(KEY)` (from the input check);
  - `work_free_days_do_not_cover(YEAR)`, `outside_date_range` (from the limbs only).
- **Never written:** the bare atoms `indeterminate` and `needs_legal_review`, strings, floats and Python booleans.

**Referral rows (the `referrals:` block points to THE PAIRS RULE)**

Each row's `inputs` is the union of keys that can be pairs:

- `extension_validity`: authority_class, received_date, supplement_requested, supplemented_date, extension_adopted, extension_resolution_date, extension_served_date, extension_working_days, answer, answer_date, work_free_days, work_free_days_years, authority_closed_days.
- `silence_appeal_end`: authority_class, received_date, supplement_requested, supplemented_date, extension_adopted, extension_resolution_date, extension_served_date, extension_working_days, answer, work_free_days, work_free_days_years, authority_closed_days.

## 2. Profile keys (root_exports and input_contract order; all optional; absent means unknown)

| # | Key | Type / values |
|---|---|---|
| 1 | `authority_class` | enum `public_body`, `controlled_company`, `mixed_body` |
| 2 | `received_date` | `date(Year, Month, Day)` |
| 3 | `supplement_requested` | atom `true` / `false` |
| 4 | `supplement_requested_date` | date: the applicant received the call |
| 5 | `supplemented_date` | date: the last completing supplement received |
| 6 | `extension_adopted` | atom `true` / `false` |
| 7 | `extension_resolution_date` | date |
| 8 | `extension_served_date` | date |
| 9 | `extension_working_days` | non-negative integer; the ADDED CHECK requires at least 1 |
| 10 | `answer` | enum `access_given`, `written_refusal`, `none` |
| 11 | `answer_date` | date |
| 12 | `work_free_days` | proper list of dates (`[]` allowed) |
| 13 | `work_free_days_years` | proper list of integers; the ADDED CHECK requires 1..9999 |
| 14 | `authority_closed_days` | proper list of dates |
| 15 | `offset_from` | date |
| 16 | `offset_working_days` | integer (negative, 0 or positive) |

- **Dates.** A ground `date(Y, M, D)` of three bare integers, naming a real Gregorian day in years 1..9999.
- **Coverage.** `covers {key: work_free_days_years, by: year_of_dates}` is documentation only. The input check does not enforce it.

## 3. Citation-key atoms (canonical lexicon scheme; one per load-bearing unit)

**ZDIJZ NPB 14**

| Unit | Atom |
|---|---|
| Art 1(1) | `si_zdijz_npb14_art_1_1` |
| Art 1.a(1) | `si_zdijz_npb14_art_1a_1` |
| Art 1.a(7) | `si_zdijz_npb14_art_1a_7` |
| Art 1.a(8) | `si_zdijz_npb14_art_1a_8` |
| Art 15(2) | `si_zdijz_npb14_art_15_2` |
| Art 18(1) | `si_zdijz_npb14_art_18_1` |
| Art 22(2) | `si_zdijz_npb14_art_22_2` |
| Art 22(8) | `si_zdijz_npb14_art_22_8` |
| Art 23 | `si_zdijz_npb14_art_23` |
| Art 24(1) | `si_zdijz_npb14_art_24_1` |
| Art 24(2) | `si_zdijz_npb14_art_24_2` |
| Art 26.a(1) | `si_zdijz_npb14_art_26a_1` |
| Art 26.a(2) | `si_zdijz_npb14_art_26a_2` |
| Art 26.a(3) | `si_zdijz_npb14_art_26a_3` |
| Art 26.a(4) | `si_zdijz_npb14_art_26a_4` |
| Art 27(1) | `si_zdijz_npb14_art_27_1` |
| Art 27(4) | `si_zdijz_npb14_art_27_4` |

**ZUP NPB 14**

| Unit | Atom |
|---|---|
| Art 100(2) | `si_zup_npb14_art_100_2` |
| Art 101(1) | `si_zup_npb14_art_101_1` |
| Art 101(2) | `si_zup_npb14_art_101_2` |
| Art 222(5) | `si_zup_npb14_art_222_5` |
| Art 235(1) | `si_zup_npb14_art_235_1` |
| Art 235(2) | `si_zup_npb14_art_235_2` |

**ZUP-I**

| Unit | Atom |
|---|---|
| Art 64, first paragraph | `si_zup_i_art_64_1` |
| Art 80(2) | `si_zup_i_art_80_2` |
| Art 87 | `si_zup_i_art_87` |

That is 26 atoms. No shortened atom is ever invented. The citation term is `cite(KEY)`. The CITATIONS list is set-like: each atom appears once and the order is not scored.

## 4. Public predicates

**Contract queries (in the slice, re-exported by the facade)**

- `request_period_end(Profile, Result, Citations)`: `ends(PERIOD_W(START, 20))`.
  - Cites: CLASS CITES + PERIOD CITE (Art 23 or Art 26.a(3)) + WORKING-DAY CITES (ZUP 100(2), 101(2)) + Art 18(1).
- `extension_resolution_deadline(Profile, Result, Citations)`: `ends(PERIOD_W(START, 15))`.
  - Cites: CLASS CITES + ZDIJZ Art 24(2) + WORKING-DAY CITES + Art 18(1).
- `extension_limit_end(Profile, Result, Citations)`: `ends(PERIOD_W(START, 50))`.
  - Cites: CLASS CITES + PERIOD CITE + Art 24(1) + WORKING-DAY CITES + Art 18(1).
- `extension_check(Profile, Result, Citations)`: compliance check of the recorded extension.
  - Results, in precedence order: `no_extension` / `exceeds_limit` / `resolution_late` / `not_served` / `within_limit`.
  - Cites: ZDIJZ Art 24(1)–(2) and, from step (5) on, PERIOD CITE, ZUP 100(2), 101(2) and Art 18(1).
- `deemed_refusal_date(Profile, Result, Citations)`: `deemed_refused(DAY_AFTER(END))` / `not_deemed_refused` / `refusal_day_not_computed(letter_sending_date_not_in_profile)` / `needs_legal_review(extension_validity(FAILS), ...)`.
  - Cites: DR CITES (Art 22(2), 22(8) or 26.a(4), PERIOD CITE, ZUP 100(2), 101(2), Art 18(1)), plus Art 24(1)–(2) when the extended end is read.
- `appeal_window(Profile, Result, Citations)`: `no_refusal` / `window(opens(A), ends(PERIOD_D(A, 15 or 21)))` / `window_not_computed(served_before_zup_i)` / silence window.
  - Cites: ZDIJZ Arts 26.a(2), 27(1), 27(4); ZUP 222(5), 235(1)–(2); ZUP-I Arts 64, 80(2), 87.
- `supplement_period_minimum(Profile, Result, Citations)`: `no_supplement_requested` / `ends(PERIOD_W(supplement_requested_date, 3))`.
  - Cites: CLASS CITES + ZDIJZ Art 18(1) + WORKING-DAY CITES.
- `zdijz_request_deadlines_input_problems(Profile, Problems)`: THE INPUT CHECK. Problems come in contract key order (`duplicate_key` / `wrong_type`), then `unknown_key` in first-occurrence order. `[wrong_type(profile)]` is returned for a non-attribute-list.

**Package facade**

- `decide_zdijz_request_deadlines(Profile, Verdict)`: `Verdict = zdijz_request_deadlines_verdict(Result, Citations)`. This is the headline determination: the Result and Citations of `deemed_refusal_date/3` (ZDIJZ Art 22(8) / 26.a(3)).
- `zdijz_request_deadlines_status(Profile, Status)`: the Result of `decide_zdijz_request_deadlines/2`.
- `zdijz_request_deadlines_checklist(Profile, Checklist)`: a list of `query_answer(QueryName, Result, Citations)`, one per query, in the fixed order of the eight queries above. Citations are as each query gives them.
- `zdijz_request_deadlines_what_if(Profile, Key, Value, Verdict)`: replaces `attribute(Key, _)` by `attribute(Key, Value)` via `profile_set/3`, then calls `decide_zdijz_request_deadlines/2`.

**Fixtures (`fixtures.clausal`)**

- `zdijz_request_deadlines_fixture(Name, Profile)`: named profiles.
- `zdijz_request_deadlines_fixture_expected(Name, QueryName, Result, Citations)`: the expected answers.
- The fixtures are the worked checks of NOTES S4, using the 2026 work-free days, years `[2026]`, closed days `[]`:
  - `march_request`;
  - `authority_decision_march`;
  - `company_letter_march`;
  - `served_twenty_second_january` (expects `window_not_computed`);
  - `served_twenty_third_january` (expects the 21-day window with the TRANSITION CITES);
  - `supplement_march`;
  - `year_end_uncovered` (expects `work_free_days_do_not_cover(2027)`);
  - `mixed_body_request`;
  - `bad_types`.

## 5. Planned reuse (manifest `uses:`)

- **formalize_lib:** `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `profile_keys/2`, `memberd/2`, `not_member/2`, `attribute/2`. Membership of ground dates in lists uses `memberd/2` and `not_member/2`, which are disjoint and deterministic.
- **library(datetime):** `date_add/3`, `timedelta/3`, `weekday/2`, `days_between/3`. All day stepping and weekday computation is native datetime, wrapped in ONE kernel adapter from the `date(Y, M, D)` profile term to the native object. This is needed until date/3 lands (the date_time module note says to construct with date/4).
- **kit/deadline_lib:** `month_last_day/3`, used for date validity in the input check and range guards. Its `add_business_days/3` is NOT used, because it does not know caller holidays or coverage.
- **validate_props:** `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`, `bad_citation/1`, `run_props/1`. Used in the tests.
- **kit/query_combinators:** `what_if/5`, behind the facade `zdijz_request_deadlines_what_if/4` (Decide closure = `decide_zdijz_request_deadlines`).
- **Not used:** `assess/6` and the labelled checklist engine (the results are dates, not met/unmet), compliance_lib (no modality lattice), rolling_window, currency_vocab, vat_category, country.

## 6. Package files (layout kept; only TODO logic replaced)

- **kernel.clausal** (the shared floor; only predicates the slice and the input check share):
  - `zdijz_request_deadlines_valid_date/1`: ground `date(Y, M, D)` of integers, a real day in 1..9999.
  - `zdijz_request_deadlines_date_order/3`: `before` / `same` / `after`, by the integer key `Y*10000 + M*100 + D`. This avoids standard order on a compound that Clausal may compare as strings.
  - `zdijz_request_deadlines_next_day/2` and `zdijz_request_deadlines_previous_day/2`: these return `stepped(DATE)` or `stopped(outside_date_range)`, using a range guard and then native `date_add/3`.
  - `zdijz_request_deadlines_day_of_week/2`: native `weekday/2`.
  - `zdijz_request_deadlines_add_calendar_days/3`.
- **citations.clausal:** the 26 `citation(KEY, Instrument, Unit, PinnedUnitId)` facts and the citation groups.
  - Groups: `class_citations/2`, `period_citation/2`, `working_day_citations/1`, `day_citations/1`, `extension_citations/1`, `supplement_citation/1`, `refusal_citations/2` (DR CITES), `appeal_citations/1`, `transition_citations/1`, `silence_citations/2`.
  - All are prefixed `zdijz_request_deadlines_`.
- **parameters.clausal:** the contract key order (`zdijz_request_deadlines_contract_key/2`, position and key) and the type of each key. These are NOT statutory figures; those live in the slice.
- **zdijz_request_deadlines.clausal:** the one determination slice (section 7).
- **queries.clausal:** query-type entry points over the slice:
  - `zdijz_request_deadlines_lookup(Profile, QueryName, Answer)`, type #1;
  - `zdijz_request_deadlines_compliance(Profile, Result, Citations)`, type #13 = `extension_check/3`;
  - `zdijz_request_deadlines_deadline(Profile, QueryName, Answer)`, type #15.
  - `Answer = answer(Result, Citations)`. QueryName is one of the eight contract names; an unknown name gives `answer(input_problems([unknown_query(QueryName)]), [])`.
- **fixtures.clausal** and the **package facade**: as in section 4.

## 7. Slice: zdijz_request_deadlines.clausal

The slice is self-contained. It owns all value facts, all derived arithmetic, its per-rule tests, its checklist and its verdict.

### 7.1 Value facts (declared once with `constant_value/2`, read with `#Name`)

| Name | Value | Source |
|---|---|---|
| `response_period_working_days` | 20 | ZDIJZ Art 23, Art 26.a(3) |
| `extension_resolution_working_days` | 15 | ZDIJZ Art 24(2) |
| `extension_maximum_working_days` | 30 | ZDIJZ Art 24(1) |
| `supplement_minimum_working_days` | 3 | ZDIJZ Art 18(1) |
| `authority_appeal_period_days` | 21 | ZUP Art 235(1) as amended by ZUP-I Art 64 |
| `authority_appeal_period_days_before_amendment` | 15 | the number replaced by ZUP-I Art 64 |
| `company_appeal_period_days` | 15 | ZDIJZ Art 26.a(2) |
| `amendment_in_force_date` | `date(2026, 2, 7)` | ZUP-I Art 87; publication 6 Nov 2025 + 3 months under ZUP 100(2) |
| `transition_earliest_service_date` | `date(2026, 1, 23)` | derived; a test asserts that 23 January + 15 days is on or after 7 February and that 22 January + 15 days is before it |
| `earliest_date` | `date(1, 1, 1)` | range bound |
| `latest_date` | `date(9999, 12, 31)` | range bound |

The extension limit of 50 working days is DERIVED as `#response_period_working_days + #extension_maximum_working_days`. It is never declared as a literal.

### 7.2 Rules / requirements (internal predicates, all prefixed `zdijz_request_deadlines_`)

1. **`input_problems/2`, THE INPUT CHECK**
   - First the attribute-list test: proper list, every element `attribute(_, _)`, no unbound element.
   - Then, per contract key in order: count occurrences by `==`; more than one gives `duplicate_key`; one with a bad type or a failed ADDED CHECK gives `wrong_type`.
   - Then `unknown_key` per distinct non-contract key, by `==`, in first-occurrence order. Unbound keys are kept as the same variable.
2. **`calendar_view/3`**: builds `calendar(WorkFreeDays, ClosedDays, Years)` for a trial (absent lists become `[]`) or for the given lists.
3. **`working_day/2`**: Monday to Friday and `not_member` of `work_free_days`. **`open_day/2`**: `working_day` and `not_member` of the closed days.
4. **`visit/3`**: a LISTED check that gives `visited` or `stopped(work_free_days_do_not_cover(YEAR))`.
5. **`count_forward/4` (COUNT)** and **`count_backward/4` (BACK)**: recursion over next/previous day, threading `stopped(...)` outcomes.
6. **`period_end_shift/3` (END)**: visit E; if it is Sunday, work-free or closed, step to the first OPEN DAY.
7. **Period wrappers**: `period_working_days/4` (PERIOD_W), `period_calendar_days/4` (PERIOD_D) and `day_after/2` (DAY_AFTER).
8. **`calendar_step/4`** (steps i–v): the outcome is `computed(DATE)`, or a final status with `[]` citations. It records whether END was applied.
9. **`start_date/2`**: START from `supplement_requested`, or `indeterminate` for `supplemented_date` / `received_date`.
10. **`try_key/4` (TRYING A KEY)**: uses `profile_set/3` per value and collects `answer(Result, Citations)` with `findall/3`. Two disjoint clauses: all equal gives that answer; any differing gives `indeterminate([KEY])` with `[]` citations.
11. **`effective_end/4`**: step (6) of DEEMED_REFUSAL_DATE. It builds FAILS in order and returns `end(DATE, plain)`, `end(DATE, extended)` or a referral.
12. **`relied_pairs/3`**: THE PAIRS RULE. The selected keys are taken in root_exports order, with values exactly as given.
13. **The eight queries**: their steps follow THE LIMBS exactly. Step (0) is the input check; step (1) is the class (all except `working_day_offset`). Each route is a separate clause with its ground RESULT folded into the head (C17).

### 7.3 Verdict atoms owned by this slice

All of section 1. The headline used by the facade is the result of `deemed_refusal_date/3`.

### 7.4 Shared with kernel (and only these)

The slice uses the kernel predicates `valid_date/1`, `date_order/3`, `next_day/2`, `previous_day/2`, `day_of_week/2` and `add_calendar_days/3`. They are shared because the input check (date validity) and every period computation both need them. Nothing statutory is moved to the kernel.

### 7.5 Tests (per rule; seven modes)

- **Positive and negative per route.** Every negative test is paired with a positive one over the same case.
- **Boundaries:**
  - N = 30 against 31;
  - served on E0 against E0 + 1;
  - answer on END against END + 1;
  - service on 22 against 23 January 2026;
  - OLD = 6 February against 7 February 2026 via closed days;
  - offsets 0, +1 and −1.
- **Missing-key naming order.** This includes the calendar keys after the trial, and TRYING A KEY cases where both values agree, such as a Friday received_date with a Saturday supplemented_date.
- **Coverage and range stops:** `work_free_days_do_not_cover(2025)` and `(2027)`; `outside_date_range` at 9999-12-31.
- **Input-check cases from the brief:** `date(2025, 2, 29)`, `date(2025.0, 1, 1)`, unbound keys, a partial list, duplicates.
- **Property runs** via validate_props: totality, determinism (`findall` count = 1), citation completeness (every cite atom in section 3), and missing-key coverage.
