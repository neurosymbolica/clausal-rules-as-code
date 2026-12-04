# SIGNATURE — uk/uk_pecr_breach_notification

## 1 Public query surface

The contract fixes six query predicates and the input check. Their names carry no prefix.

- `personal_data_breach_notification_status/3` — which notifications are due (obligation surfacing).
- `breach_notification_verdict/4` — whether the notification to the Commission was in time and in order (eligibility).
- `authority_notification_content_check/3` — whether the notification to the Commission holds what reg 5A(4) asks (obligation surfacing).
- `subscriber_or_user_notification_check/3` — whether the notification to the subscriber or user meets reg 5A(3) and (5) (obligation surfacing).
- `authority_notification_period_end/3` — when the 72 hours end, own legal end (deadline).
- `notification_period_end_other_reading/4` — when the 72 hours end, drafter's reading (deadline).
- `uk_pecr_breach_notification_input_problems/2` — the input check.

The scaffold facade is kept:

- `decide_uk_pecr_breach_notification(PROFILE, uk_pecr_breach_notification_verdict(STATUS, CITATIONS))`
- `uk_pecr_breach_notification_status(PROFILE, STATUS)`
- `uk_pecr_breach_notification_checklist(PROFILE, CHECKLIST)`
- `uk_pecr_breach_notification_what_if(PROFILE, KEY, VALUE, RESULT)`

The facade delegates to the status query and adds no rule.

**Totality.** Every query yields EXACTLY ONE solution for every input, ground or not. It never fails and never raises.

**Order of steps.** Every query that takes a PROFILE runs the input check first. It then runs SETTLED, then THE FIRST MISSING KEY, then THE REFERRAL (THE LIMBS steps (0) to (3)).

**Imported and local figures.** Imported figures are none. The only statutory figure, 72 hours, is declared in the slice.

## 2 Status atoms (replacing `required / permitted / not_applicable`)

**Status query RESULT:**
- `authority_and_individual_notification_due`
- `authority_notification_due`
- `not_applicable`

**Verdict VERDICT:**
- `eligible`
- `ineligible`
- `notification_requirement_not_met(REQUIREMENT)`, with REQUIREMENT in { `without_undue_delay`, `reasons_for_delay`, `within_72_hours_where_feasible` }

**Content checks RESULT:**
- `all_requirements_met`
- `requirements_not_met(ITEMS)`, ITEMS a non-empty ordered list.
  - Authority items: `nature_of_breach`, `consequences_of_breach`, `measures_taken_or_proposed`.
  - Subscriber or user items: `without_undue_delay`, `nature_of_breach`, `contact_point`, `mitigation_measures_recommendations`.

**Non-final statuses (the four PROFILE queries):**
- `indeterminate([KEY])`
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`
- `input_problems(PROBLEMS)`, whose items are `duplicate_key/1`, `wrong_type/1`, `unknown_key/1` and `contradictory_inputs/1`

**Period queries:**
- PERIOD_END is `period_end(date(Y, M, D), END_HOUR)` (END_HOUR 1 to 24) or `input_problems(PROBLEMS)`.
- READING is always `drafters_reading(start_of_hour)`.

**Result constructors.** These are exported and never called as queries: `notification_requirement_not_met/1`, `requirements_not_met/1`, `period_end/2`, `drafters_reading/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `contradictory_inputs/1`.

## 3 Profile keys (input_contract order = root_exports order)

Every key is optional. Judgement keys take `true | false | unsure`; boolean keys take `true | false`.

| # | Key | Type | Source |
|---|---|---|---|
| 1 | `breach_provider_of_public_electronic_communications_service` | judgement | reg 5A(1) with reg 5(1) |
| 2 | `personal_data_breach_occurred` | judgement | reg 5A(2) with reg 2(1) |
| 3 | `authority_required_individual_notification` | boolean | reg 5A(7) |
| 4 | `breach_likely_to_adversely_affect_subscriber_or_user` | judgement | reg 5A(3) |
| 5 | `protection_measures_demonstrated_to_authority` | boolean | reg 5A(6)(a)+(b) |
| 6 | `notification_made_without_undue_delay` | judgement | reg 5A(2) |
| 7 | `notification_accompanied_by_reasons_for_delay` | boolean | reg 5A(3A) |
| 8 | `delay_justified_by_reasons` | judgement | reg 5A(2) 'where feasible' with reg 5A(3A) |
| 9 | `notification_describes_nature_of_breach` | boolean | reg 5A(4)(a) |
| 10 | `notification_describes_consequences_of_breach` | boolean | reg 5A(4)(b) |
| 11 | `notification_describes_measures_taken_or_proposed` | boolean | reg 5A(4)(c) |
| 12 | `communication_made_without_undue_delay` | judgement | reg 5A(3) |
| 13 | `communication_describes_nature_of_breach` | boolean | reg 5A(5)(a) |
| 14 | `communication_gives_contact_point` | boolean | reg 5A(5)(b) |
| 15 | `communication_recommends_mitigation_measures` | boolean | reg 5A(5)(c) |

**Arguments (not profile keys):**
- `hours_elapsed`: a non-negative integer of whole hours, a partial hour rounded UP.
- `awareness_date`: a ground `date(Year, Month, Day)` of a real Gregorian day in the years 1 to 9999, and not 29 to 31 December 9999.
- `awareness_hour`: an integer from 0 to 23, the UTC clock hour.

**Typing.** In the input_contract, `awareness_date` is typed `date` and `awareness_hour` is typed `non_negative_integer`. Two added checks govern: the hour must be 23 or less, and the December 9999 days are refused.

**Contradictory combination** (listed in `contradictory_combinations`): `delay_justified_by_reasons = true` with `notification_accompanied_by_reasons_for_delay = false`.

## 4 Citation keys (citation_vocabulary; `cite(KEY)` only, never shortened)

**Keys that appear in scored answers:**
- `uk_si_2003_2426_reg_5a_1` — referral for the service-provider judgement.
- `uk_si_2003_2426_reg_2_1` — referral for the personal-data-breach judgement.
- `uk_si_2003_2426_reg_5a_2` — limbs A.1 to A.3, V.1 to V.3; referrals for undue delay and justification.
- `uk_si_2003_2426_reg_5a_3` — limbs A.2 and S.1; referrals for likely adverse effect and communication timing.
- `uk_si_2003_2426_reg_5a_3a` — limb V.3 (reasons absent).
- `uk_si_2003_2426_reg_5a_4` — limb N.1.
- `uk_si_2003_2426_reg_5a_5` — limb S.1.

**Lexicon entries kept for provenance and documentation only.** These never appear in a scored answer; they are used in the optional, unscored `provenance/2` and in the facade checklist rows:
- `uk_si_2003_2426_reg_5_1`
- `uk_si_2003_2426_reg_5a_6`
- `uk_si_2003_2426_reg_5a_7`
- `uk_eur_2013_611_article_2`
- `eu_regulation_1971_1182_article_3`

## 5 Public predicates

- `personal_data_breach_notification_status(Profile, Result, Citations)`: Says which notifications are due, per limbs A.1 to A.3, or a non-final status. Cites `uk_si_2003_2426_reg_5a_2` (+ `uk_si_2003_2426_reg_5a_3`).
- `breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites)`: Says whether the notification to the Commission was in time and in order, per limbs V.1 to V.3. HoursElapsed is compared with `#authority_notification_period_hours` (72). Cites `uk_si_2003_2426_reg_5a_2` / `uk_si_2003_2426_reg_5a_3a`.
- `authority_notification_content_check(Profile, Result, Citations)`: Checks the reg 5A(4)(a) to (c) items, per limb N.1. Cites `uk_si_2003_2426_reg_5a_4`.
- `subscriber_or_user_notification_check(Profile, Result, Citations)`: Checks reg 5A(3) timing and the reg 5A(5)(a) to (c) items, per limb S.1. Cites `uk_si_2003_2426_reg_5a_3` and `uk_si_2003_2426_reg_5a_5`.
- `authority_notification_period_end(AwarenessDate, AwarenessHour, PeriodEnd)`: Gives the own legal end, `period_end(AwarenessDate + 3 days, AwarenessHour + 1)`, or `input_problems/1`. Rests on reg 5A(2), Art 2(2) of Reg 611/2013 and Reg 1182/71 Art 3(1)/(2)(a)/(3)/(4). Has no citations output.
- `notification_period_end_other_reading(AwarenessDate, AwarenessHour, Reading, PeriodEnd)`: Reading is `drafters_reading(start_of_hour)`. For hours 1 to 23, PeriodEnd is `period_end(+3 days, AwarenessHour)`; for hour 0 it is `period_end(+2 days, 24)`; at fault it is `input_problems/1`. Has no citations output.
- `uk_pecr_breach_notification_input_problems(Profile, Problems)`: THE INPUT CHECK. Never fails; gives `[]` when the profile is well-formed.
- `decide_uk_pecr_breach_notification(Profile, uk_pecr_breach_notification_verdict(Status, Citations))`: The facade. Status and Citations are exactly those of `personal_data_breach_notification_status/3`. Cites reg 5A(2) and (3).
- `uk_pecr_breach_notification_status(Profile, Status)`: The facade. Gives the status RESULT only.
- `uk_pecr_breach_notification_checklist(Profile, Checklist)`: The facade display aid. Checklist is a list of `item(RequirementId, Status, cite(Key))` rows built with formalize_lib `eval_requirements/4` over `uk_pecr_breach_notification_requirement/4`. It adds no rule; the six queries govern. Requirement ids and sources:
  - `service_provider`: `check_tri`, `uk_si_2003_2426_reg_5a_1`
  - `personal_data_breach`: `uk_si_2003_2426_reg_2_1`
  - `authority_notification_nature_of_breach`, `authority_notification_consequences_of_breach`, `authority_notification_measures_taken_or_proposed`: `uk_si_2003_2426_reg_5a_4`
  - `individual_notification_without_undue_delay`: `uk_si_2003_2426_reg_5a_3`
  - `individual_notification_nature_of_breach`, `individual_notification_contact_point`, `individual_notification_mitigation_measures_recommendations`: `uk_si_2003_2426_reg_5a_5`
  - An `unsure` or absent key gives `unknown([Key])`.
- `uk_pecr_breach_notification_what_if(Profile, Key, Value, Result)`: The facade. Gives the status RESULT after overriding Key with Value, via kit `what_if/5` with the closure `uk_pecr_breach_notification_status`. Fallback: formalize_lib `profile_set/3`, then a direct call.
- `uk_pecr_breach_notification_fixture(Name, Profile)` and `uk_pecr_breach_notification_fixture_expected(Name, Query, Answer)`: Named fixtures with golden answers.

## 6 Planned reuse (manifest `uses:`)

- **`formalize_lib`:**
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2` for all key reads (presence first, then value).
  - `check_tri/4`, `check_true/4` and `eval_requirements/4` for the facade checklist.
  - `memberd/2` and `not_member/2` for the input check.
  - `attribute/2` and `item/3` as constructors.
- **`kit/deadline_lib`:** `month_last_day/3`, the Gregorian last day used for the real-calendar-day check.
- **`date_time` (`library(datetime)`):**
  - `timedelta/3` and `date_add/3` for adding two or three calendar days.
  - Native construction via `date/4`; `date_string_iso/2` only if a field read-back is needed.
  - The native datetime idiom is required by this domain's axes.
- **`kit/query_combinators`:** `what_if/5` for the facade what-if.
- **`validate_props`:** tests only.
  - `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2` (72/73 and the hour/day edges), `prop_missing_key_coverage/3`.
- **Not used:** `compliance_lib` (a deny-overrides lattice is the wrong shape for the LIMBS), `rolling_window`, `currency_vocab`, `vat_category`, `country`.
- **Local and noted as a kit candidate:** the completion engine (NOTES E5).

## 7 Package files (layout unchanged)

- **`kernel.clausal`** — the small shared floor. It holds the type facts and the generic completion engine (§9) and contains NO legal rule:
  - `uk_pecr_breach_notification_judgement_value/1` (`true`, `false`, `unsure`) and `uk_pecr_breach_notification_boolean_value/1` (`true`, `false`).
  - The completion engine, parameterised by an outcome closure.
- **`citations.clausal`** — the citation lexicon of §4: one `citation(Key, Instrument, Unit, PinnedUnitId)` fact per key.
- **`parameters.clausal`** — no statutory figures; they live in the slice. Holds only `uk_pecr_breach_notification_contract_key(Position, Key, Type)` for the fifteen keys and `uk_pecr_breach_notification_contradictory_combination/1`.
- **`uk_pecr_breach_notification.clausal`** — the one determination slice (§8).
- **`queries.clausal`** — the six contract queries plus the input check. Each is a thin, single-solution routing of the input check, then the slice outcome, then the kernel engine.
- **`fixtures.clausal`** — named profiles and golden answers (§10).
- **Package facade** — re-exports the queries, the result constructors and the four facade predicates of §5.

## 8 Slice — uk_pecr_breach_notification.clausal

### Value facts (owned here; not in a shared constants file)

- `:- constant_value(authority_notification_period_hours, 72).` — reg 5A(2), reg 5A(3A), Art 2(2) of Reg 611/2013.
- `:- constant_value(hours_per_day, 24).`
- Derived: `#authority_notification_period_hours // #hours_per_day` gives 3, the calendar days added for the own end. The other reading adds 3 days for hours 1 to 23, and 2 days with END_HOUR 24 for hour 0.
- `:- constant_value(own_end_hour_increment, 1).` — Reg 1182/71 Art 3(1), first subparagraph: the hour of awareness is not counted.
- `:- constant_value(latest_awareness_hour, 23).` and `:- constant_value(end_of_day_hour, 24).`
- `:- constant_value(earliest_calendar_year, 1).` and `:- constant_value(latest_calendar_year, 9999).`
- Derived refusal: AWARE in `#latest_calendar_year`, month 12, day greater than `31 - 3` is refused. These are the days whose third following day exceeds 31 December 9999.

### Rules and requirements (outcome limbs on COMPLETE profiles; each a disjoint clause, ground answer in the head)

**Status outcome — `uk_pecr_breach_notification_status_outcome(Completion, answer(Result, Citations))`:**
- A.1a: provider false gives `not_applicable` `[cite(uk_si_2003_2426_reg_5a_2)]`.
- A.1b: provider true, breach false gives `not_applicable`.
- A.2a: both true, Commission requirement true gives `authority_and_individual_notification_due` `[cite(..._reg_5a_2), cite(..._reg_5a_3)]`.
- A.2b: requirement false, likely true, protection false gives `authority_and_individual_notification_due`.
- A.3a: requirement false, likely false gives `authority_notification_due` `[cite(..._reg_5a_2)]`.
- A.3b: requirement false, likely true, protection true gives `authority_notification_due`.

**Verdict outcome — `uk_pecr_breach_notification_verdict_outcome(HoursElapsed, Completion, answer(Verdict, Cites))`:**
- V.1a and V.1b give `ineligible` (split as A.1).
- V.2 (Hours =< 72): undue-delay true gives `eligible`; false gives `notification_requirement_not_met(without_undue_delay)`. Both cite reg 5A(2).
- V.3 (Hours > 72):
  - Reasons false gives `notification_requirement_not_met(reasons_for_delay)` `[cite(..._reg_5a_3a)]`.
  - Reasons true and justified true gives `eligible`.
  - Reasons true and justified false gives `notification_requirement_not_met(within_72_hours_where_feasible)`.
  - Both of the last two cite reg 5A(2).
  - Undue delay is not read here.

**Authority content outcome (N.1):** The missing items, in order, come from the three reg 5A(4) booleans. An empty list gives `all_requirements_met`; otherwise `requirements_not_met(Items)`. Cites `[cite(..._reg_5a_4)]`.

**Subscriber or user outcome (S.1):** The missing items, in order, come from the communication timing judgement and the three reg 5A(5) booleans. Cites `[cite(..._reg_5a_3), cite(..._reg_5a_5)]`.

**Decision orders (the query's own keys):**
- Status: keys 1, 2, 3, 4, 5.
- Verdict: keys 1, 2, 6, 7, 8.
- Authority content: keys 9, 10, 11.
- Subscriber or user: keys 12, 13, 14, 15.

**Referral citations:** given by `uk_pecr_breach_notification_referral_citation(Key, cite(CitationKey))` for the six judgement keys, as in THE LIMBS.

**Period ends.** Each guard runs first: integers in range, real day, and not the December 9999 days.
- `uk_pecr_breach_notification_own_period_end(date(Y, M, D), Hour, period_end(EndDay, EndHour))` adds `#authority_notification_period_hours // #hours_per_day` days natively, with EndHour = Hour + `#own_end_hour_increment`.
- `uk_pecr_breach_notification_other_period_end/3` has two disjoint clauses: Hour 0, and Hour from 1 to 23.

**Date validity:** `uk_pecr_breach_notification_real_calendar_day/1` checks, in this order:
1. `integer/1` on each field.
2. The range of each field.
3. `month_last_day/3` for the day of the month.
4. That the date is not one of the refused December 9999 days.

The failure route is a separate clause (negation as failure), giving `wrong_type(awareness_date)`.

### Verdict atoms owned

All the atoms of §2.

### Predicates shared with another slice

None; there is only one slice. The kernel holds only the generic, law-free engine and the type facts.

## 9 Input check and engine (algorithm the later phases execute)

### Input check

1. **Attribute-list test.** The profile must be a proper list (not partial, no unbound element). Every element must be `attribute(Key, Value)`, where Key is unbound, atomic or a GROUND compound. If not, the answer is `[wrong_type(profile)]` alone.
2. **Contract keys.** For each contract key in contract order:
   - If the key occurs more than once (`==`), give `duplicate_key(Key)`. Its values are not read.
   - Otherwise, if the key occurs once with a value that is not ground or not of its type, give `wrong_type(Key)`.
3. **Unknown keys.** Give `unknown_key(Key)` for each distinct non-contract key, identity-compared with `==`, in first-occurrence order. Its value is never checked.
4. **Contradictory pair.** Give `contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])` when each key occurs once with the values `true` and `false` respectively.
5. **Verdict argument.** The verdict appends `wrong_type(hours_elapsed)` unless the argument satisfies `integer/1` and is `>= 0`.
6. **Period arguments.** The period queries give `[wrong_type(awareness_date)]`, then `[wrong_type(awareness_hour)]`, each only when its argument is at fault.

### Engine (kernel; one solution each)

- **`uk_pecr_breach_notification_completions(Profile, Keys, Completions)`** — Builds every assignment of `true`/`false` to the absent and `unsure` keys of Keys, keeps the given values, and drops completions that form the contradictory pair.
- **Settled** — `findall` the answers, then `sort`. If the sorted list is `[Answer]`, that is the answer.
- **Matters** — A key matters iff two valid completions, identical except at that key, give different answers.
- **Step 2** — Take the first ABSENT key in decision order that matters, and answer `indeterminate([Key])` with `[]`.
- **Step 3** — Take the first UNSURE key that matters, and answer `needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])` with `[]`.

The three routes are disjoint clauses selected by list shape: a singleton sorted answer list, a non-empty absent-matters list, or a non-empty unsure-matters list. There is no cut and no if-then-else.

## 10 Tests (seven modes)

1. **Load.** Every file loads and the exports resolve.
2. **Per-limb unit tests.** At least one test for each of A.1a to A.3b, V.1a to V.3, N.1 and S.1. Each negative test is paired with a positive test on the same case.
3. **Statuses.** Settled with absent keys (for example, provider false makes everything else irrelevant). The first missing key, and the behind rule (requirement absent with likely and protection absent names `authority_required_individual_notification`). Referral context PAIRS (the verdict starts with `hours_elapsed-H`). A true justification settles absent reasons.
4. **Input check.** Duplicates, wrong types, and an unsure boolean. Unknown keys: atom, number, string, compound, unbound variable, the same variable twice, and two distinct variables. A non-list, a partial list, an unbound element, and a non-ground compound key. The contradictory pair. Bad `hours_elapsed`.
5. **Period vectors.**
   - 2026-12-01 hour 10 gives own `period_end(date(2026, 12, 4), 11)` and other `period_end(date(2026, 12, 4), 10)`.
   - Hour 23 gives own END_HOUR 24.
   - Hour 0 other reading gives AWARE + 2 days, 24.
   - Month, year and 29 February crossings in 2028 and 2100, and 2000 as a leap year.
   - 9999-12-28 is accepted; 9999-12-29, -30 and -31 are refused for every hour.
   - Year 0 and year 10000 are refused; 2026-02-29 is refused; hour 24 and hour -1 are refused; unbound arguments are refused.
6. **Properties** (validate_props). Totality and determinism: exactly one solution, by `findall` and `length` 1, across the generated profiles. Citation completeness. Boundary coverage at 72/73. Missing-key coverage.
7. **Fixtures / golden.** Every named fixture is checked against its expected answer for every query.
