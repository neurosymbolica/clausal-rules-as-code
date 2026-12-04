% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_argument_problems/2, dora_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_dora_incident_report_deadlines_citations, [citation/2, implements/1]).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, delay_notice_duty_content/3, dora_incident_report_deadlines_checklist/2, dora_incident_report_deadlines_decision_resolvable/1, dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_status_values/1, drafters_reading/1, duties/1, ends/1, explain_reasons_for_delay/0, final_report_deadline_met/7, final_report_delay_notice_deadline_met/7, final_report_delay_notice_period_end/4, final_report_period_end/4, inform_competent_authority_of_inability/0, initial_notification_deadline_met/12, initial_notification_delay_notice_deadline_met/12, initial_notification_delay_notice_period_end/9, initial_notification_period_end/9, intermediate_report_deadline_met/9, intermediate_report_delay_notice_deadline_met/9, intermediate_report_delay_notice_period_end/6, intermediate_report_period_end/6, met/0, not_met/0, notification_period_end_other_reading/7, notification_period_end_other_reading/10, start_of_hour/0]).
:- use_module(m__eu_dora_incident_report_deadlines_queries, [dora_incident_report_deadlines_profile_keys/1, dora_incident_report_deadlines_what_if/4]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_assess/2, dora_incident_report_deadlines_profile_for/2, dora_incident_report_deadlines_subject/1]).

root_export(bank_holidays).
root_export(competent_authority_decision_notified).
root_export(contradictory_inputs).
root_export(duplicate_key).
root_export(entity_excluded_from_weekend_relief).
root_export(explain_reasons_for_delay).
root_export(indeterminate).
root_export(inform_competent_authority_of_inability).
root_export(input_problems).
root_export(met).
root_export(not_met).
root_export(period_end).
root_export(start_of_hour).
root_export(unknown_key).
root_export(wrong_type).
