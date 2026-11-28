# SIGNATURE: eu/dora_rts_asset_management_and_cryptography

## Public query surface

### Order queries and the input check
These answer the three questions of NOTES S1 and check the profile. Each takes PROFILE, an attribute list `[attribute(Key, Value), ...]` read only with `profile_get/3`. Each yields EXACTLY ONE solution.

### Facade
The facade keeps the scaffold names:

- `decide_dora_rts_asset_management_and_cryptography(PROFILE, dora_rts_asset_management_and_cryptography_verdict(STATUS, CITATIONS))`
- `dora_rts_asset_management_and_cryptography_status(PROFILE, STATUS)`

The facade delegates to `rts_asset_management_and_cryptography_duties_complete`. That is the compliance check, query type #13: is the entity's current state compliant with Arts 4 to 7.

### Totality and determinism
- The order queries and the input check are total over every term, an unbound PROFILE included. They never fail and never raise, and give one solution per call.
- The facade inherits this from the order queries.
- No float, string or record is ever returned.
- No statutory figure is imported or declared. The domain has no thresholds, periods, money or dates.

## Verdict STATUS atoms
These replace the placeholder `{ required, permitted, not_applicable }`.

### Final answers
- `required(DUTIES)`: a compound of arity 1. DUTIES is a non-empty list of duty atoms in DUTY ORDER.
- `complete`
- `incomplete`
- `none_outstanding`
- `outstanding(DUTIES)`: a compound of arity 1. DUTIES is a non-empty list in DUTY ORDER.
- `simplified_framework_entity`: the gate is `true`.

### Status compounds
These are never final, and their CITATIONS are `[]`.

- `indeterminate([KEY])`: exactly one bare key atom. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`: the CONTEXT may optionally be followed by one unscored `provenance(CLAUSE, CITATIONS)`.
- `input_problems(PROBLEMS)`: PROBLEMS is a list of `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)` terms. `wrong_type(profile)` stands alone.

### Checklist item statuses
These come from formalize_lib (`met`, `unmet(Reason)`, `unknown(Keys)`) for the justification view only.

### Atoms that are never pinned
The atoms `true` and `false` are never pinned in `verdict_vocabulary` or `root_exports`. The atom `unsure` is a profile value, not a verdict.

### Duty atoms
The twenty-four duty atoms are result atoms only, never profile keys. In DUTY ORDER:

1. `ict_asset_management_policy`
2. `ict_asset_lifecycle_monitoring_and_management`
3. `ict_asset_records`
4. `legacy_ict_system_risk_assessment_records`
5. `ict_asset_management_procedure`
6. `criticality_assessment_criteria`
7. `encryption_and_cryptographic_controls_policy`
8. `encryption_policy_design_basis`
9. `rules_for_encryption_of_data_at_rest_and_in_transit`
10. `rules_for_encryption_of_data_in_use`
11. `rules_for_encryption_of_network_connections_and_external_traffic`
12. `rules_for_cryptographic_key_management`
13. `protection_of_data_in_use_where_encryption_not_possible`
14. `cryptographic_technique_selection_criteria`
15. `mitigation_where_leading_practices_not_followed`
16. `cryptographic_technology_update_provisions`
17. `mitigation_where_cryptographic_technology_not_updated`
18. `recording_of_mitigation_and_monitoring_measures`
19. `cryptographic_key_lifecycle_requirements`
20. `cryptographic_key_protection_controls`
21. `key_protection_controls_design_basis`
22. `cryptographic_key_replacement_methods`
23. `certificate_register`
24. `prompt_certificate_renewal`

## Profile keys
There are twenty-six keys, in root_exports and input_contract order. There are no numeric keys and no date keys, so no unit suffixes and no `date(...)` terms.

### Crisp facts
These take the atom `true` or `false` only. The type is `boolean`, meaning those two atoms.

1. `financial_entity_is_article_16_1_entity`: the GATE.
2. `financial_entity_is_microenterprise`: the only TRIGGER. The condition NON-MICROENTERPRISE holds when it is `false`.

### Judgement keys
These are tri-state: `true`, `false` or `unsure`. The type is one_of `boolean` or `unsure`.

3. `ict_asset_management_policy_developed_documented_and_implemented`
4. `asset_policy_prescribes_monitoring_and_management_of_asset_lifecycle`
5. `asset_policy_prescribes_records_of_ict_assets`
6. `asset_policy_prescribes_records_for_legacy_system_risk_assessment`: conditional on NON-MICROENTERPRISE.
7. `ict_asset_management_procedure_developed_documented_and_implemented`
8. `asset_procedure_specifies_criticality_assessment_criteria`
9. `encryption_policy_developed_documented_and_implemented`
10. `encryption_policy_designed_on_data_classification_and_ict_risk_assessment`
11. `encryption_policy_has_rules_for_data_at_rest_and_in_transit`
12. `encryption_policy_has_rules_for_data_in_use_where_necessary`
13. `encryption_policy_has_rules_for_network_connections_and_external_traffic`
14. `encryption_policy_has_rules_for_cryptographic_key_management`
15. `data_in_use_protected_where_its_encryption_is_not_possible`
16. `encryption_policy_has_criteria_for_selecting_cryptographic_techniques`
17. `mitigation_and_monitoring_where_leading_practices_or_standards_not_followed`
18. `encryption_policy_has_provisions_for_updating_cryptographic_technology`
19. `mitigation_and_monitoring_where_cryptographic_technology_not_updated`
20. `encryption_policy_requires_recording_of_mitigation_measures_with_reasons`
21. `key_management_policy_has_requirements_for_whole_key_lifecycle`
22. `key_protection_controls_identified_and_implemented`
23. `key_protection_controls_designed_on_data_classification_and_ict_risk_assessment`
24. `key_replacement_methods_developed_and_implemented`
25. `certificate_register_created_maintained_and_kept_up_to_date`
26. `certificates_renewed_promptly_before_expiration`

## Citation-key atoms
These use the canonical lexicon scheme (`_lexicon/citations.yaml`) and are always written `cite(KEY)`. Never shorten or invent one.

### DORA
- `eu_reg_2022_2554_art_16_1`: the gate.

### RTS paragraph keys (the FIXED CITATIONS)
These fourteen keys are cited, as a set, for `required`, `complete`, `incomplete` and `none_outstanding`:

- `eu_reg_2024_1774_art_4_1`
- `eu_reg_2024_1774_art_4_2`
- `eu_reg_2024_1774_art_5_1`
- `eu_reg_2024_1774_art_5_2`
- `eu_reg_2024_1774_art_6_1`
- `eu_reg_2024_1774_art_6_2`
- `eu_reg_2024_1774_art_6_3`
- `eu_reg_2024_1774_art_6_4`
- `eu_reg_2024_1774_art_6_5`
- `eu_reg_2024_1774_art_7_1`
- `eu_reg_2024_1774_art_7_2`
- `eu_reg_2024_1774_art_7_3`
- `eu_reg_2024_1774_art_7_4`
- `eu_reg_2024_1774_art_7_5`

### RTS point keys
These are used in `outstanding(...)` citations and as referral citations:

- `eu_reg_2024_1774_art_4_2_a`
- `eu_reg_2024_1774_art_4_2_b`
- `eu_reg_2024_1774_art_4_2_c`
- `eu_reg_2024_1774_art_6_2_a`
- `eu_reg_2024_1774_art_6_2_b`
- `eu_reg_2024_1774_art_6_2_c`
- `eu_reg_2024_1774_art_6_2_d`

## Public predicates
One line per predicate.

### Order queries (non-negotiable contract)
- `rts_asset_management_and_cryptography_duties_required(Profile, Result, Citations)`: `required(Duties)`, `simplified_framework_entity` or a status. Reads the gate and the trigger only, and never refers. Citations: the fixed fourteen keys, or `eu_reg_2022_2554_art_16_1`.
- `rts_asset_management_and_cryptography_duties_complete(Profile, Result, Citations)`: `complete`, `incomplete`, `simplified_framework_entity` or a status. This is the compliance check, query type #13. Citations: the fixed fourteen keys, or `eu_reg_2022_2554_art_16_1`.
- `rts_asset_management_and_cryptography_duties_outstanding(Profile, Result, Citations)`: `none_outstanding`, `outstanding(Duties)`, `simplified_framework_entity` or a status. Citations: each outstanding duty's key (point keys included, once each), or the fixed fourteen keys, or `eu_reg_2022_2554_art_16_1`.
- `dora_rts_asset_management_and_cryptography_input_problems(Profile, Problems)`: the typed input check. One solution, never fails, never raises. It enforces the input_contract (no single article).

### Facade (scaffold names kept)
- `decide_dora_rts_asset_management_and_cryptography(Profile, dora_rts_asset_management_and_cryptography_verdict(Status, Citations))`: Status and Citations are exactly those of the `complete` query. Citations as above.
- `dora_rts_asset_management_and_cryptography_status(Profile, Status)`: the Status of the `complete` query, the verdict alone. This is the eligibility-style verdict, query type #2: `complete` reads as eligible, `incomplete` as ineligible, and the status compounds as indeterminate or referred.
- `dora_rts_asset_management_and_cryptography_checklist(Profile, Checklist)`: the justification view, query type #7.
  - Each item is `item(DutyAtom, ItemStatus, cite(CitationKey))`, one per duty that is not excluded, in DUTY ORDER.
  - ItemStatus is `met`, `unmet(not_performed)` or `unknown([Key])`. An absent key and an `unsure` judgement both give `unknown([Key])`.
  - With the gate `true`, the checklist is `[item(simplified_framework_entity, met, cite(eu_reg_2022_2554_art_16_1))]`. With input problems, it is `[]`.
  - Built with `eval_requirements/4`, consumed by `assess/6` with `labels(complete, indeterminate, incomplete)`.
  - Every item carries cite provenance, met items included.
- `dora_rts_asset_management_and_cryptography_what_if(Profile, Key, Value, Status)`: the Status of the `complete` query on Profile with Key overridden to Value. Built with `what_if/5`, passing the closure `dora_rts_asset_management_and_cryptography_status`. Citations as for the `complete` query.

### Fixtures
- `dora_rts_asset_management_and_cryptography_fixture(Name, Profile)`: named profiles for tests and evaluation. The set is:
  - `article_16_1_entity`
  - `gate_absent`
  - `microenterprise_all_true`
  - `non_microenterprise_all_true`
  - `trigger_absent_legacy_false`
  - `trigger_absent_always_key_absent`
  - `one_always_duty_false_others_absent`
  - `unsure_certificate_register`
  - `several_outstanding`
  - `duplicate_key`
  - `wrong_type_trigger_unsure`
  - `unknown_key`
  - `not_a_list`

### Result constructors
These are exported and never called as queries:

- `required/1`, `outstanding/1`, `indeterminate/1`
- `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`
- `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`

## Planned reuse
These become manifest `uses:` entries.

### formalize_lib
- `profile_get/3`: reads every key, presence first, then value.
- `profile_has/2` and `profile_lacks/2`: absence tests.
- `profile_keys/2`: used by the input check over a well-formed list.
- `check_tri/4`: tri-valued item status for the checklist. Not hand-rolled (C15).
- `eval_requirements/4`, `assess/6`, `item/3`, `labels/3`, `assessment/3`: the checklist engine, with the closure `dora_rts_asset_management_and_cryptography_requirement` called as `(RequirementId, Profile, Status, Citation)`. Not hand-rolled (R1).
- `not_defeated/3`: the gate as a defeater over the duty rule, guarded by `once/1`.
- `memberd/2` and `not_member/2`: the `==`-identity membership the input check needs, so that distinct unbound variables are distinct keys.
- `attribute/2`.

### kit.query_combinators
- `what_if/5`: used by the facade what_if.

### validate_props (tests)
- `run_props/1`
- `prop_totality/3`
- `prop_determinism/3`: exactly one solution.
- `prop_citation_complete/3`, with `bad_citation/1`
- `prop_missing_key_coverage/3`: one missing key per key the answer needs.

### Considered, not used
- **kit.compliance_lib.** Its deny-overrides modality lattice has no work to do: every duty is an obligation, and the gate is a single defeater. Its verdict shape would not meet the scored RESULT forms.
- **kit.deadline_lib, rolling_window, date_time.** There is no time computation (reading (19)).
- **currency_vocab, vat_category, country.** Not relevant.

## Package layout (unchanged)
kernel, citations, parameters, `dora_rts_asset_management_and_cryptography`, queries, fixtures, package facade.

- **kernel.clausal.** Holds ONLY what is shared:
  - `profile_pairs_in_order(Profile, KeyOrder, Pairs)`: builds PAIRS.
  - `identity_member/2`, if it is not covered by `memberd/2`.
  - the generic attribute-list shape test `attribute_list(Profile)`. It succeeds only for a proper list whose every element is a bound `attribute(_, _)`, with no partial list and no unbound element.
- **citations.clausal.** Declares the twenty-two citation-key atoms above.
- **parameters.clausal.** Declares no figure. The domain has no statutory number, and this is stated in the file.

## Determination slice: dora_rts_asset_management_and_cryptography.clausal
This slice is self-contained for the legal concept `RTS Arts 4 to 7 duties of one financial entity, gated by DORA Art 16(1)`. It owns all value facts and logic below. It shares nothing except the kernel helpers named above.

### Value facts owned by this file
There are no numeric thresholds, periods or monetary tables.

- **`dora_rts_asset_management_and_cryptography_contract_key(Position, Key, Type)`**
  - The 26 rows of the profile keys above, Position 1 to 26.
  - Type is `fact` for keys 1 and 2, and `judgement` for keys 3 to 26.
  - This is the root_exports and input_contract order.
- **`dora_rts_asset_management_and_cryptography_duty(Order, DutyAtom, ProfileKey, CitationKey, Condition)`**
  - 24 rows in DUTY ORDER, from the duty atom list and the profile keys above.
  - Condition is `always`, or `non_microenterprise` for Order 4.
  - CitationKey is the duty's own key:
    - points `art_4_2_a`, `art_4_2_b`, `art_4_2_c` and `art_6_2_a` to `art_6_2_d`;
    - `art_6_2` for duties 8 and 13;
    - `art_6_3` for duties 14 and 15;
    - `art_6_4` for duties 16 and 17;
    - `art_7_2` for duties 20 and 21;
    - otherwise the paragraph key.
- **`dora_rts_asset_management_and_cryptography_referral(Key, cite(CitationKey), Inputs)`**
  - One row per judgement key, with the referral citation equal to the duty's CitationKey above.
  - Inputs is all twenty-six keys.
- **`dora_rts_asset_management_and_cryptography_fixed_citations(Citations)`**
  - The fourteen paragraph cites.
- **`dora_rts_asset_management_and_cryptography_gate_citations([cite(eu_reg_2022_2554_art_16_1)])`**

### Rules and requirements

**R-INPUT: input check.** It runs on the profile alone and comes first in every query.
- Not an attribute list (unbound, partial list, unbound element, or a non-`attribute/2` element): `[wrong_type(profile)]`.
- Otherwise, for each contract key in order:
  - `duplicate_key(K)` if K occurs more than once. Its values are not read.
  - Else `wrong_type(K)` if its value is outside its type:
    - a fact is not exactly `true` or `false`;
    - a judgement is not exactly `true`, `false` or `unsure`;
    - an unbound value or a number is always wrong.
- Then `unknown_key(K)` for each key not in the contract, once, in order of first occurrence:
  - identity is `==`, so two distinct variables are two keys and `7` and `7.0` are two keys;
  - the value is never checked;
  - a non-atom key is unknown as given.
- Absence is never a problem.

**R-GATE: defeasible.**
- The duty rule is `not_defeated(rts_asset_management_and_cryptography_duties, Profile, dora_rts_asset_management_and_cryptography_defeater)`.
- The defeater holds when `once(profile_get(Profile, financial_entity_is_article_16_1_entity, true))`.
- Gate outcomes:
  - `true`: `simplified_framework_entity`, with the gate citations;
  - absent: `indeterminate([financial_entity_is_article_16_1_entity])`;
  - `false`: proceed.

**R-CONDITION.** NON-MICROENTERPRISE has three states:
- HOLDS: trigger `false`;
- FAILS: trigger `true`;
- OPEN: trigger absent.

**Duty states.**
- A duty APPLIES when its condition is `always` or holds.
- It is OPEN when its condition does not fail.
- It FAILS when it applies and its key is `false`.

**Query: required.** Steps in order:
1. R-INPUT.
2. R-GATE.
3. Trigger absent: `indeterminate([financial_entity_is_microenterprise])`.
4. Otherwise `required(Duties)`, where Duties is every applying duty in DUTY ORDER: 24 for a non-microenterprise, 23 for a microenterprise. Citations are the fixed fourteen.

**Query: complete.** Steps in order:
1. **S0.** R-INPUT.
2. **S-G1 and S-G2.** R-GATE.
3. **S1.** Some applying duty has the key `false`: `incomplete`, with the fixed citations.
4. **S2.** An absent key is named, concretely:
   - **(a) trigger absent and legacy key `false`:** the trigger.
   - **(b) else, some always-duty key absent:** the first such key in DUTY ORDER.
   - **(c) else, trigger absent and legacy key not `true`:** the trigger.
   - **(d) else, trigger `false` and legacy key absent:** the legacy key.
   - When the trigger is `false`, the legacy duty is effectively an always duty. Cases (b) and (d) then together name the first absent among all 24 duty keys.
5. **S3.** First `unsure` key, in order, among:
   - the always-duty keys;
   - the legacy key if the trigger is `false`.
   - Result: `needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])`, with Citations `[]`.
6. **S4.** `complete`, with the fixed citations.

**Query: outstanding.** Steps in order:
1. **M0.** R-INPUT.
2. **M-G1 and M-G2.** R-GATE.
3. **M1.** The first in root_exports order among:
   - the trigger, if absent and the legacy key is not `true`;
   - absent always-duty keys;
   - the legacy key, if absent and the trigger is `false`.
   - The legacy key is behind the trigger. No `false` key ends this step.
4. **M2.** First `unsure` key, in order, among:
   - always-duty keys;
   - the legacy key if the trigger is `false`.
   - The trigger-absent and legacy-`unsure` case is already caught by M1.
5. **M3.** OUTSTANDING is the failing duties in DUTY ORDER.
   - Empty: `none_outstanding`, with the fixed citations.
   - Otherwise: `outstanding(Outstanding)`, citing each outstanding duty's CitationKey once each, without duplicates (for example `art_6_3` once even if duties 14 and 15 both fail).

**PAIRS.** Every present KEY-VALUE pair, in contract order, with its value as given. Built with the kernel `profile_pairs_in_order/3`.

**Requirement closure (checklist).**
- `dora_rts_asset_management_and_cryptography_requirement(DutyAtom, Profile, Status, cite(CitationKey))`.
- Exactly three mutually exclusive clauses via `check_tri/4` over the duty key: met, unmet or unknown.
- Duty 4 is listed only when NON-MICROENTERPRISE holds or is open.

### Determinism discipline
- Each step is one clause with its ground RESULT folded into the head (C17), guarded so that the steps are mutually exclusive. The guards are the negations of the earlier steps, written as positive tests over present, absent and value facts.
- First-match searches (the first absent or the first `unsure` in DUTY ORDER) are guarded with `once/1` over an ordered member, so they answer once.
- No `!`, no `->`, no `*->`.

### Verdict atoms of this slice
- `required/1`
- `complete`
- `incomplete`
- `none_outstanding`
- `outstanding/1`
- `simplified_framework_entity`
- `indeterminate/1`
- `needs_legal_review/2` with `open_textured/2`
- `input_problems/1`

### Shared with kernel
Only the following, used by queries and facade as well:

- `profile_pairs_in_order/3`
- `attribute_list/1`

Nothing else is shared.

### Per-rule tests (tests/)
- **Input check:** each input-problem kind, plus the identity cases: two distinct variables, the same variable used twice, `7` versus `7.0`.
- **Gate:** `true`, absent and `false` for all three queries.
- **Microenterprise:** the duty list with 23 versus 24 duties; fixed citations still including `art_4_2`.
- **S1 before absent:** a single `false` always-duty key with everything else absent gives `incomplete`.
- **The `behind` cases of S2 (a) to (d) and of M1:** with the trigger absent, `outstanding` asks the trigger first while `complete` asks the first absent always-duty key.
- **Unsure referral:** the PAIRS order, and that the bare referral citation is a `cite/1` term.
- **outstanding citations:** de-duplicated.
- **Determinism:** exactly one solution per call, via `findall` and `length` 1.
- **Negative tests:** each paired with a positive test over the same case.
