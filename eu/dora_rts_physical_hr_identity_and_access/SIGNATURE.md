# SIGNATURE — eu/dora_rts_physical_hr_identity_and_access

This is the authoring plan the later phases execute. The package layout is unchanged:

`kernel -> citations -> parameters -> dora_rts_physical_hr_identity_and_access -> queries -> fixtures -> package facade`

Every file name and module name stays as scaffolded. Shape family: deontic. Manifest: v2, seven test modes.

## 1. Public query surface (summary)

### Contract queries
The contract predicate names are fixed by the order and are NOT renamed to the prefix:
- `physical_hr_identity_and_access_duties_required/3`
- `physical_hr_identity_and_access_duties_complete/3`
- `physical_hr_identity_and_access_duties_outstanding/3`
- `dora_rts_physical_hr_identity_and_access_input_problems/2`

### Facade
The facade predicates keep the scaffold names:
- `decide_dora_rts_physical_hr_identity_and_access(Profile, dora_rts_physical_hr_identity_and_access_verdict(Status, Citations))`
- `dora_rts_physical_hr_identity_and_access_status(Profile, Status)`
- `dora_rts_physical_hr_identity_and_access_checklist(Profile, Assessment)`
- `dora_rts_physical_hr_identity_and_access_what_if(Profile, Key, Value, Result)`
- fixtures

### Totality and determinism
Every public predicate yields EXACTLY ONE solution for every term, including ill-formed terms, never fails and never raises. Routes are disjoint clause heads, cut-free: no `!`, `->` or `*->`. Ground outputs are folded into heads (C17). Guarded `once/1` is used only to collapse an existence test, for example 'some duty is false' or the gate defeater.

There are no statutory numeric figures. No values are imported from another domain.

## 2. Verdict STATUS atoms (replace the placeholder `{ required, permitted, not_applicable }`)

### Final answers
- `required(Duties)`: arity 1. Duties are all thirty-six duty atoms in duty order. Query: required.
- `complete`, `incomplete`: query complete.
- `none_outstanding`, `outstanding(Duties)`: query outstanding. Duties is a non-empty list in duty order.
- `simplified_framework_entity`: all three queries.

### Status compounds (never final; `Citations = []`)
- `indeterminate([Key])`: exactly one bare key atom. The bare atom `indeterminate` is NEVER written anywhere: not as a label, not as a fact, not as a test atom.
- `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`. An unscored `provenance(Clause, Citations)` may follow and is omitted by default.
- `input_problems(Problems)`. Problems contains `duplicate_key(Key)`, `wrong_type(Key)`, `unknown_key(Key)` or `wrong_type(profile)`.

### Facade verdict
`dora_rts_physical_hr_identity_and_access_verdict(Status, Citations)`. Status is exactly the Result of `physical_hr_identity_and_access_duties_complete`, which is the #13 compliance verdict. The facade adds no answer of its own.

### Checklist decision labels
These are for #2 eligibility via `assess/6`: `labels(complete, unresolved, incomplete)`. The middle label is deliberately not `indeterminate`, to avoid atom shadowing.

### Result constructors
The following are exported and never called as queries: `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

The atoms `true` and `false` are never pinned in verdict_vocabulary or root_exports.

## 3. Profile keys (root_exports order = input_contract order)

Profile: `[attribute(Key, Value), ...]`, read ONLY with `profile_get/3`, by presence first and then by value. There are no numeric, money or date keys: no key takes a number, and any number given as a value is `wrong_type`.

Type `fact`:
1. `financial_entity_is_article_16_1_entity`: the atom `true` or `false`.

Type `judgement` (keys 2 to 37): the atom `true`, `false` or `unsure`. Each key is listed below with its duty atom.

2. `physical_and_environmental_security_policy_specified_documented_and_implemented`: physical_and_environmental_security_policy
3. `physical_security_policy_designed_in_light_of_threat_landscape_classification_and_risk_profile`: physical_security_policy_design_basis
4. `physical_security_policy_refers_to_section_on_physical_access_controls`: reference_to_physical_access_controls_section
5. `physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas`: protection_of_premises_data_centres_and_sensitive_areas
6. `physical_security_policy_contains_measures_securing_ict_assets_within_and_outside_premises`: securing_of_ict_assets_within_and_outside_premises
7. `physical_security_policy_contains_measures_of_appropriate_maintenance`: appropriate_maintenance_of_assets_and_access_control_devices
8. `physical_security_policy_contains_clear_desk_policy_for_papers`: clear_desk_policy_for_papers
9. `physical_security_policy_contains_clear_screen_policy_for_information_processing_facilities`: clear_screen_policy
10. `physical_security_policy_contains_measures_protecting_unattended_ict_assets`: protection_of_unattended_ict_assets
11. `human_resource_policy_identifies_and_assigns_ict_security_responsibilities`: ict_security_responsibilities
12. `human_resource_policy_requires_staff_to_be_informed_of_and_adhere_to_ict_security_policies`: staff_informed_of_and_adhering_to_ict_security_policies
13. `human_resource_policy_requires_staff_to_be_aware_of_reporting_channels`: staff_aware_of_reporting_channels
14. `human_resource_policy_requires_staff_to_return_assets_upon_termination_of_employment`: return_of_assets_upon_termination_of_employment
15. `identity_management_policies_and_procedures_developed_documented_and_implemented`: identity_management_policies_and_procedures
16. `identity_management_assigns_unique_identity_corresponding_to_unique_user_account`: unique_identity_for_each_user_account
17. `identity_management_contains_lifecycle_management_process_for_identities_and_accounts`: identity_and_account_lifecycle_management_process
18. `records_of_all_identity_assignments_maintained_and_kept`: records_of_identity_assignments
19. `automated_solutions_for_lifecycle_identity_management_deployed_where_feasible_and_appropriate`: automated_identity_lifecycle_solutions
20. `access_control_policy_developed_documented_and_implemented`: access_control_policy
21. `access_control_policy_assigns_access_rights_on_need_to_know_need_to_use_and_least_privilege`: need_to_know_and_least_privilege_access_rights
22. `access_control_policy_contains_segregation_of_duties`: segregation_of_duties
23. `access_control_policy_contains_provision_on_user_accountability`: user_accountability
24. `access_control_policy_contains_provision_on_restrictions_of_access_to_ict_assets`: restrictions_of_access_to_ict_assets
25. `account_management_procedures_assign_roles_for_granting_reviewing_and_revoking_access_rights`: roles_for_granting_reviewing_and_revoking_access
26. `account_management_procedures_assign_privileged_emergency_and_administrator_access_on_need_to_use_or_ad_hoc_basis`: privileged_emergency_and_administrator_access
27. `account_management_procedures_withdraw_access_rights_without_undue_delay`: withdrawal_of_access_rights
28. `account_management_procedures_update_access_rights_where_necessary_and_at_the_required_intervals`: update_of_access_rights
29. `access_control_policy_uses_authentication_methods_commensurate_to_classification_and_risk_profile`: authentication_methods_commensurate_to_classification_and_risk
30. `access_control_policy_uses_strong_authentication_methods_where_required`: strong_authentication_methods
31. `physical_access_controls_identify_and_log_persons_authorised_to_access_premises`: identification_and_logging_of_authorised_persons
32. `physical_access_rights_to_critical_ict_assets_granted_to_authorised_persons_only`: physical_access_rights_to_critical_ict_assets
33. `physical_access_to_premises_data_centres_and_sensitive_areas_monitored`: monitoring_of_physical_access
34. `physical_access_rights_reviewed_and_unnecessary_rights_promptly_revoked`: review_of_physical_access_rights
35. `retention_period_for_the_purposes_of_point_e_i_established`: retention_period_for_point_e_i
36. `dedicated_accounts_used_for_administrative_tasks_where_possible`: dedicated_administrative_accounts
37. `automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate`: automated_privileged_access_management

Duty atoms are result atoms only, never profile keys. The ruling 2 attested wrapper is NOT used.

## 4. Citation-key atoms (canonical lexicon scheme, `_lexicon/citations.yaml`)

### Paragraph-level keys (the FIXED SIX)
- `eu_reg_2024_1774_art_18_1`
- `eu_reg_2024_1774_art_18_2`
- `eu_reg_2024_1774_art_19` (whole article: heading unit plus point units)
- `eu_reg_2024_1774_art_20_1`
- `eu_reg_2024_1774_art_20_2`
- `eu_reg_2024_1774_art_21` (whole article: heading unit plus closing subparagraphs plus point units)

### Point keys
- Art 18(2): `eu_reg_2024_1774_art_18_2_a`, `_18_2_b`, `_18_2_c`, `_18_2_d`, `_18_2_e_i`, `_18_2_e_ii`
- Art 19: `eu_reg_2024_1774_art_19_a`, `_19_b_i`, `_19_b_ii`, `_19_b_iii`
- Art 20(2): `eu_reg_2024_1774_art_20_2_a`, `_20_2_b`
- Art 21: `eu_reg_2024_1774_art_21_a`, `_21_b`, `_21_c`, `_21_d`, `_21_e_i`, `_21_e_ii`, `_21_e_iii`, `_21_e_iv`, `_21_f_i`, `_21_f_ii`, `_21_g_i`, `_21_g_ii`, `_21_g_iii`, `_21_g_iv`

Each shortened form in this list stands for the full atom with the `eu_reg_2024_1774_art` prefix. The code ALWAYS writes the full atom.

### Gate key
- `eu_reg_2022_2554_art_16_1`

The lead units (`art_18_2_e`, `art_19_b`, `art_21_e`, `art_21_f`, `art_21_g`) get NO citation key, because they carry no duty (reading 4). No shortened citation atom is ever invented.

## 5. Public predicates (one line each)

- `physical_hr_identity_and_access_duties_required(Profile, Result, Citations)`: Reads the gate only.
  - Steps: R0 input problems, then R-G1 gate true gives `simplified_framework_entity` with `[cite(eu_reg_2022_2554_art_16_1)]`, then R-G2 gate absent gives `indeterminate([financial_entity_is_article_16_1_entity])`, otherwise R1 `required(AllThirtySixDuties)`.
  - R1 citations: the FIXED SIX. RTS Art 18 to 21; DORA Art 16(1).
- `physical_hr_identity_and_access_duties_complete(Profile, Result, Citations)`: #13 compliance_check.
  - Steps: S0 input problems, then S-G1 or S-G2 gate, then S1 some duty `false` gives `incomplete`, then S2 all duties `true` gives `complete`, then S3 the first absent duty key gives `indeterminate([Key])`, then S4 the first unsure duty key gives `needs_legal_review(open_textured(Key, cite(Referral)), [inputs_relied_on(Pairs)])`.
  - S1 and S2 citations: the FIXED SIX. RTS Art 18 to 21; DORA Art 16(1).
- `physical_hr_identity_and_access_duties_outstanding(Profile, Result, Citations)`: Steps: M0 input problems, then M-G1 or M-G2 gate, then M1 the first absent duty key, then M2 the first unsure duty key gives needs_legal_review, then M3 `none_outstanding` (FIXED SIX) or `outstanding(FalseDutiesInDutyOrder)`.
  - M3 `outstanding` citations: each duty's own citation key, deduplicated, order unscored. A false key does not end this query early. RTS Art 18 to 21.
- `dora_rts_physical_hr_identity_and_access_input_problems(Profile, Problems)`: The typed input check of THE INPUT CHECK. It yields one solution, never fails and never raises. Problems are listed in this order:
  - For each contract key in root_exports order: `duplicate_key(Key)`, or else `wrong_type(Key)`.
  - Then `unknown_key(Key)` per non-contract key, at its first occurrence, with `==` identity. Unbound keys are reported as themselves.
  - `wrong_type(profile)` alone is returned for a non-list, a partial list, an unbound term or an element that is not `attribute/2`.
- `decide_dora_rts_physical_hr_identity_and_access(Profile, dora_rts_physical_hr_identity_and_access_verdict(Status, Citations))`: Facade over the complete query; Status and Citations are exactly its Result and Citations. RTS Art 18 to 21.
- `dora_rts_physical_hr_identity_and_access_status(Profile, Status)`: #2 eligibility verdict. Status is the complete-query Result: complete, incomplete, simplified_framework_entity, or a status compound. RTS Art 18 to 21; DORA Art 16(1).
- `dora_rts_physical_hr_identity_and_access_checklist(Profile, Assessment)`: #7 justification.
  - When the gate is `false`: `assess(dora_rts_physical_hr_identity_and_access, DutyAtomsInOrder, Profile, dora_rts_physical_hr_identity_and_access_requirement, labels(complete, unresolved, incomplete), Assessment)`. Every item is `item(DutyAtom, Status, cite(CitationKey))`, met items included.
  - When the gate is `true`, the gate defeats the rule: `assessment(dora_rts_physical_hr_identity_and_access, simplified_framework_entity, [item(financial_entity_is_article_16_1_entity, met, cite(eu_reg_2022_2554_art_16_1))])`.
  - When the gate is absent: `assessment(dora_rts_physical_hr_identity_and_access, unresolved, [item(financial_entity_is_article_16_1_entity, unknown([financial_entity_is_article_16_1_entity]), cite(eu_reg_2022_2554_art_16_1))])`.
  - When there are input problems: `assessment(dora_rts_physical_hr_identity_and_access, input_problems(Problems), [])`.
  - This is explanatory only; the contract queries govern.
- `dora_rts_physical_hr_identity_and_access_what_if(Profile, Key, Value, Result)`: Delegates to kit `what_if(Profile, Key, Value, dora_rts_physical_hr_identity_and_access_status, Result)`. Result is the status after overriding Key with Value, so input problems apply to the overridden profile.
- fixtures: `dora_rts_physical_hr_identity_and_access_fixture(Name, Profile)` and `dora_rts_physical_hr_identity_and_access_fixture_expectation(Name, Query, Result, Citations)` (section 8).

## 6. Planned reuse (manifest `uses:`)

### formalize_lib
- `profile_get/3` and `profile_has/2`: the only profile access.
- `check_tri/4`: the met / unmet / unknown status of each duty key for the checklist. It is not hand-rolled, because of lint C15. If `check_tri/4` gives `unsure` no met or unmet status, unsure falls into the unknown route; if the kit maps it otherwise, the requirement wrapper only adds the citation.
- `assess/6`, `eval_requirements/4` and `decide_labeled/3`: the checklist engine. The domain requirement goal is injected as a closure. It is not hand-rolled, because of lint R1.
- `not_defeated/3`: the gate as defeater of the Title II duty rule, wrapped in guarded `once/1`.
- Term constructors: `item/3`, `assessment/3`, `labels/3`, `unknown/1`, `unmet/1`, `attribute/2`.
- `memberd/2` and `not_member/2`: membership.

### kit.query_combinators
- `what_if/5` for the what_if facade.
- `failing_ids/4`, optional, to cross-check the outstanding list in tests only.

### validate_props
- `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3` and `bad_citation/1`: property tests over the fixtures.

### Not used, and why
- `compliance_lib`: its modality lattice adds nothing over one obligation per duty with no conflicting norms. The #13 answer is the complete query.
- `deadline_lib`, `datetime`, `rolling_window`: no date is read (reading 17).
- `currency_vocab`, `vat_category`, `country`: not relevant.

### `_common` family backbone
None required. The deontic shape is fully expressed by the slice.

## 7. Determination slices

### 7.0 kernel.clausal
It stays the scaffold floor. This domain has ONE slice, so NO predicate needs sharing and nothing domain-specific moves into the kernel.

### 7.0a citations.clausal
It declares the citation keys of section 4 as `citation_key/1` facts: the fixed six, the twenty-six point keys and the gate key. No other key is declared.

### 7.0b parameters.clausal
It has no statutory figures. 'Once a year' and '6 months' in Art 21(e)(iv) are part of the caller's judgement (reading 8), so no `constant_value` is declared. The file keeps the scaffold module with a comment saying so.

### 7.1 dora_rts_physical_hr_identity_and_access.clausal (the only slice)

#### Value facts owned
These facts live in this file only.
- `contract_key(Position, Key, Type)`: thirty-seven rows. Type is `fact` for the gate and `judgement` for keys 2 to 37. Positions follow section 3, giving root_exports order.
- `duty(Position, DutyAtom, ProfileKey, CitationKey, ParagraphKey)`: thirty-six rows in duty order, exactly the duty table of the order. Examples:
  - `duty(4, protection_of_premises_data_centres_and_sensitive_areas, physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, eu_reg_2024_1774_art_18_2_b, eu_reg_2024_1774_art_18_2)`
  - `duty(34, retention_period_for_point_e_i, retention_period_for_the_purposes_of_point_e_i_established, eu_reg_2024_1774_art_21, eu_reg_2024_1774_art_21)`
- `referral_citation(ProfileKey, CitationKey)`: thirty-six rows. The referral citation is equal to the duty's citation key, per THE LIMBS.
- `fixed_citations([cite(eu_reg_2024_1774_art_18_1), cite(eu_reg_2024_1774_art_18_2), cite(eu_reg_2024_1774_art_19), cite(eu_reg_2024_1774_art_20_1), cite(eu_reg_2024_1774_art_20_2), cite(eu_reg_2024_1774_art_21)])`.
- `gate_citation(eu_reg_2022_2554_art_16_1)`.

#### Rules
Each rule is one predicate with disjoint, cut-free clauses.
- **Typed values.** `judgement_value/1` holds for `true`, `false` and `unsure`. `fact_value/1` holds for `true` and `false`. Both are checked with `atom/1` first, so an unbound value or a number is `wrong_type`.
- **Input check.**
  - `well_formed_attribute_list/1` holds for a proper list whose every element is `attribute(_, _)`. It is tested without binding anything, so partial lists and unbound elements fail it.
  - `contract_key_problem(Profile, Key, Type, Problem)` gives `duplicate_key` when the key occurs twice or more (counted by `==`), and `wrong_type` when it occurs once with a value outside its type. Values of a duplicate are not read.
  - `unknown_keys_in_order/2` walks the profile and keeps the first occurrence by `==` for each key not identical to any contract key.
  - The public check has two disjoint clauses: one for a profile that is not well formed, giving `[wrong_type(profile)]`, and one for a well-formed profile, giving the collected list, possibly `[]`.
- **Gate as defeater (defeasible).**
  - `title_two_duties_rule_applies(Profile)` holds when `once(profile_get(Profile, financial_entity_is_article_16_1_entity, false))` holds.
  - `defeated(title_two_duties_rule, Profile)` holds when `once(profile_get(Profile, financial_entity_is_article_16_1_entity, true))` holds.
  - Gate absent: `\+ profile_has(Profile, financial_entity_is_article_16_1_entity)`.
  - Each query has one clause per gate route, each guarded by an empty Problems list.
- **Duty state.** `duty_state(Profile, ProfileKey, State)` gives State in `{performed, failed, uncertain, absent}`, one clause each. It is safe to read once because duplicates are refused upstream.
- **Completeness.**
  - `some_duty_failed/1` is `once(...)` over `duty/5` with state failed.
  - `every_duty_performed/1` is `\+` (a duty that is not performed).
  - `first_absent_duty_key/2` and `first_uncertain_duty_key/2` return the lowest Position, found with a guarded `once/1` over `duty/5` facts listed in position order.
- **Outstanding.**
  - `outstanding_duties/2` is a `findall` over `duty/5` with state failed, which preserves duty order.
  - `outstanding_citations/2` collects `cite(CitationKey)` for those duties and applies `sort/2` to remove duplicates.
- **PAIRS.** `relied_on_pairs(Profile, Pairs)` is a `findall` of `Key-Value` over `contract_key/3` in position order where `profile_get` succeeds. The value is exactly as given, the unsure key is included, and the gate is included when present. This is always every present pair, because each referral row's inputs are all thirty-seven keys.
- **Contract queries.** The three contract queries are defined here, one clause per step of THE LIMBS. Each clause carries the full negation of the earlier steps' guards, so exactly one clause fires. Ground results such as `complete`, `incomplete`, `none_outstanding` and `simplified_framework_entity` are folded into heads (C17).
- **Checklist requirement.** `dora_rts_physical_hr_identity_and_access_requirement(DutyAtom, Profile, Status, cite(CitationKey))` takes RequirementId FIRST. It maps the duty to its profile key and calls `check_tri/4`. It has three exclusive clauses: met, unmet and unknown.

#### Verdict atoms produced
`required/1`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`, `simplified_framework_entity`, `indeterminate/1`, `needs_legal_review/2` with `open_textured/2` and `inputs_relied_on/1`, and `input_problems/1` with `duplicate_key/1`, `wrong_type/1` and `unknown_key/1`.

#### Shared predicates
None. Nothing goes to the kernel.

#### Per-rule tests (in the slice's test file)
- **Gate routes:**
  - true, with every duty present and some false: `simplified_framework_entity` in all three queries.
  - absent: indeterminate on the gate.
  - `unsure`: `input_problems([wrong_type(financial_entity_is_article_16_1_entity)])`.
- **Required:** all thirty-six atoms, an exact list in order, with the fixed six.
- **Complete:**
  - all true gives complete.
  - duty 36 false and duty 2 unsure gives incomplete, because false is read first.
  - duty 2 unsure and duty 30 absent gives `indeterminate([access_control_policy_uses_strong_authentication_methods_where_required])`, because absent is read before unsure.
  - only duty 5 unsure gives needs_legal_review with `cite(eu_reg_2024_1774_art_18_2_b)` and the full PAIRS.
- **Outstanding:**
  - duty 4 false gives `outstanding([protection_of_premises_data_centres_and_sensitive_areas])` citing only `art_18_2_b`, not `art_18_2`.
  - duties 19, 34, 35 and 36 false give four atoms in order with the single citation `cite(eu_reg_2024_1774_art_21)`.
  - a false duty plus an absent duty gives indeterminate, because a false key does not end the query.
  - all true gives none_outstanding with the fixed six.
- **Input check:**
  - a duplicate with equal values gives duplicate_key only.
  - a judgement given `7` or `7.0` gives wrong_type.
  - an unknown key repeated is reported once.
  - two distinct unbound keys give two unknown_key problems, and the same variable twice gives one.
  - an unbound value of a contract key gives wrong_type.
  - a non-list, a partial list or an element `foo(a)` gives `[wrong_type(profile)]`.
  - the order of problems is contract problems in key order, then unknown keys.
- **Counting:** `findall` over every query gives a result list of length 1 for every fixture.
- **Negative tests:** each is paired with a positive test over the same case.

#### Checklist (#7)
One item per duty in duty order, each `item(DutyAtom, Status, cite(CitationKey))`.

### 7.2 queries.clausal
It re-exports the four contract predicates from the slice, unchanged. It adds no logic.

### 7.3 fixtures.clausal
Named cases, each with its expected Result and Citations for each query:
- `all_duties_performed`
- `article_16_1_entity`
- `gate_absent`
- `one_point_duty_failed`
- `article_21_closing_duties_failed`
- `failed_and_unsure` (complete gives incomplete; outstanding gives needs_legal_review)
- `absent_before_unsure`
- `single_unsure`
- `duplicate_key_profile`
- `unknown_key_profile`
- `not_an_attribute_list`

### 7.4 package facade
It holds the scaffold facade names of section 5 and re-exports the contract queries and the result constructors. root_exports lists the thirty-seven profile keys in the order of section 3, the duty atoms, and the verdict atoms of section 2. It does not list `true`, `false` or the bare atom `indeterminate`.
