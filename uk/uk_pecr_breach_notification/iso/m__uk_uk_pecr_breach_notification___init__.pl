% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_citations, [citation/2, implements/1]).
:- use_module(m__uk_uk_pecr_breach_notification_parameters, [parameter_source/2]).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [after_72_hours/0, all_requirements_met/0, authority_and_individual_notification_due/0, authority_notification_content_check/3, authority_notification_due/0, authority_notification_period_end/3, breach_notification_verdict/4, consequences_of_breach/0, contact_point/0, decide_uk_pecr_breach_notification/2, eligible/0, ineligible/0, measures_taken_or_proposed/0, mitigation_measures_recommendations/0, nature_of_breach/0, not_applicable/0, notification_period_end_other_reading/4, notification_position/3, personal_data_breach_notification_status/3, reasons_for_delay/0, start_of_hour/0, subscriber_or_user_notification_check/3, uk_pecr_breach_notification_checklist/2, uk_pecr_breach_notification_decision_resolvable/1, uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_status_values/1, within_72_hours/0, within_72_hours_where_feasible/0, without_undue_delay/0]).
:- use_module(m__uk_uk_pecr_breach_notification_queries, [uk_pecr_breach_notification_profile_keys/1, uk_pecr_breach_notification_what_if/4]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_assess/2, uk_pecr_breach_notification_profile_for/2, uk_pecr_breach_notification_subject/1]).

root_export(after_72_hours).
root_export(all_requirements_met).
root_export(authority_and_individual_notification_due).
root_export(authority_notification_due).
root_export(authority_required_individual_notification).
root_export(breach_likely_to_adversely_affect_subscriber_or_user).
root_export(breach_provider_of_public_electronic_communications_service).
root_export(communication_describes_nature_of_breach).
root_export(communication_gives_contact_point).
root_export(communication_made_without_undue_delay).
root_export(communication_recommends_mitigation_measures).
root_export(consequences_of_breach).
root_export(contact_point).
root_export(contradictory_inputs).
root_export(delay_justified_by_reasons).
root_export(drafters_reading).
root_export(duplicate_key).
root_export(eligible).
root_export(indeterminate).
root_export(ineligible).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(measures_taken_or_proposed).
root_export(mitigation_measures_recommendations).
root_export(nature_of_breach).
root_export(needs_legal_review).
root_export(not_applicable).
root_export(notification_accompanied_by_reasons_for_delay).
root_export(notification_describes_consequences_of_breach).
root_export(notification_describes_measures_taken_or_proposed).
root_export(notification_describes_nature_of_breach).
root_export(notification_made_without_undue_delay).
root_export(notification_requirement_not_met).
root_export(open_textured).
root_export(period_end).
root_export(personal_data_breach_occurred).
root_export(protection_measures_demonstrated_to_authority).
root_export(provenance).
root_export(reasons_for_delay).
root_export(requirements_not_met).
root_export(start_of_hour).
root_export(unknown_key).
root_export(unsure).
root_export(within_72_hours).
root_export(within_72_hours_where_feasible).
root_export(without_undue_delay).
root_export(wrong_type).
