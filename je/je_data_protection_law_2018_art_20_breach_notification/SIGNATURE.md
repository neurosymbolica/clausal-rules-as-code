# SIGNATURE — je/je_data_protection_law_2018_art_20_breach_notification

## Public query surface (summary)

### Contract queries

These are the order's called contract. Each yields exactly ONE solution.

- `breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations)`
- `notification_obligation(Profile, Obligation)`
- `authority_notification_content_check(Profile, Result)`
- `data_subject_communication_check(Profile, Result)`
- `je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems)`

### Facade

The scaffold facade names are kept. They wrap the verdict slice.

- `decide_breach_notification_verdict(Request, breach_notification_verdict(Verdict, Citations))`, where `Request` is `request(Profile, HoursElapsed)`.
- `breach_notification_verdict_status(Request, Verdict)`
- `breach_notification_verdict_checklist(Request, Checklist)`
- `je_data_protection_law_2018_art_20_breach_notification_what_if(Request, Key, Value, Verdict)`

### General properties

- Totality: every query yields exactly one solution for every input. A badly formed input gives `input_problems/1`. No query fails or throws.
- Determinism: the routes are disjoint clauses with the ground output in the head. There is no `!`, no `->` and no `*->`.
- Imported figures: none. The one statutory figure, 72 hours, is declared once in `breach_notification_verdict.clausal`.

## Verdict / result STATUS atoms

These replace the placeholder `{ required, permitted, not_applicable }`.

### Verdict (`breach_notification_verdict/4`)

- `eligible`
- `ineligible`
- `notification_requirement_not_met(in_writing | without_undue_delay | reasons_for_delay)`
- `indeterminate([Key])`
- `needs_legal_review(open_textured(Key, cite(CitationKey)), Context)`
- `input_problems(Problems)`

### Obligation duty terms (arity 1; argument `cite(Key)`)

- `no_notification_required`
- `notify_supervisory_authority`
- `notify_controller`
- `document_breach`
- `communicate_to_data_subject`
- `no_communication_required`
- `public_communication_or_similar_measure`

A non-final obligation is a status compound alone: `indeterminate/1`, `needs_legal_review/2` or `input_problems/1`.

### Content-check result

- `all_requirements_met`
- `requirements_not_met(Items)`
- `information_to_follow_in_phases(Items)` (notification only)
- or a status.

### Item atoms

- Notification, in this order: `nature_of_breach`, `categories_and_approximate_numbers`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`.
- Communication, in this order: `without_undue_delay`, `nature_of_breach_in_clear_and_plain_language`, `contact_point`, `likely_consequences`, `measures_taken_or_proposed`, `mitigation_measures`.

### Problem items

- `duplicate_key(Key)`
- `wrong_type(Key)`, where `Key` may also be `profile` or `hours_elapsed`
- `unknown_key(Key)`, with `Key` returned as given
- `contradictory_inputs([Key, Key])`

### Context constructors

- `inputs_relied_on(Pairs)`, where `Pairs` are `Key-Value` pairs
- `provenance(Clause, Citations)`: unscored, last item of CONTEXT only, never in TIMING CONTEXT

### Not vocabulary atoms

The atoms `true`, `false` and `unsure` are values, never verdict-vocabulary atoms. `true` and `false` are never listed in `verdict_vocabulary` or `root_exports`.

## Profile keys (root_exports / input_contract order, exactly twenty-six)

`Profile` is `[attribute(Key, Value), ...]`. It is read ONLY with `profile_get/3`. There are no numeric profile keys and no dates.

`HoursElapsed` is an argument, not a key. It is named `hours_elapsed` in problems and in the TIMING CONTEXT.

### Key types

- **Judgement**: `true`, `false` or `unsure`.
- **Crisp**: `true` or `false`.
- **Enumeration**: one of the listed atoms.

### The keys

| # | Key | Type | Source |
|---|-----|------|--------|
| 1 | `breach_unlikely_to_result_in_risk` (J1) | judgement | Art 20(1) |
| 2 | `breach_likely_to_result_in_high_risk` (J2) | judgement | Art 20(6) |
| 3 | `delay_justified_by_reasons` | judgement | Art 20(2) |
| 4 | `party_role` | enumeration: `controller`, `processor` | Art 20 / Art 22(1)(g) |
| 5 | `notification_made_without_undue_delay` | judgement | Art 20(1) |
| 6 | `notification_accompanied_by_reasons_for_delay` | crisp | Art 20(2) |
| 7 | `notification_made_in_writing` | crisp | Art 20(1) |
| 8 | `supervisory_authority_decision_on_communication` (AUTHORITY) | enumeration: `no_decision`, `required_communication`, `decided_point_a_condition_met`, `decided_point_b_condition_met`, `decided_point_c_condition_met` | Art 20(8) |
| 9 | `proportionate_protection_measures_applied_to_affected_data` (A) | judgement | Art 20(7)(a) |
| 10 | `subsequent_measures_ensure_high_risk_no_longer_likely` (B) | judgement | Art 20(7)(b) |
| 11 | `communication_would_involve_disproportionate_effort` (C) | judgement | Art 20(7)(c) |
| 12 | `notification_describes_nature_of_breach` | crisp | Art 20(3)(a) |
| 13 | `notification_gives_categories_and_approximate_numbers` | crisp | Art 20(3)(a) |
| 14 | `categories_and_approximate_numbers_possible` | judgement | Art 20(3)(a) |
| 15 | `notification_gives_contact_point` | crisp | Art 20(3)(b) |
| 16 | `notification_describes_likely_consequences` | crisp | Art 20(3)(c) |
| 17 | `notification_describes_measures_taken_or_proposed` | crisp | Art 20(3)(d) |
| 18 | `notification_describes_mitigation_measures` | crisp | Art 20(3)(d) |
| 19 | `mitigation_measures_appropriate` | judgement | Art 20(3)(d); read by both content checks |
| 20 | `information_not_possible_to_provide_at_the_same_time` | judgement | Art 20(4) |
| 21 | `communication_made_without_undue_delay` | judgement | Art 20(6)(a) |
| 22 | `communication_describes_nature_in_clear_and_plain_language` | judgement | Art 20(6)(b) |
| 23 | `communication_gives_contact_point` | crisp | Art 20(6)(c) with Art 20(3)(b) |
| 24 | `communication_describes_likely_consequences` | crisp | Art 20(6)(c) with Art 20(3)(c) |
| 25 | `communication_describes_measures_taken_or_proposed` | crisp | Art 20(6)(c) with Art 20(3)(d) |
| 26 | `communication_describes_mitigation_measures` | crisp | Art 20(6)(c) with Art 20(3)(d) |

### Contradictory combinations (`contradictory_combinations`)

1. `[breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk]`: both `true`.
2. `[delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay]`: `true` with `false`.

## Citation-key atoms (`citations.clausal`; canonical lexicon scheme; never shortened)

### Art 20

- `je_dp_law_2018_art_20_p_1`
- `je_dp_law_2018_art_20_p_2`
- `je_dp_law_2018_art_20_p_3`
- `je_dp_law_2018_art_20_p_3_a`
- `je_dp_law_2018_art_20_p_3_b`
- `je_dp_law_2018_art_20_p_3_c`
- `je_dp_law_2018_art_20_p_3_d`
- `je_dp_law_2018_art_20_p_4`
- `je_dp_law_2018_art_20_p_5`
- `je_dp_law_2018_art_20_p_6`
- `je_dp_law_2018_art_20_p_6_a`
- `je_dp_law_2018_art_20_p_6_b`
- `je_dp_law_2018_art_20_p_6_c`
- `je_dp_law_2018_art_20_p_7`
- `je_dp_law_2018_art_20_p_7_a`
- `je_dp_law_2018_art_20_p_7_b`
- `je_dp_law_2018_art_20_p_7_c`
- `je_dp_law_2018_art_20_p_8`

### Art 22

- `je_dp_law_2018_art_22_p_1`
- `je_dp_law_2018_art_22_p_1_g`

### Art 1(1) definitions

Pinned and recorded. The last three are deferred.

- `je_dp_law_2018_art_1_p_1_def_authority`
- `je_dp_law_2018_art_1_p_1_def_authority_law`
- `je_dp_law_2018_art_1_p_1_def_supervisory_authority`
- `je_dp_law_2018_art_1_p_1_def_personal_data_breach` (deferred)
- `je_dp_law_2018_art_1_p_1_def_controller` (deferred)
- `je_dp_law_2018_art_1_p_1_def_processor` (deferred)

Each citation carries its pinned unit id (`jersey-dpl-2018-art20#art20_p1` and so on) and its verbatim text in `citations.clausal`.

## Public predicates (one line each)

- `breach_notification_verdict(Profile, HoursElapsed, Verdict, Citations)`: scores the controller's Art 20(1) notification against "in writing", "without undue delay", "not later than 72 hours" and the Art 20(2) reasons for delay. Steps V0 to V5. Cites `je_dp_law_2018_art_20_p_1` and `je_dp_law_2018_art_20_p_2`.
- `notification_obligation(Profile, Obligation)`: the single list of duty terms. Steps O0 to O6. Cites Art 20(1), (5), (6), (7), (7)(c) and (8), and Art 22(1)(g).
- `authority_notification_content_check(Profile, Result)`: checks the notification against Art 20(3)(a) to (d) and Art 20(4). Steps N0 to N5. Cites `je_dp_law_2018_art_20_p_3_a`, `je_dp_law_2018_art_20_p_3_d` and `je_dp_law_2018_art_20_p_4`.
- `data_subject_communication_check(Profile, Result)`: checks the communication against Art 20(6)(a) to (c). Steps S0 to S3. Cites `je_dp_law_2018_art_20_p_6_a`, `je_dp_law_2018_art_20_p_6_b` and `je_dp_law_2018_art_20_p_3_d`.
- `je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems)`: the typed input check. Never fails; `[]` when well-formed. Cites `je_dp_law_2018_art_20_p_1` for the contradictory pair under reading (8).
- `decide_breach_notification_verdict(Request, breach_notification_verdict(Verdict, Citations))`: facade over `breach_notification_verdict/4`. Cites `je_dp_law_2018_art_20_p_1` and `je_dp_law_2018_art_20_p_2`.
- `breach_notification_verdict_status(Request, Verdict)`: facade projecting the Verdict only. Cites `je_dp_law_2018_art_20_p_1`.
- `breach_notification_verdict_checklist(Request, Checklist)`: explanatory checklist of `item(RequirementId, Status, cite(Key))` rows for the in-writing, within-72-hours, without-undue-delay and reasons-for-delay requirements. It is built with `eval_requirements/4` over the slice's `requirement/4` and adds no rule. Cites `je_dp_law_2018_art_20_p_1` and `je_dp_law_2018_art_20_p_2`.
- `je_data_protection_law_2018_art_20_breach_notification_what_if(Request, Key, Value, Verdict)`: re-decides with one profile key overridden. It uses `override_key/4` and `what_if/5` from `kit/query_combinators`, with the closure `decide_verdict_for_profile(HoursElapsed)`. Cites `je_dp_law_2018_art_20_p_1`.
- `fixtures` (`fixtures.clausal`): `fixture(Name, Profile, HoursElapsed)` rows. They cover:
  - the 72/73 boundary;
  - every V, O, N and S route;
  - both contradictory pairs, a duplicate key, an unknown key (an unbound variable among them) and a non-list profile;
  - the processor route;
  - each of the five AUTHORITY atoms.

## Planned reuse (manifest `uses:`)

### `formalize_lib`

- `profile_get/3`: the ONLY profile reader.
- `profile_has/2` and `profile_lacks/2`: presence first, then value.
- `check_tri/4`: tri-state judgement status in the checklist.
- `eval_requirements/4`: the facade checklist (no hand-rolled findall item builder, per R1).
- `memberd/2` and `not_member/2`: membership tests in the input check.
- `attribute/2` and `item/3`: constructors.

### `kit/query_combinators`

- `what_if/5` and `override_key/4`, for the what-if facade.

### `validate_props`

Used by the tests:

- `run_props/1`
- `prop_totality/3`
- `prop_determinism/3`: exactly one solution per query, per the COUNTING rule
- `prop_citation_complete/3`
- `prop_boundary_coverage/2`: 72 and 73
- `prop_missing_key_coverage/3`

### Not used

- `kit/deadline_lib`, `library(datetime)`: the order computes no date and no clock. The 72-hour comparison is a plain integer `=<` against `#breach_notification_period_hours`.
- `kit/compliance_lib`: the duty list is a fixed three-term article-order list, not a modality lattice.
- `kit/rolling_window`, `currency_vocab`, `vat_category`, `country`: irrelevant to this domain.

### Family backbone (`_common`, deontic)

None is relied on beyond `formalize_lib`. If the backbone offers an obligation-list constructor, it is not used, because the three-term order is statute-specific.

## Module layout

The scaffold layout is kept. No file or module is renamed.

```
kernel -> citations -> parameters -> breach_notification_verdict -> queries -> fixtures -> package facade
```

### `kernel.clausal`

The shared floor. It holds ONLY what more than one query needs:

**Shared kernel predicates**

- `contract_key/2`: `contract_key(Key, Type)`, in the twenty-six-key order, where `Type` is `judgement`, `crisp` or `enumeration(Atoms)`.
- `key_state/3`: `key_state(Profile, Key, State)`, where `State` is `absent` or `value(Value)`. Built on `profile_lacks/2` and `profile_get/3`.
- `profile_input_problems/2`: the whole INPUT CHECK. In order:
  1. `wrong_type(profile)` for a non-attribute list, partial list, unbound element, or key that is a compound holding a variable;
  2. per contract key in contract order, `duplicate_key` (values not read) or else `wrong_type`;
  3. `unknown_key` in order of first occurrence, identity by `==`, the value never checked;
  4. `contradictory_inputs`, only when both keys occur once and are well-typed.
- `judgement_pairs/3`: `judgement_pairs(Profile, ReadKeys, Pairs)`. Gives the `Key-Value` pairs of the judgement keys read, in root_exports order. Crisp and enumeration keys are filtered out.
- `referral_context/2`: `referral_context(Pairs, [inputs_relied_on(Pairs)])`.
- `timing_context/3`: `timing_context(HoursElapsed, Pairs, [inputs_relied_on([hours_elapsed-HoursElapsed | Pairs])])`.

**Exported predicate**

- `je_data_protection_law_2018_art_20_breach_notification_input_problems/2` is exported from here.

### `parameters.clausal`

Holds no statutory value. Values live in their slice. It only re-exports the slice constant for the facade.

## Slice — `breach_notification_verdict.clausal`

Self-contained for the Art 20(1)/(2) notification verdict. It imports the kernel and citations only.

### VALUE facts owned here

- `:- constant_value(breach_notification_period_hours, 72).`
  - Art 20(1) "not later than 72 hours".
  - Art 20(2) "not made within 72 hours".
  - Inclusive: `HoursElapsed =< #breach_notification_period_hours` is in time; `HoursElapsed > #breach_notification_period_hours` (73 or more) is late.
- `hours_elapsed_well_typed(HoursElapsed)`: `integer(HoursElapsed)` and `HoursElapsed >= 0`. Otherwise the problem is `wrong_type(hours_elapsed)`, appended after the profile problems.

### Rules / requirements (one disjoint clause per route; output in the head)

**V0 — input problems**
- Profile problems, then the HoursElapsed problem, non-empty: `input_problems(Problems)`, Citations `[]`.

**V1 — J1 absent**
- `indeterminate([breach_unlikely_to_result_in_risk])`, `[]`.

**V2 — J1 true**
- `ineligible`, `[cite(je_dp_law_2018_art_20_p_1)]`, for any HoursElapsed.

**V3 — form** (J1 false or unsure)
- `notification_made_in_writing` absent: `indeterminate([notification_made_in_writing])`, `[]`.
- `false` with J1 unsure: `needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(je_dp_law_2018_art_20_p_1)), Context)`, `[]`.
- `false` with J1 false: `notification_requirement_not_met(in_writing)`, `[cite(je_dp_law_2018_art_20_p_1)]`.

**V4 — written, HoursElapsed =< 72**
- `notification_made_without_undue_delay` absent: `indeterminate([notification_made_without_undue_delay])`, `[]`.
- Otherwise J1 unsure: referral on J1, CONTEXT, `[]`.
- Otherwise J1 false and the key:
  - `unsure`: referral `open_textured(notification_made_without_undue_delay, cite(je_dp_law_2018_art_20_p_1))` with TIMING CONTEXT, `[]`;
  - `true`: `eligible`, `[cite(je_dp_law_2018_art_20_p_1)]`;
  - `false`: `notification_requirement_not_met(without_undue_delay)`, `[cite(je_dp_law_2018_art_20_p_1)]`.

**V5 — written, HoursElapsed > 72**
- `notification_accompanied_by_reasons_for_delay` absent: `indeterminate([notification_accompanied_by_reasons_for_delay])`, `[]`.
- `false`:
  - J1 unsure: referral on J1, CONTEXT, `[]`;
  - J1 false: `notification_requirement_not_met(reasons_for_delay)`, `[cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]`.
- `true`, then read `delay_justified_by_reasons`:
  - absent: `indeterminate([delay_justified_by_reasons])`, `[]`;
  - otherwise J1 unsure: referral on J1, CONTEXT, `[]`;
  - otherwise J1 false and the key `true`: `eligible`, `[cite(je_dp_law_2018_art_20_p_1), cite(je_dp_law_2018_art_20_p_2)]`;
  - otherwise J1 false and the key `false` or `unsure`: referral `open_textured(delay_justified_by_reasons, cite(je_dp_law_2018_art_20_p_2))` with TIMING CONTEXT, `[]`.

**What V3 to V5 never read**
- `notification_made_without_undue_delay` after 72 hours.
- J2, `party_role`, AUTHORITY, and the Art 20(6) and (7) keys.

**PAIRS in this slice**
- J1 always, then `notification_made_without_undue_delay` or `delay_justified_by_reasons` when read.
- In a referral on J1, PAIRS is `[breach_unlikely_to_result_in_risk-unsure]` only. No judgement after the referring one is carried.

**Facade checklist**
- `requirement/4` rows, `requirement(RequirementId, Profile, Status, Citation)`, for the checklist facade: `in_writing`, `within_period_hours`, `without_undue_delay`, `reasons_for_delay`.
- These are explanatory only. They never decide the verdict.

### Verdict atoms

- `eligible`
- `ineligible`
- `notification_requirement_not_met/1`
- `indeterminate/1`
- `needs_legal_review/2`
- `input_problems/1`

### Shared with other slices (kernel only)

- `key_state/3`
- `judgement_pairs/3`
- `referral_context/2`
- `timing_context/3` (used only here, but kept in the kernel as part of the PAIRS rule)
- `profile_input_problems/2`

Nothing else is shared.

## `queries.clausal`

The other contract queries, over the kernel.

### `notification_obligation/2`

Owns the routing for steps O0 to O6.

- **O0 — input problems**: `input_problems(Problems)`.
- **O1 — party role**:
  - `party_role` absent: `indeterminate([party_role])`;
  - `processor`: `[notify_controller(cite(je_dp_law_2018_art_22_p_1_g))]`.
- **O2 — J1, then AUTHORITY**: J1 absent names J1; otherwise AUTHORITY absent names AUTHORITY. This applies even when J1 is unsure.
- **O3 — J2**:
  - J2 is read only with `no_decision` and J1 false or unsure;
  - J2 absent names J2;
  - J2 false skips O4.
- **O4 — the Art 20(7) conditions**:
  - A true or B true: `no_communication_required(cite(je_dp_law_2018_art_20_p_7))`;
  - otherwise the first absent of A, B, C is named;
  - otherwise an unsure one refers;
  - otherwise C true: `public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_7_c))`;
  - otherwise C false: `communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_6))`.
- **O5 — referral**: on the first unsure judgement in the order J1, J2, A, B, C, with citations:
  - J1: `je_dp_law_2018_art_20_p_1`
  - J2: `je_dp_law_2018_art_20_p_6`
  - A: `je_dp_law_2018_art_20_p_7_a`
  - B: `je_dp_law_2018_art_20_p_7_b`
  - C: `je_dp_law_2018_art_20_p_7_c`
- **O6 — the final three-term list**, in article order:
  1. Art 20(1): `no_notification_required(cite(je_dp_law_2018_art_20_p_1))` if J1 true, `notify_supervisory_authority(cite(je_dp_law_2018_art_20_p_1))` if J1 false.
  2. `document_breach(cite(je_dp_law_2018_art_20_p_5))`.
  3. The communication term:
     - `required_communication`: `communicate_to_data_subject(cite(je_dp_law_2018_art_20_p_8))`;
     - `decided_point_a_condition_met` or `decided_point_b_condition_met`: `no_communication_required(cite(je_dp_law_2018_art_20_p_8))`;
     - `decided_point_c_condition_met`: `public_communication_or_similar_measure(cite(je_dp_law_2018_art_20_p_8))`;
     - `no_decision` with J1 true or J2 false: `no_communication_required(cite(je_dp_law_2018_art_20_p_6))`;
     - `no_decision` with J2 true: the O4 term.

### `authority_notification_content_check/2`

Steps N0 to N5.

- **N1 — the independent keys**:
  - Built from "could be included" and "already included".
  - The first absent key in root_exports order is named.
  - Never named: a judgement behind its absent crisp key, or the phases key when only one item could be included and that item needs an absent key.
- **N2 — the lone phases key**: the phases key is named when a lone categories or mitigation item waits on an unsure judgement.
- **N3 — referral**: on the first unsure needed judgement, with citation `je_dp_law_2018_art_20_p_3_a` or `je_dp_law_2018_art_20_p_3_d`.
- **N4 — items**: built in item order. Empty gives `all_requirements_met`.
- **N5 — phases**: read `information_not_possible_to_provide_at_the_same_time`:
  - `unsure`: referral citing `je_dp_law_2018_art_20_p_4`;
  - `true`: `information_to_follow_in_phases(Items)`;
  - `false`: `requirements_not_met(Items)`.

### `data_subject_communication_check/2`

Steps S0 to S3.

- **S1 — the independent keys**: the first absent key is named. `mitigation_measures_appropriate` is never named while `communication_describes_mitigation_measures` is absent.
- **S2 — referral**: on the first unsure needed judgement in root_exports order, with citations:
  - `mitigation_measures_appropriate`: `je_dp_law_2018_art_20_p_3_d`
  - `communication_made_without_undue_delay`: `je_dp_law_2018_art_20_p_6_a`
  - `communication_describes_nature_in_clear_and_plain_language`: `je_dp_law_2018_art_20_p_6_b`
- **S3 — items**: empty gives `all_requirements_met`; otherwise `requirements_not_met(Items)`.

No content check has a Citations output.

## Tests (seven modes, v2 manifest)

- **Per-rule unit tests**: each V, O, N and S route has a positive test paired with a negative one.
- **Boundary**: HoursElapsed 72 versus 73.
- **Missing keys**: one key per indeterminate.
- **Contradiction and duplicate**: input-check cases.
- **Determinism**: `findall` with `length(Solutions, 1)` for every query.
- **Citation completeness**.
- **What-if**: flipping `notification_made_in_writing`, `breach_unlikely_to_result_in_risk` and the hours.
