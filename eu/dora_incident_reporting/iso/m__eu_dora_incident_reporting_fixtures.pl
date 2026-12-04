% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_reporting_fixtures, [dora_incident_reporting_subject/1, dora_incident_reporting_profile_for/2, dora_incident_reporting_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_reporting_dora_incident_reporting, [decide_dora_incident_reporting/2]).

dora_incident_reporting_subject(major_by_malicious_access).
dora_incident_reporting_subject(not_major_no_critical_services).
dora_incident_reporting_subject(major_by_two_thresholds).
dora_incident_reporting_subject(malicious_access_not_met_one_other_threshold).
dora_incident_reporting_subject(major_by_recorded_classification_with_contrary_critical_services).
dora_incident_reporting_subject(recorded_not_major_with_contrary_critical_services).
dora_incident_reporting_subject(indeterminate_names_data_losses_malicious_access).
dora_incident_reporting_subject(referral_on_critical_services).
dora_incident_reporting_subject(clients_impact_absent_named_first).
dora_incident_reporting_subject(clients_inform).
dora_incident_reporting_subject(clients_no_impact).
dora_incident_reporting_subject(bad_profile_duplicate_and_unknown).
dora_incident_reporting_subject(weekend_extension_refused).

dora_incident_reporting_profile_for(major_by_malicious_access, [attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, true)]).
dora_incident_reporting_profile_for(not_major_no_critical_services, [attribute(critical_services_affected, false), attribute(data_losses_malicious_access_threshold_met, true)]).
dora_incident_reporting_profile_for(major_by_two_thresholds, [attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, false), attribute(clients_financial_counterparts_and_transactions_threshold_met, true), attribute(reputational_impact_threshold_met, true), attribute(duration_and_service_downtime_threshold_met, false), attribute(geographical_spread_threshold_met, false), attribute(data_losses_impact_threshold_met, false), attribute(economic_impact_threshold_met, false)]).
dora_incident_reporting_profile_for(malicious_access_not_met_one_other_threshold, [attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, false), attribute(clients_financial_counterparts_and_transactions_threshold_met, true), attribute(reputational_impact_threshold_met, false), attribute(duration_and_service_downtime_threshold_met, false), attribute(geographical_spread_threshold_met, false), attribute(data_losses_impact_threshold_met, false), attribute(economic_impact_threshold_met, false)]).
dora_incident_reporting_profile_for(major_by_recorded_classification_with_contrary_critical_services, [attribute(critical_services_affected, false), attribute(incident_classified_as_major, true)]).
dora_incident_reporting_profile_for(recorded_not_major_with_contrary_critical_services, [attribute(critical_services_affected, false), attribute(incident_classified_as_major, false)]).
dora_incident_reporting_profile_for(indeterminate_names_data_losses_malicious_access, [attribute(critical_services_affected, unsure)]).
dora_incident_reporting_profile_for(referral_on_critical_services, [attribute(critical_services_affected, unsure), attribute(data_losses_malicious_access_threshold_met, true)]).
dora_incident_reporting_profile_for(clients_impact_absent_named_first, []).
dora_incident_reporting_profile_for(clients_inform, [attribute(incident_classified_as_major, true), attribute(impact_on_financial_interests_of_clients, true)]).
dora_incident_reporting_profile_for(clients_no_impact, [attribute(incident_classified_as_major, true), attribute(impact_on_financial_interests_of_clients, false)]).
dora_incident_reporting_profile_for(bad_profile_duplicate_and_unknown, [attribute(critical_services_affected, true), attribute(critical_services_affected, false), attribute(colour, red)]).
dora_incident_reporting_profile_for(weekend_extension_refused, [attribute(initial_notification_weekend_extension, false), attribute(intermediate_report_weekend_extension, false)]).

dora_incident_reporting_assess(Subject, Result) :-
    dora_incident_reporting_profile_for(Subject, Profile),
    decide_dora_incident_reporting(Profile, Result).
