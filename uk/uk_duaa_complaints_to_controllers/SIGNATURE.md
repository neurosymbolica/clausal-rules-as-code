# SIGNATURE — uk/uk_duaa_complaints_to_controllers

The query surface is the four contract queries, the input check, and the scaffold facade over a QUESTION term. Shape family: deontic.

The package layout is unchanged:

kernel -> citations -> parameters -> uk_duaa_complaints_to_controllers -> queries -> fixtures -> package facade

Every predicate carries the prefix `uk_duaa_complaints_to_controllers_`, except where the contract fixes a bare name. The four contract queries are exported both under their contract names and under prefixed aliases, for example `uk_duaa_complaints_to_controllers_acknowledgement_status/6`.

**Totality and determinism.**
- Every public query yields EXACTLY ONE solution for every input term, including:
  - unbound arguments;
  - partial lists;
  - non-lists;
  - strings;
  - out-of-range dates.
- No query fails, raises, reads a clock or returns a date as RESULT.
- Mutually exclusive clauses are guarded by explicit tests. There is no `!`, `->` or `*->`. Ground results are folded into clause heads (C17).

**Imports.** All imported figures and primitives are imported, never re-declared.

## 1. Verdict STATUS atoms

These replace the scaffold placeholders `required` / `permitted` / `not_applicable`.

**Final RESULT atoms:**
- `facilitation_duty_status/3`: `not_a_controller`, `duty_met`, `duty_not_met`.
- `acknowledgement_status/6`:
  - `complaint_received_before_19_june_2026`
  - `not_a_complaint_under_section_164a`
  - `acknowledged_within_period`
  - `acknowledged_after_period`
  - `acknowledgement_period_running`
  - `acknowledgement_period_expired`
- `response_steps_status/4` and `outcome_information_status/4`: `complaint_received_before_19_june_2026`, `not_a_complaint_under_section_164a`, `duty_met`, `duty_not_met`.

**Not-final status compounds.** These are exact functors and arities, and always come with CITATIONS [].
- `indeterminate([Key])`: exactly one bare key, the first missing key that matters. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`.
- `input_problems(Problems)`: Problems is drawn from `duplicate_key/1`, `wrong_type/1` and `unknown_key/1`.

**Argument atom:** `not_acknowledged`. It is valid only in the ACKNOWLEDGEMENT argument and is never a profile value.

## 2. Profile keys

PROFILE is `[attribute(Key, Value), ...]`. It is read ONLY with `profile_get/3`: by presence first, then by value. All keys are optional, and an absent key is never defaulted. Keys are listed in root_exports / input_contract order.

1. `is_a_controller`: crisp, `true` | `false`. Citation: s.164A(2).
2. `steps_taken_to_facilitate_complaints`: judgement, `true` | `false` | `unsure`. Citation: s.164A(2).
3. `complaint_received_under_section_164a`: crisp, `true` | `false`. Citations: s.164A(1), (3) and (4).
4. `enquiries_made_to_extent_appropriate`: judgement. Citation: s.164A(5)(a).
5. `complainant_informed_about_progress`: judgement. Citation: s.164A(5)(b).
6. `appropriate_response_steps_taken_without_undue_delay`: judgement. Citation: s.164A(4)(a).
7. `complainant_informed_of_outcome_without_undue_delay`: judgement. Citation: s.164A(4)(b).

There are no numeric keys. Dates are ARGUMENTS, not keys.

**Date arguments:**
- `receipt_date` (RECEIPT): a `date(Year, Month, Day)` term.
- `acknowledgement` (ACKNOWLEDGEMENT): such a date, or the atom `not_acknowledged`.
- `assessment_date` (ASSESSED): such a date.

A valid input date meets all of these conditions:
- It is a ground `date(Y, M, D)` of three bare integers.
- M is from 1 to 12.
- D is from 1 to the last day of that month (Gregorian).
- Y is from 1900 to 2199 inclusive.

## 3. Citation keys

These use the canonical lexicon scheme `_lexicon/citations.yaml` and appear in CITATIONS as `cite(Key)`. Never invent a shortened atom.

- `uk_dpa_2018_s_164a_1`
- `uk_dpa_2018_s_164a_2`
- `uk_dpa_2018_s_164a_3`
- `uk_dpa_2018_s_164a_4`
- `uk_dpa_2018_s_164a_4_a`
- `uk_dpa_2018_s_164a_4_b`
- `uk_dpa_2018_s_164a_5`
- `uk_dpa_2018_s_164a_5_a`
- `uk_dpa_2018_s_164a_5_b`
- `uk_si_2026_82_reg_3`
- `uk_si_2026_82_reg_3_a`
- `uk_si_2026_82_reg_7`

Deferred units (DUAA 2025 s.103(1) to (7)) are recorded in `citations.clausal` as provenance with the deferred marker. They are never emitted in CITATIONS.

**CITATIONS fixed per final result:**

| Query | Result | CITATIONS |
|---|---|---|
| facilitation_duty_status/3 | not_a_controller, duty_met, duty_not_met | [cite(uk_dpa_2018_s_164a_2)] |
| all three complaint queries | complaint_received_before_19_june_2026 | [cite(uk_si_2026_82_reg_3), cite(uk_si_2026_82_reg_3_a), cite(uk_si_2026_82_reg_7)] |
| acknowledgement_status/6 | not_a_complaint_under_section_164a | [cite(uk_dpa_2018_s_164a_1), cite(uk_dpa_2018_s_164a_3)] |
| acknowledgement_status/6 | acknowledged_within_period, acknowledged_after_period, acknowledgement_period_running, acknowledgement_period_expired | [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)] |
| response_steps_status/4 and outcome_information_status/4 | not_a_complaint_under_section_164a | [cite(uk_dpa_2018_s_164a_1), cite(uk_dpa_2018_s_164a_4)] |
| response_steps_status/4 | duty_met, duty_not_met | [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_a), cite(uk_dpa_2018_s_164a_5), cite(uk_dpa_2018_s_164a_5_a), cite(uk_dpa_2018_s_164a_5_b), cite(uk_si_2026_82_reg_7)] |
| outcome_information_status/4 | duty_met, duty_not_met | [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_b), cite(uk_si_2026_82_reg_7)] |

**open_textured CitationKey per judgement:**

| Judgement key | CitationKey |
|---|---|
| steps_taken_to_facilitate_complaints | uk_dpa_2018_s_164a_2 |
| enquiries_made_to_extent_appropriate | uk_dpa_2018_s_164a_5_a |
| complainant_informed_about_progress | uk_dpa_2018_s_164a_5_b |
| appropriate_response_steps_taken_without_undue_delay | uk_dpa_2018_s_164a_4_a |
| complainant_informed_of_outcome_without_undue_delay | uk_dpa_2018_s_164a_4_b |

## 4. Public predicates

**Contract queries:**
- `facilitation_duty_status(Profile, Result, Citations)`: the standing facilitation duty. Ladder A0 to A6. Citation: s.164A(2).
- `acknowledgement_status(Profile, ReceiptDate, Acknowledgement, AssessmentDate, Result, Citations)`: the 30-day acknowledgement duty. Ladder B0 to B7. Citations: s.164A(3); S.I. 2026/82 reg 3, reg 3(a) and reg 7.
- `response_steps_status(Profile, ReceiptDate, Result, Citations)`: appropriate response steps without undue delay. Ladder C0 to C7. Citations: s.164A(4), (4)(a), (5), (5)(a), (5)(b); reg 7.
- `outcome_information_status(Profile, ReceiptDate, Result, Citations)`: informing the complainant of the outcome. Ladder D0 to D7. Citations: s.164A(4), (4)(b); reg 7.
- `uk_duaa_complaints_to_controllers_input_problems(Profile, Problems)`: THE INPUT CHECK on the profile alone. It returns the bare flat list of problems, never wrapped. It always gives exactly one solution. Citation: none (input contract).

**Timing predicate (query type #15):**
- `uk_duaa_complaints_to_controllers_acknowledgement_last_day(ReceiptDate, LastDay)`: the last day of the s.164A(3) period, which is receipt + 29 calendar days. Missing it gives `acknowledged_after_period` or `acknowledgement_period_expired`.
  - It is defined only for a valid input ReceiptDate and FAILS otherwise.
  - It is not one of the four contract queries. Those still never return a date.
  - Citation: s.164A(3).

**Facade.** A QUESTION term wraps the profile and the dates:
- `facilitation(Profile)`
- `acknowledgement(Profile, ReceiptDate, Acknowledgement, AssessmentDate)`
- `response_steps(Profile, ReceiptDate)`
- `outcome_information(Profile, ReceiptDate)`

The facade predicates:
- `decide_uk_duaa_complaints_to_controllers(Question, Verdict)`: Verdict = `uk_duaa_complaints_to_controllers_verdict(Result, Citations)` from the matching contract query. One solution per well-formed Question. A Question of no known shape (an unbound Question included) gives `uk_duaa_complaints_to_controllers_verdict(input_problems([wrong_type(question)]), [])`. Citations come from the query answered.
- `uk_duaa_complaints_to_controllers_status(Question, Status)`: the Result only.
- `uk_duaa_complaints_to_controllers_checklist(Question, Checklist)`: the per-rule justification (query type #7). It is a list of `item(RequirementId, Status, cite(CitationKey))`, with Status `met` | `unmet(Reason)` | `unknown([Key])`. It is built with `eval_requirements/4` over `uk_duaa_complaints_to_controllers_requirement/4`. Every item carries `cite(...)`, met items included.
- `uk_duaa_complaints_to_controllers_what_if(Question, Key, Value, Verdict)`: re-decide with `attribute(Key, Value)` set in the Question's profile, using `profile_set/3`. If Key is a date argument name (`receipt_date`, `acknowledgement`, `assessment_date`), that argument is replaced instead.

**Fixtures:**
- `uk_duaa_complaints_to_controllers_fixture(Name, Question, ExpectedResult, ExpectedCitations)`: named worked cases (section 6.4).

**Result constructors.** These are exported and never called as queries:
- `indeterminate/1`
- `needs_legal_review/2`
- `open_textured/2`
- `inputs_relied_on/1`
- `input_problems/1`
- `unknown_key/1`
- `wrong_type/1`
- `duplicate_key/1`

## 5. Planned reuse (manifest `uses:`)

**formalize_lib:**
- `profile_get/3`: the only profile reader.
- `profile_has/2`, `profile_lacks/2`: presence.
- `profile_set/3`: used by what_if.
- `check_tri/4`: tri-valued judgement items in the checklist.
- `eval_requirements/4`: builds the checklist. A hand-rolled findall is lint R1.
- `item/3`, `unmet/1`, `unknown/1`, `attribute/2`: constructors.
- `memberd/2`, `not_member/2`: deterministic membership in the input check.

`assess/6` and `decide_labeled/3` are NOT used for the verdict. The five-way ladder with referrals is richer than labels(Pos, Indet, Neg). The checklist uses the kit engine; the verdict uses the LIMBS ladder.

**kit/deadline_lib:**
- `next_day/2`: the day step for receipt + 29.
- `month_last_day/3`: Gregorian date validity. It must handle 2200 as a non-leap year.
- `date_on_or_before/2`, `date_before/2`, `date_after/2`: comparisons on `date(Y, M, D)` compounds.

`deadline/4` is NOT used unless its PeriodDays semantics is verified to be trigger + N days with no weekend shift. The five worked last days must hold either way. Do not hand-roll a calendar day count.

**library(datetime):** not used.
- `date/3` is not registered (only `date/4`).
- Inputs arrive as compound `date(Y, M, D)` terms.
- Comparisons go through deadline_lib, never `<`.
- `@<` on compound dates is avoided in favour of the deadline_lib primitives.

**validate_props (tests):** `run_props/1` with:
- `prop_totality/3` and `prop_determinism/3`: exactly one solution across generated profiles and date triples;
- `prop_citation_complete/3`;
- `prop_boundary_coverage/2`: 2026-06-18/19, LAST and LAST+1;
- `prop_missing_key_coverage/3`.

**kit/query_combinators:** not needed. what_if uses `profile_set/3`.

**No `_common` deontic backbone predicate is required.** If the family backbone exports a `needs_legal_review` builder with the same exact term shape, import it rather than re-defining it.

## 6. Determination slice: uk_duaa_complaints_to_controllers.clausal

This is the only slice. It is self-contained for the complaints-to-controllers duties: its value facts, its arithmetic, its ladders, its checklist rows and its verdict.

### 6.1 Value facts owned by this slice

```
:- constant_value(acknowledgement_period_days, 30).
:- constant_value(acknowledgement_last_day_offset_days, 29).   % day of receipt is day 1 (reading 6, Q1)
:- constant_value(commencement_year, 2026).
:- constant_value(commencement_month, 6).
:- constant_value(commencement_day, 19).          % reg 3(a), reg 7
:- constant_value(last_precommencement_day, 18).  % 2026-06-18 is the last day outside reg 7
:- constant_value(earliest_input_year, 1900).
:- constant_value(latest_input_year, 2199).
```

Relations owned by this slice:
- `acknowledgement_last_day_offset_days` is read as `#acknowledgement_period_days - 1`, with a test asserting the relation.
- `uk_duaa_complaints_to_controllers_last_day_before_commencement(date(2026, 6, 18))` is built from the constants.
- `judgement_citation(Key, CitationKey)`: the five rows of the table in section 3.
- `profile_key(Key, crisp)` and `profile_key(Key, judgement)`: seven rows, in contract order.

### 6.2 Rules and requirements

**Step 0 for every query.** Compute `Problems`: the profile problems, then the date problems.
- If `Problems \== []`, give `input_problems(Problems)` and `[]`.
- Every later clause is guarded by `Problems == []`.

**Date problems, in this order, each at most once.** Each condition is a disjoint guarded clause producing either `[]` or `[wrong_type(Name)]`.
- `wrong_type(receipt_date)`: RECEIPT is not a valid input date.
- `wrong_type(acknowledgement)` when any of these holds:
  - it is neither a valid input date nor `not_acknowledged`;
  - (2b) it is a valid date strictly before a valid RECEIPT;
  - (2c) it is a valid date strictly after a valid ASSESSED.
- `wrong_type(assessment_date)` when either holds:
  - it is not a valid input date;
  - (3b) it is a valid date strictly before a valid RECEIPT.

Each check names its own argument only.

**Input check (profile).** The output is one deterministic list.
- First, test that the profile is a proper attribute list. Every element must be `attribute(K, V)`, and no K may be a compound holding a variable. Otherwise the result is `[wrong_type(profile)]`.
- Then, for each of the seven keys in order:
  - `duplicate_key(K)` if it occurs twice or more. Count with `==`. Values are not read.
  - Otherwise, `wrong_type(K)` if its value is not ground or not of its type.
- Then `unknown_key(K)` for each non-contract key, in order of first occurrence. Identity is `==`, so distinct variables are distinct keys. The value is never checked.

**Facilitation ladder (A).** One clause per row:
- A1: `is_a_controller` false gives `not_a_controller`.
- A2: `is_a_controller` absent gives `indeterminate([is_a_controller])`.
- A3: `is_a_controller` true and `steps_taken_to_facilitate_complaints` absent gives `indeterminate([steps_taken_to_facilitate_complaints])`.
- A4: steps false gives `duty_not_met`.
- A5: steps unsure gives a referral with Pairs `[steps_taken_to_facilitate_complaints-unsure]`.
- A6: steps true gives `duty_met`.

**Acknowledgement ladder (B).** LAST = receipt + 29 days, by stepping `next_day/2` #acknowledgement_last_day_offset_days times with an integer countdown.
- B1: RECEIPT on or before 2026-06-18 gives `complaint_received_before_19_june_2026`. This holds whatever the complaint key is, absent included.
- B2: complaint key false gives `not_a_complaint_under_section_164a`.
- B3: complaint key absent gives `indeterminate([complaint_received_under_section_164a])`.
- B4: ACKNOWLEDGEMENT a date on or before LAST gives `acknowledged_within_period`.
- B5: ACKNOWLEDGEMENT a date after LAST gives `acknowledged_after_period`.
- B6: `not_acknowledged` and ASSESSED on or before LAST gives `acknowledgement_period_running`.
- B7: `not_acknowledged` and ASSESSED after LAST gives `acknowledgement_period_expired`.

B4 to B7 require RECEIPT on or after 2026-06-19 and the complaint key true.

**Response steps ladder (C).**
- C1: RECEIPT on or before 2026-06-18 gives `complaint_received_before_19_june_2026`.
- C2: complaint key false gives `not_a_complaint_under_section_164a`.
- C3: complaint key absent gives `indeterminate([complaint_received_under_section_164a])`.
- C4: any of the three judgements false gives `duty_not_met`.
- C5: otherwise, the first absent judgement, in key order, gives `indeterminate([Key])`.
- C6: otherwise, the first unsure judgement gives `needs_legal_review(open_textured(Key, cite(CK)), [inputs_relied_on([enquiries_made_to_extent_appropriate-V1, complainant_informed_about_progress-V2, appropriate_response_steps_taken_without_undue_delay-V3])])`.
- C7: all three true gives `duty_met`.

Implementation notes for C:
- C4 must answer ONCE even when two or three keys are false. Use a single clause testing `memberd(false, [V1, V2, V3])` over values read once, never one clause per key.
- C5 and C6 each take the FIRST in order. Use disjoint guarded clauses, one per position, with the earlier positions required to be present (C5) or true (C6).

**Outcome ladder (D).**
- D1: RECEIPT on or before 2026-06-18 gives `complaint_received_before_19_june_2026`.
- D2: complaint key false gives `not_a_complaint_under_section_164a`.
- D3: complaint key absent gives `indeterminate([complaint_received_under_section_164a])`.
- D4: outcome key absent gives `indeterminate([complainant_informed_of_outcome_without_undue_delay])`.
- D5: outcome key false gives `duty_not_met`.
- D6: outcome key unsure gives a referral with Pairs `[complainant_informed_of_outcome_without_undue_delay-unsure]`.
- D7: outcome key true gives `duty_met`.

**Checklist rows (`uk_duaa_complaints_to_controllers_requirement(RequirementId, Profile, Status, Citation)`).** RequirementId comes first.
- `controller_status`: cite s.164A(2).
- `facilitation_steps`: cite s.164A(2).
- `complaint_under_section_164a`: cite s.164A(1).
- `enquiries_to_extent_appropriate`: cite s.164A(5)(a).
- `progress_information`: cite s.164A(5)(b).
- `appropriate_response_steps`: cite s.164A(4)(a).
- `outcome_information`: cite s.164A(4)(b).

The Question's argument rows:
- `received_on_or_after_commencement`: cite reg 7.
- `acknowledged_within_thirty_days`: cite s.164A(3).

Each row has exactly three clauses: met / unmet / unknown. `unsure` maps to `unknown([Key])` via `check_tri/4`.

### 6.3 Verdict atoms of this slice

All atoms of section 1. The verdict wrapper is `uk_duaa_complaints_to_controllers_verdict/2`.

### 6.4 Fixtures (worked cases, all asserted in tests)

Acknowledgement cases. Unless stated otherwise, the profile is `[attribute(complaint_received_under_section_164a, true)]`.

| Receipt | Acknowledgement | Assessed | Profile | Result |
|---|---|---|---|---|
| 2026-06-19 | 2026-07-18 | 2026-07-20 | complaint key true | acknowledged_within_period |
| 2026-06-19 | 2026-07-19 | 2026-07-20 | complaint key true | acknowledged_after_period |
| 2026-06-19 | not_acknowledged | 2026-07-18 | complaint key true | acknowledgement_period_running |
| 2026-06-19 | not_acknowledged | 2026-07-19 | complaint key true | acknowledgement_period_expired |
| 2026-06-18 | any valid | any valid | empty profile | complaint_received_before_19_june_2026 |
| 2030-05-10 | 2030-05-09 | any valid | any | input_problems([wrong_type(acknowledgement)]) |
| 2030-05-10 | not_acknowledged | 2030-05-09 | any | input_problems([wrong_type(assessment_date)]) |
| 2027-02-29 | any | any | any | input_problems([wrong_type(receipt_date)]) |

Last-day cases:

| Receipt | Last day |
|---|---|
| 2026-12-15 | 2027-01-13 |
| 2028-02-10 | 2028-03-10 |
| 2027-02-10 | 2027-03-11 |
| 2199-12-31 | 2200-01-29 |

Facilitation cases:
- `[attribute(is_a_controller, false)]` gives `not_a_controller`.
- controller true with steps unsure gives a referral on s.164A(2).

Response steps cases:
- enquiries unsure and progress absent gives `indeterminate([complainant_informed_about_progress])`.
- all three false gives `duty_not_met`, exactly once.

Input check cases:
- `[attribute(is_a_controller, true), attribute(is_a_controller, true)]` gives `[duplicate_key(is_a_controller)]`.
- `[attribute(X, 1), attribute(Y, 2)]` gives `[unknown_key(X), unknown_key(Y)]`.

### 6.5 Shared predicates (kernel.clausal only)

The slice shares these with queries, fixtures and the facade, so they live in kernel.clausal:
- `uk_duaa_complaints_to_controllers_valid_input_date/1`
- `uk_duaa_complaints_to_controllers_date_on_or_before/2`, a thin wrapper over the deadline_lib import (no re-definition).
- the result-constructor declarations.

Nothing else is shared.

## 7. Tests (seven modes, v2 manifest)

- **Per-rule unit tests:** every limb A0 to A7, B0 to B7, C0 to C7 and D0 to D7, each with a positive test and a paired negative test.
- **Boundary tests:** 2026-06-18/19, LAST and LAST+1, leap and century years, and the year 2200 output.
- **Input-check tests:** variables, strings, partial lists and duplicates.
- **Exactly-one-solution tests:** `findall` plus `length(Solutions, 1)` for every query.
- **Irrelevant-key invariance:** keys a query does not read never change its answer.
- **Citation completeness.**
- **Fixture round-trip** through the facade.
