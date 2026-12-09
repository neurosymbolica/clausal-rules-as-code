# SIGNATURE — eu/data_protection/gdpr_arts33_34_breach_notification

## Public query surface

The domain serves three query types:

- **#2 eligibility:** `breach_notification_verdict/4`.
- **#14 obligation surfacing:** `notification_obligation/2` and `reporting_obligation/2`.
- **#15 deadline:** `authority_notification_deadline/3`, `authority_notification_period_end/3`, `notification_period_end_other_reading/4` and `notification_timing/5`.

It also provides the two content checks and the input check.

Every query is total and deterministic. It yields exactly ONE solution for every input, well-formed or not, and never raises. This is checked by the totality and determinism properties, and by findall-length tests (COUNTING).

PROFILE is an attribute list `[attribute(KEY, VALUE), ...]`, read only through formalize_lib `profile_get/3`, `profile_has/2` and `profile_lacks/2`.

No figure is imported from another domain. The statutory values (72 hours, 3 calendar days, hour range 0..23, end hour 24) are declared once in the slice with `:- constant_value/2`.

Predicate prefix for package-level helpers: `gdpr_arts33_34_breach_notification_`.

## Verdict / result STATUS atoms (replace scaffold `satisfied` / `not_satisfied`)

**VERDICT** of `breach_notification_verdict/4`:
- Final:
  - `eligible`
  - `ineligible`
  - `not_a_personal_data_breach`
  - `notification_requirement_not_met(without_undue_delay)`
  - `notification_requirement_not_met(reasons_for_delay)`
- Not final:
  - `indeterminate(MISSING_KEYS)`
  - `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), CONTEXT)`
  - `input_problems(PROBLEMS)`
- The bare atom `indeterminate` is NEVER written.

**OBLIGATION** (`notification_obligation/2`, `reporting_obligation/2`) is one of:
- a non-empty list of duty terms; or
- the bare atom `not_a_personal_data_breach`; or
- one of the three statuses.

Duty constructors (arity 1, argument `cite(KEY)`):
- `no_notification_required/1`
- `notify_supervisory_authority/1`
- `notify_controller/1`
- `document_breach/1`
- `communicate_to_data_subject/1`
- `no_communication_required/1`
- `public_communication_or_similar_measure/1`

A DEFAULTED final controller list of `notification_obligation/2` ends with `inputs_relied_on([supervisory_authority_decision_on_communication-no_decision])`.

**RESULT** of the content checks:
- `all_requirements_met`
- `not_a_personal_data_breach`
- `requirements_not_met(ITEMS)`
- `information_to_follow_in_phases(ITEMS)` (authority notification only)
- or a status.

ITEMS atoms:
- authority notification: `nature_of_breach`, `categories_and_approximate_numbers`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`.
- data subject communication: `without_undue_delay`, `nature_of_breach_in_clear_and_plain_language`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`.

**RESULT** of `notification_timing/5`:
- `timing_position(within_period, same_on_other_reading)`
- `timing_position(within_period, after_period_on_other_reading)`
- `timing_position(after_period, same_on_other_reading)`
- `input_problems(PROBLEMS)`

**Other period outputs:**
- DEADLINE is `date(Y, M, D)` or `input_problems([wrong_type(awareness_date)])`.
- HOURS is `72`.
- PERIOD_END is `period_end(date(Y, M, D), END_HOUR)` or `input_problems(PROBLEMS)`.
- READING is `drafters_reading(start_of_hour)`.

**PROBLEMS items:**
- `duplicate_key(KEY)`
- `wrong_type(KEY_OR_ARGUMENT)`, including `wrong_type(profile)`
- `unknown_key(KEY)`, with KEY as given, an unbound variable included
- `contradictory_inputs([KEY1, KEY2])`

**CONTEXT:**
- TIMING CONTEXT: `[inputs_relied_on([hours_elapsed-H | PAIRS])]`.
- CONTEXT ELSEWHERE: `[inputs_relied_on(PAIRS)]`, optionally followed by `provenance(CLAUSE, CITATIONS)`.

## Profile keys (26, in root_exports / input_contract order)

| # | key | kind | values | source |
|---|-----|------|--------|--------|
| 1 | personal_data_breach_occurred | judgement (optional, cut only) | true/false/unsure | Art 4(12) |
| 2 | breach_unlikely_to_result_in_risk | judgement | true/false/unsure | Art 33(1) |
| 3 | breach_likely_to_result_in_high_risk | judgement | true/false/unsure | Art 34(1) |
| 4 | delay_justified_by_reasons | judgement | true/false/unsure | Art 33(1) 2nd sentence |
| 5 | party_role | enumeration | controller/processor | Art 33(1)/(2) |
| 6 | notification_made_without_undue_delay | judgement | true/false/unsure | Art 33(1) |
| 7 | notification_accompanied_by_reasons_for_delay | crisp | true/false | Art 33(1) 2nd sentence |
| 8 | supervisory_authority_decision_on_communication | enumeration | no_decision/required_communication/decided_point_a_condition_met/decided_point_b_condition_met/decided_point_c_condition_met | Art 34(4) |
| 9 | appropriate_protection_measures_applied_to_affected_data | judgement | true/false/unsure | Art 34(3)(a) |
| 10 | subsequent_measures_ensure_high_risk_no_longer_likely | judgement | true/false/unsure | Art 34(3)(b) |
| 11 | communication_would_involve_disproportionate_effort | judgement | true/false/unsure | Art 34(3)(c) |
| 12 | notification_describes_nature_of_breach | crisp | true/false | Art 33(3)(a) |
| 13 | notification_gives_categories_and_approximate_numbers | crisp | true/false | Art 33(3)(a) |
| 14 | categories_and_approximate_numbers_possible | judgement | true/false/unsure | Art 33(3)(a) |
| 15 | notification_gives_contact_point | crisp | true/false | Art 33(3)(b) |
| 16 | notification_describes_likely_consequences | crisp | true/false | Art 33(3)(c) |
| 17 | notification_describes_measures_taken_or_proposed | crisp | true/false | Art 33(3)(d) |
| 18 | notification_describes_mitigation_measures | crisp | true/false | Art 33(3)(d) |
| 19 | mitigation_measures_appropriate | judgement | true/false/unsure | Art 33(3)(d) |
| 20 | information_not_possible_to_provide_at_the_same_time | judgement | true/false/unsure | Art 33(4) |
| 21 | communication_made_without_undue_delay | judgement | true/false/unsure | Art 34(1) |
| 22 | communication_describes_nature_in_clear_and_plain_language | judgement | true/false/unsure | Art 34(2) |
| 23 | communication_gives_contact_point | crisp | true/false | Art 34(2)+33(3)(b) |
| 24 | communication_describes_likely_consequences | crisp | true/false | Art 34(2)+33(3)(c) |
| 25 | communication_describes_measures_taken_or_proposed | crisp | true/false | Art 34(2)+33(3)(d) |
| 26 | communication_describes_mitigation_measures | crisp | true/false | Art 34(2)+33(3)(d) |

**Argument names** (these are not profile keys):
- `awareness_date`: `date(Year, Month, Day)`, years 1 to 9999. 29, 30 and 31 December 9999 are refused.
- `awareness_hour`: integer 0 to 23, UTC.
- `hours_elapsed`: non-negative integer, a partial hour rounded UP.
- `sent_date`: `date(Year, Month, Day)`, years 1 to 9999, with 29 to 31 December 9999 allowed.
- `sent_hour`: integer 0 to 23, UTC.

There are no money keys.

## Citation keys (canonical lexicon `_lexicon/citations.yaml`; never shortened)

**GDPR** (each is `cite(KEY)`):
- `eu_reg_2016_679_art_4_12`
- `eu_reg_2016_679_art_33_1`
- `eu_reg_2016_679_art_33_2`
- `eu_reg_2016_679_art_33_3_a`
- `eu_reg_2016_679_art_33_3_d`
- `eu_reg_2016_679_art_33_4`
- `eu_reg_2016_679_art_33_5`
- `eu_reg_2016_679_art_34_1`
- `eu_reg_2016_679_art_34_2`
- `eu_reg_2016_679_art_34_3_a`
- `eu_reg_2016_679_art_34_3_b`
- `eu_reg_2016_679_art_34_3_c`
- `eu_reg_2016_679_art_34_4`

**Regulation 1182/71 Art 3(1), 3(2)(a), 3(3) and 3(4)** (PERIODS):
- Used only inside the unscored `provenance/2` item. Never used as an open_textured citation, and never in CITES.
- citations.clausal resolves them to the lexicon's existing keys for 31971R1182 Article 3.
- If the lexicon has no such keys, the provenance item is simply omitted. No key is invented.

All keys are declared in `citations.clausal` in `citation_vocabulary`. The atoms `true` and `false` are never pinned there or in `verdict_vocabulary`.

## Public predicates

- `breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations)`: scores the controller's Art 33(1) notification by the steps (0), (0a), (1)-(4) of THE LIMBS. Citations is `[cite(eu_reg_2016_679_art_33_1)]` for eligible, ineligible and notification_requirement_not_met; `[cite(eu_reg_2016_679_art_4_12)]` for not_a_personal_data_breach; `[]` otherwise. Cite: Art 33(1), Art 4(12).
- `notification_obligation(Profile, Obligation)`: the full duty list (steps (0)-(6)), with the DEFAULTED last item of reading 15. Cite: Art 33(1), 33(2), 33(5), 34(1), 34(3)(a)-(c), 34(4), 4(12).
- `reporting_obligation(Profile, Obligation)`: the Art 33 part on its own (steps (0)-(4) of REPORTING_OBLIGATION). It reads only K, party_role and J1. Cite: Art 33(1), 33(2), 33(5), 4(12).
- `authority_notification_deadline(AwarenessDate, Deadline, Hours)`: Deadline is AWARE + 3 calendar days, and Hours is always 72. Cite: Art 33(1), 1182/71 Art 3(3)-(4).
- `authority_notification_period_end(AwarenessDate, AwarenessHour, PeriodEnd)`: `period_end(AWARE+3 days, AwarenessHour+1)`, the book's legal end. Cite: Art 33(1), 1182/71 Art 3(1), 3(2)(a).
- `notification_period_end_other_reading(AwarenessDate, AwarenessHour, Reading, PeriodEnd)`: Reading is `drafters_reading(start_of_hour)`. PeriodEnd is `period_end(AWARE+3 days, H)` for H 1..23, and `period_end(AWARE+2 days, 24)` for H 0. Cite: Art 33(1) (drafter's reading, open question (t)).
- `notification_timing(AwarenessDate, AwarenessHour, SentDate, SentHour, Result)`: Result is `timing_position(POSITION, OTHER)` per reading 20, or `input_problems/1`. Cite: Art 33(1), 1182/71 Art 3.
- `authority_notification_content_check(Profile, Result)`: checks the notification against Art 33(3)(a)-(d) and Art 33(4). Cite: Art 33(3), 33(4).
- `data_subject_communication_check(Profile, Result)`: checks the communication against Art 34(1) timing and Art 34(2). Cite: Art 34(1), 34(2).
- `gdpr_arts33_34_breach_notification_input_problems(Profile, Problems)`: the typed input check, compared as a set. Cite: none (interface).

## Facade predicates (scaffold names kept)

- `decide_breach_notification_verdict(Request, Decision)`: Request is `breach_notification_request(Profile, HoursElapsed)`. Decision is `breach_notification_verdict(Verdict, Citations)`, with Verdict and Citations taken from `breach_notification_verdict/4`. Cite: Art 33(1).
- `breach_notification_verdict_status(Request, Status)`: Status is the Verdict alone. Cite: Art 33(1).
- `breach_notification_verdict_checklist(Request, Checklist)`: an explanatory checklist of `item(RequirementId, Status, cite(KEY))` built with formalize_lib `assess/6`, using the slice's `breach_notification_requirement/4` as a closure.
  - The Profile slot of assess/6 carries the Request term, which the requirement destructures.
  - Requirement ids:
    - `personal_data_breach_established`
    - `risk_assessment_stated`
    - `notified_within_period`
    - `notified_without_undue_delay`
    - `reasons_for_delay_given`
    - `delay_justified`
  - Requirements not reached by the cascade are `met` with `value(not_read)`.
  - The checklist never decides the verdict; a property test checks it agrees with it.
- `gdpr_arts33_34_breach_notification_what_if(Request, Key, Value, Decision)`: replaces or adds one profile attribute with formalize_lib `profile_set/3` (one occurrence, no duplicate) and re-runs `decide_breach_notification_verdict/2`. The key `hours_elapsed` replaces the HoursElapsed argument instead.
- `fixtures.clausal`: `breach_notification_fixture(Name, Request, ExpectedVerdict, ExpectedCitations)` and `obligation_fixture(Name, Profile, ExpectedObligation)`. These cover:
  - the worked examples of PERIODS: 31 Oct 2025, the leap-day cases of 26 and 27 Feb 2032, 30 Dec 2025, and hour 0 and hour 23;
  - the 72/73 step;
  - every final branch;
  - the K cases;
  - the DEFAULTED case;
  - the processor case;
  - the contradictory pairs;
  - the Dec 9999 refusals.

## File layout (unchanged)

`kernel.clausal` -> `citations.clausal` -> `parameters.clausal` -> `breach_notification_verdict.clausal` -> `queries.clausal` -> `fixtures.clausal` -> package facade.

- **kernel.clausal** (the shared floor only):
  - `contract_key/2`, giving the key and its kind in root_exports order.
  - `enumeration_atoms/2`.
  - `contract_value_well_typed/2`.
  - `gdpr_arts33_34_breach_notification_input_problems/2`, with its helpers for profile shape, duplicates, unknown keys by identity (`==`, so variables stay distinct) and contradictory pairs.
  - `calendar_day_real/1` (Y 1..9999 via `month_last_day/3`) and `awareness_date_in_range/1` (also refuses 29-31 Dec 9999).
  - `clock_hour/1` (0..23), `hours_elapsed_well_typed/1` and `argument_problems/2`.
  - `breach_key_route/2`: K is absent_or_true, false or unsure.
  - `judgement_pairs/3`, the PAIRS builder in root_exports order, excluding K except in its own referral.
- **citations.clausal:** `citation_vocabulary`, holding the keys above.
- **parameters.clausal:** only the version pins, `pinned_text(gdpr, '02016R0679-20160504')` and `pinned_text(periods, '31971R1182')`. It holds NO figures.
- **queries.clausal:** the public query heads, delegating to the slice.
- **fixtures.clausal** and the facade, as above.

## Slice: breach_notification_verdict.clausal

The slice is self-contained for the Art 33/34 determination and the 72-hour period.

### Value facts it owns

```
:- constant_value(authority_notification_period_hours, 72).
:- constant_value(period_calendar_days, 3).
:- constant_value(other_reading_hour_zero_calendar_days, 2).
:- constant_value(last_clock_hour, 23).
:- constant_value(end_of_day_hour, 24).
```

These are read as `#Name`; no figure is inlined.

### Derived arithmetic

- **`calendar_days_after(date(Y, M, D), Days, date(Y2, M2, D2))`:**
  1. Build `date(Y, M, D, Object)` (library(datetime) date/4).
  2. Build `timedelta(Days, 0, Delta)`.
  3. Compute `date_add(Object, Delta, Object2)`.
  4. Project `date(Y2, M2, D2, Object2)`.
  - It is only called on checked, in-range dates, so inputs are always bound.
- **`date_ordered_before(date(Y1, M1, D1), date(Y2, M2, D2))`:** lexicographic integer comparison in three disjoint clauses. It never uses msort or `@<` on the compound.
- **`book_period_end(Aware, Hour, period_end(Day, EndHour))`:** EndHour is Hour + 1.
- **`other_reading_period_end/3`:** two disjoint clauses, Hour 0 and Hour 1..23.
- **`timing_route(Aware, Hour, SentDate, SentHour, Position, Other)`** has three clauses:
  1. SentDate before Day.
  2. SentDate equals Day and SentHour+1 =< EndHour, with Other chosen by SentHour equals Hour.
  3. Otherwise.
  - The send-before-awareness check comes first.

### Rules (each a set of disjoint clauses; ground outputs in heads, C17; no cut)

1. **Verdict cascade.** `verdict_route(Profile, HoursElapsed, Verdict, Citations)`:
   - (0) input problems;
   - (0a) K false;
   - (1) J1 absent;
   - (2) J1 true gives `ineligible`;
   - (3) =< 72: undue-delay key absent, then J1 unsure, then undue-delay unsure, true or false;
   - (4) > 72: reasons absent, reasons false, then the justified key absent, J1 unsure, true, or false/unsure;
   - K unsure replaces every final or later referral.
2. **Obligation cascade** (steps (0)-(6) of NOTIFICATION_OBLIGATION). It includes the `authority_reading/3` route, which gives a present value or `defaulted_no_decision`. The exemption step (4) gives a TERM or `refer`. The single-Art-34-term rule of reading 16 applies, then the last DEFAULTED item.
3. **Reporting cascade** (steps (0)-(4) of REPORTING_OBLIGATION).
4. **Content cascades.**
   - The authority check: could-be-included / already-included classification, missing keys named independently (exceptions), the phases key step (2), referral step (3), ITEMS (4) and Art 33(4) step (5).
   - The data subject check: steps (1)-(3).
5. **Period queries.** `authority_notification_deadline/3`, `authority_notification_period_end/3`, `notification_period_end_other_reading/4` and `notification_timing/5`, with argument problems in input-contract order.
6. **Checklist requirements.** `breach_notification_requirement(RequirementId, Request, Status, Citation)`, requirement id FIRST. Each requirement has met / unmet / unknown clauses.

### Verdict atoms

As listed under STATUS atoms. The slice produces every final and status form.

### Predicates shared with another slice

There is only one slice, so it shares nothing laterally. It consumes from kernel.clausal:
- the input check and argument checks;
- `breach_key_route/2`;
- `judgement_pairs/3`;
- `calendar_day_real/1` and `awareness_date_in_range/1`.

These live in the kernel because `queries.clausal` and the facade also call them.

## Planned reuse (manifest `uses:`)

- **formalize_lib:** `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `assess/6`, `item/3`, `attribute/2`, `unknown/1`, `unmet/1`, `value/1`.
- **library(datetime):** `date_add/3`, `timedelta/3`, and date/4 construction. These are the native datetime idiom; no hand-rolled day count is written.
- **kit/deadline_lib:** `month_last_day/3`, for the real-calendar-day check.
- **validate_props:**
  - `run_props/1`
  - `prop_totality/3` and `prop_determinism/3`, for exactly one solution per query
  - `prop_citation_complete/3`
  - `prop_boundary_coverage/2`: 72/73; hour 0/23; month end, leap day and year end; Dec 9999
  - `prop_missing_key_coverage/3`
  - `declare_vacuous/1`, where a property has no generator
- **Not used, and why:**
  - kit/compliance_lib: there is no modality lattice here; the order fixes precedence itself.
  - kit/query_combinators: the attribute-list what_if is done with `profile_set/3`.
  - rolling_window, currency_vocab, vat_category, country: not applicable.

## Tests (seven modes)

1. **Unit per rule:** each step of every cascade, with a positive test paired with each negative one.
2. **Boundary:**
   - 72 vs 73;
   - the PERIODS worked dates;
   - hour 0 and 23 for both ends;
   - the boundary hour and the next hour in `notification_timing/5`;
   - a send in the hour of awareness;
   - a send before awareness (both forms);
   - an AWARE of 28 Dec 9999 accepted and 29-31 Dec 9999 refused;
   - a SENT_DATE of 31 Dec 9999 accepted.
3. **Missing-key:** including K unsure beside absent keys, and the absent authority never named.
4. **Unsure / referral:** exact CONTEXT and PAIRS, the DEFAULTED pair placement, and the TIMING CONTEXT with hours_elapsed first.
5. **Input problems:**
   - duplicate, wrong_type, unknown_key with an unbound variable kept as the same variable, and two distinct variables;
   - a compound key holding a variable gives `wrong_type(profile)`;
   - a partial list;
   - the contradictory pairs;
   - argument problems in order.
6. **Consistency law (reading 21(v)):** between `reporting_obligation/2` and `notification_obligation/2` over generated profiles. Also: the checklist agrees with the verdict, and every final controller list holds exactly one Art 34 term.
7. **Counting / determinism:** `findall` then `length(Answers, 1)` for every query over the generated profiles and arguments.
