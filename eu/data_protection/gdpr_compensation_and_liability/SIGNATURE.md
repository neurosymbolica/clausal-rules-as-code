# SIGNATURE — eu/data_protection/gdpr_compensation_and_liability

## Public query surface

The core query is `compensation_liability(PROFILE, RESULT, BASIS, CITATIONS)`. It is spelled exactly as the interface's ANSWER FORM spells it and yields exactly one solution per call. It is exported by the slice `gdpr_compensation_and_liability.clausal` and re-exported by `queries.clausal` and the package facade.

The scaffold facade wraps it:

- `decide_gdpr_compensation_and_liability(PROFILE, gdpr_compensation_and_liability_verdict(STATUS, CITATIONS))`
- `gdpr_compensation_and_liability_status(PROFILE, STATUS)`

In both, STATUS is the RESULT of `compensation_liability/4`.

PROFILE is an attribute list `[attribute(KEY, VALUE), ...]`. It is read only with `profile_get/3`, by presence first and then by value. Its eight keys are listed below.

Claims:

- **Totality.** Every term given as PROFILE gives exactly one answer. A malformed term gives `input_problems/1`. A well-formed profile is decided by exactly one of steps 1 to 11. Step 8 decides none.
- **Determinism.** The step clauses are pairwise disjoint on the profile; no cut and no if-then-else are used.
- **No figures.** No statutory figure exists in Art 82(1) to (3). So nothing is imported or declared with `constant_value/2`.

## Verdict STATUS atoms (replace the placeholder `{ required, permitted, not_applicable }`)

FINAL answers (bare atoms):

| Atom | Meaning | CITATIONS (set) |
|---|---|---|
| `liable_for_damage` | INSIDE Art 82(2), three conditions true, exemption attested false | `[cite(eu_reg_2016_679_art_82_1), cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]` |
| `exempt_from_liability` | INSIDE Art 82(2), three conditions true, exemption attested true | `[cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]` |
| `not_liable_for_damage` | OUTSIDE Art 82(2), three conditions true | `[cite(eu_reg_2016_679_art_82_2)]` |
| `right_not_established` | A condition of Art 82(1) is false | `[cite(eu_reg_2016_679_art_82_1)]` |

NON-FINAL answers (compounds only; the bare atom `indeterminate` is NEVER written, because of the atom-shadowing trap):

- `indeterminate([KEY])` names ONE key, the first missing.
- `needs_legal_review(open_textured(KEY, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on(PAIRS)])` refers on an unsure judgement (steps 7 and 9).
- `needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on(PAIRS)])` refers on the absent exemption statement (step 3a).
- `input_problems(PROBLEMS)` reports a malformed profile (step 0). Its problem terms are `duplicate_key/1`, `wrong_type/1` and `unknown_key/1`.

Mapping to query type #2 (eligibility). The positive outcome is `liable_for_damage`, which means the claimant is eligible for compensation from the caller. The negative outcomes are `exempt_from_liability`, `not_liable_for_damage` and `right_not_established`. The indeterminate outcomes are `indeterminate/1` and `needs_legal_review/2`. The domain atoms are used as they are; no eligible/ineligible alias atom is introduced.

BASIS is `[]`, except at steps 10 and 11, where it is `[outside_fact(not_in_any_way_responsible_for_the_event, ATTESTED)]` with ATTESTED copied exactly as supplied.

## Profile keys (in root_exports / input_contract order)

| # | Key | Kind | Values |
|---|---|---|---|
| 1 | `party_role` | enumerated | `controller`, `processor` |
| 2 | `involved_in_the_processing` | crisp | `true`, `false` |
| 3 | `processor_breached_obligations_directed_to_processors` | crisp | `true`, `false` |
| 4 | `processor_acted_outside_or_contrary_to_lawful_instructions` | crisp | `true`, `false` |
| 5 | `damage_suffered` | judgement (tri-state) | `true`, `false`, `unsure` |
| 6 | `infringement_of_the_regulation_occurred` | judgement (tri-state) | `true`, `false`, `unsure` |
| 7 | `damage_resulted_from_the_infringement` | judgement (tri-state) | `true`, `false`, `unsure` |
| 8 | `not_in_any_way_responsible_for_the_event` | outside fact | `attested(true or false, attestation(BY, AT, REASON, EVIDENCE))` |

For the outside fact, EVIDENCE is `url(URL, RETRIEVED_AT)`, `document(UPLOAD_ID, SHA256)` or `none`, and it is never inspected.

No numeric keys and no date keys exist. An absent key is never a problem. The outside fact is never named in MISSING_KEYS.

## Citation-key atoms (canonical lexicon scheme, `_lexicon/citations.yaml`)

- `eu_reg_2016_679_art_82_1`: Art 82(1), the right to compensation (unit parag_082.001).
- `eu_reg_2016_679_art_82_2`: Art 82(2), the controller and processor limbs (unit parag_082.002).
- `eu_reg_2016_679_art_82_3`: Art 82(3), the exemption (unit parag_082.003).
- `non_responsibility_statement`: the declared TARGET of the outside fact in `outside_facts:`. It appears only inside `cross_reference_unresolved/2` and `resolution/2`.
- Deferred and quoted only, never in an answer:
  - `eu_reg_2016_679_art_82_4`
  - `eu_reg_2016_679_art_82_5`
  - `eu_reg_2016_679_art_82_6`

These are declared in `citations.clausal` with their pinned units and the deferral flag.

`citation_vocabulary` is `[eu_reg_2016_679_art_82_1, eu_reg_2016_679_art_82_2, eu_reg_2016_679_art_82_3, non_responsibility_statement]`. No shortened citation atom is ever invented.

## Public predicates (one line each)

- `compensation_liability(Profile, Result, Basis, Citations)`: the full answer under THE LIMBS steps 0 to 11. Exactly one solution. Cites Art 82(1) to (3).
- `gdpr_compensation_and_liability_input_problems(Profile, Problems)`: the typed input check of INTERFACE - THE INPUT CHECK. Exactly one solution for every term; never fails, never raises. It is the precondition of all of Art 82; no citation.
- `decide_gdpr_compensation_and_liability(Profile, Verdict)`: `Verdict = gdpr_compensation_and_liability_verdict(Status, Citations)` from `compensation_liability/4`. Cites as the RESULT does.
- `gdpr_compensation_and_liability_status(Profile, Status)`: the RESULT of `compensation_liability/4` alone (query type #2). Art 82(1) to (3).
- `gdpr_compensation_and_liability_checklist(Profile, Checklist)` (query types #2 and #7): a list of `item(RequirementId, Status, cite(CitationKey))`, one per requirement. It is built with `eval_requirements/4` over `gdpr_compensation_and_liability_requirement/4`. Every item carries its `cite(...)`, met items included.
- `gdpr_compensation_and_liability_what_if(Profile, Key, Value, Status)`: the status after overriding one key. It uses `what_if/5` with the closure `gdpr_compensation_and_liability_status`. Art 82(1) to (3).
- `gdpr_compensation_and_liability_requirement(RequirementId, Profile, Status, Citation)`: the requirement goal injected into the kit, with RequirementId FIRST. Exported for the checklist and tests.
- `gdpr_compensation_and_liability_fixture(FixtureName, Profile)` (fixtures, test mode): the named fixture profiles.
- `gdpr_compensation_and_liability_fixture_expected(FixtureName, Result, Basis, Citations)`: the expected answer of each fixture (fixtures).

RESULT CONSTRUCTORS are exported and never called as queries:

- `indeterminate/1`
- `needs_legal_review/2`
- `open_textured/2`
- `cross_reference_unresolved/2`
- `input_problems/1`
- `unknown_key/1`
- `wrong_type/1`
- `duplicate_key/1`
- `resolution/2`
- `inputs_relied_on/1`
- `provenance/2`
- `outside_fact/2`
- `attested/2`
- `attestation/4`
- `url/2`
- `document/2`

## Planned reuse (manifest `uses:`)

- `formalize_lib`:
  - `profile_get/3` (the ONLY profile reader)
  - `profile_has/2`
  - `profile_lacks/2`
  - `check_tri/4` (the three judgement checklist items)
  - `check_true/4` (the controller limb item)
  - `or_status/2` (the processor limb item: either key)
  - `eval_requirements/4` (the checklist, so that R1 is not reinvented)
  - `item/3`, `unmet/1`, `unknown/1`
  - `memberd/2`
  - `not_member/2` (deduplicating unknown keys in order)
- `kit/query_combinators`: `what_if/5`.
- `validate_props`:
  - `run_props/1`
  - `prop_totality/3`
  - `prop_determinism/3`
  - `prop_citation_complete/3`
  - `prop_missing_key_coverage/3`
  - `bad_citation/1`
- Deliberately NOT used:
  - `assess/6`, `decide_labeled/3` and `classify_labeled/4`. The verdict follows THE LIMBS precedence (refer-first at step 3a, false-decides-first, OUTSIDE/INSIDE/UNDECIDED). A label-neutral met/unmet/unknown classifier cannot express it, so the verdict is derived by the ordered step clauses and the checklist only explains it.
  - `currency_vocab`, `vat_category`, `date_time`, `kit/deadline_lib`, `country`, `kit/compliance_lib` and `kit/rolling_window`: no figures, dates, territories, modalities or plans in Art 82(1) to (3).

## Slice: `gdpr_compensation_and_liability.clausal` (the single determination slice)

The slice is self-contained. It holds its value facts, the input check, the position reading, the step clauses, the PAIRS builder, the checklist requirements and the per-rule tests. Its header comment carries the PLAIN-ENGLISH RENDERING verbatim.

### Statutory VALUE facts owned here (no numeric figures; no `constant_value/2`)

- `gdpr_compensation_and_liability_contract_key(Position, Key, Type)`: eight facts in the key order above. Type is one of:
  - `enumerated([controller, processor])`
  - `crisp`
  - `judgement`
  - `outside_fact`
- `gdpr_compensation_and_liability_judgement_key(Position, Key)`, in this order:
  1. `damage_suffered`
  2. `infringement_of_the_regulation_occurred`
  3. `damage_resulted_from_the_infringement`
- `gdpr_compensation_and_liability_outside_fact_entry(not_in_any_way_responsible_for_the_event, cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement), [attested, fetched], none)`: the key, the CITATION, the TARGET, the kinds in precedence order and the fetcher. Only `attested` is read today.
- `gdpr_compensation_and_liability_limb_key(controller, involved_in_the_processing)`.
- `gdpr_compensation_and_liability_limb_key(processor, processor_breached_obligations_directed_to_processors)`.
- `gdpr_compensation_and_liability_limb_key(processor, processor_acted_outside_or_contrary_to_lawful_instructions)`.
- `referrals:` rows (manifest):
  - `non_responsibility_statement_not_shown`
    - Step: 3a.
    - Inputs: the union of the three judgement keys plus `not_in_any_way_responsible_for_the_event`. There is no always-present minimum.
  - `judgement_unsure_outside`
    - Step: 7.
    - Inputs: the three judgement keys.
  - `judgement_unsure_inside`
    - Step: 9.
    - Inputs: the three judgement keys.

### Rules / requirements (clause plan; one clause per disjoint route, ground outputs in the head, no `!`, `->`, `*->`)

**0. The input check: `gdpr_compensation_and_liability_input_problems/2`**

- PROFILE gives `[wrong_type(profile)]` when it is any of the following:
  - an unbound variable;
  - a partial list;
  - a non-list;
  - a list with an unbound element;
  - a list with an element that is not `attribute(_, _)`.
- The list walk tests `var/1` before every unification, so it never raises.
- Otherwise PROBLEMS lists the following, in this order:
  1. For each contract key in contract order: `duplicate_key(KEY)` if it occurs more than once (counted by `==`; values are not read). Else `wrong_type(KEY)` if its single value is out of type. A value is out of type when it is any of the following:
     - unbound;
     - `party_role` not `controller` or `processor`;
     - a crisp key not `true` or `false`;
     - a judgement not `true`, `false` or `unsure`;
     - an outside fact not `attested(V, attestation(A, B, C, D))`, with V `true` or `false` and each of A to D ground.
  2. `unknown_key(KEY)` for each non-contract key, KEY as given (atoms, numbers, strings, compounds and variables alike), once, in the order of first occurrence, deduplicated by `==`.
- PROBLEMS is `[]` when the profile is well-formed.
- The check comes first. A variable key is therefore reported before `profile_get/3` could unify it with a contract key.

**Position: `gdpr_compensation_and_liability_caller_position(Profile, Position)`**

Position is `inside`, `outside` or `undecided`. Exactly one clause applies per profile. It is read from PRESENT keys only.

- Per role, through `gdpr_compensation_and_liability_role_position(Role, Profile, Position)`:
  - Controller:
    - `involved_in_the_processing` `true` gives `inside`;
    - `false` gives `outside`;
    - absent gives `undecided`.
  - Processor:
    - either processor key `true` gives `inside`;
    - both present and `false` gives `outside`;
    - otherwise `undecided`.
- With `party_role` present: the position under that role.
- With `party_role` absent:
  - both roles `outside` gives `outside`;
  - both roles `inside` gives `inside`;
  - otherwise `undecided`.
- The clauses for absent `party_role` are disjoint via the explicit pairs of role positions, not via negation over a clause set.

**Helpers (each disjoint and single-solution)**

- `judgement_not_false(Profile, Key)`: the key is absent, or `true`, or `unsure`. One clause each; absence is tested with `profile_lacks/2`.
- `first_absent_judgement(Profile, Key)`: three disjoint clauses in judgement order.
- `first_unsure_judgement(Profile, Key)`: three disjoint clauses in judgement order, over keys that are all present.
- `first_absent_limb_key(Profile, Key)`: one clause per case.
  - `party_role` absent gives `party_role`.
  - Controller with `involved_in_the_processing` absent gives `involved_in_the_processing`.
  - Processor with neither processor key `true`:
    - breach key absent gives `processor_breached_obligations_directed_to_processors`;
    - breach key `false` and the other absent gives `processor_acted_outside_or_contrary_to_lawful_instructions`.
- `judgement_pairs(Profile, Pairs)`: the present judgement keys as `Key-Value`, in judgement order. Absent keys are skipped. There are no limb keys and no outside-fact pair.
- `statement_pairs(Profile, Pairs)`: `judgement_pairs` followed by `not_in_any_way_responsible_for_the_event-absent`.

**Steps of `compensation_liability/4`** (each clause carries the guard of every earlier step, so the clauses are disjoint)

- **0.** PROBLEMS non-empty gives `input_problems(PROBLEMS)`, `[]`, `[]`. Every other clause requires PROBLEMS `[]`.
- **1.** `damage_suffered` `false` gives `right_not_established`, `[]`, `[cite(eu_reg_2016_679_art_82_1)]`.
- **2.** `damage_suffered` not false and `infringement_of_the_regulation_occurred` `false` give the same answer as step 1.
- **3.** The first two not false and `damage_resulted_from_the_infringement` `false` give the same answer as step 1.
- **3a.** All three not false, the position `inside` or `undecided` (two clauses) and the statement absent give `needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on(StatementPairs)])`, `[]`, `[]`.
- **4.** All three not false and a judgement absent give `indeterminate([FirstAbsentJudgement])`, `[]`, `[]`. Two clauses:
  - (4a) position `outside`;
  - (4b) position `inside` or `undecided` with the statement present.
- **5.** All three present and not false, the statement present and the position `undecided` give `indeterminate([FirstAbsentLimbKey])`, `[]`, `[]`.
- **6.** All three `true` and position `outside` give `not_liable_for_damage`, `[]`, `[cite(eu_reg_2016_679_art_82_2)]`.
- **7.** All three present, none false, at least one `unsure` and position `outside` give `needs_legal_review(open_textured(FirstUnsure, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on(JudgementPairs)])`, `[]`, `[]`. The statement is never read.
- **8.** No clause. The number is kept.
- **9.** As step 7, with position `inside` and the statement present.
- **10.** All three `true`, position `inside` and the statement `attested(true, Attestation)` give `exempt_from_liability`, `[outside_fact(not_in_any_way_responsible_for_the_event, attested(true, Attestation))]`, `[cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]`.
- **11.** As step 10 with `attested(false, Attestation)` gives `liable_for_damage`, the same BASIS form, `[cite(eu_reg_2016_679_art_82_1), cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]`.

**Checklist requirements: `gdpr_compensation_and_liability_requirement/4`, RequirementId first**

Each requirement has three mutually exclusive clauses (met / unmet / unknown):

- `damage_condition`: `check_tri/4` on `damage_suffered`; cites `eu_reg_2016_679_art_82_1`.
- `infringement_condition`: `check_tri/4` on `infringement_of_the_regulation_occurred`; cites `eu_reg_2016_679_art_82_1`.
- `causal_link_condition`: `check_tri/4` on `damage_resulted_from_the_infringement`; cites `eu_reg_2016_679_art_82_1`.
- `liability_limb`: cites `eu_reg_2016_679_art_82_2`.
  - `met` when the position is `inside`.
  - `unmet(outside_article_82_2)` when the position is `outside`.
  - `unknown([FirstAbsentLimbKey])` when the position is `undecided`.
- `exemption_not_established`: cites `eu_reg_2016_679_art_82_3`.
  - `met` when attested `false`.
  - `unmet(exempt_under_article_82_3)` when attested `true`.
  - `unknown([not_in_any_way_responsible_for_the_event])` when absent.

The checklist on a profile with input problems is `[]`. The checklist explains the verdict; it never decides it.

The open-textured judgements are HANDED TO THE USER. The order invents no crisp test for damage, infringement, causation, involvement, 'specifically directed' or 'lawful', nor for the sufficiency of the proof of non-responsibility.

### Verdict atoms of this slice

- Final:
  - `liable_for_damage`
  - `exempt_from_liability`
  - `not_liable_for_damage`
  - `right_not_established`
- Non-final:
  - `indeterminate/1`
  - `needs_legal_review/2`, with `open_textured/2` and `cross_reference_unresolved/2`
  - `input_problems/1`

### Predicates SHARED with another slice

NONE. This is the only determination slice, so `kernel.clausal` gains no domain predicate. Everything above stays in the slice.

### Per-rule tests (inside the slice's test file)

Each step has a positive test and a paired negative test over the same case. The tests include:

- Step 1 with every other key absent or `unsure`.
- Step 3a with all judgements absent (PAIRS is `[not_in_any_way_responsible_for_the_event-absent]`).
- Step 3a for an UNDECIDED caller with `party_role` absent.
- Step 4 for an OUTSIDE caller with `party_role` absent (both roles OUTSIDE).
- Step 5 naming `party_role` with a judgement `unsure` (OUTSIDE under one role, INSIDE under the other).
- Step 5 naming the second processor key.
- Step 6 with `party_role` absent.
- Step 7 with the statement absent (not referred on it).
- Step 9 PAIRS order.
- Steps 10 and 11 copying ATTESTED exactly.
- The input check:
  - a duplicate key with equal values;
  - `unsure` given for a crisp key;
  - an unbound attestation argument;
  - a non-atom key;
  - an unbound PROFILE;
  - a partial list;
  - a non-attribute element;
  - a repeated unknown key reported once.

## Other files (layout unchanged)

- `kernel.clausal`: the scaffold's shared floor, unchanged. No domain predicate (see above).
- `citations.clausal`: the citation facts for the seven keys above, with their pinned unit ids, the fetch date 2026-11-12 and the deferred flag for 82(4) to (6).
- `parameters.clausal`: no statutory figure exists. It keeps its scaffold shell, with a comment that Art 82(1) to (3) holds no threshold, period or amount.
- `queries.clausal`: re-exports `compensation_liability/4` and the input check. It defines the facade predicates `decide_gdpr_compensation_and_liability/2`, `gdpr_compensation_and_liability_status/2`, `gdpr_compensation_and_liability_checklist/2` and `gdpr_compensation_and_liability_what_if/4`.
- `fixtures.clausal`: one fixture per step, each with its expected answer.
  - Step fixtures:
    - `step_0_unknown_key`
    - `step_1_no_damage`
    - `step_2_no_infringement`
    - `step_3_no_causal_link`
    - `step_3a_inside_statement_absent`
    - `step_3a_undecided_role_absent`
    - `step_4_outside_judgement_absent`
    - `step_5_role_needed`
    - `step_6_controller_not_involved`
    - `step_7_processor_no_breach_unsure`
    - `step_9_inside_unsure`
    - `step_10_exempt`
    - `step_11_controller_liable`
    - `step_11_processor_liable_instructions`
  - Input-check fixtures:
    - `input_duplicate_key`
    - `input_wrong_type_unsure_crisp`
    - `input_not_attribute_list`
- Package facade: re-exports the public predicates and the result constructors listed above.

## Test modes (v2 manifest, seven modes)

1. Load.
2. Per-rule unit tests.
3. Fixtures against their expected answers.
4. Totality: `prop_totality/3` over the full grid of 15552 profiles. The grid is party_role (3) × the crisp keys (3 to the power 3: absent/true/false) × the judgement keys (4 to the power 3: absent/true/false/unsure) × the statement (3: absent/attested true/attested false).
5. Determinism: `prop_determinism/3` over the same grid; `findall` gives exactly one answer each.
6. Citation completeness:
   - `prop_citation_complete/3`: every cite is in `citation_vocabulary`;
   - `bad_citation/1` finds none;
   - every checklist item carries its cite.
7. Missing-key coverage: `prop_missing_key_coverage/3`. Every key named in `indeterminate/1` is a contract key and never the outside fact.
