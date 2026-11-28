# SIGNATURE — eu/dora_rts_review_report_format

This domain is a deontic order over RTS (EU) 2024/1774 Article 27, gated by DORA Article 16(1) and the Article 6(5) request.

Layout (kept as scaffolded):

```
kernel.clausal -> citations.clausal -> parameters.clausal -> dora_rts_review_report_format.clausal -> queries.clausal -> fixtures.clausal -> package facade
```

The manifest is v2 and there are seven test modes.

## 1. Public query surface (summary)

The facade exports the following public predicates. Each yields exactly ONE solution for every input, never fails and never raises.

```
ict_risk_framework_review_report_duties_required(Profile, Result, Citations)
ict_risk_framework_review_report_duties_complete(Profile, Result, Citations)
ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations)
dora_rts_review_report_format_input_problems(Profile, Problems)
decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(Result, Citations))
dora_rts_review_report_format_status(Profile, Status)
dora_rts_review_report_format_checklist(Profile, Checklist)
dora_rts_review_report_format_assessment(Profile, Assessment)
dora_rts_review_report_format_compliance_check(Profile, Action, Answer)
dora_rts_review_report_format_what_if(Profile, Key, Value, Status)
```

The fixtures are also exported (section 6).

No public predicate returns a float, a string or a record. Booleans are the atoms `true` and `false`.

## 2. Verdict vocabulary (replaces the placeholder `{ required, permitted, not_applicable }`)

### 2.1 RESULT forms of the three queries (final answers)

| Result | Meaning | Returned by |
|---|---|---|
| `required(Duties)` | arity 1, Duties a non-empty list in DUTY ORDER | required query only |
| `complete` | every duty that applies is met | complete query only |
| `incomplete` | some duty that applies fails | complete query only |
| `none_outstanding` | no duty that applies fails | outstanding query only |
| `outstanding(Duties)` | arity 1, Duties a non-empty list in DUTY ORDER | outstanding query only |
| `simplified_framework_entity` | the gate is true | all three queries |
| `framework_review_report_not_requested` | the request is false | all three queries |

### 2.2 Status compounds (non-final; CITATIONS always [])

- `indeterminate([Key])`: exactly one bare key atom. The bare atom `indeterminate` is NEVER written (atom-shadowing trap).
- `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])`. An unscored `provenance(Clause, Citations)` may optionally follow as the second element of the context list. Pairs is every `Key-Value` present in the profile, in root_exports order.
- `input_problems(Problems)`.

### 2.3 STATUS atoms of the facade `dora_rts_review_report_format_status/2`

These are distinct names, so that no bare atom shadows a compound.

| Status atom | When |
|---|---|
| `complete` | the complete query says complete |
| `incomplete` | the complete query says incomplete |
| `simplified_framework_entity` | the gate is true |
| `framework_review_report_not_requested` | the request is false |
| `missing_information` | the result is `indeterminate/1` |
| `referred_to_lawyer` | the result is `needs_legal_review/2` |
| `malformed_profile` | the result is `input_problems/1` |

### 2.4 Atoms of the compliance check (#13) and the checklist

- **Compliance-check answers:** `permitted`, `not_permitted`, `not_applicable`, `missing_information`, `referred_to_lawyer`, `malformed_profile`.
- **Checklist item statuses:** the kit atom `met`, `unmet(missing_from_report(Key))` and `unknown([Key])`.

### 2.5 Result constructors

These are exported and never called as queries: `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `dora_rts_review_report_format_verdict/2`.

## 3. Profile keys (THIRTY-SIX, root_exports and input_contract order)

The PROFILE is an attribute list `[attribute(Key, Value), ...]`, read ONLY with `profile_get/3` (presence first, then value).

No key is numeric and no key is a date. Art 27 has no figure, and its dates are report items judged by the caller.

**Crisp fact keys** (type `boolean`: the atoms true or false only; unsure gives wrong_type)

1. `financial_entity_is_article_16_1_entity`: the GATE.
2. `authority_requested_framework_review_report`: the REQUEST.
3. `financial_entity_is_microenterprise`: trigger. Condition NON-MICROENTERPRISE = false.
4. `review_initiated_following_supervisory_instructions_or_testing_or_audit_conclusions`: trigger. SUPERVISORY-INITIATION = true.
5. `review_initiated_following_ict_related_incidents`: trigger. INCIDENT-INITIATION = true.
6. `identified_weaknesses_not_subject_to_corrective_measures`: trigger. UNCORRECTED-WEAKNESSES = true.
7. `past_corrective_measures_proved_ineffective_or_created_unexpected_challenges`: trigger. INEFFECTIVE-MEASURES = true.

**Judgement keys** (type `one_of boolean or unsure`: the atoms true, false or unsure)

Keys 8 to 36 are the duty keys, in duty order (see 5.2). Their names are:

```
 8 review_report_in_searchable_electronic_format
 9 review_report_identifies_entity_and_group_structure
10 review_report_describes_context
11 review_report_summarises_changes_since_previous_report
12 review_report_gives_executive_summary
13 review_report_states_approval_date
14 review_report_describes_reason_for_review
15 review_report_references_initiating_instructions_or_conclusions
16 review_report_lists_incidents_with_root_cause_analysis
17 review_report_states_review_period_dates
18 review_report_indicates_responsible_function
19 review_report_describes_major_changes_and_improvements
20 review_report_analyses_impact_of_changes
21 review_report_summarises_findings_and_severity
22 review_report_summarises_remediation_measures
23 review_report_gives_measure_dates_and_progress
24 review_report_gives_measure_tools_and_functions
25 review_report_describes_resource_impact
26 review_report_informs_on_authority_information_process
27 review_report_explains_residual_risk_acceptance
28 review_report_informs_on_planned_developments
29 review_report_states_conclusions
30 review_report_lists_past_reviews
31 review_report_states_corrective_measure_implementation
32 review_report_describes_corrective_measure_improvements
33 review_report_uses_internal_audit_results
34 review_report_uses_compliance_assessments
35 review_report_uses_resilience_testing_results
36 review_report_uses_external_sources
```

## 4. Citation-key atoms (citation_vocabulary; canonical lexicon scheme)

The emitted citation keys are listed below. Each is written once in any CITATIONS list, and the order of a CITATIONS list is not scored.

- **DORA:** `eu_reg_2022_2554_art_16_1`
- **Paragraphs:** `eu_reg_2024_1774_art_27_1`, `eu_reg_2024_1774_art_27_2`
- **Point (a):** `eu_reg_2024_1774_art_27_2_a_i`, `eu_reg_2024_1774_art_27_2_a_ii`, `eu_reg_2024_1774_art_27_2_a_iii`, `eu_reg_2024_1774_art_27_2_a_iv`
- **Points (b) to (g):** `eu_reg_2024_1774_art_27_2_b`, `eu_reg_2024_1774_art_27_2_c`, `eu_reg_2024_1774_art_27_2_d`, `eu_reg_2024_1774_art_27_2_e`, `eu_reg_2024_1774_art_27_2_f`, `eu_reg_2024_1774_art_27_2_g`
- **Point (h):** `eu_reg_2024_1774_art_27_2_h_i`, `eu_reg_2024_1774_art_27_2_h_ii`, `eu_reg_2024_1774_art_27_2_h_iii`, `eu_reg_2024_1774_art_27_2_h_iv`, `eu_reg_2024_1774_art_27_2_h_v`, `eu_reg_2024_1774_art_27_2_h_vi`
- **Points (i) and (j):** `eu_reg_2024_1774_art_27_2_i`, `eu_reg_2024_1774_art_27_2_j`
- **Point (k):** `eu_reg_2024_1774_art_27_2_k_i`, `eu_reg_2024_1774_art_27_2_k_ii`, `eu_reg_2024_1774_art_27_2_k_iii`
- **Point (l):** `eu_reg_2024_1774_art_27_2_l_i`, `eu_reg_2024_1774_art_27_2_l_ii`, `eu_reg_2024_1774_art_27_2_l_iii`, `eu_reg_2024_1774_art_27_2_l_iv`

That is 28 atoms in total.

Source-only provisions (DORA Art 6(5), RTS Art 28(1), RTS Art 42) are recorded in `citations.clausal` as `source_unit/3` facts with their pinned unit ids, for provenance. They are NEVER emitted in CITATIONS, and no shortened citation atom is invented.

## 5. Determination slice — `dora_rts_review_report_format.clausal`

There is ONE slice. It is self-contained for the Art 27 determination and owns all its value facts.

### 5.1 Statutory VALUE facts owned by this slice

- **No numeric figures.** There is no `constant_value`. Art 27 has no threshold or period (reading 17).
- **`report_duty(Position, Duty, Key, Citations, Conditions)`**: 29 rows in DUTY ORDER.
  - Citations is a list of citation-key atoms.
  - Conditions is a list of `condition(Trigger, Value)` terms ([] for the 24 unconditional duties).
- **`referral_citation(Key, CitationKey)`**: 29 rows, exactly as THE LIMBS list them. Keys 15 and 16 cite `eu_reg_2024_1774_art_27_2_c`, and key 20 cites `eu_reg_2024_1774_art_27_2_f`.
- **`fixed_citations([cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)])`**.
- **`trigger(Key)`**: 5 rows, in root order.

### 5.2 Rules / requirements (the duty table)

Every duty applies only when the gate is false and the request is true. The duty's judgement key is the key with the same position in section 3.

| # | Duty atom | Citations | Condition |
|---|---|---|---|
| 1 | `report_in_searchable_electronic_format` | `27_1` | always |
| 2 | `report_identifies_entity_and_group_structure` | `27_2_a_i` | always |
| 3 | `report_describes_context` | `27_2_a_ii` | always |
| 4 | `report_summarises_changes_since_previous_report` | `27_2_a_iii` | always |
| 5 | `report_gives_executive_summary` | `27_2_a_iv` | always |
| 6 | `report_states_approval_date` | `27_2_b` | always |
| 7 | `report_describes_reason_for_review` | `27_2_c` | always |
| 8 | `report_references_initiating_instructions_or_conclusions` | `27_2_c`, `27_2` | supervisory trigger = true |
| 9 | `report_lists_incidents_with_root_cause_analysis` | `27_2_c`, `27_2` | incidents trigger = true |
| 10 | `report_states_review_period_dates` | `27_2_d` | always |
| 11 | `report_indicates_responsible_function` | `27_2_e` | always |
| 12 | `report_describes_major_changes_and_improvements` | `27_2_f` | always |
| 13 | `report_analyses_impact_of_changes` | `27_2_f`, `27_2` | always |
| 14 | `report_summarises_findings_and_severity` | `27_2_g` | always |
| 15 | `report_summarises_remediation_measures` | `27_2_h_i` | always |
| 16 | `report_gives_measure_dates_and_progress` | `27_2_h_ii` | always |
| 17 | `report_gives_measure_tools_and_functions` | `27_2_h_iii` | always |
| 18 | `report_describes_resource_impact` | `27_2_h_iv` | always |
| 19 | `report_informs_on_authority_information_process` | `27_2_h_v` | always |
| 20 | `report_explains_residual_risk_acceptance` | `27_2_h_vi` | uncorrected-weaknesses trigger = true |
| 21 | `report_informs_on_planned_developments` | `27_2_i` | always |
| 22 | `report_states_conclusions` | `27_2_j` | always |
| 23 | `report_lists_past_reviews` | `27_2_k_i` | always |
| 24 | `report_states_corrective_measure_implementation` | `27_2_k_ii` | always |
| 25 | `report_describes_corrective_measure_improvements` | `27_2_k_iii` | ineffective-measures trigger = true |
| 26 | `report_uses_internal_audit_results` | `27_2_l_i` | microenterprise trigger = false |
| 27 | `report_uses_compliance_assessments` | `27_2_l_ii` | always |
| 28 | `report_uses_resilience_testing_results` | `27_2_l_iii` | always |
| 29 | `report_uses_external_sources` | `27_2_l_iv` | always |

Citation keys in the table drop the `eu_reg_2024_1774_art_` prefix for width. Write them in full in the clauses (for example `eu_reg_2024_1774_art_27_2_h_vi`).

### 5.3 Derived predicates (slice-internal)

**Condition and duty state**

- `condition_state(Profile, condition(Trigger, Value), State)`: State is `holds`, `fails` or `open`. It uses three disjoint clauses on `profile_get/3` presence and value.
- `duty_state(Profile, Duty, State)`: State is `applies`, `open` or `excluded`. It is folded into heads, one clause per disjoint route.

**Defeasible core** (the required idiom: guarded `once/1` defeaters, cut-free)

- The base rule is `report_duty_binds(Duty, Profile)`. It holds when the duty applies, together with `not_defeated(Duty, Profile, report_duty_defeater)` from `formalize_lib`.
- `report_duty_defeater(Duty, Profile)` has two clauses:
  - `once(profile_get(Profile, financial_entity_is_article_16_1_entity, true))`: DORA Art 16(1).
  - `once(profile_get(Profile, authority_requested_framework_review_report, false))`: DORA Art 6(5), third sentence.
- There is no `!`, no `->` and no `*->` anywhere.

**Answer selection**

- **Gate steps G1 to G4:** `gate_answer(Profile, Answer)` yields `settled(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])`, `missing(financial_entity_is_article_16_1_entity)`, `missing(authority_requested_framework_review_report)`, `settled(framework_review_report_not_requested, [])` or `proceed`. These are disjoint guards, so the predicate yields exactly one solution.
- **Required (R1, R2):** the first absent trigger that is a condition key of an open duty. Otherwise the list of applying duties, with the union of their citations in first-occurrence order and no duplicates.
- **Complete (S1 to S4):**
  - S1: any failing duty gives `incomplete`.
  - S3: otherwise the first unsure judgement key that can change the answer, which gives a referral.
  - S4: otherwise `complete`.
- **Outstanding (M1 to M3):**
  - M1: `can_change_list/3`, `changes_list_alone/2` and `behind_list/3`, then the first absent key in root order not behind another.
  - M2: the first unsure key of an open duty.
  - M3: the failing duties in order, giving `none_outstanding` or `outstanding(Duties)` with the union of their citations.
- **First-by-root-order:** take the minimum `contract_key` position over the candidate set using `findall` plus `int_min`, so that the answer is unique without `once/1`. Then check that the chosen key is not behind another.
- **Referral pairs:** `relied_on_pairs(Profile, Pairs)` gives `Key-Value` for each contract key present, in contract order (no duplicates, guaranteed after the input check).

### 5.4 Verdict atoms produced by the slice

`required/1`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`, `simplified_framework_entity`, `framework_review_report_not_requested`, `indeterminate/1`, `needs_legal_review/2`.

### 5.5 Predicates SHARED with the kernel

There is one slice, so nothing is shared with another slice. `kernel.clausal` holds only the floor that `queries.clausal`, `fixtures.clausal` and the facade also use:

- `contract_key(Position, Key, Type)`: 36 rows. Type is `fact` or `judgement`.
- `value_has_type(Type, Value)`: fact gives true or false; judgement gives true, false or unsure. An unbound Value is not of any type.
- `dora_rts_review_report_format_input_problems(Profile, Problems)`, built from the following parts:
  - `attribute_list(Profile)`: a proper list, every element `attribute(_, _)`, with no unbound elements and no partial list. Otherwise the result is `[wrong_type(profile)]`.
  - Per contract key in contract order: `duplicate_key(Key)` if it occurs more than once (counted by `==`, values not read), else `wrong_type(Key)` if its value has the wrong type.
  - Then `unknown_key(Key)` for each non-contract key (atoms, numbers, strings, compounds, unbound variables), deduplicated by `==` in first-occurrence order, with values unchecked.
  - The check never fails and never raises.

## 6. Public predicates (one line each)

**The three queries and the input check**

- `ict_risk_framework_review_report_duties_required(Profile, Result, Citations)`: the duties of Art 27 that apply, in DUTY ORDER, by steps R0, R-G1 to R-G4, R1 and R2. It reads only the gate, the request and the five triggers. It cites the listed duties' keys (RTS Art 27(1), (2) and points), or DORA Art 16(1).
- `ict_risk_framework_review_report_duties_complete(Profile, Result, Citations)`: whether the report meets every duty that applies, by steps S0, S-G1 to S-G4 and S1 to S4. It cites the fixed pair RTS Art 27(1) and Art 27(2).
- `ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations)`: the failing duties, in DUTY ORDER, by steps M0, M-G1 to M-G4 and M1 to M3. It cites the outstanding duties' keys, or the fixed pair for `none_outstanding`.
- `dora_rts_review_report_format_input_problems(Profile, Problems)`: the typed input check against input_contract; `[]` if well-formed. No citation (structural).

**Facade**

- `decide_dora_rts_review_report_format(Profile, dora_rts_review_report_format_verdict(Result, Citations))`: the facade verdict. Result and Citations are exactly those of the complete query. Citations as for the complete query.
- `dora_rts_review_report_format_status(Profile, Status)`: projects the complete-query Result to a STATUS atom (section 2.3). One head-folded clause per result form. Citations as for the complete query.
- `dora_rts_review_report_format_checklist(Profile, Checklist)`: the justification query (#7). It is a list of `item(Duty, ItemStatus, cite(CitationKey))`, one per duty that is not excluded, in DUTY ORDER, with the duty's first citation key. It is built with `formalize_lib:eval_requirements/4` over `requirement/4`.
  - `requirement(Duty, Profile, Status, Citation)` takes RequirementId FIRST. It has three disjoint clauses: met when the key is true; `unmet(missing_from_report(Key))` when it is false; `unknown([Key])` when the key is absent or unsure, or a trigger of the duty is open. It uses `check_tri/4` for the tri-state read.
  - If the gate is true, the request is false, or there are input problems, the checklist is `[]`. Art 27 does not bind, or the profile is refused.
- `dora_rts_review_report_format_assessment(Profile, Assessment)`: the eligibility query (#2). It is `assessment(review_report, Decision, Checklist)` via `formalize_lib:assess/6` with `labels(complete, missing_information, incomplete)` and the closure `requirement`, over the duties that are not excluded. It is a coarse kit view; the three queries govern where they differ (order of asking). It cites per item.
- `dora_rts_review_report_format_compliance_check(Profile, submit_review_report, Answer)`: the compliance check (#13). It asks whether submitting the report as profiled is allowed under Art 27, and maps the complete-query result as follows:
  - complete gives `permitted`;
  - incomplete gives `not_permitted`;
  - `simplified_framework_entity` or `framework_review_report_not_requested` gives `not_applicable`;
  - indeterminate gives `missing_information`;
  - needs_legal_review gives `referred_to_lawyer`;
  - input_problems gives `malformed_profile`.
  - Any other Action gives `not_applicable` (one clause, guarded by `dif/2`).
  - Its legal basis is RTS Art 27(1) and (2).
- `dora_rts_review_report_format_what_if(Profile, Key, Value, Status)`: counterfactual status. It replaces Key with Value, then calls `kit/query_combinators:what_if/5` with the closure `dora_rts_review_report_format_status`. Citations as for the status predicate.

**Fixtures** (in `fixtures.clausal`)

- `dora_rts_review_report_format_fixture(Name, Profile)` and `dora_rts_review_report_format_fixture_expected(Name, Query, Result, Citations)`. Each named fixture is listed below with its expected answers.

1. `fixture_complete_non_microenterprise`: gate false, request true, the five triggers false (microenterprise false), all 29 duty keys true.
   - required: 25 duties (the 24 always-duties plus (l)(i)).
   - complete: `complete`.
   - outstanding: `none_outstanding`, with the fixed pair.
2. `fixture_article_16_1_entity`: gate true, request absent. All queries give `simplified_framework_entity` and `[cite(eu_reg_2022_2554_art_16_1)]`.
3. `fixture_not_requested`: gate false, request false. All queries give `framework_review_report_not_requested` and `[]`.
4. `fixture_empty_profile`: `[]`. All queries give `indeterminate([financial_entity_is_article_16_1_entity])`.
5. `fixture_gate_only`: gate false. All queries give `indeterminate([authority_requested_framework_review_report])`.
   - required: `indeterminate([financial_entity_is_microenterprise])`.
   - complete: `indeterminate([review_report_in_searchable_electronic_format])`, because the triggers are behind it.
   - outstanding: `indeterminate([financial_entity_is_microenterprise])`, because it changes the list alone through (l)(i).
7. `fixture_format_false_rest_absent`: gate false, request true, `review_report_in_searchable_electronic_format` false. complete gives `incomplete` with the fixed pair (S1 before any absent key).
8. `fixture_unsure_entity_identification`: as fixture 1, but key 9 is unsure. complete and outstanding give `needs_legal_review(open_textured(review_report_identifies_entity_and_group_structure, cite(eu_reg_2024_1774_art_27_2_a_i)), [inputs_relied_on(AllPresentPairs)])`.
9. `fixture_microenterprise_all_triggers`: microenterprise true, the four other triggers true, all duty keys true except `review_report_uses_internal_audit_results`, which is absent.
   - required: 28 duties, without (l)(i), with the citations adding `27_2_h_vi` and `27_2_k_iii`.
   - complete: `complete`.
10. `fixture_two_outstanding`: as fixture 1, but keys 13 and 36 are false.
    - outstanding: `outstanding([report_states_approval_date, report_uses_external_sources])`, citing `27_2_b` and `27_2_l_iv`.
    - complete: `incomplete`.
11. `fixture_supervisory_references_missing`: as fixture 1, but the supervisory trigger is true and key 15 is false. outstanding gives `outstanding([report_references_initiating_instructions_or_conclusions])`, citing `27_2_c` and `27_2`.
12. `fixture_duplicate_and_unknown`: `[attribute(financial_entity_is_microenterprise, unsure), attribute(foo, 1), attribute(financial_entity_is_microenterprise, true)]`. The input check gives `[duplicate_key(financial_entity_is_microenterprise), unknown_key(foo)]`. Every query gives `input_problems(...)` with `[]`.
13. `fixture_not_attribute_list`: `foo`. The input check gives `[wrong_type(profile)]`.

## 7. Planned reuse (manifest `uses:`)

**`formalize_lib`**

- Profile reads: `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`.
- Judgement reads and the requirement engine: `check_tri/4`, `eval_requirements/4`, `assess/6`.
- Defeasibility: `not_defeated/3`.
- Constructors and arithmetic: `item/3`, `unmet/1`, `unknown/1`, `labels/3`, `assessment/3`, `attribute/2`, `int_min/3`.
- List helpers: `memberd/2`, `not_member/2`.
- Vocabulary atom: `met`.

**Other modules**

- **`kit/query_combinators`:** `what_if/5`, `override_key/4` (in the what-if facade).
- **`validate_props`:** `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1` (the test modes).

**Not used, with reasons**

- `kit/deadline_lib`, `library(datetime)` and `kit/rolling_window`: no date is read (reading 17).
- `currency_vocab`, `vat_category` and `country`: not relevant.

**Local, flagged as kit candidates in NOTES.md:** the BEHIND/first-absent selector and the contract-table input check.

## 8. Tests (seven modes)

1. **Load:** every module loads, and the exports match the manifest.
2. **Unit:** per duty, the applies, excluded and fails routes, with each conditional duty under both trigger values.
3. **Gate and request precedence:** G1 to G4 in all three queries, including the gate true with junk keys present (not a problem).
5. **Referral:** the S3 and M2 pairs equal all present pairs, in root order.
6. **Input check:** duplicates (equal and unequal values), wrong_type for unsure on a fact key, numbers, unbound values, unbound and distinct-variable keys, a partial list, a non-attribute element, a string key.
7. **Counting and properties:** `findall` gives exactly one solution per query and fixture. The properties cover totality, determinism, citation completeness against citation_vocabulary, and the fixed citations being invariant under irrelevant keys.

Every negative test (`fail`) is paired with a positive test over the same case.
