# SIGNATURE — eu/dora_ict_third_party_contract_policy_assessment_and_exit

This is the authoring plan the later phases execute. The package layout is kept as scaffolded:

`kernel -> citations -> parameters -> dora_ict_third_party_contract_policy_assessment_and_exit -> queries -> fixtures -> package facade`

The predicate prefix is `dora_ict_third_party_contract_policy_assessment_and_exit_`. The shape family is deontic. No file is renamed, and no module is renamed.

## 1. Public query surface (summary)

The contract queries each take PROFILE and return RESULT and CITATIONS. Each yields EXACTLY ONE solution: routes are disjoint clause heads, ground verdicts are folded into heads (C17), and the code uses no `!`, `->` or `*->`.

- `ict_third_party_contract_policy_assessment_and_exit_duties_required/3`
- `ict_third_party_contract_policy_assessment_and_exit_duties_complete/3`
- `ict_third_party_contract_policy_assessment_and_exit_duties_outstanding/3`
- `dora_ict_third_party_contract_policy_assessment_and_exit_input_problems/2`

The facade wraps them: `decide_dora_ict_third_party_contract_policy_assessment_and_exit(PROFILE, dora_ict_third_party_contract_policy_assessment_and_exit_verdict(STATUS, CITATIONS))`, where STATUS is the RESULT of the `complete` query.

The domain is total over all terms: an ill-formed PROFILE gives `input_problems/1`, never a failure. No float, string, record, date or money value occurs. There is no imported figure and no `constant_value`, because the order has no numeric threshold.

## 2. Verdict STATUS atoms (replace the placeholder `{ required, permitted, not_applicable }`)

**Final answers:**

- `required(DUTIES)`: arity 1, from the `required` query only.
- `policy_not_required`: from all three queries.
- `complete` and `incomplete`: from the `complete` query.
- `none_outstanding` and `outstanding(DUTIES)`: arity 1, from the `outstanding` query.

**Status compounds (CITATIONS always `[]`):**

- `indeterminate([KEY])`: exactly one bare key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`: this may be followed by one unscored `provenance(CLAUSE, CITATIONS)`. The planned code omits it.
- `input_problems(PROBLEMS)`.

**Result constructors** (exported, never called as queries): `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

**Checklist item statuses** (justification view only, from formalize_lib vocabulary): `met`, `unmet(Reason)`, `unknown([Key])`, `inapplicable`.

The atoms `true` and `false` are NEVER pinned in verdict_vocabulary or root_exports.

## 3. Profile keys (45, in root_exports / input_contract order)

PROFILE is `[attribute(KEY, VALUE), ...]`, read only with `profile_get/3`, presence first and then value.

**Facts (type `fact`: the atoms `true` or `false` only; `unsure` is wrong_type):**

1. `financial_entity_is_article_16_1_entity`
2. `financial_entity_is_microenterprise`
3. `ict_services_provided_by_intra_group_service_providers`: THE TRIGGER, and the only key that carries a condition.

**Judgements (type `judgement`: the atoms `true`, `false` or `unsure`), keys 4 to 45 in duty order:**

4. `policy_requires_business_needs_defined_before_arrangement`
5. `policy_requires_risk_assessment_before_arrangement`
6. `policy_sets_out_process_for_selecting_and_assessing_providers`
7. `policy_requires_assessment_of_provider_reputation_abilities_and_resources`
8. `policy_requires_assessment_of_provider_ability_to_monitor_technological_developments_and_security_practices`
9. `policy_requires_assessment_of_provider_use_of_ict_subcontractors`
10. `policy_requires_assessment_of_provider_third_country_location_and_its_risks`
11. `policy_requires_assessment_of_provider_consent_to_effective_audits`
12. `policy_requires_assessment_of_provider_ethical_and_socially_responsible_conduct`
13. `policy_specifies_required_level_of_assurance_on_provider_risk_management`
14. `policy_requires_due_diligence_to_assess_risk_mitigation_and_continuity_measures`
15. `policy_determines_due_diligence_process_and_assurance_elements`
16. `entity_ensures_appropriate_level_of_assurance_on_provider_performance`
17. `policy_specifies_measures_on_conflicts_of_interest_before_arrangements`
18. `policy_provides_for_ongoing_monitoring_of_conflicts_of_interest`
19. `policy_specifies_objective_decisions_on_intra_group_conditions`
20. `policy_specifies_written_form_and_article_30_elements`
21. `policy_includes_elements_on_article_1_1_a_requirements_and_other_law`
22. `policy_specifies_rights_to_access_inspect_audit_and_test`
23. `policy_requires_use_of_own_or_appointed_third_party_audit`
24. `policy_requires_use_of_pooled_audits_and_testing`
25. `policy_requires_use_of_third_party_certifications`
26. `policy_requires_use_of_provider_audit_reports`
27. `entity_does_not_rely_solely_on_certifications_or_audit_reports`
28. `policy_permits_certifications_and_audit_reports_only_under_conditions`
29. `policy_ensures_material_changes_in_dated_signed_written_document`
30. `policy_specifies_renewal_process`
31. `policy_requires_arrangements_to_specify_monitoring_measures_and_indicators`
32. `policy_specifies_measures_when_service_levels_not_met`
33. `policy_specifies_how_provider_performance_and_quality_are_assessed`
34. `policy_ensures_provider_reports`
35. `policy_ensures_performance_assessed_with_indicators_audits_and_reviews`
36. `policy_ensures_other_relevant_information_received`
37. `policy_ensures_notification_of_incidents`
38. `policy_ensures_independent_review_and_compliance_audits`
39. `policy_specifies_assessment_documented_and_used_to_update_risk_assessment`
40. `policy_establishes_measures_for_provider_shortcomings`
41. `policy_specifies_monitoring_of_measures_within_defined_timeframe`
42. `policy_requires_documented_exit_plan_for_each_arrangement`
43. `policy_requires_periodic_review_and_testing_of_exit_plan`
44. `exit_plan_takes_into_account_listed_circumstances`
45. `exit_plan_realistic_feasible_and_schedule_compatible`

There are no numeric or date keys, so no unit suffixes and no `date(Y, M, D)` terms are needed. Any number given as a value is wrong_type.

## 4. Citation-key atoms (canonical scheme, `_lexicon/citations.yaml`; never shortened)

**Emitted:**

- **Gate:** `eu_reg_2022_2554_art_28_2`
- **RTS paragraphs (THE FIXED CITATIONS, 17):**
  - `eu_reg_2024_1773_art_5_1`, `eu_reg_2024_1773_art_5_2`
  - `eu_reg_2024_1773_art_6_1`, `eu_reg_2024_1773_art_6_2`, `eu_reg_2024_1773_art_6_3`, `eu_reg_2024_1773_art_6_4`
  - `eu_reg_2024_1773_art_7_1`, `eu_reg_2024_1773_art_7_2`
  - `eu_reg_2024_1773_art_8_1`, `eu_reg_2024_1773_art_8_2`, `eu_reg_2024_1773_art_8_3`, `eu_reg_2024_1773_art_8_4`
  - `eu_reg_2024_1773_art_9_1`, `eu_reg_2024_1773_art_9_2`, `eu_reg_2024_1773_art_9_3`, `eu_reg_2024_1773_art_9_4`
  - `eu_reg_2024_1773_art_10`
- **RTS points (14):**
  - `eu_reg_2024_1773_art_6_1_a` to `eu_reg_2024_1773_art_6_1_f`
  - `eu_reg_2024_1773_art_8_2_a` to `eu_reg_2024_1773_art_8_2_d`
  - `eu_reg_2024_1773_art_9_2_a` to `eu_reg_2024_1773_art_9_2_e`

**Source-only:** these are recorded in `citations.clausal` with their pinned units, for provenance. They are NEVER emitted in CITATIONS, because no limb relies on them as an applying rule.

- `eu_reg_2024_1773_art_1`
- `eu_reg_2024_1773_art_1_a`
- `eu_reg_2022_2554_art_16_1`
- `eu_reg_2022_2554_art_28_10`

## 5. Public predicates (one line each)

- `ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, Result, Citations)`: steps R0, R-G1 to R-G3, R1 and R2. It reads only the exemption keys and the trigger. Its final answer is `required(Duties)` citing each listed duty's paragraph, or `policy_not_required` citing `eu_reg_2022_2554_art_28_2`. Citations are RTS Arts 5 to 10 and DORA Art 28(2).
- `ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, Result, Citations)`: steps S0, S-G1 to S-G3 and S1 to S4. It answers `incomplete`, `complete` or `policy_not_required`, with the FIXED CITATIONS for complete and incomplete. Citations are RTS Arts 5 to 10 and DORA Art 28(2).
- `ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, Result, Citations)`: steps M0, M-G1 to M-G3 and M1 to M3. It answers `none_outstanding` with the FIXED CITATIONS, or `outstanding(Duties)` with each outstanding duty's own citations, or `policy_not_required`. Citations are RTS Arts 5 to 10 and DORA Art 28(2).
- `dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(Profile, Problems)`: THE INPUT CHECK. It yields one solution and never fails or raises. Problems are `duplicate_key`, `wrong_type` and `unknown_key`, in the contract order.
- `decide_dora_ict_third_party_contract_policy_assessment_and_exit(Profile, Verdict)`: the facade verdict. Verdict is `dora_ict_third_party_contract_policy_assessment_and_exit_verdict(Status, Citations)`, taken from the `complete` query. Its citations are those of that query.
- `dora_ict_third_party_contract_policy_assessment_and_exit_status(Profile, Status)`: the Status of the `complete` query only.
- `dora_ict_third_party_contract_policy_assessment_and_exit_checklist(Profile, Checklist)`: query type #7, justification. It returns one `item(DutyAtom, ItemStatus, cite(CitationKey))` per duty, in duty order, using the duty's first citation. It is built with `formalize_lib:assess/6` and the slice's `requirement/4`.
  - ItemStatus is `met` for true, `unmet(duty_not_performed)` for false, and `unknown([Key])` for absent or unsure.
  - The triggered duty is `inapplicable` when the trigger is false.
  - Exempt profiles give `[]`.
  - Every item carries `cite(...)`, met items included.
- `dora_ict_third_party_contract_policy_assessment_and_exit_what_if(Profile, Key, Value, Verdict)`: the decide verdict with `attribute(Key, Value)` overriding Key. It is implemented with `query_combinators:what_if/5`, passing the closure `decide_dora_ict_third_party_contract_policy_assessment_and_exit`.
- `dora_ict_third_party_contract_policy_assessment_and_exit_eligibility(Profile, Decision)`: query type #2, eligibility. Decision is taken from `formalize_lib:assess/6` with `labels(complete, indeterminate, incomplete)` over the applicable duties, and comes with the cited checklist above.
  - It is a VIEW of the checklist. The contract query governs any final answer: unsure becomes needs_legal_review there and indeterminate here.
  - Exempt profiles give `policy_not_required`.
- `dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, Action, Verdict)`: query type #13, compliance check. Action is a duty atom, or `adopt_policy`. Verdict is `required`, `not_required` or `indeterminate([Key])`. It answers whether that duty binds this entity in its current state, and derives that from the `required` query alone, adding no law. The action `adopt_policy` maps to `not_required` exactly when the result is `policy_not_required`.
- **Fixtures** (`fixtures.clausal`): `dora_ict_third_party_contract_policy_assessment_and_exit_fixture(Name, Profile)` and `dora_ict_third_party_contract_policy_assessment_and_exit_expected(Name, Query, Result, Citations)`. The named fixtures are:
  - `exempt_article_16_1_entity`
  - `exempt_microenterprise`
  - `both_exemptions_true`
  - `article_16_1_absent`
  - `microenterprise_absent`
  - `trigger_absent`
  - `all_performed_with_intra_group`
  - `all_performed_without_intra_group`
  - `one_duty_false_others_absent`
  - `intra_group_duty_false_trigger_absent`
  - `intra_group_duty_absent_trigger_true`
  - `unsure_judgement_no_missing`
  - `several_outstanding`
  - `duplicate_and_wrong_type_and_unknown`
  - `not_an_attribute_list`
  - `unbound_key_and_value`

## 6. Planned reuse (manifest `uses:`)

- **`formalize_lib`:** `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `check_tri/4`, `assess/6`, `eval_requirements/4`, `item/3`, `labels/3`, `assessment/3`, `unknown/1`, `unmet/1`, `not_defeated/3`, `attribute/2`, `memberd/2`, `not_member/2`. Atoms used: `met` and `inapplicable`.
- **`kit/query_combinators`:** `what_if/5` for the what-if facade, and `failing_ids/4` in tests as a cross-check of `outstanding`.
- **`validate_props`:** `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3` and `bad_citation/1`, all in tests.
- **Not used:** `kit/compliance_lib`. Its deny-overrides modality lattice does not fit a duty list without permissions, so `compliance_check` is a thin local view.
- **Not used, because nothing in the order needs them:** `deadline_lib`, `date_time`, `rolling_window`, `currency_vocab`, `vat_category` and `country`. The order has no dates, money or places.

## 7. Kernel (`kernel.clausal`) — ONLY what is shared

The kernel holds no law. It contains:

- `dora_ict_third_party_contract_policy_assessment_and_exit_key_order(Keys)`: the 45 keys in root_exports order. It is shared by the input check, PAIRS construction and first-key selection.
- `dora_ict_third_party_contract_policy_assessment_and_exit_key_type(Key, Type)`: Type is `fact` or `judgement`.
- `dora_ict_third_party_contract_policy_assessment_and_exit_value_state(Profile, Key, State)`: State is `absent`, `true`, `false` or `unsure`. It has disjoint clauses via `profile_lacks/2` or `profile_get/3`, and is safe because the input check runs first.
- The input-check implementation with these helpers:
  - `attribute_list/1`: a proper list of `attribute/2` with no unbound element, checked with `is_list/1`, a per-element `nonvar/1` and a functor test.
  - `same_key_count/3`: uses `==`, never unification, so distinct variables stay distinct keys.
  - `value_has_type/2`: a value must be `nonvar` and a member of `[true, false]` or `[true, false, unsure]`.
  - First-occurrence unknown keys are deduplicated with `==`.
- `dora_ict_third_party_contract_policy_assessment_and_exit_pairs(Profile, Pairs)`: every present `Key-Value` in key order.

`citations.clausal` holds the cite vocabulary and pinned units of §4. `parameters.clausal` is kept as scaffolded and holds no figures; there is a comment saying the order has no numeric parameter.

## 8. Determination slice — `dora_ict_third_party_contract_policy_assessment_and_exit.clausal`

This is the one self-contained slice for the whole determination. It owns all legal content.

### 8.1 Statutory VALUE facts owned by this slice

- **The duty table** is 42 rows, in duty order:

  `duty(Position, DutyAtom, ProfileKey, Citations, Condition)`

  - `Citations` are the cite keys of the order's duty table, point key first and paragraph key last. The paragraph is `last/2` of Citations, and the referral citation is the first element.
  - `Condition` is `always` for 41 rows.
  - It is `trigger_true` for row 16, `objective_intra_group_conditions` (key `policy_specifies_objective_decisions_on_intra_group_conditions`, Citations `[eu_reg_2024_1773_art_7_2]`).
- **Exemption keys:** `exemption_key(financial_entity_is_article_16_1_entity)` and `exemption_key(financial_entity_is_microenterprise)`, with the gate citation `gate_citation(eu_reg_2022_2554_art_28_2)`.
- **The trigger:** `trigger_key(ict_services_provided_by_intra_group_service_providers)`.
- **Fixed citations:** `fixed_citations(List)`, holding the 17 paragraph keys of §4.
- **Duty kinds**, documentary only and never branched on: `duty_kind(DutyAtom, policy_content)`, or `conduct` for `appropriate_level_of_assurance_ensured`, `no_sole_reliance_on_certifications_or_reports`, `exit_plan_circumstances` and `realistic_and_feasible_exit_plan`.

There are no thresholds, periods or tables of numbers.

### 8.2 Rules / requirements (derived predicates, all cut-free)

**Gate (defeasible):**

- `exemption_defeater(Profile)` is `once(exemption_true(Profile))`, where `exemption_true` holds if either exemption key is true. This is a guarded `once/1`.
- `duties_not_defeated(Profile)` is `not_defeated(duties_bind, Profile, exemption_defeater_closure)`.
- `gate_state(Profile, State)` has disjoint clauses:
  - `exempt`: exemption_defeater holds.
  - `missing(financial_entity_is_article_16_1_entity)`: no exemption is true, and the Art 16(1) key is absent.
  - `missing(financial_entity_is_microenterprise)`: the Art 16(1) key is false, and microenterprise is absent.
  - `open`: both are false.

**Condition and duty states:**

- `condition_state(Profile, Condition, State)` gives `holds`, `fails` or `open`. `always` gives holds. `trigger_true` gives holds, fails or open as the trigger is true, false or absent.
- `duty_applies/2` holds when the condition holds.
- `duty_open/2` holds when the condition does not fail.
- `duty_fails/2` holds when the duty applies and its key is false.

**Can-change and behind (complete S3, outstanding M1):**

- `can_change(Profile, Key)` holds when:
  - Key is absent and is the key of an open duty, OR
  - Key is the trigger, the trigger is absent, and the row-16 key is not true.
- `decides_alone(Profile, Key)` holds when:
  - Key is the key of an applying duty, OR
  - Key is the trigger and the row-16 key is false.
- `behind(Profile, X, Y)` holds when Y can change the answer, Y decides alone, and X does not decide alone.
- `named_missing_complete(Profile, Key)`: the first Key in key order such that `can_change` holds and there is no Y with `behind(Profile, Key, Y)`. Its effective outcomes are:
  - The trigger is named when the row-16 key is false and the trigger is absent.
  - Otherwise the first absent always-duty key, with the row-16 key counted only when the trigger is true.
  - With every always-duty key present and both the trigger and the row-16 key absent, the trigger is named.
  - The first-element selection is done by walking the key order list. There is no findall-and-take-head with a cut, and exactly one solution.
- `named_missing_outstanding(Profile, Key)`: the first `can_change` key in key order. There is no behind-ness here.

**Unsure and the lists:**

- `first_unsure_open(Profile, Key)`: the first judgement key in key order whose value is `unsure` and whose duty is open.
- `applying_duties(Profile, Duties)` lists the applying duties in duty order. `failing_duties(Profile, Duties)` lists the failing duties in duty order. Both are built by `findall/3` over the duty table in position order.
- `paragraph_citations(Duties, Cites)` gives the last citation of each duty. `duty_citations(Duties, Cites)` gives all citations. Each list is deduplicated, keeping the first occurrence.

**`requirement(DutyAtom, Profile, Status, Citation)`:**

- The id comes first, as assess/6 requires. It uses three mutually exclusive clauses plus an `inapplicable` clause.
- For the triggered duty with a failing condition, it gives `inapplicable`.
- Otherwise it delegates to `check_tri(Profile, Key, duty_not_performed, Status)`.
- Citation is `cite(FirstCitation)`.

**Query routes.** Each step is one clause head with the ground verdict folded in. The routes are made disjoint by their guards, taken in step order:

- **Required:** R0, R-G1, R-G2, R-G3, R1 and R2.
  - R0 is `input_problems(Problems)` with `[]` citations, when Problems is not `[]`.
  - R-G1 gives `policy_not_required` with `[cite(eu_reg_2022_2554_art_28_2)]`.
  - R-G2 and R-G3 give `indeterminate([Key])`.
  - R1 gives `indeterminate([ict_services_provided_by_intra_group_service_providers])`.
  - R2 gives `required(Duties)` with paragraph citations.
- **Complete:**
  - S1 gives `incomplete` with the fixed citations when some duty fails.
  - S2 gives `complete` with the fixed citations when no open duty has a key that is not true.
  - S3 gives `indeterminate([Key])` from `named_missing_complete`.
  - S4 gives `needs_legal_review(open_textured(Key, cite(First)), [inputs_relied_on(Pairs)])`.
  - Each guard negates the earlier ones via `\+`.
- **Outstanding:**
  - M1 gives `indeterminate([Key])`.
  - M2 gives needs_legal_review.
  - M3 gives `none_outstanding` with the fixed citations when the failing list is `[]`, or `outstanding(Duties)` with duty citations.

### 8.3 Verdict atoms of this slice

`required/1`, `policy_not_required`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2` with `open_textured/2` and `inputs_relied_on/1`, and `input_problems/1`.

The 42 duty atoms of §8.1 are result atoms only. No duty atom is a profile key.

### 8.4 Predicates SHARED with another slice

None are shared slice-to-slice; there is a single slice. Only the kernel helpers of §7 are reused: `key_order`, `key_type`, `value_state`, `pairs` and the input check, which the queries layer and facade also call.

### 8.5 Per-rule tests and checklist (seven test modes, v2 manifest)

1. **load:** the module loads, and every export resolves.
2. **unit / per-rule:** one positive and one negative test per duty, over the same case. A `test(..., fail)` is always paired with a positive test.
3. **fixtures / golden:** every expected row in `fixtures.clausal` is checked.
4. **precedence:** these tests cover:
   - an exemption beating input-free keys;
   - false-before-absent in `complete`;
   - absent-before-unsure;
   - single key named;
5. **counting / determinism:** `findall` over each query and each fixture, asserting `length(Results, 1)` with `prop_determinism/3`.
6. **totality / input check:** this covers non-lists, partial lists, unbound elements, unbound keys and values, `7` versus `7.0`, duplicate keys, a foreign DORA key, and a float value. It uses `prop_totality/3`.
7. **citations / properties:** every emitted cite is in the vocabulary, checked with `prop_citation_complete/3` and `bad_citation/1`. The fixed citations are the same whatever the trigger is. `outstanding` agrees with `query_combinators:failing_ids/4` over applying duties.
