# SIGNATURE — eu/ai_act/conformity_marking_registration

## Public query surface

The package exports the nine contract predicates of INTERFACE - THE CALLED CONTRACT, the input check, and the scaffold facade:

- `decide_conformity_marking_registration/2`
- `conformity_marking_registration_status/2`
- `conformity_marking_registration_checklist/2`
- `conformity_marking_registration_what_if/4`
- fixtures

The facade delegates to the contract predicates and adds no rule.

**Totality.** Every public predicate yields EXACTLY ONE solution for every input term: it never fails, never raises, and never yields twice. Single-solution-ness is achieved cut-free. Each ladder is a sequence of disjoint, ordered step clauses, and each later step is guarded by `\+` on the earlier-step tests (the defeaters). The status rule is computed by deterministic folds over ground completions. Where a search must pick the first witness, it is wrapped in a guarded `once/1` whose goal is ground on entry.

**Dates.** ASSESSMENT_DATE and PLACING_DATE are caller-supplied ground `date(Year, Month, Day)` terms. They are validated first: integers, Year from 1 to 9999, Month from 1 to 12, and Day from 1 to `month_last_day/3`. After validation they are converted to native `library(datetime)` date objects via `date/4` for every comparison and offset. The domain never compares the `date/3` compound by standard order and never uses arithmetic `<` on it.

## Verdict STATUS atoms

These replace the placeholders `required`, `permitted` and `not_applicable`.

### Common gate atoms

The four status queries over a profile use these:

- `not_applicable_on_date`
- `not_high_risk_under_annex_iii_or_section_a_of_annex_i` (not used by `registration_status/5`)
- `compliance_required_by_31_december_2030`
- `compliance_required_by_2_august_2030`
- `not_applicable_to_a_system_placed_before_the_application_day`

### Atoms specific to each query

| Query | Atoms |
|---|---|
| `conformity_assessment_procedure/4` | `procedure_of_the_union_harmonisation_legislation`, `procedure_of_the_union_harmonisation_legislation_with_the_option_without_a_third_party`, `procedure_of_the_union_harmonisation_legislation_with_third_party_assessment`, `choice_of_internal_control_under_annex_vi_or_notified_body_procedure_under_annex_vii`, `choice_of_annex_vi_or_annex_vii_with_annex_vii_for_the_restricted_part`, `notified_body_procedure_under_annex_vii`, `internal_control_under_annex_vi` |
| `annex_vii_notified_body/4` | `article_43_1_not_applicable`, `market_surveillance_authority_acts_as_notified_body`, `notified_body_of_the_providers_choice` |
| `new_conformity_assessment_status/4` | `no_previous_conformity_assessment`, `new_conformity_assessment_required`, `new_conformity_assessment_not_required` |
| `declaration_of_conformity_status/4` | `single_declaration_for_all_applicable_union_law`, `declaration_under_this_regulation` |
| `declaration_keeping_status/4` | `declaration_to_be_kept`, `keeping_period_ended` (the only two; no gate atoms) |
| `ce_marking_status/5` | `marking_element_required`, `marking_element_not_required` |
| `registration_status/5` | `no_registration_duty`, `registration_in_the_eu_database`, `registration_in_the_secure_non_public_section_of_the_eu_database`, `registration_at_national_level` |

### Not-final status compounds

Each has CITATIONS `[]`:

- `input_problems(PROBLEMS)`
- `indeterminate([KEY])`
- `needs_legal_review(open_textured(KEY, cite(CITATION_KEY)), [inputs_relied_on(PAIRS)])`, optionally followed by a `provenance(CLAUSE, CITATIONS)` element.

The bare atom `indeterminate` is never written.

### Exported result constructors

These are never called as queries: `date/3`, `indeterminate/1`, `needs_legal_review/2`, `open_textured/2`, `inputs_relied_on/1`, `provenance/2`, `input_problems/1`, `unknown_key/1`, `wrong_type/1`, `duplicate_key/1`.

### Argument atoms

- **ELEMENT** (5): `digital_ce_marking`, `ce_marking_affixed_to_the_system`, `ce_marking_affixed_to_the_packaging_or_accompanying_documentation`, `identification_number_of_the_notified_body`, `indication_of_the_other_union_law`.
- **REGISTRANT** (2): `provider`, `deployer`.
- **ITEM_LIST** (11): `annex_vi_internal_control`, `annex_vii_quality_management_system_application`, `annex_vii_technical_documentation_application`, `annex_viii_section_a`, `annex_viii_section_b`, `annex_viii_section_c`, `annex_ix`, `annex_viii_section_a_secure_section`, `annex_viii_section_b_secure_section`, `annex_viii_section_c_secure_section`, `annex_ix_secure_section`.

## Profile keys

There are twenty keys. Their order below is the order of `root_exports` and of `input_contract`, and it is also the decision order. No key is numeric, so no unit suffix is needed. Dates are arguments, not keys.

| # | Key | Type |
|---|---|---|
| 1 | `annex_iii_point` | enum (`not_listed_in_annex_iii`, `annex_iii_point_1` … `annex_iii_point_8`) |
| 2 | `provider_concluded_under_article_6_3_that_the_system_is_not_high_risk` | crisp |
| 3 | `covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i` | crisp |
| 4 | `component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027` | crisp |
| 5 | `placed_on_the_market_or_put_into_service_before_the_application_day` | crisp |
| 6 | `significant_changes_in_design_from_the_application_day` | judgement |
| 7 | `intended_to_be_used_by_public_authorities` | judgement |
| 8 | `harmonised_standards_or_common_specifications_applied_in_full` | crisp |
| 9 | `applied_harmonised_standard_published_with_a_restriction` | crisp |
| 10 | `harmonisation_legislation_offers_an_option_without_third_party_conformity_assessment` | crisp |
| 11 | `intended_to_be_put_into_service_by_law_enforcement_immigration_or_asylum_authorities_or_union_institutions_bodies_offices_or_agencies` | judgement |
| 12 | `already_subject_to_a_conformity_assessment_procedure` | crisp |
| 13 | `change_pre_determined_for_a_system_that_continues_to_learn` | crisp |
| 14 | `substantial_modification` | judgement |
| 15 | `other_union_harmonisation_legislation_requires_an_eu_declaration_of_conformity` | crisp |
| 16 | `provided_digitally` | crisp |
| 17 | `affixing_to_the_system_possible_and_warranted` | judgement |
| 18 | `notified_body_involved_in_the_conformity_assessment` | crisp |
| 19 | `other_union_law_provides_for_affixing_the_ce_marking` | crisp |
| 20 | `deployer_is_a_public_authority_or_union_institution_body_office_or_agency_or_acts_on_their_behalf` | crisp |

Value types:

- **crisp**: the atoms `true` or `false`;
- **judgement**: `true`, `false` or `unsure`;
- **enum**: one of the nine atoms.

There are no `attested/2` wrappers. Python booleans and strings are never used.

### The query's keys

These are listed in decision order.

- **Shared by the profile queries**: keys 1 to 7. `registration_status/5` uses keys 1, 2 and 4 to 7, because it never reads key 3.
- `conformity_assessment_procedure/4`: 1 to 10.
- `annex_vii_notified_body/4`: 1 to 7 and 11.
- `new_conformity_assessment_status/4`: 1 to 7 and 12 to 14.
- `declaration_of_conformity_status/4`: 1 to 7 and 15.
- `ce_marking_status/5`: 1 to 7 and 16 to 19, the same for every ELEMENT.
- `registration_status/5`: 1, 2, 4, 5, 6, 7 and 20, the same for both REGISTRANTs.

### Referral rows

Each row reads `query: judgement key -> citation`. The `inputs` of a row are the judgement keys among that query's keys, in `root_exports` order.

- **Every profile query**:
  - `significant_changes_in_design_from_the_application_day` -> `eu_reg_2024_1689_art_111_2`
  - `intended_to_be_used_by_public_authorities` -> `eu_reg_2024_1689_art_111_2`
- `annex_vii_notified_body/4`:
  - `intended_to_be_put_into_service_by_law_enforcement_immigration_or_asylum_authorities_or_union_institutions_bodies_offices_or_agencies` -> `eu_reg_2024_1689_art_43_1`
- `new_conformity_assessment_status/4`:
  - `substantial_modification` -> `eu_reg_2024_1689_art_3_23`
- `ce_marking_status/5`:
  - `affixing_to_the_system_possible_and_warranted` -> `eu_reg_2024_1689_art_48_3`

## Citation-key atoms

These are canonical lexicon atoms (`_lexicon/citations.yaml`). Never shorten them. Each is written as `cite(KEY)`.

### Articles

- **Art 3**: `eu_reg_2024_1689_art_3_23`.
- **Art 43(1)**:
  - `eu_reg_2024_1689_art_43_1`
  - `eu_reg_2024_1689_art_43_1_first_subparagraph_a`
  - `eu_reg_2024_1689_art_43_1_first_subparagraph_b`
  - `eu_reg_2024_1689_art_43_1_second_subparagraph_a`
  - `eu_reg_2024_1689_art_43_1_second_subparagraph_b`
  - `eu_reg_2024_1689_art_43_1_second_subparagraph_c`
  - `eu_reg_2024_1689_art_43_1_second_subparagraph_d`
- **Art 43(2) to (4)**: `eu_reg_2024_1689_art_43_2`, `eu_reg_2024_1689_art_43_3`, `eu_reg_2024_1689_art_43_4`.
- **Art 47**: `eu_reg_2024_1689_art_47_1`, `eu_reg_2024_1689_art_47_3`.
- **Art 48**: `eu_reg_2024_1689_art_48_1`, `eu_reg_2024_1689_art_48_2`, `eu_reg_2024_1689_art_48_3`, `eu_reg_2024_1689_art_48_4`, `eu_reg_2024_1689_art_48_5`.
- **Art 49**:
  - `eu_reg_2024_1689_art_49_1`, `eu_reg_2024_1689_art_49_2`, `eu_reg_2024_1689_art_49_3`
  - `eu_reg_2024_1689_art_49_4`, `eu_reg_2024_1689_art_49_4_a`, `eu_reg_2024_1689_art_49_4_b`, `eu_reg_2024_1689_art_49_4_c`, `eu_reg_2024_1689_art_49_4_d`
  - `eu_reg_2024_1689_art_49_5`
- **Art 111**: `eu_reg_2024_1689_art_111_1`, `eu_reg_2024_1689_art_111_2`.
- **Art 113**: `eu_reg_2024_1689_art_113`, `eu_reg_2024_1689_art_113_c`, `eu_reg_2024_1689_art_113_c_i`, `eu_reg_2024_1689_art_113_c_ii`.

### Annexes VI and VII

- **Annex VI**: `eu_reg_2024_1689_annex_vi`, `eu_reg_2024_1689_annex_vi_1`, `eu_reg_2024_1689_annex_vi_2`, `eu_reg_2024_1689_annex_vi_3`, `eu_reg_2024_1689_annex_vi_4`.
- **Annex VII**: `eu_reg_2024_1689_annex_vii`, `eu_reg_2024_1689_annex_vii_1`.
- **Annex VII, point 3.1**: `eu_reg_2024_1689_annex_vii_3_1` and `eu_reg_2024_1689_annex_vii_3_1_a` … `eu_reg_2024_1689_annex_vii_3_1_f`.
- **Annex VII, point 4.2**: `eu_reg_2024_1689_annex_vii_4_2` and `eu_reg_2024_1689_annex_vii_4_2_a` … `eu_reg_2024_1689_annex_vii_4_2_c`.

### Annexes VIII and IX

- **Annex VIII**: `eu_reg_2024_1689_annex_viii`.
- **Annex VIII, Section A**: `eu_reg_2024_1689_annex_viii_section_a` and `eu_reg_2024_1689_annex_viii_section_a_1` … `eu_reg_2024_1689_annex_viii_section_a_13`.
- **Annex VIII, Section B**: `eu_reg_2024_1689_annex_viii_section_b` and `eu_reg_2024_1689_annex_viii_section_b_1` … `eu_reg_2024_1689_annex_viii_section_b_6`, plus `eu_reg_2024_1689_annex_viii_section_b_8`. There is no `_7` or `_9`.
- **Annex VIII, Section C**: `eu_reg_2024_1689_annex_viii_section_c` and `eu_reg_2024_1689_annex_viii_section_c_1` … `eu_reg_2024_1689_annex_viii_section_c_5`.
- **Annex IX**: `eu_reg_2024_1689_annex_ix` and `eu_reg_2024_1689_annex_ix_1` … `eu_reg_2024_1689_annex_ix_5`.

## Public predicates

Each line gives the predicate, its description and its citations.

### Contract predicates

- `conformity_assessment_procedure(Profile, AssessmentDate, Result, Citations)`: the procedure Art 43(1) to (3) gives the system. Status query #3 and obligation query #14. Ladder steps (0) to (13). Cites Art 43(1), (2) and (3), Annex VI, Annex VII, Art 111 and Art 113(c).
- `annex_vii_notified_body(Profile, AssessmentDate, Result, Citations)`: the notified body for Annex VII. Steps (0) to (9). Cites Art 43(1), third subparagraph.
- `new_conformity_assessment_status(Profile, AssessmentDate, Result, Citations)`: whether a new conformity assessment is needed. Steps (0) to (10). Cites Art 43(4) and Art 3(23).
- `declaration_of_conformity_status(Profile, AssessmentDate, Result, Citations)`: which declaration is required. Steps (0) to (8). Cites Art 47(1) and (3).
- `declaration_keeping_status(PlacingDate, AssessmentDate, Result, Citations)`: whether the declaration is still kept. Deadline query #15. THE END DAY is the anniversary ten years on, clamped from 29 February to 28 February, and inclusive. Steps (0) to (2). Cites Art 47(1).
- `ce_marking_status(Profile, Element, AssessmentDate, Result, Citations)`: whether one CE-marking element is required. Obligation query #14. Steps (0) to (8). Cites Art 48(1) to (5).
- `registration_status(Profile, Registrant, AssessmentDate, Result, Citations)`: which registration applies. Obligation query #14. Steps (0), (1), (P2) to (P11) and (E2) to (E7). Cites Art 49(1) to (5) and Art 111(1), (2).
- `listed_items(ItemList, Items, Citations)`: the item list in Annex or Art 49(4) order. Factual lookup #1. Cites Annexes VI, VII, VIII and IX and Art 49(4)(a) to (d).
- `conformity_marking_registration_input_problems(Profile, Problems)`: THE INPUT CHECK. Problems is a bare flat list, in this order: `duplicate_key/1` or `wrong_type/1` for each contract key in key order, then `unknown_key/1` in order of first occurrence. A profile that is not an attribute list gives `[wrong_type(profile)]`. No citation.

### Item atoms of listed_items/3 (pinned names)

The 36 item atoms below are pinned by the order and spelled exactly. They are BARE ATOMS carried in the ITEMS list of `listed_items/3`; no predicate of these names is defined. Each line is written in the call form `item_atom(ItemList, Point)`, where the arguments name the list(s) that carry the atom and the point it stands for. Order inside each list is the Annex order (scored).

**Annex VI (list `annex_vi_internal_control`)**

- `verification_of_the_quality_management_system_against_article_17(ItemList, Point)`: Annex VI point 2, the provider verifies the quality management system against Art 17; list `annex_vi_internal_control`. Cites `eu_reg_2024_1689_annex_vi_2`.
- `examination_of_the_technical_documentation_against_the_essential_requirements(ItemList, Point)`: Annex VI point 3, the provider examines the technical documentation against Chapter III, Section 2; list `annex_vi_internal_control`. Cites `eu_reg_2024_1689_annex_vi_3`.
- `verification_of_the_consistency_of_design_development_and_post_market_monitoring_with_the_technical_documentation(ItemList, Point)`: Annex VI point 4, design, development and post-market monitoring (Art 72) consistent with the technical documentation; list `annex_vi_internal_control`. Cites `eu_reg_2024_1689_annex_vi_4`.

**Annex VII, point 3.1 (list `annex_vii_quality_management_system_application`) and point 4.2 (list `annex_vii_technical_documentation_application`)**

- `name_and_address_of_the_provider_and_of_any_authorised_representative_lodging_the_application(ItemList, Point)`: Annex VII point 3.1(a); list `annex_vii_quality_management_system_application`. Cites `eu_reg_2024_1689_annex_vii_3_1_a`.
- `list_of_ai_systems_covered_by_the_quality_management_system(ItemList, Point)`: Annex VII point 3.1(b); list `annex_vii_quality_management_system_application`. Cites `eu_reg_2024_1689_annex_vii_3_1_b`.
- `technical_documentation_for_each_ai_system_covered(ItemList, Point)`: Annex VII point 3.1(c); list `annex_vii_quality_management_system_application`. Cites `eu_reg_2024_1689_annex_vii_3_1_c`.
- `documentation_of_the_quality_management_system(ItemList, Point)`: Annex VII point 3.1(d), covering all aspects of Art 17; list `annex_vii_quality_management_system_application`. Cites `eu_reg_2024_1689_annex_vii_3_1_d`.
- `description_of_the_procedures_keeping_the_quality_management_system_adequate_and_effective(ItemList, Point)`: Annex VII point 3.1(e); list `annex_vii_quality_management_system_application`. Cites `eu_reg_2024_1689_annex_vii_3_1_e`.
- `written_declaration_that_the_application_has_not_been_lodged_with_another_notified_body(ItemList, Point)`: Annex VII point 3.1(f) and point 4.2(b) (same words, one shared atom, Q20); lists `annex_vii_quality_management_system_application` and `annex_vii_technical_documentation_application`. Cites `eu_reg_2024_1689_annex_vii_3_1_f`, `eu_reg_2024_1689_annex_vii_4_2_b`.
- `name_and_address_of_the_provider(ItemList, Point)`: Annex VII point 4.2(a); list `annex_vii_technical_documentation_application`. Cites `eu_reg_2024_1689_annex_vii_4_2_a`.
- `technical_documentation_referred_to_in_annex_iv(ItemList, Point)`: Annex VII point 4.2(c); list `annex_vii_technical_documentation_application`. Cites `eu_reg_2024_1689_annex_vii_4_2_c`.

**Annex VIII, Section A (list `annex_viii_section_a`; secure list `annex_viii_section_a_secure_section`) and Section B (list `annex_viii_section_b`; secure list `annex_viii_section_b_secure_section`)**

- `name_address_and_contact_details_of_the_provider(ItemList, Point)`: Section A point 1 and Section B point 1 (shared atom); lists `annex_viii_section_a`, `annex_viii_section_b` and both secure lists. Cites `eu_reg_2024_1689_annex_viii_section_a_1`, `eu_reg_2024_1689_annex_viii_section_b_1`.
- `name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider(ItemList, Point)`: Section A point 2 and Section B point 2; lists `annex_viii_section_a`, `annex_viii_section_b` and both secure lists. Cites `eu_reg_2024_1689_annex_viii_section_a_2`, `eu_reg_2024_1689_annex_viii_section_b_2`.
- `name_address_and_contact_details_of_the_authorised_representative(ItemList, Point)`: Section A point 3 and Section B point 3; lists `annex_viii_section_a`, `annex_viii_section_b` and both secure lists. Cites `eu_reg_2024_1689_annex_viii_section_a_3`, `eu_reg_2024_1689_annex_viii_section_b_3`.
- `trade_name_and_unambiguous_reference_for_identification_and_traceability(ItemList, Point)`: Section A point 4 and Section B point 4; lists `annex_viii_section_a`, `annex_viii_section_b` and both secure lists. Cites `eu_reg_2024_1689_annex_viii_section_a_4`, `eu_reg_2024_1689_annex_viii_section_b_4`.
- `description_of_the_intended_purpose_and_of_the_components_and_functions(ItemList, Point)`: Section A point 5; lists `annex_viii_section_a`, `annex_viii_section_a_secure_section`. Cites `eu_reg_2024_1689_annex_viii_section_a_5`.
- `description_of_the_information_used_and_of_the_operating_logic(ItemList, Point)`: Section A point 6 (excluded from the secure list by Art 49(4)(a)); list `annex_viii_section_a`. Cites `eu_reg_2024_1689_annex_viii_section_a_6`.
- `status_of_the_ai_system(ItemList, Point)`: Section A point 7 and Section B point 8 (shared atom); lists `annex_viii_section_a`, `annex_viii_section_b` and both secure lists. Cites `eu_reg_2024_1689_annex_viii_section_a_7`, `eu_reg_2024_1689_annex_viii_section_b_8`.
- `type_number_and_expiry_date_of_the_certificate_and_name_or_number_of_the_notified_body(ItemList, Point)`: Section A point 8; list `annex_viii_section_a`. Cites `eu_reg_2024_1689_annex_viii_section_a_8`.
- `scanned_copy_of_the_certificate(ItemList, Point)`: Section A point 9; list `annex_viii_section_a`. Cites `eu_reg_2024_1689_annex_viii_section_a_9`.
- `member_states_where_placed_on_the_market_put_into_service_or_made_available(ItemList, Point)`: Section A point 10; lists `annex_viii_section_a`, `annex_viii_section_a_secure_section`. Cites `eu_reg_2024_1689_annex_viii_section_a_10`.
- `copy_of_the_eu_declaration_of_conformity(ItemList, Point)`: Section A point 11 (the declaration of Art 47); list `annex_viii_section_a`. Cites `eu_reg_2024_1689_annex_viii_section_a_11`.
- `electronic_instructions_for_use(ItemList, Point)`: Section A point 12 (its exception for points 1, 6 and 7 not formalised); list `annex_viii_section_a`. Cites `eu_reg_2024_1689_annex_viii_section_a_12`.
- `url_for_additional_information(ItemList, Point)`: Section A point 13 ('optional' not formalised); list `annex_viii_section_a`. Cites `eu_reg_2024_1689_annex_viii_section_a_13`.
- `description_of_the_intended_purpose(ItemList, Point)`: Section B point 5; lists `annex_viii_section_b`, `annex_viii_section_b_secure_section`. Cites `eu_reg_2024_1689_annex_viii_section_b_5`.
- `conditions_under_article_6_3_on_which_the_system_is_considered_not_high_risk(ItemList, Point)`: Section B point 6; list `annex_viii_section_b`. Cites `eu_reg_2024_1689_annex_viii_section_b_6`.

**Annex VIII, Section C (list `annex_viii_section_c`; secure list `annex_viii_section_c_secure_section`)**

- `name_address_and_contact_details_of_the_deployer(ItemList, Point)`: Section C point 1; lists `annex_viii_section_c`, `annex_viii_section_c_secure_section`. Cites `eu_reg_2024_1689_annex_viii_section_c_1`.
- `name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_deployer(ItemList, Point)`: Section C point 2; lists `annex_viii_section_c`, `annex_viii_section_c_secure_section`. Cites `eu_reg_2024_1689_annex_viii_section_c_2`.
- `url_of_the_providers_entry_in_the_eu_database(ItemList, Point)`: Section C point 3; lists `annex_viii_section_c`, `annex_viii_section_c_secure_section`. Cites `eu_reg_2024_1689_annex_viii_section_c_3`.
- `summary_of_the_findings_of_the_fundamental_rights_impact_assessment(ItemList, Point)`: Section C point 4 (the assessment of Art 27); list `annex_viii_section_c`. Cites `eu_reg_2024_1689_annex_viii_section_c_4`.
- `summary_of_the_data_protection_impact_assessment(ItemList, Point)`: Section C point 5 ('where applicable' not formalised); list `annex_viii_section_c`. Cites `eu_reg_2024_1689_annex_viii_section_c_5`.

**Annex IX (list `annex_ix`; secure list `annex_ix_secure_section`)**

- `union_wide_unique_single_identification_number_of_the_testing(ItemList, Point)`: Annex IX point 1; lists `annex_ix`, `annex_ix_secure_section`. Cites `eu_reg_2024_1689_annex_ix_1`.
- `name_and_contact_details_of_the_provider_and_of_the_deployers_involved_in_the_testing(ItemList, Point)`: Annex IX point 2; lists `annex_ix`, `annex_ix_secure_section`. Cites `eu_reg_2024_1689_annex_ix_2`.
- `brief_description_of_the_ai_system_and_of_its_intended_purpose(ItemList, Point)`: Annex IX point 3; lists `annex_ix`, `annex_ix_secure_section`. Cites `eu_reg_2024_1689_annex_ix_3`.
- `summary_of_the_main_characteristics_of_the_testing_plan(ItemList, Point)`: Annex IX point 4 (not in the secure list of Art 49(4)(d)); list `annex_ix`. Cites `eu_reg_2024_1689_annex_ix_4`.
- `information_on_suspension_or_termination_of_the_testing(ItemList, Point)`: Annex IX point 5; lists `annex_ix`, `annex_ix_secure_section`. Cites `eu_reg_2024_1689_annex_ix_5`.

### Facade predicates

These are scaffold names and are kept.

- `decide_conformity_marking_registration(Request, conformity_marking_registration_verdict(Status, Citations))`: dispatches a request term to the matching contract predicate and wraps its Result and Citations. The request terms are:
  - `query(conformity_assessment_procedure, Profile, AssessmentDate)`
  - `query(annex_vii_notified_body, Profile, AssessmentDate)`
  - `query(new_conformity_assessment_status, Profile, AssessmentDate)`
  - `query(declaration_of_conformity_status, Profile, AssessmentDate)`
  - `query(declaration_keeping_status, PlacingDate, AssessmentDate)`
  - `query(ce_marking_status, Profile, Element, AssessmentDate)`
  - `query(registration_status, Profile, Registrant, AssessmentDate)`

  An unknown request gives `input_problems([wrong_type(request)])` with `[]`. Citations are those of the delegate.
- `conformity_marking_registration_status(Request, Status)`: the Status projection of `decide_conformity_marking_registration/2`. One solution.
- `conformity_marking_registration_checklist(Request, Checklist)`: the justification query (#7). It returns the `assessment(Subject, Decision, Checklist)` checklist built with `formalize_lib:assess/6` over `requirement(RequirementId, Profile, Status, Citation)` rows. There is one row per test the ladder evaluated for the request, through the deciding step, and every item carries `cite(...)`. The rows are:
  - `application_date_reached`
  - `high_risk_classification`
  - `annex_i_application_date_reached`
  - `annex_x_transition_cleared`
  - `placed_before_application_day_transition_cleared`
  - `rule_specific_requirement`

  Labels are `labels(applies, indeterminate, does_not_apply)`. An unknown key gives `unknown([KEY])`; nothing is defaulted.
- `conformity_marking_registration_what_if(Request, Key, Value, Status)`: re-decides with `attribute(Key, Value)` set in the profile of Request, via `query_combinators:what_if/5` over `profile_set/3`. One solution.
- `conformity_marking_registration_fixture(Name, Request, ExpectedStatus, ExpectedCitations)`: the fixture facts, in `fixtures.clausal`. See the planned fixtures in the slice section.

## Planned reuse

These become the manifest `uses:`.

- **`formalize_lib`**:
  - `profile_get/3`, `profile_has/2` and `profile_lacks/2` for all profile reads (presence first, then value);
  - `profile_set/3` for completions and for what-if;
  - `assess/6`, `eval_requirements/4`, `item/3`, `unknown/1`, `labels/3` and `assessment/3` for the checklist;
  - `not_defeated/3` for the ordered-step defeaters;
  - `memberd/2` and `not_member/2`.
- **`kit/deadline_lib`**: `month_last_day/3` (calendar-day validity, and the 29 February clamp). `deadline_months_after/3` is deliberately NOT used: its semantics differ, see NOTES S3.
- **`library(datetime)`**: `date/4` construction of native date objects. `days_between/3` for strict before and after comparisons (positive, zero or negative day count).
- **`kit/query_combinators`**: `what_if/5`.
- **`validate_props`**, in tests:
  - `run_props/1`
  - `prop_totality/3` and `prop_determinism/3` (exactly one solution per query)
  - `prop_citation_complete/3`
  - `prop_boundary_coverage/2` (the dates 2027-12-01/02, 2028-08-01/02, 2030-08-01/02, 2030-12-30/31, and the END DAY boundaries)
  - `prop_missing_key_coverage/3`
- **`list_item/3`**, built in, for positional reads in the completion engine.
- **Not used**: `compliance_lib`, `rolling_window`, `currency_vocab`, `vat_category` and `country`. This domain has no money, VAT or country inputs.

## kernel.clausal — shared floor (only predicates SHARED across slices)

There is a single slice, so the kernel holds only the domain-neutral floor that the slice, queries and facade all use.

- **Key vocabulary.** `contract_key(Key, Type)` facts list the twenty keys in `root_exports` order, where Type is `crisp`, `judgement` or `enumeration(annex_iii_point)`. `annex_iii_point_value/1` holds the nine atoms.
- **Value typing.** `value_has_type(Type, Value)` accepts only bound atoms.
- **Date validation and comparison.**
  - `calendar_day_valid(Term)`: a ground `date(Y, M, D)`, integers, 1 =< Y =< 9999, 1 =< M =< 12, 1 =< D =< `month_last_day`.
  - `date_strictly_before(DateA, DateB)` and `date_strictly_after(DateA, DateB)`, via `date/4` objects and `days_between/3`.
- **Anniversary.** `anniversary_years_later(date(Y, M, D), Years, EndDate)` gives the same month and day; 29 February becomes 28 February when the target year has none.
- **Input check engine.** `profile_input_problems(Profile, Problems)` is used by `conformity_marking_registration_input_problems/2`. It is total and never raises: it guards with `is_list/1`, `var/1`, `ground/1` and `atom/1` before any unification.
- **The status rule engine.** `status_rule(LadderClosure, QueryKeys, Profile, Result, Citations)`:
  1. Collect the absent keys among QueryKeys, and the present `unsure` judgements.
  2. Enumerate completions as ground profiles. Each absent key ranges over its type's values; each unsure judgement ranges over `true` or `false`. The size is at most 9 × 2^10.
  3. Call the ladder on each completion, with `call/3` on the closure, to get an `answer(Result, SortedCitations)`.
  4. **(S1)** If all answers agree, return that answer.
  5. Otherwise compute, for each absent key, its witness pairs: completions that differ only in that key and have different answers, where citations are compared as sorted sets.
  6. Absent key K is **behind** absent key L when the witnesses of K give L a proper subset of L's values, while the witnesses of L give K every value of K.
  7. **(S2)** Return `indeterminate([K])` for the first absent key, in decision order, that matters and is behind no other absent key.
  8. **(S3)** Otherwise return `needs_legal_review(open_textured(J, cite(C)), [inputs_relied_on(PAIRS)])`. J is the first unsure judgement that matters. C comes from the slice's `referral_row/3`. PAIRS are the present judgement keys among QueryKeys as `KEY-VALUE`, in `root_exports` order, unsure ones included.

  The selection of the first key uses a guarded `once/1` over a ground ordered list. There is no cut and no `->`.
- **Citation set.** `citation_set(List, Set)` is `sort/2`.

## Slice: conformity_marking_registration.clausal

The slice is self-contained for every determination of the order.

### Statutory VALUE facts

These are owned here as `:- constant_value(...)` declarations, never inlined:

- `general_application_day`: `date(2026, 8, 2)`. Art 113, second paragraph; documented only, and it never answers (Q21).
- `annex_iii_application_day`: `date(2027, 12, 2)`. Art 113(c)(i); common step (1) and THE APPLICATION DAY.
- `annex_i_application_day`: `date(2028, 8, 2)`. Art 113(c)(ii); common step (3) and THE APPLICATION DAY.
- `annex_x_compliance_day`: `date(2030, 12, 31)`. Art 111(1); common step (4) and step (P3).
- `public_authority_compliance_day`: `date(2030, 8, 2)`. Art 111(2); common step (5).
- `annex_x_placing_cut_off_day`: `date(2027, 8, 2)`. Art 111(1). It is read only into the meaning of key 4 and is not computed.
- `declaration_keeping_period_years`: `10`. Art 47(1).

The slice also owns these facts:

- **Item lists.** `item_list(ItemList, Items, Citations)`, eleven facts, verbatim from INTERFACE - THE LIMBS: 36 item atoms in Annex order (named one by one under "Item atoms of listed_items/3" above), with Section B carrying no point 7 or point 9.
- **Element rows.** `element_row(Element, RequiredTestId, Citations)`, five facts.
- **Referral rows.** `referral_row(Query, JudgementKey, CitationKey)`, as in the referral table above.
- **Not-high-risk citations.** `not_high_risk_citations(Query, Citations)`, from the limbs.
- **Query keys.** `query_keys(Query, Keys)`, from the query's keys above.

### Named tests

These run over a complete profile:

- **`listed_test(P)`**: `annex_iii_point` is not `not_listed_in_annex_iii`.
- **`annex_iii_high_risk_test(P)`**: the listed test and key 2 false.
- **`high_risk_test(P)`**: the Annex III high-risk test, or key 3 true.
- **`secure_section_point_test(P)`**: the point is 1, 6 or 7.

### Common steps

`common_step(StepNumber, Query, Profile, Date, Result, Citations)` covers steps (1) to (6) of INTERFACE - THE LIMBS, with the dates read from the constants:

1. **Before 2 December 2027**: `not_applicable_on_date`, citing `[art_113, art_113_c, art_113_c_i]`.
2. **Not high-risk**: `not_high_risk_...`, with the query's not-high-risk citations.
3. **High-risk only under Section A, before 2 August 2028**: `not_applicable_on_date`, citing `[art_113, art_113_c, art_113_c_ii]`.
4. **Annex X component, before 31 December 2030**: `compliance_required_by_31_december_2030`, citing `[art_111_1]`.
5. **Not Annex X, placed before the application day, no significant change, public authorities, before 2 August 2030**: `compliance_required_by_2_august_2030`, citing `[art_111_2]`.
6. **As step (5) but not for public authorities**: `not_applicable_to_a_system_placed_before_the_application_day`, citing `[art_111_2]`.

### Ladders

These are complete-profile ladders, one per query. Each ground answer is folded into a clause head, with one clause per disjoint route (C17). Each later clause carries the negated guards of the earlier ones (the defeaters).

- **`procedure_ladder/4`** (steps (1) to (13)). After the common steps:
  - (7) to (9): the Section A routes, by the option key and the standards key;
  - (10) to (12): the point 1 routes (standards not in full; restricted standard; otherwise the choice);
  - (13): internal control for points 2 to 8.
- **`notified_body_ladder/4`**: common steps (1) to (3); (4) `article_43_1_not_applicable`; common steps (4) to (6); then (8) and (9), by key 11.
- **`new_assessment_ladder/4`**: the common steps; (7) key 12 false; (8) key 13 true; (9) key 14 true; (10) otherwise.
- **`declaration_ladder/4`**: the common steps; (7) key 15 true; (8) otherwise.
- **`ce_marking_ladder/5`**: the common steps; (7) and (8) by `element_row`. The required tests are:
  - `digital_ce_marking`: key 16 true;
  - `ce_marking_affixed_to_the_system`: key 16 false and key 17 true;
  - `ce_marking_affixed_to_the_packaging_or_accompanying_documentation`: key 16 false and key 17 false;
  - `identification_number_of_the_notified_body`: key 18 true;
  - `indication_of_the_other_union_law`: key 19 true.
- **`registration_ladder/5`**:
  - (1): before 2 December 2027;
  - provider: (P2) to (P11);
  - deployer: (E2) to (E7).
  - Key 3 is never read.

### Public wrappers

Each wrapper runs:

1. step (0): the profile problems, then the argument checks in the contract order (element or registrant, then assessment_date);
2. otherwise `status_rule/5` with the ladder closure and the query's keys.

`declaration_keeping_status/4` runs step (0) (placing_date, then assessment_date, including the added check that the assessment date is not before the placing date), then END DAY via `anniversary_years_later(PlacingDate, #declaration_keeping_period_years, EndDay)`. A day strictly after END DAY gives `keeping_period_ended`; otherwise the answer is `declaration_to_be_kept`. Both cite `[art_47_1]`.

`listed_items/3` answers from `item_list/3` when ItemList is a bound list atom. Otherwise it gives `input_problems([wrong_type(item_list)])` with `[]`.

### Checklist requirements

`requirement(RequirementId, Profile, Status, Citation)` has three exclusive clauses each: met, unmet, unknown. The rows are listed under the checklist facade above, and they are used only by the checklist.

### Verdict atoms

The slice uses all the RESULT atoms listed under Verdict STATUS atoms.

### Shared with the kernel

The slice uses `status_rule/5`, `profile_input_problems/2`, `calendar_day_valid/1`, `date_strictly_before/2`, `date_strictly_after/2`, `anniversary_years_later/3`, `contract_key/2` and `citation_set/2`. Nothing else is shared.

### Planned fixtures

The fixtures go in `fixtures.clausal` and each yields one solution:

- **`before_annex_iii_day`**: 2027-12-01 gives `not_applicable_on_date` (c)(i).
- **`annex_iii_day_itself`**: 2027-12-02, point 3, complete, gives `internal_control_under_annex_vi`.
- **`section_a_only_before_annex_i_day`**: 2028-08-01 gives `not_applicable_on_date` (c)(ii).
- **`section_a_option_standards_in_full`**: `..._with_the_option_without_a_third_party`.
- **`point_one_standards_not_in_full`**: `notified_body_procedure_under_annex_vii`.
- **`point_one_restricted_standard`**: `choice_of_annex_vi_or_annex_vii_with_annex_vii_for_the_restricted_part`.
- **`annex_x_component_2030_12_30` / `annex_x_component_2030_12_31`**: the boundary pair.
- **`public_authority_2030_08_01` / `public_authority_2030_08_02`**: the boundary pair.
- **`placed_before_application_day_no_change`**: `not_applicable_to_a_system_placed_before_the_application_day`.
- **`law_enforcement_market_surveillance_authority`**: `market_surveillance_authority_acts_as_notified_body`.
- **`continuous_learning_pre_determined_change`**: `new_conformity_assessment_not_required`, with key 14 unsure and unread.
- **`substantial_modification_unsure`**: `needs_legal_review(open_textured(substantial_modification, cite(eu_reg_2024_1689_art_3_23)), [inputs_relied_on(...)])`.
- **`missing_annex_iii_point`**: `indeterminate([annex_iii_point])`.
- **`keeping_leap_day`**: placing 2028-02-29. Assessing 2038-02-28 gives `declaration_to_be_kept`; 2038-03-01 gives `keeping_period_ended`.
- **`keeping_assessment_before_placing`**: `input_problems([wrong_type(assessment_date)])`.
- **`registration_point_two_provider`**: `registration_at_national_level`.
- **`registration_point_two_concluded_not_high_risk`**: `registration_in_the_eu_database`, citing `[art_49_2]`.
- **`registration_point_one_concluded_not_high_risk`**: the secure section, citing `[art_49_2, art_49_4, art_49_4_b]`.
- **`deployer_private`**: `no_registration_duty`.
- **`deployer_public_point_six`**: the secure section, citing `[art_49_3, art_49_4, art_49_4_c]`.
- **`listed_items_section_b`**: points 1 to 6 and 8 in order.
- **`duplicate_and_unknown_keys`**: `[duplicate_key(provided_digitally), unknown_key(colour)]`.
- **`invalid_date_2027_02_30`**: `wrong_type(assessment_date)`.
