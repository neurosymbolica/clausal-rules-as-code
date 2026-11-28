# SIGNATURE — eu/nis2_mutual_assistance_and_supervision_cooperation

This is the authoring plan the later phases execute.

## Package layout

The layout is unchanged; every file and module name is kept:

`kernel -> citations -> parameters -> nis2_mutual_assistance_and_supervision_cooperation -> queries -> fixtures -> package facade`

| Module | Content |
|---|---|
| `kernel.clausal` | The shared floor. There is only ONE determination slice, so no domain predicate is shared between slices. The kernel keeps only the scaffold's re-export of the formalize_lib imports and the result-constructor declarations. It holds no domain rule. |
| `citations.clausal` | `citation(Key, Instrument, Unit, Gloss)` facts for the five citation keys below. It also holds `citation_vocabulary/1`. |
| `parameters.clausal` | Intentionally empty of figures. Arts 31(3) and 37 contain no threshold, period or amount, so there is no `constant_value`. A comment states this. |
| `nis2_mutual_assistance_and_supervision_cooperation.clausal` | The determination slice. It holds every rule, the input check, the checklist requirements and the per-rule tests. |
| `queries.clausal` | The public facade predicates, built on the slice. |
| `fixtures.clausal` | Named profiles. |

## Public query surface (one paragraph)

The contract surface is three queries and the input check. Each takes `PROFILE` (an attribute list read only with `profile_get/3`) and yields EXACTLY ONE solution.

- `supervision_cooperation_duties/3` returns `required(DUTIES)`, `no_cooperation_duty` or a status.
- `mutual_assistance_request_outcome/3` returns `no_cross_border_situation`, `no_assistance_duty`, `assistance_required`, `refusal_permitted(CONSULT)` or a status.
- `joint_supervisory_action_status/3` returns `joint_supervisory_action_permitted`, `joint_supervisory_action_not_permitted` or a status.
- `nis2_mutual_assistance_and_supervision_cooperation_input_problems/2` returns `PROBLEMS`.

The status compounds are:
- `indeterminate([KEY])`;
- `needs_legal_review(open_textured(KEY, cite(K)), [inputs_relied_on(PAIRS)])`;
- `input_problems(PROBLEMS)`.

The scaffold facade wraps these three answers. `decide_...` returns `nis2_mutual_assistance_and_supervision_cooperation_verdict(STATUS, CITATIONS)`. The eligibility view (query type #2) gives `eligible`, `ineligible` or `indeterminate` for 'must the request for assistance be met', with a checklist cited per item (query type #7).

The domain has no imported figures and declares none.

### Totality and determinism

Every predicate is total over all terms: an unbound variable, a partial list or a non-list never fails or raises. Every predicate is deterministic: one solution.

This is achieved without `!`, `->`, `*->` or `once/1`:
- the route clauses are disjoint, with the ground answer folded into the head (C17);
- the derived conditions are three-way exclusive clauses (true / false / unknown).

## Verdict STATUS atoms (replacing the placeholders `required | permitted | not_applicable`)

### Contract result atoms and constructors

**Final answers:**
- `required(DUTIES)`;
- `no_cooperation_duty`;
- `no_cross_border_situation`;
- `no_assistance_duty`;
- `assistance_required`;
- `refusal_permitted(CONSULT)`;
- `joint_supervisory_action_permitted`;
- `joint_supervisory_action_not_permitted`.

**Statuses:**
- `indeterminate(MISSING_KEYS)`. Never the bare atom `indeterminate` in a contract result.
- `needs_legal_review(REASON, CONTEXT)`, where REASON is `open_textured(KEY, CITATION)` and CONTEXT is `[inputs_relied_on(PAIRS)]`. The optional `provenance(CLAUSE, CITATIONS)` is not emitted.
- `input_problems(PROBLEMS)`, with problem terms `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)`.

### Atom lists

| List | Atoms, in order | Order name |
|---|---|---|
| Duty atoms | 1. `cooperate_with_data_protection_supervisory_authorities`<br>2. `cooperate_with_and_assist_competent_authorities_concerned`<br>3. `inform_and_consult_competent_authorities_concerned_via_single_point_of_contact` | DUTY ORDER |
| Consultee atoms | 1. `other_competent_authorities_concerned`<br>2. `commission`<br>3. `enisa` | CONSULTEE ORDER |

### Facade eligibility labels

The labels are passed to `assess/6` as `labels(eligible, indeterminate, ineligible)`.

The question is 'must the request for assistance be met' (Art 37(1)(c) and the second subparagraph).

- `eligible`: the request must be met.
- `ineligible`: the request need not be met. This covers no cross-border situation, a request that is not substantiated, and an established ground.
- `indeterminate`: some item is unknown, either because a key is absent or because a judgement is `unsure`.

`true` and `false` are never pinned in `verdict_vocabulary` or `root_exports`.

## Profile keys (root_exports and input_contract order; eleven keys)

No key is numeric or a date.

| # | Key | Type | Source |
|---|---|---|---|
| 1 | `authority_addressing_incident_resulting_in_personal_data_breach` | fact (`true`/`false`) | Art 31(3) |
| 2 | `entity_provides_services_in_more_than_one_member_state` | fact | Art 37(1), first limb |
| 3 | `entity_network_and_information_systems_located_in_other_member_state` | fact | Art 37(1), whole second limb |
| 4 | `authority_applying_supervisory_or_enforcement_measures` | fact | Art 37(1)(a) |
| 5 | `assistance_request_substantiated` | judgement (`true`/`false`/`unsure`) | Art 37(1)(c) |
| 6 | `requested_authority_lacks_competence` | fact | Art 37(1), second subparagraph |
| 7 | `requested_assistance_not_proportionate_to_supervisory_tasks` | judgement | Art 37(1), second subparagraph |
| 8 | `request_contrary_to_essential_security_interests` | judgement | Art 37(1), second subparagraph |
| 9 | `member_state_concerned_requested_commission_and_enisa_consultation` | fact | Art 37(1), second subparagraph, third sentence |
| 10 | `joint_supervisory_action_commonly_agreed` | fact | Art 37(2) |
| 11 | `joint_supervisory_action_appropriate` | judgement | Art 37(2) |

In the typed `input_contract`:
- type `fact` = `boolean` (the atoms `true` and `false`);
- type `judgement` = `one_of(boolean, unsure)`.

## Citation-key atoms

These are canonical lexicon keys from `_lexicon/citations.yaml`. They are never shortened.

| Key | Unit | Provision |
|---|---|---|
| `eu_dir_2022_2555_art_31_3` | `32022L2555#parag_031.003` | Art 31(3) |
| `eu_dir_2022_2555_art_37_1` | `32022L2555#parag_037.001` | Art 37(1): lead words and second subparagraph |
| `eu_dir_2022_2555_art_37_1_a` | `32022L2555#point_037.001_a` | Art 37(1)(a) |
| `eu_dir_2022_2555_art_37_1_c` | `32022L2555#point_037.001_c` | Art 37(1)(c) |
| `eu_dir_2022_2555_art_37_2` | `32022L2555#parag_037.002` | Art 37(2) |

## Public predicates (one line each)

### Contract queries

- `supervision_cooperation_duties(Profile, Result, Citations)`: the cooperation duties of one competent authority, in DUTY ORDER, under steps A0 to A4. Cites `eu_dir_2022_2555_art_31_3`, `eu_dir_2022_2555_art_37_1` and `eu_dir_2022_2555_art_37_1_a`.
- `mutual_assistance_request_outcome(Profile, Result, Citations)`: the outcome of a request for assistance addressed to the authority, under steps B0 to B10. Cites `eu_dir_2022_2555_art_37_1` and `eu_dir_2022_2555_art_37_1_c`.
- `joint_supervisory_action_status(Profile, Result, Citations)`: whether a joint supervisory action is permitted, under steps C0 to C5. Cites `eu_dir_2022_2555_art_37_2`.
- `nis2_mutual_assistance_and_supervision_cooperation_input_problems(Profile, Problems)`: the typed input check (duplicate, then wrong type, then unknown). It never fails or raises. It cites nothing.

### Scaffold facade (names kept)

- `decide_nis2_mutual_assistance_and_supervision_cooperation(Profile, Verdict)`:
  - Verdict = `nis2_mutual_assistance_and_supervision_cooperation_verdict(answers(DutiesResult, RequestOutcome, JointStatus), Citations)`.
  - The three contract results are bundled. Citations is the sorted, de-duplicated union of the three citation lists.
  - Cites all five keys.
- `nis2_mutual_assistance_and_supervision_cooperation_status(Profile, Status)`:
  - Status is `eligible`, `ineligible` or `indeterminate` for 'must the request for assistance be met'.
  - It is computed by `assess/6` with `labels(eligible, indeterminate, ineligible)` over the checklist requirements.
  - When the input check is non-empty, Status is `input_problems(Problems)`.
  - Cites `eu_dir_2022_2555_art_37_1` and `eu_dir_2022_2555_art_37_1_c`.
- `nis2_mutual_assistance_and_supervision_cooperation_checklist(Profile, Checklist)`:
  - Checklist is a list of `item(RequirementId, Status, cite(Key))`, with Status `met`, `unmet(Reason)` or `unknown([Key])`.
  - Every item carries `cite(...)`, met items included (query type #7).
  - An `unsure` judgement is `unknown([Key])`, handed to the user and never decided.
  - It is built with `eval_requirements/4`.
- `nis2_mutual_assistance_and_supervision_cooperation_what_if(Profile, Key, Value, Verdict)`:
  - It replaces one key with `profile_set(Profile, attribute(Key, Value), Changed)` and re-runs `decide_...(Changed, Verdict)`.
  - One solution. Cites as `decide_...`.

### Fixtures (`fixtures.clausal`)

- `nis2_mutual_assistance_and_supervision_cooperation_fixture(Name, Profile)`: named profiles, including:
  - `domestic_breach_only`: `required([cooperate_with_data_protection_supervisory_authorities])`;
  - `cross_border_with_measures`: all three duties;
  - `no_duty`;
  - `request_not_substantiated`;
  - `request_must_be_met`;
  - `refusal_lacks_competence_with_commission`;
  - `refusal_security_without_commission`;
  - `unsure_substantiation_referred`;
  - `unsure_proportionality_referred`;
  - `joint_action_agreed_and_appropriate`;
  - `joint_action_not_agreed`;
  - `joint_action_appropriateness_unsure`;
  - `duplicate_and_unknown_keys`;
  - `not_an_attribute_list`.
- `nis2_mutual_assistance_and_supervision_cooperation_expected(Name, Query, Result, Citations)`: the gold answers for those fixtures.

### Result constructors

These are exported and never called as queries: `required/1`, `refusal_permitted/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Planned reuse (manifest `uses:`)

### `formalize_lib`

| Predicate | Use |
|---|---|
| `profile_get/3`, `profile_has/2`, `profile_lacks/2` | All key reads, by presence first and then by value. They are read only AFTER the input check returns `[]`, so no key is duplicated. |
| `profile_set/3` | `what_if`. |
| `check_true/4`, `check_false/4` | Crisp checklist items. |
| `check_tri/4`, `check_tri_neg/4` | Judgement items (Kleene: `unsure` gives unknown). Not re-implemented (C15). |
| `or_status/2` | The cross-border item from its two limb statuses. |
| `eval_requirements/4` | The checklist (R1: no hand-rolled findall over item rows). |
| `assess/6` with the requirement closure `nis2_mutual_assistance_and_supervision_cooperation_requirement` | Called as `requirement(RequirementId, Profile, Status, Citation)`, RequirementId FIRST. |
| `labels/3`, `item/3`, `unmet/1`, `unknown/1`, `attribute/2`, `memberd/2`, `not_member/2` | Supporting constructors and list tests. |

Not used: `ratio_bps`, the check_gte family. There are no numbers.

### `validate_props`

The slice tests use:
- `run_props/1`;
- `prop_totality/3`;
- `prop_determinism/3`, giving exactly one solution per query over the generated profile grid. The grid is every key absent, true, false or unsure, plus ill-typed values;
- `prop_citation_complete/3`;
- `prop_missing_key_coverage/3`;
- `bad_citation/1`.

### `kit/query_combinators`

`diff_checklists/3` is used in a what-if test comparing checklists before and after one key flips.

### Not used

`compliance_lib`, `deadline_lib`, `rolling_window`, `date_time`, `country`, `currency_vocab`, `vat_category`. There are no dates, money or countries in the rule, and the Member States concerned are for the caller.

## Determination slice: `nis2_mutual_assistance_and_supervision_cooperation.clausal`

This is the only slice. It is self-contained, and a later phase authors it from this section alone.

### Statutory VALUE facts owned

The slice owns no numeric figures. It owns these vocabulary facts:

- `profile_key(Position, Key, Type)`: the eleven rows above, with Type `fact` or `judgement`.
- `key_type_value(fact, true)`, `key_type_value(fact, false)`, `key_type_value(judgement, true)`, `key_type_value(judgement, false)`, `key_type_value(judgement, unsure)`.
- `duty(Position, DutyAtom, CitationKey)`:
  - `(1, cooperate_with_data_protection_supervisory_authorities, eu_dir_2022_2555_art_31_3)`;
  - `(2, cooperate_with_and_assist_competent_authorities_concerned, eu_dir_2022_2555_art_37_1)`;
  - `(3, inform_and_consult_competent_authorities_concerned_via_single_point_of_contact, eu_dir_2022_2555_art_37_1_a)`.
- `referral_citation(Key, cite(K))`:
  - `assistance_request_substantiated` -> `cite(eu_dir_2022_2555_art_37_1_c)`;
  - `requested_assistance_not_proportionate_to_supervisory_tasks` -> `cite(eu_dir_2022_2555_art_37_1)`;
  - `request_contrary_to_essential_security_interests` -> `cite(eu_dir_2022_2555_art_37_1)`;
  - `joint_supervisory_action_appropriate` -> `cite(eu_dir_2022_2555_art_37_2)`.
- `query_reads(Query, Keys)`: the keys each query reads, in root_exports order. These are the referral rows' `inputs`, used for PAIRS:
  - `mutual_assistance_request_outcome` reads keys 2, 3 and 5 to 9;
  - `joint_supervisory_action_status` reads keys 10 and 11.

### Rules and requirements, in authoring order

#### 1. Input check

`nis2_mutual_assistance_and_supervision_cooperation_input_problems/2` walks the profile with `==` identity and never with unification of keys. It never fails or raises.

**Profile shape.**
- A non-list, an unbound term, a partial list, a list with an unbound element, or an element that is not `attribute(_, _)` gives `[wrong_type(profile)]`.

**Contract keys.** For each contract key, in contract order:
- `duplicate_key(K)` if it occurs at least twice; its values are not read;
- else `wrong_type(K)` if its single value is unbound or not in `key_type_value` for its type. A number is always wrong.

**Other keys.** `unknown_key(K)` follows for each non-contract key, at its first occurrence, de-duplicated by `==`:
- variables are kept as the same variable;
- `7` and `7.0` are distinct;
- values are never checked.

Each clause is guarded so the test is mutually exclusive (`\+`, `==`, `\==`, `var/1`, `nonvar/1`).

#### 2. Derived cross-border condition

`cross_border_condition(Profile, State)` has State `holds`, `fails` or `not_known`. It is written as disjoint clauses:

| Limb 1 | Limb 2 | State |
|---|---|---|
| true | anything | `holds` |
| false | true | `holds` |
| false | false | `fails` |
| false | absent | `not_known` |
| absent | true | `holds` |
| absent | false or absent | `not_known` |

`cross_border_missing_key(Profile, Key)` gives the first absent key of the two, in root_exports order.

#### 3. Duties (Art 31(3), 37(1), 37(1)(a))

There are three applicability predicates, each with exclusive applies / does-not-apply clauses.

**DUTIES** is collected in DUTY ORDER by explicit position-by-position construction. There is no findall over item rows, so each atom appears once.

**`supervision_cooperation_duties`** has one clause per route, answer in the head:

| Step | Condition | Result |
|---|---|---|
| A0 | input problems | `input_problems(Problems)` |
| A1 | incident key absent | `indeterminate([authority_addressing_incident_resulting_in_personal_data_breach])` |
| A2 | condition `not_known` | `indeterminate([FirstAbsentCrossBorderKey])` |
| A3 | condition `holds` and measures key absent | `indeterminate([authority_applying_supervisory_or_enforcement_measures])` |
| A4 | DUTIES `[]` | `no_cooperation_duty` |
| A4 | otherwise | `required(DUTIES)` |

- A4 with DUTIES `[]` cites `[cite(eu_dir_2022_2555_art_31_3), cite(eu_dir_2022_2555_art_37_1)]`.
- `required(DUTIES)` cites the citation of each duty in DUTIES.
- This query never refers.

#### 4. Request outcome (Art 37(1)(c) and second subparagraph)

The helper predicates are:
- `ground_true(Profile)`: any of the three grounds is true. It is written as a single derived state so that it yields once: the state `some_true` / `none_true`, computed by disjoint clauses.
- `first_absent_ground(Profile, Key)`: in printed order lacks_competence, not_proportionate, security.
- `first_unsure_ground(Profile, Key)`: in the order not_proportionate, security.
- `consultees(Profile, Consult)`:
  - commission-and-ENISA key false: `[other_competent_authorities_concerned]`;
  - true: `[other_competent_authorities_concerned, commission, enisa]`.
- `pairs_relied_on(Profile, Query, Pairs)`: the Key-Value pairs of `query_reads(Query, Keys)` present in the profile, in root_exports order, with the value as given.

The routes take steps B0 to B10 exactly as the contract states, each a disjoint clause:

| Step | Condition | Result | Citations |
|---|---|---|---|
| B0 | input problems | `input_problems(Problems)` | `[]` |
| B1 | condition `fails` | `no_cross_border_situation` | `[cite(eu_dir_2022_2555_art_37_1)]` |
| B2 | condition `not_known` | `indeterminate([FirstAbsentCrossBorderKey])` | `[]` |
| B3 | substantiated false | `no_assistance_duty` | `[cite(eu_dir_2022_2555_art_37_1_c)]` |
| B4 | substantiated absent | `indeterminate([assistance_request_substantiated])` | `[]` |
| B5 | some ground true, commission key absent | `indeterminate([member_state_concerned_requested_commission_and_enisa_consultation])` | `[]` |
| B5 | some ground true, substantiated unsure | `needs_legal_review(open_textured(assistance_request_substantiated, cite(eu_dir_2022_2555_art_37_1_c)), [inputs_relied_on(Pairs)])` | `[]` |
| B5 | some ground true, otherwise | `refusal_permitted(Consult)` | `[cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]` |
| B6 | no ground true, a ground absent | `indeterminate([FirstAbsentGround])` | `[]` |
| B7 | a ground unsure, commission key absent | `indeterminate([member_state_concerned_requested_commission_and_enisa_consultation])` | `[]` |
| B8 | substantiated unsure | referral on `assistance_request_substantiated` | `[]` |
| B9 | a ground unsure | `needs_legal_review(open_textured(FirstUnsureGround, Cite), [inputs_relied_on(Pairs)])` | `[]` |
| B10 | all three grounds false | `assistance_required` | `[cite(eu_dir_2022_2555_art_37_1), cite(eu_dir_2022_2555_art_37_1_c)]` |

In B9, Cite comes from `referral_citation/2`. The condition column of each row presupposes that no earlier row applied, as in the contract.

#### 5. Joint action (Art 37(2))

The routes take steps C0 to C5 as disjoint clauses:

| Step | Condition | Result | Citations |
|---|---|---|---|
| C0 | input problems | `input_problems(Problems)` | `[]` |
| C1 | agreed false or appropriate false, as two disjoint clauses: agreed false; agreed not false and appropriate false | `joint_supervisory_action_not_permitted` | `[cite(eu_dir_2022_2555_art_37_2)]` |
| C2 | agreed absent | `indeterminate([joint_supervisory_action_commonly_agreed])` | `[]` |
| C3 | appropriate absent | `indeterminate([joint_supervisory_action_appropriate])` | `[]` |
| C4 | appropriate unsure | `needs_legal_review(open_textured(joint_supervisory_action_appropriate, cite(eu_dir_2022_2555_art_37_2)), [inputs_relied_on(Pairs)])` | `[]` |
| C5 | both true | `joint_supervisory_action_permitted` | `[cite(eu_dir_2022_2555_art_37_2)]` |

The cross-border keys are not read.

#### 6. Checklist requirements (facade; eligibility 'request must be met')

The requirement head is `nis2_mutual_assistance_and_supervision_cooperation_requirement(RequirementId, Profile, Status, Citation)`, with RequirementId FIRST. Each requirement has exactly three exclusive clauses (met / unmet / unknown) via the formalize_lib checks:

| Requirement | Check | Citation |
|---|---|---|
| `cross_border_condition_holds` | `or_status` over two `check_true` | `cite(eu_dir_2022_2555_art_37_1)` |
| `assistance_request_is_substantiated` | `check_tri` | `cite(eu_dir_2022_2555_art_37_1_c)` |
| `no_lack_of_competence_established` | `check_false` | `cite(eu_dir_2022_2555_art_37_1)` |
| `assistance_not_shown_disproportionate_to_supervisory_tasks` | `check_tri_neg` | `cite(eu_dir_2022_2555_art_37_1)` |
| `request_not_shown_contrary_to_essential_security_interests` | `check_tri_neg` | `cite(eu_dir_2022_2555_art_37_1)` |

An unsure judgement gives `unknown([Key])`. The facade does not decide it, and the contract query refers it.

### Verdict atoms of this slice

All the contract result atoms and constructors listed above, plus the facade labels `eligible`, `ineligible` and `indeterminate`. The facade labels are used only as `assess/6` labels.

### Predicates shared with another slice (kernel)

None. This is the only slice, so `kernel.clausal` holds no domain predicate. If a sibling cooperation slice is later added, `cross_border_condition/2` and the input-check walker are the candidates to lift into the kernel.

### Per-rule tests in the slice (seven test modes)

1. **Unit tests.** One positive test per route (A0 to A4, B0 to B10, C0 to C5), each paired with a negative test over the same case.
2. **Count tests.** `findall` plus `length(_, 1)` for every query, on every fixture, including both cross-border keys true.
3. **Input-check tests.**
   - duplicate with equal values;
   - unknown key with an unbound value;
   - two distinct variable keys;
   - the same variable key twice;
   - `7` and `7.0` as keys;
   - an unbound profile, a partial list, a non-attribute element;
   - `unsure` given to a crisp key;
   - a number value.
5. **Citation-completeness property** (`prop_citation_complete`). Every citation must be in `citation_vocabulary`.
6. **Totality and determinism properties** over the generated grid.
7. **Facade and what-if tests.** Checklist items all carry a cite; the label agrees with the contract; `what_if` flips `requested_authority_lacks_competence` from `false` to `true`.
