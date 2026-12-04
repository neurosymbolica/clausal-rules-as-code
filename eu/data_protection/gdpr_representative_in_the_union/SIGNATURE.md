# SIGNATURE — eu/data_protection/gdpr_representative_in_the_union

Shape family: deontic. Predicate prefix: `gdpr_representative_in_the_union_`.

Layout (do not restructure): `kernel.clausal` -> `citations.clausal` -> `parameters.clausal` -> `gdpr_representative_in_the_union.clausal` (the one determination slice) -> `queries.clausal` -> `fixtures.clausal` -> package facade. The v2 manifest has seven test modes.

## 1. Public query surface (summary)

**The called contract.** These are exported from the slice and re-exported by `queries.clausal` and the facade. Every query takes PROFILE first, and each yields EXACTLY ONE solution for every input.

- `representative_establishment_check(Profile, Result, Citations)`
- `representative_mandate_check(Profile, Result, Citations)`
- `representative_addressable_by(Profile, Result, Citations)`
- `gdpr_representative_in_the_union_input_problems(Profile, Problems)`

**Facade (scaffold names kept).**

- `decide_gdpr_representative_in_the_union(Profile, gdpr_representative_in_the_union_verdict(Status, Citations))`, where
  - `Status = representative_answers(EstablishmentResult, MandateResult, AddresserResult)`, the three RESULT terms of the three queries;
  - `Citations` is the `sort/2` union of the three CITATIONS lists.
- `gdpr_representative_in_the_union_status(Profile, Status)` gives the same `Status`.

**Totality and determinism.**

- Every predicate is total over ALL terms, unbound and malformed profiles included. An input fault gives `input_problems/1`; it never fails and never raises.
- Every predicate is deterministic. Every step is mutually exclusive clauses, with no `!`, `->` or `*->`, and ground outcomes are folded into the clause heads (C17).
- No figure is imported from another domain. The only cross-domain input is the stated key `representative_requirement`, whose five atoms mirror the OUTPUT of `representative_requirement/2` in gdpr-territorial-material-scope. That relation is never called.

## 2. Verdict STATUS atoms (replacing the placeholder `{ required, permitted, not_applicable }`)

**Final RESULT.** `representative_result(Outcome, LegalAction)`.

**OUTCOME atoms by query.**

- **All three queries:** `scope_not_settled`, `no_representative_duty`, `no_representative_designated`. Each carries `article_27_5_not_reached` and CITATIONS `[]`.
- **representative_establishment_check:** `not_established_in_a_member_state`, `established_in_a_member_state_of_the_data_subjects`, `not_established_in_a_member_state_of_the_data_subjects`.
- **representative_mandate_check:** `mandate_does_not_meet_article_27_4`, `mandate_meets_article_27_4`.
- **representative_addressable_by:** `outside_article_27_4`, `named_in_article_27_4`, `not_named_not_excluded`.

**LEGAL_ACTION atoms.** `legal_action_not_barred` (the deciding step is 3 or later) and `article_27_5_not_reached` (the deciding step is 1 or 2).

**Status (non-final) RESULT terms.** Each has CITATIONS `[]`.

- `indeterminate([Key])`: exactly one bare key atom. The bare atom `indeterminate` is NEVER written.
- `needs_legal_review(open_textured(Key, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on(Pairs)])`.
- `input_problems(Problems)`: a non-empty list of `duplicate_key(Key)`, `wrong_type(Key)` and `unknown_key(Key)`.

**Result constructors.** These are exported and never called as queries: `representative_result/2`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## 3. Profile keys

PROFILE is `[attribute(Key, Value), ...]`. All nine keys are optional. They are listed in root_exports / input_contract order. There are no numeric keys and no dates.

| # | Key | Type (input_contract) | Values |
|---|---|---|---|
| 1 | `representative_requirement` | `requirement` (enumeration) | `required`, `exempt_art27_2_a`, `exempt_art27_2_b`, `not_applicable`, `not_reached` |
| 2 | `representative_designated` | `boolean` (crisp) | `true`, `false` |
| 3 | `representative_member_state` | `representative_state` (enumeration) | the 27 Member State atoms, or `not_in_a_member_state` |
| 4 | `data_subject_member_states` | `non_empty_list(member_state)` | a proper non-empty list of Member State atoms; repeats allowed; read as a set |
| 5 | `mandate_covers_supervisory_authorities` | `boolean` (crisp) | `true`, `false` |
| 6 | `mandate_covers_data_subjects` | `boolean` (crisp) | `true`, `false` |
| 7 | `mandate_covers_all_issues_related_to_processing` | `judgement` | `true`, `false`, `unsure` |
| 8 | `issue_related_to_processing` | `judgement` | `true`, `false`, `unsure` |
| 9 | `addresser` | `addresser_kind` (enumeration) | `supervisory_authority`, `data_subject`, `other_addresser` |

**Member State atoms (`member_state`).** `austria`, `belgium`, `bulgaria`, `croatia`, `cyprus`, `czechia`, `denmark`, `estonia`, `finland`, `france`, `germany`, `greece`, `hungary`, `ireland`, `italy`, `latvia`, `lithuania`, `luxembourg`, `malta`, `netherlands`, `poland`, `portugal`, `romania`, `slovakia`, `slovenia`, `spain`, `sweden`.

**Keys each query reads.**

| Query | Keys read |
|---|---|
| establishment check | 1, 2, 3, 4 |
| mandate check | 1, 2, 5, 6, 7 |
| addressable by | 1, 2, 8, 9 |

A key a query does not read never changes its answer, but it is still type-checked.

## 4. Citation-key atoms (citation_vocabulary)

These use the canonical lexicon scheme and are never shortened. Each is declared once in `citations.clausal`.

- `eu_reg_2016_679_art_27_3`: Regulation (EU) 2016/679 Art 27(3), the Member State of the representative.
- `eu_reg_2016_679_art_27_4`: Art 27(4), the mandate and the addressers. It is also the referral citation for both judgement keys.
- `eu_reg_2016_679_art_27_5`: Art 27(5), legal actions not barred.

Art 4(17) and Art 27(1) are quoted in `citations.clausal` comments as `deferred` provenance only. They are NOT in citation_vocabulary and never appear in CITATIONS.

**FINAL CITATIONS** (set-compared, each atom once):

| Query | FINAL CITATIONS |
|---|---|
| establishment check | `[cite(eu_reg_2016_679_art_27_3), cite(eu_reg_2016_679_art_27_5)]` |
| mandate check | `[cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]` |
| addressable by | `[cite(eu_reg_2016_679_art_27_4), cite(eu_reg_2016_679_art_27_5)]` |

## 5. Public predicates (one line each)

- `representative_establishment_check(Profile, Result, Citations)`: query type #3, status determination. Walks steps 0 to 4 of THE LIMBS for Art 27(3) and returns the RESULT with its CITATIONS + `cite(eu_reg_2016_679_art_27_3)`, `cite(eu_reg_2016_679_art_27_5)`.
- `representative_mandate_check(Profile, Result, Citations)`: walks steps 0 to 3 for Art 27(4). It refers on an unsure `mandate_covers_all_issues_related_to_processing` (open-textured, handed to the user) + `cite(eu_reg_2016_679_art_27_4)`, `cite(eu_reg_2016_679_art_27_5)`.
- `representative_addressable_by(Profile, Result, Citations)`: query type #13, compliance check (is addressing the representative by this addresser on this issue named by Art 27(4)). Walks steps 0 to 4. `not_named_not_excluded` is never a permission + `cite(eu_reg_2016_679_art_27_4)`, `cite(eu_reg_2016_679_art_27_5)`.
- `gdpr_representative_in_the_union_input_problems(Profile, Problems)`: THE INPUT CHECK against the typed input_contract. It yields exactly one solution for every term + no citation (the input check renders no provision).
- `decide_gdpr_representative_in_the_union(Profile, Verdict)`: the facade. `Verdict = gdpr_representative_in_the_union_verdict(representative_answers(E, M, A), Citations)`, with Citations the sorted union of the three queries' CITATIONS + Art 27(3), (4), (5) as reached.
- `gdpr_representative_in_the_union_status(Profile, Status)`: query type #3. Gives `Status = representative_answers(E, M, A)` + same citations as decide.
- `gdpr_representative_in_the_union_checklist(Profile, Checklist)`: query type #7, justification. Checklist is `[item(representative_establishment_check, E, CitationsE), item(representative_mandate_check, M, CitationsM), item(representative_addressable_by, A, CitationsA)]`, where each item carries its own `cite(...)` list. Built through `formalize_lib:eval_requirements/4` with the slice's `requirement/4` closure (RequirementId first) + per-item citations as in section 4.
- `gdpr_representative_in_the_union_what_if(Profile, Key, Value, Verdict)`: re-decides with Key set to Value via `query_combinators:what_if/5`, with the closure `decide_gdpr_representative_in_the_union` + citations of the re-decided verdict.
- `gdpr_representative_in_the_union_fixture(Name, Profile)`: named fixture profiles (`fixtures.clausal`) + none (test data).

## 6. Determination slice — `gdpr_representative_in_the_union.clausal`

This is the only slice. It is self-contained: it owns its value facts, its ladders, its per-rule tests, its checklist and its verdict.

### 6.1 Value facts owned by this slice (not in parameters.clausal)

**Atom tables.**

- `member_state_atom(Atom)`: 27 facts, reading (14).
- `requirement_atom(Atom)`: 5 facts.
- `representative_state_atom(Atom)`: the 27 Member States plus `not_in_a_member_state`.
- `addresser_atom(Atom)`: 3 facts.
- `crisp_atom(true)`, `crisp_atom(false)`.
- `judgement_atom(true)`, `judgement_atom(false)`, `judgement_atom(unsure)`.

**Contract key order.** `contract_key(Position, Key, Type)`: 9 facts in root_exports order, giving the production order of the input check and of PAIRS.

**Keys read per query.** `query_reads(Query, Key)`.

**Requirement atoms grouped by step-1 outcome.** `requirement_outcome(Atom, Route)`:

| Atom | Route |
|---|---|
| `required` | `passed` |
| `not_reached` | `decides(scope_not_settled)` |
| `exempt_art27_2_a` | `decides(no_representative_duty)` |
| `exempt_art27_2_b` | `decides(no_representative_duty)` |
| `not_applicable` | `decides(no_representative_duty)` |

**Addresser outcomes.** `addresser_outcome(Atom, Outcome)`:

| Atom | Outcome |
|---|---|
| `supervisory_authority` | `named_in_article_27_4` |
| `data_subject` | `named_in_article_27_4` |
| `other_addresser` | `not_named_not_excluded` |

**Citation lists.**

- `final_citations(Query, CitationList)`: 3 facts, as in section 4.
- `referral_citation(Key, cite(eu_reg_2016_679_art_27_4))`: 2 facts.

There are no numeric thresholds, periods or dates, so no `constant_value/2` is needed.

### 6.2 Rules / requirements (THE LIMBS)

Each step is `step(Query, StepNumber, Profile, StepStatus)`, with `StepStatus` one of `passed`, `decides(Outcome)`, `open_absence(Key)` or `open_judgement(Key)`. The clauses of a step are mutually exclusive, and the outcome is in the head.

**Step 1, all queries (`representative_requirement`).**
- absent: `open_absence(representative_requirement)`;
- present: the route from `requirement_outcome/2`.

**Step 2, all queries (`representative_designated`).**
- absent: `open_absence(representative_designated)`;
- `false`: `decides(no_representative_designated)`;
- `true`: `passed`.

**Establishment check.**
- **Step 3 (`representative_member_state`):**
  - absent: `open_absence(representative_member_state)`;
  - `not_in_a_member_state`: `decides(not_established_in_a_member_state)`;
  - a Member State atom: `passed`.
- **Step 4 (`data_subject_member_states`):**
  - absent: `open_absence(data_subject_member_states)`;
  - present: deduplicate with `sort/2`, then take one of two disjoint clauses:
    - `member/2` of the representative's atom gives `decides(established_in_a_member_state_of_the_data_subjects)`;
    - `formalize_lib:not_member/2` gives `decides(not_established_in_a_member_state_of_the_data_subjects)`.

**Mandate check, step 3.** These are disjoint clauses in this order:
1. `mandate_covers_supervisory_authorities` is `false`.
2. Supervisory not false, and `mandate_covers_data_subjects` is `false`.
3. Neither of those false, and `mandate_covers_all_issues_related_to_processing` is `false`.

Each of (1) to (3) gives `decides(mandate_does_not_meet_article_27_4)`. With none false, the remaining clauses are:
- the first absent key in that order gives `open_absence(Key)`;
- all present and all-issues `unsure` gives `open_judgement(mandate_covers_all_issues_related_to_processing)`;
- all three `true` gives `decides(mandate_meets_article_27_4)`.

"Not false" is a two- or three-clause helper `not_false(Profile, Key)`: absent, `true`, or (for the judgement key) `unsure`. These clauses are disjoint and never use negation of a goal that could bind.

**Addressable by.**
- **Step 3 (`issue_related_to_processing`):**
  - absent: `open_absence`;
  - `false`: `decides(outside_article_27_4)`;
  - `unsure`: `open_judgement(issue_related_to_processing)`;
  - `true`: `passed`.
- **Step 4 (`addresser`):**
  - absent: `open_absence(addresser)`;
  - present: `decides(Outcome)` from `addresser_outcome/2`.

**Walk.** `walk(Query, Step, Profile, Remembered, Result, Citations)` uses `Remembered` (`none` or `judgement(Key)`) and the shared walker in `kernel.clausal`. It applies:
- HOW A LADDER IS READ, rules (i) to (iv);
- THE FINAL ANSWER: the LEGAL_ACTION atom chosen by the deciding step number (1 or 2 gives `article_27_5_not_reached` with `[]`; 3 or 4 gives `legal_action_not_barred` with the FINAL CITATIONS);
- OPEN_TEXTURED: `needs_legal_review(open_textured(Key, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on(Pairs)])` with `[]`.

**PAIRS.** `relied_pairs(Query, Profile, Pairs)`: for each `contract_key/3` in position order that the query reads and that is present, `Key-Value`. It is built by recursion over the ordered key facts, with one present clause and one absent clause per key.

**Referral rows (stated minimum, `referrals:` block).**
- Mandate check: `inputs` = `representative_requirement`, `representative_designated`, `mandate_covers_supervisory_authorities`, `mandate_covers_data_subjects`, `mandate_covers_all_issues_related_to_processing`. All five are always present when the row fires, so PAIRS = `[representative_requirement-required, representative_designated-true, mandate_covers_supervisory_authorities-true, mandate_covers_data_subjects-true, mandate_covers_all_issues_related_to_processing-unsure]`.
- Addressable by: `inputs` = `representative_requirement`, `representative_designated`, `issue_related_to_processing`, `addresser`. PAIRS = `[representative_requirement-required, representative_designated-true, issue_related_to_processing-unsure, addresser-<as given>]`.
- The establishment check never refers. `data_subject_member_states` never appears in PAIRS.

**Input check (step 0, `gdpr_representative_in_the_union_input_problems/2`).** All of it is guarded by disjoint clauses, with no cut and no raise.

1. **Profile shape.**
   - Unbound, a partial list, or a non-list gives `[wrong_type(profile)]`.
   - A list with an unbound element, or with an element not `attribute(_, _)`, gives `[wrong_type(profile)]` alone.
   - A key that is a non-ground compound gives `[wrong_type(profile)]`.
2. **Contract keys.** For each contract key in position order, occurrences are counted by `==`:
   - 0 occurrences: nothing;
   - 2 or more: `duplicate_key(Key)`, and the values are not read;
   - exactly 1: `wrong_type(Key)` when the value is non-ground or not of its type.
3. **Types.** Judgement keys take `true`, `false` or `unsure`. Crisp keys take `true` or `false` (`unsure` is `wrong_type`). Enumeration keys take their atom tables. The list key must be a proper, non-empty, ground list whose every item is a `member_state_atom`.
4. **Unknown keys.** Each key not identical (`==`) to one of the nine gives `unknown_key(Key)` once, in order of first occurrence, with the value never checked. Variables are compared by identity, so two distinct variables are two keys.
5. **Result.** Problems are appended in the order above; a well-formed profile gives `Problems = []`.

Every query's step 0 calls this check. When the problems are non-empty, the query returns `input_problems(Problems)` with `[]`, and the clauses are disjoint on `Problems = []` versus `Problems = [_|_]`.

**Checklist requirement.** `requirement(RequirementId, Profile, Status, Citation)` is defined for the three RequirementIds (the query names) and used by `gdpr_representative_in_the_union_checklist/2` via `eval_requirements/4`. `Status` is the query RESULT and `Citation` is its CITATIONS list. No requirement body aggregates another.

### 6.3 Verdict atoms of this slice

This slice owns all the atoms of section 2. It owns no others.

### 6.4 Predicates SHARED via kernel.clausal

These are the only predicates in `kernel.clausal`.

- `kernel_attribute_list(Profile)`: the shape test of an attribute list (proper list, every element `attribute(Key, Value)` with no unbound element, no non-ground compound key). Used by the slice's input check and by the facade before any decide.
- `kernel_walk_step(StepStatus, Remembered, Continuation)`: the generic ladder-walk transition (passed; decides; open by absence; open by judgement remembered first only). The slice supplies the steps, the deciding-step number and the citations.

No statutory value lives in the kernel. `parameters.clausal` stays a stub with no figures: this order has no numeric parameters.

### 6.5 Tests (per rule, `tests/`)

Each rule gets a positive/negative pair over the same profile, with `findall` + `length(_, 1)` on every query to enforce the one-solution count. The cases are:

- **Step 1:** the 5 requirement atoms, plus absent.
- **Step 2:** true, false and absent.
- **Establishment check:**
  - `not_in_a_member_state` with any list;
  - the representative in the list, the list with repeats, the representative not in the list;
  - an absent list, behind an absent Member State (only `representative_member_state` named).
- **Mandate check:**
  - each single false element with the others absent or unsure;
  - first-absent ordering;
  - unsure with all others true (the referral);
  - unsure with supervisory absent gives `indeterminate([mandate_covers_supervisory_authorities])`.
- **Addressable by:**
  - the issue false with the addresser absent gives `outside_article_27_4`;
  - the issue unsure with the addresser absent gives `indeterminate([addresser])`;
  - the issue unsure with `other_addresser` gives `needs_legal_review` with 4 pairs;
  - each addresser atom.
- **Input check:**
  - a duplicate key with equal values;
  - unsure on a crisp key;
  - an EEA name (`norway`) in the list;
  - `[]` list, partial list, unbound value;
  - a status compound for `representative_requirement`;
  - two distinct variable keys, and one variable key used twice;
  - an unbound profile, `attribute(foo(_), x)`, and a non-attribute element.
- **LEGAL_ACTION and CITATIONS** at every deciding step.

**Property runs** via `validate_props`: `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3` (every `legal_action_not_barred` answer cites Art 27(5)), and `prop_missing_key_coverage/3` over the nine keys.

## 7. Planned reuse (manifest `uses:`)

- **`formalize_lib`:** `profile_get/3`, `profile_has/2`, `profile_lacks/2` (step reads; only after the input check has excluded duplicates and unbound values), `not_member/2` (set non-membership in step 4), `eval_requirements/4` (checklist), and `attribute/2`, `item/3` (constructors).
  - `check_tri/4` and `check_tri_neg/4` are NOT used, and are not cloned. Their `unknown` status does not carry the referral semantics, so judgement steps match the stated atom in the step head instead.
- **`kit/query_combinators`:** `what_if/5` (facade what-if, closure `decide_gdpr_representative_in_the_union`).
- **`validate_props`:** `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`.
- **Not used, and why:**
  - `kit/compliance_lib`: its deny-overrides modality lattice would turn `not_named_not_excluded` into a permission or prohibition, which reading (9) forbids.
  - `country`: its alpha-3 atoms are not the contract's atoms (see NOTES S3).
  - `deadline_lib`, `date_time`, `rolling_window`, `currency_vocab`, `vat_category`: no dates, money, plans or currency in this order.
- **Family backbone (`_common`, deontic):** no predicate is imported. The ladder walker stays in `kernel.clausal` and is noted in NOTES as a candidate for promotion to the kit.
