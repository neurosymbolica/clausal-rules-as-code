% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_cross_border_transfer_kernel, [key_absent/2, key_false/2, key_not_false/2, key_not_true/2, key_true/2, key_unsure/2, pipl_cross_border_transfer_input_problems/2, relied_pairs/3]).
:- use_module(m__cn_pipl_cross_border_transfer_citations, [citation/2, citation_vocabulary/2, implements/1]).
:- use_module(m__cn_pipl_cross_border_transfer_answer_shape, [answer_shape/1, foreign_authority_provision/3, localisation_duty/3, notice_and_separate_consent/3, pipl_cross_border_scope/3, recipient_protection_measures/3, restriction_list_status/3, transfer_condition/3]).
:- use_module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [approval_not_required/0, approval_obtained/0, condition_met/0, decide_pipl_cross_border_transfer/2, duplicate_key/1, in_scope/0, indeterminate/1, input_problems/1, inputs_relied_on/1, listed_recipient/0, needs_legal_review/2, no_condition_met/0, not_listed/0, not_required/0, open_textured/2, out_of_scope/0, pinned_text_not_applicable/0, pipl_cross_border_transfer_checklist/2, pipl_cross_border_transfer_decision_resolvable/1, pipl_cross_border_transfer_status/2, pipl_cross_border_transfer_status_values/1, provenance/2, provision_prohibited/0, requirement_met/0, requirement_not_met/0, security_assessment_required/0, store_in_china/0, unknown_key/1, wrong_type/1]).
:- use_module(m__cn_pipl_cross_border_transfer_queries, [pipl_cross_border_transfer_profile_keys/1, pipl_cross_border_transfer_what_if/4]).
:- use_module(m__cn_pipl_cross_border_transfer_fixtures, [pipl_cross_border_transfer_assess/2, pipl_cross_border_transfer_profile_for/2, pipl_cross_border_transfer_subject/1]).

root_export(analyses_or_evaluates_individuals_in_china).
root_export(approval_not_required).
root_export(approval_obtained).
root_export(because).
root_export(collected_or_generated_in_china).
root_export(competent_authority_approved).
root_export(condition_met).
root_export(critical_information_infrastructure_operator).
root_export(decides_purposes_and_means).
root_export(duty).
root_export(in_scope).
root_export(individuals_informed_of_transfer_matters).
root_export(listed_recipient).
root_export(met).
root_export(necessary_measures_taken).
root_export(no_condition_met).
root_export(no_duty).
root_export(no_text).
root_export(not_listed).
root_export(not_met).
root_export(not_permitted).
root_export(not_required).
root_export(offers_products_or_services_to_individuals_in_china).
root_export(other_case_prescribed_by_law).
root_export(other_prescribed_condition_met).
root_export(out_of_scope).
root_export(permitted).
root_export(personal_information_of_individuals_in_china).
root_export(pinned_text_in_force_at_provision).
root_export(pinned_text_not_applicable).
root_export(processing_in_china).
root_export(protection_certification_obtained).
root_export(provision_prohibited).
root_export(reaches_prescribed_quantity).
root_export(recipient_is_foreign_judicial_or_enforcement_body).
root_export(recipient_on_restriction_list).
root_export(requirement_met).
root_export(requirement_not_met).
root_export(security_assessment_dispensed_with).
root_export(security_assessment_passed).
root_export(security_assessment_required).
root_export(separate_consent_obtained).
root_export(standard_contract_concluded).
root_export(store_in_china).
root_export(stored_in_china).
root_export(treaty_conditions_followed).
root_export(unsure).
root_export(value).
