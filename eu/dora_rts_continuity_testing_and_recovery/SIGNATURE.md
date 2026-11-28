# SIGNATURE — eu/dora_rts_continuity_testing_and_recovery

## Public query surface

The order's contract fixes three root queries, the input check and the facade. Every predicate yields EXACTLY ONE solution for every term (totality and determinism, checked on every engine).

The root queries are named by the interface contract. These names are non-negotiable, so they keep the contract spelling (without the `dora_` prefix):

- `rts_continuity_testing_and_recovery_duties_required/3`
- `rts_continuity_testing_and_recovery_duties_complete/3`
- `rts_continuity_testing_and_recovery_duties_outstanding/3`

The input check is `dora_rts_continuity_testing_and_recovery_input_problems/2`.

The facade predicates are:

- `decide_dora_rts_continuity_testing_and_recovery(Profile, dora_rts_continuity_testing_and_recovery_verdict(Status, Citations))`, which delegates to the complete query;
- `dora_rts_continuity_testing_and_recovery_status/2`;
- `dora_rts_continuity_testing_and_recovery_checklist/2` (eligibility shape, cited checklist);
- `dora_rts_continuity_testing_and_recovery_what_if/4`;
- `dora_rts_continuity_testing_and_recovery_compliance_check/3` (query type #13);
- the fixtures.

There are no numeric keys and no date keys. Nothing is imported as a figure and nothing is re-declared, because the domain has no statutory figures (reading (15)).

## Verdict STATUS atoms (replace the scaffold placeholders `required, permitted, not_applicable`)

### Final answers

| Form | Query | Meaning |
|---|---|---|
| `required(Duties)` (compound /1) | required | `Duties` is a non-empty list of duty atoms in DUTY ORDER |
| `simplified_framework_entity` (atom) | all three queries | the gate is true |
| `complete` (atom) | complete | every duty that may apply is performed |
| `incomplete` (atom) | complete | some duty that applies is judged not performed |
| `none_outstanding` (atom) | outstanding | no duty fails |
| `outstanding(Duties)` (compound /1) | outstanding | a non-empty list in DUTY ORDER |

### Status compounds

Every status compound has `Citations = []`.

- `indeterminate([Key])` — exactly one bare key atom. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)])` — optionally followed by one unscored `provenance(Clause, Citations)`.
- `input_problems(Problems)` — `Problems` is a list of `duplicate_key(Key)`, `wrong_type(Key)` and `unknown_key(Key)` terms.

### Checklist decision labels

These are used by `assess/6`, in the shape of query type #2: `labels(complete, indeterminate, incomplete)`. complete is the positive (eligible) label, indeterminate is indeterminate, and incomplete is the negative (ineligible) label.

### Compliance verdicts

These are the outputs of `dora_rts_continuity_testing_and_recovery_compliance_check/3`: `permitted`, `forbidden` and `indeterminate([Key])`.

### Result constructors

These are exported, never called as queries: `required/1`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

The atoms `true` and `false` are never pinned in `verdict_vocabulary` or `root_exports`.

## Profile keys (root_exports order = input_contract order)

`Profile` is `[attribute(Key, Value), ...]`. It is read ONLY through `profile_get/3`, testing presence first and then the value.

There are no numeric keys (so no unit suffix applies) and no `date(...)` keys.

| Order | Key | Type |
|---|---|---|
| 1 | `financial_entity_is_article_16_1_entity` | fact: `true` or `false` (THE GATE) |
| 2 | `financial_entity_is_microenterprise` | fact: `true` or `false` |
| 3 | `dora_entity_type` | entity_type: one of the 29 atoms below |
| 4 | `financial_entity_uses_ict_services_of_ict_third_party_service_providers` | fact: `true` or `false` (THE TRIGGER) |
| 5 | `continuity_testing_takes_into_account_business_impact_analysis_and_ict_risk_assessment` | judgement: `true`, `false` or `unsure` |
| 6 | `continuity_testing_assesses_continuity_of_critical_or_important_functions` | judgement |
| 7 | `continuity_testing_based_on_scenarios_including_severe_but_plausible_scenarios` | judgement |
| 8 | `continuity_testing_contains_testing_of_ict_services_of_ict_third_party_service_providers` | judgement |
| 9 | `continuity_testing_contains_switchover_scenarios` | judgement |
| 10 | `continuity_testing_challenges_assumptions_of_business_continuity_plans` | judgement |
| 11 | `continuity_testing_contains_procedures_to_verify_ability_to_respond` | judgement |
| 12 | `continuity_testing_involves_clearing_members_external_providers_and_interdependent_institutions` | judgement |
| 13 | `continuity_testing_involves_users_utilities_market_infrastructures_and_interdependent_institutions` | judgement |
| 14 | `continuity_test_results_documented` | judgement |
| 15 | `continuity_test_deficiencies_analysed_addressed_and_reported_to_management_body` | judgement |
| 16 | `response_and_recovery_plans_take_into_account_business_impact_analysis` | judgement |
| 17 | `response_and_recovery_plans_specify_activation_and_deactivation_conditions_and_exceptions` | judgement |
| 18 | `response_and_recovery_plans_describe_actions_for_ict_systems_and_services_supporting_critical_or_important_functions` | judgement |
| 19 | `response_and_recovery_plans_designed_to_meet_recovery_objectives` | judgement |
| 20 | `response_and_recovery_plans_documented_available_and_accessible_with_roles_and_responsibilities` | judgement |
| 21 | `response_and_recovery_plans_provide_short_term_and_long_term_recovery_options` | judgement |
| 22 | `response_and_recovery_plans_lay_down_objectives_and_conditions_of_successful_execution` | judgement |
| 23 | `response_and_recovery_plans_identify_relevant_scenarios` | judgement |
| 24 | `response_and_recovery_plans_develop_scenarios_on_current_threat_information_and_lessons_learned` | judgement |
| 25 | `listed_disruption_scenarios_duly_taken_into_account` | judgement |
| 26 | `response_and_recovery_plans_consider_alternative_options_where_primary_recovery_measures_may_not_be_feasible` | judgement |
| 27 | `continuity_measures_for_ict_third_party_service_provider_failures_considered_and_implemented` | judgement |

### Entity type enumeration (29 atoms, closed)

`credit_institution`, `institution_exempted_pursuant_to_directive_2013_36`, `payment_institution`, `exempted_payment_institution`, `account_information_service_provider`, `electronic_money_institution`, `exempted_electronic_money_institution`, `investment_firm`, `crypto_asset_service_provider`, `issuer_of_asset_referenced_tokens`, `central_securities_depository`, `central_counterparty`, `trading_venue`, `trade_repository`, `manager_of_alternative_investment_funds`, `management_company`, `data_reporting_service_provider`, `insurance_undertaking`, `reinsurance_undertaking`, `insurance_intermediary`, `reinsurance_intermediary`, `ancillary_insurance_intermediary`, `institution_for_occupational_retirement_provision`, `credit_rating_agency`, `administrator_of_critical_benchmarks`, `crowdfunding_service_provider`, `securitisation_repository`, `ict_third_party_service_provider`, `none_of_the_listed_types`.

### Types in the typed input_contract

- `judgement` is `one_of [boolean, unsure]`.
- `fact` is `boolean`, meaning the atoms `true` and `false`.
- `entity_type` is the enum above.

The value `unsure` is `wrong_type` for the three facts and for the type key.

## Citation-key atoms (canonical lexicon scheme, `_lexicon/citations.yaml`)

### Emitted in results

- **Gate:** `eu_reg_2022_2554_art_16_1`.
- **Article 25 paragraphs:** `eu_reg_2024_1774_art_25_1`, `eu_reg_2024_1774_art_25_2`, `eu_reg_2024_1774_art_25_3`, `eu_reg_2024_1774_art_25_4`, `eu_reg_2024_1774_art_25_5`.
- **Article 25 points:**
  - Art 25(2): `eu_reg_2024_1774_art_25_2_a`, `eu_reg_2024_1774_art_25_2_b`, `eu_reg_2024_1774_art_25_2_c`, `eu_reg_2024_1774_art_25_2_d`, `eu_reg_2024_1774_art_25_2_e`.
  - Art 25(3): `eu_reg_2024_1774_art_25_3_a`, `eu_reg_2024_1774_art_25_3_b`, `eu_reg_2024_1774_art_25_3_c`.
  - Art 25(4): `eu_reg_2024_1774_art_25_4_a`, `eu_reg_2024_1774_art_25_4_b`, `eu_reg_2024_1774_art_25_4_c`, `eu_reg_2024_1774_art_25_4_d`, `eu_reg_2024_1774_art_25_4_e`.
- **Article 26 paragraphs:** `eu_reg_2024_1774_art_26_1`, `eu_reg_2024_1774_art_26_2`, `eu_reg_2024_1774_art_26_3`, `eu_reg_2024_1774_art_26_4`.
- **Article 26 points:**
  - Art 26(1): `eu_reg_2024_1774_art_26_1_a`, `eu_reg_2024_1774_art_26_1_b`, `eu_reg_2024_1774_art_26_1_c`, `eu_reg_2024_1774_art_26_1_d`, `eu_reg_2024_1774_art_26_1_e`, `eu_reg_2024_1774_art_26_1_f`.
  - Art 26(2): `eu_reg_2024_1774_art_26_2_a`, `eu_reg_2024_1774_art_26_2_b`, `eu_reg_2024_1774_art_26_2_c`, `eu_reg_2024_1774_art_26_2_d`, `eu_reg_2024_1774_art_26_2_e`, `eu_reg_2024_1774_art_26_2_f`, `eu_reg_2024_1774_art_26_2_g`, `eu_reg_2024_1774_art_26_2_h`, `eu_reg_2024_1774_art_26_2_i`.

### Registered for provenance only (never in a RESULT or CITATIONS)

- `eu_reg_2024_1774_art_28_1` — read only for whom it names.

No shortened citation atom is ever invented. `citations.clausal` holds each key with its pinned unit identifier (for example `32024R1774#point_025.002_a`) and its verbatim excerpt.

## Public predicates

- `rts_continuity_testing_and_recovery_duties_required(Profile, Result, Citations)`: steps R0 → R-G1 → R-G2 → R1 → R2.
  - It reads only the gate and the three keys that carry conditions.
  - The final answer is `required(Duties)`, citing the paragraph of each duty. The other outcomes are `simplified_framework_entity` and the status compounds.
  - Citation: RTS Art 25(1) to (5), Art 26(1) to (4); DORA Art 16(1).
- `rts_continuity_testing_and_recovery_duties_complete(Profile, Result, Citations)`: steps S0 → S-G1 → S-G2 → S1 → S2 → S3 → S4.
  - Outcomes: `complete` or `incomplete` with THE FIXED CITATIONS, `simplified_framework_entity`, `indeterminate([Key])` or `needs_legal_review`.
  - Citation: RTS Arts 25 and 26; DORA Art 16(1).
- `rts_continuity_testing_and_recovery_duties_outstanding(Profile, Result, Citations)`: steps M0 → M-G1 → M-G2 → M1 → M2 → M3.
  - Final answers: `none_outstanding` with THE FIXED CITATIONS, or `outstanding(Duties)` citing every citation key of each listed duty.
  - Citation: RTS Arts 25 and 26; DORA Art 16(1).
- `dora_rts_continuity_testing_and_recovery_input_problems(Profile, Problems)`: THE INPUT CHECK.
  - The problems are `duplicate_key` / `wrong_type` per contract key in contract order, then `unknown_key` in order of first occurrence.
  - A profile that is not an attribute list gives `[wrong_type(profile)]`.
  - Keys are compared by `==`. The check never fails and never raises.
  - Citation: input contract (no legal citation).
- `decide_dora_rts_continuity_testing_and_recovery(Profile, dora_rts_continuity_testing_and_recovery_verdict(Status, Citations))`: Status and Citations are exactly the Result and Citations of `rts_continuity_testing_and_recovery_duties_complete/3`.
  - Citation: RTS Arts 25 and 26; DORA Art 16(1).
- `dora_rts_continuity_testing_and_recovery_status(Profile, Status)`: the Result of `rts_continuity_testing_and_recovery_duties_complete/3` alone, without citations.
  - It is the Decide closure for what_if.
  - Citation: as the complete query.
- `dora_rts_continuity_testing_and_recovery_checklist(Profile, Assessment)`: query types #2 and #7.
  - **Gate false, no input problems:** the result is `assess(Profile, Duties, Profile, dora_rts_continuity_testing_and_recovery_requirement, labels(complete, indeterminate, incomplete), Assessment)`.
    - `Duties` is every duty whose condition does not fail, in duty order.
    - Each item is `item(Duty, Status, cite(FirstCitationKey))`.
    - The requirement predicate has exactly three exclusive clauses:
      - met: the duty key is true;
      - unmet: the duty applies and its key is false;
      - unknown: otherwise, giving `unknown([Key])`, where `Key` is the absent condition key when the condition is open, else the duty key.
  - **Gate true:** `assessment(Profile, simplified_framework_entity, [item(simplified_framework_gate, met, cite(eu_reg_2022_2554_art_16_1))])`.
  - **Gate absent:** `assessment(Profile, indeterminate, [item(simplified_framework_gate, unknown([financial_entity_is_article_16_1_entity]), cite(eu_reg_2022_2554_art_16_1))])`.
  - **Input problems:** `assessment(Profile, input_problems(Problems), [])`.
  - Every item, met included, carries `cite(...)`.
- `dora_rts_continuity_testing_and_recovery_what_if(Profile, Key, Value, Result)`: the complete-query Result with `attribute(Key, Value)` overriding the profile.
  - It is computed as `what_if(Profile, Key, Value, dora_rts_continuity_testing_and_recovery_status, Result)` from kit.query_combinators.
  - The override goes through the input check, so an ill-typed value yields `input_problems`.
  - Citation: as the complete query.
- `dora_rts_continuity_testing_and_recovery_compliance_check(Profile, Action, Verdict)`: query type #13. `Action` is `omit_duty(Duty)` or `perform_duty(Duty)`, for one of the 23 duty atoms.
  - Norms are declared as `nm(Duty, obligatory)`, using kit compliance_lib with deny-overrides.
  - The verdicts are:
    - `perform_duty(_)` is always `permitted`;
    - `omit_duty(Duty)` is `forbidden` when the duty applies and the gate is false;
    - it is `permitted` when the gate is true or the condition fails;
    - it is `indeterminate([Key])` when the gate or the condition key is absent.
  - It yields one solution. Citation: the duty's own citation keys.
- **Fixtures:** `dora_rts_continuity_testing_and_recovery_fixture(Name, Profile)` together with `dora_rts_continuity_testing_and_recovery_fixture_expected(Name, Query, Result, Citations)`. See the fixtures section.

## Planned reuse (manifest `uses:`)

- **formalize_lib:**
  - `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3` (the only profile access);
  - `check_tri/4` (the tri-valued status of each duty key in the checklist requirement);
  - `assess/6`, `item/3`, `unknown/1`, `unmet/1`, `labels/3`, `assessment/3`, `attribute/2` (checklist);
  - `not_defeated/3` (defeasible duties: a duty holds unless the gate defeater or a failing condition defeats it);
  - `memberd/2`, `not_member/2` (deterministic membership).
  - Vocabulary atoms used: `met`, `applicable`, `inapplicable`.
- **kit.query_combinators:** `what_if/5`.
- **kit.compliance_lib:** `nm/2`, `compliance_check/7` (the #13 compliance verdict; modality obligatory; a duty that does not apply contributes no norm).
- **validate_props** (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`, `bad_citation/1`.
- **Not used:**
  - currency_vocab, vat_category, country — no money, VAT or territory;
  - deadline_lib, date_time, rolling_window — no dates or periods (readings (15) and (16));
- **Family backbone `_common`:** none yet exists for the duty-table pattern. The local engine is flagged in NOTES.md as a candidate.

## Layer plan (file names and module names unchanged)

- **`kernel.clausal`** — unchanged shared floor. This package has ONE determination slice, so no predicate is shared between slices and nothing domain-specific moves into the kernel.
- **`citations.clausal`** — the citation keys above, as `citation(Key, PinnedUnit, Excerpt)` rows, plus `citation_vocabulary`.
- **`parameters.clausal`** — no statutory figure exists. The file keeps its module and documents that Arts 25 and 26 set no number, day, date or frequency. No `constant_value/2` is declared.
- **`dora_rts_continuity_testing_and_recovery.clausal`** — the slice; see below.
- **`queries.clausal`** — re-exports the three root queries and the input check under their contract names. It also defines the checklist, what_if and compliance-check wrappers.
- **`fixtures.clausal`** — the named fixture profiles and their expected results.
- **Package facade** — `decide_dora_rts_continuity_testing_and_recovery/2`, `dora_rts_continuity_testing_and_recovery_status/2`, `dora_rts_continuity_testing_and_recovery_checklist/2`, `dora_rts_continuity_testing_and_recovery_what_if/4`, `dora_rts_continuity_testing_and_recovery_compliance_check/3`, the fixtures, and root_exports in the 27-key order.

## Slice: dora_rts_continuity_testing_and_recovery.clausal

### Statutory VALUE facts owned by this slice

There are no numeric thresholds or periods (reading (15)). The slice owns the following tables as facts.

**`duty(Position, DutyAtom, ProfileKey, CitationKeys, Condition)`** — 23 rows in DUTY ORDER.

- `Condition` takes one of these forms:
  - `always`;
  - `condition(financial_entity_is_microenterprise, false)`;
  - `condition(financial_entity_uses_ict_services_of_ict_third_party_service_providers, true)`;
  - `condition(dora_entity_type, central_counterparty)`;
  - `condition(dora_entity_type, central_securities_depository)`.
- The rows are:
  1. `testing_informed_by_business_impact_analysis_and_ict_risk_assessment` — `[eu_reg_2024_1774_art_25_1]` — always.
  2. `assessment_of_continuity_of_critical_or_important_functions` — `[eu_reg_2024_1774_art_25_2]` — always.
  3. `testing_on_disruption_scenarios` — `[eu_reg_2024_1774_art_25_2_a, eu_reg_2024_1774_art_25_2]` — always.
  4. `testing_of_ict_third_party_services` — `[eu_reg_2024_1774_art_25_2_b, eu_reg_2024_1774_art_25_2]` — trigger true.
  5. `testing_of_switchover_scenarios` — `[eu_reg_2024_1774_art_25_2_c, eu_reg_2024_1774_art_25_2]` — microenterprise false.
  6. `testing_challenges_plan_assumptions` — `[eu_reg_2024_1774_art_25_2_d]` — always.
  7. `testing_verifies_ability_to_respond` — `[eu_reg_2024_1774_art_25_2_e]` — always.
  8. `involvement_of_central_counterparty_parties_in_testing` — `[eu_reg_2024_1774_art_25_3, eu_reg_2024_1774_art_25_3_a, eu_reg_2024_1774_art_25_3_b, eu_reg_2024_1774_art_25_3_c]` — type `central_counterparty`.
  9. `involvement_of_central_securities_depository_parties_in_testing` — `[eu_reg_2024_1774_art_25_4, eu_reg_2024_1774_art_25_4_a, ..., eu_reg_2024_1774_art_25_4_e]` — type `central_securities_depository`.
  10. `documentation_of_test_results` — `[eu_reg_2024_1774_art_25_5]` — always.
  11. `handling_of_test_deficiencies` — `[eu_reg_2024_1774_art_25_5]` — always.
  12. `response_and_recovery_plans_informed_by_business_impact_analysis` — `[eu_reg_2024_1774_art_26_1]` — always.
  13. `activation_and_deactivation_conditions` — `[eu_reg_2024_1774_art_26_1_a]` — always.
  14. `actions_for_critical_or_important_ict_systems_and_services` — `[eu_reg_2024_1774_art_26_1_b]` — always.
  15. `design_to_meet_recovery_objectives` — `[eu_reg_2024_1774_art_26_1_c]` — always.
  16. `documentation_and_availability_of_plans` — `[eu_reg_2024_1774_art_26_1_d, eu_reg_2024_1774_art_26_1]` — always.
  17. `short_and_long_term_recovery_options` — `[eu_reg_2024_1774_art_26_1_e]` — always.
  18. `plan_objectives_and_success_conditions` — `[eu_reg_2024_1774_art_26_1_f]` — always.
  19. `identification_of_relevant_scenarios` — `[eu_reg_2024_1774_art_26_2]` — always.
  20. `scenarios_based_on_threats_and_lessons_learned` — `[eu_reg_2024_1774_art_26_2]` — always.
  21. `listed_disruption_scenarios` — `[eu_reg_2024_1774_art_26_2, eu_reg_2024_1774_art_26_2_a, ..., eu_reg_2024_1774_art_26_2_i]` — always.
  22. `alternative_recovery_options` — `[eu_reg_2024_1774_art_26_3]` — always.
  23. `continuity_measures_for_ict_third_party_service_provider_failures` — `[eu_reg_2024_1774_art_26_4]` — trigger true.
- Each profile key is the judgement key with the same position (5 to 27) in the profile key table.

**Other facts:**

- `duty_paragraph(DutyAtom, ParagraphKey)` — the paragraph key derived from the first citation of the duty.
- `fixed_citations([cite(eu_reg_2024_1774_art_25_1), cite(eu_reg_2024_1774_art_25_2), cite(eu_reg_2024_1774_art_25_3), cite(eu_reg_2024_1774_art_25_4), cite(eu_reg_2024_1774_art_25_5), cite(eu_reg_2024_1774_art_26_1), cite(eu_reg_2024_1774_art_26_2), cite(eu_reg_2024_1774_art_26_3), cite(eu_reg_2024_1774_art_26_4)])`.
- `contract_key(Position, Key, Type)` — 27 rows. `Type` is one of `fact`, `entity_type` or `judgement`.
- `entity_type_atom/1` — 29 rows.
- `referral(JudgementKey, cite(FirstCitationKey))` — 23 rows. The inputs of every referral row are all 27 keys.

### Rules

**Condition state** — `condition_state(Profile, Condition, State)`, where `State` is `holds`, `fails` or `open`. It has exactly one clause per state per condition form, plus `condition_state(_, always, holds)`.

**Duty state** — the duty applies, is open, or fails, as in THE LIMBS. Implemented as defeasible rules:

- `duty_applies(Profile, Duty)` holds when the condition holds and the duty is `not_defeated(Duty, Profile, duty_defeater)`.
- `duty_defeater/2` has two guarded `once/1` clauses:
  - `once(profile_get(Profile, financial_entity_is_article_16_1_entity, true))`;
  - the condition-fails clause.
- No cut is used.

**Gate** — `gate_state(Profile, State)`, where `State` is `true`, `false` or `absent`.

**Input check** — one pass over the profile:

- Non-list, partial list or non-attribute element: `[wrong_type(profile)]`.
- Otherwise, per contract key in contract order: count its occurrences with `==`. More than one gives `duplicate_key(Key)`. Exactly one, with a value outside its type, gives `wrong_type(Key)`. An unbound value is wrong_type.
- Then `unknown_key(Key)` for each non-contract key, in order of first occurrence, de-duplicated by `==`. Variables stay as the same variable.
- The check is variable-safe: it uses `==` and `\==` only, never unification against keys or values.

**R (required)**

- R0: input problems.
- R-G1: gate true.
- R-G2: gate absent.
- R1: the first absent of `financial_entity_is_microenterprise`, `dora_entity_type`, trigger, in that order.
- R2: `findall` over the duties that apply, in duty order. Citations are the order-preserving distinct paragraph keys.

**S (complete)**

- S0, S-G1 and S-G2: as for R.
- S1: some duty applies with key false → `incomplete`.
- S2: no open duty has a key that is not true → `complete`.
- S3: candidates are computed by the reduced (a)/(b) tests in NOTES.md ('Derived simplifications').
  - Name the first candidate in root_exports order that decides alone; else name the first candidate.
- S4: the first unsure judgement key of an open duty that passes test (a).
  - The result is `needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])`.
  - `Pairs` is every present `Key-Value` in root_exports order, values exactly as given.

**M (outstanding)**

- M0, M-G1 and M-G2: as for R.
- M1: the first absent key in root_exports order that is either the key of an open duty, or a condition key of an open duty whose key is not true.
- M2: the first unsure key of an open duty → `needs_legal_review`.
- M3: `findall` of the failing duties in duty order. An empty list gives `none_outstanding` with THE FIXED CITATIONS. Otherwise the result is `outstanding(Duties)`, citing the distinct citation keys of those duties, wrapped as `cite/1`.

**Exclusivity.** Each step's guard negates the guards of the earlier steps (written as `\+` over a deterministic test, no if-then-else). Every query therefore has exactly one applicable clause per profile, and each list is built once.

**Helper.** `distinct_in_order(List, Distinct)` is local: order-preserving, de-duplicated by `==`.

### Verdict atoms of this slice

`required/1`, `simplified_framework_entity`, `complete`, `incomplete`, `none_outstanding`, `outstanding/1`, `indeterminate/1`, `needs_legal_review/2` (with `open_textured/2` and `inputs_relied_on/1`), `input_problems/1` (with `duplicate_key/1`, `wrong_type/1` and `unknown_key/1`).

### Shared predicates (to kernel.clausal)

None. This is the only slice, so nothing is shared.

## Fixtures (fixtures.clausal) and tests — seven test modes

### Fixtures (name → expected outcome)

- `credit_institution_all_performed`: gate false, not a microenterprise, credit_institution, uses providers, all 20 applying duty keys true.
  - complete query: `complete` with THE FIXED CITATIONS.
  - required query: 20 duties (the 18 duties that apply always, plus duties 4 and 23; duty 5 is among the 18).
- `article_16_1_entity`: gate true → `simplified_framework_entity` with `[cite(eu_reg_2022_2554_art_16_1)]` in all three queries.
- `gate_absent`: → `indeterminate([financial_entity_is_article_16_1_entity])`.
- `central_counterparty_parties_not_involved`: key 12 false.
  - complete query: `incomplete`.
  - outstanding query: `outstanding([involvement_of_central_counterparty_parties_in_testing])`, citing `eu_reg_2024_1774_art_25_3` and `eu_reg_2024_1774_art_25_3_a` to `_c`.
- `microenterprise_without_providers`: microenterprise true, trigger false.
  - required query: the 17 duties that apply always, other than duty 5.
  - Citations exclude `eu_reg_2024_1774_art_25_3`, `_25_4` and `_26_4`.
- `trigger_absent_duty_23_false`: complete query → `indeterminate([financial_entity_uses_ict_services_of_ict_third_party_service_providers])` (trigger decides alone).
- `applying_key_absent_type_absent`: the complete query names the absent applying duty key before `dora_entity_type`.
- `alternative_options_unsure`: key 26 unsure, all else settled → `needs_legal_review(open_textured(response_and_recovery_plans_consider_alternative_options_where_primary_recovery_measures_may_not_be_feasible, cite(eu_reg_2024_1774_art_26_3)), [inputs_relied_on(Pairs)])`.
- `ill_formed`:
  - a duplicate gate, unsure given for the microenterprise key, and an unknown key `foo` → `input_problems([duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(financial_entity_is_microenterprise), unknown_key(foo)])`;
  - `not_a_list` → `input_problems([wrong_type(profile)])`.

### Seven test modes

1. **Load and unit** — per-rule tests: condition_state, duty_applies, each step of each query.
2. **Fixtures (golden)** — the expected results above.
3. **Counting and determinism** — `findall` gives length 1 for every query on every fixture, on the empty list and on ill-formed terms.
4. **Input check** — duplicates, `==` identity of variable keys, `7` versus `7.0`, floats, unbound values, partial lists.
5. **Citations** — every emitted key is in citation_vocabulary (`bad_citation/1`), and the fixed nine are stable across entities.
6. **What-if and compliance** — flipping a false key to true moves the result from `incomplete` to `complete`. `omit_duty` of a duty that applies is `forbidden`.
7. **Properties** — totality, determinism, missing-key coverage and citation completeness via validate_props over generated profiles. Every negative (fail) test is paired with a positive test over the same case.
