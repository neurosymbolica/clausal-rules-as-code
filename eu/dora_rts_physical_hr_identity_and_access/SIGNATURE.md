# SIGNATURE — eu/dora_rts_physical_hr_identity_and_access

## Public query surface (summary)

The CALLED CONTRACT is formed by four predicates. Each takes PROFILE and yields EXACTLY ONE solution for every term:

- `physical_hr_identity_and_access_duties_required/3`
- `physical_hr_identity_and_access_duties_complete/3`
- `physical_hr_identity_and_access_duties_outstanding/3`
- `dora_rts_physical_hr_identity_and_access_input_problems/2`

The scaffold facade wraps them. The verdict term is:

`decide_dora_rts_physical_hr_identity_and_access(PROFILE, dora_rts_physical_hr_identity_and_access_verdict(STATUS, CITATIONS))`

`dora_rts_physical_hr_identity_and_access_status(PROFILE, STATUS)` gives STATUS alone. STATUS is the RESULT of the `complete` query.

Totality and determinism hold by construction:

- Every query is a chain of mutually exclusive, cut-free clause routes.
- Each route is guarded by disjoint conditions on the input check, the gate, and the first false / absent / unsure duty.
- Duplicate keys cannot produce a second `profile_get/3` solution, because the input check fires first on any duplicate.

No figure is imported. This order has no statutory numeric value: the yearly and six-monthly intervals of Art 21(e)(iv) are named, not computed (reading (8)).

## Verdict STATUS atoms (replacing the scaffold placeholders)

The placeholder `{ required, permitted, not_applicable }` is replaced.

**Final answers**

- `complete`: all thirty-six duties are judged performed.
- `incomplete`: some duty key is `false`.
- `simplified_framework_entity`: the gate is true. Cites `eu_reg_2022_2554_art_16_1`.
- `required(DUTIES)`: compound; returned by the `required` query only.
- `outstanding(DUTIES)` and `none_outstanding`: returned by the `outstanding` query only.

**Status compounds (non-final; CITATIONS is always `[]`)**

- `indeterminate([KEY])`: exactly one bare key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`. The context list may be followed by an unscored `provenance(CLAUSE, CITATIONS)`.
- `input_problems(PROBLEMS)`. PROBLEMS terms are `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)`.

The result constructors are exported and never called as queries:

`required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

**`verdict_vocabulary`**

- Atoms: `complete`, `incomplete`, `simplified_framework_entity`, `none_outstanding`.
- Compounds: `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `input_problems/1`.
- `true` and `false` are never pinned in `verdict_vocabulary` or `root_exports`.

## Profile keys (37, in root_exports / input_contract order)

PROFILE is `[attribute(KEY, VALUE), ...]` and is read ONLY with `profile_get/3`. No key is numeric and no key is a date.

Key 1 is a crisp fact. Its type is `boolean`, meaning the atoms `true` or `false`; `unsure` is `wrong_type`.

1. `financial_entity_is_article_16_1_entity`

Keys 2 to 37 are judgements. Their type is `one_of boolean or unsure`: the atoms `true`, `false` or `unsure`.

2. `physical_and_environmental_security_policy_specified_documented_and_implemented`
3. `physical_security_policy_designed_in_light_of_threat_landscape_classification_and_risk_profile`
4. `physical_security_policy_refers_to_section_on_physical_access_controls`
5. `physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas`
6. `physical_security_policy_contains_measures_securing_ict_assets_within_and_outside_premises`
7. `physical_security_policy_contains_measures_of_appropriate_maintenance`
8. `physical_security_policy_contains_clear_desk_policy_for_papers`
9. `physical_security_policy_contains_clear_screen_policy_for_information_processing_facilities`
10. `physical_security_policy_contains_measures_protecting_unattended_ict_assets`
11. `human_resource_policy_identifies_and_assigns_ict_security_responsibilities`
12. `human_resource_policy_requires_staff_to_be_informed_of_and_adhere_to_ict_security_policies`
13. `human_resource_policy_requires_staff_to_be_aware_of_reporting_channels`
14. `human_resource_policy_requires_staff_to_return_assets_upon_termination_of_employment`
15. `identity_management_policies_and_procedures_developed_documented_and_implemented`
16. `identity_management_assigns_unique_identity_corresponding_to_unique_user_account`
17. `identity_management_contains_lifecycle_management_process_for_identities_and_accounts`
18. `records_of_all_identity_assignments_maintained_and_kept`
19. `automated_solutions_for_lifecycle_identity_management_deployed_where_feasible_and_appropriate`
20. `access_control_policy_developed_documented_and_implemented`
21. `access_control_policy_assigns_access_rights_on_need_to_know_need_to_use_and_least_privilege`
22. `access_control_policy_contains_segregation_of_duties`
23. `access_control_policy_contains_provision_on_user_accountability`
24. `access_control_policy_contains_provision_on_restrictions_of_access_to_ict_assets`
25. `account_management_procedures_assign_roles_for_granting_reviewing_and_revoking_access_rights`
26. `account_management_procedures_assign_privileged_emergency_and_administrator_access_on_need_to_use_or_ad_hoc_basis`
27. `account_management_procedures_withdraw_access_rights_without_undue_delay`
28. `account_management_procedures_update_access_rights_where_necessary_and_at_the_required_intervals`
29. `access_control_policy_uses_authentication_methods_commensurate_to_classification_and_risk_profile`
30. `access_control_policy_uses_strong_authentication_methods_where_required`
31. `physical_access_controls_identify_and_log_persons_authorised_to_access_premises`
32. `physical_access_rights_to_critical_ict_assets_granted_to_authorised_persons_only`
33. `physical_access_to_premises_data_centres_and_sensitive_areas_monitored`
34. `physical_access_rights_reviewed_and_unnecessary_rights_promptly_revoked`
35. `retention_period_for_the_purposes_of_point_e_i_established`
36. `dedicated_accounts_used_for_administrative_tasks_where_possible`
37. `automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate`

## Citation-key atoms (citations.clausal; canonical lexicon scheme; emitted only as cite(KEY))

**Gate**

- `eu_reg_2022_2554_art_16_1`

**Paragraph-level and whole-article keys (THE FIXED CITATIONS)**

- `eu_reg_2024_1774_art_18_1`
- `eu_reg_2024_1774_art_18_2`
- `eu_reg_2024_1774_art_19`
- `eu_reg_2024_1774_art_20_1`
- `eu_reg_2024_1774_art_20_2`
- `eu_reg_2024_1774_art_21`

**Point keys**

- `eu_reg_2024_1774_art_18_2_a`
- `eu_reg_2024_1774_art_18_2_b`
- `eu_reg_2024_1774_art_18_2_c`
- `eu_reg_2024_1774_art_18_2_d`
- `eu_reg_2024_1774_art_18_2_e_i`
- `eu_reg_2024_1774_art_18_2_e_ii`
- `eu_reg_2024_1774_art_19_a`
- `eu_reg_2024_1774_art_19_b_i`
- `eu_reg_2024_1774_art_19_b_ii`
- `eu_reg_2024_1774_art_19_b_iii`
- `eu_reg_2024_1774_art_20_2_a`
- `eu_reg_2024_1774_art_20_2_b`
- `eu_reg_2024_1774_art_21_a`
- `eu_reg_2024_1774_art_21_b`
- `eu_reg_2024_1774_art_21_c`
- `eu_reg_2024_1774_art_21_d`
- `eu_reg_2024_1774_art_21_e_i`
- `eu_reg_2024_1774_art_21_e_ii`
- `eu_reg_2024_1774_art_21_e_iii`
- `eu_reg_2024_1774_art_21_e_iv`
- `eu_reg_2024_1774_art_21_f_i`
- `eu_reg_2024_1774_art_21_f_ii`
- `eu_reg_2024_1774_art_21_g_i`
- `eu_reg_2024_1774_art_21_g_ii`
- `eu_reg_2024_1774_art_21_g_iii`
- `eu_reg_2024_1774_art_21_g_iv`

No shortened or invented atom is used.

RTS Art 1, RTS Art 28(1), DORA Art 4(1) and DORA Art 15(b) are quoted in NOTES for readings (2), (15) and (16). They are never emitted. They get a citation fact only if the canonical lexicon already carries the key.

## Public predicates (one line each)

- `physical_hr_identity_and_access_duties_required(Profile, Result, Citations)`: steps R0, R-G1, R-G2, R1.
  - Gives `required(AllThirtySixDutiesInDutyOrder)` with THE FIXED CITATIONS, `simplified_framework_entity` with `[cite(eu_reg_2022_2554_art_16_1)]`, or a status compound.
  - Reads the gate only and never refers.
  - Cites RTS Arts 18 to 21 and DORA Art 16(1).
- `physical_hr_identity_and_access_duties_complete(Profile, Result, Citations)`: steps S0, S-G1, S-G2, S1 (any false → `incomplete`), S2 (all true → `complete`), S3 (first absent duty key → `indeterminate([Key])`), S4 (first unsure → `needs_legal_review`).
  - Final answers carry THE FIXED CITATIONS.
  - Cites RTS Arts 18 to 21 and DORA Art 16(1).
- `physical_hr_identity_and_access_duties_outstanding(Profile, Result, Citations)`: steps M0, M-G1, M-G2, M1 (first absent duty key), M2 (first unsure), M3.
  - M3 gives `none_outstanding` with THE FIXED CITATIONS, or `outstanding(FailingDutiesInDutyOrder)` with each failing duty's own citation keys, deduplicated.
  - Cites RTS Arts 18 to 21 and DORA Art 16(1).
- `dora_rts_physical_hr_identity_and_access_input_problems(Profile, Problems)`: THE INPUT CHECK.
  - Lists `duplicate_key` or else `wrong_type` per contract key in key order, then `unknown_key` in first-occurrence order (`==` identity).
  - `[wrong_type(profile)]` for a non-attribute-list.
  - Never fails and never raises.
  - Basis: input_contract.
- `decide_dora_rts_physical_hr_identity_and_access(Profile, dora_rts_physical_hr_identity_and_access_verdict(Status, Citations))`: query type #13 compliance_check. Is the entity's state compliant with RTS Arts 18 to 21?
  - Status and Citations are exactly those of the `complete` query.
  - Cites RTS Arts 18 to 21 and DORA Art 16(1).
- `dora_rts_physical_hr_identity_and_access_status(Profile, Status)`: query type #2 eligibility-style verdict.
  - Status is one of `complete`, `incomplete`, `simplified_framework_entity`, `indeterminate([Key])`, `needs_legal_review(...)` or `input_problems(...)`.
  - One solution.
  - Cites as the `complete` query.
- `dora_rts_physical_hr_identity_and_access_checklist(Profile, Checklist)`: query type #7 justification, one solution.
  - Input problems give `[]`.
  - Gate true gives `[item(article_16_1_simplified_framework, met, cite(eu_reg_2022_2554_art_16_1))]`.
  - Otherwise thirty-six `item(DutyAtom, Status, cite(ReferralKey))` in duty order, each Status `met`, `unmet(Reason)` or `unknown([Key])`.
  - Built with `formalize_lib:eval_requirements/4` over the slice's `requirement/4`.
  - Every item carries `cite(...)`, met items included.
- `dora_rts_physical_hr_identity_and_access_what_if(Profile, Key, Value, Status)`: the status after overriding Key with Value.
  - Uses `query_combinators:what_if/5` with the closure `dora_rts_physical_hr_identity_and_access_status`.
  - The overridden profile is input-checked like any other.
- `dora_rts_physical_hr_identity_and_access_fixture(Name, Profile)` (fixtures.clausal): named profiles.
  - Coverage:
    - all true;
    - one false per article;
    - gate true;
    - gate absent;
    - first absent duty;
    - absent plus false (`complete` → `incomplete`, `outstanding` → `indeterminate`);
    - unsure only;
    - unsure plus absent (absent named first);
    - duplicate, wrong type, unknown key, unbound key and non-list profile.
  - Used by all seven test modes.

## Planned reuse (manifest `uses:`)

**`formalize_lib`**

- `profile_get/3`, `profile_has/2`, `profile_lacks/2`: all profile reads.
- `check_tri/4`: the met / unmet / unknown row of each duty in the checklist. P2 verifies its handling of the atom `unsure`. If it does not map `unsure` to unknown, wrap it, without cloning it (C15).
- `eval_requirements/4`, `item/3`, `unmet/1`, `unknown/1`, `attribute/2`: the checklist.
- `not_defeated/3`: the gate as defeater, with a guarded `once/1` defeater goal, cut-free.
- `memberd/2`, `not_member/2`: citation deduplication.

**`kit/query_combinators`**

- `what_if/5`: the what_if facade.

**`validate_props`**

- `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`: the test modes.

**Not used, and why**

- `compliance_lib`: its deny-overrides modality lattice is not this order's ordered first-absent / first-unsure precedence. Using it would change the scored answers. The #13 surface is the facade `decide/2`.
- `deadline_lib`, `date_time`, `rolling_window`: no date is read.
- `currency_vocab`, `vat_category`, `country`, planner and optimization: not relevant.
- `assess/6`: not used for the contract answers, because its labels cannot express `simplified_framework_entity` or the S1-before-S3 precedence. `eval_requirements/4` gives the checklist instead.

## Layout (unchanged)

`kernel -> citations -> parameters -> dora_rts_physical_hr_identity_and_access -> queries -> fixtures -> package facade`

- **parameters.clausal**: holds no statutory figure. It carries only a comment recording that none exists (reading (8)).
- **queries.clausal**: holds the four contract predicates and the facade glue. It composes the slice.

### kernel.clausal (shared floor; only what more than one module needs)

- `dora_rts_physical_hr_identity_and_access_contract_key(Ordinal, Key, Type)`: 37 facts. Type is `fact_boolean` for the gate and `judgement_tri_state` for the rest. They are in root_exports order, and both the input check and PAIRS read them.
- `dora_rts_physical_hr_identity_and_access_input_problems/2`, with local helpers:
  - attribute-list recognition: proper list, every element `attribute(_, _)`, no unbound element;
  - per-key occurrence count by `==`;
  - type check: an unbound value is `wrong_type`, and so is any number;
  - unknown keys in first-occurrence order, `==` deduplicated.
- `dora_rts_physical_hr_identity_and_access_inputs_relied_on(Profile, Pairs)`: every present contract key as `Key-Value`, in key order, with the value exactly as given.
- `dora_rts_physical_hr_identity_and_access_gate(Profile, GateState)`: one clause per disjoint route, with the state folded into the head. GateState is `article_16_1_entity`, `not_article_16_1_entity` or `gate_absent`.
- `dora_rts_physical_hr_identity_and_access_defeated_by_article_16_1(DutyAtom, Profile) :- once(profile_get(Profile, financial_entity_is_article_16_1_entity, true)).` This is the guarded `once/1` defeater consumed through `not_defeated/3`.

## Slice: dora_rts_physical_hr_identity_and_access.clausal

The slice is self-contained for the legal concept 'the duties of RTS Arts 18 to 21'.

**Statutory VALUE facts owned**

- The duty table: 36 facts.

  `dora_rts_physical_hr_identity_and_access_duty(Ordinal, DutyAtom, ProfileKey, CitationKey, ParagraphKey)`

  These are in DUTY ORDER, exactly the rows of THE THIRTY-SIX DUTIES. For example:

  `duty(1, physical_and_environmental_security_policy, physical_and_environmental_security_policy_specified_documented_and_implemented, eu_reg_2024_1774_art_18_1, eu_reg_2024_1774_art_18_1)`

  The referral citation equals CitationKey for every duty, as THE LIMBS list.
- `dora_rts_physical_hr_identity_and_access_fixed_citations(Citations)`: the six paragraph-level `cite/1` terms.
- No thresholds, periods or money. The Art 21(e)(iv) intervals are deliberately not values (Q8).

**Duty atoms (DUTY ORDER)**

1. `physical_and_environmental_security_policy`
2. `physical_security_policy_design_basis`
3. `reference_to_physical_access_controls_section`
4. `protection_of_premises_data_centres_and_sensitive_areas`
5. `securing_of_ict_assets_within_and_outside_premises`
6. `appropriate_maintenance_of_assets_and_access_control_devices`
7. `clear_desk_policy_for_papers`
8. `clear_screen_policy`
9. `protection_of_unattended_ict_assets`
10. `ict_security_responsibilities`
11. `staff_informed_of_and_adhering_to_ict_security_policies`
12. `staff_aware_of_reporting_channels`
13. `return_of_assets_upon_termination_of_employment`
14. `identity_management_policies_and_procedures`
15. `unique_identity_for_each_user_account`
16. `identity_and_account_lifecycle_management_process`
17. `records_of_identity_assignments`
18. `automated_identity_lifecycle_solutions`
19. `access_control_policy`
20. `need_to_know_and_least_privilege_access_rights`
21. `segregation_of_duties`
22. `user_accountability`
23. `restrictions_of_access_to_ict_assets`
24. `roles_for_granting_reviewing_and_revoking_access`
25. `privileged_emergency_and_administrator_access`
26. `withdrawal_of_access_rights`
27. `update_of_access_rights`
28. `authentication_methods_commensurate_to_classification_and_risk`
29. `strong_authentication_methods`
30. `identification_and_logging_of_authorised_persons`
31. `physical_access_rights_to_critical_ict_assets`
32. `monitoring_of_physical_access`
33. `review_of_physical_access_rights`
34. `retention_period_for_point_e_i`
35. `dedicated_administrative_accounts`
36. `automated_privileged_access_management`

**Rules and requirements**

- `dora_rts_physical_hr_identity_and_access_requirement(DutyAtom, Profile, Status, Citation)`. The arguments are in the order the kit calls them.
  - There are three disjoint clauses per duty, generic over the table:
    - `met` when the key is `true`;
    - `unmet(duty_not_performed(DutyAtom))` when it is `false`;
    - `unknown([Key])` when it is `unsure` or absent.
  - Citation is `cite(CitationKey)`.
  - The rule is guarded by `not_defeated/3` with the Art 16(1) defeater, so it runs only when the gate is false.
- `dora_rts_physical_hr_identity_and_access_duty_states(Profile, States)`: ordered recursion over the table. Each entry is `state(DutyAtom, Key, Value)` with Value one of `true`, `false`, `unsure` or `absent`. It uses disjoint `profile_has/2` / `profile_lacks/2` clauses and no cut.
- `dora_rts_physical_hr_identity_and_access_first_with_value(States, Value, Key)`: the first key in duty order with Value, or the atom `none` via a disjoint clause. This drives S3/M1 (`absent`), S4/M2 (`unsure`) and S1 (`false`), each answered once.
- `dora_rts_physical_hr_identity_and_access_failing_duties(States, Duties)`: the false duties in duty order.
- `dora_rts_physical_hr_identity_and_access_outstanding_citations(Duties, Citations)`: each duty's CitationKey, written once.
- `dora_rts_physical_hr_identity_and_access_referral(Key, cite(CitationKey))`: the referral row for each judgement key. Its inputs are all thirty-seven keys.
- Per-rule tests: one met/unmet/unknown triple per duty, each negative test paired with a positive one over the same case; the citation of every row; the duty order of the whole list.

**Verdict atoms produced by this slice**

- `complete`, `incomplete`, `simplified_framework_entity`, `none_outstanding`, `required/1` and `outstanding/1`.
- The status compounds `indeterminate/1`, `needs_legal_review/2` with `open_textured/2`, and `input_problems/1`. These are assembled in queries.clausal from the slice's route predicates.

**Predicates shared with another module (and so in kernel.clausal, not here)**

- `dora_rts_physical_hr_identity_and_access_contract_key/3`
- `dora_rts_physical_hr_identity_and_access_input_problems/2`
- `dora_rts_physical_hr_identity_and_access_inputs_relied_on/2`
- `dora_rts_physical_hr_identity_and_access_gate/2`
- `dora_rts_physical_hr_identity_and_access_defeated_by_article_16_1/2`

Nothing else is shared.
