# SIGNATURE — eu/procurement/espd_articles_59_60

Public query surface. The order's contracted queries are `espd_item_status/5`, `espd_verdict/4`, `espd_checklist/2`, `supporting_documents_position/5`, `means_of_proof_status/6`, `requested_means_permission/5` and the input check `espd_articles_59_60_input_problems/2`. The scaffold facade keeps its names and projects the ESPD verdict: `decide_espd_articles_59_60(PROFILE, espd_articles_59_60_verdict(STATUS, CITATIONS))` and `espd_articles_59_60_status(PROFILE, STATUS)`. PROFILE is an attribute list `[attribute(KEY, VALUE), ...]` read with `profile_get/3`. TOTALITY and DETERMINISM: every query yields exactly one solution for every input (unbound, malformed and ill-typed included); no figure is imported, because this order has no thresholds, periods or money.

## 1 Verdict STATUS atoms (replace `required, permitted, not_applicable`)

- Facade / ESPD verdict STATUS: `espd_complete`, `espd_incomplete`; non-final: `indeterminate([KEY])`, `input_problems(PROBLEMS)`. Table: `espd_articles_59_60_status_values([espd_complete, espd_incomplete])`.
- Item RESULT: `contained`, `not_contained`, `not_applicable`.
- Supporting documents RESULT (obligation surfacing): `shall_be_required`, `may_be_requested`, `shall_not_be_required`.
- Means of proof RESULT: `shall_be_accepted_as_sufficient`, `acceptable_proof`, `listed_means`, `not_a_means_under_article_60`, `no_rule_in_article_60`.
- Permission RESULT: `may_require`, `shall_not_require`, `no_rule_in_article_60`.
- Non-final compounds (only these): `indeterminate/1`, `needs_legal_review/2` with REASON `open_textured/2` and CONTEXT `[inputs_relied_on(PAIRS)]`, `input_problems/1`; problem terms `duplicate_key/1`, `wrong_type/1`, `unknown_key/1`; rows `row/4`; citations `cite/1`. The bare atom `indeterminate` is never written.
- DECIDING: an ITEM atom or `no_item`.
- BASIS atoms: `item_contained`, `item_not_contained`, `article_65_rules_not_set`, `no_reliance_on_other_entities`, `documents_not_obtainable_from_free_national_database`, `espd_not_reused`, `obtainable_from_free_national_database`, `already_possessed_by_awarding_authority`, `may_ask_where_necessary`, `framework_call_off_exception`, `pre_award_duty_for_successful_tenderer`, `sufficient_under_article_60_2`, `declaration_replaces_documents`, `listed_in_annex_xii_part_i`, `listed_in_annex_xii_part_ii`, `other_document_accepted`, `not_issued_in_country_of_origin_or_establishment`, `register_extract_issued_instead`, `country_documents_cover_the_case`, `declaration_on_oath_available`, `declaration_not_made_before_competent_body`, `no_valid_reason_for_other_document`, `document_not_considered_appropriate`, `purpose_not_covered_by_article_60`, `means_under_article_62`, `means_not_listed_for_purpose`, `means_referred_to_in_article_60`, `means_outside_articles_60_and_62`.

## 2 Profile keys (26, in root_exports / input_contract order; no numbers, no dates)

Crisp (`true` | `false`): `espd_is_updated_self_declaration`, `espd_declares_no_article_57_situation`, `espd_declares_selection_criteria_met`, `article_65_rules_set`, `espd_declares_article_65_rules_met`, `relies_on_capacities_of_other_entities`, `espd_contains_relied_on_entity_information`, `espd_provides_information_required_by_authority`, `espd_identifies_issuing_authority_or_third_party`, `espd_contains_availability_statement`, `documents_obtainable_from_free_national_database`, `espd_contains_database_access_information`, `espd_reused_from_previous_procedure`, `reused_espd_information_confirmed_correct`, `espd_uses_standard_form`, `espd_in_electronic_form`, `awarding_authority_already_possesses_documents`, `operator_is_the_successful_tenderer`, `call_off_under_framework_article_33_3_or_33_4_a`, `issued_in_country_of_origin_or_establishment`, `register_extract_issued`, `country_documents_cover_case`, `oath_provided_for_in_country`, `declaration_made_before_competent_body`.

Judgement (`true` | `false` | `unsure`): `valid_reason_unable_to_provide_references`, `authority_considers_document_appropriate`.

Argument atoms: ITEM (12, below); STAGE `during_procedure`, `before_award`; PURPOSE `no_article_57_1_ground`, `no_article_57_2_or_57_4_b_ground`, `no_other_article_57_4_ground`, `suitability_to_pursue_professional_activity`, `economic_and_financial_standing`, `technical_and_professional_ability`; MEANS `extract_from_relevant_register`, `equivalent_document_from_competent_authority`, `certificate_from_competent_authority`, `declaration_on_oath`, `solemn_declaration`, `annex_xii_part_i_reference`, `other_document_considered_appropriate`, `annex_xii_part_ii_means`, `article_62_certificate`, `other_means`.

## 3 Citation keys (canonical lexicon scheme; replace `eu_todo_primary_source`)

`eu_dir_2014_24_art_59_1` (Art 59(1) first subparagraph), `eu_dir_2014_24_art_59_1_a`, `eu_dir_2014_24_art_59_1_b`, `eu_dir_2014_24_art_59_1_c`, `eu_dir_2014_24_art_59_1_subparas_2_to_5`, `eu_dir_2014_24_art_59_2`, `eu_dir_2014_24_art_59_4`, `eu_dir_2014_24_art_59_5`, `eu_dir_2014_24_art_60_1`, `eu_dir_2014_24_art_60_2` (first subparagraph), `eu_dir_2014_24_art_60_2_a`, `eu_dir_2014_24_art_60_2_b`, `eu_dir_2014_24_art_60_2_subparas_2_and_3`, `eu_dir_2014_24_art_60_3`, `eu_dir_2014_24_art_60_4`, `eu_dir_2014_24_annex_12_part_1`, `eu_dir_2014_24_annex_12_part_2`. Each gets a `citation/2` record (label down to subparagraph, ref the EUR-Lex consolidated text 02014L0024-20260101, verbatim from the pinned unit text once `citations-sources.yaml` marks it verified) and `implements(Key) :- citation(Key, _).` exported from citations.clausal. Never shortened.

## 4 Public predicates

- `espd_articles_59_60_input_problems(Profile, Problems)`: the typed input check (kernel; already written) — INTERFACE THE INPUT CHECK.
- `espd_item_status(Profile, Item, Result, Basis, Citations)`: whether the ESPD contains one item, steps I0–I5 — Art 59(1), 59(1)(a)–(c), 59(2).
- `espd_verdict(Profile, Verdict, Deciding, Citations)`: ESPD complete / incomplete / indeterminate, steps E0–E2 with THE VERDICT RULE — Art 59(1), 59(2). (query type #3)
- `espd_checklist(Profile, Rows)`: `input_problems(PROBLEMS)` alone, or twelve `row(Item, Result, Basis, Citations)` in ITEM ORDER — Art 59(1), 59(2).
- `means_of_proof_status(Profile, Purpose, Means, Result, Basis, Citations)`: steps M0–M8 over THE MEANS TABLE — Art 60(1)–(4), Annex XII Parts I and II.
- `requested_means_permission(Purpose, Means, Result, Basis, Citations)`: steps N0–N5 — Art 60(1).
- `decide_espd_articles_59_60(Profile, espd_articles_59_60_verdict(Status, Citations))`: facade; Status and Citations are the Verdict and Citations of `espd_verdict/4` — Art 59(1), 59(2).
- `espd_articles_59_60_status(Profile, Status)`: facade projection of Status.
- `espd_articles_59_60_checklist(Profile, Rows)`: facade; exactly `espd_checklist/2`.
- `espd_articles_59_60_decision_resolvable(Profile)`: true when the facade verdict is final (`espd_complete` or `espd_incomplete`).
- `espd_articles_59_60_status_values(Values)`: `[espd_complete, espd_incomplete]`.
- `espd_articles_59_60_profile_keys(Keys)` (queries.clausal): the 26 keys in contract order.
- `espd_articles_59_60_what_if(Profile, Key, Value, Result)` (queries.clausal): Result is the facade verdict of Profile with Key overridden to Value, via `what_if/5` with the closure `decide_espd_articles_59_60`.
- Fixtures: `espd_articles_59_60_subject(Subject)`, `espd_articles_59_60_profile_for(Subject, Profile)`, `espd_articles_59_60_assess(Subject, Result)`.
- `citation(Key, Record)` (citations.clausal), `root_export(Atom)` (package init, generated).

The six contracted query predicates are added to the slice's export list and to manifest `public_interface` so the generated `__init__.clausal` re-exports them.

## 5 Planned reuse (manifest `uses:`)

- `formalize_lib`: `profile_get/3` (every key read: presence first, then value), `profile_lacks/2` (absence branch of the same key), `memberd/2` (atom membership for argument checks without choice points).
- `library(reif)`: `memberd_t/3` (kernel input check, already present; argument-type guards in the slice).
- `kit/query_combinators`: `what_if/5` (facade what-if).
- `validate_props`: `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3` (tests/test_properties).
- Not used: deadline, planner, optimization, compliance_lib (deny-overrides lattice does not fit the stepwise precedence of THE LIMBS), currency, country, date_time (no money, no dates).

## 6 Determination slice — espd_articles_59_60.clausal

Self-contained; imports only `kernel:[espd_articles_59_60_input_problems/2]`, `formalize_lib:[profile_get/3, profile_lacks/2, memberd/2]`, `library(reif):[memberd_t/3]`, `citations:[implements/1]`.

### 6.1 Statutory VALUE facts owned here (ground tables with ready-made `cite(Key)` terms)

- `espd_item(Item, ContentKey, Applicability, Citations)` in ITEM ORDER, Applicability `none` or `applies_when(Key, BasisWhenFalse)`:
  1. `updated_self_declaration`, `espd_is_updated_self_declaration`, none, `[cite(eu_dir_2014_24_art_59_1)]`
  2. `no_article_57_situation_declared`, `espd_declares_no_article_57_situation`, none, `[cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_a), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]`
  3. `selection_criteria_declared`, `espd_declares_selection_criteria_met`, none, `[cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_b), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]`
  4. `article_65_rules_declared`, `espd_declares_article_65_rules_met`, `applies_when(article_65_rules_set, article_65_rules_not_set)`, `[cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_c), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]`
  5. `relied_on_entity_information`, `espd_contains_relied_on_entity_information`, `applies_when(relies_on_capacities_of_other_entities, no_reliance_on_other_entities)`, `[cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]`
  6. `information_required_by_authority`, `espd_provides_information_required_by_authority`, none, `[cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]`
  7. `issuing_authority_identified`, `espd_identifies_issuing_authority_or_third_party`, none, `[cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]`
  8. `availability_statement`, `espd_contains_availability_statement`, none, `[cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]`
  9. `database_access_information`, `espd_contains_database_access_information`, `applies_when(documents_obtainable_from_free_national_database, documents_not_obtainable_from_free_national_database)`, `[cite(eu_dir_2014_24_art_59_1_subparas_2_to_5), cite(eu_dir_2014_24_art_59_5)]`
  10. `reuse_confirmed`, `reused_espd_information_confirmed_correct`, `applies_when(espd_reused_from_previous_procedure, espd_not_reused)`, `[cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]`
  11. `standard_form`, `espd_uses_standard_form`, none, `[cite(eu_dir_2014_24_art_59_2)]`
  12. `electronic_form`, `espd_in_electronic_form`, none, `[cite(eu_dir_2014_24_art_59_2)]`
- `espd_item_order(Items)`: the twelve atoms in order (drives checklist and E1/E2 scans).
- `stage(during_procedure)`, `stage(before_award)`; `purpose/1` (6 atoms); `means/1` (10 atoms).
- `supporting_documents_citations([cite(eu_dir_2014_24_art_59_4), cite(eu_dir_2014_24_art_59_5)])`.
- `purpose_citations(Purpose, Citations)`: exactly the six lists of THE LIMBS (e.g. `economic_and_financial_standing` → `[cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_3), cite(eu_dir_2014_24_annex_12_part_1)]`).
- `uncovered_purpose(no_other_article_57_4_ground)`, `uncovered_purpose(suitability_to_pursue_professional_activity)`.
- `means_table(Purpose, Means, Conditions, Result, Basis)`, Conditions a list of `condition(Key, RequiredValue, FailBasis)` in table order: the ten rows of THE MEANS TABLE (e.g. `means_table(no_article_57_1_ground, solemn_declaration, [condition(country_documents_cover_case, false, country_documents_cover_the_case), condition(oath_provided_for_in_country, false, declaration_on_oath_available), condition(declaration_made_before_competent_body, true, declaration_not_made_before_competent_body)], shall_be_accepted_as_sufficient, declaration_replaces_documents)`; `annex_xii_part_i_reference` and `annex_xii_part_ii_means` with `[]`).
- `referred_means(Purpose, Means)`: the N3 pairs (identical in pairs to `means_table/5`, kept as its own table because Art 60(1) reads them).
- `judgement_key(valid_reason_unable_to_provide_references)`, `judgement_key(authority_considers_document_appropriate)` in root_exports order (THE PAIRS RULE).

### 6.2 Rules (each body opens with `implements(Key)`)

- **Key state** `key_state(Profile, Key, State)`, State `value(V)` (via `profile_get/3`) or `absent` (via `profile_lacks/2`): exactly one clause holds because the input check has excluded duplicates and ill-typed values before any step runs.
- **Argument check** `argument_problems(Kind, Atom, Problems)`: `[]` or `[wrong_type(Kind)]` via `memberd_t/3` on the atom table; step 0 PROBLEMS = input problems ++ argument problems in the order item, stage, purpose, means.
- **Defeasible, cut-free precedence**: each query is an ordered list of steps; the answer is the first step whose guard holds. Guards are written as disjoint clause heads over the key states (ground RESULT/BASIS/CITATIONS folded into the head, C17); the excusing facts (D1, D2 for supporting documents; I1 for not_applicable; D7 call-off; the first FAILING condition of M5) are defeaters checked with a guarded `once/1` that only wraps a deterministic table lookup, never a cut, `->` or `*->`.
- **espd_item_status** I0–I5: I1 not_applicable `[BasisWhenFalse]`; I2 `indeterminate([ApplicabilityKey])`; I3 contained `[item_contained]`; I4 not_contained `[item_not_contained]`; I5 `indeterminate([ContentKey])`. Final results carry the item citations; non-final `[]`, `[]`.
- **espd_checklist** L0/L1: map over `espd_item_order/1` calling `espd_item_status/5`; one solution.
- **means_of_proof_status** M0–M8: M1 uncovered purpose; M2 `article_62_certificate`; M3 table row with `[]` conditions → its result; M4 no row → `not_a_means_under_article_60` `[means_not_listed_for_purpose]`; then scan conditions: M5 first FAIL (value present and not required; for a judgement only the opposite crisp value fails, `unsure` does not) → its basis; M6 first NEEDS → `indeterminate([Key])`; M7 first UNSURE → `needs_legal_review(open_textured(Key, cite(eu_dir_2014_24_art_60_3)), [inputs_relied_on(Pairs)])`, Pairs the present judgement keys Key-Value in root_exports order; M8 table result. Final citations = purpose citations.
- **requested_means_permission** N0–N5 exactly as THE LIMBS; no profile.
- **Facade** projections of `espd_verdict/4` (DECIDING dropped).

### 6.3 Verdict atoms of this slice

All RESULT, BASIS, DECIDING atoms of section 1; status table `[espd_complete, espd_incomplete]`.

### 6.4 Shared with other slices (kernel.clausal)

Only `espd_articles_59_60_input_problems/2` (already present; called by the slice and by queries/fixtures through the facade). Nothing else is shared: there is a single determination slice.

## 7 Other files (later phases)

- **queries.clausal**: `espd_articles_59_60_profile_keys/1`, `espd_articles_59_60_what_if/4`.
- **fixtures.clausal**: subjects in boundary / near-miss pairs: `complete_espd_all_items_applicable`, `complete_espd_nothing_optional_applies` (all four applicability keys false), `incomplete_missing_electronic_form`, `incomplete_missing_relied_on_entity_information` vs its control with reliance false, `unknown_article_65_both_absent_later_item_absent` (Q7: asks the later key), `unknown_single_content_key`, `pre_award_successful_tenderer` vs `pre_award_call_off` vs `during_procedure`, `database_excuses_documents`, `other_document_unsure_reason` (referral) vs `other_document_reason_absent` (indeterminate).
- **citations.clausal / citations-sources.yaml / LEXICON-ENTRIES.yaml**: the 17 keys; one lexicon entry per public atom.
- **parameters.clausal / parameters-sources.yaml**: no sourced figures; stay empty.
