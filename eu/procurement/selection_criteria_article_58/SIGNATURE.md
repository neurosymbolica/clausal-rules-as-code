# SIGNATURE — eu/procurement/selection_criteria_article_58

## Public query surface

### Input forms

- **PROFILE.** The attribute list `[attribute(Key, Value), ...]` of ONE requirement instance. It is read only with `profile_get/3`, presence first and then value.
- **REQUIREMENTS.** A proper list of `requirement(KIND, PROFILE)` terms, possibly empty.

### Determinism

- Every public query yields EXACTLY ONE solution for every input. This holds for ill-formed input too, which gives `input_problems/1`.
- There is no cut, no `->` and no `*->`.
- Routes are disjoint clauses with ground outputs folded into the head (C17).
- Defeaters are guarded by `once/1` over a ground guard.

### Imported figures

None. The one statutory figure, the ceiling multiple 2, is declared in the slice.

## Verdict STATUS atoms (replacing `required / permitted / not_applicable`)

### Bare result atoms

| Query | Atoms |
|---|---|
| `requirement_permission` | `permitted`, `not_permitted` |
| `requirement_fulfilment` | `met`, `not_met`, `may_be_found_not_met` |
| `requirement_standing` | `not_permitted`, `not_met`, `may_be_found_not_met`, `met` |
| `selection_permission_verdict` | `permitted`, `not_permitted` |
| `selection_qualification_verdict` | `qualified`, `not_qualified`, `may_be_found_not_qualified`, `depends_on_requirement_not_permitted` |

`selection_criteria_article_58_status_values/1` is the qualification table: `[qualified, not_qualified, may_be_found_not_qualified, depends_on_requirement_not_permitted]`.

### Status compounds

A result that is not final is one of these compounds. The bare atom `indeterminate` is never written.

- `indeterminate([Key])`
- `needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)])`
- `input_problems(Problems)`

### Basis atoms

A final result has exactly one basis atom, `[Atom]`:

- `criterion_outside_paragraphs_2_to_4`
- `outside_services_authorisation_rule`
- `not_indicated_in_contract_notice_or_invitation`
- `not_appropriate_to_ensure_capacity`
- `not_related_and_proportionate_to_subject_matter`
- `turnover_excess_not_duly_justified`
- `turnover_main_reasons_not_indicated`
- `ratio_methods_and_criteria_not_specified`
- `ratio_methods_and_criteria_not_transparent_objective_non_discriminatory`
- `all_conditions_met`
- `requirement_found_not_met`
- `conflicting_interests_found`
- `requirement_found_met`

### Other atoms and constructors

- Kind atoms:
  - `professional_register`
  - `services_authorisation_or_membership`
  - `minimum_yearly_turnover`
  - `financial_ratio`
  - `professional_risk_indemnity_insurance`
  - `other_economic_and_financial_standing`
  - `experience_references`
  - `other_technical_and_professional_ability`
  - `outside_paragraphs_2_to_4`
- Deciding term: `requirement_at(N, Kind)` or the bare atom `no_requirement`.
- Problem terms: `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`, `requirement_problems/2`.
- Constructors: `row/5`, `answer/3`.

## Profile keys (thirteen, in root_exports / input_contract order)

| # | Key | Type |
|---|---|---|
| 1 | `services_procurement_procedure` | crisp: true / false |
| 2 | `authorisation_or_membership_needed_in_country_of_origin` | crisp |
| 3 | `indicated_in_contract_notice_or_invitation` | crisp |
| 4 | `appropriate_to_ensure_capacity` | judgement: true / false / unsure |
| 5 | `related_and_proportionate_to_subject_matter` | judgement |
| 6 | `required_minimum_yearly_turnover_euro_cents` | non-negative integer, euro cents |
| 7 | `turnover_reference_value_euro_cents` | non-negative integer, euro cents |
| 8 | `turnover_excess_duly_justified` | judgement |
| 9 | `turnover_main_reasons_indicated` | crisp |
| 10 | `ratio_methods_and_criteria_specified` | crisp |
| 11 | `ratio_methods_and_criteria_transparent_objective_non_discriminatory` | judgement |
| 12 | `operator_meets_requirement` | judgement |
| 13 | `conflicting_interests_established` | crisp |

There are no dates and no outside facts. Every key is optional.

## Citation-key atoms (canonical lexicon scheme; never shortened further)

| Key | Provision |
|---|---|
| `eu_dir_2014_24_art_58_1` | Directive 2014/24/EU Art 58(1), both subparagraphs |
| `eu_dir_2014_24_art_58_1_a` | Art 58(1)(a), suitability to pursue the professional activity |
| `eu_dir_2014_24_art_58_1_b` | Art 58(1)(b), economic and financial standing |
| `eu_dir_2014_24_art_58_1_c` | Art 58(1)(c), technical and professional ability |
| `eu_dir_2014_24_art_58_2` | Art 58(2), registers; services authorisation or membership |
| `eu_dir_2014_24_art_58_3` | Art 58(3), turnover, ceiling, ratios, insurance, lots, frameworks, DPS |
| `eu_dir_2014_24_art_58_4` | Art 58(4), resources, experience, conflicting interests |
| `eu_dir_2014_24_art_58_5` | Art 58(5), indication in notice or invitation |

The citations module records each key with `[label-..., ref-..., verbatim-...]`. The verbatim is the pinned unit text, so each entry has status `verified` against EUR-Lex CELEX 02014L0024-20260101. The module also defines `implements(Key) :- citation(Key, _).` and exports it.

## Public predicates

Order-pinned predicates, served by the slice and re-exported by the facade:

- `requirement_permission(Profile, Kind, Result, Basis, Citations)`: whether Art 58 permits the authority to impose the requirement, via steps P0 to P5 and conditions C1 to C6. Cites Art 58(1), (2), (3), (5). Serves query type #14, obligation surfacing: the authority's duties of indication, appropriateness, proportionality, the turnover ceiling with justification and reasons, and the ratio method.
- `requirement_fulfilment(Profile, Kind, Result, Basis, Citations)`: whether the owner meets the requirement, via steps F0 to F6. Cites the kind's paragraph, and Art 58(4) third sentence for the conflict rule.
- `requirement_standing(Profile, Kind, Result, Basis, Citations)`: permission and fulfilment combined, via steps S0 to S6. Cites Art 58(1) to (5). Serves query type #3, status determination, for one requirement.
- `selection_permission_verdict(Requirements, Verdict, Deciding, Citations)`: the verdict rule R0 to R3 with query requirement_permission. Cites Art 58(1) to (5).
- `selection_qualification_verdict(Requirements, Verdict, Deciding, Citations)`: the verdict rule R0 to R3 with query requirement_standing and the ranking not_met > may_be_found_not_met > not_permitted > met. Cites Art 58(1) to (5). Serves query type #3, status determination, for a list.
- `selection_checklist(Requirements, Rows)`: steps K0 and K1, giving one `row/5` per instance in list order. Cites Art 58(1) to (5). Serves query type #14 as a list of every requirement's permission answer.
- `selection_criteria_article_58_input_problems(Profile, Problems)`: the typed input check. It lives in kernel.clausal and already conforms. Cites the input contract; it applies no provision.

Scaffold facade predicates, kept by name:

- `decide_selection_criteria_article_58(Requirements, selection_criteria_article_58_verdict(Verdict, Citations))`: wraps selection_qualification_verdict, dropping Deciding. Cites Art 58(1) to (5).
- `selection_criteria_article_58_status(Requirements, Verdict)`: the qualification VERDICT alone, query type #3. Cites Art 58(1) to (5).
- `selection_criteria_article_58_checklist(Requirements, Rows)`: equal to selection_checklist/2. Cites Art 58(1) to (5).
- `selection_criteria_article_58_decision_resolvable(Requirements)`: succeeds once when the qualification verdict is a bare verdict atom.
- `selection_criteria_article_58_status_values(Values)`: the qualification status table.
- `selection_criteria_article_58_profile_keys(Keys)`: the thirteen keys in contract order. Lives in queries.clausal.
- `selection_criteria_article_58_what_if(Requirements, Position, attribute(Key, Value), Verdict)`: re-decides the qualification verdict with instance Position (1-based) given `Key = Value`. It replaces the attribute via `profile_set/3` and the instance via `override_nth/4`. Query type #16. Lives in queries.clausal.

Fixtures:

- `selection_criteria_article_58_subject(Subject)`
- `selection_criteria_article_58_profile_for(Subject, Requirements)`
- `selection_criteria_article_58_assess(Subject, Result)`

## Planned reuse (manifest `uses:`)

- **formalize_lib.** `profile_get/3` (the only profile reader), `profile_set/3` (what-if), `memberd/2` and `not_member/2`, `int_max/3`.
  - `check_tri/4` is NOT used. The order's tri-state conditions have their own pinned ordering and basis atoms, so each condition is written as complementary clauses.
- **kit.query_combinators.** `override_nth/4` (what-if over the requirements list).
- **validate_props.** In tests/test_properties.clausal: `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_boundary_coverage/2`, `prop_missing_key_coverage/3`.
- **library(reif).** `memberd_t/3`, already used by the kernel input check.
- **Built-in.** `list_item/3` for positions. It is 0-based, so add 1 for N.

Manifest `uses: [formalize_lib, kit.query_combinators, validate_props]`.

## Slice: selection_criteria_article_58.clausal

### Value facts it owns

- `:- constant_value(turnover_ceiling_multiple, 2).`
  - Source: Art 58(3) second subparagraph, 'shall not exceed two times'.
  - Read as `#turnover_ceiling_multiple`.
  - Test: `Required =< #turnover_ceiling_multiple * Reference` means within the ceiling. Exact integers.
- `requirement_kind/1`: the nine kind atoms.
- `paragraph_four_kind/1`: `experience_references`, `other_technical_and_professional_ability`.
- `kind_citations(Kind, Citations)`: the kind citations exactly as pinned in THE KINDS. `outside_paragraphs_2_to_4` gives `[cite(eu_dir_2014_24_art_58_1)]`.
- `judgement_citation(Key, Kind, cite(K))`: the citation of a judgement.
  - `operator_meets_requirement` takes its citation by kind.
  - The other four judgements take a fixed citation.
- `kind_conditions(Kind, Conditions)`: the conditions of each kind.
  - `services_authorisation_or_membership`: [services, notice, appropriate, related]
  - `minimum_yearly_turnover`: [notice, appropriate, related, turnover]
  - `financial_ratio`: [notice, appropriate, related, ratio]
  - the other five paragraph kinds: [notice, appropriate, related]
  - `outside_paragraphs_2_to_4`: []
- `keys_read(Query, Kind, Keys)`: the keys each query reads per kind (KEYS READ), in root_exports order.
- `judgement_key/1`: the five judgements, in root_exports order. Used by the PAIRS rule.

### Rules

**Condition evaluation.** `condition_outcome(Condition, Profile, Outcome)` has Outcome in `holds`, `fails(Basis)`, `needs(Key)` or `unsure(Key)`. Each condition is complementary clauses on `profile_get` presence and value, and never reads an absent key as a value.

- **C1, services.** Fails if either key is false. Holds if both are true. Otherwise needs the first absent key.
- **C2, notice.** Fails, holds or needs on `indicated_in_contract_notice_or_invitation`.
- **C3 and C4, appropriate and related.** Fail, hold, need, or are unsure on their judgement key.
- **C5, turnover.** Positions are within, over or open:
  - **within:** required is 0, or required =< 2 * reference;
  - **over:** required > 2 * reference;
  - **open:** otherwise.
  
  Holds if within, or if both the justification and the reasons are true. Then, in order:
  1. Fails with `turnover_excess_not_duly_justified` if over and the justification is false.
  2. Fails with `turnover_main_reasons_not_indicated` if over and the reasons are false.
  3. Needs the first absent of required, reference, justification, reasons.
  4. Otherwise unsure on `turnover_excess_duly_justified`.
- **C6, ratio.** Fails with `ratio_methods_and_criteria_not_specified`, else fails with the transparency basis, else holds, else needs, else is unsure, as pinned.

**Condition order.** `first_outcome/3` scans the conditions in pinned order, giving:

- the first failure (P2);
- else the first need (P3);
- else the first unsure (P4);
- else permitted (P5).

The defeasible reading: `permitted` is the default conclusion, and each failure is a defeater. Defeaters are guarded with `once/1` over the ground outcome list, so a permitted answer never also yields a failure.

**Requirement queries.**

- **Permission, P0 to P5.** P0 builds Problems from the input check plus `wrong_type(kind)`.
- **Fulfilment, F0 to F6.** The F3 and F5 steps apply to paragraph 4 kinds only.
- **Standing, S0 to S6.** S1 reuses the permission basis. S5 and S4 rebuild the PAIRS for requirement_standing.
- **PAIRS rule.** `relied_on_pairs(Query, Kind, Profile, Pairs)` lists the present judgement keys the query reads for the kind, in root_exports order, unsure values included.

**Verdict rule.**

1. **Requirements check.** `requirements_problems/2` gives `[wrong_type(requirements)]` alone for a non-proper list or a bad element. Otherwise it gives `requirement_problems(N, Problems)` in list order.
2. **Open items.** For each instance: the absent keys the query reads, and the unsure judgements.
3. **Completions.** Each absent crisp key or judgement ranges over {true, false}; each unsure judgement over {true, false}. The number keys use finite representative values that cover within and over:
   - required absent, reference present: {0, 2 * reference + 1};
   - reference absent, required > 0: {required, 0};
   - both absent: {(0, 0), (1, 0)}.
   
   Only the comparison is read, so these values are exhaustive.
4. **Values.** `list_value(Query, Results, Value)` gives the value of the list.
5. **Matters and behind.** `matters/4` and `behind/5` (across instances) are computed by findall over completions.
6. **Deciding.** R1 to R3 follow the decision order: list order, then root_exports key order.

**Checklist.** K0 and K1.

### Verdict atoms

As in the STATUS section above. The facade term is `selection_criteria_article_58_verdict(Verdict, Citations)`.

### Shared predicates (kernel.clausal)

- Only `selection_criteria_article_58_input_problems/2`, already written and imported by the slice and by queries.clausal.
- Kind tables are read by queries.clausal only through the slice's public predicates. Nothing else moves to the kernel.

## Tests (seven modes; one file each, existing names kept)

- **load.** The modules load, and the status table matches.
- **input_mode.** Every problem term, its order, and an unbound or partial profile.
- **output_mode.** The exact `Result-Basis-Citations` triples per step: P1 to P5, F1 to F6, S1 to S6. Turnover boundaries: 0; equal to two times; one cent over.
- **negative_controls.** Near-miss pairs: one cent over the ceiling against equal to two times; false against absent.
- **properties.** Totality, a single solution, citation completeness, and C17 compliance.
- **public_interface.** Each exported name/arity resolves.
- **queries.** Verdicts R0 to R3, including the Q16 cross-instance behind example and the empty list; checklist rows; what-if.
- **robustness.** Unbound and partial REQUIREMENTS, and a bad kind.
