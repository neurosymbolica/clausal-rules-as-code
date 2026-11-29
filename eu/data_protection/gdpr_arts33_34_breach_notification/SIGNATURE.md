# SIGNATURE — eu/data_protection/gdpr_arts33_34_breach_notification

## Public query surface

The public query surface is set by INTERFACE - THE CALLED CONTRACT, and the scaffold facade names are kept.

The called contract fixes these queries:
- `notification_obligation/2`
- `breach_notification_verdict/4`
- `authority_notification_deadline/3`
- `authority_notification_period_end/3`
- `authority_notification_content_check/2`
- `data_subject_communication_check/2`
- `gdpr_arts33_34_breach_notification_input_problems/2`

The facade predicates are:
- `decide_breach_notification_verdict/2`
- `breach_notification_verdict_status/2`
- `breach_notification_verdict_checklist/2`
- `gdpr_arts33_34_breach_notification_what_if/4`
- the fixtures

**Totality and determinism.** Every public predicate is TOTAL over every input and DETERMINISTIC. It gives exactly one solution, with no error at any end of the date range. This comes from mutually exclusive clauses with the ground answer folded into the head. There is no cut, no if-then-else and no once/1. Since the input check runs first, every later read of a key sees at most one occurrence, so profile_get/3 succeeds at most once.

**No imported figures.** No figure is imported from another domain. The statutory figures are value facts of the slice.

## Status atoms

These replace the scaffold placeholders satisfied and not_satisfied.

**Final verdicts of breach_notification_verdict/4:**
- `eligible`
- `ineligible`
- `notification_requirement_not_met(without_undue_delay)`
- `notification_requirement_not_met(reasons_for_delay)`

**Final RESULTs of the content checks:**
- `all_requirements_met`
- `requirements_not_met(ITEMS)`
- `information_to_follow_in_phases(ITEMS)` (authority notification only)

**Final OBLIGATION:** an ordered list of the duty constructors, each of arity 1 with the argument cite(KEY):
- `no_notification_required`
- `notify_supervisory_authority`
- `notify_controller`
- `document_breach`
- `communicate_to_data_subject`
- `no_communication_required`
- `public_communication_or_similar_measure`

It may end with `inputs_relied_on([supervisory_authority_decision_on_communication-no_decision])`.

**Statuses that are not final** (shared by every query):
- `indeterminate(MISSING_KEYS)`. The bare atom indeterminate is NEVER written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), CONTEXT)`
- `input_problems(PROBLEMS)`. Its items are `duplicate_key/1`, `wrong_type/1`, `unknown_key/1` and `contradictory_inputs/1`.

**Pinned vocabularies.**
- verdict_vocabulary pins: eligible, ineligible, all_requirements_met, without_undue_delay, reasons_for_delay, every ITEMS atom, and every constructor functor.
- The atoms true and false are NEVER pinned in verdict_vocabulary or root_exports.

**Item atoms, in their order.**
- Authority notification ITEMS: `nature_of_breach`, `categories_and_approximate_numbers`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`.
- Data subject communication ITEMS: `without_undue_delay`, `nature_of_breach_in_clear_and_plain_language`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`.

## Profile keys

The profile keys are given in root_exports and input_contract order. PROFILE is [attribute(KEY, VALUE), ...] and is read only with profile_get/3. The value types are:
- judgement: true, false or unsure;
- crisp: true or false;
- enumeration: one of the atoms listed for the key.

| # | key | type | source |
|---|-----|------|--------|
| 1 | breach_unlikely_to_result_in_risk (J1) | judgement | Art 33(1) |
| 2 | breach_likely_to_result_in_high_risk (J2) | judgement | Art 34(1) |
| 3 | delay_justified_by_reasons | judgement | Art 33(1) second sentence |
| 4 | party_role | enumeration: controller, processor | reading (9) |
| 5 | notification_made_without_undue_delay | judgement | Art 33(1) |
| 6 | notification_accompanied_by_reasons_for_delay | crisp | Art 33(1) second sentence |
| 7 | supervisory_authority_decision_on_communication (AUTHORITY) | enumeration: no_decision, required_communication, decided_point_a_condition_met, decided_point_b_condition_met, decided_point_c_condition_met | Art 34(4) |
| 8 | appropriate_protection_measures_applied_to_affected_data (A) | judgement | Art 34(3)(a) |
| 9 | subsequent_measures_ensure_high_risk_no_longer_likely (B) | judgement | Art 34(3)(b) |
| 10 | communication_would_involve_disproportionate_effort (C) | judgement | Art 34(3)(c) |
| 11 | notification_describes_nature_of_breach | crisp | Art 33(3)(a) |
| 12 | notification_gives_categories_and_approximate_numbers | crisp | Art 33(3)(a) |
| 13 | categories_and_approximate_numbers_possible | judgement | Art 33(3)(a) |
| 14 | notification_gives_contact_point | crisp | Art 33(3)(b) |
| 15 | notification_describes_likely_consequences | crisp | Art 33(3)(c) |
| 16 | notification_describes_measures_taken_or_proposed | crisp | Art 33(3)(d) |
| 17 | notification_describes_mitigation_measures | crisp | Art 33(3)(d) |
| 18 | mitigation_measures_appropriate | judgement | Art 33(3)(d) |
| 19 | information_not_possible_to_provide_at_the_same_time | judgement | Art 33(4) |
| 20 | communication_made_without_undue_delay | judgement | Art 34(1) |
| 21 | communication_describes_nature_in_clear_and_plain_language | judgement | Art 34(2) |
| 22 | communication_gives_contact_point | crisp | Art 34(2) |
| 23 | communication_describes_likely_consequences | crisp | Art 34(2) |
| 24 | communication_describes_measures_taken_or_proposed | crisp | Art 34(2) |
| 25 | communication_describes_mitigation_measures | crisp | Art 34(2) |

**Argument names.** These are not profile keys. They name the arguments in wrong_type(...) and, for hours_elapsed only, in pairs.
- `awareness_date`: a ground date(Year, Month, Day) of integers, a real Gregorian day in the years 1 to 9999. 29, 30 and 31 December 9999 are wrong_type.
- `awareness_hour`: an integer from 0 to 23, the UTC clock hour.
- `hours_elapsed`: a non-negative integer, the hours of the period begun at the notification, a partial hour rounded UP.

The problem `wrong_type(profile)` names the whole PROFILE argument when it is not an attribute list.

## Citation keys

These are cite(KEY) terms of the canonical lexicon scheme, held in citations.clausal as citation_vocabulary.

**Keys used in answers:**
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

**Vocabulary and provenance only.** These are never in a scored answer. Each is included ONLY if it exists in _lexicon/citations.yaml, and none is ever invented:
- `eu_reg_2016_679_art_33_3_b`
- `eu_reg_2016_679_art_33_3_c`
- `eu_reg_1971_1182_art_3_1`
- `eu_reg_1971_1182_art_3_2_a`
- `eu_reg_1971_1182_art_3_3`
- `eu_reg_1971_1182_art_3_4`

Each row has the form `citation(KEY, Instrument, PinnedUnit)`. For example: `citation(eu_reg_2016_679_art_33_1, regulation_eu_2016_679, '02016R0679-20160504#parag_033.001')`.

## Public predicates

Each line gives the signature, what the predicate does, and its citations.

- `notification_obligation(Profile, Obligation)`: the party's duties as ONE list in article order, a single solution, never []; or one status (THE LIMBS: NOTIFICATION_OBLIGATION). Cites Art 33(1), 33(2), 33(5), 34(1), 34(3)(a)-(c) and 34(4).
- `breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations)`: scores the controller's Art 33(1) notification. CITES is [cite(eu_reg_2016_679_art_33_1)] for a final VERDICT and [] otherwise. Cites Art 33(1).
- `authority_notification_deadline(AwarenessDate, Deadline, Hours)`: Hours is always 72. Deadline is AWARE plus 3 calendar days, or input_problems([wrong_type(awareness_date)]). Cites Art 33(1) and Regulation No 1182/71 Art 3(1), 3(2)(a), 3(3) and 3(4).
- `authority_notification_period_end(AwarenessDate, AwarenessHour, PeriodEnd)`: PeriodEnd is period_end(date(Y, M, D), AwarenessHour + 1), or input_problems(PROBLEMS) with wrong_type(awareness_date) and then wrong_type(awareness_hour), for each argument at fault. Cites Art 33(1) and Regulation No 1182/71 Art 3.
- `authority_notification_content_check(Profile, Result)`: checks a notification against Art 33(3)(a)-(d) and Art 33(4). Cites Art 33(3) and 33(4).
- `data_subject_communication_check(Profile, Result)`: checks a communication against the Art 34(1) timing and the Art 34(2) content. Cites Art 34(1), 34(2) and 33(3)(d).
- `gdpr_arts33_34_breach_notification_input_problems(Profile, Problems)`: THE INPUT CHECK. Problems is [] when the profile is well-formed. Cites Art 33(1) and 34(1), through reading (8).
- `decide_breach_notification_verdict(Case, breach_notification_verdict_result(Verdict, Citations))`: the facade. Case is notification_case(Profile, HoursElapsed). It delegates to breach_notification_verdict/4. Cites Art 33(1).
- `breach_notification_verdict_status(Case, Verdict)`: the Verdict alone, from the same route. Cites Art 33(1).
- `breach_notification_verdict_checklist(Case, Checklist)`: an explanatory list of item(RequirementId, Status, cite(KEY)) for the requirements the route read, built with eval_requirements/4. It is [] on input problems. Cites Art 33(1).
- `gdpr_arts33_34_breach_notification_what_if(Case, Key, Value, Result)`: replaces every occurrence of Key with ONE attribute(Key, Value) using profile_set/3 (after first removing duplicates of Key). It then re-decides, Result being breach_notification_verdict_result(Verdict, Citations). Cites Art 33(1).
- `gdpr_arts33_34_breach_notification_fixture(Name, Query, Expected)` and `gdpr_arts33_34_breach_notification_fixture_names(Names)`: named profiles with their expected answers, used by the regression and what-if tests.

## Module layout (unchanged)

The layout is kernel -> citations -> parameters -> breach_notification_verdict -> queries -> fixtures -> package facade. File names and module names are kept.

### kernel.clausal (the shared floor; generic, with no statutory figure)

- `key_reading(Profile, Key, Reading)`: Reading is absent (from profile_lacks/2) or present(Value) (from profile_has/2 then profile_get/3). There is exactly one solution, because the input check has already run.
- `contract_input_problems(Contract, Profile, Problems)`: a generic engine that takes the typed contract as an argument. The kernel must not import parameters.
  - not_attribute_list/1 and attribute_list/1 are mutually exclusive. Not an attribute list means: a variable, a partial list, an unbound element, an element that is not attribute/2, or a KEY that is a compound holding a variable.
  - The per-key results are, in this order: duplicate_key(KEY), else wrong_type(KEY).
  - unknown_key(KEY) is given by first occurrence, compared with == through identical_member/2 and not_identical_member/2.
  - contradictory_inputs(KEYS) is given only when both keys occur once and are well-typed.
- `real_calendar_day(Date)` and `not_real_calendar_day(Date)`: mutually exclusive. A real day has integer Y from 1 to 9999, integer M from 1 to 12, and integer D from 1 to the last day from month_last_day/3.
- `calendar_days_after(Date, Days, Later)`: date/4 object, then timedelta(Days, 0, Delta), then date_add/3, then back to date(Y, M, D) integers. It is called only with bound inputs (FORWARD-ONLY).
- `integer_in_range(Value, Low, High)` and `not_integer_in_range(Value, Low, High)`: mutually exclusive, false for a float, a variable or a non-number.
- `context_elsewhere(Pairs, Clause, Citations, Context)`: gives [inputs_relied_on(Pairs), provenance(Clause, Citations)].
- `timing_context(HoursElapsed, Pairs, Context)`: gives [inputs_relied_on([hours_elapsed-HoursElapsed | Pairs])] and NEVER carries provenance.

### citations.clausal

The citation_vocabulary rows of the Citation keys section, one per key.

### parameters.clausal (the typed input contract; no statutory figure)

- `contract_key(Position, Key, Type)` for the 25 keys. Type is judgement, crisp or enumeration(Atoms).
- `argument_contract(Name, Type)` for awareness_date (calendar_day), awareness_hour (integer from 0 to 23) and hours_elapsed (non-negative integer).
- `contradictory_combination(Order, [KeyOne-ValueOne, KeyTwo-ValueTwo])`, where Order 1 is [breach_unlikely_to_result_in_risk-true, breach_likely_to_result_in_high_risk-true] and Order 2 is [delay_justified_by_reasons-true, notification_accompanied_by_reasons_for_delay-false].
- `root_exports_order(Keys)`.

### queries.clausal

Exports the seven contract queries and delegates each to the slice.

### fixtures.clausal

The named cases. These are listed in the slice section.

### Package facade

Re-exports the public surface and the result constructors.

## Determination slice: breach_notification_verdict.clausal

This one self-contained slice owns the whole Articles 33 and 34 determination: the period, the verdict, the obligation list and the two content checks. It imports kernel, citations and parameters only. It SHARES nothing with another slice. Its only shared needs are the generic kernel helpers listed above.

### Value facts owned here

- `:- constant_value(authority_notification_period_hours, 72).` (Art 33(1))
- `:- constant_value(authority_notification_period_calendar_days, 3).` (PERIODS: 72 hours from the end of the hour of awareness)
- `:- constant_value(end_hour_offset_hours, 1).` (Regulation No 1182/71 Art 3(1) and 3(2)(a): the hour of awareness is not counted)
- `:- constant_value(awareness_hour_lowest, 0).` and `:- constant_value(awareness_hour_highest, 23).`
- `:- constant_value(earliest_representable_year, 1).` and `:- constant_value(latest_representable_year, 9999).` (THE DATE RANGE)

Two checks apply to these values:
- A unit test asserts that `#authority_notification_period_hours =:= #authority_notification_period_calendar_days * 24`.
- No day-of-week or public-holiday fact exists (Art 3(3) and 3(4)).

### Deadline and period end

**authority_notification_deadline/3:**
- With `real_calendar_day(Aware)` and Aware not in 29-31 December 9999: Deadline is calendar_days_after(Aware, 3), and Hours is 72.
- Otherwise: input_problems([wrong_type(awareness_date)]), and Hours is 72.

**authority_notification_period_end/3:**
- PROBLEMS is wrong_type(awareness_date) if the date is at fault, then wrong_type(awareness_hour) if the hour is not an integer from 0 to 23.
- A non-empty PROBLEMS gives input_problems(PROBLEMS).
- Otherwise the answer is period_end(Deadline, Hour + 1).

**Boundary tests:**

| AWARE | AWARENESS_HOUR | PERIOD_END |
|-------|----------------|------------|
| 2025-10-31 | 10 | period_end(date(2025,11,3), 11) |
| 2032-02-26 | 10 | period_end(date(2032,2,29), 11) |
| 2032-02-27 | 10 | period_end(date(2032,3,1), 11) |
| 2025-12-30 | 23 | period_end(date(2026,1,2), 24) |
| 9999-12-28 | any valid hour | an answer |
| 9999-12-29 | any | wrong_type(awareness_date) |

Further boundary cases:
- 2023-02-29 is wrong_type(awareness_date).
- An AWARENESS_HOUR of 24, -1 or 10.0 is wrong_type(awareness_hour).

### breach_notification_verdict/4 — the limbs

The limbs are one clause per disjoint route, with the ground VERDICT and CITES in the head. The steps are:

- **Step 0.** The profile problems, then wrong_type(hours_elapsed) for a HoursElapsed that is not a non-negative integer. A non-empty list gives input_problems(P) and CITES [].
- **Step 1.** J1 absent gives indeterminate([breach_unlikely_to_result_in_risk]) and CITES [].
- **Step 2.** J1 true gives ineligible, with CITES [cite(eu_reg_2016_679_art_33_1)], whatever HoursElapsed is.
- **Step 3.** J1 false or unsure, and HoursElapsed =< 72:
  - notification_made_without_undue_delay (call it U) absent gives indeterminate([notification_made_without_undue_delay]);
  - else J1 unsure gives needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(eu_reg_2016_679_art_33_1)), CONTEXT ELSEWHERE with PAIRS [breach_unlikely_to_result_in_risk-unsure]);
  - else (J1 false):
    - U unsure gives needs_legal_review(open_textured(notification_made_without_undue_delay, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed-H, breach_unlikely_to_result_in_risk-false, notification_made_without_undue_delay-unsure])]);
    - U true gives eligible;
    - U false gives notification_requirement_not_met(without_undue_delay).
- **Step 4.** J1 false or unsure, and HoursElapsed > 72:
  - notification_accompanied_by_reasons_for_delay (call it R) absent gives indeterminate([notification_accompanied_by_reasons_for_delay]);
  - R false gives the J1 referral if J1 is unsure, else notification_requirement_not_met(reasons_for_delay);
  - R true reads delay_justified_by_reasons (call it DJ):
    - DJ absent gives indeterminate([delay_justified_by_reasons]);
    - else J1 unsure gives the J1 referral;
    - else DJ true gives eligible;
    - else DJ false or unsure gives needs_legal_review(open_textured(delay_justified_by_reasons, cite(eu_reg_2016_679_art_33_1)), [inputs_relied_on([hours_elapsed-H, breach_unlikely_to_result_in_risk-false, delay_justified_by_reasons-VALUE])]).
- **Not read by this predicate:** J2, party_role, AUTHORITY, notification_made_without_undue_delay after 72 hours, and the Art 34 and content keys.

The verdict atoms are those of the Status atoms section.

**Checklist requirement ids.** The checklist (requirement/4, with RequirementId first) has three exclusive clauses per check: met, unmet(Reason) and unknown(Keys).
- `article_33_1_risk_threshold`, through check_tri_neg/4 on J1.
- `article_33_1_seventy_two_hours`: met when H =< 72.
- `article_33_1_without_undue_delay`, through check_tri/4.
- `article_33_1_reasons_for_delay`.
- `article_33_1_delay_justified`, through check_tri/4.

Each item is cite(eu_reg_2016_679_art_33_1). The checklist list holds only the ids the route read.

### notification_obligation/2 — the limbs

- **Step 0.** Input problems give input_problems(P).
- **Step 1.** party_role:
  - absent gives indeterminate([party_role]);
  - processor gives [notify_controller(cite(eu_reg_2016_679_art_33_2))];
  - controller goes on.
- **Step 2.** J1 absent gives indeterminate([breach_unlikely_to_result_in_risk]). AUTHORITY is read with an absent key giving no_decision, with Defaulted true. AUTHORITY is never named in MISSING_KEYS.
- **Step 3.** AUTHORITY is a decision, or no_decision with J1 true: J2 and the exemptions are not read. AUTHORITY no_decision with J1 false or unsure reads J2:
  - J2 absent gives indeterminate([breach_likely_to_result_in_high_risk]);
  - J2 false skips step 4;
  - J2 true or unsure goes to step 4.
- **Step 4.** The exemptions:
  - A true gives the TERM no_communication_required(cite(eu_reg_2016_679_art_34_3_a));
  - else B true gives no_communication_required(cite(eu_reg_2016_679_art_34_3_b));
  - else the first absent of A, B and C gives indeterminate([that key]);
  - else any unsure one leaves no TERM;
  - else C true gives public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_3_c));
  - else C false gives communicate_to_data_subject(cite(eu_reg_2016_679_art_34_1)).
- **Step 5.** The first unsure judgement read, in the order J1, J2, A, B, C (A, B and C only if step 4 read them and no true A or B decided), gives needs_legal_review(open_textured(KEY, CITATION), [inputs_relied_on(PAIRS)] optionally followed by provenance). The CITATION keys are art_33_1, art_34_1, art_34_3_a, art_34_3_b and art_34_3_c respectively. PAIRS holds the judgements read, up to and including the referring one, in root_exports order. When Defaulted is true, the pair supervisory_authority_decision_on_communication-no_decision is inserted after J1 and J2 and before A, B and C. This holds even when J1 is the referring judgement.
- **Step 6.** The final list, in this order:
  1. The Art 33(1) term: no_notification_required(cite(eu_reg_2016_679_art_33_1)) if J1 is true, or notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)) if J1 is false.
  2. document_breach(cite(eu_reg_2016_679_art_33_5)).
  3. The Art 34 term:
     - required_communication gives communicate_to_data_subject(cite(eu_reg_2016_679_art_34_4));
     - decided_point_a_condition_met or decided_point_b_condition_met gives no_communication_required(cite(eu_reg_2016_679_art_34_4));
     - decided_point_c_condition_met gives public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_4));
     - no_decision gives no_communication_required(cite(eu_reg_2016_679_art_34_1)) when J1 is true or J2 is false, and the step 4 TERM when J2 is true.
  4. If Defaulted is true, the last item inputs_relied_on([supervisory_authority_decision_on_communication-no_decision]).

### authority_notification_content_check/2 — the limbs

- **Step 0.** Input problems.
- **Step 1.** The keys needed, read independently of one another:
  - keys 11, 14, 15 and 16 always;
  - key 12 unless key 13 is present-false;
  - key 17 unless key 18 is present-false;
  - key 13 when key 12 is false;
  - key 18 when key 17 is false;
  - key 19 when an item is ALREADY INCLUDED, or at least two items COULD BE INCLUDED.
- **Step 2.** Key 19 absent, with exactly one item that could be included, and that item being the categories or mitigation item with its crisp key false and its judgement unsure: indeterminate([information_not_possible_to_provide_at_the_same_time]).
- **Step 3.** The first unsure of key 13 (cite(eu_reg_2016_679_art_33_3_a)) and key 18 (cite(eu_reg_2016_679_art_33_3_d)) refers.
- **Step 4.** ITEMS, in the item order. Empty ITEMS gives all_requirements_met.
- **Step 5.** Key 19:
  - unsure gives needs_legal_review(open_textured(information_not_possible_to_provide_at_the_same_time, cite(eu_reg_2016_679_art_33_4)), CONTEXT);
  - true gives information_to_follow_in_phases(ITEMS);
  - false gives requirements_not_met(ITEMS).

In PAIRS, keys 13, 18 and 19 are carried as read (DR3).

### data_subject_communication_check/2 — the limbs

- **Step 0.** Input problems.
- **Step 1.** The keys needed:
  - keys 20 to 24 always;
  - key 25 unless key 18 is present-false;
  - key 18 when key 25 is false.
  Every absent key is named, except that key 18 behind an absent key 25 is not named.
- **Step 2.** The first unsure judgement in root order refers: key 18 (cite(eu_reg_2016_679_art_33_3_d)), then key 20 (cite(eu_reg_2016_679_art_34_1)), then key 21 (cite(eu_reg_2016_679_art_34_2)).
- **Step 3.** ITEMS, in the item order. Empty ITEMS gives all_requirements_met; otherwise requirements_not_met(ITEMS).

Neither content check reads J1, J2, party_role or AUTHORITY.

### Fixtures (fixtures.clausal)

- **controller_high_risk_point_c:** J1 false, J2 true, AUTHORITY no_decision, A false, B false, C true. Expected list: [notify_supervisory_authority(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), public_communication_or_similar_measure(cite(eu_reg_2016_679_art_34_3_c))].
- **controller_unlikely_defaulted:** J1 true, AUTHORITY absent. Expected list: [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5)), no_communication_required(cite(eu_reg_2016_679_art_34_1)), inputs_relied_on([supervisory_authority_decision_on_communication-no_decision])].
- **processor:** expected [notify_controller(cite(eu_reg_2016_679_art_33_2))].
- **authority_required:** J1 false, AUTHORITY required_communication.
- **Verdict at the timing boundary:** H 72 and 73.
- **Late with no reasons, late justified, late unjustified.**
- **Contradictory pairs:** each of the two pairs of reading (8).
- **Unbound variable as a key.**
- **Content check, phases true:** information_to_follow_in_phases([contact_point]).
- **Communication missing the contact point.**

## Tests (seven modes, v2 manifest)

1. **Unit, per rule:** each limb step in its own test.
2. **Boundary:** H 0, 72 and 73; hours 0, 23 and 24; month end, leap day and year end; 9999-12-28 and 9999-12-29; a negative or float hours_elapsed.
4. **Input check:**
   - duplicate keys never giving wrong_type;
   - wrong_type;
   - unknown keys: an atom, a number, a string, a compound, two distinct variables, the same variable twice;
   - a compound key holding a variable, a partial list and a variable profile, each giving [wrong_type(profile)];
   - the contradictory pairs;
   - argument problems coming after profile problems.
5. **Counting and determinism:** findall over each query gives length 1, through prop_determinism/3 and prop_totality/3 over the fixture generators.
6. **Citation completeness:** every cite(KEY) in every answer is in citation_vocabulary (prop_citation_complete/3, bad_citation/1), and CITES is final-only.
7. **Regression, what-if and consistency:** fixtures with their expected answers; what_if on J1 and on hours; checklist and verdict consistency through prop_consistency/4.

Every fail-test is paired with a positive test over the same case.

## Planned reuse (manifest uses:)

- **formalize_lib:** profile_get/3, profile_has/2, profile_lacks/2, profile_set/3, check_tri/4, check_tri_neg/4, eval_requirements/4, not_member/2, item/3, unmet/1, unknown/1, attribute/2. The vocabulary atom met needs no import.
- **kit/deadline_lib:** month_last_day/3, for calendar-day validity. next_day/2 is the fallback only (DR1).
  - deadline/4 and add_business_days/3 are NOT used. They model a period in days, which would read the unread second subparagraph of Art 3(1), and this period is never extended for working days.
- **library(datetime):** timedelta/3 and date_add/3, through date/4 objects. date/3 is never given to the library.
- **validate_props:** run_props/1, prop_totality/3, prop_determinism/3, prop_consistency/4, prop_citation_complete/3, prop_boundary_coverage/2, prop_missing_key_coverage/3, bad_citation/1.
- **Not used, and why:**
  - compliance_lib and rolling_window: no modality lattice, plan or look-back window is needed.
  - query_combinators what_if/5: profile_set/3 over the attribute list is used instead. P2 adopts what_if/5 if it accepts attribute lists.
  - currency_vocab, vat_category and country: no money, VAT or Member State key.
- **Local and proposed for the kit** (NOTES, note on recurring modules): the hours-resolution period, and the attribute-list input-check engine with identity-compared unknown keys.
