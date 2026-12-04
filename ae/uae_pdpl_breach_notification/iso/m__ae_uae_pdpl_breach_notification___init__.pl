% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_breach_notification_kernel, [uae_pdpl_breach_notification_input_problems/2]).
:- use_module(m__ae_uae_pdpl_breach_notification_citations, [citation/2, citation_vocabulary/1, implements/1]).
:- use_module(m__ae_uae_pdpl_breach_notification_answer_shape, [answer_shape/1, pdpl_breach_notice_content/3, pdpl_breach_notifications_due/3]).
:- use_module(m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification, [decide_uae_pdpl_breach_notification/2, uae_pdpl_breach_notification_checklist/2, uae_pdpl_breach_notification_decision_resolvable/1, uae_pdpl_breach_notification_status/2, uae_pdpl_breach_notification_status_values/1]).
:- use_module(m__ae_uae_pdpl_breach_notification_queries, [complete/0, controller_notifies_bureau/0, controller_notifies_data_subject/0, item_a_nature_of_breach/0, item_b_data_protection_officer_details/0, item_c_effects_of_breach/0, item_d_corrective_measures/0, item_e_documents_of_violation_and_corrective_actions/0, item_f_other_bureau_requirements/0, none_required/0, processor_notifies_controller/0, uae_pdpl_breach_notification_profile_keys/1, uae_pdpl_breach_notification_what_if/4]).
:- use_module(m__ae_uae_pdpl_breach_notification_fixtures, [uae_pdpl_breach_notification_assess/2, uae_pdpl_breach_notification_profile_for/2, uae_pdpl_breach_notification_subject/1]).

root_export(actor_aware_of_breach).
root_export(actor_role).
root_export(because).
root_export(breach_or_violation_of_personal_data).
root_export(breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data).
root_export(breach_would_prejudice_privacy_confidentiality_and_security_of_data).
root_export(complete).
root_export(controller).
root_export(controller_notifies_bureau).
root_export(controller_notifies_data_subject).
root_export(data_protection_officer_appointed).
root_export(duplicate_key).
root_export(duty).
root_export(indeterminate).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(item_a_nature_of_breach).
root_export(item_b_data_protection_officer_details).
root_export(item_c_effects_of_breach).
root_export(item_d_corrective_measures).
root_export(item_e_documents_of_violation_and_corrective_actions).
root_export(item_f_other_bureau_requirements).
root_export(met).
root_export(missing_item).
root_export(needs_legal_review).
root_export(no_duty).
root_export(none_required).
root_export(not_met).
root_export(notice_attaches_documents_of_violation_and_corrective_actions).
root_export(notice_describes_nature_form_causes_approximate_number_and_records).
root_export(notice_gives_corrective_measures_taken_or_suggested).
root_export(notice_gives_data_protection_officer_details).
root_export(notice_gives_potential_and_expected_effects).
root_export(notice_meets_other_bureau_requirements).
root_export(notices_due).
root_export(open_textured).
root_export(processor).
root_export(processor_notifies_controller).
root_export(provenance).
root_export(unknown_key).
root_export(unsure).
root_export(wrong_type).
