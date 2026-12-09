# SIGNATURE — ind/dpdp_significant_fiduciary

## Public query surface

The CONTRACT queries are the following:

- `duty_status(DUTY, PROFILE, RESULT, CITATIONS)`
- `assessment_period(NOTIFIED, ON, PERIOD)`
- `duty_contents(TOPIC, ITEMS)`
- `dpdp_significant_fiduciary_input_problems(PROFILE, PROBLEMS)`

The scaffold FACADE sits on top of them:

- `decide_dpdp_significant_fiduciary(PROFILE, dpdp_significant_fiduciary_verdict(STATUS, CITATIONS))`
- `dpdp_significant_fiduciary_status(PROFILE, STATUS)`
- `dpdp_significant_fiduciary_checklist(PROFILE, CHECKLIST)`
- `dpdp_significant_fiduciary_what_if(PROFILE, KEY, VALUE, VERDICT)`
- the fixtures

The engine form is fixed:

- Every date is `date(Y, M, D)` of bare integers: Y at least 1 with no upper bound, M from 1 to 12, and D a real Gregorian day.
- Every atom is bare.
- CITATIONS is a set-like list of `cite(KEY)`.

Three claims hold for every public predicate:

- **Totality and determinism:** it yields EXACTLY ONE solution for every input in its domain.
- **Input check:** the input check yields exactly one solution for EVERY term and never raises.
- **No duplicate answers:** no answer is yielded twice; the scorer counts solutions.

There are no imported statutory figures. The two value facts (the rule 13 commencement and the twelve-month period) are declared in the slice.

## STATUS atoms

The scaffold placeholders `required, permitted, not_applicable` are replaced by the atoms below.

### duty_status RESULT (contract)

Final results:

- `required`
- `required_once_every_twelve_months`
- `required_period_not_prescribed`
- `not_required`
- `not_in_force`

Non-final results always have CITATIONS `[]`:

- `indeterminate([KEY])`, where KEY is exactly one key and the bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)), [inputs_relied_on([is_significant_data_fiduciary-unsure])])`
- `input_problems(PROBLEMS)`

### assessment_period PERIOD (contract)

- `twelve_month_period(date(Y1, M1, D1), date(Y2, M2, D2))`
- `before_notification`
- `input_problems(PROBLEMS)`, where PROBLEMS is drawn from `[wrong_type(notified_date), wrong_type(on_date)]` in that order.

### Facade verdict STATUS

These map onto query type #2:

- `subject_to_additional_obligations` (eligible)
- `not_subject_to_additional_obligations` (ineligible)
- `indeterminate([KEY])` (indeterminate)
- `needs_legal_review(...)` (indeterminate)
- `input_problems(PROBLEMS)` (indeterminate)

### Input problem terms

- `wrong_type(KEY)`
- `duplicate_key(KEY)`
- `unknown_key(KEY)`
- `wrong_type(profile)`

### Content atoms

- `represents_significant_data_fiduciary`
- `based_in_india`
- `individual_responsible_to_governing_body`
- `grievance_redressal_point_of_contact`
- `description_of_rights_and_purposes_of_processing`
- `assessment_and_management_of_risk_to_rights`
- `significant_observations_of_assessment_and_audit`

### Result constructors

These are exported and never called as queries: `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `inputs_relied_on/1`, `provenance/2`, `content_item/2`, `twelve_month_period/2`, `date/3`.

## Profile keys (root_exports and input_contract order)

The order below is the order of `root_exports` and `input_contract`. The short name is the one the ladders use.

1. `section_10_in_force_on_reference_date` (F) — CRISP, `true` or `false`.
2. `is_significant_data_fiduciary` (N) — JUDGEMENT, `true`, `false` or `unsure`. It is the only PAIRS key.
3. `reference_date` (D) — DATE, a ground `date(Y, M, D)` of a real Gregorian day.
4. `processes_specified_personal_data` (S) — CRISP, `true` or `false`.

All keys are read only with `profile_get/3`, `profile_has/2` and `profile_lacks/2`, by presence first and then by value. No key is an `attested(...)` envelope.

## Citation-key atoms (canonical lexicon; never shortened)

### Emitted by some result

- `in_dpdp_act_2023_s_2_l`
- `in_dpdp_act_2023_s_2_z`
- `in_dpdp_act_2023_s_10_1`
- `in_dpdp_act_2023_s_10_2_a`
- `in_dpdp_act_2023_s_10_2_a_i`
- `in_dpdp_act_2023_s_10_2_a_ii`
- `in_dpdp_act_2023_s_10_2_a_iii`
- `in_dpdp_act_2023_s_10_2_a_iv`
- `in_dpdp_act_2023_s_10_2_b`
- `in_dpdp_act_2023_s_10_2_c_i`
- `in_dpdp_act_2023_s_10_2_c_ii`
- `in_dpdp_act_2023_s_10_2_c_iii`
- `in_dpdp_rules_2025_r_1_4`
- `in_dpdp_rules_2025_r_13_1`
- `in_dpdp_rules_2025_r_13_2`
- `in_dpdp_rules_2025_r_13_3`
- `in_dpdp_rules_2025_r_13_4`

### Pinned for meaning, emitted by no result

- `in_dpdp_act_2023_s_2_c`
- `in_dpdp_act_2023_s_2_i`

These two are recorded in `citations.clausal` with their source units and no limb.

### Not limbed, so no key

s 10(1)(a) to (f), rule 1(1) to (3), rule 13(5) and the Seventh Schedule have no key. They are recorded in NOTES only.

### Source units

Every key maps to its unit. For example, `in_dpdp_act_2023_s_10_2_a` maps to `in-dpdp-act-2023-meity-pdf#s10_2_a`, and `in_dpdp_rules_2025_r_13_4` maps to `in-dpdp-rules-2025-meity-pdf#r13_4`.

## Public predicates (one line each)

- `duty_status(Duty, Profile, Result, Citations)`: whether DUTY is owed on the reference day. The input check comes first, then the ladder of DUTY's group (see the slice). Cites s 10(2)(a), (b), (c)(i) to (iii), s 10(1), s 2(l), s 2(z), r 1(4) and r 13(1) to (4).
- `assessment_period(NotifiedDate, OnDate, Period)`: the rule 13(1) twelve-month period holding OnDate, counted from NotifiedDate. Gives `before_notification` for an earlier day and `input_problems` for a bad date. Cites rule 13(1), with no citation output.
- `duty_contents(Topic, Items)`: ONE fixed list of `content_item(Name, cite(Key))`, as a single solution. Cites s 10(2)(a)(i) to (iv), s 10(2)(c)(i) and r 13(2).
- `dpdp_significant_fiduciary_input_problems(Profile, Problems)`: the input check against the typed input_contract. It never fails and never raises. Cites the input contract.
- `decide_dpdp_significant_fiduciary(Profile, dpdp_significant_fiduciary_verdict(Status, Citations))`: the facade eligibility verdict over the seven duties. Citations are the set-like union of the CITATIONS of every owed duty for `subject_to_additional_obligations`, the union of all seven duties' CITATIONS for `not_subject_to_additional_obligations`, and `[]` otherwise. Cites the units of the duties consulted.
- `dpdp_significant_fiduciary_status(Profile, Status)`: the Status of the verdict above, with one solution.
- `dpdp_significant_fiduciary_checklist(Profile, Checklist)`: seven `item(Duty, DutyResult, cite(DutyUnitKey))` items in duty order, built with `eval_requirements/4`. The duty units are:
  - `data_protection_officer`: `s_10_2_a`
  - `independent_data_auditor`: `s_10_2_b`
  - `periodic_impact_assessment`: `s_10_2_c_i`
  - `periodic_audit`: `s_10_2_c_ii`
  - `report_to_board`: `r_13_2`
  - `algorithmic_due_diligence`: `r_13_3`
  - `specified_data_kept_in_india`: `r_13_4`
  - The full key is used every time, for example `cite(in_dpdp_act_2023_s_10_2_a)`.
- `dpdp_significant_fiduciary_what_if(Profile, Key, Value, Verdict)`: the verdict with Key set to Value. It uses `kit.query_combinators` `what_if/5` with the closure `decide_dpdp_significant_fiduciary`. If `override_key/4` does not accept attribute lists, it falls back to `profile_set/3` followed by a decide.
- `dpdp_significant_fiduciary_fixture(Name, Profile)` and `dpdp_significant_fiduciary_fixture_expectation(Name, Duty, Result)`: the fixtures (see below).

## Planned reuse (manifest `uses:`)

- **formalize_lib:**
  - profile access: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`
  - checklist building: `eval_requirements/4`, `member_matching/2`
  - constructors: `item/3`, `attribute/2`, `value/1`, `absent/1`
- **kit.deadline_lib:** `month_last_day/3`, used for real-day validity, the clamped anniversary and the day before an anniversary.
  - It does NOT use `deadline_months_after/3`, because that is last-day-from-day-after, not same-day, and rule 1(4) and rule 13(1) are read as same-day.
  - It does NOT use `prev_day/2`, `date_before/2` or `date_on_or_after/2`, because their date representation is not verified for the unbounded `date(Y, M, D)` compound. The kernel equivalents are used instead.
- **kit.query_combinators:** `what_if/5`.
- **validate_props** (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- **list_item/3** (built in): fixture tables in tests.
- **Not used:**
  - `assess/6`: the facade's 'any duty owed' semantics is not all-met. The verdict is classified locally over the `eval_requirements/4` checklist.
  - `check_tri/4`: the judgement goes through the ladder heads so that the referral carries PAIRS.
  - `library(datetime)` native objects: see NOTES S3 decision 16.

## Slice: `dpdp_significant_fiduciary.clausal`

This file is self-contained for the whole legal concept: the designation-gated duties of s 10(2) and rule 13.

### Value facts owned here (not in a shared constants file)

- `:- constant_value(rules_gazette_publication_date, date(2025, 11, 13)).` Source: the rule 1(4) pin label (Hindi header date). Flagged as Q5.
- `:- constant_value(rule_13_commencement_offset_months, 18).` Source: rule 1(4).
- `:- constant_value(assessment_period_months, 12).` Source: rule 13(1). The year step is `constant(assessment_period_months) // 12`, which equals 1.
- The derived date `rule_13_commencement_date(date(2027, 5, 13))` is computed by same-day month addition, in exact integers:
  - total months = `Y * 12 + (M - 1) + 18`
  - year = total months `// 12`
  - month = total months `mod 12 + 1`
  - the day is kept and clamped by `month_last_day/3` (no clamp is needed here)
  - A test pins the result to `date(2027, 5, 13)`.
- `duty_group/2` facts:
  - `data_protection_officer` and `independent_data_auditor`: `act_duty`
  - `periodic_impact_assessment` and `periodic_audit`: `periodic_duty`
  - `report_to_board` and `algorithmic_due_diligence`: `rule_13_duty`
  - `specified_data_kept_in_india`: `localisation_duty`
- Per-duty citation facts, one fact per duty and step:
  - `act_duty_citations(Duty, NotInForceCitations, RequiredCitations)`:
    - `data_protection_officer`: `[cite(in_dpdp_act_2023_s_10_2_a)]` and `[cite(in_dpdp_act_2023_s_10_2_a), cite(in_dpdp_act_2023_s_2_l)]`
    - `independent_data_auditor`: `[cite(in_dpdp_act_2023_s_10_2_b)]` and `[cite(in_dpdp_act_2023_s_10_2_b)]`
  - `periodic_duty_unit(Duty, UnitKey)`:
    - `periodic_impact_assessment`: `in_dpdp_act_2023_s_10_2_c_i`
    - `periodic_audit`: `in_dpdp_act_2023_s_10_2_c_ii`
  - `rule_13_duty_unit(Duty, UnitKey)`:
    - `report_to_board`: `in_dpdp_rules_2025_r_13_2`
    - `algorithmic_due_diligence`: `in_dpdp_rules_2025_r_13_3`
  - `duty_unit(Duty, UnitKey)`: the seven checklist provenance units.
- Shared citation lists:
  - `not_required_citations` is `[cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z)]`.
  - The localisation version adds `cite(in_dpdp_rules_2025_r_13_4)`.
  - The rule 13 `not_in_force` citations are `[cite(in_dpdp_act_2023_s_10_2_c_iii), cite(in_dpdp_rules_2025_r_1_4)]`.
- `duty_contents/2`: three fact clauses whose head carries the whole list, one clause per topic and one solution each, in the order and with the atoms of the contract (4, 2 and 1 items).

### Readings

Each key is read into a reading term, two disjoint clauses per key:

- `key_reading(Profile, Key, value(Value))` through `profile_get/3`.
- `key_reading(Profile, Key, absent([Key]))` through `profile_lacks/2`.

The date is classed into a timing atom:

- `absent`
- `before_rule_13`, when D is earlier than the rule 13 commencement date (kernel `calendar_day_before/2`)
- `rule_13_in_force`, when D is that day or later

The three classes are disjoint.

### Rules (ladders)

Every result and citation constant is folded into a clause HEAD (C17), with one clause per disjoint route. There is no cut, no if-then-else and no soft-cut. Disjointness comes from head unification on the readings, so each call has exactly one solution.

**0. Entry.** `duty_status/4` runs `dpdp_significant_fiduciary_input_problems/2` once.

- With `[_|_]`, the result is `input_problems(PROBLEMS)` with `[]` citations.
- With `[]`, the call dispatches on `duty_group/2`.

**A. act_duty ladder (F, N).** D and S are never read.

| Step | Condition | RESULT | CITATIONS |
|---|---|---|---|
| 1 | F absent | `indeterminate([section_10_in_force_on_reference_date])` | `[]` |
| 2 | F false | `not_in_force` | NotInForceCitations |
| 3 | F true, N false | `not_required` | `not_required_citations` |
| 4 | F true, N absent | `indeterminate([is_significant_data_fiduciary])` | `[]` |
| 5 | F true, N unsure | `needs_legal_review(...)` | `[]` |
| 6 | F true, N true | `required` | RequiredCitations |

**B. periodic_duty ladder (F, N, D).** S is never read. Unit is the duty's `periodic_duty_unit/2` key.

| Step | Condition | RESULT | CITATIONS |
|---|---|---|---|
| 1 | F absent | `indeterminate([section_10_in_force_on_reference_date])` | `[]` |
| 2 | F false | `not_in_force` | `[cite(Unit)]` |
| 3 | F true, N false | `not_required` | `not_required_citations` |
| 4 | F true, N absent | `indeterminate([is_significant_data_fiduciary])` | `[]` |
| 5 | F true, N true or unsure, D absent | `indeterminate([reference_date])` | `[]` |
| 6 | F true, N unsure, D present | review | `[]` |
| 7 | F true, N true, D `before_rule_13` | `required_period_not_prescribed` | `[cite(Unit), cite(in_dpdp_rules_2025_r_1_4)]` |
| 8 | F true, N true, D `rule_13_in_force` | `required_once_every_twelve_months` | `[cite(Unit), cite(in_dpdp_rules_2025_r_13_1)]` |

**C. rule_13_duty ladder (F, D, N).** S is never read.

| Step | Condition | RESULT | CITATIONS |
|---|---|---|---|
| 1 | F false | `not_in_force` | rule 13 `not_in_force` citations |
| 2 | F true or absent, D `before_rule_13` | `not_in_force` | the same two citations |
| 3 | F absent, D absent or `rule_13_in_force` | `indeterminate([section_10_in_force_on_reference_date])` | `[]` |
| 4 | F true, D absent | `indeterminate([reference_date])` | `[]` |
| 5 | F true, D `rule_13_in_force`, N false | `not_required` | `not_required_citations` |
| 6 | F true, D `rule_13_in_force`, N absent | `indeterminate([is_significant_data_fiduciary])` | `[]` |
| 7 | F true, D `rule_13_in_force`, N unsure | review | `[]` |
| 8 | F true, D `rule_13_in_force`, N true | `required` | `[cite(Unit)]`, Unit = `rule_13_duty_unit/2` |

**D. localisation_duty ladder (F, D, N, S).**

| Step | Condition | RESULT | CITATIONS |
|---|---|---|---|
| 1 to 4 | as ladder C | as ladder C | as ladder C |
| 5 | F true, D in force, N false | `not_required` | localisation `not_required` citations (three) |
| 6 | F true, D in force, N true, unsure or absent, S false | `not_required` | the same three citations |
| 7 | F true, D in force, N absent, S true or absent | `indeterminate([is_significant_data_fiduciary])` | `[]` |
| 8 | F true, D in force, N true or unsure, S absent | `indeterminate([processes_specified_personal_data])` | `[]` |
| 9 | F true, D in force, N unsure, S true | review | `[]` |
| 10 | F true, D in force, N true, S true | `required` | `[cite(in_dpdp_rules_2025_r_13_4)]` |

In ladder D, 'D in force' means D is `rule_13_in_force`.

**E. assessment_period/3.**

- Step 1 uses kernel `real_calendar_day/1` on each argument.
  - The problem list is built by two disjoint clauses per argument: wrong yields `[wrong_type(X)]` and right yields `[]`.
  - The two lists are appended in order.
  - A non-empty list gives `input_problems(PROBLEMS)`.
- Step 2: ON before NOTIFIED (kernel `calendar_day_before/2`) gives `before_notification`.
- Step 3:
  - The candidate index is `CandidateIndex is OnYear - NotifiedYear`.
  - If `anniversary(Notified, CandidateIndex)` is on or before ON, then K is CandidateIndex; otherwise K is `CandidateIndex - 1`. These are two disjoint clauses.
  - START is `anniversary(Notified, K)`.
  - END is `day_before(anniversary(Notified, K + 1))`.
  - The result is `twelve_month_period(START, END)`.
- `anniversary/3` keeps the month and day, except that 29 February in a common year becomes 28 February. It is always counted from NOTIFIED.

**F. dpdp_significant_fiduciary_input_problems/2.** It works on the term's structure, because `profile_get/3` assumes a well-formed list.

- `proper_attribute_list/1` must hold: the term is nonvar, ends in `[]`, and every element is nonvar `attribute(_, _)`. Otherwise PROBLEMS is `[wrong_type(profile)]`.
- For each contract key, in input_contract order:
  - `duplicate_key(Key)` if it occurs more than once. Occurrences are counted by `==`, and no value is read.
  - Otherwise `wrong_type(Key)` if its value fails the type test. An unbound value fails.
- Then `unknown_key(Key)` once per distinct non-contract key, in order of first occurrence by `==`. Non-atom and unbound keys are included, as given.
- The type tests are:
  - crisp: one of `true` or `false`
  - judgement: one of `true`, `false` or `unsure`
  - date: kernel `real_calendar_day/1`
- The check never fails and never raises; it is total over all terms.

**G. Facade.**

- The checklist is built with `eval_requirements(DutyIds, Profile, facade_requirement, Items)`.
  - The closure is `facade_requirement(Duty, Profile, Result, cite(UnitKey))`, which calls `duty_status/4` and `duty_unit/2`.
  - DutyIds are the seven duties, in contract order.
- The verdict is classified by disjoint clauses over `member_matching/2` tests, in the order of NOTES S3 decision 17.
  - The indeterminate key is the first in root order among the keys named by the duties.
  - Citations are unioned with `sort/2`, which works on `cite` atoms only and never on dates.

### Verdict atoms

The verdict atoms are those listed under STATUS atoms above.

### Shared predicates

The slice SHARES only the domain-neutral calendar helpers, which live in `kernel.clausal`. No legal content is shared; there is no second slice.

## kernel.clausal (shared floor, domain-neutral)

- `real_calendar_day(Term)`: Term is a ground `date(Y, M, D)` with integer Y at least 1, M from 1 to 12, and D from 1 to `month_last_day(Y, M)`. It fails, never raises, for anything else, unbound terms included.
- `calendar_day_before(Earlier, Later)` and `calendar_day_on_or_after(Later, Earlier)`: lexicographic integer comparison on (Y, M, D).
- `day_before(Date, Previous)`: built from `month_last_day/3` across month and year ends.
- `clamped_same_day(Year, Month, Day, Date)`: the day is clamped to `month_last_day`.
- These helpers are kit candidates; see NOTES S2.

## Other layers

- **citations.clausal:** the 19 citation keys of this file, each with its source unit and a short gloss.
- **parameters.clausal:** holds NO statutory figures; they live in the slice. It holds the typed input contract only: the key order and the type of each key (`crisp`, `judgement`, `date`).
- **queries.clausal:** re-exports the contract queries and defines the facade predicates.

## Fixtures (fixtures.clausal)

Each fixture is `dpdp_significant_fiduciary_fixture(Name, Profile)`, with expectations per duty in `dpdp_significant_fiduciary_fixture_expectation/3`.

- `notified_after_commencement`: F true, N true, D `date(2027, 6, 1)`, S true. Every duty is owed; the periodic duties give `required_once_every_twelve_months`.
- `notified_before_rule_13`: F true, N true, D `date(2026, 12, 1)`. The periodic duties give `required_period_not_prescribed`, and the rule 13 duties give `not_in_force`.
- `rule_13_first_day`: D `date(2027, 5, 13)`. This is the boundary day, and rule 13 is in force.
- `rule_13_day_before`: D `date(2027, 5, 12)`.
- `section_10_not_in_force`: F false, N false. Every duty is `not_in_force` (reading 13).
- `not_designated`: F true, N false, D `date(2027, 6, 1)`. Every duty is `not_required`.
- `designation_unsure`: F true, N unsure, D `date(2027, 6, 1)`, S true. Every duty goes to review.
- `designation_unsure_specification_missing`: the same as above with S absent. Localisation gives `indeterminate([processes_specified_personal_data])`.
- `no_specified_data`: F true, N true, D `date(2027, 6, 1)`, S false.
- `empty_profile`: `[]`.
- `bad_types`: N given `maybe`, and D given `date(2027, 2, 30)`.
- `duplicate_and_unknown`: F twice, plus an unknown key `turnover_inr_paise`.

There are also assessment_period cases:

| NOTIFIED | ON | PERIOD |
|---|---|---|
| `date(2027, 7, 1)` | `date(2028, 6, 30)` | `twelve_month_period(date(2027, 7, 1), date(2028, 6, 30))` |
| `date(2028, 2, 29)` | `date(2029, 3, 1)` | `twelve_month_period(date(2029, 2, 28), date(2030, 2, 27))` |
| `date(2028, 2, 29)` | `date(2032, 2, 28)` | `twelve_month_period(date(2031, 2, 28), date(2032, 2, 28))` |
| ON earlier than NOTIFIED | | `before_notification` |
| `date(0, 1, 1)` | `foo` | `input_problems([wrong_type(notified_date), wrong_type(on_date)])` |

## Tests (seven modes, v2 manifest)

The per-rule tests cover every ladder step of all seven duties, with positive and negative tests paired on the same case. They also cover:

- the boundary days 12 and 13 May 2027
- the 29 February periods
- the input check over hostile terms: an unbound profile, a partial list, an unbound element, a non-atom key and an unbound value
- `length/2` equal to 1 on `findall` for every query, so that no answer comes twice
- citation completeness, through `bad_citation/1`
- missing-key coverage
- the facade verdict and checklist
- what-if flips, for example N moving from `unsure` to `true`
