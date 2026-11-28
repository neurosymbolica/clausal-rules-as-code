# SIGNATURE — eu/dora_ict_third_party_contract_policy

## 1. Public query surface (summary)

The facade keeps the scaffold names: `decide_dora_ict_third_party_contract_policy/2`, `dora_ict_third_party_contract_policy_status/2`, `dora_ict_third_party_contract_policy_checklist/2`, `dora_ict_third_party_contract_policy_what_if/4` and the fixtures. On top of these sit the four contract predicates of the order:

- `ict_third_party_contract_policy_duties_required/3`
- `ict_third_party_contract_policy_duties_complete/3`
- `ict_third_party_contract_policy_duties_outstanding/3`
- `dora_ict_third_party_contract_policy_input_problems/2`

They are joined by one compliance check (query type #13) and one eligibility-style verdict with a cited checklist (query types #2 and #7).

Guarantees:

- **Totality.** Every call of every public predicate yields exactly ONE solution, for any term, including an unbound PROFILE.
- **Determinism.** Every route is a disjoint clause, with no `!`, no `->` and no `*->`. Ground outputs are folded into the head (C17).
- **No numbers.** No numeric statutory figure exists in this order: frequencies are judgements (reading 12). So there are no `constant_value` declarations and nothing is imported from `parameters`.
- **Profile access.** PROFILE is read ONLY through `profile_get/3` and `profile_has/2` / `profile_lacks/2`, by presence and then by value.

## 2. Verdict STATUS atoms (replacing `{ required, permitted, not_applicable }`)

Final answers are given by query:

| Query | Final RESULT terms |
|---|---|
| required query | `required(DUTIES)` (compound/1), `policy_not_required` |
| complete query | `complete`, `incomplete`, `policy_not_required` |
| outstanding query | `none_outstanding`, `outstanding(DUTIES)` (compound/1), `policy_not_required` |

Status compounds are not final, and their CITATIONS are always `[]`:

- `indeterminate([KEY])`, with exactly one key. The bare atom `indeterminate` is NEVER used, because of the atom-shadowing trap.
- `needs_legal_review(open_textured(KEY, cite(CITATIONKEY)), [inputs_relied_on(PAIRS)])`, which may also carry an unscored `provenance(CLAUSE, CITATIONS)`.
- `input_problems(PROBLEMS)`, where each problem is one of `duplicate_key(KEY)`, `wrong_type(KEY)` or `unknown_key(KEY)`.

Facade STATUS, from `dora_ict_third_party_contract_policy_status/2`, is the eligibility-style label that the facade projects from the complete query:

- `complete` maps to `labels(Pos)`;
- `incomplete` maps to `labels(Neg)`;
- `policy_not_required` passes through;
- every status compound maps to its functor projection, one of the atoms `indeterminate`, `needs_legal_review` or `input_problems`.

The facade status is a distinct predicate output, never beside a same-name compound in the same RESULT position. It uses `labels(complete, indeterminate, incomplete)` for `assess/6`.

Compliance verdict atoms are `obligatory`, `not_obligatory` and `undetermined`.

The result constructors are exported and never called as queries: `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1` and `duplicate_key/1`.

## 3. Profile keys (36, in root_exports / input_contract order)

The PROFILE is `[attribute(KEY, VALUE), ...]`. Values are the bare atoms `true`, `false` and `unsure`: never Python booleans, strings or numbers. No date key and no numeric key exists.

**Fact keys** are crisp, of type `boolean`, meaning the atoms `true` or `false` only:

1. `financial_entity_is_article_16_1_entity`
2. `financial_entity_is_microenterprise`
3. `financial_entity_is_responsible_parent_undertaking` (THE TRIGGER, the only key carrying a condition)

**Judgement keys** are tri-state, of type `one_of boolean or unsure`. They are listed in duty order:

4. `strategy_on_ict_third_party_risk_adopted_and_regularly_reviewed`
5. `strategy_includes_policy_on_ict_services_supporting_critical_or_important_functions`
6. `strategy_applies_on_individual_and_where_relevant_consolidated_basis`
7. `management_body_regularly_reviews_risks_of_contractual_arrangements`
8. `policy_takes_into_account_size_risk_profile_and_complexity`
9. `policy_implemented_consistently_and_adequate_across_group`
10. `management_body_reviews_policy_at_least_yearly_and_updates_it`
11. `policy_changes_implemented_in_timely_manner`
12. `planned_implementation_timeline_documented`
13. `policy_establishes_or_refers_to_methodology_for_services_supporting_critical_or_important_functions`
14. `policy_specifies_when_assessment_is_conducted_and_reviewed`
15. `policy_assigns_internal_responsibilities_for_contractual_arrangements`
16. `policy_ensures_skills_experience_and_knowledge_to_oversee_arrangements`
17. `policy_requires_assessment_of_provider_sufficient_resources`
18. `policy_identifies_senior_management_role_responsible_for_monitoring`
19. `policy_specifies_cooperation_with_control_functions`
20. `policy_sets_out_reporting_lines_to_management_body`
21. `policy_sets_out_reporting_frequency`
22. `policy_ensures_arrangements_consistent_with_ict_risk_management_framework`
23. `policy_ensures_arrangements_consistent_with_information_security_policy`
24. `policy_ensures_arrangements_consistent_with_ict_business_continuity_policy`
25. `policy_ensures_arrangements_consistent_with_incident_reporting_requirements`
26. `policy_requires_independent_review_and_inclusion_in_audit_plan`
27. `policy_specifies_arrangements_do_not_relieve_obligations_and_responsibilities`
28. `policy_specifies_arrangements_do_not_prevent_supervision_or_contravene_restrictions`
29. `policy_specifies_arrangements_require_provider_cooperation_with_competent_authorities`
30. `policy_specifies_arrangements_require_effective_access_to_data_and_premises`
31. `policy_specifies_lifecycle_requirements_on_management_body_responsibilities`
32. `policy_specifies_lifecycle_requirements_on_planning_of_contractual_arrangements`
33. `policy_specifies_lifecycle_requirements_on_involvement_of_business_units_and_internal_controls`
34. `policy_specifies_lifecycle_requirements_on_implementation_monitoring_and_management`
35. `policy_specifies_lifecycle_requirements_on_documentation_and_record_keeping`
36. `policy_specifies_lifecycle_requirements_on_exit_strategies_and_termination_processes`

The `true` and `false` atoms are NEVER pinned in `verdict_vocabulary` or `root_exports`. Attested wrappers (ruling 2) are NOT used.

## 4. Citation-key atoms (citation_vocabulary; canonical `_lexicon/citations.yaml` scheme)

There are twelve PARAGRAPH keys. These are THE FIXED CITATIONS, in this order:

`eu_reg_2022_2554_art_28_2`, `eu_reg_2024_1773_art_1`, `eu_reg_2024_1773_art_2`, `eu_reg_2024_1773_art_3_1`, `eu_reg_2024_1773_art_3_2`, `eu_reg_2024_1773_art_3_3`, `eu_reg_2024_1773_art_3_4`, `eu_reg_2024_1773_art_3_5`, `eu_reg_2024_1773_art_3_6`, `eu_reg_2024_1773_art_3_7`, `eu_reg_2024_1773_art_3_8`, `eu_reg_2024_1773_art_4`

There are fourteen POINT keys:

- `eu_reg_2024_1773_art_3_6_a`, `eu_reg_2024_1773_art_3_6_b`, `eu_reg_2024_1773_art_3_6_c`, `eu_reg_2024_1773_art_3_6_d`
- `eu_reg_2024_1773_art_3_8_a`, `eu_reg_2024_1773_art_3_8_b`, `eu_reg_2024_1773_art_3_8_c`, `eu_reg_2024_1773_art_3_8_d`
- `eu_reg_2024_1773_art_4_a`, `eu_reg_2024_1773_art_4_b`, `eu_reg_2024_1773_art_4_c`, `eu_reg_2024_1773_art_4_d`, `eu_reg_2024_1773_art_4_e`, `eu_reg_2024_1773_art_4_f`

That makes 26 keys in total, always written `cite(KEY)`. Shortened citation atoms are never invented.

DORA Art 16(1) and Art 28(10) are pinned in `citations.clausal`, as the `source_unit` facts for traceability, but they are NOT in `citation_vocabulary` as results. No limb cites them.

## 5. Public predicates

### Contract predicates

- `ict_third_party_contract_policy_duties_required(Profile, Result, Citations)`: returns the duties that apply, as `required(Duties)` in duty order, or `policy_not_required`, or a status. It reads only the exemption keys and the trigger, and never refers. Steps R0, R-G1, R-G2, R-G3, R1 and R2. Citations are the paragraph of each listed duty. Basis: DORA Art 28(2), RTS Arts 1–4.
- `ict_third_party_contract_policy_duties_outstanding(Profile, Result, Citations)`: returns `none_outstanding`, `outstanding(Duties)` or `policy_not_required`, or a status. Steps M0, M-G1, M-G2, M-G3, M1, M2 and M3. `none_outstanding` cites THE FIXED CITATIONS; `outstanding/1` cites all citations of each outstanding duty. Basis: DORA Art 28(2), RTS Arts 1–4.
- `dora_ict_third_party_contract_policy_input_problems(Profile, Problems)`: the typed input check. It yields one solution, never fails and never raises. Order: per contract key, `duplicate_key` else `wrong_type`; then `unknown_key` in first-occurrence order, with identity by `==`. A non-attribute-list profile gives `[wrong_type(profile)]`. Basis: input_contract.

### Facade predicates

- `decide_dora_ict_third_party_contract_policy(Profile, dora_ict_third_party_contract_policy_verdict(Status, Citations))`: facade verdict. `Status` and `Citations` are those of the complete query. Basis: DORA Art 28(2), RTS Arts 1–4.
- `dora_ict_third_party_contract_policy_status(Profile, Status)`: the facade STATUS projection of section 2. Basis: DORA Art 28(2).
- `dora_ict_third_party_contract_policy_checklist(Profile, Checklist)`: the justification checklist (query types #2 and #7). It is built by `assess/6` over the 33 duty requirement ids with closure `dora_ict_third_party_contract_policy_requirement`. It has one `item(Duty, Status, cite(FirstCitation))` per duty, with Status one of `met`, `unmet(not_performed)`, `unknown([Key])`, `unknown([unsure(Key)])` or `inapplicable`. When an exemption is true the checklist is `[item(exemption_gate, inapplicable, cite(eu_reg_2022_2554_art_28_2))]`. Basis: each duty's own citation.
- `dora_ict_third_party_contract_policy_eligibility(Profile, Verdict, Checklist)`: query type #2. Verdict is `eligible` or `ineligible` (whether the entity is held to the policy duties), or `indeterminate`, with the cited checklist above. `ineligible` corresponds to `policy_not_required`. Basis: DORA Art 28(2).
- `dora_ict_third_party_contract_policy_compliance_check(Profile, Duty, Verdict)`: query type #13. It asks whether the action of omitting or performing `Duty` is governed for this entity. Verdict is `obligatory` (the duty applies), `not_obligatory` (exempt, or the trigger is false for `group_application_of_policy`) or `undetermined` (a key that decides is absent). It is computed with `kit/compliance_lib` `compliance_check/7` over `nm(Duty, obligatory)` norms, with the exemption as a deny-overrides defeater. Basis: the duty's citations.
- `dora_ict_third_party_contract_policy_what_if(Profile, Key, Value, Result)`: re-runs the complete query with `Key` set to `Value`, via `kit/query_combinators` `what_if/5` with the closure `ict_third_party_contract_policy_duties_complete_result`. Basis: as the complete query.
- `dora_ict_third_party_contract_policy_fixture(Name, Profile)` and `dora_ict_third_party_contract_policy_expected(Name, Query, Result, Citations)`: fixtures, in `fixtures.clausal`. Basis: as the cases.

## 6. Planned reuse (manifest `uses:`)

- **`formalize_lib`**: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `check_tri/4`, `assess/6`, `eval_requirements/4`, `labels/3`, `item/3`, `unmet/1`, `unknown/1`, `not_defeated/3`, `memberd/2`, `not_member/2`, `has_unmet/1`, `has_unknown/1`.
  - `check_tri/4` gives the met / unmet / unknown status of each tri-state duty key. No clone is written (C15).
  - `not_defeated/3` takes the guarded exemption defeater.
- **`kit/compliance_lib`**: `nm/2`, `compliance_check/7`, `resolve_modality/3`.
- **`kit/query_combinators`**: `what_if/5`, `override_key/4`.
- **`validate_props`**: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- **Not used**: `deadline_lib`, `date_time`, `rolling_window`, `currency_vocab`, `country` and because there are no dates, money or plans in this order.
- **Family backbone (`_common`, deontic)**: none is required. The duty-table scan is local, and NOTES S6 flags it as a kit candidate.

## 7. Slice: kernel.clausal (shared floor)

- **Owns**: no statutory value facts and no domain rules.
- **Shared predicates**: none of the domain logic is shared, because there is only one determination slice. The kernel keeps only the scaffold floor: re-export of `formalize_lib` profile access, and the `cite/1` term shape. Nothing domain-specific is added there.

## 8. Slice: dora_ict_third_party_contract_policy.clausal (self-contained)

### Value facts it owns

The value facts are tables only; there is no numeric constant.

- **`contract_key(Position, Key, Type)`**: 36 rows. Type is `fact` or `judgement`, and the rows are in root_exports order.
- **`duty(Position, Duty, ProfileKey, Citations)`**: 33 rows in duty order, with `Citations` as listed in NOTES S2. The point key comes first, so the first citation is the referral citation and the last is the PARAGRAPH.
- **`duty_condition(group_application_of_policy, financial_entity_is_responsible_parent_undertaking)`**: the one condition row.
- **`fixed_citations(Citations)`**: THE FIXED CITATIONS (12).
- **`exemption_key(financial_entity_is_article_16_1_entity)`** and **`exemption_key(financial_entity_is_microenterprise)`**.

### Rules and requirements

1. **Input check.**
   - `attribute_list/1` holds only for a proper list whose elements are all bound `attribute(_, _)`.
   - `key_problem/3` is computed per contract key, giving a duplicate count by `==`, else a type check: `fact` accepts `true`/`false`; `judgement` accepts `true`/`false`/`unsure`; an unbound value is `wrong_type`.
   - `unknown_keys/2` collects keys in first-occurrence order, deduplicated with `==` (it never unifies keys, so variables stay distinct). Values beside unknown keys are not checked.
2. **Exemption gate**, a defeasible rule. The general obligation `policy_duties_bind(Profile)` holds unless defeated. Defeater: `exemption_defeater(Profile) :- once((exemption_key(Key), profile_get(Profile, Key, true)))`, which is guarded, so two true keys give one answer. This is consumed through `not_defeated/3`, with routes G1 (defeated: `policy_not_required`), G2 and G3 (an exemption key absent, in order, while the other is not true).
3. **Duty state.**
   - A duty is `applies/open/fails` according to the condition and the trigger.
   - Its key status is `check_tri/4` over its profile key: `true` gives met, `false` gives unmet, `unsure` or absent gives unknown, with absent and unsure distinguished by `profile_lacks/2`.
4. **Required query**: R0, R-G1, R-G2, R-G3, R1 (trigger absent) and R2. R2 uses `findall` over the duty table in position order, filtered by `applies`. Citations are the deduplicated paragraphs.
5. **Complete query**:
   - S1: `once/1` over failing duties, giving `incomplete`.
   - S2: every open duty key is `true`, giving `complete`.
   - S3: the first absent key that can still change the answer and is not BEHIND another. BEHIND is implemented per THE LIMBS: a key decides alone when it is the key of an applying duty, or the trigger with the group key `false`.
   - S4: the first unsure key of an open duty, giving `needs_legal_review`.
6. **Outstanding query**:
   - M1: the first absent key that can change the list. This is an open-duty key, or the trigger when the group key is not true.
   - M2: the first unsure open-duty key.
   - M3: the failing duties in order, giving `none_outstanding` or `outstanding/1`.
7. **PAIRS**: every `Key-Value` present in the profile, in root_exports order, with values exactly as given.
8. **Requirement closure**: `dora_ict_third_party_contract_policy_requirement(Duty, Profile, Status, Citation)`, with RequirementId first. It has three mutually exclusive clauses per state (met / unmet / unknown), plus `inapplicable` when the trigger is false.
9. **Compliance**: `duty_norm_applies(Bearer, Duty, World, Modality)` gives the `Applies` closure for `compliance_check/7`.

### Verdict atoms

- `required/1`, `policy_not_required`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`
- `indeterminate/1`, `needs_legal_review/2`, `input_problems/1`
- the 33 duty atoms, which are result atoms only
- facade labels: `eligible`, `ineligible`, `obligatory`, `not_obligatory`, `undetermined`

### Shared with another slice

Nothing. The slice is self-contained.

### Tests (seven modes, v2 manifest)

1. **Per-rule unit tests**: one per duty, with true, false, unsure and absent values.
2. **Exemption tests**: each key true, both true (exactly one solution), and the absent ordering.
4. **Citation tests**: fixed-set equality, including RTS Art 2 when the trigger is false.
5. **Input-check tests**: duplicates, wrong types, unknown keys including variables, `7` versus `7.0`, a partial list, and a non-attribute element.
6. **Counting tests**: `findall` plus `length(_, 1)` on every query for every fixture.
7. **Property tests**: totality, determinism and citation completeness via `validate_props`. Every negative test is paired with a positive one over the same case.
