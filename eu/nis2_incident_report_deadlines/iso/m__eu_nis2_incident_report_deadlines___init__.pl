% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_date_of_day_number/2, nis2_incident_report_deadlines_day_number/2, nis2_incident_report_deadlines_input_problems/2, nis2_incident_report_deadlines_month_length/3, nis2_incident_report_deadlines_query_problems/5, nis2_incident_report_deadlines_query_problems/7, nis2_incident_report_deadlines_weekday/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_citations, [citation/2, implements/1]).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [decide_nis2_incident_report_deadlines/2, nis2_incident_report_deadlines_checklist/2, nis2_incident_report_deadlines_decision_resolvable/1, nis2_incident_report_deadlines_status/2, nis2_incident_report_deadlines_status_values/1, report_deadline_met/8, report_period_end/6]).
:- use_module(m__eu_nis2_incident_report_deadlines_queries, [ends/1, indeterminate/1, input_problems/1, met/0, nis2_incident_report_deadlines_profile_keys/1, nis2_incident_report_deadlines_what_if/4, not_met/0, period_end/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_fixtures, [nis2_incident_report_deadlines_assess/2, nis2_incident_report_deadlines_profile_for/2, nis2_incident_report_deadlines_subject/1]).

root_export(duplicate_key).
root_export(early_warning).
root_export(final_report).
root_export(final_report_after_handling).
root_export(incident_notification).
root_export(met).
root_export(not_met).
root_export(progress_report).
root_export(public_holidays).
root_export(trust_service_provider_incident_affects_trust_services).
root_export(unknown_key).
root_export(wrong_type).
