# SIGNATURE — eu/data_protection/gdpr_common_definitions_roles_and_establishments

## Public query surface

The order serves query type #3 (status_determination) and query type #7 (justification).

- **Eleven definition relations**, each `NAME(Profile, definition_answer(Status, Ground, Citations))`.
- **The outside-fact report** `roles_and_establishments_outside_facts(Profile, OutsideFacts)`.
- **The input check** `gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems)`.
- **The scaffold facade**:
  - `decide_gdpr_common_definitions_roles_and_establishments/2`
  - `gdpr_common_definitions_roles_and_establishments_status/2`
  - `gdpr_common_definitions_roles_and_establishments_checklist/2`
  - `gdpr_common_definitions_roles_and_establishments_what_if/4`
- **Fixtures.**

PROFILE is an attribute list `[attribute(Key, Value), ...]`, read ONLY with formalize_lib `profile_get/3`.

**Totality.** Every predicate yields EXACTLY ONE solution for every profile, an unbound one included (the input check maps an unbound profile to `[wrong_type(profile)]`).

**No imported figures.** This classification has no numeric thresholds, periods or money; there is no `constant_value` to import or declare.

## Verdict STATUS atoms (replace the placeholder satisfied / not_satisfied)

- **Bare atoms:** `met`, `not_met`.
- **Compounds (result constructors):**
  - `indeterminate(MissingKeys)`
  - `needs_legal_review(Reason, Context)`
  - `input_problems(Problems)`
- **Reason** is one of:
  - `open_textured(Input, cite(CitationKey))`
  - `cross_reference_unresolved(cite(CitationKey), cite(TargetKey))`
- **Context** is one of:
  - `[inputs_relied_on(Pairs)]` for open_textured;
  - `[resolution(cite(TargetKey), not_attempted), inputs_relied_on(Pairs)]` for cross_reference_unresolved.
- **Pairs** are `Key-Value` items in root_exports order.
- **Problems** are `duplicate_key(Key)`, `wrong_type(Key)`, `unknown_key(Key)` and `wrong_type(profile)`.
- The bare atom `indeterminate` is NEVER written.

## GROUND atoms (verdict_vocabulary, per relation; `none` everywhere else and for every non-final status)

- **party_is_controller:** `determines_purposes_and_means`, `provided_for_by_law`, `none`.
- **party_is_processor, genetic_data, biometric_data, data_concerning_health, enterprise, group_of_undertakings, relevant_and_reasoned_objection:** `none`.
- **main_establishment:**
  - `establishment_taking_decisions`
  - `central_administration`
  - `establishment_of_main_processing_activities`
  - `not_established_in_more_than_one_member_state`
  - `no_main_establishment_identified`
  - `none`
- **supervisory_authority_concerned:** `point_a`, `point_b`, `point_c`, `none`.
- **cross_border_processing:** `point_a`, `point_b`, `none`.

## Profile keys (root_exports order: the order of MISSING_KEYS, PAIRS and the first-unsure rule)

J is a tri-state judgement (`true`, `false`, `unsure`). C is a crisp flag (`true`, `false`). R is the role atom (`controller`, `processor`). O is the outside fact, written as follows:

```
attested(true | false, attestation(By, At, Reason, Evidence))
```

Evidence is one of `url(Url, RetrievedAt)`, `document(UploadIdentifier, Sha256)` or `none`.

Absent means not established. No numeric or date keys exist in this order.

| # | key | type | point |
|---|-----|------|-------|
| 1 | `data_are_personal_data` | J | 4(1) |
| 2 | `party_determines_purposes_and_means` | J | 4(7) |
| 3 | `purposes_and_means_determined_by_law` | C | 4(7) |
| 4 | `party_provided_for_as_controller_by_law` | O | 4(7) |
| 5 | `party_processes_on_behalf_of_controller` | J | 4(8) |
| 6 | `data_relate_to_genetic_characteristics_giving_unique_information` | J | 4(13) |
| 7 | `data_result_from_technical_processing_allowing_unique_identification` | J | 4(14) |
| 8 | `data_relate_to_health_and_reveal_health_status` | J | 4(15) |
| 9 | `party_role` | R | 4(16) |
| 10 | `established_in_more_than_one_member_state` | C | 4(16), 4(23)(a) |
| 11 | `central_administration_in_union` | C | 4(16)(a)/(b) |
| 12 | `decisions_taken_in_other_union_establishment` | C | 4(16)(a) |
| 13 | `other_establishment_can_have_decisions_implemented` | J | 4(16)(a) |
| 14 | `processor_subject_to_specific_obligations` | C | 4(16)(b) |
| 15 | `entity_is_person_partnership_or_association` | C | 4(18) |
| 16 | `entity_engaged_in_economic_activity` | J | 4(18) |
| 17 | `controlling_undertaking_and_controlled_undertakings` | J | 4(19) |
| 18 | `party_established_in_authority_member_state` | C | 4(22)(a) |
| 19 | `data_subjects_in_authority_member_state_substantially_affected` | J | 4(22)(b) |
| 20 | `complaint_lodged_with_authority` | C | 4(22)(c) |
| 21 | `processing_in_context_of_establishments_in_more_than_one_member_state` | J | 4(23)(a) |
| 22 | `processing_in_context_of_single_union_establishment` | J | 4(23)(b) |
| 23 | `substantially_affects_data_subjects_in_more_than_one_member_state` | J | 4(23)(b) |
| 24 | `objection_to_draft_decision` | C | 4(24) |
| 25 | `objection_concerns_infringement_or_envisaged_action` | C | 4(24) |
| 26 | `objection_demonstrates_significance_of_risks` | J | 4(24) |

The table holds 14 J keys, 10 C keys, 1 R key and 1 O key: 26 in all.

## Citation-key atoms (citation_vocabulary, in this order)

1. `eu_reg_2016_679_art_4_1`
2. `eu_reg_2016_679_art_4_7`
3. `eu_reg_2016_679_art_4_8`
4. `eu_reg_2016_679_art_4_13`
5. `eu_reg_2016_679_art_4_14`
6. `eu_reg_2016_679_art_4_15`
7. `eu_reg_2016_679_art_4_16`
8. `eu_reg_2016_679_art_4_16_a`
9. `eu_reg_2016_679_art_4_16_b`
10. `eu_reg_2016_679_art_4_18`
11. `eu_reg_2016_679_art_4_19`
12. `eu_reg_2016_679_art_4_22`
13. `eu_reg_2016_679_art_4_22_a`
14. `eu_reg_2016_679_art_4_22_b`
15. `eu_reg_2016_679_art_4_22_c`
16. `eu_reg_2016_679_art_4_23`
17. `eu_reg_2016_679_art_4_23_a`
18. `eu_reg_2016_679_art_4_23_b`
19. `eu_reg_2016_679_art_4_24`

The lettered keys bind to the units point_004_16_a, point_004_16_b, point_004_22_a/b/c and point_004_23_a/b through the unit_keys rows of the Art 4 pin.

The lexicon entry, not in citation_vocabulary, always last in CITATIONS, is `union_or_member_state_law_providing_for_controller`. It is the TARGET of the 4(7) outside fact.

## Public predicates

- `party_is_controller(Profile, Answer)`: 4(7). The formula is:
  ```
  party_determines_purposes_and_means
    OR (purposes_and_means_determined_by_law AND party_provided_for_as_controller_by_law)
  ```
  GROUND is `determines_purposes_and_means` if the judgement is MET, else `provided_for_by_law`. Cites `eu_reg_2016_679_art_4_7`.
- `party_is_processor(Profile, Answer)`: 4(8), formula `party_processes_on_behalf_of_controller`. Cites `eu_reg_2016_679_art_4_8`.
- `genetic_data(Profile, Answer)`: 4(13), formula `data_are_personal_data AND data_relate_to_genetic_characteristics_giving_unique_information`. Cites `eu_reg_2016_679_art_4_13`.
- `biometric_data(Profile, Answer)`: 4(14), formula `data_are_personal_data AND data_result_from_technical_processing_allowing_unique_identification`. Cites `eu_reg_2016_679_art_4_14`.
- `data_concerning_health(Profile, Answer)`: 4(15), formula `data_are_personal_data AND data_relate_to_health_and_reveal_health_status`. Cites `eu_reg_2016_679_art_4_15`.
- `main_establishment(Profile, Answer)`: 4(16), the procedure in the slice section. Cites `eu_reg_2016_679_art_4_16`, plus `_16_a` for a controller or `_16_b` for a processor.
- `enterprise(Profile, Answer)`: 4(18), formula `entity_is_person_partnership_or_association AND entity_engaged_in_economic_activity`. Cites `eu_reg_2016_679_art_4_18`.
- `group_of_undertakings(Profile, Answer)`: 4(19), formula `controlling_undertaking_and_controlled_undertakings`. Cites `eu_reg_2016_679_art_4_19`.
- `supervisory_authority_concerned(Profile, Answer)`: 4(22), formula A OR B OR C. GROUND is the first MET of `point_a`, `point_b`, `point_c`. Cites `eu_reg_2016_679_art_4_22` plus the lettered key of the GROUND.
- `cross_border_processing(Profile, Answer)`: 4(23), formula (M AND J21) OR (J22 AND J23). GROUND is `point_a` if (a) is MET, else `point_b`. Cites `eu_reg_2016_679_art_4_23` plus the lettered key of the GROUND.
- `relevant_and_reasoned_objection(Profile, Answer)`: 4(24), formula `objection_to_draft_decision AND objection_concerns_infringement_or_envisaged_action AND objection_demonstrates_significance_of_risks`. Cites `eu_reg_2016_679_art_4_24`.
- `roles_and_establishments_outside_facts(Profile, OutsideFacts)`: the 4(7) outside fact. It gives `[outside_fact(party_provided_for_as_controller_by_law, Attested)]`, with Attested the `attested(...)` term as given or the atom `absent`, or else `input_problems(Problems)`. Cites `eu_reg_2016_679_art_4_7`.
- `gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems)`: the typed input contract over the whole profile. Problems is `[]` when the profile is well-formed. Cites the input_contract.
- `decide_gdpr_common_definitions_roles_and_establishments(Profile, Verdict)`: query #3 over all eleven definitions. The verdict has this shape:
  ```
  gdpr_common_definitions_roles_and_establishments_verdict(Definitions, Citations)
  ```
  - Definitions is the list of `definition(RelationName, Answer)` in the relation order above.
  - Citations is the citation_vocabulary-ordered union of the answers' CITATIONS.
  - On input problems the verdict is `gdpr_common_definitions_roles_and_establishments_verdict(input_problems(Problems), [])`.
  - It cites each answered point.
- `gdpr_common_definitions_roles_and_establishments_status(Query, Status)`: query #3. Query is `definition(RelationName, Profile)` and Status is that relation's STATUS. Exactly one solution for each of the eleven relation names; it fails for any other name. It cites the point the relation answers.
- `gdpr_common_definitions_roles_and_establishments_checklist(Query, Checklist)`: query #7. Query is `definition(RelationName, Profile)`.
  - Checklist holds formalize_lib items `item(ElementKey, ElementStatus, cite(CitationKey))`.
  - There is one item per leaf key of that relation's formula (for main_establishment, per key its procedure reads on the path taken), in root_exports order.
  - ElementStatus is one of `met`, `unmet`, `open_by_absence`, `open_by_judgement`, `open_by_outside_fact`.
  - EVERY item carries `cite(...)`, met items included, using the leaf citation table in the slice section.
  - Checklist is `[]` when input problems exist.
- `gdpr_common_definitions_roles_and_establishments_what_if(Query, Key, Value, Answer)`: counterfactual. It replaces or sets `attribute(Key, Value)` in the profile of `definition(RelationName, Profile)` with formalize_lib `profile_set/3`, then answers that relation's `definition_answer/3` on the new profile. The input check runs again first. It cites as the relation answered.
- `fixture(FixtureName, Profile)` and `fixture_expected(FixtureName, RelationName, Answer)`: named worked profiles (fixtures.clausal), each with the expected definition_answer per relation it exercises.

## Planned reuse (manifest `uses:`)

- **formalize_lib:**
  - `profile_get/3`: the only value read.
  - `profile_has/2` and `profile_lacks/2`: presence before value.
  - `profile_keys/2`: the input check.
  - `profile_set/3`: what_if.
  - `and_status/2` and `or_status/2`: strong Kleene over the met/unmet/open projection.
  - `check_tri/4`: the judgement-key met/unmet/open split. Absent is separated from unsure by `profile_lacks/2` BEFORE the call, so no clone of check_tri is written (C15).
  - `not_defeated/3`: the 4(16)(a) unless-clause.
  - `item/3`: checklist rows.
  - `memberd/2` and `not_member/2`: vocabulary tests.
  - `attribute/2`: the profile item constructor.
- **validate_props** (tests only): `run_props/1`, `prop_totality/3`, `prop_determinism/3`, `prop_citation_complete/3`, `prop_missing_key_coverage/3`.
- **Deliberately NOT imported:**
  - `kit/query_combinators`: its `not_met/1` export shadows the bare STATUS atom `not_met`, and its dict-based `what_if/5` does not fit attribute lists.
  - `library(datetime)`, `kit/deadline_lib`, `currency_vocab` and `country`: no dates, money or country codes are in the profile.
- **Family backbone `_common`:** none advertised for classification orders of this shape. The Kleene leaf, the descent and the input checker are local, with kit-gap notes in NOTES.md.

## Package layout (unchanged; what each scaffold file holds)

- **kernel.clausal:** the shared floor only. With ONE determination slice there is NO predicate shared between slices, so nothing domain-specific moves here. It keeps the scaffold's module declaration and re-exports the result constructors listed in the input contract:
  - `definition_answer/3`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`
  - `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `cross_reference_unresolved/2`, `resolution/2`
  - `inputs_relied_on/1`, `provenance/2`, `outside_fact/2`, `attested/2`, `attestation/4`, `url/2`, `document/2`
- **citations.clausal:**
  - `citation_vocabulary/1`: the ordered list above.
  - `citation_text(CitationKey, PinnedUnit)` rows binding each key to its unit of 02016R0679-20160504.
  - The lexicon row for `union_or_member_state_law_providing_for_controller`.
- **parameters.clausal:** no statutory figures. It holds only the pin metadata:
  ```
  pinned_text(02016R0679-20160504, in force 2016-05-04, corrigendum 2018)
  ```
  The pin is held as atoms. There is no `constant_value`.
- **gdpr_common_definitions_roles_and_establishments.clausal:** the one slice (below).
- **queries.clausal:** the facade predicates `decide_.../2`, `..._status/2`, `..._checklist/2` and `..._what_if/4`. Each delegates to the slice and folds the ground verdict into the clause head (C17).
- **fixtures.clausal:** the worked profiles below, and the others listed in the slice section.
- **Package facade:** re-exports the eleven relations, `roles_and_establishments_outside_facts/2`, the input check and the four facade predicates.

## Slice: gdpr_common_definitions_roles_and_establishments.clausal

### Value facts this slice owns (no numeric thresholds exist)

- **`root_exports_key_order/1`:** the 26 keys in the table order.
- **`contract_key(Key, Type)`:** Type is one of `judgement`, `crisp`, `role`, `outside_fact`.
  - `judgement_value/1`: `true`, `false`, `unsure`.
  - `crisp_value/1`: `true`, `false`.
  - `role_value/1`: `controller`, `processor`.
- **`outside_fact_row(Key, Citation, Target, Inputs, Precedence, Fetcher)`:** a single row.
  ```
  outside_fact_row(
      party_provided_for_as_controller_by_law,
      eu_reg_2016_679_art_4_7,
      union_or_member_state_law_providing_for_controller,
      [party_determines_purposes_and_means, purposes_and_means_determined_by_law],
      [attested, fetched],
      none).
  ```
  Only `attested` is read today.
- **`referral_row(RowName, Input, Citation, Inputs)`:** one row per judgement key. PAIRS are the present keys of Inputs, in root_exports order.

  | row | input | citation | inputs |
  |-----|-------|----------|--------|
  | `personal_data` | `data_are_personal_data` | `eu_reg_2016_679_art_4_1` | `data_are_personal_data` |
  | `controller_determines_purposes_and_means` | `party_determines_purposes_and_means` | `eu_reg_2016_679_art_4_7` | `party_determines_purposes_and_means`, `purposes_and_means_determined_by_law`, `party_provided_for_as_controller_by_law` |
  | `processor_on_behalf_of_controller` | `party_processes_on_behalf_of_controller` | `eu_reg_2016_679_art_4_8` | `party_processes_on_behalf_of_controller` |
  | `genetic_characteristics` | `data_relate_to_genetic_characteristics_giving_unique_information` | `eu_reg_2016_679_art_4_13` | `data_are_personal_data`, `data_relate_to_genetic_characteristics_giving_unique_information` |
  | `biometric_technical_processing` | `data_result_from_technical_processing_allowing_unique_identification` | `eu_reg_2016_679_art_4_14` | `data_are_personal_data`, `data_result_from_technical_processing_allowing_unique_identification` |
  | `health_status` | `data_relate_to_health_and_reveal_health_status` | `eu_reg_2016_679_art_4_15` | `data_are_personal_data`, `data_relate_to_health_and_reveal_health_status` |
  | `main_establishment_power_to_implement` | `other_establishment_can_have_decisions_implemented` | `eu_reg_2016_679_art_4_16_a` | `decisions_taken_in_other_union_establishment`, `other_establishment_can_have_decisions_implemented` |
  | `economic_activity` | `entity_engaged_in_economic_activity` | `eu_reg_2016_679_art_4_18` | `entity_is_person_partnership_or_association`, `entity_engaged_in_economic_activity` |
  | `controlling_and_controlled_undertakings` | `controlling_undertaking_and_controlled_undertakings` | `eu_reg_2016_679_art_4_19` | `controlling_undertaking_and_controlled_undertakings` |
  | `supervisory_authority_substantial_effect` | `data_subjects_in_authority_member_state_substantially_affected` | `eu_reg_2016_679_art_4_22_b` | `party_established_in_authority_member_state`, `data_subjects_in_authority_member_state_substantially_affected`, `complaint_lodged_with_authority` |
  | `cross_border_several_establishments` | `processing_in_context_of_establishments_in_more_than_one_member_state` | `eu_reg_2016_679_art_4_23_a` | the three 4(23) judgements (21, 22, 23) |
  | `cross_border_single_establishment` | `processing_in_context_of_single_union_establishment` | `eu_reg_2016_679_art_4_23_b` | the three 4(23) judgements |
  | `cross_border_substantial_effect` | `substantially_affects_data_subjects_in_more_than_one_member_state` | `eu_reg_2016_679_art_4_23_b` | the three 4(23) judgements |
  | `objection_significance_of_risks` | `objection_demonstrates_significance_of_risks` | `eu_reg_2016_679_art_4_24` | `objection_to_draft_decision`, `objection_concerns_infringement_or_envisaged_action`, `objection_demonstrates_significance_of_risks` |

  Q16 governs the absence of `established_in_more_than_one_member_state` from the 4(23) rows and of `central_administration_in_union` from the 4(16) row.
- **`relation_formula(RelationName, Formula)`:** for the ten formula relations, built from these nodes:
  - leaf nodes `crisp(Key)`, `judgement(Key)` and `outside(Key)`;
  - combining nodes `and(Children)` and `or(Ways)`;
  - each way written `way(GroundAtom, Formula)` in order, so the GROUND of a met OR is the first way MET.
- **`relation_citation(RelationName, PointKey)`.**
- **`ground_citation(RelationName, GroundAtom, LetteredKey)`:** for point_a/b/c of 4(22) and 4(23).
- **`leaf_citation(RelationName, Key, CitationKey)`:** used by the checklist.
  - 4(23)(a) leaves cite `_23_a` and 4(23)(b) leaves cite `_23_b`.
  - The 4(22) leaves cite `_22_a`, `_22_b` and `_22_c`.
  - `decisions_taken_in_other_union_establishment` and `other_establishment_can_have_decisions_implemented` cite `_16_a`.
  - `processor_subject_to_specific_obligations` cites `_16_b`.
  - `central_administration_in_union` cites `_16_a` or `_16_b` by `party_role`.
  - `party_role` and `established_in_more_than_one_member_state` cite `_16` in main_establishment.
  - `data_are_personal_data` cites `_4_1`.
  - Every other leaf cites its relation's point.
- **`verdict_vocabulary(RelationName, GroundAtoms)`:** as listed above.
- **`deferred_set/1`:**
  - `deferred(eu_reg_2016_679_art_4_17, not_formalized)`
  - `deferred(eu_reg_2016_679_art_4_20, in_sibling(gdpr_binding_corporate_rules, binding_corporate_rules_definition/3))`, amended 2026-11-18
  - `deferred(eu_reg_2016_679_art_4_21, not_formalized)`
  - the sibling points of gdpr-common-definitions-data-and-processing as `in_sibling`

### Rules / requirements

1. **Input check first** (`gdpr_common_definitions_roles_and_establishments_input_problems/2`).
   - An unbound profile, a non-list, or an item that is not `attribute(Key, Value)` with Key ground or an unbound variable gives `[wrong_type(profile)]`.
   - Otherwise, for each contract key in root_exports order:
     - `duplicate_key(Key)` if it occurs more than once (counted by `==`; values not read);
     - else `wrong_type(Key)` if its present value is outside its type.
   - Then `unknown_key(Key)` once per distinct non-contract key, in first-occurrence order. An unbound key is reported as that same variable, once per distinct variable by `==`, and its value is not checked.
   - Absence is never a problem.
   - When Problems is non-empty:
     - every relation gives `definition_answer(input_problems(Problems), none, [])`;
     - the outside-facts report gives `input_problems(Problems)`.
2. **Leaf evaluation** `leaf_value(Profile, Leaf, Value)`: three disjoint clauses per leaf kind, no cut.
   - crisp or judgement key:
     - absent gives `open_by_absence`;
     - `true` gives `met`;
     - `false` gives `unmet`;
     - `unsure` gives `open_by_judgement` (judgement only).
   - outside fact:
     - absent gives `open_by_outside_fact`;
     - `attested(true, _)` gives `met`;
     - `attested(false, _)` gives `unmet`.
3. **Node evaluation** with strong Kleene through `and_status/2` and `or_status/2` on the met/unmet/open projection.
4. **The descent** `descend(Profile, Formula, AbsentKeys, AbsentOutsideFacts, UnsureJudgements)`:
   - It enters only OPEN nodes.
   - Inside an open AND every child is MET or OPEN, and only the OPEN children are entered.
   - Inside an open OR, UNMET children are skipped.
   - The three lists are deduplicated and sorted into root_exports order.
5. **Status selection** (ordered, mutually exclusive clauses, ground in the head):
   1. MET gives `met` with the way's GROUND.
   2. UNMET gives `not_met` with GROUND `none`.
   3. OPEN with AbsentKeys non-empty gives `indeterminate(AbsentKeys)`.
   4. Else, an absent outside fact gives:
      ```
      needs_legal_review(
          cross_reference_unresolved(cite(Citation), cite(Target)),
          [resolution(cite(Target), not_attempted), inputs_relied_on(Pairs)])
      ```
   5. Else, for the first unsure judgement Input:
      ```
      needs_legal_review(
          open_textured(Input, cite(Citation)),
          [inputs_relied_on(Pairs)])
      ```
   - The first-of selections are `once/1` over a ground, ordered list.
6. **Citations:**
   - met, not_met and indeterminate give the relation point, plus a lettered GROUND key, plus `_16_a` or `_16_b` by `party_role` for main_establishment;
   - open_textured gives `[cite(Citation)]`;
   - cross_reference_unresolved gives `[cite(Citation), cite(Target)]`.
   - All are in citation_vocabulary order, with the TARGET last.
7. **Main establishment procedure** (M = `established_in_more_than_one_member_state`):
   - **Step 1:**
     - M `false` gives `not_met`, GROUND `not_established_in_more_than_one_member_state`, whatever `party_role` is.
     - Else, if M or `party_role` is absent, the answer is `indeterminate` of the absent ones, in the order `[party_role, established_in_more_than_one_member_state]`.
   - **Controller.** E = `decisions_taken_in_other_union_establishment` AND `other_establishment_can_have_decisions_implemented`.
     - The DEFAULT rule names `central_administration`. It is used only when `not_defeated(central_administration, Profile, main_establishment_defeater)` holds; the defeater holds when E is MET. The defeater test is a guarded `once/1`.
     - E MET gives `met`, `establishment_taking_decisions`.
     - E UNMET: `central_administration_in_union` `true` gives `met`, `central_administration`; `false` gives `not_met`, `no_main_establishment_identified`; absent gives `indeterminate([central_administration_in_union])`.
     - E OPEN, with decisions `true`, power `unsure` and `central_administration_in_union` absent, gives `indeterminate([central_administration_in_union])` (reading 13).
     - Otherwise E OPEN gives the status of E by the descent, with the referral row `main_establishment_power_to_implement`.
     - The controller path never reads `processor_subject_to_specific_obligations`.
   - **Processor:**
     - `central_administration_in_union` `true` gives `met`, `central_administration`.
     - `central_administration_in_union` absent gives `indeterminate([central_administration_in_union])`.
     - `central_administration_in_union` `false` reads `processor_subject_to_specific_obligations`: `true` gives `met`, `establishment_of_main_processing_activities`; `false` gives `not_met`, `no_main_establishment_identified`; absent gives `indeterminate([processor_subject_to_specific_obligations])`.
     - The processor path never reads the two decision keys.
8. **Isolation (reading 1).** Each relation reads only the keys of its formula or procedure and of its referral rows' Inputs.

### Verdict atoms of this slice

- STATUS: `met`, `not_met`, `indeterminate/1`, `needs_legal_review/2`, `input_problems/1`.
- GROUND: the verdict_vocabulary above.
- ElementStatus (checklist): `met`, `unmet`, `open_by_absence`, `open_by_judgement`, `open_by_outside_fact`.

### Shared with another slice (belongs in kernel.clausal)

None. This is the only determination slice; the result constructors stay in the kernel floor as scaffolded.

### Worked expectations (become fixtures and per-rule tests)

Each case gives the relation, the profile and the expected answer.

- **party_is_controller.**
  - Profile:
    ```
    [attribute(party_determines_purposes_and_means, unsure),
     attribute(purposes_and_means_determined_by_law, true)]
    ```
  - Expected answer:
    ```
    definition_answer(
        needs_legal_review(
            cross_reference_unresolved(
                cite(eu_reg_2016_679_art_4_7),
                cite(union_or_member_state_law_providing_for_controller)),
            [resolution(
                 cite(union_or_member_state_law_providing_for_controller),
                 not_attempted),
             inputs_relied_on(
                 [party_determines_purposes_and_means-unsure,
                  purposes_and_means_determined_by_law-true])]),
        none,
        [cite(eu_reg_2016_679_art_4_7),
         cite(union_or_member_state_law_providing_for_controller)])
    ```
- **party_is_controller.**
  - Profile:
    ```
    [attribute(party_determines_purposes_and_means, false),
     attribute(purposes_and_means_determined_by_law, false)]
    ```
  - Expected answer:
    ```
    definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_7)])
    ```
- **genetic_data.**
  - Profile:
    ```
    [attribute(data_are_personal_data, unsure),
     attribute(data_relate_to_genetic_characteristics_giving_unique_information, unsure)]
    ```
  - Expected answer:
    ```
    definition_answer(
        needs_legal_review(
            open_textured(data_are_personal_data, cite(eu_reg_2016_679_art_4_1)),
            [inputs_relied_on([data_are_personal_data-unsure])]),
        none,
        [cite(eu_reg_2016_679_art_4_1)])
    ```
- **main_establishment.**
  - Profile:
    ```
    [attribute(party_role, controller),
     attribute(established_in_more_than_one_member_state, true),
     attribute(decisions_taken_in_other_union_establishment, true),
     attribute(other_establishment_can_have_decisions_implemented, unsure)]
    ```
  - Expected answer:
    ```
    definition_answer(
        indeterminate([central_administration_in_union]),
        none,
        [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])
    ```
- **main_establishment.**
  - Profile:
    ```
    [attribute(established_in_more_than_one_member_state, false)]
    ```
  - Expected answer:
    ```
    definition_answer(
        not_met,
        not_established_in_more_than_one_member_state,
        [cite(eu_reg_2016_679_art_4_16)])
    ```
- **supervisory_authority_concerned.**
  - Profile:
    ```
    [attribute(data_subjects_in_authority_member_state_substantially_affected, true)]
    ```
  - Expected answer:
    ```
    definition_answer(
        met,
        point_b,
        [cite(eu_reg_2016_679_art_4_22), cite(eu_reg_2016_679_art_4_22_b)])
    ```
    The absent point (a) is not named (reading 12).
- **cross_border_processing.**
  - Profile:
    ```
    [attribute(processing_in_context_of_establishments_in_more_than_one_member_state, true)]
    ```
  - Expected answer:
    ```
    definition_answer(
        indeterminate(
            [established_in_more_than_one_member_state,
             processing_in_context_of_single_union_establishment,
             substantially_affects_data_subjects_in_more_than_one_member_state]),
        none,
        [cite(eu_reg_2016_679_art_4_23)])
    ```
    This is the list-all rule.
- **Every relation.**
  - Profile:
    ```
    [attribute(party_role, unsure), attribute(colour, red), attribute(party_role, controller)]
    ```
  - Expected answer:
    ```
    definition_answer(
        input_problems([duplicate_key(party_role), unknown_key(colour)]),
        none,
        [])
    ```

### Tests (seven scaffolded modes, v2 manifest)

- **Per-rule unit tests:** one met, one not_met and one per open route for every relation and every main_establishment branch. Each negative test is paired with a positive test over the same case.
- **Fixture goldens:** fixtures.clausal against fixture_expected.
- **Property runs** (validate_props):
  - totality and determinism (exactly one solution, counted with `findall` and `length/2`);
  - citation completeness (every checklist item has `cite/1`; every CITATIONS item is `cite/1` in the vocabulary);
  - missing-key coverage.
- **Isolation tests:** adding any well-formed key a relation does not read leaves its answer unchanged.
- **Input-check tests:**
  - unbound profile;
  - non-list;
  - unbound key repeated;
  - compound non-ground key;
  - `attested(unsure, ...)`;
  - duplicate with equal values.
- **what_if round-trips.**
- **Mutation tests:** a flipped AND/OR, a swapped precedence, a reordered MISSING_KEYS.
