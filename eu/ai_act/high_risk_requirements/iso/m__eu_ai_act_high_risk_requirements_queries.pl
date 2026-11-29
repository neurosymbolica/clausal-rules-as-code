% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements_queries, [high_risk_requirements_profile_keys/1, high_risk_requirements_what_if/4, high_risk_requirements_obligations/2, high_risk_requirements_deadline/3, not_applicable_on_date/0, not_a_high_risk_ai_system/0, requirement_does_not_apply/0, compliance_required_by_31_december_2030/0, existing_system_without_significant_changes_not_covered/0, compliance_required_by_2_august_2030/0, requirement_applies_to_testing_data_sets_only/0, requirement_applies_and_the_simplified_form_may_be_used/0, requirement_applies/0, element_not_required/0, element_required_subject_to_an_open_condition/0, element_required/0, cite/1, attribute/2, wrong_type/1, system_is_a_high_risk_ai_system_listed_in_annex_iii/0, system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i/0, system_listed_under_point_1_a_of_annex_iii/0, used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum/0, union_or_national_law_considers_the_separate_verification_disproportionate/0, uses_techniques_involving_the_training_of_ai_models_with_data/0, provider_is_an_sme_including_a_start_up_or_an_smc/0, component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027/0, placed_on_the_market_or_put_into_service_before_the_chapter_iii_date/0, significant_changes_in_design_as_from_the_chapter_iii_date/0, intended_to_be_used_by_public_authorities/0, system_is_a_component_of_products/0, pre_determined_changes_to_the_system_and_its_performance/0, related_to_a_product_covered_by_annex_i_section_a/0, risk_management_system/0, data_and_data_governance/0, technical_documentation/0, record_keeping/0, minimum_logging_capabilities_for_point_1_a_systems/0, transparency_and_instructions_for_use/0, human_oversight/0, separate_verification_by_at_least_two_natural_persons/0, accuracy_robustness_and_cybersecurity/0, annex_iv_point_1_a/0, annex_iv_point_1_b/0, annex_iv_point_1_c/0, annex_iv_point_1_d/0, annex_iv_point_1_e/0, annex_iv_point_1_f/0, annex_iv_point_1_g/0, annex_iv_point_1_h/0, annex_iv_point_2_a/0, annex_iv_point_2_b/0, annex_iv_point_2_c/0, annex_iv_point_2_d/0, annex_iv_point_2_e/0, annex_iv_point_2_f/0, annex_iv_point_2_g/0, annex_iv_point_2_h/0, annex_iv_point_3/0, annex_iv_point_4/0, annex_iv_point_5/0, annex_iv_point_6/0, annex_iv_point_7/0, annex_iv_point_8/0, annex_iv_point_9/0, article_11_2_information_under_annex_i_section_a_legislation/0, article_13_3_point_a/0, article_13_3_point_b_i/0, article_13_3_point_b_ii/0, article_13_3_point_b_iii/0, article_13_3_point_b_iv/0, article_13_3_point_b_v/0, article_13_3_point_b_vi/0, article_13_3_point_b_vii/0, article_13_3_point_c/0, article_13_3_point_d/0, article_13_3_point_e/0, article_13_3_point_f/0, article_15_3_levels_of_accuracy_and_accuracy_metrics/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_ai_act_high_risk_requirements_kernel, [high_risk_requirements_input_problems/2]).
:- use_module(m__eu_ai_act_high_risk_requirements_citations, [implements/1]).
:- use_module(m__eu_ai_act_high_risk_requirements_high_risk_requirements, [decide_high_risk_requirements/2, high_risk_requirements_status/2, high_risk_requirements_checklist/2]).

high_risk_requirements_profile_keys([system_is_a_high_risk_ai_system_listed_in_annex_iii, system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i, system_listed_under_point_1_a_of_annex_iii, used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum, union_or_national_law_considers_the_separate_verification_disproportionate, uses_techniques_involving_the_training_of_ai_models_with_data, provider_is_an_sme_including_a_start_up_or_an_smc, component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, placed_on_the_market_or_put_into_service_before_the_chapter_iii_date, significant_changes_in_design_as_from_the_chapter_iii_date, intended_to_be_used_by_public_authorities, system_is_a_component_of_products, pre_determined_changes_to_the_system_and_its_performance, related_to_a_product_covered_by_annex_i_section_a]).

high_risk_requirements_what_if(Request, OverriddenKey, NewValue, NewStatus) :-
    request_profile(Request, Profile),
    high_risk_requirements_input_problems(Profile, Problems),
    hypothesis_request(Problems, Request, OverriddenKey, NewValue, Hypothesis),
    high_risk_requirements_status(Hypothesis, NewStatus).

request_profile(requirement_query(Profile, _, _), Profile).
request_profile(element_query(Profile, _), Profile).

request_with_profile(requirement_query(_, Requirement, AssessmentDate), Profile, requirement_query(Profile, Requirement, AssessmentDate)).
request_with_profile(element_query(_, Element), Profile, element_query(Profile, Element)).

hypothesis_request([wrong_type(profile)], Request, _, _, Request).
hypothesis_request(Problems, Request, OverriddenKey, NewValue, Hypothesis) :-
    dif(Problems, [wrong_type(profile)]),
    request_profile(Request, Profile),
    attributes_without(Profile, OverriddenKey, KeptAttributes),
    append(KeptAttributes, [attribute(OverriddenKey, NewValue)], Overridden),
    request_with_profile(Request, Overridden, Hypothesis).

attributes_without([], _, []).
attributes_without([attribute(ElementKey, _)|Elements], OverriddenKey, KeptAttributes) :-
    ElementKey == OverriddenKey,
    attributes_without(Elements, OverriddenKey, KeptAttributes).
attributes_without([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, [attribute(ElementKey, ElementValue)|KeptAttributes]) :-
    ElementKey \== OverriddenKey,
    attributes_without(Elements, OverriddenKey, KeptAttributes).

high_risk_requirements_obligations(Request, Obligations) :-
    high_risk_requirements_checklist(Request, Items),
    owed_results(OwedResults),
    obligation_items(Items, OwedResults, Obligations).

owed_results([requirement_applies, requirement_applies_to_testing_data_sets_only, requirement_applies_and_the_simplified_form_may_be_used, compliance_required_by_31_december_2030, compliance_required_by_2_august_2030, element_required, element_required_subject_to_an_open_condition]) :-
    implements(eu_reg_2024_1689_art_8_1),
    implements(eu_reg_2024_1689_art_11_1),
    implements(eu_reg_2024_1689_art_13_3_b).

obligation_items([], _, []).
obligation_items([item(Identifier, Result, Citations)|Items], OwedResults, Obligations) :-
    memberd_t(Result, OwedResults, IsOwed),
    obligation_items(Items, OwedResults, LaterObligations),
    keep_obligation(IsOwed, obligation(Identifier, Result, Citations), LaterObligations, Obligations).

keep_obligation(true, Obligation, Obligations, [Obligation|Obligations]).
keep_obligation(false, _, Obligations, Obligations).

deadline_row(annex_x_components, date(2030, 12, 31), cite(eu_reg_2024_1689_art_111_1)).
deadline_row(public_authority_systems, date(2030, 8, 2), cite(eu_reg_2024_1689_art_111_2)).
deadline_row(annex_iii_route, date(2027, 12, 2), cite(eu_reg_2024_1689_art_113_c_i)).
deadline_row(annex_i_route, date(2028, 8, 2), cite(eu_reg_2024_1689_art_113_c_ii)).

high_risk_requirements_deadline(Request, Deadline, Citations) :-
    decide_high_risk_requirements(Request, high_risk_requirements_verdict(Result, Citations)),
    result_deadline(Result, Citations, Deadline).

result_deadline(compliance_required_by_31_december_2030, _, Deadline) :-
    implements(eu_reg_2024_1689_art_111_1),
    deadline_row(annex_x_components, Deadline, _).
result_deadline(compliance_required_by_2_august_2030, _, Deadline) :-
    implements(eu_reg_2024_1689_art_111_2),
    deadline_row(public_authority_systems, Deadline, _).
result_deadline(not_applicable_on_date, Citations, Deadline) :-
    implements(eu_reg_2024_1689_art_113),
    implements(eu_reg_2024_1689_art_113_a),
    implements(eu_reg_2024_1689_art_113_b),
    implements(eu_reg_2024_1689_art_113_d),
    implements(eu_reg_2024_1689_art_113_c),
    memberd_t(cite(eu_reg_2024_1689_art_113_c_i), Citations, EarliestRoute),
    application_date(EarliestRoute, Deadline).
result_deadline(not_a_high_risk_ai_system, _, no_deadline).
result_deadline(requirement_does_not_apply, _, no_deadline).
result_deadline(existing_system_without_significant_changes_not_covered, _, no_deadline).
result_deadline(requirement_applies_to_testing_data_sets_only, _, no_deadline).
result_deadline(requirement_applies_and_the_simplified_form_may_be_used, _, no_deadline).
result_deadline(requirement_applies, _, no_deadline).
result_deadline(element_not_required, _, no_deadline).
result_deadline(element_required_subject_to_an_open_condition, _, no_deadline).
result_deadline(element_required, _, no_deadline).
result_deadline(indeterminate(MissingKeys), _, indeterminate(MissingKeys)).
result_deadline(needs_legal_review(Reason, Context), _, needs_legal_review(Reason, Context)).
result_deadline(input_problems(Problems), _, input_problems(Problems)).

application_date(true, Deadline) :-
    implements(eu_reg_2024_1689_art_113_c_i),
    deadline_row(annex_iii_route, Deadline, _).
application_date(false, Deadline) :-
    implements(eu_reg_2024_1689_art_113_c_ii),
    deadline_row(annex_i_route, Deadline, _).

not_applicable_on_date.

not_a_high_risk_ai_system.

requirement_does_not_apply.

compliance_required_by_31_december_2030.

existing_system_without_significant_changes_not_covered.

compliance_required_by_2_august_2030.

requirement_applies_to_testing_data_sets_only.

requirement_applies_and_the_simplified_form_may_be_used.

requirement_applies.

element_not_required.

element_required_subject_to_an_open_condition.

element_required.

cite(CitationKey) :-
    atom(CitationKey).

attribute(ProfileKey, _Value) :-
    atom(ProfileKey).

wrong_type(ArgumentName) :-
    atom(ArgumentName).

system_is_a_high_risk_ai_system_listed_in_annex_iii.

system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i.

system_listed_under_point_1_a_of_annex_iii.

used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum.

union_or_national_law_considers_the_separate_verification_disproportionate.

uses_techniques_involving_the_training_of_ai_models_with_data.

provider_is_an_sme_including_a_start_up_or_an_smc.

component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027.

placed_on_the_market_or_put_into_service_before_the_chapter_iii_date.

significant_changes_in_design_as_from_the_chapter_iii_date.

intended_to_be_used_by_public_authorities.

system_is_a_component_of_products.

pre_determined_changes_to_the_system_and_its_performance.

related_to_a_product_covered_by_annex_i_section_a.

risk_management_system.

data_and_data_governance.

technical_documentation.

record_keeping.

minimum_logging_capabilities_for_point_1_a_systems.

transparency_and_instructions_for_use.

human_oversight.

separate_verification_by_at_least_two_natural_persons.

accuracy_robustness_and_cybersecurity.

annex_iv_point_1_a.

annex_iv_point_1_b.

annex_iv_point_1_c.

annex_iv_point_1_d.

annex_iv_point_1_e.

annex_iv_point_1_f.

annex_iv_point_1_g.

annex_iv_point_1_h.

annex_iv_point_2_a.

annex_iv_point_2_b.

annex_iv_point_2_c.

annex_iv_point_2_d.

annex_iv_point_2_e.

annex_iv_point_2_f.

annex_iv_point_2_g.

annex_iv_point_2_h.

annex_iv_point_3.

annex_iv_point_4.

annex_iv_point_5.

annex_iv_point_6.

annex_iv_point_7.

annex_iv_point_8.

annex_iv_point_9.

article_11_2_information_under_annex_i_section_a_legislation.

article_13_3_point_a.

article_13_3_point_b_i.

article_13_3_point_b_ii.

article_13_3_point_b_iii.

article_13_3_point_b_iv.

article_13_3_point_b_v.

article_13_3_point_b_vi.

article_13_3_point_b_vii.

article_13_3_point_c.

article_13_3_point_d.

article_13_3_point_e.

article_13_3_point_f.

article_15_3_levels_of_accuracy_and_accuracy_metrics.

unsure.
