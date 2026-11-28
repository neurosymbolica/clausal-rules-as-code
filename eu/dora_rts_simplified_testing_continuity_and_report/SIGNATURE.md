# SIGNATURE — eu/dora_rts_simplified_testing_continuity_and_report

## Public query surface

The domain exposes:

- the three contract queries;
- the input check;
- the compliance check (query type #13);
- the scaffold facade:
  - `decide_dora_rts_simplified_testing_continuity_and_report(PROFILE, dora_rts_simplified_testing_continuity_and_report_verdict(STATUS, CITATIONS))`
  - `dora_rts_simplified_testing_continuity_and_report_status/2`
  - `dora_rts_simplified_testing_continuity_and_report_checklist/2` (eligibility #2 + justification #7)
  - `dora_rts_simplified_testing_continuity_and_report_what_if/4`
  - `dora_rts_simplified_testing_continuity_and_report_fixture/2`

PROFILE is an attribute list `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3` (presence first, then value).

Totality and determinism: every public predicate yields EXACTLY ONE solution for every term (the scorer counts solutions). Routes are disjoint clauses, with no `!`, `->` or `*->`. Ground outputs are folded into the clause heads (C17).

There are no numeric figures and nothing is imported from another domain. The statutory value facts are the duty table, the citation table and the fixed citations, owned by the slice.

## Verdict STATUS atoms (replacing the placeholder `{required, permitted, not_applicable}`)

### Final RESULTs

- `required(DUTIES)` — duties_required only. DUTIES is a non-empty list in DUTY ORDER.
- `complete` — duties_complete.
- `incomplete` — duties_complete.
- `none_outstanding` — duties_outstanding.
- `outstanding(DUTIES)` — duties_outstanding. DUTIES is a non-empty list in DUTY ORDER.
- `not_article_16_1_entity` — all three queries.

### Status compounds (never final; CITATIONS always `[]`)

- `indeterminate([KEY])`
  - Exactly one bare key atom.
  - The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`
  - An unscored `provenance(CLAUSE, CITATIONS)` may optionally follow the `inputs_relied_on` item.
- `input_problems(PROBLEMS)`
  - PROBLEMS holds `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)` terms, in the scored order.

### Result constructors (exported, never called as queries)

`required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `dora_rts_simplified_testing_continuity_and_report_verdict/2`.

### Facade labels (for `assess/6`)

`labels(complete, indeterminate, incomplete)`.

## Profile keys (forty-two, in root_exports = input_contract order)

There are no numeric or date keys. Values are the atoms `true` / `false` (type `fact`), or `true` / `false` / `unsure` (type `judgement`). They are never strings or Python booleans.

### Gate and triggers (type `fact`)

1. `financial_entity_is_article_16_1_entity` — fact (THE GATE).
2. `authority_requested_framework_review_report` — fact (trigger).
3. `framework_review_initiated_following_supervisory_instructions` — fact (trigger).
4. `framework_review_initiated_following_ict_related_incidents` — fact (trigger).

### Duty keys (type `judgement`)

5. `ict_security_testing_plan_established_and_implemented`
6. `ict_security_measures_reviewed_assessed_and_tested`
7. `security_test_results_evaluated_and_measures_updated`
8. `ict_systems_acquisition_and_development_procedure_in_place`
9. `requirements_specified_and_approved_before_acquisition`
10. `ict_systems_tested_and_approved_before_use_and_changes`
11. `alteration_and_manipulation_risk_measures_identified`
12. `ict_project_management_procedure_in_place`
13. `ict_change_management_procedure_in_place`
14. `continuity_plans_developed_on_disruption_and_scenario_analysis`
15. `continuity_plans_approved_by_management_body`
16. `continuity_plans_documented_and_readily_accessible`
17. `continuity_plans_allocate_sufficient_resources`
18. `continuity_plans_establish_recovery_levels_and_timeframes`
19. `continuity_plans_identify_activation_conditions_and_actions`
20. `continuity_plans_identify_restoration_and_recovery_measures`
21. `continuity_plans_identify_backup_procedures_scope_and_frequency`
22. `continuity_plans_consider_alternative_options`
23. `continuity_plans_specify_communication_and_escalation`
24. `continuity_plans_updated_with_lessons_learned`
25. `continuity_plans_tested_yearly_and_on_major_change`
26. `continuity_plan_testing_demonstrates_viability_and_finds_deficiencies`
27. `continuity_test_results_documented_and_deficiencies_reported`
28. `review_report_submitted_in_searchable_electronic_format`
29. `review_report_describes_context`
30. `review_report_has_executive_summary`
31. `review_report_informs_on_reported_area`
32. `review_report_summarises_major_framework_changes`
33. `review_report_describes_impact_of_major_changes`
34. `review_report_states_approval_date_where_applicable`
35. `review_report_describes_reasons_for_review`
36. `review_report_gives_evidence_of_supervisory_instructions`
37. `review_report_lists_incidents_with_root_cause_analysis`
38. `review_report_states_review_period`
39. `review_report_names_person_responsible`
40. `review_report_summarises_findings_and_self_assessment`
41. `review_report_states_remedying_measures`
42. `review_report_states_overall_conclusions`

### Not keys of this order

`financial_entity_is_microenterprise` and `dora_entity_type` are not contract keys. Either is reported as `unknown_key`.

## Citation-key atoms (canonical `_lexicon/citations.yaml` scheme; never shortened)

These are THE FIXED CITATIONS, in the stated order. The order is not scored.

- `eu_reg_2022_2554_art_16_1` — DORA Art 16(1), first subparagraph (the gate).
- `eu_reg_2024_1774_art_36_1` — RTS Art 36(1).
- `eu_reg_2024_1774_art_36_2` — RTS Art 36(2).
- `eu_reg_2024_1774_art_36_3` — RTS Art 36(3).
- `eu_reg_2024_1774_art_37` — RTS Article 37 (lead words and points (a) to (c)).
- `eu_reg_2024_1774_art_38_1` — RTS Art 38(1).
- `eu_reg_2024_1774_art_38_2` — RTS Art 38(2).
- `eu_reg_2024_1774_art_39_1` — RTS Art 39(1).
- `eu_reg_2024_1774_art_39_2` — RTS Art 39(2), points (a) to (j) and the closing sentence on point (f).
- `eu_reg_2024_1774_art_40_1` — RTS Art 40(1).
- `eu_reg_2024_1774_art_40_2` — RTS Art 40(2).
- `eu_reg_2024_1774_art_40_3` — RTS Art 40(3).
- `eu_reg_2024_1774_art_41_1` — RTS Art 41(1).
- `eu_reg_2024_1774_art_41_2` — RTS Art 41(2), all points.

DORA Art 16(2), third sentence, is the meaning of the request trigger only. It gets no citation atom in any RESULT.

## Public predicates

### Contract queries

- `simplified_testing_continuity_and_report_duties_required(Profile, Result, Citations)`
  - Returns: which duties apply.
  - Reads the gate and triggers only and never refers.
  - Steps: R0, R-G1, R-G2, R1, R2.
  - Cites `eu_reg_2022_2554_art_16_1` plus the citation of each listed duty.
- `simplified_testing_continuity_and_report_duties_complete(Profile, Result, Citations)`
  - Returns: `complete` / `incomplete` / `not_article_16_1_entity` / a status.
  - Steps: S0, S-G1, S-G2, S1, S2, S3, S4.
  - Final answers cite THE FIXED CITATIONS (`not_article_16_1_entity` cites Art 16(1) only).
- `simplified_testing_continuity_and_report_duties_outstanding(Profile, Result, Citations)`
  - Returns: `none_outstanding` / `outstanding(DUTIES)` / `not_article_16_1_entity` / a status.
  - Steps: M0, M-G1, M-G2, M1, M2, M3.
  - `none_outstanding` cites THE FIXED CITATIONS; `outstanding(DUTIES)` cites the citation of each outstanding duty.

### Input check

- `dora_rts_simplified_testing_continuity_and_report_input_problems(Profile, Problems)`
  - The typed input check (THE INPUT CHECK).
  - Exactly one solution. It never fails and never raises.
  - Cites none.

### Compliance check (query type #13)

- `dora_rts_simplified_testing_continuity_and_report_compliance_check(Profile, Action, Verdict)`
  - Action is `omit(Duty)` or `perform(Duty)`. It asks whether the proposed action is allowed in the current state.
  - Every duty is a norm with the obligation modality of `kit/compliance_lib` (`nm/2`; spell the modality exactly as the lattice advertises it).
  - A norm applies when the duty APPLIES under the gate and triggers (from `duties_required`).
  - Calls `compliance_check/7` with:
    - Applies closure `dora_rts_simplified_testing_continuity_and_report_norm_applies`;
    - Repair closure `dora_rts_simplified_testing_continuity_and_report_no_repair`;
    - CombiningWorld deny-overrides;
    - Bearer `financial_entity`.
  - So `omit(Duty)` of an applying duty is not permitted.
  - A gate that is absent or not settled passes through as the duties_required status.
  - Cites the duty's citation key.

### Facade

- `decide_dora_rts_simplified_testing_continuity_and_report(Profile, Verdict)`
  - Verdict is `dora_rts_simplified_testing_continuity_and_report_verdict(Status, Citations)`, where Status and Citations are exactly the Result and Citations of `simplified_testing_continuity_and_report_duties_complete/3`.
  - Cites THE FIXED CITATIONS on final answers.
- `dora_rts_simplified_testing_continuity_and_report_status(Profile, Status)`
  - Status is the duties_complete Result alone (eligibility verdict #2).
  - Cites as `duties_complete`.
- `dora_rts_simplified_testing_continuity_and_report_checklist(Profile, Checklist)`
  - The cited checklist (#2, #7).
  - The first item is the gate: `item(article_16_1_gate, Status, cite(eu_reg_2022_2554_art_16_1))`.
  - Then there is one `item(DutyAtom, Status, cite(CitationKey))` per duty that APPLIES, in duty order. Each item comes from `requirement/4` via `assess/6`:
    - `true` gives `met`;
    - `false` gives `unmet(not_performed)`;
    - `unsure` or absent gives `unknown([Key])`.
  - Met items carry `cite(...)` too.
  - With the gate false, only the gate item is returned, as unmet. With a request trigger absent, the trigger item is `unknown`.
  - On input problems the checklist is `[]`.
  - Cites the per-item duty citations.
- `dora_rts_simplified_testing_continuity_and_report_what_if(Profile, Key, Value, Result)`
  - Overrides one key and re-decides.
  - Uses `kit/query_combinators` `what_if/5` with Decide closure `dora_rts_simplified_testing_continuity_and_report_status`.
  - Cites as `duties_complete`.
- `dora_rts_simplified_testing_continuity_and_report_fixture(Name, Profile)`
  - Named fixtures (in `fixtures.clausal`).
  - Each fixture has a stated expected Result for each of the three queries.

### Fixture names

- `fixture_gate_false`
- `fixture_gate_absent`
- `fixture_all_performed_no_request`
- `fixture_all_performed_request_both_reasons`
- `fixture_request_absent_base_complete`
- `fixture_reason_trigger_absent`
- `fixture_base_duty_false_others_absent`
- `fixture_report_duty_false_request_absent`
- `fixture_evidence_false_supervisory_absent`
- `fixture_unsure_base_duty`
- `fixture_unsure_report_duty_request_true`
- `fixture_several_outstanding`
- `fixture_unknown_microenterprise_key`
- `fixture_duplicate_gate_key`
- `fixture_unsure_gate_wrong_type`
- `fixture_not_attribute_list`

## Planned reuse (manifest `uses:`)

### `formalize_lib`

- `profile_get/3`
- `profile_has/2`
- `profile_lacks/2`
- `check_tri/4` (duty item status)
- `assess/6`
- `eval_requirements/4`
- `not_defeated/3` (the gate as defeater; guarded `once/1`, cut-free)
- `not_member/2`
- `memberd/2`
- constructors `attribute/2`, `item/3`, `unmet/1`, `unknown/1`, `labels/3`, `assessment/3`

### Kit modules

- `kit/compliance_lib` — `nm/2`, `compliance_check/7`, `permitted_action/6`.
- `kit/query_combinators` — `what_if/5`.
- `validate_props` (tests) — `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.

### Not used

- `deadline_lib`, `date_time`, `rolling_window` — no dates are read.
- `currency_vocab`, `vat_category`, `country`.

### Family backbone

No `_common` deontic predicate is needed beyond the above.

## Kernel (kernel.clausal)

There is only one determination slice, so NO domain predicate is shared. kernel.clausal keeps its scaffold floor unchanged.

If the scaffold kernel already provides the attribute-list shape test (`is attribute(KEY, VALUE) list, no unbound element, proper list`), the slice calls it. Otherwise that test lives in the slice. It is a candidate for kit promotion (NOTES.md, Reuse notes).

## Slice: dora_rts_simplified_testing_continuity_and_report.clausal

### Statutory value facts owned by this file

There are no numeric thresholds or periods, so there is no `constant_value`.

- **`contract_key(Position, Key, Type)`** — forty-two rows in the order above.
  - Type `fact` for positions 1 to 4; type `judgement` for positions 5 to 42.
- **`duty_row(Position, DutyAtom, ProfileKey, CitationKey, Conditions)`** — thirty-eight rows in DUTY ORDER, as in the table below.
  - Conditions is a list of trigger keys, each meaning trigger = `true`.
- **`fixed_citations(Citations)`** — the fourteen `cite/1` terms, as one fact.
- **`gate_citation(cite(eu_reg_2022_2554_art_16_1))`.**
- **Referral rows:** `referral_row(JudgementKey, cite(CitationKey))`.
  - The citation is the duty's own citation key.
  - The `inputs` of every referral row are all forty-two keys.

### Duty table

Triggers in the Conditions column:

- `A` = `authority_requested_framework_review_report`
- `S` = `framework_review_initiated_following_supervisory_instructions`
- `I` = `framework_review_initiated_following_ict_related_incidents`

| # | duty atom | provision | citation key | profile key | conditions |
|---|---|---|---|---|---|
| 1 | ict_security_testing_plan | Art 36(1) | eu_reg_2024_1774_art_36_1 | ict_security_testing_plan_established_and_implemented | [] |
| 2 | review_and_testing_of_security_measures | Art 36(2) | eu_reg_2024_1774_art_36_2 | ict_security_measures_reviewed_assessed_and_tested | [] |
| 3 | evaluation_of_security_test_results | Art 36(3) | eu_reg_2024_1774_art_36_3 | security_test_results_evaluated_and_measures_updated | [] |
| 4 | acquisition_development_and_maintenance_procedure | Art 37 lead words | eu_reg_2024_1774_art_37 | ict_systems_acquisition_and_development_procedure_in_place | [] |
| 5 | requirements_specified_before_acquisition | Art 37(a) | eu_reg_2024_1774_art_37 | requirements_specified_and_approved_before_acquisition | [] |
| 6 | testing_and_approval_before_use | Art 37(b) | eu_reg_2024_1774_art_37 | ict_systems_tested_and_approved_before_use_and_changes | [] |
| 7 | manipulation_risk_measures | Art 37(c) | eu_reg_2024_1774_art_37 | alteration_and_manipulation_risk_measures_identified | [] |
| 8 | ict_project_management_procedure | Art 38(1) | eu_reg_2024_1774_art_38_1 | ict_project_management_procedure_in_place | [] |
| 9 | ict_change_management_procedure | Art 38(2) | eu_reg_2024_1774_art_38_2 | ict_change_management_procedure_in_place | [] |
| 10 | continuity_plans_based_on_disruption_analysis | Art 39(1) | eu_reg_2024_1774_art_39_1 | continuity_plans_developed_on_disruption_and_scenario_analysis | [] |
| 11 | management_body_approval_of_continuity_plans | Art 39(2)(a) | eu_reg_2024_1774_art_39_2 | continuity_plans_approved_by_management_body | [] |
| 12 | continuity_plans_documented_and_accessible | Art 39(2)(b) | eu_reg_2024_1774_art_39_2 | continuity_plans_documented_and_readily_accessible | [] |
| 13 | continuity_plan_resources | Art 39(2)(c) | eu_reg_2024_1774_art_39_2 | continuity_plans_allocate_sufficient_resources | [] |
| 14 | recovery_levels_and_timeframes | Art 39(2)(d) | eu_reg_2024_1774_art_39_2 | continuity_plans_establish_recovery_levels_and_timeframes | [] |
| 15 | activation_conditions_and_actions | Art 39(2)(e) | eu_reg_2024_1774_art_39_2 | continuity_plans_identify_activation_conditions_and_actions | [] |
| 16 | restoration_and_recovery_measures | Art 39(2)(f) + closing sentence | eu_reg_2024_1774_art_39_2 | continuity_plans_identify_restoration_and_recovery_measures | [] |
| 17 | backup_procedures | Art 39(2)(g) | eu_reg_2024_1774_art_39_2 | continuity_plans_identify_backup_procedures_scope_and_frequency | [] |
| 18 | alternative_options | Art 39(2)(h) | eu_reg_2024_1774_art_39_2 | continuity_plans_consider_alternative_options | [] |
| 19 | communication_arrangements | Art 39(2)(i) | eu_reg_2024_1774_art_39_2 | continuity_plans_specify_communication_and_escalation | [] |
| 20 | updating_of_continuity_plans | Art 39(2)(j) | eu_reg_2024_1774_art_39_2 | continuity_plans_updated_with_lessons_learned | [] |
| 21 | testing_of_continuity_plans | Art 40(1) | eu_reg_2024_1774_art_40_1 | continuity_plans_tested_yearly_and_on_major_change | [] |
| 22 | continuity_testing_demonstrates_viability | Art 40(2) | eu_reg_2024_1774_art_40_2 | continuity_plan_testing_demonstrates_viability_and_finds_deficiencies | [] |
| 23 | continuity_test_results_and_deficiencies | Art 40(3) | eu_reg_2024_1774_art_40_3 | continuity_test_results_documented_and_deficiencies_reported | [] |
| 24 | review_report_in_searchable_electronic_format | Art 41(1) | eu_reg_2024_1774_art_41_1 | review_report_submitted_in_searchable_electronic_format | [A] |
| 25 | report_context_description | Art 41(2)(a)(i) | eu_reg_2024_1774_art_41_2 | review_report_describes_context | [A] |
| 26 | report_executive_summary | Art 41(2)(a)(ii) | eu_reg_2024_1774_art_41_2 | review_report_has_executive_summary | [A] |
| 27 | report_reported_area | Art 41(2)(a)(iii) | eu_reg_2024_1774_art_41_2 | review_report_informs_on_reported_area | [A] |
| 28 | report_major_framework_changes | Art 41(2)(a)(iv) | eu_reg_2024_1774_art_41_2 | review_report_summarises_major_framework_changes | [A] |
| 29 | report_impact_of_major_changes | Art 41(2)(a)(v) | eu_reg_2024_1774_art_41_2 | review_report_describes_impact_of_major_changes | [A] |
| 30 | report_approval_date | Art 41(2)(b) | eu_reg_2024_1774_art_41_2 | review_report_states_approval_date_where_applicable | [A] |
| 31 | report_reasons_for_review | Art 41(2)(c) lead words | eu_reg_2024_1774_art_41_2 | review_report_describes_reasons_for_review | [A] |
| 32 | report_evidence_of_supervisory_instructions | Art 41(2)(c)(i) | eu_reg_2024_1774_art_41_2 | review_report_gives_evidence_of_supervisory_instructions | [A, S] |
| 33 | report_incidents_and_root_cause_analysis | Art 41(2)(c)(ii) | eu_reg_2024_1774_art_41_2 | review_report_lists_incidents_with_root_cause_analysis | [A, I] |
| 34 | report_review_period | Art 41(2)(d) | eu_reg_2024_1774_art_41_2 | review_report_states_review_period | [A] |
| 35 | report_person_responsible | Art 41(2)(e) | eu_reg_2024_1774_art_41_2 | review_report_names_person_responsible | [A] |
| 36 | report_findings_and_self_assessment | Art 41(2)(f) | eu_reg_2024_1774_art_41_2 | review_report_summarises_findings_and_self_assessment | [A] |
| 37 | report_remedying_measures | Art 41(2)(g) | eu_reg_2024_1774_art_41_2 | review_report_states_remedying_measures | [A] |
| 38 | report_overall_conclusions | Art 41(2)(h) | eu_reg_2024_1774_art_41_2 | review_report_states_overall_conclusions | [A] |

### Derived rules (local, unexported helpers; all cut-free, disjoint clauses)

- **`condition_state(Profile, Trigger, State)`**
  - State is `holds` (present and `true`), `fails` (present and `false`) or `open` (absent).
  - There are three disjoint clauses.
- **Duty applies / open / fails.**
  - A duty APPLIES when all of its conditions hold.
  - It is OPEN when none of its conditions fails.
  - It FAILS when it applies and its key is `false`.
  - `key_value_state(Profile, Key, State)` gives `true`, `false`, `unsure` or `absent`.
- **Gate as defeater.**
  - `gate_defeats(Profile)` holds when the gate is `false`.
  - Every duty conclusion is guarded by `not_defeated(Duty, Profile, gate_defeater)` inside `once/1`.
  - The R-G1 / S-G1 / M-G1 clauses fold `not_article_16_1_entity` into their heads.

#### duties_required (R steps)

- **R1.** Name the first absent trigger that carries a condition of an open duty:
  - `A` absent gives `A`;
  - else `A` true and `S` absent gives `S`;
  - else `A` true and `I` absent gives `I`.
  - With `A` false, `S` and `I` are not read.
- **R2.** Return `required(DUTIES)` with the applying duties in DUTY ORDER.
  - Citations are `cite(eu_reg_2022_2554_art_16_1)` plus each duty's citation, deduplicated.

#### duties_complete (S steps)

- **S1.** Any duty fails gives `incomplete` with THE FIXED CITATIONS.
- **S2.** Build the candidate absent keys in root_exports order.
  - **(a)** The key of an open duty D qualifies when no other duty with a `false` key has all of its conditions in (holding conditions) ∪ (conditions of D).
  - **(b)** A trigger X qualifies when some open duty D under X has a non-`true` key, and no duty E with a `false` key and no condition on X has all of its conditions in (holding conditions) ∪ (the other conditions of D).
  - DECIDES ALONE:
    - the key of an applying duty;
    - or a trigger X where some duty under X has a `false` key and all of its other conditions hold.
  - Name the first candidate that decides alone, if any. Otherwise name the first candidate.
- **S3.** Name the first `unsure` judgement key qualifying by (a).
  - Return `needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])`.
  - Citation comes from `referral_row`.
- **S4.** Return `complete` with THE FIXED CITATIONS.

#### duties_outstanding (M steps)

- **M1.** Name the first absent key that is either:
  - the key of an open duty; or
  - a trigger carrying a condition of an open duty whose key is not `true`.
- **M2.** Name the first `unsure` key of an open duty.
  - The result is `needs_legal_review` as in S3.
- **M3.** Return the failing duties in DUTY ORDER.
  - An empty list gives `none_outstanding` with THE FIXED CITATIONS.
  - Otherwise `outstanding(List)` with each duty's citation, deduplicated.

#### Pairs

Pairs is every `Key-Value` present in the profile, in root_exports order, with the value exactly as given. The input check guarantees that each key appears at most once.

#### Input check

- A Profile that is not a proper list of `attribute(_, _)` gives `[wrong_type(profile)]`. This covers:
  - an unbound profile;
  - a partial list;
  - an unbound element;
  - a non-attribute element.
- Otherwise, for each contract key in order:
  - `duplicate_key(Key)` if it occurs more than once (its values are not read);
  - else `wrong_type(Key)` if its value is not of its Type. An unbound value, a number or a string is `wrong_type`; for a fact key, `unsure` is `wrong_type`.
- Then `unknown_key(Key)` for each non-contract key, once, in order of first occurrence.
  - Identity is `==`: distinct variables are distinct keys; `7` and `7.0` are distinct keys.
  - The values of unknown keys are never checked.

### Verdict atoms of this slice

- Final results: `required/1`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`, `not_article_16_1_entity`.
- Statuses: `indeterminate/1`, `needs_legal_review/2`, `input_problems/1`.

### Tests owned by this slice (seven modes, v2 manifest)

1. **Per-duty tests.** Each of the 38 duties is tested:
   - `false` gives `incomplete` and `outstanding([Duty])`;
   - `unsure` gives `needs_legal_review` with its referral citation;
   - absent gives `indeterminate([Key])`.
2. **Gate tests.** The gate is tested `false`, absent, and `unsure` (`wrong_type`).
   - `A` absent with a base key absent names the base key.
   - `A` absent with a report key `false` names `A`.
   - `S` and `I` are never named before `A`.
4. **Citation tests.** The citation sets are checked: fixed, required, outstanding and gate.
5. **Input-check tests.** These cover duplicate, wrong_type, unknown_key ordering, variables as keys, non-list profiles and floats.
6. **Exactly-one-solution tests.** `findall` then `length(Results, 1)` on every fixture and query.
7. **Checklist / facade / what-if / compliance tests.**
   - Each checklist item carries `cite(...)`.
   - Each positive test is paired with a negative test.
   - `validate_props` checks totality, determinism and citation completeness.

### Shared with another slice

None.
