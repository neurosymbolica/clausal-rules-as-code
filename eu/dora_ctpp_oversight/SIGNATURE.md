# SIGNATURE — eu/dora_ctpp_oversight

This is the authoring plan for package `eu/dora_ctpp_oversight`. The predicate prefix is `dora_ctpp_oversight_`. The shape family is deontic. The manifest is v2.

The layout is kept as scaffolded:

`kernel -> citations -> parameters -> dora_ctpp_oversight -> queries -> fixtures -> package facade`

## 0. Public query surface (summary)

### The six order queries and the input check

The interface fixes these names. They are kept even where they lack the package prefix, because the called contract is non-negotiable.

- `ctpp_oversight_duties_required/3`
- `ctpp_lead_overseer_powers/3`
- `ctpp_response_window_status/3`
- `ctpp_periodic_penalty_payment_status/3`
- `ctpp_periodic_penalty_payment_limits/3`
- `ctpp_competent_authority_measure_condition/3`
- `dora_ctpp_oversight_input_problems/2`

### The scaffold facade

- `decide_dora_ctpp_oversight/2`
- `dora_ctpp_oversight_status/2`
- `dora_ctpp_oversight_checklist/2`
- `dora_ctpp_oversight_what_if/4`
- `dora_ctpp_oversight_fixture/2`

### Totality and determinism

- Every public predicate is total over every term.
- Every public predicate yields EXACTLY ONE solution, so a correct answer is never yielded twice.
- The input check never fails and never raises.
- No public predicate returns a float or a string.

### Query-type mapping

- **#2 eligibility** — `dora_ctpp_oversight_status/2`, the verdict on whether THE PROVIDER is subject to the oversight framework.
- **#7 justification** — `dora_ctpp_oversight_checklist/2`. Its items carry `cite(...)` provenance per item.
- **#15 deadline** — `ctpp_response_window_status/3` (LAST_DAY; the consequence of missing it is `window_closed(LAST_DAY)`) and `ctpp_periodic_penalty_payment_status/3` (FIRST_DAY).

## 1. Verdict STATUS atoms (replacing `required | permitted | not_applicable`)

### Facade status (`dora_ctpp_oversight_status/2` and `decide_dora_ctpp_oversight/2`)

| Status | When |
|---|---|
| `input_problems(PROBLEMS)` | THE INPUT CHECK is non-empty. Checked first. |
| `not_designated_as_critical` | `provider_designated_as_critical` is `false`. |
| `indeterminate([provider_designated_as_critical])` | The designation key is absent. |
| `subject_to_oversight` | `provider_designated_as_critical` is `true`. The detail is in the checklist. |

The bare atom `indeterminate` is never written (the atom-shadowing trap).

### Result vocabulary of the six queries (verdict_vocabulary)

The atoms `true` and `false` are not listed.

**Final atoms:**

- `not_designated_as_critical`
- `no_penalty_ground_recommendation`
- `no_penalty_ground_full_compliance`
- `penalty_decision_required`
- `lead_overseer_agreement_required`
- `no_article_33_5_condition`

**Final compounds:**

- `required/1`
- `powers/1`
- `window_open/1`
- `window_closed/1`
- `window_not_yet_open/1`
- `penalty_waiting_period_running/1`
- `penalty_limits/2`
- `amount/2`
- `date/3`

**Status compounds:**

- `indeterminate/1` (MISSING_KEYS holds exactly one bare key)
- `input_problems/1`

**Problem terms:**

- `duplicate_key/1`
- `wrong_type/1`
- `unknown_key/1`

**Duty atoms**, in scored order:

1. `transmit_subcontracting_information_to_lead_overseer`
2. `cooperate_in_good_faith_with_lead_overseer`

**Power atoms**, in scored order:

1. `request_information_and_documentation`
2. `conduct_general_investigations_and_inspections`
3. `request_remediation_reports`
4. `issue_recommendations`
5. `recommend_refraining_from_further_subcontracting`

**Enumeration atoms:**

- `response_window`: `oversight_plan_statement`, `recommendation_information`
- `measure_power`: `information_request`, `general_investigation`, `inspection`, `remediation_report_request`, `recommendation`
- `measure_compliance`: `full`, `partial`, `none`

## 2. Profile keys (input_contract order = root_exports order)

PROFILE is `[attribute(KEY, VALUE), ...]`. It is read only with `formalize_lib` `profile_get/3`, `profile_has/2` and `profile_lacks/2`.

| # | Key | Type |
|---|---|---|
| 1 | `provider_designated_as_critical` | crisp `true` / `false` |
| 2 | `response_window` | enumeration: `oversight_plan_statement` / `recommendation_information` |
| 3 | `draft_oversight_plan_received_on` | date(Year, Month, Day) |
| 4 | `annual_oversight_plan_adopted_and_notified` | crisp |
| 5 | `oversight_activities_completed` | crisp |
| 6 | `provider_plans_further_subcontracting_arrangement` | crisp |
| 7 | `envisaged_subcontractor_is_ict_provider_or_subcontractor_in_third_country` | crisp |
| 8 | `subcontracting_concerns_critical_or_important_functions` | crisp |
| 9 | `lead_overseer_deems_clear_and_serious_risk` | crisp |
| 10 | `recommendation_information_opportunity_given_on` | date(Year, Month, Day) |
| 11 | `measure_power` | enumeration: `information_request` / `general_investigation` / `inspection` / `remediation_report_request` / `recommendation` |
| 12 | `measure_compliance` | enumeration: `full` / `partial` / `none` |
| 13 | `measure_notification_received_on` | date(Year, Month, Day) |
| 14 | `penalty_decision_notified_on` | date(Year, Month, Day) |
| 15 | `preceding_business_year_worldwide_turnover` | non-negative integer, whole euro |
| 16 | `preceding_business_year_length_in_days` | integer >= 1 |
| 17 | `assessment_date` | date(Year, Month, Day) |

Key names are fixed by the called contract. Key 15 is whole euro (an integer minor-unit discipline); the contract forbids renaming it to add a unit suffix.

A valid input date is a ground `date(Y, M, D)` of bare integers that is a real Gregorian day with 1900 =< Y =< 2199.

## 3. Citation-key atoms (canonical lexicon scheme; never shortened)

These are the citation_vocabulary, in `citations.clausal`, each mapped to its unit:

- `eu_reg_2022_2554_art_33_4` — 32022R2554#parag_033.004
- `eu_reg_2022_2554_art_33_5` — 32022R2554#parag_033.005
- `eu_reg_2022_2554_art_35_1` — 32022R2554#parag_035.001
- `eu_reg_2022_2554_art_35_1_a` — 32022R2554#point_035.001_a
- `eu_reg_2022_2554_art_35_1_b` — 32022R2554#point_035.001_b
- `eu_reg_2022_2554_art_35_1_c` — 32022R2554#point_035.001_c
- `eu_reg_2022_2554_art_35_1_d` — 32022R2554#point_035.001_d
- `eu_reg_2022_2554_art_35_1_d_iv` — 32022R2554#point_035.001_d_iv
- `eu_reg_2022_2554_art_35_3` — 32022R2554#parag_035.003
- `eu_reg_2022_2554_art_35_5` — 32022R2554#parag_035.005
- `eu_reg_2022_2554_art_35_6` — 32022R2554#parag_035.006
- `eu_reg_2022_2554_art_35_7` — 32022R2554#parag_035.007
- `eu_reg_2022_2554_art_35_8` — 32022R2554#parag_035.008

The quoted-only units get NO citation atom. These are Art 32(2), 32(8), 33(2), 33(3)(a) to (i), 35(1)(d)(i) to (iii), 35(2), 35(4), 35(8)(a) to (c) and 35(11). They are recorded in the deferred set in NOTES.md.

## 4. Public predicates (one line each)

- `ctpp_oversight_duties_required(Profile, Result, Citations)`: THE PROVIDER's duties, as `required(Duties)`, or `not_designated_as_critical`, or a status — Art 35(1)(d) closing words; Art 35(5).
- `ctpp_lead_overseer_powers(Profile, Result, Citations)`: the Lead Overseer's powers in respect of THE PROVIDER, as `powers(Powers)`, or `not_designated_as_critical`, or a status — Art 35(1), points (a) to (d) and (d)(iv).
- `ctpp_response_window_status(Profile, Result, Citations)`: the response window's status on `assessment_date`, as `window_open`, `window_closed` or `window_not_yet_open` (each with `date(Y,M,D)` LAST_DAY) — Art 33(4) or Art 35(3).
- `ctpp_periodic_penalty_payment_status(Profile, Result, Citations)`: whether the ground of Art 35(6) is met for one measure, or the first day it can be met — Art 35(6).
- `ctpp_periodic_penalty_payment_limits(Profile, Result, Citations)`: `penalty_limits(amount(Numerator, Denominator), LastDay)`, the daily ceiling and the last day — Art 35(7), Art 35(8).
- `ctpp_competent_authority_measure_condition(Profile, Result, Citations)`: `lead_overseer_agreement_required` or `no_article_33_5_condition` — Art 33(5).
- `dora_ctpp_oversight_input_problems(Profile, Problems)`: THE INPUT CHECK. It gives `[]` or the ordered problem list, and always exactly one solution — the input_contract with THE ADDED CHECKS.
- `decide_dora_ctpp_oversight(Profile, dora_ctpp_oversight_verdict(Status, Citations))`: the facade verdict.
  - Status is as in section 1.
  - For `subject_to_oversight` and `not_designated_as_critical`, Citations is the set union (`sort/2`, deduplicated) of the Citations of the six checklist items.
  - For `indeterminate/1` and `input_problems/1`, Citations is `[]`.
  - Cites the provisions of the six queries.
- `dora_ctpp_oversight_status(Profile, Status)`: the facade status alone (#2 eligibility) — Art 35(1), Art 35(5) and Art 33(5) via the queries.
- `dora_ctpp_oversight_checklist(Profile, Checklist)`: six items `item(QueryName, Result, Citations)`, in the fixed order duties, powers, window, penalty status, penalty limits, measure condition (#7 justification). Each item carries the cite(...) list of its query.
- `dora_ctpp_oversight_what_if(Profile, Key, Value, Verdict)`: the facade verdict after replacing every attribute of Key (matched with `==`) by `attribute(Key, Value)`, then `decide_dora_ctpp_oversight/2`.
  - The override uses `formalize_lib` `profile_set/3` if it replaces in place.
  - Otherwise a local `==`-delete is followed by appending, so that no `duplicate_key` is created.
- `dora_ctpp_oversight_fixture(Name, Profile)`: the named worked profiles of section 8.

## 5. Planned reuse (manifest `uses:`)

- **`formalize_lib`** — `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `item/3`, `attribute/2`. The domain does not use `assess/6` for the order queries, because their results are fixed ladder answers and not a met/unmet checklist. The facade checklist uses `item/3` rows.
- **`date_time`** (`library(datetime)`) — imported by name and arity only: `datetime/7`, `date_of/2`, `timedelta/3`, `date_add/3`, `days_between/3`, `date_string_iso/2`.
- **`kit/deadline_lib`** — `month_last_day/3`, for Gregorian validity and month-end clamping. `deadline_months_after/3` is deliberately NOT used: it is 'last day of N-month period from the day after', not 'the same day six months later'.
- **`validate_props`** — `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`, used in tests.

There is no `_common` deontic backbone predicate, because the order fixes its own ladders. `kit/compliance_lib` is not used, because the order fixes the result forms and there is no modality lattice to resolve.

## 6. kernel.clausal — the shared floor (only what the slice AND queries/facade share)

**Date validity and conversion:**

- `kernel_valid_input_date(Term)` — ground `date(Y,M,D)`, `integer/1` on each argument, 1 =< M =< 12, 1 =< D =< LastDay (from `month_last_day/3`), and the year bounds read from `parameters.clausal`.
- `kernel_real_calendar_date(Term)` — as above, without the year bounds, for outputs.
- `kernel_native_date(date(Y,M,D), Native)` and `kernel_compound_date(Native, date(Y,M,D))` — conversion via `datetime/7` with `date_of/2`, and back via `date_string_iso/2`, parsing the fixed-width `YYYY-MM-DD`.

**Date arithmetic and comparison:**

- `kernel_date_plus_days(DateTerm, Days, DateTerm)` — through `timedelta/3` and `date_add/3`.
- `kernel_date_before(A, B)` and `kernel_date_on_or_before(A, B)` — through `days_between/3`. There is no `<` on dates.
- `kernel_date_plus_months_same_day(DateTerm, Months, DateTerm)` — integer step on (year, month), then day = min(D, LastDay).

**Arithmetic, membership and types:**

- `kernel_greatest_common_divisor(A, B, Divisor)` — Euclid.
- `kernel_strict_member(Term, List)` — membership by `==`.
- `kernel_crisp_value(Value)` — `Value == true` or `Value == false`. Never unification, so unbound values fail.

## 7. Slice: dora_ctpp_oversight.clausal (self-contained)

There is one determination slice. It owns the statutory VALUE facts, the derived arithmetic, the ladders and the per-rule tests.

### VALUE facts owned here (`:- constant_value(Name, Value).`, read with `#Name`)

| Constant | Value | Source |
|---|---|---|
| `oversight_plan_statement_period_days` | 15 | Art 33(4) |
| `recommendation_information_period_days` | 30 | Art 35(3) |
| `penalty_waiting_period_days` | 30 | Art 35(6); FIRST_DAY = receipt + (`#penalty_waiting_period_days` + 1) |
| `penalty_maximum_period_months` | 6 | Art 35(7) |
| `penalty_ceiling_percent` | 1 | Art 35(8) |
| `percent_denominator` | 100 | Art 35(8) |

### Rules (the ladders of THE LIMBS)

Each rule is a set of disjoint clauses with ground results in the head and no cut. Step 0 of every ladder: when `dora_ctpp_oversight_input_problems/2` gives PROBLEMS other than `[]`, the result is `input_problems(PROBLEMS)` with `[]`. All later steps run only when PROBLEMS is `[]`.

**A. duties** — reads only the designation key and key 6.

- A1: designation `false` gives `not_designated_as_critical` with `[cite(eu_reg_2022_2554_art_35_5)]`.
- A2: designation absent gives `indeterminate([provider_designated_as_critical])`.
- A3: key 6 absent gives `indeterminate([provider_plans_further_subcontracting_arrangement])`.
- A4: key 6 `true` gives `required([transmit_subcontracting_information_to_lead_overseer, cooperate_in_good_faith_with_lead_overseer])` with `[cite(eu_reg_2022_2554_art_35_1_d), cite(eu_reg_2022_2554_art_35_5)]`.
- A4: key 6 `false` gives `required([cooperate_in_good_faith_with_lead_overseer])` with `[cite(eu_reg_2022_2554_art_35_5)]`.

**B. powers** — the point (iv) facts are keys 6, 7, 8 and 9, in that order.

- B1: designation `false` gives `not_designated_as_critical` with `[cite(eu_reg_2022_2554_art_35_1)]`.
- B2: designation absent gives `indeterminate([provider_designated_as_critical])`.
- B3: key 5 absent gives `indeterminate([oversight_activities_completed])`.
- B4: no point (iv) fact is `false` and one is absent: `indeterminate([First absent])`.
- B5: the base list is [(a), (b)], then (c) if key 5 is `true`, then (d), then (d)(iv) if all four point (iv) facts are `true`.
  - Citations: `cite(eu_reg_2022_2554_art_35_1)` plus the cite of each listed power, mapped (a) `_1_a`, (b) `_1_b`, (c) `_1_c`, (d) `_1_d`, (d)(iv) `_1_d_iv`.
  - Helper `point_four_facts_state(Profile, State)` gives State as one of `all_true`, `some_false`, or `first_absent(Key)`. The three states are disjoint.

**C. window** — the start key is chosen by `response_window`: `oversight_plan_statement` reads key 3 and adds `#oversight_plan_statement_period_days`; `recommendation_information` reads key 10 and adds `#recommendation_information_period_days`.

- C1: designation `false` gives `not_designated_as_critical` with `[cite(eu_reg_2022_2554_art_33_4), cite(eu_reg_2022_2554_art_35_3)]`.
- C2: designation absent gives `indeterminate([provider_designated_as_critical])`.
- C3: `response_window` absent gives `indeterminate([response_window])`.
- C4: the start key absent gives `indeterminate([StartKey])`.
- C5: key 17 absent gives `indeterminate([assessment_date])`.
- C6: with LAST_DAY = START + period:
  - `assessment_date` before START gives `window_not_yet_open(LAST_DAY)`;
  - START =< `assessment_date` =< LAST_DAY gives `window_open(LAST_DAY)`;
  - after LAST_DAY gives `window_closed(LAST_DAY)`.
  - Citations: `[cite(eu_reg_2022_2554_art_33_4)]` for the oversight plan window, `[cite(eu_reg_2022_2554_art_35_3)]` for the recommendation window.

**D. penalty status** — every final result cites `[cite(eu_reg_2022_2554_art_35_6)]`.

- D1: designation `false` gives `not_designated_as_critical`.
- D2: designation absent gives `indeterminate([provider_designated_as_critical])`.
- D3: `measure_power` == `recommendation` gives `no_penalty_ground_recommendation`.
- D4: `measure_power` absent gives `indeterminate([measure_power])`.
- D5: `measure_compliance` == `full` gives `no_penalty_ground_full_compliance`.
- D6: `measure_compliance` absent gives `indeterminate([measure_compliance])`.
- D7: key 13 absent gives `indeterminate([measure_notification_received_on])`.
- D8: key 17 absent gives `indeterminate([assessment_date])`.
- D9: with FIRST_DAY = receipt + 31:
  - `assessment_date` before FIRST_DAY gives `penalty_waiting_period_running(FIRST_DAY)`;
  - otherwise `penalty_decision_required`.

**E. penalty limits** — every final result cites `[cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]`.

- E1: designation `false` gives `not_designated_as_critical`.
- E2: the first absent of designation, key 14, key 15 gives `indeterminate([Key])`.
- E3: turnover =:= 0 gives `penalty_limits(amount(0, 1), LastDay)`, where LastDay = key 14 + 6 months same-day-clamped.
- E4: key 16 absent gives `indeterminate([preceding_business_year_length_in_days])`.
- E5: Numerator0 = Turnover x `#penalty_ceiling_percent`; Denominator0 = `#percent_denominator` x Days. Both are divided by the greatest common divisor, giving `penalty_limits(amount(Numerator, Denominator), LastDay)`.

**F. measure condition** — every final result cites `[cite(eu_reg_2022_2554_art_33_5)]`.

- F1: designation `false` gives `not_designated_as_critical`.
- F2: designation absent gives `indeterminate([provider_designated_as_critical])`.
- F3: key 4 absent gives `indeterminate([annual_oversight_plan_adopted_and_notified])`.
- F4: key 4 `true` gives `lead_overseer_agreement_required`; `false` gives `no_article_33_5_condition`.

### Verdict atoms owned

All the final atoms and compounds of section 1.

### Shared with another file

Only the kernel helpers of section 6. Nothing statutory leaves this slice.

## 8. queries.clausal, input check, fixtures, facade

### queries.clausal

This file holds `dora_ctpp_oversight_input_problems/2` and the six exported query heads, which delegate to the slice.

The INPUT CHECK runs in this order:

1. **Shape check.** PROFILE must be a proper list: nonvar at every tail and ending in `[]`. Every element must be nonvar with the shape `attribute/2`. If not, the result is `[wrong_type(profile)]` alone.
2. **Contract keys, in input_contract order.** For each contract key, count its occurrences by `==`:
   - two or more give `duplicate_key(Key)`, and the value is not read;
   - exactly one gives `wrong_type(Key)` if the value fails its type test;
   - none gives nothing (absence is never a problem).

   The type tests:
   - crisp keys: `==` against `true` or `false`;
   - enumeration keys: `==` against their atoms;
   - date keys: `kernel_valid_input_date/1`;
   - turnover: `integer/1` and >= 0;
   - days: `integer/1` and >= 1.
3. **Unknown keys.** For every key that is not an atom in the contract (variables, numbers, strings and compounds included), add `unknown_key(Key)` once, in first-occurrence order, deduplicated by `==`. The value is never checked.

The result is one solution, built with disjoint clauses. There is no `profile_get/3` unification on a possibly-unbound key.

### fixtures.clausal

`dora_ctpp_oversight_fixture(Name, Profile)` holds these worked cases, each with its expected answers:

- `oversight_plan_window_last_day` — START date(2025,3,10).
  - Assessment date(2025,3,25) gives `window_open(date(2025,3,25))`.
  - Assessment date(2025,3,26) gives `window_closed(date(2025,3,25))`.
  - Assessment date(2025,3,9) gives `window_not_yet_open(date(2025,3,25))`.
- `recommendation_window` — START date(2025,1,15) gives LAST_DAY date(2025,2,14).
- `penalty_waiting` — receipt date(2025,1,1), compliance `partial`.
  - Assessment date(2025,1,31) gives `penalty_waiting_period_running(date(2025,2,1))`.
  - Assessment date(2025,2,1) gives `penalty_decision_required`.
- `penalty_recommendation` — gives `no_penalty_ground_recommendation`.
- `penalty_limits_month_end` — notified date(2025,8,31) gives LAST_DAY date(2026,2,28). Notified date(2027,8,31) gives date(2028,2,29).
- `penalty_limits_ceiling` — turnover 1000, days 366, gives `amount(5, 183)`. Turnover 365000000, days 365, gives `amount(10000, 1)`. Turnover 0, days absent, gives `amount(0, 1)`.
- `powers_full` — all keys `true` gives all five powers.
- `powers_point_four_false` — key 7 `false` and key 8 absent gives four powers; key 8 is not named.
- `not_designated` — each query gives its own citations.
- `input_bad` — date(2024,2,30), `365.0`, a duplicated crisp key, and an unknown key.

### Package facade

The facade re-exports the public predicates of section 4 and the result constructors.

### Tests

The tests cover the scaffold's seven test modes:

- per-rule units, one test per ladder step A1 to F4;
- boundary dates: START, LAST_DAY, LAST_DAY + 1, FIRST_DAY - 1, FIRST_DAY, the leap-year clamp, and the year bounds 1899/1900/2199/2200;
- input-check order and edge terms: an unbound profile, a partial list, unbound keys, the same variable twice, two distinct variables, `7` vs `7.0`, an unbound value of a contract key;
- determinism: `findall` length 1 for every public predicate;
- citation completeness against citation_vocabulary;
- the facade and what-if.

Every `fail` test is paired with a positive test over the same case.
