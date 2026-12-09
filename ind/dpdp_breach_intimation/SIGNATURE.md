# SIGNATURE — ind/dpdp_breach_intimation

## Public query surface (one paragraph)

The package serves:

- four contract queries: `data_principal_intimation/3`, `board_intimation/3`, `board_report_period_end/2` and `intimation_contents/2`;
- the input check `dpdp_breach_intimation_input_problems/2`;
- the scaffold facade: `decide_dpdp_breach_intimation(PROFILE, dpdp_breach_intimation_verdict(STATUS, CITATIONS))`, `dpdp_breach_intimation_status(PROFILE, STATUS)`, `dpdp_breach_intimation_checklist(PROFILE, CHECKLIST)`, `dpdp_breach_intimation_what_if(PROFILE, KEY, VALUE, STATUS)` and the fixtures.

PROFILE is an attribute list of five keys, read in the query layer ONLY with `profile_get/3`. Every public predicate is total and deterministic: exactly ONE solution for every input, no cut, no if-then-else, and ground outputs folded into clause heads, one clause per disjoint route.

CITATIONS is a set-like list of `cite(KEY)`. It is `[]` for every result that is not final. All figures are declared once with `constant_value/2` in the slice file. Nothing is imported from another domain.

## Profile keys (order = root_exports = input_contract)

| # | key | kind | values |
|---|-----|------|--------|
| 1 | `section_8_6_in_force_when_aware` | crisp | `true` / `false` |
| 2 | `became_aware_date` | date | ground `date(Year, Month, Day)` of a real Gregorian day |
| 3 | `acts_as_data_fiduciary` | judgement | `true` / `false` / `unsure` |
| 4 | `is_personal_data_breach` | judgement | `true` / `false` / `unsure` |
| 5 | `board_allowed_longer_period` | crisp | `true` / `false` |

Letters used in the ladders: F = key 1, T = key 2, DF = key 3, J = key 4, X = key 5. There are no outside facts.

## Result atoms and statuses

**Contract query results:**

- `data_principal_intimation`: `required`, `required_manner_not_prescribed`, `not_required` or `not_in_force`.
- `board_intimation`: `required_report_within_seventy_two_hours`, `required_report_within_longer_period_allowed`, `required_manner_not_prescribed`, `not_required` or `not_in_force`.

**Non-final status compounds** (shared by both queries and the facade):

- `input_problems(PROBLEMS)`;
- `indeterminate([KEY])`, exactly one key;
- `needs_legal_review(open_textured(KEY, cite(CITEKEY)), [inputs_relied_on(PAIRS)])`, where PAIRS are `Key-Value` pairs.

The bare atom `indeterminate` is NEVER written (the atom-shadowing trap).

**Facade verdict STATUS atoms** (replacing the placeholder `{ required, permitted, not_applicable }`):

- `intimation_required` — rule 7 is in force; both recipients are owed.
- `intimation_required_manner_not_prescribed` — s 8(6) is in force; rule 7 is not yet.
- `intimation_not_required` — DF is false or J is false.
- `intimation_not_in_force` — F is false.
- otherwise the non-final compound passed through unchanged.

The facade STATUS is mapped from the `board_intimation` RESULT. Board steps 1 to 7 equal the Data Principal steps, and Board step 8 (X missing) comes before either referral. So the Board RESULT is always the more demanding status, and no merge rule is needed.

Facade CITATIONS is the set union (`sort/2`) of the CITATIONS of the two recipient queries when the status is final, and `[]` otherwise.

**Checklist decision labels** (eligibility, query type #2): `labels(duty_applies, duty_open, duty_does_not_apply)`. These are not the bare `indeterminate`, so the shadowing trap cannot arise.

## Citation-key atoms (canonical lexicon; never shortened)

- `in_dpdp_act_2023_s_2_i`
- `in_dpdp_act_2023_s_2_u`
- `in_dpdp_act_2023_s_8_6`
- `in_dpdp_rules_2025_r_1_4`
- `in_dpdp_rules_2025_r_7_1`
- `in_dpdp_rules_2025_r_7_1_a`, `in_dpdp_rules_2025_r_7_1_b`, `in_dpdp_rules_2025_r_7_1_c`, `in_dpdp_rules_2025_r_7_1_d`, `in_dpdp_rules_2025_r_7_1_e`
- `in_dpdp_rules_2025_r_7_2_a`
- `in_dpdp_rules_2025_r_7_2_b`
- `in_dpdp_rules_2025_r_7_2_b_i`, `in_dpdp_rules_2025_r_7_2_b_ii`, `in_dpdp_rules_2025_r_7_2_b_iii`, `in_dpdp_rules_2025_r_7_2_b_iv`, `in_dpdp_rules_2025_r_7_2_b_v`, `in_dpdp_rules_2025_r_7_2_b_vi`

`citations.clausal` holds these as `citation_vocabulary` facts, each with `provenance(KEY, UNIT_ID)`. For example, `in_dpdp_act_2023_s_8_6` maps to `in-dpdp-act-2023-meity-pdf#s8_6`.

The pinned units with no limb (s 2(c), s 2(j), s 8(5), rule 1(1) to (3), the rule 7(2) chapeau) are recorded as unit provenance only. No answer emits a cite atom for them.

## Public predicates

**Contract queries (queries.clausal):**

- `dpdp_breach_intimation_input_problems(Profile, Problems)`: the typed input check. One solution. Never fails, never raises. Order of PROBLEMS: per contract key in contract order, `duplicate_key` or else `wrong_type`; then `unknown_key` in order of first occurrence. Any non-attribute-list input gives `[wrong_type(profile)]`. Cites: none.
- `data_principal_intimation(Profile, Result, Citations)`: the 11-step Data Principal ladder (below). Cites s 8(6), s 2(i), s 2(u), rule 1(4), rule 7(1).
- `board_intimation(Profile, Result, Citations)`: the 13-step Board ladder (below). Cites s 8(6), s 2(i), s 2(u), rule 1(4), rule 7(2)(a), rule 7(2)(b).
- `board_report_period_end(AwareDate, EndDate)`: EndDate is AwareDate plus 3 Gregorian days, as a `date(Y, M, D)` with bare integer elements. A bad input gives `input_problems([wrong_type(aware_date)])`. Cites rule 7(2)(b).
- `intimation_contents(Topic, Items)`: the fixed `content_item/2` list for `data_principal` (5 items), `board_initial` (1 item) or `board_report` (6 items), as ONE list in ONE solution. Topic is never checked. Cites rule 7(1)(a) to (e), rule 7(2)(a), rule 7(2)(b)(i) to (vi).

**Facade (package facade, scaffold names kept):**

- `decide_dpdp_breach_intimation(Profile, dpdp_breach_intimation_verdict(Status, Citations))`: the facade verdict, mapped as above. Cites the union of the two recipient queries.
- `dpdp_breach_intimation_status(Profile, Status)`: the Status of the verdict above. Same citations.
- `dpdp_breach_intimation_checklist(Profile, Checklist)`: the eligibility and justification checklist (query types #2 and #7).
  - If the input check is non-empty, Checklist is `input_problems(PROBLEMS)`.
  - Otherwise Checklist is the `assessment(dpdp_breach_intimation, Decision, Items)` from formalize_lib `assess/6`, over the three s 8(6) duty requirements with the labels above.
  - Every `item(Id, Status, cite(KEY))` carries provenance, met items included.
  - The rule 7 in-force item is reported by the same requirement predicate but is not one of the aggregated ids. It settles the manner, not the duty.
  - The verdict of decide/2 governs. The checklist explains it and never overrides the ladders.
- `dpdp_breach_intimation_what_if(Profile, Key, Value, Status)`: overrides one key, then runs `dpdp_breach_intimation_status/2`. Uses `what_if/5` with the closure `dpdp_breach_intimation_status`. One solution. Cites as for status/2.

**Fixtures (fixtures.clausal):**

- `dpdp_breach_intimation_fixture(FixtureName, Profile)`: named profiles, at least one per ladder step of each query, plus boundary days around `date(2027, 5, 13)`.
- `dpdp_breach_intimation_fixture_expected(FixtureName, Query, Result, Citations)`: the expected answer for each fixture and query.

## Planned reuse (manifest `uses:`)

- **formalize_lib**:
  - `profile_get/3`: the only profile reader in the query layer; absence is tested by `\+ profile_get(Profile, Key, _)`;
  - `check_true/4` and `check_tri/4`: the checklist requirements;
  - `assess/6`, `item/3`, `labels/3`, `assessment/3`, `unknown/1`, `unmet/1`, `attribute/2`.
- **library(datetime)**: `timedelta/3`, `date_add/3`, `ordinal/2`, and the native `date/4` constructor, which carries the object. A compound date is never ordered with `@<`. Calendar comparison uses integer `ordinal/2` values.
- **kit/deadline_lib**: `month_last_day/3`, used by the real-day validator so that the check never raises before `date/4` is built.
- **kit/query_combinators**: `what_if/5`.
- **validate_props** (tests only):
  - `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`;
  - `prop_boundary_coverage/2`, over 12 and 13 May 2027 and the month, year and leap-day carries of `board_report_period_end`;
  - `prop_missing_key_coverage/3`.
- Not used: compliance_lib, rolling_window, currency_vocab, vat_category, country.

## Slice: kernel.clausal (shared floor only)

The kernel holds only predicates shared by more than one file.

- `dpdp_breach_intimation_real_day(Term)`: succeeds once when Term is a ground `date(Y, M, D)` meeting all of these:
  - Y is an integer from 1 to 9999;
  - M is an integer from 1 to 12;
  - D is an integer from 1 to LastDay, where LastDay comes from `month_last_day(Y, M, LastDay)`.

  Otherwise it fails. It never raises. It is shared by the input check and by `board_report_period_end`.
- `dpdp_breach_intimation_day_ordinal(DateTerm, Ordinal)`: builds `date(Y, M, D, Object)` and returns `ordinal(Object, Ordinal)`. Called only after the real-day test passes. Shared by the slice and the queries.
- `dpdp_breach_intimation_contract_key(Key, Kind)`: five facts in contract order. Kind is `crisp`, `date` or `judgement`. Shared by the input check and the pairs builder.
- The input-check walk:
  - proper-list test with `is_list/1` (a partial list or an unbound profile fails it);
  - each element nonvar and of the shape `attribute(_, _)`;
  - occurrence counting with `==`;
  - a non-atom key gives `unknown_key` as given;
  - an unbound value gives `wrong_type`.

  The walk inspects shape and does not read values for the decision, so `profile_get/3` stays the only value reader in the query layer.

## Slice: dpdp_breach_intimation.clausal (the determination)

### Value facts it owns

- `:- constant_value(rule_7_commencement_year, 2027).`
- `:- constant_value(rule_7_commencement_month, 5).`
- `:- constant_value(rule_7_commencement_day, 13).`
  - Rule 1(4) plus 18 months from the pinned 13 November 2025. A calculated date: Q3.
- `:- constant_value(board_report_period_hours, 72).`
  - From rule 7(2)(b).
- `:- constant_value(hours_per_day, 24).`
  - The period in days is `board_report_period_hours // hours_per_day`, which is 3, exact.
  - A guard asserts that the remainder `board_report_period_hours mod hours_per_day` is 0.
- The content lists: three facts `intimation_content_list(Topic, Items)` with the exact `content_item(Atom, cite(Key))` terms and order given in THE LIMBS (5 / 1 / 6 items, all atoms distinct).

### Rules / requirements

**Helper:** `rule_7_in_force_on(Profile, Answer)`, where Answer is `before_commencement`, `on_or_after_commencement` or `absent`. Each answer has its own clause, compares the T ordinal with the commencement ordinal using integer `<` and `>=`, and never compares compound terms.

**Data Principal ladder.** First step that answers decides; step 0 is the input check.

| step | condition | RESULT | CITATIONS |
|------|-----------|--------|-----------|
| 1 | F absent | `indeterminate([section_8_6_in_force_when_aware])` | `[]` |
| 2 | F false | `not_in_force` | `[cite(in_dpdp_act_2023_s_8_6)]` |
| 3 | DF false | `not_required` | `[cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_act_2023_s_2_i)]` |
| 4 | J false | `not_required` | `[cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_act_2023_s_2_u)]` |
| 5 | DF absent | `indeterminate([acts_as_data_fiduciary])` | `[]` |
| 6 | J absent | `indeterminate([is_personal_data_breach])` | `[]` |
| 7 | T absent | `indeterminate([became_aware_date])` | `[]` |
| 8 | DF unsure | `needs_legal_review(open_textured(acts_as_data_fiduciary, cite(in_dpdp_act_2023_s_2_i)), [inputs_relied_on(PAIRS)])` | `[]` |
| 9 | J unsure | `needs_legal_review(open_textured(is_personal_data_breach, cite(in_dpdp_act_2023_s_2_u)), [inputs_relied_on(PAIRS)])` | `[]` |
| 10 | T before 13 May 2027 | `required_manner_not_prescribed` | `[cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_1_4)]` |
| 11 | otherwise | `required` | `[cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_1)]` |

X is never read.

**Board ladder.** Steps 0 to 7 are identical to the Data Principal ladder. The remaining steps:

| step | condition | RESULT | CITATIONS |
|------|-----------|--------|-----------|
| 8 | T on or after 13 May 2027 and X absent | `indeterminate([board_allowed_longer_period])` | `[]` |
| 9 | DF unsure | referral as in Data Principal step 8 | `[]` |
| 10 | J unsure | referral as in Data Principal step 9 | `[]` |
| 11 | T before 13 May 2027 | `required_manner_not_prescribed` | `[cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_1_4)]` |
| 12 | X true | `required_report_within_longer_period_allowed` | `[cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_2_a), cite(in_dpdp_rules_2025_r_7_2_b)]` |
| 13 | X false | `required_report_within_seventy_two_hours` | `[cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_2_a), cite(in_dpdp_rules_2025_r_7_2_b)]` |

**How the ladders are written.** Each step is one clause whose head carries the ground RESULT and CITATIONS. Its body holds the positive condition of its own step plus the negated conditions of all earlier steps, so the routes are disjoint and exactly one fires. There is no cut and no if-then-else.

**Pairs.** `inputs_relied_on_pairs(Profile, Pairs)` builds the pairs: for `acts_as_data_fiduciary` then `is_personal_data_breach`, it emits `Key-Value` when the key is present. It is built with an explicit two-clause-per-key accumulator, never with findall over a row helper (lint R1).

**Board period end.** `board_report_period_end_date(AwareTerm, EndTerm)`, in five steps:

1. Run the real-day test.
2. Build `date(Y, M, D, Object)`.
3. Build `timedelta(Days, 0, Delta)` with Days = 72 // 24.
4. Compute `date_add(Object, Delta, EndObject)`.
5. Read back `date(EndYear, EndMonth, EndDay, EndObject)` and give `date(EndYear, EndMonth, EndDay)`.

Carries and leap years are by the native calendar. A failed real-day test is a separate clause giving `input_problems([wrong_type(aware_date)])`.

**Checklist requirements.** `requirement(RequirementId, Profile, Status, Citation)`, RequirementId first, with three exclusive clauses each (met / unmet / unknown):

- `section_8_6_in_force` — `check_true` on F. Cites `in_dpdp_act_2023_s_8_6`.
- `data_fiduciary_status` — `check_tri` on DF; unsure maps to unknown. Cites `in_dpdp_act_2023_s_2_i`.
- `personal_data_breach_status` — `check_tri` on J. Cites `in_dpdp_act_2023_s_2_u`.
- `rule_7_in_force` — date test on T. Cites `in_dpdp_rules_2025_r_1_4`. Reported, but not one of the ids aggregated for the duty decision.

### Verdict atoms

This slice produces the contract RESULT atoms and compounds listed above. The facade maps them to the `intimation_*` STATUS atoms.

### Shared with another slice

Nothing beyond the kernel predicates named above. The value facts stay here.

## Slices: citations, parameters, queries, fixtures, facade

- **citations.clausal**: the citation vocabulary and the provenance unit ids above.
- **parameters.clausal**: unchanged scaffold. It re-exports no figure; every figure lives in the slice.
- **queries.clausal**: thin wrappers.
  - The input check runs first, giving `input_problems(PROBLEMS)` and `[]`.
  - Then it delegates to the slice ladders.
  - It exports the result constructors `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `inputs_relied_on/1`, `provenance/2`, `content_item/2` and `date/3`.
- **fixtures.clausal**: as listed under the public predicates.
- **Tests (seven modes)**:
  - per-step ladder tests for both queries;
  - input-check tests: duplicate, wrong type, unknown and non-atom keys; unbound, partial and non-attribute profiles; unbound values;
  - boundary tests: 12 May 2027 against 13 May 2027;
  - period-end tests: `date(2027, 12, 30)` to `date(2028, 1, 2)`, `date(2028, 2, 27)` to `date(2028, 3, 1)`, `date(2100, 2, 27)` to `date(2100, 3, 2)`, `date(2027, 2, 29)` gives wrong_type;
  - exact-one-solution counts with `findall` plus `length(Solutions, 1)`;
  - citation completeness;
  - each negative test paired with a positive test over the same case.
