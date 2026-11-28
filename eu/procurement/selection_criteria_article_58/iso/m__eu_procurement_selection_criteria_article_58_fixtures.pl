% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58_fixtures, [selection_criteria_article_58_subject/1, selection_criteria_article_58_profile_for/2, selection_criteria_article_58_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_selection_criteria_article_58_selection_criteria_article_58, [decide_selection_criteria_article_58/2]).

selection_criteria_article_58_subject(register_met).
selection_criteria_article_58_subject(register_not_met).
selection_criteria_article_58_subject(register_notice_absent).
selection_criteria_article_58_subject(register_not_indicated).
selection_criteria_article_58_subject(register_appropriate_unsure).
selection_criteria_article_58_subject(register_badly_typed).
selection_criteria_article_58_subject(turnover_at_ceiling).
selection_criteria_article_58_subject(turnover_one_cent_over_not_justified).
selection_criteria_article_58_subject(turnover_over_justified_with_reasons).
selection_criteria_article_58_subject(turnover_over_reasons_not_indicated).
selection_criteria_article_58_subject(turnover_zero).
selection_criteria_article_58_subject(turnover_one_cent_over_zero_reference).
selection_criteria_article_58_subject(services_authorisation_needed).
selection_criteria_article_58_subject(services_authorisation_not_needed).
selection_criteria_article_58_subject(ratio_methods_specified).
selection_criteria_article_58_subject(ratio_methods_not_specified).
selection_criteria_article_58_subject(experience_conflict_established).
selection_criteria_article_58_subject(experience_no_conflict).
selection_criteria_article_58_subject(outside_paragraphs_criterion).
selection_criteria_article_58_subject(no_requirements).
selection_criteria_article_58_subject(ranked_not_met_first).
selection_criteria_article_58_subject(ranked_conflict_over_not_permitted).

selection_criteria_article_58_profile_for(register_met, [requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(register_not_met, [requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, false)])]).
selection_criteria_article_58_profile_for(register_notice_absent, [requirement(professional_register, [attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(register_not_indicated, [requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, false), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(register_appropriate_unsure, [requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, unsure), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(register_badly_typed, [requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, maybe), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(turnover_at_ceiling, [requirement(minimum_yearly_turnover, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, 20000000), attribute(turnover_reference_value_euro_cents, 10000000), attribute(turnover_excess_duly_justified, false), attribute(turnover_main_reasons_indicated, false), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(turnover_one_cent_over_not_justified, [requirement(minimum_yearly_turnover, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, 20000001), attribute(turnover_reference_value_euro_cents, 10000000), attribute(turnover_excess_duly_justified, false), attribute(turnover_main_reasons_indicated, false), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(turnover_over_justified_with_reasons, [requirement(minimum_yearly_turnover, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, 20000001), attribute(turnover_reference_value_euro_cents, 10000000), attribute(turnover_excess_duly_justified, true), attribute(turnover_main_reasons_indicated, true), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(turnover_over_reasons_not_indicated, [requirement(minimum_yearly_turnover, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, 20000001), attribute(turnover_reference_value_euro_cents, 10000000), attribute(turnover_excess_duly_justified, true), attribute(turnover_main_reasons_indicated, false), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(turnover_zero, [requirement(minimum_yearly_turnover, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, 0), attribute(turnover_reference_value_euro_cents, 0), attribute(turnover_excess_duly_justified, false), attribute(turnover_main_reasons_indicated, false), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(turnover_one_cent_over_zero_reference, [requirement(minimum_yearly_turnover, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, 1), attribute(turnover_reference_value_euro_cents, 0), attribute(turnover_excess_duly_justified, false), attribute(turnover_main_reasons_indicated, false), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(services_authorisation_needed, [requirement(services_authorisation_or_membership, [attribute(services_procurement_procedure, true), attribute(authorisation_or_membership_needed_in_country_of_origin, true), attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(services_authorisation_not_needed, [requirement(services_authorisation_or_membership, [attribute(services_procurement_procedure, true), attribute(authorisation_or_membership_needed_in_country_of_origin, false), attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(ratio_methods_specified, [requirement(financial_ratio, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(ratio_methods_and_criteria_specified, true), attribute(ratio_methods_and_criteria_transparent_objective_non_discriminatory, true), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(ratio_methods_not_specified, [requirement(financial_ratio, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(ratio_methods_and_criteria_specified, false), attribute(ratio_methods_and_criteria_transparent_objective_non_discriminatory, true), attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(experience_conflict_established, [requirement(experience_references, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true), attribute(conflicting_interests_established, true)])]).
selection_criteria_article_58_profile_for(experience_no_conflict, [requirement(experience_references, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true), attribute(conflicting_interests_established, false)])]).
selection_criteria_article_58_profile_for(outside_paragraphs_criterion, [requirement(outside_paragraphs_2_to_4, [attribute(operator_meets_requirement, true)])]).
selection_criteria_article_58_profile_for(no_requirements, []).
selection_criteria_article_58_profile_for(ranked_not_met_first, [requirement(professional_register, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, false)]), requirement(experience_references, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true), attribute(conflicting_interests_established, true)])]).
selection_criteria_article_58_profile_for(ranked_conflict_over_not_permitted, [requirement(outside_paragraphs_2_to_4, [attribute(operator_meets_requirement, true)]), requirement(experience_references, [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(operator_meets_requirement, true), attribute(conflicting_interests_established, true)])]).

selection_criteria_article_58_assess(Subject, Result) :-
    selection_criteria_article_58_profile_for(Subject, Requirements),
    decide_selection_criteria_article_58(Requirements, Result).
