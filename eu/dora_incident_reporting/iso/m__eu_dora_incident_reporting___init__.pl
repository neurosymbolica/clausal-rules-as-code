% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_reporting___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_reporting_kernel, [dora_incident_reporting_input_problems/2]).
:- use_module(m__eu_dora_incident_reporting_citations, [citation/2, implements/1]).
:- use_module(m__eu_dora_incident_reporting_dora_incident_reporting, [client_information_status/3, decide_dora_incident_reporting/2, dora_incident_reporting_checklist/2, dora_incident_reporting_decision_resolvable/1, dora_incident_reporting_status/2, dora_incident_reporting_status_values/1, dora_reporting_steps/2, initial_notification_timeliness/5, intermediate_report_timeliness/3, major_ict_incident_status/3]).
:- use_module(m__eu_dora_incident_reporting_queries, [clients_financial_counterparts_and_transactions_threshold_met/0, critical_services_affected/0, data_losses_impact_threshold_met/0, data_losses_malicious_access_threshold_met/0, dora_incident_reporting_profile_keys/1, dora_incident_reporting_what_if/4, duration_and_service_downtime_threshold_met/0, economic_impact_threshold_met/0, final_report/0, geographical_spread_threshold_met/0, hour_limit/0, impact_on_financial_interests_of_clients/0, incident_classified_as_major/0, inform_clients/0, initial_notification/0, initial_notification_weekend_extension/0, input_problems/1, intermediate_report/0, intermediate_report_weekend_extension/0, major/0, no_client_information_duty/0, not_major/0, on_time/0, reputational_impact_threshold_met/0, unsure/0, updated_intermediate_report/0, when_regular_activities_recovered/0, wrong_type/1]).
:- use_module(m__eu_dora_incident_reporting_fixtures, [dora_incident_reporting_assess/2, dora_incident_reporting_profile_for/2, dora_incident_reporting_subject/1]).

root_export(clients_financial_counterparts_and_transactions_threshold_met).
root_export(critical_services_affected).
root_export(data_losses_impact_threshold_met).
root_export(data_losses_malicious_access_threshold_met).
root_export(duration_and_service_downtime_threshold_met).
root_export(economic_impact_threshold_met).
root_export(final_report).
root_export(geographical_spread_threshold_met).
root_export(hour_limit).
root_export(impact_on_financial_interests_of_clients).
root_export(incident_classified_as_major).
root_export(indeterminate).
root_export(inform_clients).
root_export(initial_notification).
root_export(initial_notification_weekend_extension).
root_export(inputs_relied_on).
root_export(intermediate_report).
root_export(intermediate_report_weekend_extension).
root_export(major).
root_export(needs_legal_review).
root_export(no_client_information_duty).
root_export(not_major).
root_export(on_time).
root_export(open_textured).
root_export(provenance).
root_export(reputational_impact_threshold_met).
root_export(step_due).
root_export(unsure).
root_export(updated_intermediate_report).
root_export(when_regular_activities_recovered).
