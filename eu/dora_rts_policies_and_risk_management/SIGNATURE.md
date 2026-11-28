# SIGNATURE — eu/dora_rts_policies_and_risk_management

## Public query surface

The surface is the three contract queries plus the input check (non-negotiable names), wrapped by the scaffold facade.

- **Every call yields exactly ONE solution.** This is done by disjoint clause guards, cut-free, with no `->`. Ground outputs are folded into clause heads (C17).
- **Every predicate is total.** Every PROFILE term, an unbound one included, gets an answer.
- **No imported figures.** Articles 1 to 3 contain no numeric threshold, period or money figure.

## Verdict STATUS atoms (replacing the placeholders `required`, `permitted`, `not_applicable`)

Final answers:

- `required(DUTIES)` — compound of arity 1, DUTIES a non-empty list in duty order;
- `complete`;
- `incomplete`;
- `none_outstanding`;
- `outstanding(DUTIES)` — compound of arity 1, DUTIES a non-empty list in duty order;
- `simplified_framework_entity`.

Status compounds (never final; CITATIONS `[]`):

- `indeterminate([KEY])` — exactly one bare key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])` — optionally followed by one unscored `provenance(CLAUSE, CITATIONS)`.
- `input_problems(PROBLEMS)` — PROBLEMS made of `duplicate_key/1`, `wrong_type/1` and `unknown_key/1`.

Facade-only atoms:

- checklist decision labels `labels(complete, undecided, incomplete)`;
- compliance verdicts `permitted`, `not_permitted(DUTIES)`;
- the action atoms of the compliance check:
  - `declare_duties_complete`;
  - `declare_duty_performed(DUTY)`.

The atoms `true`, `false` and `unsure` are values only. `true` and `false` are never pinned in verdict_vocabulary or root_exports.

## Profile keys (root_exports and input_contract order)

PROFILE is `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`. There are no numeric keys and no date keys.

The gate (CRISP fact, type `boolean` = the atoms `true` or `false`):

1. `financial_entity_is_article_16_1_entity`

The judgement keys (type `one_of boolean or unsure`):

2. `size_risk_profile_and_complexity_taken_into_account`
3. `ict_security_policies_embedded_in_ict_risk_management_framework`
4. `security_policies_ensure_security_of_networks`
5. `security_policies_contain_safeguards_against_intrusions_and_data_misuse`
6. `security_policies_preserve_availability_authenticity_integrity_and_confidentiality_of_data`
7. `security_policies_guarantee_accurate_and_prompt_data_transmission`
8. `security_policies_aligned_to_information_security_objectives`
9. `security_policies_indicate_date_of_management_body_approval`
10. `security_policies_contain_indicators_and_measures_for_implementation_and_exceptions`
11. `security_policies_specify_staff_responsibilities_for_ict_security`
12. `security_policies_specify_consequences_of_staff_non_compliance`
13. `security_policies_list_documentation_to_be_maintained`
14. `security_policies_specify_segregation_of_duties_arrangements`
15. `security_policies_consider_leading_practices_and_standards`
16. `security_policies_identify_roles_for_development_implementation_and_maintenance`
17. `security_policies_reviewed_in_accordance_with_article_6_5`
18. `security_policies_take_material_changes_into_account`
19. `ict_risk_management_policies_and_procedures_developed_documented_and_implemented`
20. `risk_management_policies_indicate_approval_of_risk_tolerance_level`
21. `risk_management_policies_contain_risk_assessment_procedure_and_methodology`
22. `risk_management_policies_contain_risk_treatment_procedure`
23. `risk_management_policies_contain_residual_risk_provisions`
24. `risk_management_policies_contain_risk_monitoring_provisions`
25. `risk_management_policies_contain_process_for_strategy_changes`
26. `risk_treatment_procedure_ensures_monitoring_of_treatment_effectiveness`
27. `risk_treatment_procedure_ensures_assessment_of_risk_tolerance_attainment`
28. `risk_treatment_procedure_ensures_assessment_of_corrective_actions`

## Citation-key atoms (citation_vocabulary; canonical lexicon scheme)

The gate:

- `eu_reg_2022_2554_art_16_1`

The four fixed citations:

- `eu_reg_2024_1774_art_1`
- `eu_reg_2024_1774_art_2_1`
- `eu_reg_2024_1774_art_2_2`
- `eu_reg_2024_1774_art_3`

The point keys:

- Art 2(1): `eu_reg_2024_1774_art_2_1_a`, `eu_reg_2024_1774_art_2_1_b`, `eu_reg_2024_1774_art_2_1_c`, `eu_reg_2024_1774_art_2_1_d`
- Art 2(2): `eu_reg_2024_1774_art_2_2_a` through `eu_reg_2024_1774_art_2_2_k` (one key per letter a to k)
- Art 3, first paragraph: `eu_reg_2024_1774_art_3_a` through `eu_reg_2024_1774_art_3_f` (one key per letter a to f)
- Art 3, second paragraph: `eu_reg_2024_1774_art_3_a_run2`, `eu_reg_2024_1774_art_3_b_run2`, `eu_reg_2024_1774_art_3_c_run2`

The grounds of reading (2) and reading (13) are documented in NOTES.md only and are never returned in CITATIONS: DORA Art 15, DORA Art 4(1) and RTS Art 28(1). No shortened atom is ever invented.

## Public predicates

Contract queries:

- `rts_policies_and_risk_management_duties_required(Profile, Result, Citations)`: steps R0, R-G1, R-G2, R1. It reads the gate only and gives `required(AllTwentySevenDuties)` with the fixed citations. Citation: RTS Art 1, Art 2(1), Art 2(2), Art 3, and DORA Art 16(1).
- `rts_policies_and_risk_management_duties_complete(Profile, Result, Citations)`: steps S0, S-G1, S-G2, S1 (any false gives `incomplete`), S2 (first absent duty key), S3 (first unsure gives `needs_legal_review`), S4 (`complete`). Citation: fixed four, and DORA Art 16(1).
- `rts_policies_and_risk_management_duties_outstanding(Profile, Result, Citations)`: steps M0, M-G1, M-G2, M1 (first absent duty key, even when a key is false), M2 (first unsure), M3 (`none_outstanding` with the fixed citations, or `outstanding(Failing)` citing each failing duty's own key). Citation: per-duty point keys, and DORA Art 16(1).
- `dora_rts_policies_and_risk_management_input_problems(Profile, Problems)`: THE INPUT CHECK, with exactly one solution and never raising. Citation: none (form check).

Facade (scaffold names kept):

- `decide_dora_rts_policies_and_risk_management(Profile, Verdict)`: Verdict is `dora_rts_policies_and_risk_management_verdict(Status, Citations)`, with Status and Citations exactly those of `rts_policies_and_risk_management_duties_complete`. This is the eligibility verdict (#2). Citation: as `duties_complete`.
- `dora_rts_policies_and_risk_management_status(Profile, Status)`: the Status of the decide predicate only. Citation: as `duties_complete`.
- `dora_rts_policies_and_risk_management_checklist(Profile, Assessment)`:
  - Assessment is `assessment(Subject, Decision, Checklist)` from formalize_lib `assess/6`, over the twenty-seven duty ids in duty order, with `labels(complete, undecided, incomplete)`.
  - Each item is `item(Duty, Status, cite(PointKey))`, met items included. This is the justification (#7).
  - For a gate-true profile, Checklist is `[item(article_16_1_gate, met, cite(eu_reg_2022_2554_art_16_1))]` and Decision is `simplified_framework_entity`.
  - Citation: each duty's point key.
- `dora_rts_policies_and_risk_management_what_if(Profile, Key, Value, Verdict)`: kit.query_combinators `what_if/5` with the closure `decide_dora_rts_policies_and_risk_management`, giving the verdict after setting Key to Value. Citation: as decide.
- `dora_rts_policies_and_risk_management_compliance_check(Profile, Action, Verdict)`: the compliance check (#13). Its verdicts:
  - Input problems first, then the gate, in the same steps as the contract queries.
  - `declare_duties_complete` is `permitted` when `duties_complete` gives `complete`.
  - It is `not_permitted(Outstanding)` when `duties_outstanding` gives `outstanding(Outstanding)`.
  - `declare_duty_performed(Duty)` is `permitted` when that duty's key is `true` and `not_permitted([Duty])` when it is `false`.
  - Otherwise the status compound of the underlying query is passed through, or `simplified_framework_entity`.
  - An unknown Action gives `input_problems([unknown_key(Action)])`.
  - Citation: as the underlying query.
- `dora_rts_policies_and_risk_management_fixture(Name, Profile)`: named fixtures, one clause each:
  - `article_16_1_entity`
  - `gate_absent`
  - `all_performed`
  - `one_failing_network_security`
  - `failing_and_absent`
  - `unsure_review`
  - `absent_before_unsure`
  - `second_paragraph_failing`
  - `duplicate_and_unknown_keys`
  - `not_an_attribute_list`

Result constructors (exported, never called as queries): `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Planned reuse (manifest `uses:`)

- **formalize_lib**:
  - `profile_get/3` (sole profile reader, presence then value);
  - `check_tri/4` (checklist item status for true, false and absent; `unsure` is shown as unknown on the checklist only);
  - `assess/6` with the local `requirement/4` closure (RequirementId first);
  - `not_defeated/3` (the gate as the defeater of every duty);
  - `item/3`, `unknown/1`, `unmet/1`, `labels/3`, `assessment/3`, `attribute/2`.
- **kit.query_combinators**: `what_if/5`.
- **validate_props** (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`.
- **Not used, with reason**:
  - kit.compliance_lib: every norm is an obligation and THE LIMBS fix the verdict.
  - kit.deadline_lib, kit.rolling_window and library(datetime): no time.
  - currency_vocab, vat_category, country: not relevant.

## Idioms

### Defeasible structure

The structure is cut-free, with a guarded `once/1` defeater.

- A duty applies as follows:
  - `duty_applies(Duty, Profile) :- duty_entry(_, Duty, _, _), not_defeated(Duty, Profile, gate_defeats).`
  - `gate_defeats(_, Profile) :- once(profile_get(Profile, financial_entity_is_article_16_1_entity, true)).`
- `once/1` wraps only the ground lookup, so the defeater answers once.

### Open texture

Open-textured judgement is handed to the user (`unsure`) and then to a lawyer (`needs_legal_review`). No crisp test is invented.

### First-of selection

The first absent key or first unsure key is computed by `findall` over `duty_entry/4` in index order, then a head pattern `[First|_]` in a separate clause. Disjoint routes are guarded by an empty or non-empty list in the clause head.

## Slice: dora_rts_policies_and_risk_management.clausal

This is the only determination slice. It is self-contained for the concept 'duties of RTS Articles 1 to 3 on one financial entity'.

### Statutory VALUE facts owned (in this file, not in parameters.clausal)

- **`duty_entry(Index, Duty, ProfileKey, CitationKey)`**: 27 rows, Index 1 to 27 in DUTY ORDER, exactly the duty table of INTERFACE - THE PROFILE AND THE ATOMS. Rows 1, 2, 18, 25 and 27 are:
  - `duty_entry(1, risk_profile_and_complexity_consideration, size_risk_profile_and_complexity_taken_into_account, eu_reg_2024_1774_art_1).`
  - `duty_entry(2, embedding_of_security_policies, ict_security_policies_embedded_in_ict_risk_management_framework, eu_reg_2024_1774_art_2_1).`
  - `duty_entry(18, ict_risk_management_policies_and_procedures, ict_risk_management_policies_and_procedures_developed_documented_and_implemented, eu_reg_2024_1774_art_3).`
  - `duty_entry(25, monitoring_of_treatment_effectiveness, risk_treatment_procedure_ensures_monitoring_of_treatment_effectiveness, eu_reg_2024_1774_art_3_a_run2).`
  - `duty_entry(27, assessment_of_corrective_actions, risk_treatment_procedure_ensures_assessment_of_corrective_actions, eu_reg_2024_1774_art_3_c_run2).`
  - The referral citation of each judgement key is the CitationKey of its row.
- **`fixed_citations([cite(eu_reg_2024_1774_art_1), cite(eu_reg_2024_1774_art_2_1), cite(eu_reg_2024_1774_art_2_2), cite(eu_reg_2024_1774_art_3)]).`**
- **`gate_key(financial_entity_is_article_16_1_entity).`** and **`gate_citation(cite(eu_reg_2022_2554_art_16_1)).`**
- **`contract_key(Index, Key, Type)`**: 28 rows in root_exports order, Type `fact` for the gate and `judgement` for the rest. This drives the input check and the PAIRS order.
- **`:- constant_value(duty_count, 27).`** This is a structural count used by the totality test. It is not a statutory figure. No other constants exist, because the text has no thresholds or periods.

### Rules / requirements

1. **Input check.**
   - Not an attribute list gives `[wrong_type(profile)]`. This covers an unbound variable, a partial list, an unbound element, and any element that is not `attribute/2`. Tested without binding: var check first, then a proper-list walk.
   - Otherwise, for each contract key in order:
     - `duplicate_key(K)` if it occurs more than once (counted with `==`, values not read);
     - else `wrong_type(K)` if its value is outside its type (an unbound value, a number or a string is outside).
   - Then `unknown_key(K)` for each non-contract key, once, in first-occurrence order. Identity is `==`: distinct variables are distinct keys, and `7` and `7.0` are distinct keys. Values are never checked.
   - The equality helper is local and strictly `==`, never unifying.
2. **Gate.**
   - `true` gives `simplified_framework_entity` with `[cite(eu_reg_2022_2554_art_16_1)]`.
   - Absent gives `indeterminate([financial_entity_is_article_16_1_entity])`.
   - `false` lets the query go on.
3. **Required.** `required(Duties)`, all 27 in index order, with the fixed citations. No judgement is read.
4. **Complete.** `incomplete` if any duty key is `false`. Otherwise `indeterminate([FirstAbsent])`. Otherwise `needs_legal_review(open_textured(FirstUnsure, cite(Citation)), [inputs_relied_on(Pairs)])`. Otherwise `complete`.
5. **Outstanding.** `indeterminate([FirstAbsent])` regardless of false keys. Otherwise the first unsure is referred as above. Otherwise `none_outstanding` with the fixed citations, or `outstanding(FalseDutiesInOrder)` with the set of their own citation keys.
6. **PAIRS.** Every `KEY-VALUE` present in PROFILE (all 28 keys are inputs of every referral row), in root_exports order, values exactly as given, the unsure one included.
7. **Checklist.**
   - `requirement(Duty, Profile, Status, cite(CitationKey))` has three mutually exclusive clauses via `check_tri/4`: met, `unmet(not_performed)`, `unknown([Key])`.
   - An `unsure` value is recorded as `unknown([Key])` on the checklist only. The authoritative precedence is in rules 4 and 5.

### Verdict atoms

- Final: `required/1`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`, `simplified_framework_entity`.
- Status: `indeterminate/1`, `needs_legal_review/2`, `input_problems/1`.

### Shared with another slice (kernel.clausal)

- None. There is only one slice, so `kernel.clausal` keeps its floor unchanged and gains no domain predicate.
- `citations.clausal` registers the citation atoms listed above.
- `parameters.clausal` holds no value facts; the slice owns them.
- `queries.clausal` re-exports the four contract predicates and the facade.
- `fixtures.clausal` holds the fixture profiles.

### Tests (seven modes)

1. **Load.**
2. **Per-rule unit tests.** At least one positive test and one paired negative test for each limb: R0 to R1, S0 to S4, M0 to M3.
3. **Golden fixtures.** Exact RESULT, with CITATIONS compared as a set.
4. **Determinism.** `findall` gives length 1 for every query on every fixture and on input-check edge terms: an unbound profile, a partial list, variable keys, `7` and `7.0`, a duplicate with equal values.
5. **Totality.** `prop_totality/3` over generated profiles.
6. **Citation completeness.** Every returned `cite/1` is in citation_vocabulary.
