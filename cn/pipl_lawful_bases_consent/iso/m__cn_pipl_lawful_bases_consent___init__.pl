% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_lawful_bases_consent_kernel, [pipl_lawful_bases_consent_input_problems/2]).
:- use_module(m__cn_pipl_lawful_bases_consent_citations, [citation/2, implements/1]).
:- use_module(m__cn_pipl_lawful_bases_consent_answer_shape, [answer_shape/1, consent_validity/4, guardian_consent/4, lawful_basis/4, minor_processing_rules/3, notice_duty/3, refusal_of_service/3, sensitive_information_notice/3, sensitive_processing_conditions/3, separate_consent/4, withdrawal_method/4]).
:- use_module(m__cn_pipl_lawful_bases_consent_pipl_lawful_bases_consent, [basis_met/0, basis_not_met/0, conditions_met/0, conditions_not_met/0, consent_not_valid/0, consent_valid/0, decide_pipl_lawful_bases_consent/2, no_refusal/0, not_required/0, not_sensitive/0, notice_after_emergency_ends/0, notice_not_required/0, pinned_text_not_applicable/0, pipl_lawful_bases_consent_checklist/2, pipl_lawful_bases_consent_decision_resolvable/1, pipl_lawful_bases_consent_status/2, pipl_lawful_bases_consent_status_values/1, refusal_permitted/0, refusal_prohibited/0, renewed_consent_required/0, requirement_met/0, requirement_not_met/0]).
:- use_module(m__cn_pipl_lawful_bases_consent_queries, [changes_notified/0, confidentiality_or_no_notice_prescribed_by_law/0, consent/0, consent_explicit/0, consent_fully_informed/0, consent_obtained/0, consent_obtained_again_after_change/0, consent_voluntary/0, contract_or_human_resources/0, convenient_withdrawal_method_provided/0, dedicated_processing_rules_adopted/0, disclosed_information/0, disclosed_information_within_reasonable_scope/0, emergency_prevents_timely_notice/0, guardian_consent_obtained/0, individual_under_fourteen/0, information_disclosed_by_individual_or_lawfully/0, necessary_for_contract_or_human_resources/0, necessary_for_public_health_or_emergency_protection/0, necessary_for_statutory_duty_or_obligation/0, necessity_and_impact_notified/0, news_reporting_within_reasonable_scope/0, notice_covers_listed_matters/0, notice_given_before_processing/0, notice_given_by_processing_rules/0, notice_prominent_clear_and_truthful/0, notified_matters_changed/0, other_case_prescribed_by_law/0, other_law_or_administrative_regulation/0, pinned_text_in_force_at_processing/0, pipl_lawful_bases_consent_profile_keys/1, pipl_lawful_bases_consent_what_if/4, processing_necessary_for_service/0, processing_rules_public_and_easy_to_consult/0, public_health_or_emergency_protection/0, public_interest_news_reporting/0, purposes_methods_or_categories_changed/0, sensitive_personal_information/0, separate_consent_obtained/0, service_refused_over_consent/0, specific_purpose_for_sensitive_information/0, statutory_duty_or_obligation/0, strict_protection_measures_taken/0, sufficient_necessity_for_sensitive_information/0, unsure/0, written_consent_obtained/0, written_consent_prescribed_by_law/0]).
:- use_module(m__cn_pipl_lawful_bases_consent_fixtures, [pipl_lawful_bases_consent_assess/2, pipl_lawful_bases_consent_profile_for/2, pipl_lawful_bases_consent_subject/1]).

root_export(basis_met).
root_export(basis_not_met).
root_export(because).
root_export(changes_notified).
root_export(conditions_met).
root_export(conditions_not_met).
root_export(confidentiality_or_no_notice_prescribed_by_law).
root_export(consent).
root_export(consent_explicit).
root_export(consent_fully_informed).
root_export(consent_not_valid).
root_export(consent_obtained).
root_export(consent_obtained_again_after_change).
root_export(consent_valid).
root_export(consent_voluntary).
root_export(contract_or_human_resources).
root_export(convenient_withdrawal_method_provided).
root_export(dedicated_processing_rules_adopted).
root_export(disclosed_information).
root_export(disclosed_information_within_reasonable_scope).
root_export(duplicate_key).
root_export(duty).
root_export(emergency_prevents_timely_notice).
root_export(guardian_consent_obtained).
root_export(indeterminate).
root_export(individual_under_fourteen).
root_export(information_disclosed_by_individual_or_lawfully).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(met).
root_export(necessary_for_contract_or_human_resources).
root_export(necessary_for_public_health_or_emergency_protection).
root_export(necessary_for_statutory_duty_or_obligation).
root_export(necessity_and_impact_notified).
root_export(needs_legal_review).
root_export(news_reporting_within_reasonable_scope).
root_export(no_duty).
root_export(no_refusal).
root_export(no_text).
root_export(not_met).
root_export(not_permitted).
root_export(not_required).
root_export(not_sensitive).
root_export(notice_after_emergency_ends).
root_export(notice_covers_listed_matters).
root_export(notice_given_before_processing).
root_export(notice_given_by_processing_rules).
root_export(notice_not_required).
root_export(notice_prominent_clear_and_truthful).
root_export(notified_matters_changed).
root_export(open_textured).
root_export(other_case_prescribed_by_law).
root_export(other_law_or_administrative_regulation).
root_export(permitted).
root_export(pinned_text_in_force_at_processing).
root_export(pinned_text_not_applicable).
root_export(processing_necessary_for_service).
root_export(processing_rules_public_and_easy_to_consult).
root_export(public_health_or_emergency_protection).
root_export(public_interest_news_reporting).
root_export(purposes_methods_or_categories_changed).
root_export(refusal_permitted).
root_export(refusal_prohibited).
root_export(renewed_consent_required).
root_export(requirement_met).
root_export(requirement_not_met).
root_export(sensitive_personal_information).
root_export(separate_consent_obtained).
root_export(service_refused_over_consent).
root_export(specific_purpose_for_sensitive_information).
root_export(statutory_duty_or_obligation).
root_export(strict_protection_measures_taken).
root_export(sufficient_necessity_for_sensitive_information).
root_export(unknown_key).
root_export(unsure).
root_export(value).
root_export(written_consent_obtained).
root_export(written_consent_prescribed_by_law).
root_export(wrong_type).
