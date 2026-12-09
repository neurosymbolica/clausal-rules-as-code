% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_individual_rights___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_individual_rights_kernel, [pipl_individual_rights_input_problems/2, pipl_individual_rights_key_state/3, pipl_individual_rights_relied_pairs/3]).
:- use_module(m__cn_pipl_individual_rights_citations, [citation/2, implements/1]).
:- use_module(m__cn_pipl_individual_rights_answer_shape, [access_and_copy_duty/3, answer_shape/1, correction_duty/3, deceased_person_rights/3, deletion_duty/3, explanation_duty/3, portability_duty/3, refusal_status/3, request_mechanism/3, restriction_or_refusal_right/3]).
:- use_module(m__cn_pipl_individual_rights_pipl_individual_rights, [correct_or_supplement_in_time/0, decide_pipl_individual_rights/2, delete_personal_information/0, excluded_by_other_law/0, explain_processing_rules/0, near_relative_may_exercise/0, near_relative_may_not_exercise/0, no_correction_owed/0, not_owed/0, not_refused/0, pinned_text_not_applicable/0, pipl_individual_rights_checklist/2, pipl_individual_rights_decision_resolvable/1, pipl_individual_rights_status/2, pipl_individual_rights_status_values/1, provide_in_time/0, provide_transfer_route/0, refused_with_reasons/0, refused_without_reasons/0, requirement_met/0, requirement_not_met/0, right_available/0, stop_processing_except_storage_and_security/0]).
:- use_module(m__cn_pipl_individual_rights_queries, [pipl_individual_rights_profile_keys/1, pipl_individual_rights_what_if/4]).
:- use_module(m__cn_pipl_individual_rights_fixtures, [pipl_individual_rights_assess/2, pipl_individual_rights_profile_for/2, pipl_individual_rights_subject/1]).

root_export(article_18_1_case).
root_export(article_35_case).
root_export(because).
root_export(consent_withdrawn).
root_export(convenient_mechanism_established).
root_export(correct_or_supplement_in_time).
root_export(cyberspace_department_transfer_conditions_met).
root_export(deceased_arranged_otherwise).
root_export(delete_personal_information).
root_export(deletion_technically_difficult).
root_export(duplicate_key).
root_export(duty).
root_export(entitled).
root_export(excluded_by_other_law).
root_export(explain_processing_rules).
root_export(for_requester_own_lawful_and_legitimate_interests).
root_export(indeterminate).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(laws_or_regulations_provide_otherwise).
root_export(legal_retention_period_unexpired).
root_export(met).
root_export(near_relative_may_exercise).
root_export(near_relative_may_not_exercise).
root_export(needs_legal_review).
root_export(no_correction_owed).
root_export(no_duty).
root_export(no_text).
root_export(not_entitled).
root_export(not_met).
root_export(not_owed).
root_export(not_refused).
root_export(open_textured).
root_export(other_deletion_case_prescribed_by_law).
root_export(person_deceased).
root_export(pinned_text_in_force_on_reference_day).
root_export(pinned_text_not_applicable).
root_export(processing_violates_law_or_agreement).
root_export(provide_in_time).
root_export(provide_transfer_route).
root_export(purpose_achieved_impossible_or_unnecessary).
root_export(refusal_reasons_given).
root_export(refused_with_reasons).
root_export(refused_without_reasons).
root_export(request_refused).
root_export(requester_is_near_relative).
root_export(requirement_met).
root_export(requirement_not_met).
root_export(right_available).
root_export(service_stopped_or_retention_period_expired).
root_export(stop_processing_except_storage_and_security).
root_export(unknown_key).
root_export(unsure).
root_export(verification_confirms_inaccurate_or_incomplete).
root_export(wrong_type).
