# SIGNATURE — eu/dora_rts_logging_and_network_security

## Public query surface

### Facade

The facade names are kept from the scaffold:

- `decide_dora_rts_logging_and_network_security(Profile, dora_rts_logging_and_network_security_verdict(Status, Citations))`
- `dora_rts_logging_and_network_security_status(Profile, Status)`

`Status` is the RESULT of the completeness query, `rts_logging_and_network_security_duties_complete/3`. It is the deontic headline: has the entity discharged its Article 12-14 duties?

### Contracted queries

The called contract defines four predicates:

- `rts_logging_and_network_security_duties_required/3`
- `rts_logging_and_network_security_duties_complete/3`
- `rts_logging_and_network_security_duties_outstanding/3`
- `dora_rts_logging_and_network_security_input_problems/2`

### Totality and determinism

- Every call of every public predicate yields EXACTLY ONE solution, on any term. The scorer counts duplicate solutions as wrong.
- Routes are disjoint guarded clauses. Ground results are folded into the clause head (C17).
- No `!`, `->` or `*->` is used. The once/1 wrapper is used only around guarded defeater and witness searches.

### Imported figures

No statutory figure exists in this order, so `parameters.clausal` declares none (reading 9).

### Profile values

Profile values are the atoms `true`, `false` and `unsure`. They are never strings or Python booleans. Neither `true` nor `false` is pinned in verdict_vocabulary or root_exports.

## Verdict STATUS atoms

These replace the scaffold placeholder `{ required, permitted, not_applicable }`.

### Final answers

| Answer | Form | Query |
|---|---|---|
| `required(Duties)` | compound, arity 1 | required |
| `complete` | atom | complete |
| `incomplete` | atom | complete |
| `none_outstanding` | atom | outstanding |
| `outstanding(Duties)` | compound, arity 1 | outstanding |
| `simplified_framework_entity` | atom | all three |

### Status compounds (never final; `Citations` is always `[]`)

- `indeterminate([Key])`: exactly one bare key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])`: may be followed by one unscored `provenance(Clause, Citations)`.
- `input_problems(Problems)`.

### Problem terms

- `duplicate_key(Key)`
- `wrong_type(Key)`
- `unknown_key(Key)`
- `wrong_type(profile)`

### Checklist view (eligibility labels)

The checklist view uses `labels(complete, indeterminate, incomplete)` with `assess/6`. The item statuses are `met`, `unmet(Reason)`, `unknown(Keys)` and `inapplicable`.

### Compliance view

The modalities come from kit/compliance_lib: `obligatory`, and the verdict term `verdict/5`.

## Profile keys (root_exports and input_contract order)

`Profile` is an attribute list `[attribute(Key, Value), ...]`. It is read only with `profile_get/3`, presence first and then value. No key is numeric and no key is a date.

### Crisp facts

These take the atom `true` or `false` only. `unsure` is `wrong_type`.

1. `financial_entity_is_article_16_1_entity` (the GATE)
2. `financial_entity_is_microenterprise` (TRIGGER of duties 22 and 23)
3. `financial_entity_has_ict_systems_supporting_critical_or_important_functions` (TRIGGER of duty 30)

### Judgement keys

These take the atom `true`, `false` or `unsure`. Key order matches DUTY ORDER.

4. `logging_procedures_protocols_and_tools_developed_documented_and_implemented`
5. `logging_procedures_identify_logged_events_retention_and_log_data_security`
6. `logging_detail_aligned_with_purpose_and_usage`
7. `logging_covers_access_control_and_identity_management_events`
8. `logging_covers_capacity_management_events`
9. `logging_covers_change_management_events`
10. `logging_covers_ict_operations_events`
11. `logging_covers_network_traffic_events`
12. `logging_systems_and_log_information_protected`
13. `logging_system_failure_detection_measures_in_place`
14. `ict_system_clocks_synchronised_to_reliable_reference_time_source`
15. `log_retention_period_established_taking_into_account_required_considerations`
16. `network_security_management_policies_procedures_protocols_and_tools_developed_documented_and_implemented`
17. `network_segregation_and_segmentation_considering_criticality_classification_and_risk_profile`
18. `network_connections_and_data_flows_documented`
19. `separate_dedicated_administration_network_used`
20. `network_access_controls_identified_and_implemented`
21. `network_connections_encrypted`
22. `networks_designed_in_line_with_ict_security_requirements`
23. `traffic_to_internet_and_external_connections_secured`
24. `firewall_rules_roles_responsibilities_and_steps_identified`
25. `network_architecture_and_security_design_reviewed_once_a_year` (YEARLY)
26. `network_architecture_and_security_design_reviewed_periodically` (PERIODIC)
27. `subnetworks_and_network_components_isolation_measures_in_place`
28. `secure_network_configuration_baseline_and_hardening_implemented`
29. `inactive_system_and_remote_sessions_limited_locked_and_terminated`
30. `network_services_security_measures_and_service_levels_specified`
31. `network_services_provider_type_identified`
32. `firewall_rules_and_connection_filters_reviewed_on_a_regular_basis`
33. `firewall_rules_and_connection_filters_for_critical_or_important_systems_verified_at_least_every_6_months` (SIX-MONTHLY)
34. `information_in_transit_policies_procedures_protocols_and_tools_developed_documented_and_implemented`
35. `data_protected_during_network_transmission_with_compliance_assessment`
36. `data_leakage_prevented_and_detected_and_external_transfer_secured`
37. `confidentiality_and_non_disclosure_requirements_implemented_documented_and_reviewed`
38. `information_in_transit_policies_designed_on_classification_and_risk_assessment`

### Typed input contract

- The type `judgement` is `one_of(boolean, unsure)`.
- The type `fact` is `boolean`.
- Here `boolean` means the atoms `true` and `false`.

## Citation-key atoms (canonical lexicon, citation_vocabulary)

No shortened atom is ever invented.

### Gate citation

- `eu_reg_2022_2554_art_16_1`

### The fixed thirty-five duty citations (ALL_DUTY_CITATIONS)

- `eu_reg_2024_1774_art_12_1`
- `eu_reg_2024_1774_art_12_2_a`
- `eu_reg_2024_1774_art_12_2_b`
- `eu_reg_2024_1774_art_12_2_c_i`
- `eu_reg_2024_1774_art_12_2_c_ii`
- `eu_reg_2024_1774_art_12_2_c_iii`
- `eu_reg_2024_1774_art_12_2_c_iv`
- `eu_reg_2024_1774_art_12_2_c_v`
- `eu_reg_2024_1774_art_12_2_d`
- `eu_reg_2024_1774_art_12_2_e`
- `eu_reg_2024_1774_art_12_2_f`
- `eu_reg_2024_1774_art_12_2`
- `eu_reg_2024_1774_art_13`
- `eu_reg_2024_1774_art_13_a`
- `eu_reg_2024_1774_art_13_a_i`
- `eu_reg_2024_1774_art_13_a_ii`
- `eu_reg_2024_1774_art_13_a_iii`
- `eu_reg_2024_1774_art_13_b`
- `eu_reg_2024_1774_art_13_c`
- `eu_reg_2024_1774_art_13_d`
- `eu_reg_2024_1774_art_13_e`
- `eu_reg_2024_1774_art_13_f`
- `eu_reg_2024_1774_art_13_g`
- `eu_reg_2024_1774_art_13_h`
- `eu_reg_2024_1774_art_13_i`
- `eu_reg_2024_1774_art_13_j`
- `eu_reg_2024_1774_art_13_k`
- `eu_reg_2024_1774_art_13_l`
- `eu_reg_2024_1774_art_13_m_i`
- `eu_reg_2024_1774_art_13_m_ii`
- `eu_reg_2024_1774_art_14_1`
- `eu_reg_2024_1774_art_14_1_a`
- `eu_reg_2024_1774_art_14_1_b`
- `eu_reg_2024_1774_art_14_1_c`
- `eu_reg_2024_1774_art_14_2`

### Pinned in citations.clausal for provenance, never output

- `eu_reg_2022_2554_art_15`
- `eu_reg_2024_1774_art_1`
- `eu_reg_2024_1774_art_28_1`
- `eu_reg_2024_1774_art_28_2`

## Public predicates

### Contracted queries

- `rts_logging_and_network_security_duties_required(Profile, Result, Citations)`: lists the duties that apply, in DUTY ORDER, as `required(Duties)`. Citations are ALL_DUTY_CITATIONS. Alternatively returns `simplified_framework_entity` (citing `eu_reg_2022_2554_art_16_1`), `indeterminate([Key])` or `input_problems(Problems)`. Reads the gate and the triggers only, in steps R0, R-G1, R-G2, R1, R2, R3. Citation: RTS Art 12-14; DORA Art 16(1).
- `rts_logging_and_network_security_duties_complete(Profile, Result, Citations)`: returns `complete` or `incomplete`, citing ALL_DUTY_CITATIONS. Alternatively returns `simplified_framework_entity`, `indeterminate([Key])`, `needs_legal_review/2` or `input_problems/1`. Steps S0, S-G1, S-G2, S1, S2, S3, S4. Citation: RTS Art 12-14; DORA Art 16(1).
- `rts_logging_and_network_security_duties_outstanding(Profile, Result, Citations)`: returns `none_outstanding` (citing ALL_DUTY_CITATIONS) or `outstanding(Duties)` (citing the keys of the outstanding duties, each key once). Alternatively returns a gate answer or a status. Steps M0, M-G1, M-G2, M1, M2, M3. Citation: RTS Art 12-14; DORA Art 16(1).
- `dora_rts_logging_and_network_security_input_problems(Profile, Problems)`: THE INPUT CHECK. Never fails, never raises, and yields one solution on any term. Citation: none (input contract).

### Facade

- `decide_dora_rts_logging_and_network_security(Profile, Verdict)`: `Verdict` is `dora_rts_logging_and_network_security_verdict(Status, Citations)`, the result of the completeness query. Citation: RTS Art 12-14; DORA Art 16(1).
- `dora_rts_logging_and_network_security_status(Profile, Status)`: `Status` only. Same citations.
- `dora_rts_logging_and_network_security_checklist(Profile, Checklist)`: the JUSTIFICATION view (query type #7). There is one `item(DutyAtom, ItemStatus, cite(Key))` per duty, in DUTY ORDER:
  - For duty 14, the item cites `eu_reg_2024_1774_art_13_a`, and the checklist's citation list carries its points (i)-(iii).
  - `ItemStatus` is one of:
    - `met`;
    - `unmet(duty_not_performed)`;
    - `unknown([Key])` (absent, or `unsure`);
    - `inapplicable` (defeated by the gate or by a trigger).
- `dora_rts_logging_and_network_security_assessment(Profile, Assessment)`: the ELIGIBILITY view (query type #2). It uses `assess(dora_rts_logging_and_network_security, DutyIds, Profile, dora_rts_logging_and_network_security_requirement, labels(complete, indeterminate, incomplete), Assessment)`.
  - `Assessment` is `assessment(Subject, Decision, Checklist)`.
  - The decision agrees with the completeness query whenever that query answers `complete` or `incomplete`. This is a property test.
- `dora_rts_logging_and_network_security_compliance_check(Profile, Action, Verdict)`: the COMPLIANCE CHECK (query type #13). `Action` is `omit(DutyAtom)`. It uses kit/compliance_lib `compliance_check/7`:
  - Each duty is the norm `nm(DutyAtom, obligatory)`, applicable when the duty APPLIES.
  - Omitting an applicable duty is forbidden.
  - Omitting a defeated duty (gate true, or trigger with the other value) is permitted.
  - A trigger or gate that is absent gives an indeterminate verdict.
  - Citation: the duty's keys.
- `dora_rts_logging_and_network_security_what_if(Profile, Key, Value, Result)`: re-runs the completeness query with `Key` set to `Value`, via kit/query_combinators `what_if/5`. The closure is `rts_logging_and_network_security_duties_complete_result`, where `rts_logging_and_network_security_duties_complete_result(Profile, Result) :- rts_logging_and_network_security_duties_complete(Profile, Result, _Citations).` `Profile` is rewritten with `profile_set/3` semantics.
- `dora_rts_logging_and_network_security_fixture(Name, Profile)`: fixtures (fixtures.clausal), with `dora_rts_logging_and_network_security_fixture_expected(Name, Query, Result)` for the golden table.

### Result constructors

These are exported and never called as queries:

- `required/1`
- `outstanding/1`
- `indeterminate/1`
- `needs_legal_review/2`
- `open_textured/2`
- `inputs_relied_on/1`
- `provenance/2`
- `input_problems/1`
- `unknown_key/1`
- `wrong_type/1`
- `duplicate_key/1`

## Planned reuse (manifest uses:)

### formalize_lib

Imported predicates:

- `profile_get/3`
- `profile_has/2`
- `profile_lacks/2`
- `profile_set/3`
- `check_tri/4`
- `assess/6`
- `not_defeated/3`
- `memberd/2`
- `not_member/2`
- `item/3`
- `unmet/1`
- `unknown/1`
- `labels/3`
- `assessment/3`
- `attribute/2`

How they are used:

- `check_tri/4` gives the met / unmet / unknown status of each duty key. P2 must confirm how it treats `unsure`. If it does not map `unsure` to `unknown`, add ONE separate clause for the unsure route next to it. Never clone check_tri (C15).
- `not_defeated/3` carries the defeaters.
- `assess/6` drives the checklist and eligibility views (no hand-rolled eval_requirements; R1).

### kit/compliance_lib

- `compliance_check/7`
- `nm/2`
- `verdict/5`

### kit/query_combinators

- `what_if/5`

### validate_props (tests only)

- `run_props/1`
- `prop_totality/3`
- `prop_determinism/3`
- `prop_citation_complete/3`
- `prop_missing_key_coverage/3`
- `bad_citation/1`

### Not used

These modules are not used, and why:

- `deadline_lib`, `library(datetime)`, `rolling_window`: no date is read (reading 15).
- `currency_vocab`, `vat_category`, `country`: no money and no place.

## Module layout

The layout is unchanged: kernel -> citations -> parameters -> slice -> queries -> fixtures -> facade.

### kernel.clausal

The shared floor. Since only one slice exists, only what the queries module AND the slice both need lives here:

- The contract table `dora_rts_logging_and_network_security_contract_key(Position, Key, Type)`. `Type` is `fact` or `judgement`, with Positions 1-38 in root_exports order.
- The value-type check `dora_rts_logging_and_network_security_value_has_type(Type, Value)`. It is cut-free, and a nonvar guard makes an unbound value fail its type.
- The input check `dora_rts_logging_and_network_security_input_problems/2`, with three parts:
  1. Attribute-list shape: guards for a proper list with no unbound element, where every element is `attribute(_, _)`. Otherwise the result is `[wrong_type(profile)]`.
  2. Per contract key in order: count occurrences with `==`. Two or more give `duplicate_key`; exactly one with a value outside its type gives `wrong_type`.
  3. Unknown keys: keys not identical to any contract atom, in order of first occurrence, deduplicated by `==`. This keeps distinct variables distinct and keeps `7` apart from `7.0`.
- `dora_rts_logging_and_network_security_pairs(Profile, Pairs)`: every present `Key-Value`, in root_exports order.

### citations.clausal

The citation-key atoms above, with their pinned unit ids.

### parameters.clausal

No constants. It carries a comment saying that the frequencies are judgement content (reading 9).

### queries.clausal

The four contracted predicates. They read the slice's tables and selectors.

### fixtures.clausal

Golden profiles (listed in the slice section below).

## Slice: dora_rts_logging_and_network_security.clausal

### Statutory VALUE facts owned (this file only)

These live here, not in kernel or parameters.

- `dora_rts_logging_and_network_security_duty(Position, DutyAtom, ProfileKey, Applicability)`: thirty-five rows in DUTY ORDER, with the atoms and keys of the duty table.
  - `Applicability` is `always` for 32 rows.
  - Row 22 is `when(financial_entity_is_microenterprise, false)`.
  - Row 23 is `when(financial_entity_is_microenterprise, true)`.
  - Row 30 is `when(financial_entity_has_ict_systems_supporting_critical_or_important_functions, true)`.
- `dora_rts_logging_and_network_security_duty_citation(DutyAtom, CitationKey)`: one row per citation.
  - Duty 14 has four rows: `art_13_a`, `art_13_a_i`, `art_13_a_ii` and `art_13_a_iii`.
  - Every other duty has one row.
- `dora_rts_logging_and_network_security_referral_citation(ProfileKey, CitationKey)`: thirty-five rows, the referral citations of THE LIMBS.
  - Duty 14's referral citation is `eu_reg_2024_1774_art_13_a`.
  - The keys of duties 22 and 23 give `art_13_i`.
  - The keys of duties 29 and 30 give `art_13`.
- `dora_rts_logging_and_network_security_all_duty_citations(CitationList)`: the fixed thirty-five `cite/1` terms (Q17).

### Rules (defeasible, guarded once/1 defeaters, cut-free)

**Duty status.**

- `dora_rts_logging_and_network_security_requirement(DutyAtom, Profile, Status, Citation)` puts the requirement id first, as assess/6 calls it.
- It is applicable only via `not_defeated(DutyAtom, Profile, dora_rts_logging_and_network_security_defeater)`.
- The defeater has two guarded clauses, each wrapped in once/1:
  - (a) gate true: `once(profile_get(Profile, financial_entity_is_article_16_1_entity, true))`;
  - (b) a trigger present with the other value.
- A defeated duty is `inapplicable`. Otherwise the status comes from check_tri on the duty key.

**Predicates over duties and keys.** These are written as disjoint clauses:

- `duty_applies/2`: always, or the trigger is present with the duty's value.
- `duty_open/2`: always, or the trigger is absent or has the duty's value.
- `duty_fails/2`: applies, and the key is present `false`.

**Completeness S1.** Uses a once/1 witness:

- either some duty fails;
- or YEARLY and PERIODIC are both present `false`.

**Completeness S2: `can_change_completeness(Profile, Key)`.** A key can still change the answer when it is absent and one of these holds:

- (a) it is the key of an open duty;
- (b) it is the microenterprise trigger, and YEARLY and PERIODIC are not both `true`;
- (c) it is the critical-or-important trigger, and SIX-MONTHLY is not `true`.

**Completeness S2: `decides_alone(Profile, Key)`.** A key decides alone when:

- it is the key of an always-applying duty;
- or it is YEARLY or PERIODIC, and the microenterprise trigger is present with that duty's value;
- or it is SIX-MONTHLY, and the critical-or-important trigger is present `true`;
- or it is the microenterprise trigger, and exactly one of YEARLY and PERIODIC is present `false`;
- or it is the critical-or-important trigger, and SIX-MONTHLY is present `false`.

**Completeness S2: selector.** The rule is the first in root_exports order that is not behind another candidate. That reduces to:

- the FIRST candidate that decides alone, if any;
- else the FIRST candidate.

This is implemented by scanning the 38 contract positions in order and taking the first hit with once/1. The two disjoint clauses are guarded by whether any candidate decides alone.

**Completeness S3.** Names the first key, in root order, of an open duty whose value is present `unsure`. It refers with that key's referral citation and `inputs_relied_on(Pairs)`.

**Completeness S4.** `complete`, citing ALL_DUTY_CITATIONS.

**Outstanding M1.** Names the first absent key in root order that can still change the list. The test is the same as for completeness, without the BEHIND filter. A false key does not stop this query.

**Outstanding M2.** Names the first unsure key of an open duty.

**Outstanding M3.** `Outstanding` is built with findall over duty positions in order, keeping the duties that fail.

- If it is empty, the answer is `none_outstanding`.
- Otherwise the answer is `outstanding(Outstanding)`.
- Its citations are the union of the duties' citation rows, deduplicated, each key once.

**Required R3.** `Duties` is built with findall over the duties that apply, in DUTY ORDER, so the list is never empty. The citations are ALL_DUTY_CITATIONS.

**Route disjointness.** Each query's steps are disjoint clauses. Each later step carries the negated guards of the earlier steps, written as `\+` over once/1-wrapped guard goals. The routes are then mutually exclusive without cut, so each call yields exactly one solution.

### Verdict atoms produced

- `required/1`
- `complete`
- `incomplete`
- `none_outstanding`
- `outstanding/1`
- `simplified_framework_entity`
- `indeterminate/1`
- `needs_legal_review/2` with `open_textured/2`
- the checklist item statuses `met`, `unmet(duty_not_performed)`, `unknown/1` and `inapplicable`

### Shared with another slice (kernel.clausal)

There is no other determination slice. The slice uses only these kernel predicates:

- the contract table, for the 38-key root order used by the selectors;
- `dora_rts_logging_and_network_security_pairs/2`, for referral context.

Nothing determination-specific moves to the kernel.

### Tests (seven modes, v2 manifest)

1. **Load.** The package loads.
2. **Per-rule unit tests.** One positive test and one negative test per duty row, including:
   - the three triggered duties under each trigger value;
   - duty 14's four citations.
3. **Limb tests per step.** Covers R0-R3, S0-S4 and M0-M3. Includes:
   - S1 with YEARLY and PERIODIC both false and the microenterprise trigger absent, which gives `incomplete`;
   - the S2 BEHIND case: an always-applying duty absent beside an absent trigger with YEARLY false names the trigger;
   - an always-applying duty absent with YEARLY absent names the duty key.
4. **Input-check tests.** Covers:
   - duplicates;
   - a duplicate key with bad values gives `duplicate_key` only;
   - `unsure` on a fact;
   - floats and numbers;
   - a non-atom key;
   - distinct unbound variables as keys versus the same variable twice;
   - `7` versus `7.0`;
   - an unbound profile, a partial list, and a non-attribute element.
5. **Determinism and totality.** Every query yields exactly one solution, checked via validate_props.
6. **Citation completeness.** Every `cite(Key)` is in citation_vocabulary. Status results cite `[]`.
7. **Fixtures golden table.** The fixtures are:
   - `all_performed_large`
   - `all_performed_microenterprise`
   - `article_16_1_entity`
   - `gate_absent`
   - `one_logging_duty_failed`
   - `both_reviews_false`
   - `unsure_encryption`
   - `critical_systems_verification_missing`
