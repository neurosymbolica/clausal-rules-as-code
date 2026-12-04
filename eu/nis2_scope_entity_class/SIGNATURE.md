# SIGNATURE — eu/nis2_scope_entity_class

## Public query surface

**Façade**
- `decide_nis2_scope_entity_class(Profile, nis2_scope_entity_class_verdict(Status, Citations))`
- `nis2_scope_entity_class_status(Profile, Status)`

Status is the CLASS that `entity_class/3` gives.

**Contract queries**
- `size_class/3`
- `scope_decision/3`
- `entity_class/3`
- `nis2_scope_entity_class_input_problems/2`

Every query is TOTAL and DETERMINISTIC: it yields exactly ONE solution for any ground term as Profile. The code uses no cut, `->` or `*->`. Routes are disjoint clauses with constant results folded into the clause head. Internal enumeration is collapsed with `findall`/`setof` and then matched by disjoint clauses, so no answer is ever repeated.

No figure is imported from another domain. Every statutory value is declared once, with `:- constant_value`, inside the slice `nis2_scope_entity_class.clausal`.

## Verdict STATUS atoms (replace the scaffold placeholders `eligible` / `ineligible`)

| Query | Settled atoms |
|---|---|
| `entity_class` and the façade | `essential_entity`, `important_entity`, `out_of_scope` |
| `scope_decision` | `in_scope`, `out_of_scope` |
| `size_class` | `microenterprise`, `small_enterprise`, `medium_sized_enterprise`, `large_enterprise` |

In the eligibility family, eligible maps to essential_entity or important_entity, and ineligible maps to out_of_scope.

**Status compounds** (each stands alone in argument 2; Citations is `[]` for each):
- `indeterminate([Key])`, with exactly ONE key. The bare atom `indeterminate` is never written.
- `needs_legal_review(open_textured(JudgementKey, cite(CitationKey)), [inputs_relied_on(Pairs)])`, with an optional unscored trailing `provenance(Clause, Citations)` element in the context list.
- `input_problems(Problems)`.

**Problem terms**: `wrong_type(Key)`, `duplicate_key(Key)`, `unknown_key(Key)`, `wrong_type(profile)`.

**Result constructors** (exported, never called as queries): `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

## Profile keys (root_exports and input_contract order; attribute list read only with `profile_get/3`)

| # | Key | Kind | Values |
|---|---|---|---|
| 1 | `annex_i_type` | judgement | true / false / unsure |
| 2 | `annex_ii_type` | judgement | true / false / unsure |
| 3 | `services_or_activities_in_union` | crisp | true / false |
| 4 | `staff_headcount` | integer >= 0 | persons employed (final figure) |
| 5 | `annual_turnover_eur` | integer >= 0 | whole euros (final figure) |
| 6 | `annual_balance_sheet_total_eur` | integer >= 0 | whole euros (final figure) |
| 7 | `public_electronic_communications_provider` | crisp | true / false |
| 8 | `trust_service_provider_status` | enumeration | not_a_trust_service_provider / non_qualified_trust_service_provider / qualified_trust_service_provider |
| 9 | `tld_name_registry` | crisp | true / false |
| 10 | `dns_service_provider` | crisp | true / false |
| 11 | `sole_provider_of_an_essential_service_in_a_member_state` | judgement | true / false / unsure |
| 12 | `disruption_could_significantly_impact_public_safety_security_or_health` | judgement | true / false / unsure |
| 13 | `disruption_could_induce_a_significant_systemic_risk` | judgement | true / false / unsure |
| 14 | `critical_by_specific_national_or_regional_importance` | judgement | true / false / unsure |
| 15 | `public_administration_kind` | enumeration | not_public_administration / central_government / regional_with_risk_assessed_services / other_public_administration |
| 16 | `public_administration_in_national_security_defence_or_law_enforcement` | crisp | true / false |
| 17 | `critical_entity_under_directive_2022_2557` | crisp | true / false |
| 18 | `domain_name_registration_service_entity` | crisp | true / false |
| 19 | `exempted_from_dora_scope_by_member_state` | crisp | true / false |
| 20 | `identified_by_member_state_as_essential_entity` | crisp | true / false |
| 21 | `former_operator_of_essential_services_kept_essential_by_member_state` | crisp | true / false |

**Notes on the keys**
- The money keys are whole euros, an integer unit, as fixed by the pinned contract. They are not `_eur_cents`.
- No key is a date. The domain has no time dimension, because no limb reads a date.
- No value is a string or a Python boolean.

**Which keys each query reads**
- `size_class` reads keys 4 to 6.
- `scope_decision` reads all keys except 20 and 21.
- `entity_class` reads all 21.

## Citation-key atoms (canonical lexicon `_lexicon/citations.yaml`; never shortened)

**Article 2**
- `eu_dir_2022_2555_art_2_1`
- `eu_dir_2022_2555_art_2_2`
- `eu_dir_2022_2555_art_2_2_a_i`
- `eu_dir_2022_2555_art_2_2_a_ii`
- `eu_dir_2022_2555_art_2_2_a_iii`
- `eu_dir_2022_2555_art_2_2_b`
- `eu_dir_2022_2555_art_2_2_c`
- `eu_dir_2022_2555_art_2_2_d`
- `eu_dir_2022_2555_art_2_2_e`
- `eu_dir_2022_2555_art_2_2_f_i`
- `eu_dir_2022_2555_art_2_2_f_ii`
- `eu_dir_2022_2555_art_2_3`
- `eu_dir_2022_2555_art_2_4`
- `eu_dir_2022_2555_art_2_7`
- `eu_dir_2022_2555_art_2_9`
- `eu_dir_2022_2555_art_2_10`

**Article 3**
- `eu_dir_2022_2555_art_3_1_a`
- `eu_dir_2022_2555_art_3_1_b`
- `eu_dir_2022_2555_art_3_1_c`
- `eu_dir_2022_2555_art_3_1_d`
- `eu_dir_2022_2555_art_3_1_e`
- `eu_dir_2022_2555_art_3_1_f`
- `eu_dir_2022_2555_art_3_1_g`
- `eu_dir_2022_2555_art_3_2`

The file `citations.clausal` declares exactly these as `citation_vocabulary`. Recommendation 2003/361/EC has NO key, because it is not pinned in this domain.

## Public predicates

**Contract queries**
- `size_class(Profile, Size, Citations)`: size category under Recommendation 2003/361/EC Annex Art 2, by the partial rule over bands of keys 4 to 6. A settled answer cites `[cite(eu_dir_2022_2555_art_2_1)]`. It never refers to a lawyer.
- `scope_decision(Profile, Result, Citations)`: whether NIS 2 applies. The exclusion stage X1 and X2 (Art 2(7), 2(9), 2(10)) runs first, then the scope ladder G1 to G13 (Art 2(1) to 2(4)), under the partial rule.
  - A settled in_scope cites the first ground TRUE IN PROFILE AS GIVEN, or the union over completions.
  - A settled out_of_scope cites the exclusion that is true in the profile as given. Otherwise it cites `[art_2_1, art_2_2, art_2_3, art_2_4]`.
- `entity_class(Profile, Class, Citations)`: the class under Art 3(1) and 3(2). The scope rule applies first. In scope, the class ladder E1 to E9 runs.
  - essential_entity cites the first TRUE E ground, or the union over completions.
  - important_entity cites `[cite(eu_dir_2022_2555_art_3_2)]`.
  - out_of_scope cites as in scope_decision.
  - An unsure Annex type that is referred cites art_2_1 when it changes the scope RESULT. Otherwise it cites art_3_1_a (Annex I) or art_3_1_e (Annex II).
- `nis2_scope_entity_class_input_problems(Profile, Problems)`: THE INPUT CHECK, as a bare ordered list.
  - It lists `duplicate_key` or `wrong_type` per contract key, in contract order, then `unknown_key` by order of first occurrence.
  - A non-attribute list gives `[wrong_type(profile)]`.
  - Absence is never a problem.

**Façade (scaffold names kept)**
- `decide_nis2_scope_entity_class(Profile, Verdict)`: Verdict = `nis2_scope_entity_class_verdict(Class, Citations)`, taken from `entity_class/3` (Art 2 and Art 3).
- `nis2_scope_entity_class_status(Profile, Status)`: the Class alone (Art 2 and Art 3).
- `nis2_scope_entity_class_checklist(Profile, Checklist)`: the justification checklist (query type #7). Each item is `item(GroundId, Status, cite(Key))` for X1, X2, G1 to G13, E1 to E9 and the size category. Status is `met`, `unmet(Reason)` or `unknown(Keys)`. Every item carries its cite, met items included. The checklist is built with `eval_requirements/4` over the injected closure `nis2_scope_entity_class_requirement` (head order: RequirementId, Profile, Status, Citation). It explains the verdict and never decides it.
- `nis2_scope_entity_class_what_if(Profile, Key, Value, Verdict)`: replaces Key with `profile_set/3` (no duplicate created), then calls `decide_nis2_scope_entity_class/2`. Citations are as in decide.

**Fixtures**
- `nis2_scope_entity_class_fixture(Name, Profile)`: named test profiles.
- `nis2_scope_entity_class_fixture_expected(Name, Query, Answer, Citations)`: the expected answer for each fixture.

## Planned reuse (manifest `uses:`)

**formalize_lib**
- `profile_get/3`, `profile_has/2`, `profile_lacks/2`, `profile_set/3`, `profile_keys/2`
- `check_tri/4`, `check_true/4`, `check_eq/5`
- `item/3`, `eval_requirements/4`
- `memberd/2`, `not_member/2`
- vocabulary `met` / `unmet/1` / `unknown/1`

`check_tri` and `eval_requirements` are not re-implemented (lints C15 and R1).

**validate_props** (tests): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`, `bad_citation/1`.

**kit/query_combinators**: `flip_scan/4`, used in the boundary tests only. It locates the headcount and euro ceilings through a `size_at(Key)` closure.

**Not used** (no fit): `currency_vocab` (the currency is fixed as EUR by the key name), `country`, `deadline_lib`, `datetime`, `compliance_lib`, `rolling_window`.

**Local and flagged as a kit candidate** in NOTES: the lazy-completion partial-rule engine (settled, candidate, gated, referral).

## Package layout (unchanged)

`kernel -> citations -> parameters -> nis2_scope_entity_class -> queries -> fixtures -> package facade`

### kernel.clausal (shared floor)

There is only one determination slice, so NO domain predicate is shared between slices. The kernel keeps only:
- the result-constructor shapes (indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1 and the problem terms);
- `nis2_scope_entity_class_profile_value(Profile, Key, Value)`, a thin presence-first reader over `profile_get/3` that queries and the slice both call.

No thresholds live here.

### citations.clausal

The `citation_vocabulary` of the 24 keys listed above. There is no other content.

### parameters.clausal

No statutory values: they are owned by the slice. The file stays as a scaffold with a comment pointing to the slice.

### Slice: nis2_scope_entity_class.clausal

**Value facts it owns** (all `:- constant_value(Name, Integer).`, read with `#Name`):

| Constant | Value | Comparison |
|---|---|---|
| `microenterprise_staff_headcount_limit` | 10 | fewer than: `<` |
| `small_enterprise_staff_headcount_limit` | 50 | `<` |
| `medium_sized_enterprise_staff_headcount_limit` | 250 | `<`; `>=` 250 is large |
| `microenterprise_financial_ceiling_eur` | 2000000 | `=<` |
| `small_enterprise_financial_ceiling_eur` | 10000000 | `=<` |
| `medium_sized_enterprise_turnover_ceiling_eur` | 50000000 | `=<` |
| `medium_sized_enterprise_balance_sheet_ceiling_eur` | 43000000 | `=<` |

**Tables** (facts):
- `stage_ground(Stage, Order, GroundId, CitationKeys)`: exclusion X1 `[art_2_7, art_2_9]` and X2 `[art_2_10]`; scope G1 to G13; class E1 to E9, with the citations of NOTES.
- `ground_test(GroundId, Test)`, where Test is one of:
  - `is_true(Key)`
  - `is_value(Key, Atom)`
  - `is_not_value(Key, Atom)`
  - `annex_type_test`
  - `size_test(at_least_medium | exceeds_medium | medium_sized)`
- `figure_band(Key, BandId, LowExclusive, HighInclusive)`:
  - headcount bands use whole persons: 0..9, 10..49, 50..249, 250 and more;
  - turnover bands are at most 2M, then up to 10M, then up to 50M, then above;
  - balance sheet bands are at most 2M, then up to 10M, then up to 43M, then above.
- `key_domain(Key, Values)`: the values of each key, in root_exports order.
- `scope_referral_citation(JudgementKey, CitationKey)`:
  - annex_i_type and annex_ii_type: art_2_1;
  - sole_provider_of_an_essential_service_in_a_member_state: 2_2_b;
  - disruption_could_significantly_impact_public_safety_security_or_health: 2_2_c;
  - disruption_could_induce_a_significant_systemic_risk: 2_2_d;
  - critical_by_specific_national_or_regional_importance: 2_2_e.
- `class_referral_fallback(annex_i_type, eu_dir_2022_2555_art_3_1_a)` and `class_referral_fallback(annex_ii_type, eu_dir_2022_2555_art_3_1_e)`.

**Rules and requirements:**
1. **Size answer rule s1 to s5.** Five disjoint clauses with the category in the head. Rules s2 and s3 each have two clauses, one per financial disjunct, guarded so a profile that meets both gives one answer. The derived tests at_least_medium, exceeds_medium and medium_sized are defined over the size answer.
2. **Annex test T.** T is true if annex_i_type or annex_ii_type is true. It is false if both are false.
3. **Lazy completion.** `ladder_path(Query, Profile, Bindings0, Bindings, Result, DecidingGround)` reads a present non-unsure value, or else binds the key (or band) on first read, branching over its domain. It stops at the first TRUE ground of a stage.
4. **GATE OF X1.** This is evaluated once on the given profile, before any completion. If `public_administration_kind = not_public_administration` is present, X1 is never TRUE.
5. **Settledness.** `possible_results(Query, Profile, Results)` is a `setof` over paths, so the answer is settled when there is exactly one result.
6. **Citations of a settled answer.**
   - First, the ground TRUE IN PROFILE AS GIVEN: present values only, with a size test holding for every band of the absent figures.
   - Otherwise, the union of the cites of the DecidingGround over paths (for in_scope and essential_entity).
   - The fixed negative citations otherwise.
7. **can_change(Query, Profile, Key).** Two values of Key exist such that, sharing the other bindings, the paths give different Results. For an unsure judgement, the two values are true and false.
8. **Candidates and gating.** `candidate(Query, Profile, Key)` holds for an absent key that can change the result. `behind(K, K2)` holds when some value or band of K2 makes K unable to change. K is `gated` when it is behind a K2 that is not behind K. `named_missing_key` gives the first non-gated candidate in root_exports order, or else the first candidate.
9. **Referral.** The referred judgement is the first unsure judgement in root_exports order that can change the RESULT.
   - Its citation comes from the scope referral table. For entity_class, an Annex key cites art_2_1 if it can change the scope_decision RESULT, else its class fallback.
   - The PAIRS are the present judgement keys in root_exports order: six for an Article 2 citation, the two Annex keys for an Article 3 citation.
10. **Requirement closure.** `nis2_scope_entity_class_requirement(GroundId, Profile, Status, Citation)` has three exclusive clauses per ground (met, unmet, unknown) for the checklist.

**Verdict atoms produced:** the settled atoms and status compounds listed above.

**Shared with other slices:** none.

### queries.clausal

- The input check is applied FIRST, giving `input_problems(Problems)` with `[]` citations.
- Then the partial rule of the slice runs, with disjoint clauses on `settled(R)`, `missing(K)` and `refer(J, C, Pairs)`.
- This file holds `size_class/3`, `scope_decision/3`, `entity_class/3` and `nis2_scope_entity_class_input_problems/2`.
- The input check reads values only to check type, and reads no value of a duplicated key.

### fixtures.clausal

Named fixtures, at least one per ground, exclusion, size band edge and status route:
- **Size edges.** Headcount 9/10, 49/50, 249/250; turnover 2000000/2000001, 10000000/10000001, 50000000/50000001; balance sheet 43000000/43000001.
- **X1 gate.** Kind not_public_administration together with the Art 2(7) key true. Also the kind absent with the Art 2(7) key true and not a trust service provider, which gives a settled out_of_scope citing 2_7 and 2_9.
- **The Q10 default.**
- **Status routes.** Indeterminate naming one gated or ungated key, a referral with pairs, and input problems with duplicate, wrong type and unknown keys in order.

### Package façade

`decide_nis2_scope_entity_class/2`, `nis2_scope_entity_class_status/2`, `nis2_scope_entity_class_checklist/2` and `nis2_scope_entity_class_what_if/4`, which re-export the queries.

## Tests (seven modes)

1. Per-rule unit tests: one per ground X1 to X2, G1 to G13, E1 to E9 and s1 to s5. Each negative test is paired with a positive test on the same case.
2. Boundary tests on every constant, using `flip_scan`.
3. Missing-key tests: exactly one key, the gating order, and a key named before a referral.
4. Referral tests: the citation and PAIRS for each judgement, and the art_2_1 against art_3_1_a/e switch.
5. Input-check tests, including order and precedence.
6. Counting and determinism: `findall` length is 1 for every query on every fixture (`prop_totality`, `prop_determinism`).
7. Citation completeness: every cite is in the vocabulary (`prop_citation_complete`, `bad_citation`). This mode also includes the what-if and checklist justification tests.
