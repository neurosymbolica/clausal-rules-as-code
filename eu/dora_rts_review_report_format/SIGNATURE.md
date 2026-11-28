# SIGNATURE — eu/dora_rts_review_report_format

This is the authoring plan for package `eu/dora_rts_review_report_format` (shape family: deontic).

The layout is kept exactly:

```
kernel -> citations -> parameters -> dora_rts_review_report_format -> queries -> fixtures -> package facade
```

File names, module names and the v2 manifest are unchanged. Every TODO placeholder is replaced with the content below.

## 1. Verdict STATUS atoms (replacing `{ required, permitted, not_applicable }`)

### Final answers

| Answer | Kind | Returned by |
|---|---|---|
| `required(DUTIES)` | arity 1 | duties_required |
| `complete` | atom | duties_complete |
| `incomplete` | atom | duties_complete |
| `none_outstanding` | atom | duties_outstanding |
| `outstanding(DUTIES)` | arity 1 | duties_outstanding |
| `simplified_framework_entity` | atom | all three queries |
| `framework_review_report_not_requested` | atom | all three queries |

### Statuses (non-final, CITATIONS [])

- `indeterminate([KEY])`, with exactly one key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`, optionally followed by an unscored `provenance(CLAUSE, CITATIONS)`.
- `input_problems(PROBLEMS)`, where PROBLEMS is made of `duplicate_key(KEY)`, `wrong_type(KEY)` and `unknown_key(KEY)`.

### Facade verdict

The facade returns `dora_rts_review_report_format_verdict(STATUS, CITATIONS)`. STATUS is exactly the RESULT of `ict_risk_framework_review_report_duties_complete`. This is the compliance and eligibility verdict.

For the kit checklist engine, the labels are `labels(complete, indeterminate, incomplete)`.

### Atoms never pinned

The atoms `true`, `false` and `unsure` are never pinned in `verdict_vocabulary` or `root_exports`.

### Result constructors

These are exported and never called as queries:

- `required/1`, `outstanding/1`
- `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`
- `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`

### Duty atoms (29), in DUTY ORDER (result atoms only, never profile keys)

1. `report_in_searchable_electronic_format`
2. `report_identifies_entity_and_group_structure`
3. `report_describes_context`
4. `report_summarises_changes_since_previous_report`
5. `report_gives_executive_summary`
6. `report_states_approval_date`
7. `report_describes_reason_for_review`
8. `report_references_initiating_instructions_or_conclusions`
9. `report_lists_incidents_with_root_cause_analysis`
10. `report_states_review_period_dates`
11. `report_indicates_responsible_function`
12. `report_describes_major_changes_and_improvements`
13. `report_analyses_impact_of_changes`
14. `report_summarises_findings_and_severity`
15. `report_summarises_remediation_measures`
16. `report_gives_measure_dates_and_progress`
17. `report_gives_measure_tools_and_functions`
18. `report_describes_resource_impact`
19. `report_informs_on_authority_information_process`
20. `report_explains_residual_risk_acceptance`
21. `report_informs_on_planned_developments`
22. `report_states_conclusions`
23. `report_lists_past_reviews`
24. `report_states_corrective_measure_implementation`
25. `report_describes_corrective_measure_improvements`
26. `report_uses_internal_audit_results`
27. `report_uses_compliance_assessments`
28. `report_uses_resilience_testing_results`
29. `report_uses_external_sources`

## 2. Profile keys (36, in root_exports / input_contract order)

PROFILE is `[attribute(KEY, VALUE), ...]`. It is read only with `profile_get/3`, by presence first and then by value.

- No key is numeric.
- No key is a date.
- No value is a string or a Python boolean.

### Crisp facts, type `boolean` (atoms `true` / `false`)

| No. | Key | Role |
|---|---|---|
| 1 | `financial_entity_is_article_16_1_entity` | GATE |
| 2 | `authority_requested_framework_review_report` | REQUEST |
| 3 | `financial_entity_is_microenterprise` | trigger of NON-MICROENTERPRISE (= false) |
| 4 | `review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions` | trigger of SUPERVISORY-INITIATION (= true) |
| 5 | `review_initiated_following_ict_related_incidents` | trigger of INCIDENT-INITIATION (= true) |
| 6 | `identified_weaknesses_not_subject_to_corrective_measures` | trigger of UNCORRECTED-WEAKNESSES (= true) |
| 7 | `past_corrective_measures_proved_ineffective_or_created_unexpected_challenges` | trigger of INEFFECTIVE-MEASURES (= true) |

### Judgement keys, type `one_of boolean or unsure`

Key number N is the key of duty N - 7.

8. `review_report_in_searchable_electronic_format`
9. `review_report_identifies_entity_and_group_structure`
10. `review_report_describes_context`
11. `review_report_summarises_changes_since_previous_report`
12. `review_report_gives_executive_summary`
13. `review_report_states_approval_date`
14. `review_report_describes_reason_for_review`
15. `review_report_references_initiating_instructions_or_conclusions`
16. `review_report_lists_incidents_with_root_cause_analysis`
17. `review_report_states_review_period_dates`
18. `review_report_indicates_responsible_function`
19. `review_report_describes_major_changes_and_improvements`
20. `review_report_analyses_impact_of_changes`
21. `review_report_summarises_findings_and_severity`
22. `review_report_summarises_remediation_measures`
23. `review_report_gives_measure_dates_and_progress`
24. `review_report_gives_measure_tools_and_functions`
25. `review_report_describes_resource_impact`
26. `review_report_informs_on_authority_information_process`
27. `review_report_explains_residual_risk_acceptance`
28. `review_report_informs_on_planned_developments`
29. `review_report_states_conclusions`
30. `review_report_lists_past_reviews`
31. `review_report_states_corrective_measure_implementation`
32. `review_report_describes_corrective_measure_improvements`
33. `review_report_uses_internal_audit_results`
34. `review_report_uses_compliance_assessments`
35. `review_report_uses_resilience_testing_results`
36. `review_report_uses_external_sources`

## 3. Citation-key atoms (canonical lexicon `_lexicon/citations.yaml`; never shortened)

**DORA:**
- `eu_reg_2022_2554_art_16_1`

**RTS Article 27, paragraphs:**
- `eu_reg_2024_1774_art_27_1`
- `eu_reg_2024_1774_art_27_2`

**RTS Article 27(2), point (a):**
- `eu_reg_2024_1774_art_27_2_a_i`
- `eu_reg_2024_1774_art_27_2_a_ii`
- `eu_reg_2024_1774_art_27_2_a_iii`
- `eu_reg_2024_1774_art_27_2_a_iv`

**RTS Article 27(2), points (b) to (g):**
- `eu_reg_2024_1774_art_27_2_b`
- `eu_reg_2024_1774_art_27_2_c`
- `eu_reg_2024_1774_art_27_2_d`
- `eu_reg_2024_1774_art_27_2_e`
- `eu_reg_2024_1774_art_27_2_f`
- `eu_reg_2024_1774_art_27_2_g`

**RTS Article 27(2), point (h):**
- `eu_reg_2024_1774_art_27_2_h_i`
- `eu_reg_2024_1774_art_27_2_h_ii`
- `eu_reg_2024_1774_art_27_2_h_iii`
- `eu_reg_2024_1774_art_27_2_h_iv`
- `eu_reg_2024_1774_art_27_2_h_v`
- `eu_reg_2024_1774_art_27_2_h_vi`

**RTS Article 27(2), points (i) and (j):**
- `eu_reg_2024_1774_art_27_2_i`
- `eu_reg_2024_1774_art_27_2_j`

**RTS Article 27(2), point (k):**
- `eu_reg_2024_1774_art_27_2_k_i`
- `eu_reg_2024_1774_art_27_2_k_ii`
- `eu_reg_2024_1774_art_27_2_k_iii`

**RTS Article 27(2), point (l):**
- `eu_reg_2024_1774_art_27_2_l_i`
- `eu_reg_2024_1774_art_27_2_l_ii`
- `eu_reg_2024_1774_art_27_2_l_iii`
- `eu_reg_2024_1774_art_27_2_l_iv`

### Notes on the citation keys

- `citations.clausal` holds each key with its unit id. For example:
  - `eu_reg_2024_1774_art_27_2_h_vi` maps to `32024R1774#point_027.002_h_vi`.
  - `eu_reg_2024_1774_art_27_2` maps to `32024R1774#parag_027.002`.
  - `eu_reg_2022_2554_art_16_1` maps to `32022R2554#parag_016.001`.
- The pinned verbatim text sits in `sources/`.
- The deferred units have no emitted citation: DORA Art 6(5), RTS Art 28(1) and RTS Art 42. They are recorded in NOTES.md by unit id only, because no RESULT cites them.
- The fixed citations are `[cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]`.

## 4. Public predicates

### Order queries

- `ict_risk_framework_review_report_duties_required(Profile, Result, Citations)`: which duties apply. Result is `required(Duties)`, a gate answer or a status. It cites the listed duties' keys, or `eu_reg_2022_2554_art_16_1`. Steps are R0, R-G1 to R-G4, R1 and R2. It never refers. Citation: RTS Art 27(1) and (2); DORA Art 16(1).
- `ict_risk_framework_review_report_duties_complete(Profile, Result, Citations)`: compliance check (#13). Result is complete, incomplete, a gate answer or a status. Steps are S0, S-G1 to S-G4 and S1 to S4. Citation: the fixed citations for complete and incomplete.
- `ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations)`: Result is `none_outstanding`, `outstanding(Duties)`, a gate answer or a status. Steps are M0, M-G1 to M-G4 and M1 to M3. It cites the outstanding duties' keys, or the fixed citations. Citation: RTS Art 27(1) and (2).
- `dora_rts_review_report_format_input_problems(Profile, Problems)`: the typed input check. It gives exactly one solution, never fails and never raises. Citation: the input_contract (no legal citation).

### Facade (scaffold names kept)

- `decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(Status, Citations))`: eligibility verdict (#2). It delegates to `ict_risk_framework_review_report_duties_complete/3`. Citation: the fixed citations, or `eu_reg_2022_2554_art_16_1`.
- `dora_rts_review_report_format_status(Profile, Status)`: the Status of the decide predicate alone.
- `dora_rts_review_report_format_checklist(Profile, Checklist)`: justification (#7). Checklist is a list of `item(DutyAtom, ItemStatus, cite(Key))`, one per applying duty in duty order.
  - ItemStatus is `met` (key true), `unmet(DutyAtom)` (key false) or `unknown([Key])` (key absent or unsure).
  - Every item, met ones included, carries the duty's first citation key.
  - It is built with `formalize_lib:eval_requirements/4` over `dora_rts_review_report_format_requirement/4`.
  - For a gate answer it is `[]`.
- `dora_rts_review_report_format_what_if(Profile, Key, Value, Result)`: the complete-query Result after overriding Key with Value. It uses `kit/query_combinators:what_if/5` with the closure `dora_rts_review_report_format_status`. Citation: as the complete query.
- `dora_rts_review_report_format_requirement(DutyAtom, Profile, Status, Citation)`: the requirement closure for assess/6 and eval_requirements/4. RequirementId comes first. It has exactly three clauses: met, unmet and unknown.
- `dora_rts_review_report_format_fixture(Name, Profile)` and `dora_rts_review_report_format_fixture_expected(Name, Query, Result, Citations)`: the fixtures (see 7).

### Answer count

Every public query yields exactly ONE solution (COUNTING). The routes are disjoint, with ground outputs folded into the clause head (C17). There is no cut, `->` or `*->`. Defeasible exclusion uses guarded `once/1` only around a ground membership test.

## 5. Planned reuse (manifest `uses:`)

### `formalize_lib`

- `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`
- `not_defeated/3`: the gate and request act as defeaters of the Art 27 duty rule.
- `eval_requirements/4`, `assess/6`, `item/3`, `labels/3`
- `has_unmet/1`, `has_unknown/1`
- `memberd/2`, `not_member/2`
- `check_tri/4`: tri-state mapping of a judgement key to an item status in the checklist. It is not hand-rolled (C15).

### Other kit modules

- `kit/query_combinators`: `what_if/5`.
- `validate_props` (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- `kit/compliance_lib`: not used. The deontic answer is the order's own; the modality lattice adds nothing here.

### Not used

- `deadline_lib`, `date_time`, `rolling_window`: no date is read.
- `currency_vocab`, `vat_category`, `country`: no such facts.
- Family backbone `_common`: none needed beyond formalize_lib.

## 6. Determination slices

### 6.0 kernel.clausal (shared floor only)

There is only one determination slice, so the kernel holds only what the facade, queries and fixtures share with it:

- `dora_rts_review_report_format_contract_key(Position, Key, Type)`: the 36 rows. Type is `fact` or `judgement`.
- `dora_rts_review_report_format_input_problems/2`: the input check, as specified below.
- `dora_rts_review_report_format_fixed_citations/1`.

#### Input check algorithm

1. If Profile is not a proper list of `attribute(_, _)` terms, the result is `[wrong_type(profile)]`. A list element that is unbound counts as not an attribute.
2. Otherwise, walk the contract keys in position order. For each key, compare the attribute keys by `==`:
   - two or more occurrences give `duplicate_key(Key)`;
   - one occurrence whose value is not of its type gives `wrong_type(Key)`. Unbound and numeric values fail the type.
3. Then add `unknown_key(Key)` for each distinct (`==`) non-contract key, in the order of its first occurrence. Unbound variables keep their identity. The value of an unknown key is never checked.

The check is implemented with `findall` over positions, never with cut.

### 6.1 dora_rts_review_report_format.clausal (the Art 27 determination; self-contained)

#### VALUE facts owned here

There are no thresholds, periods or money. The statutory tables are:

- **`duty(Order, DutyAtom, ProfileKey, Conditions, CitationKeys)`:** 29 rows, exactly as the duty table in section 1 and NOTES S2.
  - Conditions is a list of `condition(TriggerKey, Value)`; it is `[]` for the 24 unconditional duties.
  - Duty 8 has `[condition(review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions, true)]`.
  - Duty 9 has `[condition(review_initiated_following_ict_related_incidents, true)]`.
  - Duty 20 has `[condition(identified_weaknesses_not_subject_to_corrective_measures, true)]`.
  - Duty 25 has `[condition(past_corrective_measures_proved_ineffective_or_created_unexpected_challenges, true)]`.
  - Duty 26 has `[condition(financial_entity_is_microenterprise, false)]`.
  - CitationKeys is `[eu_reg_2024_1774_art_27_2_c, eu_reg_2024_1774_art_27_2]` for duties 8 and 9, and `[eu_reg_2024_1774_art_27_2_f, eu_reg_2024_1774_art_27_2]` for duty 13. Every other duty has its single key.
- **`referral_citation(JudgementKey, CitationKey)`:** 29 rows, from THE LIMBS.
- **`trigger(Position, Key)`:** 5 rows, in key order 3 to 7.
- **`referral_row_inputs/1`:** all 36 keys, in order. This is the inputs of every referral row.

#### Rules / requirements

**Gate and request:**

- `gate_route(Profile, Route)`. Route is one of:
  - `simplified` (gate true);
  - `missing(financial_entity_is_article_16_1_entity)`;
  - `missing(authority_requested_framework_review_report)`;
  - `not_requested`;
  - `proceed`.
- Each route is one disjoint clause: by presence first, then by value.
- The Art 27 duty rule is defeasible. It applies only when `not_defeated(article_27_duties, Profile, gate_or_request_defeater)` holds. The defeater `gate_or_request_defeater/2` fires on gate true or request false, through guarded `once/1`.

**Condition, duty and key states:**

- `condition_state(Profile, condition(Key, Value), State)`, with State in holds, fails or open.
- `duty_state(Profile, DutyAtom, State)`, with State in:
  - `applies`: all conditions hold;
  - `open`: no condition fails;
  - `excluded`: some condition fails.
- `duty_key_state(Profile, DutyAtom, KeyState)`, with KeyState in true, false, unsure or absent.
- `duty_fails(Profile, DutyAtom)`: the duty applies and its key is false.

**R1 / R2 (duties_required):**

- R1 names the first absent trigger, in key order, that is the condition key of an open duty. Every open conditional duty with an absent trigger qualifies, so this is simply the first absent trigger.
- R2 lists the applying duties in duty order, with their citations deduplicated in first-seen order. The order of citations is not scored.

**S-steps (duties_complete):**

- **S1:** some duty fails, giving `incomplete`.
- **`can_change_complete(Profile, Key)`:** implements S2 (a) and (b) literally over the duty table.
  - It is computed only when no duty fails.
  - Clause (a) covers the key of an open duty D with no other false-keyed duty whose conditions all hold or are among D's.
  - Clause (b) covers a trigger X and value V with an open duty D conditioned on X = V whose key is not true, under the same proviso. Conditions on X are excluded from the proviso.
- **`decides_alone(Profile, Key)`:** as in THE LIMBS.
- **`behind(Profile, KeyX, KeyY)`:** two parts, and both must hold.
  1. There is some value of Y for which `can_change_complete` of X fails on `profile_set(Profile, attribute(Y, Value))`. A completion in which some duty then fails counts as X not changing the answer.
  2. For every value of X, Y still changes the answer on the profile with X set.
  - The values range over true and false; a judgement also takes unsure, which counts like absent for (a).
- **S2:** names the first absent candidate, in key order, that is behind no other absent candidate.
- **S3:** names the first unsure judgement key satisfying S2 (a). It gives the referral, with PAIRS equal to every present pair in key order.
- **S4:** `complete`.

**M-steps (duties_outstanding):**

- `can_change_list(Profile, Key)`:
  - the key of an open duty; or
  - a trigger that is the condition key of an open duty whose key is not true.
- `behind_list/3` mirrors `behind/3`, with `can_change_list`.
- **M1:** names the first non-behind candidate.
- **M2:** names the first unsure key of an open duty.
- **M3:** the failing duties, in duty order. An empty list gives `none_outstanding` with the fixed citations. Otherwise `outstanding(List)` with each duty's keys once.

**PAIRS:**

- `inputs_relied_on_pairs(Profile, Pairs)`: for each of the 36 keys in order that is present, `Key-Value`, with Value exactly as given. Duplicates cannot occur here, because the input check runs first.

**Checklist:**

- `dora_rts_review_report_format_requirement/4`, for the checklist (see 4).

#### Verdict atoms produced by this slice

- `required/1`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`
- `simplified_framework_entity`, `framework_review_report_not_requested`
- `indeterminate/1`, `needs_legal_review/2` with `open_textured/2` and `inputs_relied_on/1`
- `input_problems/1` comes from the kernel check, which every query calls first.

#### Shared with another slice

Nothing beyond the kernel items above:

- the contract key table;
- the input check;
- the fixed citations.


## 7. Fixtures (fixtures.clausal) and per-rule tests

| Fixture | Profile | Expected |
|---|---|---|
| `fixture_simplified_entity` | gate true | `simplified_framework_entity` with `[cite(eu_reg_2022_2554_art_16_1)]` |
| `fixture_gate_absent` | empty profile | `indeterminate([financial_entity_is_article_16_1_entity])` |
| `fixture_request_absent` | gate false | `indeterminate([authority_requested_framework_review_report])` |
| `fixture_not_requested` | gate false, request false | `framework_review_report_not_requested` with [] |
| `fixture_complete_plain` | gate false, request true, all triggers false except microenterprise true, all 24 unconditional keys true | `required` lists 24 duties; complete; none_outstanding |
| `fixture_complete_all_triggers` | gate false, request true, triggers make all five conditional duties apply, all 29 keys true | `required` lists 29 duties |
| `fixture_incomplete_with_absent` | one unconditional key false, others absent | incomplete (S1 before absent); outstanding names the first absent key (M1) |
| `fixture_unsure_referral` | all present, one unsure | `needs_legal_review(open_textured(review_report_describes_context, cite(eu_reg_2024_1774_art_27_2_a_ii)), [inputs_relied_on(...)])` |
| `fixture_behind_trigger` | microenterprise absent, one unconditional key absent, internal-audit key true | complete names the unconditional key |
| `fixture_decides_alone_trigger` | microenterprise absent, one unconditional key absent, internal-audit key false | complete names `financial_entity_is_microenterprise`, which comes first in key order |
| `fixture_input_problems` | duplicate key, unsure gate, unknown key | `input_problems([duplicate_key(...), wrong_type(financial_entity_is_article_16_1_entity), unknown_key(...)])` |

In `fixture_behind_trigger`, the trigger matters only if that key is true.

The properties (validate_props) are:

- totality and determinism over all fixtures and the three queries;
- citation completeness: every emitted `cite/1` is in `citation_vocabulary`;
- missing-key coverage for the gate, the request and each trigger.
