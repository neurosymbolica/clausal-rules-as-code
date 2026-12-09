# SIGNATURE — eu/dora_oversight_followup_fees_and_cooperation

## Public surface (summary)

### Facade

- `decide_dora_oversight_followup_fees_and_cooperation(Profile, dora_oversight_followup_fees_and_cooperation_verdict(Status, Citations))`
- `dora_oversight_followup_fees_and_cooperation_status(Profile, Status)`
- `dora_oversight_followup_fees_and_cooperation_checklist(Profile, Checklist)`
- `dora_oversight_followup_fees_and_cooperation_what_if(Profile, Key, Value, Verdict)`
- fixtures: `dora_oversight_followup_fees_and_cooperation_fixture(FixtureName, Profile)`

### Queries

The eight queries of the order, each `(Profile, Result, Citations)`, plus the input check:

- `dora_oversight_followup_fees_and_cooperation_ctpp_recommendation_response_status/3`
- `dora_oversight_followup_fees_and_cooperation_recommendation_follow_up_duties_required/3`
- `dora_oversight_followup_fees_and_cooperation_suspension_or_termination_decision_status/3`
- `dora_oversight_followup_fees_and_cooperation_ctpp_annual_oversight_fee/3`
- `dora_oversight_followup_fees_and_cooperation_ict_provider_opt_in_fee/3`
- `dora_oversight_followup_fees_and_cooperation_ctpp_applicable_turnover_basis/3`
- `dora_oversight_followup_fees_and_cooperation_ctpp_turnover_in_euro/3`
- `dora_oversight_followup_fees_and_cooperation_ctpp_oversight_fee_payment_status/3`
- `dora_oversight_followup_fees_and_cooperation_input_problems/2`

The queries keep the order's names under the package predicate prefix. The queries module ALSO exports the unprefixed names given in the order (`ctpp_recommendation_response_status/3`, and so on), as thin aliases with the same single solution.

### Totality and determinism

- Each public predicate yields EXACTLY ONE solution for every term, unbound and malformed profiles included.
- No public predicate fails or raises.
- No public predicate returns a float or a string.

### Coding discipline

- No `!`, `->` or `*->`. Routes are disjoint clause heads with mutually exclusive guards, and every ground result is folded into the clause head (C17).
- The input check is ONE predicate, called by step 0 of every query and exported as is.
- Statutory figures are declared once with `constant_value/2` in the slice. Nothing is imported from a shared constants file.

## Verdict STATUS atoms (replacing the placeholder { required, permitted, not_applicable })

These are the facade statuses, for query types #2 and #7. Assessment uses `labels(compliant, compliance_undetermined, non_compliant)`.

| Status atom | Meaning |
|---|---|
| `compliant` | Every checklist item is met. |
| `non_compliant` | Some checklist item is unmet. |
| `compliance_undetermined` | No item is unmet and some item is unknown. This atom is used instead of a bare `indeterminate`, which would shadow `indeterminate/1`. |
| `not_designated_as_critical` | `provider_designated_as_critical` is false. Decided before the checklist. |
| `input_rejected` | The input check returned a non-empty PROBLEMS. Decided first. |

Verdict Citations:

- For `compliant`, `non_compliant` and `not_designated_as_critical`, Citations is the fixed set `[cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2), cite(eu_reg_2024_1505_art_5_1), cite(eu_reg_2024_1505_art_5_3), cite(eu_reg_2024_1505_art_5_4)]`.
- For `compliance_undetermined` and `input_rejected`, Citations is `[]`.

Query RESULT atoms and compounds are exactly those of the order's INTERFACE (A) to (H). They are listed per query in the slice section below.

## Profile keys (32, in root_exports / input_contract order)

Key names are fixed by the order and kept verbatim. Units are stated here. Crisp means the atom `true` or the atom `false` only. A date is a ground `date(Year, Month, Day)` of bare integers: a real Gregorian day with Year from 1900 to 2199.

| No. | Key | Type |
|---|---|---|
| 1 | `provider_designated_as_critical` | crisp |
| 2 | `recommendations_issued_to_provider` | crisp |
| 3 | `recommendations_received_on` | date |
| 4 | `provider_response` | `intention_to_follow` \| `reasoned_explanation` \| `no_response` |
| 5 | `provider_response_given_on` | date |
| 6 | `lead_overseer_deems_explanation_insufficient` | crisp |
| 7 | `competent_authority_deems_risks_not_addressed` | crisp |
| 8 | `possible_decision_notification_given` | crisp |
| 9 | `possible_decision_notification_received_on` | date |
| 10 | `appropriate_contractual_arrangements_in_place` | crisp |
| 11 | `suspension_decision_taken` | crisp |
| 12 | `termination_required` | crisp |
| 13 | `audited_figures_with_financial_entity_revenues_given_in_time` | crisp |
| 14 | `audited_figures_with_union_revenues_given_in_time` | crisp |
| 15 | `revenue_in_reporting_currency_minor_units` | integer >= 0, minor units of the reporting currency |
| 16 | `reporting_currency_minor_units_per_unit` | integer >= 1 |
| 17 | `euro_rate_currency_units_numerator` | integer >= 1; units of the reporting currency per euro, numerator |
| 18 | `euro_rate_currency_units_denominator` | integer >= 1 |
| 19 | `overall_annual_costs_estimated` | integer >= 0, EURO CENTS |
| 20 | `turnover_coefficient_numerator` | integer >= 0 |
| 21 | `turnover_coefficient_denominator` | integer >= 1 |
| 22 | `fee_year_is_first_year_of_designation` | crisp |
| 23 | `provider_on_first_published_list` | crisp |
| 24 | `first_list_overall_estimated_expenditure` | integer >= 0, EURO CENTS |
| 25 | `first_list_number_of_designated_providers` | integer >= 1 |
| 26 | `designation_date` | date |
| 27 | `designation_requested_under_article_31_11` | crisp |
| 28 | `fee_year` | integer from 1900 to 2199 |
| 29 | `subject_to_oversight_on_1_january` | crisp |
| 30 | `fee_paid` | crisp |
| 31 | `fee_paid_on` | date |
| 32 | `assessment_date` | date |

Key reading rules:

- Keys are read ONLY with `profile_get/3`, by presence first and then by value. Absence is never a problem.
- No judgement key, no `unsure`, no attested wrapper.
- The atoms `true` and `false` are never pinned in verdict_vocabulary or root_exports.

## Citation-key atoms (canonical lexicon; never shortened)

- DORA, Regulation (EU) 2022/2554:
  - `eu_reg_2022_2554_art_42_1`
  - `eu_reg_2022_2554_art_42_2`
  - `eu_reg_2022_2554_art_42_3`
  - `eu_reg_2022_2554_art_42_4`
  - `eu_reg_2022_2554_art_42_6`
  - `eu_reg_2022_2554_art_42_8`
  - `eu_reg_2022_2554_art_42_9`
  - `eu_reg_2022_2554_art_43_1`
- Delegated Regulation (EU) 2024/1505:
  - `eu_reg_2024_1505_art_2_1`
  - `eu_reg_2024_1505_art_2_2`
  - `eu_reg_2024_1505_art_2_3`
  - `eu_reg_2024_1505_art_2_4`
  - `eu_reg_2024_1505_art_3_1`
  - `eu_reg_2024_1505_art_3_2`
  - `eu_reg_2024_1505_art_3_3`
  - `eu_reg_2024_1505_art_4_1`
  - `eu_reg_2024_1505_art_4_2`
  - `eu_reg_2024_1505_art_4_3`
  - `eu_reg_2024_1505_art_5_1`
  - `eu_reg_2024_1505_art_5_3`
  - `eu_reg_2024_1505_art_5_4`

These are 21 atoms in total, held in `citations.clausal` as `citation_text/2` facts (key, pinned unit id, instrument, article).

## Public predicates (one line each)

In this section, `ResponseStatus(...)` stands for `dora_oversight_followup_fees_and_cooperation_ctpp_recommendation_response_status(...)`, and similarly for the other query names.

- `decide_dora_oversight_followup_fees_and_cooperation(Profile, Verdict)`: Verdict = `dora_oversight_followup_fees_and_cooperation_verdict(Status, Citations)`; compliance verdict over the response and payment deadlines. Cites DORA Art 42(1), (2); DR Art 5(1), (3), (4).
- `dora_oversight_followup_fees_and_cooperation_status(Profile, Status)`: the Status of decide; same citations.
- `dora_oversight_followup_fees_and_cooperation_checklist(Profile, Checklist)`: a list of `item(RequirementId, ItemStatus, cite(Key))`. ItemStatus is `met`, `unmet(Reason)` or `unknown([Key])`. Built with `assess/6` (`eval_requirements`); query types #2 and #7.
- `dora_oversight_followup_fees_and_cooperation_what_if(Profile, Key, Value, Verdict)`: the verdict of decide on Profile with Key overridden to Value. Uses kit `what_if/5` with the closure `decide_dora_oversight_followup_fees_and_cooperation`. If `override_key/4` does not accept attribute lists, use `profile_set/3` with `attribute(Key, Value)` and then decide.
- `dora_oversight_followup_fees_and_cooperation_fixture(FixtureName, Profile)`: named test profiles, at least one per limb route of every query.
- `ResponseStatus(Profile, Result, Citations)`: limbs A1 to A10; deadline #15. Cites DORA Art 42(1), 42(2).
- `FollowUpDuties(Profile, Result, Citations)` (`..._recommendation_follow_up_duties_required`): limbs B1 to B7; `required(Duties)` in fixed order. Cites per duty: DORA Art 42(1), (3), (4), (6), (8), (9).
- `DecisionStatus(Profile, Result, Citations)` (`..._suspension_or_termination_decision_status`): limbs C1 to C14; deadline #15. Cites DORA Art 42(4), 42(6).
- `OptInFee(Profile, Result, Citations)` (`..._ict_provider_opt_in_fee`): limbs E1 and E2. Cites DR Art 4(3).
- `TurnoverBasis(Profile, Result, Citations)` (`..._ctpp_applicable_turnover_basis`): limbs F1 to F3. Cites DR Art 2(1), 2(2), 2(3).
- `TurnoverInEuro(Profile, Result, Citations)` (`..._ctpp_turnover_in_euro`): limbs G1 to G5. Cites DR Art 2(4).
- `PaymentStatus(Profile, Result, Citations)` (`..._ctpp_oversight_fee_payment_status`): limbs H1 to H4; deadline #15. Cites DR Art 5(1), 5(3), 5(4).
- `dora_oversight_followup_fees_and_cooperation_input_problems(Profile, Problems)`: THE INPUT CHECK. Cites no provision; reading (15).

RESULT constructors are exported and never called as queries:

`required/1`, `response_period_running/1`, `intention_to_follow_notified_in_time/1`, `reasoned_explanation_given_in_time/1`, `public_disclosure_ground/2`, `decision_waiting_period_running/1`, `annual_oversight_fee/1`, `first_published_list_fee/1`, `first_year_of_designation_fee/1`, `opt_in_fee/1`, `turnover_in_euro/1`, `payment_due_by/1`, `paid_in_time/1`, `paid_late/1`, `payment_overdue/1`, `amount/2`, `date/3`, `indeterminate/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Planned reuse (manifest `uses:`)

- **`formalize_lib`**:
  - `profile_get/3` and `profile_has/2` for all key access (mandated).
  - `check_tri/4` for the crisp checklist reads.
  - `assess/6`, `eval_requirements/4`, `decide_labeled/3`, `labels/3`, `item/3`, `attribute/2`, `unmet/1`, `unknown/1` for the facade checklist.
  - `profile_set/3` for what_if.
  - `not_member/2` and `memberd/2` in the input check (unknown-key first occurrence, duplicates by `==`).
- **`kit/query_combinators`**: `what_if/5`, with `decide_dora_oversight_followup_fees_and_cooperation` as the Decide closure.
- **`validate_props`** (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`.
- **NOT used:**
  - `library(datetime)` and `kit/deadline_lib`: the order requires pure integer Gregorian arithmetic that is identical on native, Scryer and Trealla (NOTES, decision 19).
  - `ratio_bps/4`: amounts are exact fractions, not basis points.
  - `currency_vocab`: the order reads minor units and a rate, not a currency code.
  - `compliance_lib`: the deontic answers are fixed by THE LIMBS, not by a modality lattice.

## kernel.clausal (the shared floor; domain-independent, no statutory figures)

These predicates are shared by the slice, the queries and the input check, and only they belong in the kernel. All use integer arithmetic only. Use floor division (`div`) for portability.

- `kernel_leap_year(Year)`: Year is divisible by 4 and not by 100, or divisible by 400.
- `kernel_month_last_day(Year, Month, LastDay)`: facts for months 1 to 12; February is 29 in a leap year.
- `kernel_gregorian_day(Term)`: Term is ground `date(Y, M, D)` with integer Y, M, D (not float), M from 1 to 12, and D from 1 to the last day of the month. No year bound here.
- `kernel_day_number(date(Y, M, D), DayNumber)`: days-from-civil (Hinnant), proleptic Gregorian.
- `kernel_date_of_day_number(DayNumber, date(Y, M, D))`: civil-from-days, the inverse.
- `kernel_date_plus_days(Date, Days, LaterDate)`: day number plus Days, converted back.
- `kernel_date_on_or_before(Earlier, Later)` and `kernel_date_after(Later, Earlier)`: comparison by day number, never `@<` on compounds and never `<` on dates.
- `kernel_days_to_year_end_inclusive(Date, Days)`: day number of 31 December minus day number of Date, plus 1.
- `kernel_year_days(Year, YearDays)`: 366 or 365.
- `kernel_greatest_common_divisor(A, B, Divisor)`: Euclid. gcd(N, 0) = N, and gcd(0, 0) is treated as 1 by the caller.
- `kernel_reduced_amount(Numerator, Denominator, amount(ReducedNumerator, ReducedDenominator))`: lowest terms; numerator 0 gives `amount(0, 1)`.
- `kernel_plain_integer(Term)`: `integer(Term)`; floats are excluded.

## parameters.clausal / citations.clausal

- `parameters.clausal` holds no figures of this domain. All statutory VALUE facts live in the slice (below). It re-exports nothing.
- `citations.clausal` holds the 21 `citation_text/2` facts, and `citation_vocabulary/1` listing the 21 atoms.

## SLICE: dora_oversight_followup_fees_and_cooperation.clausal

The one determination slice. It owns all value facts, the input check, the eight query bodies (limbs), the per-rule tests, the checklist requirements and the verdict.

### Statutory VALUE facts (declared here once with `:- constant_value(Name, Value).`, read as `#Name`)

| Constant | Value | Source |
|---|---|---|
| `response_period_calendar_days` | 60 | DORA Art 42(1) |
| `decision_waiting_period_calendar_days` | 60 | DORA Art 42(4) |
| `minimum_annual_oversight_fee_eur_cents` | 5000000 | DR Art 3(3) |
| `opt_in_fee_eur_cents` | 5000000 | DR Art 4(3) |
| `euro_cents_per_euro` | 100 | DR Art 5(2); reading (9) |
| `payment_month_subject_on_1_january` and `payment_day_subject_on_1_january` | 4 and 30 | DR Art 5(3) |
| `payment_month_designated_during_year` and `payment_day_designated_during_year` | 12 and 31 | DR Art 5(3) |
| `earliest_input_year` and `latest_input_year` | 1900 and 2199 | reading (15), THE ADDED CHECKS |

Also declared here:

- the contract key list, a fact `contract_key(Position, Key, Type)` with 32 rows in input_contract order;
- Type is one of `crisp`, `response_enumeration`, `date`, `non_negative_integer`, `positive_integer` or `fee_year_integer`;
- `response_value/1` with three rows.

### Input check (step 0 of every query; ONE predicate)

1. If Profile is not a proper, fully instantiated list of `attribute(_, _)` terms, Problems is `[wrong_type(profile)]`. This covers an unbound profile, a partial list, an unbound element and a foreign element.
2. Otherwise, for each contract key in Position order:
   - more than one occurrence by `==` gives `duplicate_key(Key)`, and no value is read;
   - else exactly one occurrence with a value failing its Type gives `wrong_type(Key)`;
   - an unbound value, or a date with an unbound argument, fails its Type.
3. Then `unknown_key(Key)` once per distinct non-contract key, by `==`, in first-occurrence order. A key that is unbound, numeric, a string or a compound is reported as given. The value of an unknown key is never checked.

Type tests:

- `crisp`: `true` or `false`.
- `date`: `kernel_gregorian_day` and Y from 1900 to 2199.
- `non_negative_integer`: integer >= 0.
- `positive_integer`: integer >= 1. This applies to `reporting_currency_minor_units_per_unit`, `euro_rate_currency_units_numerator`, `euro_rate_currency_units_denominator`, `turnover_coefficient_denominator` and `first_list_number_of_designated_providers`.
- `fee_year_integer`: integer from 1900 to 2199.

The input check never fails and never raises. Every guard is a type test (`var`, `integer`, `atom`, `is_list`) before any unification or arithmetic.

### Rules (one predicate per limb family; disjoint clause heads; results folded into heads)

Each query: step 0 is the input check. A non-empty Problems gives `input_problems(Problems)` with `[]`.

**A. Response status.** LAST_DAY = receipt plus `#response_period_calendar_days`. Limbs A1 to A10 exactly as in the order:

- A6: when `provider_response` is absent and both `provider_response_given_on` and `assessment_date` are after LAST_DAY, the result is `public_disclosure_ground(no_timely_notification, LAST_DAY)`.
- A8: a response date after LAST_DAY gives `no_timely_notification`. This is checked before A9 and A10.
- Citations: `[cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_2)]`.

**B. Follow-up duties.** Limbs B1 to B7. Duty atoms, in fixed order:

1. `provider_notify_intention_or_explain_non_compliance` (art_42_1)
2. `competent_authority_inform_financial_entity_of_identified_risks` (art_42_3)
3. `financial_entity_take_identified_risks_into_account` (art_42_3)
4. `competent_authority_notify_possibility_of_decision` (art_42_4)
5. `financial_entity_suspend_use_of_service` (art_42_6)
6. `financial_entity_terminate_contractual_arrangements` (art_42_6)
7. `competent_authority_grant_period_to_adjust_arrangements` (art_42_8)
8. `provider_cooperate_fully_with_impacted_financial_entities` (art_42_9)

Citation lists:

- B1 and B3: `[cite(eu_reg_2022_2554_art_42_1), cite(eu_reg_2022_2554_art_42_3)]`.
- B7: each distinct citation of the listed duties, once.

The five possible B7 outcomes are written as five disjoint clauses, by the values of risks / suspension / termination:

| Risks not addressed | Suspension | Termination | Duties |
|---|---|---|---|
| false | any | any | 1 to 3 |
| true | false | false | 1 to 4 |
| true | true | false | 1 to 5, 7, 8 |
| true | false | true | 1 to 4, 6, 7, 8 |
| true | true | true | all eight |

**C. Decision status.** LAST_DAY = notification receipt plus `#decision_waiting_period_calendar_days`.

- Limbs C1 to C14 exactly.
- `appropriate_contractual_arrangements_in_place` is read only after LAST_DAY.
- Citations: `[cite(eu_reg_2022_2554_art_42_4), cite(eu_reg_2022_2554_art_42_6)]`.


- Article 3 path: product = costs x numerator. A zero, or a product <= `#minimum_annual_oversight_fee_eur_cents`, gives the floor before the denominator is read. Otherwise, with fee = product / denominator, the result is the floor when product < floor x denominator, else the reduced amount. This is an exact integer comparison.
- Article 4 path:
  - share = expenditure / number of providers;
  - pro rata = expenditure x days / (number of providers x year days), using `kernel_days_to_year_end_inclusive` and `kernel_year_days` on the year of `designation_date`.
- Citations: `[art_43_1, 1505 art_3_1, art_3_2, art_3_3, art_4_1, art_4_2]` in `cite/1` form.

**E. Opt-in fee.**

- E1: absent gives `indeterminate([designation_requested_under_article_31_11])`.
- E2: true gives `opt_in_fee(amount(5000000, 1))`, built from `#opt_in_fee_eur_cents`; false gives `no_opt_in_fee`.
- Citations: `[cite(eu_reg_2024_1505_art_4_3)]`.

**F. Turnover basis.**

- F1 and F2, then a four-row truth table, F3:
  - true/true: `union_revenues_from_listed_services_to_financial_entities`
  - true/false: `worldwide_turnover_from_listed_services`
  - false/true: `union_turnover_from_listed_services_any_clients`
  - false/false: `worldwide_turnover_any_clients`
- Citations: `[art_2_1, art_2_2, art_2_3]` of 2024/1505.

**G. Turnover in euro.**

- G1 to G5. Revenue 0 gives `amount(0, 1)` before the rate keys are read.
- Otherwise the result is the reduced fraction revenue x `#euro_cents_per_euro` x rate denominator / (minor units per unit x rate numerator).
- Citations: `[cite(eu_reg_2024_1505_art_2_4)]`.

**H. Payment status.**

- H1 and H2, with the key order `provider_designated_as_critical`, `fee_year`, `subject_to_oversight_on_1_january`, `fee_paid`.
- LAST_DAY = `date(FeeYear, 4, 30)` or `date(FeeYear, 12, 31)`.
- H3, paid: `fee_paid_on` gives `paid_in_time` or `paid_late`; `assessment_date` is not read.
- H4, unpaid: `assessment_date` gives `payment_due_by` or `payment_overdue`; `fee_paid_on` is not read.
- Citations: `[art_5_1, art_5_3, art_5_4]` of 2024/1505.

### Missing keys

- Exactly one key, named per THE LIMBS, as `indeterminate([Key])` with `[]`.
- The bare atom `indeterminate` is never produced.

### Checklist requirements (facade; `requirement(RequirementId, Profile, Status, Citation)`, RequirementId FIRST)

The slice owns the wrapper `requirement/4` (no `item/4`). Each requirement maps its query's single answer to an item status.

**`provider_response_to_recommendations`** (`cite(eu_reg_2022_2554_art_42_1)`): from query A.

| Query A result | Item status |
|---|---|
| `intention_to_follow_notified_in_time(_)`, `reasoned_explanation_given_in_time(_)`, `response_period_running(_)`, `no_recommendations_issued` | `met` |
| `public_disclosure_ground(Ground, LastDay)` | `unmet(public_disclosure_ground(Ground, LastDay))` |
| `indeterminate([Key])` | `unknown([Key])` |
| `not_designated_as_critical` | `unmet(not_designated_as_critical)` (decide catches this earlier) |

**`oversight_fee_payment`** (`cite(eu_reg_2024_1505_art_5_3)`): from query H.

| Query H result | Item status |
|---|---|
| `paid_in_time(_)`, `payment_due_by(_)` | `met` |
| `paid_late(LastDay)`, `payment_overdue(LastDay)` | `unmet(...)` carrying that answer |
| `indeterminate([Key])` | `unknown([Key])` |

Each requirement has exactly three mutually exclusive clause families (met / unmet / unknown). The query answer is computed once and dispatched on its functor, with no cut.

### Verdict (decide), in disjoint routes

1. Problems non-empty: `input_rejected`, `[]`.
2. Problems empty and `provider_designated_as_critical` is false: `not_designated_as_critical` with the verdict citation set.
3. Otherwise `assess(dora_oversight_followup_fees_and_cooperation, [provider_response_to_recommendations, oversight_fee_payment], Profile, requirement, labels(compliant, compliance_undetermined, non_compliant), assessment(_, Status, _))`. Citations are the set for `compliant` and `non_compliant`, and `[]` for `compliance_undetermined`.

### Verdict atoms of this slice

Query results: all atoms and compounds of INTERFACE (A) to (H):

- `not_designated_as_critical`, `no_recommendations_issued`
- `response_period_running/1`, `intention_to_follow_notified_in_time/1`, `reasoned_explanation_given_in_time/1`, `public_disclosure_ground/2` with grounds `no_timely_notification` and `explanation_not_deemed_sufficient`
- `required/1` with the eight duty atoms
- `no_decision_ground`, `notification_of_possible_decision_required_first`, `contractual_arrangements_address_risks`, `suspension_or_termination_decision_available`, `decision_waiting_period_running/1`
- `annual_oversight_fee/1`, `first_published_list_fee/1`, `first_year_of_designation_fee/1`
- `opt_in_fee/1`, `no_opt_in_fee`
- the four turnover-basis atoms
- `turnover_in_euro/1`
- `payment_due_by/1`, `paid_in_time/1`, `paid_late/1`, `payment_overdue/1`
- `amount/2`
- `indeterminate/1`, `input_problems/1`

Facade statuses: `compliant`, `non_compliant`, `compliance_undetermined`, `not_designated_as_critical`, `input_rejected`.

### Shared with another slice

None; there is only one slice. The calendar and fraction helpers live in `kernel.clausal` only because the input check, the queries and the facade all call them.

### Per-rule tests (authored in the slice's test file; seven modes)

- **Boundaries:**
  - response on LAST_DAY versus LAST_DAY + 1, including across a month end and 29 February in 2024;
  - decision on LAST_DAY versus LAST_DAY + 1;
  - product exactly 5000000;
  - fee equal to the floor;
  - designation on 1 January (full share) and on 31 December (1/365 or 1/366);
  - payment on 30 April and on 31 December.
- **Missing-key naming:**
  - A6 with both dates late;
  - B6 with suspension before termination;
  - D4 zero before D5;
  - G3 zero revenue before G4.
- **Input check:**
  - `fee_year` 5, 1899 and 2200;
  - 5000000.0 as a value;
  - duplicate keys with different values;
  - an unbound key used twice and two distinct unbound keys;
  - an unbound profile and a partial list;
  - `date(2023, 2, 29)`;
  - 0 for a positive integer key;
  - the atom `unsure`.
- **Counting:** `findall` length 1 for every public predicate on every fixture.
- **Pairing:** every negative test is paired with a positive one over the same case.
- **Determinism and portability:** no `library(datetime)` anywhere, so the answers are identical on native, Scryer and Trealla.
