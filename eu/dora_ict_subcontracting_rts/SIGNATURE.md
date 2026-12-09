# SIGNATURE — eu/dora_ict_subcontracting_rts

## Public query surface

The package facade keeps the scaffold names:

- `decide_dora_ict_subcontracting_rts(PROFILE, dora_ict_subcontracting_rts_verdict(STATUS, CITATIONS))`
- `dora_ict_subcontracting_rts_status(PROFILE, STATUS)`
- `dora_ict_subcontracting_rts_checklist(PROFILE, CHECKLIST)`
- `dora_ict_subcontracting_rts_what_if(PROFILE, KEY, VALUE, VERDICT)`

These delegate to the six contract predicates of the order: the five queries and the input check. The facade verdict is the answer of `ict_subcontracting_duties_complete` (query type #2 eligibility and #13 compliance check: are the RTS duties satisfied for this arrangement).

PROFILE is an attribute list `[attribute(Key, Value), ...]` of up to 46 keys. It is read ONLY with `profile_get/3`, by presence first and then by value. There are no numeric keys and no date keys: the order reads no amount and no date (reading (17)).

### Totality and determinism

Every public predicate yields EXACTLY ONE solution for every term:

- the clause guards are mutually exclusive;
- defeaters use guarded `once/1`, cut-free;
- the input check never fails or raises.

There are no imported statutory figures; nothing is re-declared.

## Verdict STATUS atoms (replace the placeholder `{required, permitted, not_applicable}`)

### Final answers

| Answer | Form | Query or queries |
|---|---|---|
| `required(DUTIES)` | arity 1 | `ict_subcontracting_duties_required` |
| `complete` | atom | `ict_subcontracting_duties_complete` |
| `incomplete` | atom | `ict_subcontracting_duties_complete` |
| `none_outstanding` | atom | `ict_subcontracting_duties_outstanding` |
| `outstanding(DUTIES)` | arity 1 | `ict_subcontracting_duties_outstanding` |
| `permitted_termination_grounds(GROUNDS)` | arity 1 | `ict_subcontracting_termination_grounds` |
| `cases_occurred(GROUNDS)` | arity 1 | `ict_subcontracting_termination_cases_occurred` |
| `no_case_occurred` | atom | `ict_subcontracting_termination_cases_occurred` |
| `no_critical_or_important_function_supported` | atom | all five queries |

### Status compounds

All status compounds have CITATIONS [].

- `indeterminate([KEY])`: exactly one key. The bare atom `indeterminate` is NEVER written.
- `needs_legal_review(open_textured(KEY, cite(CitationKey)), [inputs_relied_on(PAIRS)])`: optionally followed by one unscored `provenance(Clause, Citations)`.
- `input_problems(PROBLEMS)`: PROBLEMS is drawn from `duplicate_key(KEY)`, `wrong_type(KEY)`, `wrong_type(profile)` and `unknown_key(KEY)`.

### Result constructors

These are exported and never called as queries: `required/1`, `outstanding/1`, `permitted_termination_grounds/1`, `cases_occurred/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

### Checklist (eligibility labels)

The checklist uses `labels(complete, indeterminate, incomplete)` for assess/6 items only. The decision exposed is always the LIMBS decision.

## Profile keys (46, root_exports / input_contract order)

Types:

- `judgement` is `one_of [true, false, unsure]`.
- `fact` is `boolean` (the atoms true and false only; unsure is wrong_type).

### Scope key

1. `supports_critical_or_important_function` (judgement; referral `cite(eu_reg_2022_2554_art_30_5)`)

### Triggers (fact)

2. `financial_entity_is_responsible_parent_undertaking`
3. `subcontracting_of_critical_or_important_function_services_permitted`
4. `provider_subcontracts_critical_or_important_function_services`
5. `contract_changes_needed_to_comply_with_subcontracting_standards`
6. `financial_entity_considers_material_changes_exceed_risk_tolerance`

### Duty keys (judgement, in duty order; referral citation in brackets)

7. `financial_entity_takes_into_account_size_risk_profile_and_complexity` (art_1)
8. `parent_ensures_subcontracting_conditions_implemented_consistently_across_group` (art_2)
9. `permission_to_subcontract_decided_before_entering_into_arrangement` (art_3_1)
10. `assessed_provider_due_diligence_selects_and_assesses_subcontractors` (art_3_1_a)
11. `assessed_provider_identifies_and_informs_on_all_subcontractors` (art_3_1_b)
12. `assessed_provider_subcontracts_enable_entity_compliance` (art_3_1_c)
13. `assessed_subcontractor_grants_same_access_and_inspection_rights` (art_3_1_d)
14. `assessed_provider_able_to_monitor_ict_risks_of_subcontractors` (art_3_1_e)
15. `assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service` (art_3_1_f)
16. `assessed_impact_of_possible_subcontractor_failure` (art_3_1_g)
17. `assessed_risks_of_location_of_potential_subcontractors` (art_3_1_h)
18. `assessed_ict_concentration_risks_at_entity_level` (art_3_1_i)
19. `assessed_obstacles_to_audit_inspection_and_access_rights` (art_3_1_j)
20. `risk_assessment_of_points_f_to_j_periodically_carried_out` (art_3_2)
21. `contract_identifies_services_eligible_for_subcontracting_and_conditions` (art_4_1)
22. `contract_specifies_provider_responsible_for_subcontracted_services` (art_4_1_a)
23. `contract_specifies_provider_monitors_all_subcontracted_services` (art_4_1_b)
24. `contract_specifies_provider_monitoring_and_reporting_obligations` (art_4_1_c)
25. `contract_specifies_provider_assesses_subcontractor_location_risks` (art_4_1_d)
26. `contract_specifies_location_of_data_processed_or_stored_by_subcontractor` (art_4_1_e)
27. `contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations` (art_4_1_f)
28. `contract_specifies_provider_ensures_continuity_throughout_chain` (art_4_1_g)
29. `contract_specifies_subcontracts_contain_contingency_plans_and_service_levels` (art_4_1_h)
30. `contract_specifies_subcontracts_specify_ict_security_standards` (art_4_1_i)
31. `contract_specifies_subcontractor_grants_access_inspection_and_audit_rights` (art_4_1_j)
32. `contract_specifies_provider_notifies_material_subcontracting_changes` (art_4_1_k)
33. `contract_specifies_financial_entity_right_to_terminate` (art_4_1_l)
34. `contract_changes_implemented_in_timely_manner` (art_4_2)
35. `planned_implementation_timeline_documented` (art_4_2)
36. `contract_provides_information_on_intended_material_changes_well_in_time` (art_5_1)
37. `contract_contains_reasonable_notice_period_to_approve_or_object` (art_5_2)
38. `provider_informed_that_changes_exceed_risk_tolerance` (art_5_4_a)
39. `changes_objected_to_and_modifications_requested` (art_5_4_b)

Each bracketed suffix expands to the full citation atom with the prefix `eu_reg_2025_532_`, so `art_3_1_a` means `eu_reg_2025_532_art_3_1_a`.

### Record keys (read by the termination queries only)

40. `recorded_changes_are_material_changes_to_subcontracting_arrangements` (judgement; referral `cite(eu_reg_2025_532_art_6)`)
41. `provider_implemented_recorded_changes` (fact)
42. `financial_entity_objected_to_recorded_changes` (fact)
43. `financial_entity_requested_modifications_to_subcontracting_arrangements` (fact)
44. `recorded_changes_implemented_before_end_of_notice_period` (fact)
45. `financial_entity_approved_recorded_changes` (fact)
46. `provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted` (fact)

## Citation-key atoms (canonical lexicon; never shortened)

- **DORA:** `eu_reg_2022_2554_art_30_5`
- **RTS Arts 1 to 3:**
  - `eu_reg_2025_532_art_1`
  - `eu_reg_2025_532_art_2`
  - `eu_reg_2025_532_art_3_1`
  - `eu_reg_2025_532_art_3_1_a` to `eu_reg_2025_532_art_3_1_j` (ten atoms: a, b, c, d, e, f, g, h, i, j)
  - `eu_reg_2025_532_art_3_2`
- **RTS Art 4:**
  - `eu_reg_2025_532_art_4_1`
  - `eu_reg_2025_532_art_4_1_a` to `eu_reg_2025_532_art_4_1_l` (twelve atoms: a to l)
  - `eu_reg_2025_532_art_4_2`
- **RTS Art 5:**
  - `eu_reg_2025_532_art_5_1`
  - `eu_reg_2025_532_art_5_2`
  - `eu_reg_2025_532_art_5_4`
  - `eu_reg_2025_532_art_5_4_a`
  - `eu_reg_2025_532_art_5_4_b`
- **RTS Art 6:**
  - `eu_reg_2025_532_art_6`
  - `eu_reg_2025_532_art_6_a`
  - `eu_reg_2025_532_art_6_b`
  - `eu_reg_2025_532_art_6_c`

### Named citation lists

- **FIXED CITATIONS:** the nine paragraph keys art_1, art_2, art_3_1, art_3_2, art_4_1, art_4_2, art_5_1, art_5_2 and art_5_4, each as `cite(...)`.
- **ARTICLE 6 CITATIONS:** art_6, art_6_a, art_6_b and art_6_c, each as `cite(...)`.

## Public predicates

- `ict_subcontracting_duties_required(Profile, Result, Citations)`: steps R0, R-G1 to R-G3, R1, R2. Reads only the scope key and the triggers. The result is `required(Duties)` in duty order, citing the paragraph of each listed duty. RTS Arts 1 to 5; DORA Art 30(5).
- `ict_subcontracting_duties_outstanding(Profile, Result, Citations)`: steps M0, M-G1 to M-G3, M1 to M3. The whole list is wanted. The result is `outstanding(Duties)` with each duty's own citations, or `none_outstanding` with the FIXED CITATIONS. RTS Arts 1 to 5.
- `ict_subcontracting_termination_grounds(Profile, Result, Citations)`: steps E0, E-G1 to E-G3, E1. Reads the scope key only. The result is `permitted_termination_grounds([the three grounds])` with the ARTICLE 6 CITATIONS. RTS Art 6.
- `ict_subcontracting_termination_cases_occurred(Profile, Result, Citations)`: steps F0, F-G1 to F-G3, F1 to F3. Gives `cases_occurred(Grounds)` or `no_case_occurred`. An absent key of an open ground is named in root_exports order; an unsure materiality is referred with `cite(eu_reg_2025_532_art_6)`. RTS Art 6(a) to (c).
- `dora_ict_subcontracting_rts_input_problems(Profile, Problems)`: THE INPUT CHECK, in the order duplicate_key / wrong_type per contract key, then unknown_key in first-occurrence order (identity `==`). Gives `[wrong_type(profile)]` for a non-attribute list. Never fails or raises. Input contract.
- `decide_dora_ict_subcontracting_rts(Profile, dora_ict_subcontracting_rts_verdict(Status, Citations))`: the facade. Status and Citations are exactly those of `ict_subcontracting_duties_complete`. RTS Arts 1 to 5.
- `dora_ict_subcontracting_rts_status(Profile, Status)`: Status only, from the facade decision. RTS Arts 1 to 5.
- `dora_ict_subcontracting_rts_checklist(Profile, Checklist)`: (query #7 justification) one `item(DutyAtom, Status, cite(ParagraphKey))` per duty that applies or is open, in duty order. Status is `met`, `unmet(not_performed)` or `unknown([Key])`; each item carries its cite. Built with `eval_requirements/4` over the closure `dora_ict_subcontracting_rts_requirement`. RTS Arts 1 to 5.
- `dora_ict_subcontracting_rts_requirement(DutyAtom, Profile, Status, Citation)`: the requirement closure for assess/6 and eval_requirements/4, with RequirementId first. It has three mutually exclusive clauses per status, using `check_tri/4` on the duty key. Not-applicable duties are excluded upstream by trigger.
- `dora_ict_subcontracting_rts_what_if(Profile, Key, Value, Verdict)`: (query #13 compliance check of a proposed action, for example 'if this duty were performed') overrides one key through `what_if/5` and re-decides with the closure `decide_dora_ict_subcontracting_rts`.
- `dora_ict_subcontracting_rts_fixture(Name, Profile)` and `dora_ict_subcontracting_rts_fixture_expected(Name, Query, Result, Citations)`: fixtures (fixtures.clausal).

## Planned reuse (manifest `uses:`)

- **formalize_lib:** `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `check_tri/4`, `eval_requirements/4`, `assess/6`, `not_defeated/3`, `memberd/2`, `not_member/2`, `item/3`, `unmet/1`, `unknown/1`, `labels/3`, `attribute/2`. Vocabulary: `met`, `applicable`, `inapplicable`.
- **kit.query_combinators:** `what_if/5` and `override_key/4`, for the facade what_if.
- **validate_props:** `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1` (tests).

Not used:

- deadline_lib and date_time: no dates are read.
- currency, vat and country vocabularies: no money and no countries.
- kit.compliance_lib: modality lattice not needed. The duties are a single bearer's checklist, and Article 6 is a right that is never resolved into a modality.

There is no `_common` family backbone predicate beyond formalize_lib.

## Slice: dora_ict_subcontracting_rts.clausal

### Value facts owned by this slice

There are no numeric thresholds, periods or `constant_value` figures; the RTS sets none.

- `duty(Order, DutyAtom, ProfileKey, Trigger, Citations)`: 33 facts, as in the table above. Trigger is `always` or a trigger key. Citations is the list from the duty table, with the paragraph key last.
- `trigger_key(Key)`: 5 facts.
- `referral_citation(Key, cite(CitationKey))`: 35 facts (34 duty-side keys + record key 40).
- `fixed_citations(List)`: the nine paragraph keys.
- `ground(Order, GroundAtom, cite(CitationKey))`: 3 facts.
- `article_6_citations(List)`.
- `ground_holds/2` and `ground_ruled_out/2`: the conditions per ground, as in INTERFACE - THE RECORD KEYS AND THE GROUNDS.

### Rules and requirements

- Duty state, by duty and profile:
  - `duty_applies/2`: no condition, or trigger true.
  - `duty_open/2`: no condition, or trigger not false.
  - `duty_fails/2`: applies, and key false.
- Complete-query helpers: `key_can_change_answer/2` (S3 a/b), `key_decides_alone/2` and `key_behind/3`.
- Outstanding-query helper: `key_can_change_list/2` (M1).
- Termination helpers: `ground_open/2` and `first_absent_record_key_of_open_ground/2` (F2).
- `scope_unsure_wrap/3`, implementing R-G3, S-G3, M-G3 and F-G3:
  - `indeterminate` passes through;
  - any other answer becomes the scope referral.
- `pairs_present/2`: every present key in root_exports order, values as given.
- Defeasible structure:
  - routes are the clause-head-folded verdicts (C17);
  - each later route is guarded by `not_defeated(RuleId, Profile, dora_ict_subcontracting_rts_defeater)`;
  - the defeaters are input_problems non-empty, scope false, scope absent and S1 duty-fails;
  - each is called under `once/1`.

### Verdict atoms

All statuses listed in 'Verdict STATUS atoms', plus duty atoms (33) and ground atoms (3). Duty and ground atoms are result atoms only, never profile keys.

### Shared with another slice

None. There is only one determination slice. The only predicates placed in `kernel.clausal` are those the facade, queries and fixtures layers also call:

- `contract_key(Order, Key, Type)`: 46 facts. Type is `judgement` or `fact`.
- `dora_ict_subcontracting_rts_input_problems/2`.
- `value_has_type/2`.

## Other layers

- **citations.clausal:** `citation_vocabulary/1`, holding the 32 atoms above.
- **parameters.clausal:** empty of figures; it records 'no statutory figures' and the pin metadata only.
- **queries.clausal:** the six contract predicates and the facade.
- **fixtures.clausal:** fixtures covering each step:
  - each step of R, S, M, E and F;
  - each input problem kind;
  - scope unsure with a missing key;
  - points (a) and (b) holding together.
- **Tests (seven modes):** load, unit per duty and per ground, fixtures, properties (totality and determinism via validate_props), citations, mutations, docs.
