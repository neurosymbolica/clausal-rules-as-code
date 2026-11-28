# SIGNATURE — uk/uk_gdpr_arts_33_34_breach_notification

Predicate prefix: `uk_gdpr_arts_33_34_breach_notification_`.

Layout: kernel -> citations -> parameters -> breach_notification_verdict -> queries -> fixtures -> package facade.

The layout is not restructured: file names, module names and the package layout stay as scaffolded.

Every query yields exactly ONE solution. Routes are disjoint clause heads with ground outputs folded into the head (C17). There is no `!`, `->` or `*->`. The input check runs first and guards every other route with `PROBLEMS = []`. Because duplicates are refused there, `profile_get/3` is never asked about a repeated key.

## Status atoms (replacing the scaffold placeholders)

The placeholder `{ required, permitted, not_applicable }` is replaced as follows.

- **VERDICT** of `breach_notification_verdict/4`. Final verdicts:
  - `eligible`
  - `ineligible`
  - `notification_requirement_not_met(without_undue_delay)`
  - `notification_requirement_not_met(reasons_for_delay)`
- **VERDICT statuses** (not final):
  - `indeterminate([KEY])`
  - `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), CONTEXT)`
  - `input_problems(PROBLEMS)`
- **OBLIGATION** of `notification_obligation/2`. It is one of:
  - a list of duty terms built from the seven constructors of arity 1, each with argument `cite(KEY)`:
    - `no_notification_required`
    - `notify_supervisory_authority`
    - `notify_controller`
    - `document_breach`
    - `communicate_to_data_subject`
    - `no_communication_required`
    - `public_communication_or_similar_measure`
  - for a DEFAULTED answer, that list followed by `inputs_relied_on([supervisory_authority_decision_on_communication-no_decision])`
  - a status alone: `indeterminate/1`, `needs_legal_review/2` or `input_problems/1`
- **RESULT** of the content checks. It is one of:
  - `all_requirements_met`
  - `requirements_not_met(ITEMS)`
  - `information_to_follow_in_phases(ITEMS)` (notification check only)
  - a status
- **Notification ITEMS**, in this order:
  - `nature_of_breach`
  - `categories_and_approximate_numbers`
  - `contact_point`
  - `likely_consequences`
  - `measures_taken_or_proposed`
  - `mitigation_measures`
- **Communication ITEMS**, in this order:
  - `without_undue_delay`
  - `nature_of_breach_in_clear_and_plain_language`
  - `contact_point`
  - `likely_consequences`
  - `measures_taken_or_proposed`
  - `mitigation_measures`
- **PROBLEMS items**:
  - `duplicate_key(KEY)`
  - `wrong_type(KEY)`, including `wrong_type(profile)` and `wrong_type(hours_elapsed)`
  - `unknown_key(KEY)`
  - `contradictory_inputs([KEY_ONE, KEY_TWO])`
- **verdict_vocabulary** (never `true` or `false`):
  - `eligible`
  - `ineligible`
  - `all_requirements_met`
  - `without_undue_delay`
  - `reasons_for_delay`
  - all the item atoms above
  - `no_decision`, `required_communication`, `decided_point_a_condition_met`, `decided_point_b_condition_met`, `decided_point_c_condition_met`
  - `controller`, `processor`
  - `unsure`

## Profile keys (input_contract, root_exports order)

PROFILE is `[attribute(KEY, VALUE), ...]`. It is read only with `profile_get/3` (presence first, then value). Every key is optional. Types: J is a judgement (`true`, `false` or `unsure`), C is crisp (`true` or `false`), and E is an enumeration.

| # | key | type | source |
|---|---|---|---|
| 1 | breach_unlikely_to_result_in_risk | J | Art 33(1) |
| 2 | breach_likely_to_result_in_high_risk | J | Art 34(1) |
| 3 | delay_justified_by_reasons | J | Art 33(1) 2nd sentence |
| 4 | party_role | E: controller, processor | Art 33(1)/(2) |
| 5 | notification_made_without_undue_delay | J | Art 33(1) |
| 6 | notification_accompanied_by_reasons_for_delay | C | Art 33(1) 2nd sentence |
| 7 | supervisory_authority_decision_on_communication | E: no_decision, required_communication, decided_point_a_condition_met, decided_point_b_condition_met, decided_point_c_condition_met | Art 34(4) |
| 8 | appropriate_protection_measures_applied_to_affected_data | J | Art 34(3)(a) |
| 9 | subsequent_measures_ensure_high_risk_no_longer_likely | J | Art 34(3)(b) |
| 10 | communication_would_involve_disproportionate_effort | J | Art 34(3)(c) |
| 11 | notification_describes_nature_of_breach | C | Art 33(3)(a) |
| 12 | notification_gives_categories_and_approximate_numbers | C | Art 33(3)(a) |
| 13 | categories_and_approximate_numbers_possible | J | Art 33(3)(a) 'where possible' |
| 14 | notification_gives_contact_point | C | Art 33(3)(b) |
| 15 | notification_describes_likely_consequences | C | Art 33(3)(c) |
| 16 | notification_describes_measures_taken_or_proposed | C | Art 33(3)(d) |
| 17 | notification_describes_mitigation_measures | C | Art 33(3)(d) |
| 18 | mitigation_measures_appropriate | J | Art 33(3)(d) 'where appropriate' |
| 19 | information_not_possible_to_provide_at_the_same_time | J | Art 33(4) |
| 20 | communication_made_without_undue_delay | J | Art 34(1) |
| 21 | communication_describes_nature_in_clear_and_plain_language | J | Art 34(2) |
| 22 | communication_gives_contact_point | C | Art 34(2) + 33(3)(b) |
| 23 | communication_describes_likely_consequences | C | Art 34(2) + 33(3)(c) |
| 24 | communication_describes_measures_taken_or_proposed | C | Art 34(2) + 33(3)(d) |
| 25 | communication_describes_mitigation_measures | C | Art 34(2) + 33(3)(d) |

Argument (not a profile key): `HOURS_ELAPSED` is a non-negative integer, the whole hours from awareness to notification with partial hours rounded UP. It is named `hours_elapsed` in `wrong_type(hours_elapsed)` and in the TIMING CONTEXT pair. There are no dates and no money in this domain, so no unit-suffixed numeric keys exist. The hour count is an argument, not a key.

contradictory_combinations:
- `[breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk]` (both true)
- `[delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay]` (true, false)

## Citation keys (citation_vocabulary, `cite(KEY)`)

Rule-bearing keys:
- `uk_gdpr_art_33_1`
- `uk_gdpr_art_33_2`
- `uk_gdpr_art_33_3`
- `uk_gdpr_art_33_3_a`
- `uk_gdpr_art_33_3_b`
- `uk_gdpr_art_33_3_c`
- `uk_gdpr_art_33_3_d`
- `uk_gdpr_art_33_4`
- `uk_gdpr_art_33_5`
- `uk_gdpr_art_34_1`
- `uk_gdpr_art_34_2`
- `uk_gdpr_art_34_3`
- `uk_gdpr_art_34_3_a`
- `uk_gdpr_art_34_3_b`
- `uk_gdpr_art_34_3_c`
- `uk_gdpr_art_34_4`

Definition (recorded, not emitted by any rule): `uk_gdpr_art_4_1_a2a`.

Each key maps in `citations.clausal` to its pinned unit, for example `uk_gdpr_art_33_1` -> `uk-eur-2016-679-revised-2026-09-30#article-33-1`. The deferred S.I. 2026/386 and S.I. 2026/1015 units have no citation key; they are listed in the manifest deferred set only. No shortened citation atom is ever invented.

## Public predicates

### Scored queries (queries.clausal; logic in the slice)

- `breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations)`
  - Scores the controller's Art 33(1) notification through limbs V0 to V4.
  - `Citations` is `[cite(uk_gdpr_art_33_1)]` for a final verdict and `[]` otherwise.
  - Citation: `uk_gdpr_art_33_1`. Query types #2 and #15.
- `notification_obligation(Profile, Obligation)`
  - Gives the duty list, or a status, through limbs O0 to O6.
  - Citations: `uk_gdpr_art_33_1`, `uk_gdpr_art_33_2`, `uk_gdpr_art_33_5`, `uk_gdpr_art_34_1`, `uk_gdpr_art_34_3`, `uk_gdpr_art_34_3_c`, `uk_gdpr_art_34_4`. Query type #14.
- `authority_notification_content_check(Profile, Result)`
  - Checks the notification through steps N0 to N5.
  - Citations: `uk_gdpr_art_33_3_a` to `uk_gdpr_art_33_3_d`, `uk_gdpr_art_33_4`.
- `data_subject_communication_check(Profile, Result)`
  - Checks the communication through steps S0 to S3.
  - Citations: `uk_gdpr_art_34_1`, `uk_gdpr_art_34_2`, `uk_gdpr_art_33_3_d`.
- `uk_gdpr_arts_33_34_breach_notification_input_problems(Profile, Problems)`
  - Runs the typed input check. It never fails and gives one solution.
  - Citation: input_contract.

### Package facade (scaffold names kept)

- `decide_breach_notification_verdict(Case, breach_notification_verdict(Verdict, Citations))`
  - `Case` is `case(Profile, HoursElapsed)`. Delegates to `breach_notification_verdict/4`.
  - Citation: `uk_gdpr_art_33_1`.
- `breach_notification_verdict_status(Case, Verdict)`: the verdict alone. Citation: `uk_gdpr_art_33_1`.
- `breach_notification_verdict_checklist(Case, Checklist)`
  - A cited checklist of `item(RequirementId, Status, cite(KEY))`, built with `eval_requirements/4` over `requirement/4`.
  - Requirement ids: `risk_exception_not_applicable`, `within_seventy_two_hours`, `without_undue_delay`, `reasons_for_delay_given`, `delay_justified`.
  - Explanatory only; it does not change the verdict.
  - Citation: `uk_gdpr_art_33_1`.
- `uk_gdpr_arts_33_34_breach_notification_what_if(Case, Key, Value, Verdict)`
  - Overrides one profile key with `profile_set/3` (or `hours_elapsed` replaces the argument) and returns the new verdict.
  - Citation: `uk_gdpr_art_33_1`.
- Fixtures (fixtures.clausal):
  - `uk_gdpr_arts_33_34_breach_notification_fixture(Name, Profile, HoursElapsed)`
  - Named cases include: in time, at the 72-hour boundary, 73 hours with justified reasons, 73 hours without reasons, risk unlikely, processor, defaulted Commission decision, required_communication, encryption (point a), disproportionate effort (point c), both contradictory pairs, and content gaps with phases.

## Planned reuse (manifest `uses:`)

- **formalize_lib**:
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3` (what-if)
  - `memberd/2`, `not_member/2`
  - `eval_requirements/4`, `item/3`, `attribute/2` (checklist facade)
  - `unmet/1`, `unknown/1`, and the vocabulary atom `met`
  - `check_tri/4` is not used for the scored limbs. Their step order (absent key before unsure, defaulted key, root_exports naming) is order-specific and is written as disjoint clause routes. No clone of `check_tri` or `ratio_bps` is hand-rolled.
- **validate_props** (tests): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_boundary_coverage/2` (72 and 73), `prop_missing_key_coverage/3`, `prop_citation_complete/3`.
- **Not used, with reasons**:
  - `kit/deadline_lib` and `library(datetime)`: the domain computes no date, and the period is hours, not days. This is noted as a kit gap in NOTES.md.
  - `kit/compliance_lib`: the obligation output is a fixed article-ordered list, not a modality lattice.
  - `kit/query_combinators`: `profile_set/3` suffices for what-if.

## Slice: breach_notification_verdict.clausal

This is the only determination slice. It is self-contained and owns every rule of Arts 33 and 34 formalised here: the verdict, the obligation and both content checks. They share one legal concept, the handling of a personal data breach, and one set of tri-state reading helpers.

### Statutory value facts (owned here, not in a shared constants file)

- `:- constant_value(notification_period_hours, 72).` This is Art 33(1) 'not later than 72 hours'. It is read as `#notification_period_hours`.
- In time: `HoursElapsed =< #notification_period_hours`. Late: `HoursElapsed > #notification_period_hours`, which is 73 or more.
- `parameters.clausal` keeps its scaffold role and declares no figure of this slice.

### Rules and requirements

**breach_notification_verdict/4.** J2, `party_role`, the Commission decision and the Art 34 keys are not read.

- **V0**: problems are non-empty, so the verdict is `input_problems(Problems)` and the citations are `[]`.
- **V1**: J1 is absent, so the verdict is `indeterminate([breach_unlikely_to_result_in_risk])` and the citations are `[]`.
- **V2**: J1 is true, so the verdict is `ineligible` whatever the hours, with citations `[cite(uk_gdpr_art_33_1)]`.
- **V3**: J1 is false or unsure and the hours are `=< 72`.
  - `notification_made_without_undue_delay` absent: `indeterminate([notification_made_without_undue_delay])`.
  - Otherwise, J1 unsure: `needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(uk_gdpr_art_33_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk-unsure])])`.
  - Otherwise J1 is false, and `notification_made_without_undue_delay` decides:
    - unsure: refers on that key with the TIMING CONTEXT `[inputs_relied_on([hours_elapsed-H, breach_unlikely_to_result_in_risk-false, notification_made_without_undue_delay-unsure])]`
    - true: `eligible`
    - false: `notification_requirement_not_met(without_undue_delay)`
- **V4**: J1 is false or unsure and the hours are `> 72`.
  - `notification_accompanied_by_reasons_for_delay` absent: `indeterminate([notification_accompanied_by_reasons_for_delay])`.
  - `notification_accompanied_by_reasons_for_delay` false:
    - J1 unsure: refers on J1.
    - J1 false: `notification_requirement_not_met(reasons_for_delay)`.
  - `notification_accompanied_by_reasons_for_delay` true:
    - `delay_justified_by_reasons` absent: `indeterminate([delay_justified_by_reasons])`.
    - J1 unsure: refers on J1.
    - J1 false, `delay_justified_by_reasons` true: `eligible`.
    - J1 false, `delay_justified_by_reasons` false or unsure: refers on `delay_justified_by_reasons` with the TIMING CONTEXT `[inputs_relied_on([hours_elapsed-H, breach_unlikely_to_result_in_risk-false, delay_justified_by_reasons-V])]`.
- The TIMING CONTEXT never carries provenance.

**notification_obligation/2.**

- **O0**: problems give `input_problems(Problems)`.
- **O1**:
  - `party_role` absent: `indeterminate([party_role])`.
  - processor: `[notify_controller(cite(uk_gdpr_art_33_2))]`.
- **O2**: for a controller:
  - J1 absent: `indeterminate([breach_unlikely_to_result_in_risk])`.
  - The Commission decision absent: read as `no_decision`, and the answer is DEFAULTED.
- **O3**: the decision is `no_decision` and J1 is false or unsure:
  - J2 absent: `indeterminate([breach_likely_to_result_in_high_risk])`.
  - J2 false: skip O4.
  - J2 true or unsure: go to O4.
- **O4**:
  - A true or B true: the term is `no_communication_required(cite(uk_gdpr_art_34_3))`.
  - Otherwise, the first absent of A, B, C gives `indeterminate([KEY])`.
  - Otherwise, any of A, B, C unsure: no term, so the answer refers in O5.
  - Otherwise, C true: the term is `public_communication_or_similar_measure(cite(uk_gdpr_art_34_3_c))`.
  - Otherwise, C false: the term is `communicate_to_data_subject(cite(uk_gdpr_art_34_1))`.
- **O5**: the answer refers on the first unsure judgement read, in the order J1, J2, A, B, C.
  - The citation is `uk_gdpr_art_33_1`, `uk_gdpr_art_34_1`, `uk_gdpr_art_34_3_a`, `uk_gdpr_art_34_3_b` or `uk_gdpr_art_34_3_c` respectively.
  - The CONTEXT is `[inputs_relied_on(PAIRS)]`, optionally followed by `provenance(Clause, Citations)`.
  - PAIRS carries the default pair after the J1/J2 pairs when DEFAULTED.
- **O6**: the final list is built in this order:
  - The Art 33(1) term: `no_notification_required` if J1 is true, or `notify_supervisory_authority` if J1 is false (`cite(uk_gdpr_art_33_1)`).
  - `document_breach(cite(uk_gdpr_art_33_5))`.
  - The Art 34 term, decided by the Commission decision:
    - `required_communication`: `communicate_to_data_subject(cite(uk_gdpr_art_34_4))`.
    - `decided_point_a_condition_met` or `decided_point_b_condition_met`: `no_communication_required(cite(uk_gdpr_art_34_4))`.
    - `decided_point_c_condition_met`: `public_communication_or_similar_measure(cite(uk_gdpr_art_34_4))`.
    - `no_decision` with J1 true or J2 false: `no_communication_required(cite(uk_gdpr_art_34_1))`.
    - `no_decision` with J2 true: the O4 term.
  - When DEFAULTED, `inputs_relied_on([supervisory_authority_decision_on_communication-no_decision])`.

**authority_notification_content_check/2.**

- **N0**: problems.
- **N1**: the first absent needed key in root_exports order is named. 'Could be included' and 'already included' are as stated in THE CONTENT CHECKS. The phases key is needed when an item is already included or at least two items could be included.
- **N2**: the phases key is named when it is absent and the single possible item waits on an unsure judgement.
- **N3**: the answer refers on the first unsure of `categories_and_approximate_numbers_possible` (`uk_gdpr_art_33_3_a`) and `mitigation_measures_appropriate` (`uk_gdpr_art_33_3_d`).
- **N4**: ITEMS are collected in their fixed order. No items gives `all_requirements_met`.
- **N5**: with ITEMS non-empty, `information_not_possible_to_provide_at_the_same_time` decides:
  - unsure: refers (`uk_gdpr_art_33_4`)
  - true: `information_to_follow_in_phases(ITEMS)`
  - false: `requirements_not_met(ITEMS)`

**data_subject_communication_check/2.**

- **S0**: problems.
- **S1**: the first absent needed key is named. `mitigation_measures_appropriate` is needed only when `communication_describes_mitigation_measures` is false. `communication_describes_mitigation_measures` is not needed when `mitigation_measures_appropriate` is present and false.
- **S2**: the answer refers on the first unsure judgement in root_exports order:
  - `mitigation_measures_appropriate` (`uk_gdpr_art_33_3_d`)
  - `communication_made_without_undue_delay` (`uk_gdpr_art_34_1`)
  - `communication_describes_nature_in_clear_and_plain_language` (`uk_gdpr_art_34_2`)
- **S3**: ITEMS are collected. No items gives `all_requirements_met`; otherwise `requirements_not_met(ITEMS)`.

**PAIRS (one helper, `relied_on_pairs/3`).**

- PAIRS holds the Key-Value pairs of the judgement keys the answer read, in root_exports order, up to and including the one that refers.
- Crisp and enumeration keys never enter PAIRS. The only exception is the default pair of reading 7.

**Referral rows (each row's inputs, as a union).**

| referring key | cite | inputs |
|---|---|---|
| J1 | uk_gdpr_art_33_1 | J1, supervisory_authority_decision_on_communication |
| J2 | uk_gdpr_art_34_1 | J1, J2, supervisory_authority_decision_on_communication |
| A | uk_gdpr_art_34_3_a | J1, J2, supervisory_authority_decision_on_communication, A |
| B | uk_gdpr_art_34_3_b | J1, J2, supervisory_authority_decision_on_communication, A, B |
| C | uk_gdpr_art_34_3_c | J1, J2, supervisory_authority_decision_on_communication, A, B, C |
| notification_made_without_undue_delay | uk_gdpr_art_33_1 | hours_elapsed, J1, notification_made_without_undue_delay |
| delay_justified_by_reasons | uk_gdpr_art_33_1 | hours_elapsed, J1, delay_justified_by_reasons |
| categories_and_approximate_numbers_possible | uk_gdpr_art_33_3_a | categories_and_approximate_numbers_possible |
| mitigation_measures_appropriate | uk_gdpr_art_33_3_d | categories_and_approximate_numbers_possible, mitigation_measures_appropriate |
| information_not_possible_to_provide_at_the_same_time | uk_gdpr_art_33_4 | categories_and_approximate_numbers_possible, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time |
| communication_made_without_undue_delay | uk_gdpr_art_34_1 | mitigation_measures_appropriate, communication_made_without_undue_delay |
| communication_describes_nature_in_clear_and_plain_language | uk_gdpr_art_34_2 | mitigation_measures_appropriate, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language |

### Verdict atoms of this slice

All status atoms listed above. The slice produces every answer of the four scored queries.

### Shared with kernel.clausal (and only this)

The input check is used both by this slice (steps V0, O0, N0 and S0) and by `queries.clausal`, which exports it as a query.

- `input_contract_key(Key, Type)`: 25 facts in root_exports order. Type is `judgement`, `crisp`, or `enumeration(Atoms)`.
- `uk_gdpr_arts_33_34_breach_notification_input_problems/2`, with the profile problems computed in this order:
  - `attribute_list/1`: the profile must be a proper, ground-structured list of `attribute/2`. Partial lists, unbound elements and compound keys holding variables give `[wrong_type(profile)]`.
  - Per contract key: `duplicate_key(KEY)` if it repeats, using `==` identity; else `wrong_type(KEY)`.
  - `unknown_key(KEY)` once per non-contract key, in first-occurrence order. KEY is compared by `==`, so unbound variables are kept as given.
  - The `contradictory_inputs` pairs, checked only when both keys occur once and are well-typed.
- `hours_elapsed_problems(HoursElapsed, Problems)`: `[wrong_type(hours_elapsed)]` unless the value is an integer `>= 0`. It is appended after the profile problems by the verdict query.

### Tests (per rule, tests/)

The tests cover:
- every limb route
- the 72 and 73 boundary
- each contradictory pair
- defaulted versus present `no_decision`
- a decision overriding J1 true
- the single-key `indeterminate`
- the PAIRS and TIMING CONTEXT shapes
- one solution per query, checked with `findall` and `length(Solutions, 1)`
- every negative test paired with a positive one
