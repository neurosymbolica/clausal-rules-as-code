% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_selection_criteria_article_58_kernel, [selection_criteria_article_58_input_problems/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_citations, [citation/2, implements/1]).
:- use_module(m__eu_procurement_selection_criteria_article_58_selection_criteria_article_58, [all_conditions_met/0, conflicting_interests_found/0, criterion_outside_paragraphs_2_to_4/0, decide_selection_criteria_article_58/2, depends_on_requirement_not_permitted/0, may_be_found_not_met/0, may_be_found_not_qualified/0, met/0, no_requirement/0, not_appropriate_to_ensure_capacity/0, not_indicated_in_contract_notice_or_invitation/0, not_met/0, not_permitted/0, not_qualified/0, not_related_and_proportionate_to_subject_matter/0, outside_services_authorisation_rule/0, permitted/0, qualified/0, ratio_methods_and_criteria_not_specified/0, ratio_methods_and_criteria_not_transparent_objective_non_discriminatory/0, requirement_found_met/0, requirement_found_not_met/0, requirement_fulfilment/5, requirement_permission/5, requirement_standing/5, selection_checklist/2, selection_criteria_article_58_checklist/2, selection_criteria_article_58_decision_resolvable/1, selection_criteria_article_58_status/2, selection_criteria_article_58_status_values/1, selection_permission_verdict/4, selection_qualification_verdict/4, turnover_excess_not_duly_justified/0, turnover_main_reasons_not_indicated/0]).
:- use_module(m__eu_procurement_selection_criteria_article_58_queries, [selection_criteria_article_58_profile_keys/1, selection_criteria_article_58_what_if/4]).
:- use_module(m__eu_procurement_selection_criteria_article_58_fixtures, [selection_criteria_article_58_assess/2, selection_criteria_article_58_profile_for/2, selection_criteria_article_58_subject/1]).

root_export(all_conditions_met).
root_export(answer).
root_export(appropriate_to_ensure_capacity).
root_export(authorisation_or_membership_needed_in_country_of_origin).
root_export(conflicting_interests_established).
root_export(conflicting_interests_found).
root_export(criterion_outside_paragraphs_2_to_4).
root_export(depends_on_requirement_not_permitted).
root_export(duplicate_key).
root_export(experience_references).
root_export(financial_ratio).
root_export(indeterminate).
root_export(indicated_in_contract_notice_or_invitation).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(may_be_found_not_met).
root_export(may_be_found_not_qualified).
root_export(met).
root_export(minimum_yearly_turnover).
root_export(needs_legal_review).
root_export(no_requirement).
root_export(not_appropriate_to_ensure_capacity).
root_export(not_indicated_in_contract_notice_or_invitation).
root_export(not_met).
root_export(not_permitted).
root_export(not_qualified).
root_export(not_related_and_proportionate_to_subject_matter).
root_export(open_textured).
root_export(operator_meets_requirement).
root_export(other_economic_and_financial_standing).
root_export(other_technical_and_professional_ability).
root_export(outside_paragraphs_2_to_4).
root_export(outside_services_authorisation_rule).
root_export(permitted).
root_export(professional_register).
root_export(professional_risk_indemnity_insurance).
root_export(qualified).
root_export(ratio_methods_and_criteria_not_specified).
root_export(ratio_methods_and_criteria_not_transparent_objective_non_discriminatory).
root_export(ratio_methods_and_criteria_specified).
root_export(ratio_methods_and_criteria_transparent_objective_non_discriminatory).
root_export(related_and_proportionate_to_subject_matter).
root_export(required_minimum_yearly_turnover_euro_cents).
root_export(requirement).
root_export(requirement_at).
root_export(requirement_found_met).
root_export(requirement_found_not_met).
root_export(requirement_problems).
root_export(row).
root_export(services_authorisation_or_membership).
root_export(services_procurement_procedure).
root_export(turnover_excess_duly_justified).
root_export(turnover_excess_not_duly_justified).
root_export(turnover_main_reasons_indicated).
root_export(turnover_main_reasons_not_indicated).
root_export(turnover_reference_value_euro_cents).
root_export(unknown_key).
root_export(unsure).
root_export(wrong_type).
