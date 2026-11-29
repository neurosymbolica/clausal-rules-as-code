% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_high_risk_requirements_kernel, [day_before/2, day_before_t/3, day_key/2, day_on_or_after/2, high_risk_requirements_input_problems/2, real_calendar_day/1, real_calendar_day_t/2, status_rule/6]).
:- use_module(m__eu_ai_act_high_risk_requirements_citations, [citation/2, citation_vocabulary/1, implements/1, referral_row/4]).
:- use_module(m__eu_ai_act_high_risk_requirements_high_risk_requirements, [decide_high_risk_requirements/2, documentation_element_status/4, high_risk_requirement_status/5, high_risk_requirements_checklist/2, high_risk_requirements_decision_resolvable/1, high_risk_requirements_status/2, high_risk_requirements_status_values/1]).
:- use_module(m__eu_ai_act_high_risk_requirements_queries, [attribute/2, cite/1, compliance_required_by_2_august_2030/0, compliance_required_by_31_december_2030/0, element_not_required/0, element_required/0, element_required_subject_to_an_open_condition/0, existing_system_without_significant_changes_not_covered/0, high_risk_requirements_deadline/3, high_risk_requirements_obligations/2, high_risk_requirements_profile_keys/1, high_risk_requirements_what_if/4, not_a_high_risk_ai_system/0, not_applicable_on_date/0, requirement_applies/0, requirement_applies_and_the_simplified_form_may_be_used/0, requirement_applies_to_testing_data_sets_only/0, requirement_does_not_apply/0, wrong_type/1]).
:- use_module(m__eu_ai_act_high_risk_requirements_fixtures, [high_risk_requirements_assess/2, high_risk_requirements_profile_for/2, high_risk_requirements_subject/1]).

root_export(accuracy_robustness_and_cybersecurity).
root_export(annex_iv_point_1_a).
root_export(annex_iv_point_1_b).
root_export(annex_iv_point_1_c).
root_export(annex_iv_point_1_d).
root_export(annex_iv_point_1_e).
root_export(annex_iv_point_1_f).
root_export(annex_iv_point_1_g).
root_export(annex_iv_point_1_h).
root_export(annex_iv_point_2_a).
root_export(annex_iv_point_2_b).
root_export(annex_iv_point_2_c).
root_export(annex_iv_point_2_d).
root_export(annex_iv_point_2_e).
root_export(annex_iv_point_2_f).
root_export(annex_iv_point_2_g).
root_export(annex_iv_point_2_h).
root_export(annex_iv_point_3).
root_export(annex_iv_point_4).
root_export(annex_iv_point_5).
root_export(annex_iv_point_6).
root_export(annex_iv_point_7).
root_export(annex_iv_point_8).
root_export(annex_iv_point_9).
root_export(article_11_2_information_under_annex_i_section_a_legislation).
root_export(article_13_3_point_a).
root_export(article_13_3_point_b_i).
root_export(article_13_3_point_b_ii).
root_export(article_13_3_point_b_iii).
root_export(article_13_3_point_b_iv).
root_export(article_13_3_point_b_v).
root_export(article_13_3_point_b_vi).
root_export(article_13_3_point_b_vii).
root_export(article_13_3_point_c).
root_export(article_13_3_point_d).
root_export(article_13_3_point_e).
root_export(article_13_3_point_f).
root_export(article_15_3_levels_of_accuracy_and_accuracy_metrics).
root_export(compliance_required_by_2_august_2030).
root_export(compliance_required_by_31_december_2030).
root_export(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027).
root_export(data_and_data_governance).
root_export(element_not_required).
root_export(element_required).
root_export(element_required_subject_to_an_open_condition).
root_export(existing_system_without_significant_changes_not_covered).
root_export(human_oversight).
root_export(intended_to_be_used_by_public_authorities).
root_export(minimum_logging_capabilities_for_point_1_a_systems).
root_export(not_a_high_risk_ai_system).
root_export(not_applicable_on_date).
root_export(placed_on_the_market_or_put_into_service_before_the_chapter_iii_date).
root_export(pre_determined_changes_to_the_system_and_its_performance).
root_export(provider_is_an_sme_including_a_start_up_or_an_smc).
root_export(record_keeping).
root_export(related_to_a_product_covered_by_annex_i_section_a).
root_export(requirement_applies).
root_export(requirement_applies_and_the_simplified_form_may_be_used).
root_export(requirement_applies_to_testing_data_sets_only).
root_export(requirement_does_not_apply).
root_export(risk_management_system).
root_export(separate_verification_by_at_least_two_natural_persons).
root_export(significant_changes_in_design_as_from_the_chapter_iii_date).
root_export(system_is_a_component_of_products).
root_export(system_is_a_high_risk_ai_system_listed_in_annex_iii).
root_export(system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i).
root_export(system_listed_under_point_1_a_of_annex_iii).
root_export(technical_documentation).
root_export(transparency_and_instructions_for_use).
root_export(union_or_national_law_considers_the_separate_verification_disproportionate).
root_export(unsure).
root_export(used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum).
root_export(uses_techniques_involving_the_training_of_ai_models_with_data).
