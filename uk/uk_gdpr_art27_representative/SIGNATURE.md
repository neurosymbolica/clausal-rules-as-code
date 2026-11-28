# SIGNATURE — uk/uk_gdpr_art27_representative

## Public query surface (summary)

**Contract queries.** Each takes one input (PROFILE) and two outputs. Each yields EXACTLY ONE solution and is total over every term, including variables.

- `uk_gdpr_territorial_scope(PROFILE, RESULT, CITATIONS)` — status determination, #3.
- `representative_designation_duty(PROFILE, RESULT, CITATIONS)` — obligation surfacing, #14.
- `representative_designation_check(PROFILE, RESULT, CITATIONS)` — eligibility with checklist, #2.
- `uk_gdpr_art27_representative_input_problems(PROFILE, PROBLEMS)` — the input check. One solution; it never fails.

**Facade queries.**
- `decide_uk_gdpr_art27_representative(PROFILE, uk_gdpr_art27_representative_verdict(STATUS, CITATIONS))` gives the duty answer.
- `uk_gdpr_art27_representative_status(PROFILE, STATUS)` gives the territorial ground.

**Imported figures.** None are imported, and none exist: the law sets no number, period or date that any answer reads.

## Verdict STATUS atoms (replace the placeholder `{ required, permitted, not_applicable }`)

`verdict_vocabulary` lists the atoms below. It never lists `true` or `false`.

**Territorial (A):**
- `applies_by_establishment`
- `applies_by_targeting`
- `applies_by_public_international_law`
- `territorial_scope_not_met`

**Duty (B):**
- `required`
- `exempt_art27_2_b`
- `exempt_art27_2_a`
- `not_applicable`

**Check (C):**
- `no_representative_designated`
- `all_requirements_met`
- `requirements_not_met(ITEMS)`

ITEMS draw, in this order, from:
1. `designation_in_writing`
2. `representative_in_united_kingdom`
3. `mandate_to_be_addressed_by_commission_and_data_subjects`
4. `mandate_on_all_issues_related_to_processing`

**Statuses (all queries):**
- `indeterminate([KEY])` (the bare atom `indeterminate` is never written)
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`, optionally followed by a last `provenance(CLAUSE, CITATIONS)` item
- `input_problems(PROBLEMS)`

**Result constructors** (exported, never called as queries):
- `requirements_not_met/1`
- `indeterminate/1`
- `needs_legal_review/2`
- `open_textured/2`
- `inputs_relied_on/1`
- `provenance/2`
- `input_problems/1`
- `unknown_key/1`
- `wrong_type/1`
- `duplicate_key/1`

## Profile keys (seventeen; this is the order of root_exports and input_contract)

The PROFILE is `[attribute(KEY, VALUE), ...]`. Keys are bare atoms. Every key is optional. There are no numeric keys and no date keys.

| # | key | type | values |
|---|---|---|---|
| 1 | established_in_united_kingdom | boolean | true, false |
| 2 | processing_in_context_of_establishment_activities | judgement | true, false, unsure |
| 3 | relevant_processing_of_personal_data | judgement | true, false, unsure |
| 4 | data_subjects_in_united_kingdom | boolean | true, false |
| 5 | offering_goods_or_services_to_data_subjects_in_united_kingdom | judgement | true, false, unsure |
| 6 | monitoring_behaviour_of_data_subjects_in_united_kingdom | judgement | true, false, unsure |
| 7 | party_role | enumeration | controller, processor |
| 8 | domestic_law_applies_by_public_international_law | judgement | true, false, unsure |
| 9 | public_authority_or_body | boolean | true, false |
| 10 | occasional_processing | judgement | true, false, unsure |
| 11 | special_or_criminal_data_on_large_scale | judgement | true, false, unsure (TRUE defeats exemption (a)) |
| 12 | unlikely_to_result_in_risk | judgement | true, false, unsure |
| 13 | representative_designated | boolean | true, false |
| 14 | representative_designated_in_writing | boolean | true, false |
| 15 | representative_in_united_kingdom | boolean | true, false |
| 16 | representative_mandated_to_be_addressed_by_commission_and_data_subjects | boolean | true, false |
| 17 | mandate_covers_all_issues_related_to_processing | boolean | true, false |

## Citation-key atoms (`citations.clausal`, `citation_vocabulary`; canonical scheme, no shortened atoms)

| citation key | pinned unit |
|---|---|
| `uk_gdpr_art_3_1` | article-3-1 |
| `uk_gdpr_art_3_2` | article-3-2 |
| `uk_gdpr_art_3_2_a` | article-3-2-a |
| `uk_gdpr_art_3_2_b` | article-3-2-b |
| `uk_gdpr_art_3_2a` | article-3-2A |
| `uk_gdpr_art_3_3` | article-3-3 |
| `uk_gdpr_art_27_1` | article-27-1 |
| `uk_gdpr_art_27_2` | article-27-2 |
| `uk_gdpr_art_27_2_a` | article-27-2-a |
| `uk_gdpr_art_27_2_b` | article-27-2-b |
| `uk_gdpr_art_27_4` | article-27-4 |
| `uk_gdpr_art_27_5` | article-27-5 |

The last row, `uk_gdpr_art_27_5`, is for provenance and documentation only. It is never placed in a RESULT's CITATIONS.

Each `citations.clausal` fact holds the citation key, the unit id and the verbatim unit text of uk-eur-2016-679-revised-2026-09-30.

## Public predicates

**Contract queries:**
- `uk_gdpr_territorial_scope(Profile, Result, Citations)`: on which Article 3 ground the territorial condition is met (limbs A.1 to A.4) — `uk_gdpr_art_3_1`, `uk_gdpr_art_3_2`, `uk_gdpr_art_3_2a`, `uk_gdpr_art_3_3`.
- `representative_designation_duty(Profile, Result, Citations)`: whether a UK representative must be designated (limbs B.1 to B.4) — `uk_gdpr_art_27_1`, `uk_gdpr_art_27_2`, `uk_gdpr_art_27_2_a`, `uk_gdpr_art_27_2_b`.
- `representative_designation_check(Profile, Result, Citations)`: whether a designation made meets Art 27(1) and (4) (limbs C.1 and C.2) — `uk_gdpr_art_27_1`, `uk_gdpr_art_27_4`.
- `uk_gdpr_art27_representative_input_problems(Profile, Problems)`: the typed input check against input_contract — every unit (it governs all queries).

**Facade:**
- `decide_uk_gdpr_art27_representative(Profile, Verdict)`: `Verdict = uk_gdpr_art27_representative_verdict(Status, Citations)`, where Status and Citations are exactly the RESULT and CITATIONS of `representative_designation_duty/3` — `uk_gdpr_art_27_1`, `uk_gdpr_art_27_2`.
- `uk_gdpr_art27_representative_status(Profile, Status)`: Status is the RESULT of `uk_gdpr_territorial_scope/3` — `uk_gdpr_art_3_1`, `uk_gdpr_art_3_2`, `uk_gdpr_art_3_3`.
- `uk_gdpr_art27_representative_checklist(Profile, Checklist)`: a cited checklist of the four Art 27(1) and (4) designation requirements. It holds `item(RequirementId, Status, cite(Key))` rows built by `formalize_lib:eval_requirements/4` over a local `requirement/4` closure. It is for presentation only; the contract answer stays `representative_designation_check/3` — `uk_gdpr_art_27_1`, `uk_gdpr_art_27_4`.
- `uk_gdpr_art27_representative_what_if(Profile, Key, Value, Verdict)`: the facade verdict after overriding Key with Value, via `query_combinators:what_if/5` with the closure `decide_uk_gdpr_art27_representative`. The override goes through the input check first — `uk_gdpr_art_27_1`.
- `uk_gdpr_art27_representative_fixture(Name, Profile)`: the named fixture profiles listed below — per fixture.

## Planned reuse (manifest `uses:`)

**`formalize_lib`:**
- `profile_get/3`: the ONLY profile reader in the queries, called after the input check passes.
- `memberd/2` and `not_member/2`: used over ground key lists.
- `eval_requirements/4`, `item/3`, `check_true/4` and `has_unmet/1`: used for the facade checklist.
- `attribute/2`: the profile term.

**`validate_props`:** used in the property tests.
- `run_props/1`
- `prop_totality/3`
- `prop_determinism/3`
- `prop_citation_complete/3`
- `prop_missing_key_coverage/3`
- `bad_citation/1`

**`kit/query_combinators`:**
- `what_if/5`: used for the facade what-if.

**Not used, with reasons:**
- No date, deadline, ratio or currency module is used: the law has no figure.
- `compliance_lib` is not used: the limbs fix the answer form, and a modality lattice would add rules not in the text.
- `assess/6` is not used for the contract check: its labels cannot carry `requirements_not_met(ITEMS)` together with the completion statuses.
- `check_tri/4` is not used inside the settle engine. Unsure judgements are handled by completion enumeration (step 1 of THE LIMBS), not by Kleene evaluation, because the limbs define 'matters' by completions.

This is the idiom 'hand open-textured judgement to the user': the eight judgements are tri-state caller inputs. An `unsure` that decides the answer is referred as `open_textured(KEY, cite(...))`; no crisp test is invented.

## Module layout (unchanged)

The build order is kernel → citations → parameters → uk_gdpr_art27_representative → queries → fixtures → package facade.

- **`kernel.clausal`**: the SHARED floor. It holds only what the slice AND `queries`/facade both need:
  - `uk_gdpr_art27_representative_contract_key(Position, Key, Type)`: 17 facts in contract order, where Type is `judgement`, `boolean` or `enumeration`.
  - `uk_gdpr_art27_representative_type_value(Type, Value)`: judgement → true, false, unsure; boolean → true, false; enumeration → controller, processor.
  - `uk_gdpr_art27_representative_input_problems/2`: the input check, D6 to D8 in NOTES.
- **`citations.clausal`**: the 12 citation facts above.
- **`parameters.clausal`**:
  - `uk_gdpr_art27_representative_text_modelled(uk_gdpr_revised_text_valid_from_2026_09_30)`.
  - No `constant_value` is declared, because the law states no figure.
- **`queries.clausal`**: re-exports the three contract queries and the input check.
- **`fixtures.clausal`**: holds the fixture profiles.
- **package facade**: the five facade predicates.

## Slice: uk_gdpr_art27_representative.clausal

### Statutory value facts owned

No numeric thresholds, periods or tables exist in Art 3 or Art 27. The slice owns these VOCABULARY and STRUCTURE facts.

**Decision orders:**

`uk_gdpr_art27_representative_query_keys(Query, Keys)` gives the keys each query reads, in decision order. Query is `territorial_scope`, `designation_duty` or `designation_check`.

- **`territorial_scope`:**
  1. `established_in_united_kingdom`
  2. `processing_in_context_of_establishment_activities`
  3. `relevant_processing_of_personal_data`
  4. `data_subjects_in_united_kingdom`
  5. `offering_goods_or_services_to_data_subjects_in_united_kingdom`
  6. `monitoring_behaviour_of_data_subjects_in_united_kingdom`
  7. `party_role`
  8. `domestic_law_applies_by_public_international_law`
- **`designation_duty`:**
  1. `established_in_united_kingdom`
  2. `relevant_processing_of_personal_data`
  3. `data_subjects_in_united_kingdom`
  4. `offering_goods_or_services_to_data_subjects_in_united_kingdom`
  5. `monitoring_behaviour_of_data_subjects_in_united_kingdom`
  6. `public_authority_or_body`
  7. `occasional_processing`
  8. `special_or_criminal_data_on_large_scale`
  9. `unlikely_to_result_in_risk`
- **`designation_check`:**
  1. `representative_designated`
  2. `representative_designated_in_writing`
  3. `representative_in_united_kingdom`
  4. `representative_mandated_to_be_addressed_by_commission_and_data_subjects`
  5. `mandate_covers_all_issues_related_to_processing`

**Fixed citations per final result:**

`uk_gdpr_art27_representative_result_citations(ResultFunctor, Citations)`:

| result | citations |
|---|---|
| `applies_by_establishment` | `[cite(uk_gdpr_art_3_1)]` |
| `applies_by_targeting` | `[cite(uk_gdpr_art_3_2)]` |
| `applies_by_public_international_law` | `[cite(uk_gdpr_art_3_3)]` |
| `territorial_scope_not_met` | `[cite(uk_gdpr_art_3_1), cite(uk_gdpr_art_3_2), cite(uk_gdpr_art_3_3)]` |
| `not_applicable` | `[cite(uk_gdpr_art_27_1)]` |
| `exempt_art27_2_b` | `[cite(uk_gdpr_art_27_2), cite(uk_gdpr_art_27_2_b)]` |
| `exempt_art27_2_a` | `[cite(uk_gdpr_art_27_2), cite(uk_gdpr_art_27_2_a)]` |
| `required` | `[cite(uk_gdpr_art_27_1)]` |
| `no_representative_designated` | `[cite(uk_gdpr_art_27_1)]` |
| `all_requirements_met` | `[cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]` |
| `requirements_not_met(_)` | `[cite(uk_gdpr_art_27_1), cite(uk_gdpr_art_27_4)]` |

**Referral citations:**

`uk_gdpr_art27_representative_referral_citation(Key, cite(CitationKey))`:

| key | citation |
|---|---|
| `processing_in_context_of_establishment_activities` | `uk_gdpr_art_3_1` |
| `relevant_processing_of_personal_data` | `uk_gdpr_art_3_2a` |
| `offering_goods_or_services_to_data_subjects_in_united_kingdom` | `uk_gdpr_art_3_2_a` |
| `monitoring_behaviour_of_data_subjects_in_united_kingdom` | `uk_gdpr_art_3_2_b` |
| `domestic_law_applies_by_public_international_law` | `uk_gdpr_art_3_3` |
| `occasional_processing` | `uk_gdpr_art_27_2_a` |
| `special_or_criminal_data_on_large_scale` | `uk_gdpr_art_27_2_a` |
| `unlikely_to_result_in_risk` | `uk_gdpr_art_27_2_a` |

**Designation requirement rows:**

`uk_gdpr_art27_representative_designation_item(Position, Key, ItemAtom, cite(CitationKey))`, in order:

| position | key | item atom | citation |
|---|---|---|---|
| 1 | `representative_designated_in_writing` | `designation_in_writing` | `uk_gdpr_art_27_1` |
| 2 | `representative_in_united_kingdom` | `representative_in_united_kingdom` | `uk_gdpr_art_27_1` |
| 3 | `representative_mandated_to_be_addressed_by_commission_and_data_subjects` | `mandate_to_be_addressed_by_commission_and_data_subjects` | `uk_gdpr_art_27_4` |
| 4 | `mandate_covers_all_issues_related_to_processing` | `mandate_on_all_issues_related_to_processing` | `uk_gdpr_art_27_4` |

**Completion values:**

`uk_gdpr_art27_representative_completion_value(Type, Value)`:
- judgement and boolean → `true`, `false`
- enumeration → `controller`, `processor`

### Rules (outcome rule on a COMPLETE assignment)

An assignment is a list of `Key-Value` pairs in decision order. Every helper has mutually exclusive clauses with heads folding the constant, so each is proven by exactly one route.

**Article helpers:**

- `article_3_1_status(Assignment, Status)`, Status `met` or `not_met`.
  - `met` when established true and context true.
  - `not_met` by exactly one route: established false, or established true with context false.
- `article_3_2_status(Assignment, Status)`, with four elements per R4.
  - `not_met` by exactly one of these, earlier failures taking precedence:
    - established true;
    - relevant false;
    - data subjects false;
    - offering false and monitoring false.
  - `met` by exactly one of these:
    - offering true;
    - offering false and monitoring true.
- `article_3_3_status(Assignment, Status)`, per R5.
  - `met` when role is controller, established false, and international law true.
  - `not_met` by exactly one of these:
    - role processor;
    - role controller with established true;
    - role controller, established false, international law false.
- `exemption_27_2_b_status(Assignment, Status)`: `met` or `not_met` on `public_authority_or_body`.
- `exemption_27_2_a_status(Assignment, Status)`: all three elements of R8.
  - `not_met` by exactly one of these, in order:
    - occasional false;
    - large scale true;
    - unlikely false.

**Outcome rules:**

`territorial_scope_outcome(Assignment, Result)` folds Result into the head, one clause per route:

| limb | condition | result |
|---|---|---|
| A.1 | 3(1) met | `applies_by_establishment` |
| A.2 | 3(1) not met, 3(2) met | `applies_by_targeting` |
| A.3 | 3(1) not met, 3(2) not met, 3(3) met | `applies_by_public_international_law` |
| A.4 | all three not met | `territorial_scope_not_met` |

`designation_duty_outcome(Assignment, Result)`:

| limb | condition | result |
|---|---|---|
| B.1 | 3(2) not met | `not_applicable` |
| B.2 | 3(2) met, 27(2)(b) met | `exempt_art27_2_b` |
| B.3 | 3(2) met, 27(2)(b) not met, 27(2)(a) met | `exempt_art27_2_a` |
| B.4 | 3(2) met, both exemptions not met | `required` |

`designation_check_outcome(Assignment, Result)`:

| limb | condition | result |
|---|---|---|
| C.1 | designated false | `no_representative_designated` |
| C.2 | designated true; failing items collected over the four rows in order; empty list | `all_requirements_met` |
| C.2 | designated true; non-empty list | `requirements_not_met(Items)` |

The two C.2 routes are disjoint on `Items == []` versus `Items = [_|_]`.

### Settle engine (local; kit candidate per NOTES)

- **`query_completions(Query, Profile, Completions)`:** a findall over the cartesian product of, for each key of the query, the given value or its completion values. Absent keys and `unsure` judgements expand; given values stay. It is read with `profile_get/3`, after the input check.
- **`query_answer(Query, Profile, Result, Citations)`** has one disjoint route per step:
  - **Step 0:** input problems are non-empty → `input_problems(Problems)`, `[]`.
  - **Step 1:** the sorted set of completion outcomes is `[Result]` → Result, with `result_citations`.
  - **Step 2:** otherwise, the first absent key in decision order that matters → `indeterminate([Key])`, `[]`. A key matters when two completions differ only in that key and their outcomes differ.
  - **Step 3:** otherwise, the first unsure judgement in decision order that matters → `needs_legal_review(open_textured(Key, Cite), [inputs_relied_on(Pairs)])`, `[]`.
- **'First that matters'** is computed as follows:
  1. findall the matching keys, filtered by `memberd/2` over the decision order.
  2. Select list position 0 with `list_item/3`.
  This selection is deterministic, with no cut.
- **`inputs_relied_on_pairs(Query, Profile, Pairs)`:** the present keys of the query in decision order, as `Key-Value` with the value as given.
- **The three contract queries** are `query_answer/4` with `territorial_scope`, `designation_duty` or `designation_check`.

### Verdict atoms of this slice

All atoms in the 'Verdict STATUS atoms' section above. This is the only slice.

### Predicates SHARED with kernel

The slice reads these from kernel and does not define them:
- `uk_gdpr_art27_representative_contract_key/3`
- `uk_gdpr_art27_representative_type_value/2`
- `uk_gdpr_art27_representative_input_problems/2`, which step 0 needs

Nothing else is shared.

### Per-rule tests, checklist and verdict (tests/; seven test modes)

1. **Limb unit tests.** One complete profile per limb: A.1 to A.4, B.1 (each of the four not-met routes), B.2, B.3, B.4, C.1, and C.2 (all met, single item, all four items in order).
2. **Overlap tests.**
   - 3(2) and 3(3) both met → `applies_by_targeting`.
   - 27(2)(a) and (b) both met → `exempt_art27_2_b`.
   - A processor that meets the 3(3) facts → `territorial_scope_not_met`.
3. **Settled tests.** A settled value decides before a key it makes irrelevant. For example:
   - established true alone gives the duty answer `not_applicable`;
   - designated false alone gives `no_representative_designated`;
   - unsure context with established false and 3(2) met → `applies_by_targeting`.
4. **Missing-key tests.**
   - An empty profile → territorial `indeterminate([established_in_united_kingdom])`.
   - When exemption (a) is met and the public authority key is absent → `indeterminate([public_authority_or_body])` (R9).
   - An absent key named even when an earlier judgement is unsure.
5. **Referral tests.** Each of the eight judgements referred with its citation and exact PAIRS. For example:
   - established true, context unsure → `open_textured(processing_in_context_of_establishment_activities, cite(uk_gdpr_art_3_1))` with PAIRS `[established_in_united_kingdom-true, processing_in_context_of_establishment_activities-unsure]`.
6. **Input-check tests.** Each problem class gets a test:
   - not a list;
   - a partial list;
   - an unbound element;
   - a non-attribute element;
   - a compound key holding a variable → `[wrong_type(profile)]`;
   - a duplicate with equal values;
   - a duplicate with unequal values;
   - a wrong type, including the strings "true" and `unsure` on a boolean;
   - `party_role` given as `joint`;
   - a variable value;
   - an unknown key as an atom, a number or a string;
   - two different variable keys;
   - the same variable key twice;
   - an unknown key with a variable value.

   Also: input problems take precedence in all three queries, including keys the query does not read.
7. **Property tests (validate_props).**
   - **Totality and determinism:** exactly one solution, compared with `findall` and `length(_, 1)`, over all 3^8 × 2^8 × 3 value profiles of each query's keys (sampled for duty) plus absent variants.
   - **Citation completeness:** every cite key is in `citation_vocabulary`.
   - **Missing-key coverage.**
   - **The behind-test invariant:** the named key is never behind another absent key.

   Every `test(_, fail)` is paired with a positive test over the same case.

### Fixtures (`uk_gdpr_art27_representative_fixture/2`)

- `uk_established_controller`: A.1, B.1.
- `non_uk_online_retailer_targeting`: A.2, B.4 `required`.
- `non_uk_public_body_targeting`: B.2.
- `non_uk_occasional_low_risk_processor`: B.3.
- `embassy_controller_public_international_law`: A.3, B.1.
- `non_uk_processor_no_ground`: A.4.
- `designation_fully_compliant`: C.2 `all_requirements_met`.
- `designation_oral_offshore_partial_mandate`: `requirements_not_met([designation_in_writing, representative_in_united_kingdom, mandate_on_all_issues_related_to_processing])`.
- `no_designation_made`: C.1.
- `empty_profile`: `indeterminate`.
- `unsure_monitoring_only_ground`: `needs_legal_review`.
- `malformed_duplicate_and_unknown`: `input_problems`.
