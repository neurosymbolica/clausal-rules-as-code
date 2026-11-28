# SIGNATURE — eu/data_act_interoperability_smart_contracts

## Public query surface (summary)

### Contract queries (the called contract; arity three, no date argument)

- `data_space_participant_requirements_status(Profile, Result, Citations)`
- `smart_contract_essential_requirements_status(Profile, Result, Citations)`
- `smart_contract_conformity_duties_status(Profile, Result, Citations)`
- `data_act_interoperability_smart_contracts_input_problems(Profile, Problems)`

### Facade (query type #2, eligibility)

- `decide_data_act_interoperability_smart_contracts(Profile, data_act_interoperability_smart_contracts_verdict(Status, Citations))`
- `data_act_interoperability_smart_contracts_status(Profile, Status)`
- `data_act_interoperability_smart_contracts_checklist(Profile, Checklist)`
- `data_act_interoperability_smart_contracts_what_if(Profile, Key, Value, Status)`

The facade's eligibility Status is a mapping of query (B). It is never an independent rule.

### Determinism and totality

- Every public predicate yields EXACTLY ONE solution for every Profile term, including unbound terms, partial lists and garbage. A duplicated correct answer counts as wrong.
- No predicate fails or raises.
- Clauses are cut-free, with no `->` and no `*->`. Ground statuses are folded into clause heads, one clause per disjoint route.

### Imported figures

There are no numeric thresholds. The single statutory value (the application date) is owned by the slice and is documentary only.

## Verdict STATUS atoms (replacing placeholder required/permitted/not_applicable)

**Contract RESULT atoms (final):**

- (A) and (B): `essential_requirements_met`, `essential_requirements_not_met`, `not_applicable`.
- (C): `conformity_duties_met`, `conformity_duties_not_met`, `not_applicable`.

**Non-final status compounds (all queries; the bare atom `indeterminate` is NEVER written):**

- `input_problems(Problems)`.
- `indeterminate([Key])`.
- `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`.
  - An optional trailing `provenance(Clause, Citations)` element may follow.
  - `Pairs` holds the `Key-Value` terms of the query's present keys, in its decision order, unsure ones included.

**Problem terms:** `duplicate_key(Key)`, `wrong_type(Key)`, `unknown_key(Key)`, `wrong_type(profile)`.

**Facade eligibility STATUS** (from query B; labels `labels(eligible, indeterminate, ineligible)` for assess/6):

| Query (B) result | Facade STATUS |
|---|---|
| `essential_requirements_met` | `eligible` |
| `essential_requirements_not_met` | `ineligible` |
| `not_applicable` | `not_applicable` |
| `indeterminate([Key])` | `indeterminate([Key])` |
| `needs_legal_review(...)` | `needs_legal_review(...)` (unchanged) |
| `input_problems(...)` | `input_problems(...)` (unchanged) |

The atoms `true` / `false` are never pinned in verdict_vocabulary or root_exports.

## Profile keys (thirty, in root_exports / input_contract / decision order)

J = judgement (`true` | `false` | `unsure`). B = boolean (`true` | `false`). All values are bare atoms, read only with `profile_get/3`. There are no numeric or date keys.

| # | Key | Type | Read by |
|---|---|---|---|
| 1 | `participant_in_data_space` | J | A |
| 2 | `participant_offers_data_or_data_services_to_other_participants` | B | A |
| 3 | `dataset_sufficiently_described` | J | A |
| 4 | `dataset_description_presumed_in_conformity` | B | A |
| 5 | `data_structures_description_publicly_available` | B | A |
| 6 | `data_structures_description_consistent` | J | A |
| 7 | `data_structures_description_presumed_in_conformity` | B | A |
| 8 | `access_means_sufficiently_described` | J | A |
| 9 | `access_means_description_presumed_in_conformity` | B | A |
| 10 | `participant_uses_automated_agreement_execution_tools` | B | A |
| 11 | `automated_execution_interoperability_means_provided` | B | A |
| 12 | `automated_execution_interoperability_presumed_in_conformity` | B | A |
| 13 | `program_is_smart_contract` | J | B, C |
| 14 | `smart_contract_used_to_execute_agreement_to_make_data_available` | B | B, C |
| 15 | `responsible_person_identified` | B | C |
| 16 | `conformity_assessment_performed` | B | C |
| 17 | `access_control_mechanisms_designed` | B | B, C |
| 18 | `very_high_degree_of_robustness` | J | B, C |
| 19 | `robustness_and_access_control_presumed_in_conformity` | B | B, C |
| 20 | `termination_mechanism_exists` | B | B, C |
| 21 | `internal_reset_stop_or_interrupt_functions_included` | B | B, C |
| 22 | `termination_and_interruption_safe` | J | B, C |
| 23 | `safe_termination_presumed_in_conformity` | B | B, C |
| 24 | `archiving_of_transactional_data_logic_and_code_possible` | B | B, C |
| 25 | `data_archiving_presumed_in_conformity` | B | B, C |
| 26 | `access_control_rigorous_at_governance_and_contract_layers` | J | B, C |
| 27 | `rigorous_access_control_presumed_in_conformity` | B | B, C |
| 28 | `consistent_with_data_sharing_agreement_terms` | J | B, C |
| 29 | `consistency_presumed_in_conformity` | B | B, C |
| 30 | `eu_declaration_of_conformity_issued` | B | C |

## Citation-key atoms (citation_vocabulary; canonical lexicon scheme; never shortened)

- Art 2 definitions: `eu_reg_2023_2854_art_2_39`, `eu_reg_2023_2854_art_2_40`, `eu_reg_2023_2854_art_2_42`, `eu_reg_2023_2854_art_2_43`.
- Art 33: `eu_reg_2023_2854_art_33_1`, `eu_reg_2023_2854_art_33_1_a`, `eu_reg_2023_2854_art_33_1_b`, `eu_reg_2023_2854_art_33_1_c`, `eu_reg_2023_2854_art_33_1_d`, `eu_reg_2023_2854_art_33_3`, `eu_reg_2023_2854_art_33_8`.
- Art 36: `eu_reg_2023_2854_art_36_1`, `eu_reg_2023_2854_art_36_1_a`, `eu_reg_2023_2854_art_36_1_b`, `eu_reg_2023_2854_art_36_1_c`, `eu_reg_2023_2854_art_36_1_d`, `eu_reg_2023_2854_art_36_1_e`, `eu_reg_2023_2854_art_36_2`, `eu_reg_2023_2854_art_36_3`, `eu_reg_2023_2854_art_36_4`, `eu_reg_2023_2854_art_36_9`.
- Art 50: `eu_reg_2023_2854_art_50_t2`.

Each carries its unit id (for example `32023R2854#art36_p1_a`) and the pinned sha256s in `citations.clausal`.

## Public predicates (one line each)

### Contract queries

- `data_space_participant_requirements_status(Profile, Result, Citations)`: Art 33(1)(a)-(d) essential requirements of a data-space participant, with the Art 33(3)/(8) presumptions.
  - Result is `essential_requirements_met`, `essential_requirements_not_met`, `not_applicable` or a status compound.
  - Cites `eu_reg_2023_2854_art_33_1`, `_33_1_a`..`_33_1_d`, `_33_3`, `_33_8`.
- `smart_contract_essential_requirements_status(Profile, Result, Citations)`: Art 36(1)(a)-(e) essential requirements of a smart contract, with the Art 36(4)/(9) presumptions and Art 2(39).
  - Cites `eu_reg_2023_2854_art_2_39`, `_36_1`, `_36_1_a`..`_36_1_e`, `_36_4`, `_36_9`.
- `smart_contract_conformity_duties_status(Profile, Result, Citations)`: Art 36(2) conformity assessment and EU declaration of conformity, read with Art 36(3), Art 36(1) and Art 2(39).
  - Result is `conformity_duties_met`, `conformity_duties_not_met`, `not_applicable` or a status compound.
  - Cites `eu_reg_2023_2854_art_36_2`, `_36_3` (plus `_2_39`, `_36_1` on not_applicable).
- `data_act_interoperability_smart_contracts_input_problems(Profile, Problems)`: the input check against the typed input_contract. Gives the bare Problems list (`[]` if well-formed), in contract-key order then first-occurrence order. Never fails or raises.

### Facade

- `decide_data_act_interoperability_smart_contracts(Profile, Verdict)`: Verdict is `data_act_interoperability_smart_contracts_verdict(Status, Citations)`.
  - Status is the eligibility mapping of `smart_contract_essential_requirements_status/3`.
  - Citations are that query's Citations (Art 36(1), (4), (9), Art 2(39)).
- `data_act_interoperability_smart_contracts_status(Profile, Status)`: the Status component of the decide verdict alone (`eligible` / `ineligible` / `not_applicable` / status compound). Citations as above.
- `data_act_interoperability_smart_contracts_checklist(Profile, Checklist)`: the cited explanatory checklist built with `assess/6`.
  - It covers requirement ids `scope_smart_contract` (Art 2(39), Art 36(1)) and `art_36_1_a`, `art_36_1_b`, `art_36_1_c`, `art_36_1_d`, `art_36_1_e`.
  - Each item is `item(Id, met | unmet(Reason) | unknown(Keys), cite(Key))`.
  - It explains the verdict and never overrides it.
- `data_act_interoperability_smart_contracts_what_if(Profile, Key, Value, Status)`: the facade Status after overriding Key with Value. Implemented with `what_if/5` from kit/query_combinators, using the closure `data_act_interoperability_smart_contracts_status`. Citations as the decide verdict.

### Fixtures (fixtures.clausal)

- `data_act_interoperability_smart_contracts_fixture(Name, Profile)`: named profiles for every limb.
- `data_act_interoperability_smart_contracts_fixture_expected(Name, Query, Result, Citations)`: the expected answer for each fixture and query.

### Result constructors (exported, never called as queries)

`input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`.

## Package layout (unchanged): kernel -> citations -> parameters -> data_act_interoperability_smart_contracts -> queries -> fixtures -> facade

### kernel.clausal (shared floor; only what the slice and the facade both need)

**Input-contract table.** `data_act_interoperability_smart_contracts_key_type(Key, judgement | boolean)` holds thirty facts in contract order.

**Input check.** `data_act_interoperability_smart_contracts_input_problems/2` (the only implementation):

- Attribute-list recogniser: a proper list whose every element is `attribute(Key, Value)` with a bound element. Anything else gives `[wrong_type(profile)]`.
- For each contract key in order:
  - `duplicate_key(Key)` if it occurs at least twice; values are not read.
  - Else `wrong_type(Key)` if the value is outside its type. This covers an unbound value, `unsure` for a boolean, `attested(...)`, strings and numbers.
- Then `unknown_key(Key)` for each non-contract key, including non-atom and unbound keys reported as given (identity-preserving), once per first occurrence. The occurrence test uses `==`, not unification.
- It is written as total, deterministic first-order clauses with guarded `once/1` where a test could otherwise re-succeed.

**Generic status-rule engine** (domain-independent; flagged in NOTES.md as a kit candidate). It is parameterised by a query identifier and is the rule of THE LIMBS:

- `status_rule_answer(QueryIdentifier, Profile, Result, Citations)` runs the steps (0) to (3).
- `query_decision_keys(QueryIdentifier, Keys)` is supplied by the slice.
- `query_answer(QueryIdentifier, Assignment, Answer)` is supplied by the slice. Assignment is a complete `Key-Value` list; Answer is `answer(FinalResult, Citations)`.
- `query_referral_citation(QueryIdentifier, Key, CitationKey)` is supplied by the slice.
- **Settled:** every completion over the query's own absent keys and unsure judgements gives one Answer. It is computed by bounded enumeration of the open keys of the query, at most 18 open keys.
  - An exact analytic short-cut is planned: three-valued evaluation of the read-once limb formulas (see the slice) plus a pivot test.
  - A property test cross-checks the short-cut against brute-force enumeration on generated profiles with up to 8 open keys.
- **Matters(Key, Fixed):** there exist two completions agreeing on all other open keys (and on Fixed) whose Answers differ.
- **Behind(Key, Other):** (i) Key matters for some but not all values of Other, and (ii) Other matters for every value of Key.
- **Step (2):** the first absent key in decision order that matters and is behind no other absent key gives `indeterminate([Key])`, Citations `[]`.
- **Step (3):** the first unsure judgement in decision order that matters gives `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`, Citations `[]`.
  - Pairs are the present keys of the query in decision order, values as given.
- **Exactly one solution:** selection of 'the first' walks the decision list with mutually exclusive clauses. There is no findall de-duplication of a wrong double answer.

### citations.clausal

- `citation_vocabulary/1` lists the 22 keys above.
- `citation_unit(Key, UnitIdentifier, TextSha256)` carries the pinned provenance (extracted text sha256 `f6f0f149…8c1ef`, units file sha256 `a70c2f28…2eee8`).

### parameters.clausal

This holds no figures: the domain has no thresholds, periods or amounts. It re-exports nothing the slice owns.

### queries.clausal

This holds the three contract query heads. Each delegates to `status_rule_answer/4` with its query identifier, after the input check. Precedence is input check first, then `input_problems(Problems)` with Citations `[]`.

### Facade (package entry)

The facade predicates above, plus the `uses:` manifest wiring.

## SLICE — data_act_interoperability_smart_contracts.clausal

This is the only determination slice. It is self-contained for the Chapter VIII duties and authored from this section alone.

### Value facts owned here (no shared constants file)

- `data_act_interoperability_smart_contracts_application_date_iso('2025-09-12')` (Art 50, second paragraph; cite `eu_reg_2023_2854_art_50_t2`).
  - It is documentary only: no query reads it, and no clock or current date is read.
  - It is converted at a boundary only with `date_string_iso/2`. There is no `date/3` term and no `[Y, M, D]` list.
- There are no numeric thresholds, periods or tables: the law read here sets none.

### Decision-key facts

`query_decision_keys(data_space_participant_requirements, [...])` and its counterparts for `smart_contract_essential_requirements` and `smart_contract_conformity_duties` hold the per-query key lists, exactly in the decision orders of THE LIMBS (12, 15 and 18 keys).

### Rules (one predicate per point; defeasible, cut-free)

**Point unmet.** `point_unmet(PointIdentifier, Assignment)` is the strict conclusion. It is defeated through `not_defeated/3` (formalize_lib), with `presumption_defeater(PointIdentifier, Assignment)` as a guarded `once/1` defeater. The defeater holds when the point's presumption key is true.

**Art 33(1) points:**

- `art_33_1_a`: `dataset_sufficiently_described` false; defeater `dataset_description_presumed_in_conformity` true.
- `art_33_1_b`: `data_structures_description_publicly_available` false or `data_structures_description_consistent` false; defeater `data_structures_description_presumed_in_conformity` true.
- `art_33_1_c`: `access_means_sufficiently_described` false; defeater `access_means_description_presumed_in_conformity` true.
- `art_33_1_d`: `participant_uses_automated_agreement_execution_tools` true and `automated_execution_interoperability_means_provided` false; defeater `automated_execution_interoperability_presumed_in_conformity` true.

**Art 36(1) points:**

- `art_36_1_a`: `access_control_mechanisms_designed` false or `very_high_degree_of_robustness` false; defeater `robustness_and_access_control_presumed_in_conformity`.
- `art_36_1_b`: `termination_mechanism_exists` false or `internal_reset_stop_or_interrupt_functions_included` false or `termination_and_interruption_safe` false; defeater `safe_termination_presumed_in_conformity`.
- `art_36_1_c`: `archiving_of_transactional_data_logic_and_code_possible` false; defeater `data_archiving_presumed_in_conformity`.
- `art_36_1_d`: `access_control_rigorous_at_governance_and_contract_layers` false; defeater `rigorous_access_control_presumed_in_conformity`.
- `art_36_1_e`: `consistent_with_data_sharing_agreement_terms` false; defeater `consistency_presumed_in_conformity`.

**Requirements unmet.** `requirements_unmet(Assignment)` holds when some Art 36(1) point is unmet and not defeated. It is guarded with `once/1` so that two failing points give one answer.

### Outcome rule `query_answer/3` (complete assignments only; one clause per disjoint limb, ground answer in the head)

**Query (A), data_space_participant_requirements:**

- (A.1) `participant_in_data_space` false or `participant_offers_data_or_data_services_to_other_participants` false gives `answer(not_applicable, [cite(eu_reg_2023_2854_art_33_1)])`.
- (A.2) Otherwise, some Art 33(1) point unmet and not defeated gives `answer(essential_requirements_not_met, A_CITES)`.
- (A.3) Otherwise `answer(essential_requirements_met, A_CITES)`.
- A_CITES = [art_33_1, art_33_1_a, art_33_1_b, art_33_1_c, art_33_1_d, art_33_3, art_33_8], each as `cite(eu_reg_2023_2854_...)`.

**Query (B), smart_contract_essential_requirements:**

- (B.1) `program_is_smart_contract` false or `smart_contract_used_to_execute_agreement_to_make_data_available` false gives `answer(not_applicable, [cite(eu_reg_2023_2854_art_2_39), cite(eu_reg_2023_2854_art_36_1)])`.
- (B.2) Otherwise `requirements_unmet` gives `answer(essential_requirements_not_met, B_CITES)`.
- (B.3) Otherwise `answer(essential_requirements_met, B_CITES)`.
- B_CITES = [art_36_1, art_36_1_a .. art_36_1_e, art_36_4, art_36_9].

**Query (C), smart_contract_conformity_duties:**

- (C.1) Either scope key false, or `responsible_person_identified` false, gives `answer(not_applicable, [cite(eu_reg_2023_2854_art_2_39), cite(eu_reg_2023_2854_art_36_1), cite(eu_reg_2023_2854_art_36_2)])`.
- (C.2) Otherwise `conformity_assessment_performed` false gives `conformity_duties_not_met`.
- (C.3) Otherwise not `requirements_unmet` and `eu_declaration_of_conformity_issued` false gives `conformity_duties_not_met`.
- (C.4) Otherwise `requirements_unmet` and the declaration issued true gives `conformity_duties_not_met`.
- (C.5) Otherwise `conformity_duties_met`.
- C_CITES = [cite(eu_reg_2023_2854_art_36_2), cite(eu_reg_2023_2854_art_36_3)] for C.2 to C.5.
- Disjointness: C.3/C.4/C.5 partition on (requirements_unmet, declaration). The result is met exactly when requirements_unmet differs from the declaration value.

### Referral citations `query_referral_citation/3`

**Query (A):**

- `participant_in_data_space` gives `eu_reg_2023_2854_art_33_1`.
- `dataset_sufficiently_described` gives `eu_reg_2023_2854_art_33_1_a`.
- `data_structures_description_consistent` gives `eu_reg_2023_2854_art_33_1_b`.
- `access_means_sufficiently_described` gives `eu_reg_2023_2854_art_33_1_c`.

**Queries (B) and (C):**

- `program_is_smart_contract` gives `eu_reg_2023_2854_art_2_39`.
- `very_high_degree_of_robustness` gives `eu_reg_2023_2854_art_36_1_a`.
- `termination_and_interruption_safe` gives `eu_reg_2023_2854_art_36_1_b`.
- `access_control_rigorous_at_governance_and_contract_layers` gives `eu_reg_2023_2854_art_36_1_d`.
- `consistent_with_data_sharing_agreement_terms` gives `eu_reg_2023_2854_art_36_1_e`.

### Facade requirement predicate (for assess/6)

`requirement(RequirementIdentifier, Profile, Status, Citation)`, with RequirementIdentifier FIRST. Each requirement has exactly three mutually exclusive clauses (met / unmet / unknown) over the profile:

- A presumption key true gives `met`.
- A point key false with the presumption false gives `unmet(Reason)`.
- Otherwise, with absent or unsure keys, gives `unknown(Keys)`.

The kit aggregates. The open-textured judgements are handed to the user: `unsure` is unknown, never a crisp test.

### Verdict atoms of the slice

- `essential_requirements_met`, `essential_requirements_not_met`, `not_applicable`.
- `conformity_duties_met`, `conformity_duties_not_met`.
- Facade: `eligible`, `ineligible`.

### Shared with another slice

None: there is only one slice. The status-rule engine, key-type table and input check live in kernel.clausal because queries.clausal and the facade use them too.

### Per-rule tests, checklist, verdict (in the slice's test file)

- One positive and one paired negative test per limb (A.1-A.3, B.1-B.3, C.1-C.5) and per point defeater.
- BEHIND cases:
  - A point key and its presumption both absent, with another point open (for example `termination_mechanism_exists` and `safe_termination_presumed_in_conformity` absent): the presumption is named.
  - Absent keys made irrelevant by a settled scope key are never named.
- Referral cases, with Pairs in decision order and unsure values included.
- Citation-only keys never named.
- Counting tests use `findall` + `length(Answers, 1)` for every query on every fixture.

## Seven test modes

1. **load**: modules load and exports resolve.
2. **unit/limb**: per-limb positive and negative tests.
3. **status-rule**: indeterminate, BEHIND and referral.
4. **input-check**:
   - duplicate beats wrong_type;
   - unknown keys in first-occurrence order;
   - non-atom and unbound keys as given;
   - unbound/partial profile;
   - unbound value;
   - `attested(...)`;
   - `unsure` on a boolean.
5. **counting/determinism**: exactly one solution everywhere.
6. **properties**: via validate_props.
   - `prop_totality`, `prop_determinism`, `prop_citation_complete` (every cite in citation_vocabulary, `bad_citation/1`), `prop_missing_key_coverage`.
   - `prop_monotone` over presumption keys: setting a presumption true never turns met into not_met.
   - Analytic-versus-brute-force agreement of the status engine.
7. **fixtures/golden**: every fixture against its expected answer, plus facade mapping and what_if checks.

## Planned reuse (manifest `uses:`)

- `formalize_lib`:
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_keys/2`;
  - `check_tri/4`, `check_true/4`, `check_false/4`;
  - `not_defeated/3` (defeasible presumption defeaters);
  - `memberd/2`, `not_member/2`, `missing_keys/3`;
  - `assess/6`, `labels/3`, `item/3`, `unmet/1`, `unknown/1`, `attribute/2`.
  - The `met` vocabulary atom.
  - No hand-rolled `check_tri` or `eval_requirements` clone (C15/R1).
- `kit/query_combinators`: `what_if/5` (closure `data_act_interoperability_smart_contracts_status`) for `data_act_interoperability_smart_contracts_what_if/4`; `diff_checklists/3` for what_if explanation tests.
- `validate_props`: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `prop_monotone/5`, `bad_citation/1`.
- `library(datetime)`: `date_string_iso/2`, only at the documentary application-date boundary.
- **Not used, and why:**
  - `kit/compliance_lib`: its deny-overrides modality lattice does not express the contract's fixed RESULT atoms and status rule.
  - `kit/deadline_lib`, `kit/rolling_window`: no periods, windows or plans.
  - `currency_vocab`, `vat_category`, `country`: no money, VAT or country keys.
- **Family backbone (`_common`, deontic):** the shared result-constructor declarations, if provided. Otherwise they are declared locally in kernel.clausal.
- **Local, flagged as a kit candidate in NOTES.md S3:** the the first-missing-key rule status-rule engine.
