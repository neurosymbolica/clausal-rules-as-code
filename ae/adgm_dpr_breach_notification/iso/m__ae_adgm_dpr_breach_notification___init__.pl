% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_adgm_dpr_breach_notification_kernel, [adgm_dpr_breach_notification_input_problems/2]).
:- use_module(m__ae_adgm_dpr_breach_notification_citations, [citation/2, implements/1]).
:- use_module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [adgm_breach_commissioner_period_end/3, adgm_breach_commissioner_timing/3, adgm_breach_notice_content/3, adgm_breach_notifications_due/3, adgm_dpr_breach_notification_checklist/2, adgm_dpr_breach_notification_decision_resolvable/1, adgm_dpr_breach_notification_status/2, adgm_dpr_breach_notification_status_values/1, decide_adgm_dpr_breach_notification/2, notification_period_end_other_reading/4]).
:- use_module(m__ae_adgm_dpr_breach_notification_queries, [adgm_dpr_breach_notification_profile_keys/1, adgm_dpr_breach_notification_what_if/4, complete/0, controller_communicates_to_data_subject/0, controller_documents_breach/0, controller_notifies_commissioner/0, item_a_nature_of_breach/0, item_b_contact_point/0, item_c_likely_consequences/0, item_d_measures_taken_or_proposed/0, later_than_72_hours_although_feasible/0, later_than_72_hours_with_reasons/0, no_reasons_for_delay/0, none_required/0, processor_notifies_controller/0, public_communication_instead/0, start_of_hour/0, undue_delay/0, within_72_hours/0]).
:- use_module(m__ae_adgm_dpr_breach_notification_fixtures, [adgm_dpr_breach_notification_assess/2, adgm_dpr_breach_notification_profile_for/2, adgm_dpr_breach_notification_subject/1]).

root_export(actor_role).
root_export(breach_likely_to_result_in_high_risk).
root_export(breach_unlikely_to_result_in_risk).
root_export(communication_involves_disproportionate_effort).
root_export(complete).
root_export(controller).
root_export(controller_communicates_to_data_subject).
root_export(controller_documents_breach).
root_export(controller_notifies_commissioner).
root_export(drafters_reading).
root_export(duplicate_key).
root_export(duties_due).
root_export(hours_from_awareness_to_notification).
root_export(indeterminate).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(item_a_nature_of_breach).
root_export(item_b_contact_point).
root_export(item_c_likely_consequences).
root_export(item_d_measures_taken_or_proposed).
root_export(later_than_72_hours_although_feasible).
root_export(later_than_72_hours_with_reasons).
root_export(missing_item).
root_export(needs_legal_review).
root_export(no_reasons_for_delay).
root_export(none_required).
root_export(not_governed_here).
root_export(notification_accompanied_by_reasons_for_delay).
root_export(notification_describes_likely_consequences).
root_export(notification_describes_measures).
root_export(notification_describes_nature_of_breach).
root_export(notification_gives_contact_point).
root_export(notification_within_72_hours_feasible).
root_export(notified_without_undue_delay).
root_export(open_textured).
root_export(period_end).
root_export(personal_data_breach).
root_export(processing_for_personal_household_or_criminal_law_purposes).
root_export(processing_in_context_of_adgm_establishment).
root_export(processing_within_material_scope).
root_export(processor).
root_export(processor_notifies_controller).
root_export(protection_measures_applied_to_affected_data).
root_export(provenance).
root_export(public_communication_instead).
root_export(start_of_hour).
root_export(subsequent_measures_make_high_risk_unlikely).
root_export(timing_met).
root_export(timing_not_met).
root_export(undue_delay).
root_export(unknown_key).
root_export(unsure).
root_export(within_72_hours).
root_export(wrong_type).
