% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_reporting_queries, [dora_incident_reporting_profile_keys/1, dora_incident_reporting_what_if/4, critical_services_affected/0, data_losses_malicious_access_threshold_met/0, clients_financial_counterparts_and_transactions_threshold_met/0, reputational_impact_threshold_met/0, duration_and_service_downtime_threshold_met/0, geographical_spread_threshold_met/0, data_losses_impact_threshold_met/0, economic_impact_threshold_met/0, impact_on_financial_interests_of_clients/0, initial_notification_weekend_extension/0, intermediate_report_weekend_extension/0, incident_classified_as_major/0, unsure/0, initial_notification/0, intermediate_report/0, updated_intermediate_report/0, final_report/0, when_regular_activities_recovered/0, hour_limit/0, major/0, not_major/0, inform_clients/0, no_client_information_duty/0, on_time/0, input_problems/1, wrong_type/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_reporting_kernel, [dora_incident_reporting_input_problems/2]).
:- use_module(m__eu_dora_incident_reporting_dora_incident_reporting, [dora_incident_reporting_status/2]).

dora_incident_reporting_profile_keys([critical_services_affected, data_losses_malicious_access_threshold_met, clients_financial_counterparts_and_transactions_threshold_met, reputational_impact_threshold_met, duration_and_service_downtime_threshold_met, geographical_spread_threshold_met, data_losses_impact_threshold_met, economic_impact_threshold_met, impact_on_financial_interests_of_clients, initial_notification_weekend_extension, intermediate_report_weekend_extension, incident_classified_as_major]).

dora_incident_reporting_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    dora_incident_reporting_input_problems(Profile, Problems),
    what_if_answer(Problems, Profile, OverriddenKey, NewValue, NewStatus).

what_if_answer([Problem|Problems], _, _, _, input_problems([Problem|Problems])).
what_if_answer([], Profile, OverriddenKey, NewValue, NewStatus) :-
    replaced_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_incident_reporting_status(Hypothesis, NewStatus).

replaced_attribute([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
replaced_attribute([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, NewValue, [attribute(ElementKey, ElementValue)|Replaced]) :-
    ElementKey \== OverriddenKey,
    replaced_attribute(Elements, OverriddenKey, NewValue, Replaced).
replaced_attribute([attribute(ElementKey, _)|Elements], OverriddenKey, NewValue, Replaced) :-
    ElementKey == OverriddenKey,
    replaced_attribute(Elements, OverriddenKey, NewValue, Replaced).

critical_services_affected.

data_losses_malicious_access_threshold_met.

clients_financial_counterparts_and_transactions_threshold_met.

reputational_impact_threshold_met.

duration_and_service_downtime_threshold_met.

geographical_spread_threshold_met.

data_losses_impact_threshold_met.

economic_impact_threshold_met.

impact_on_financial_interests_of_clients.

initial_notification_weekend_extension.

intermediate_report_weekend_extension.

incident_classified_as_major.

unsure.

initial_notification.

intermediate_report.

updated_intermediate_report.

final_report.

when_regular_activities_recovered.

hour_limit.

major.

not_major.

inform_clients.

no_client_information_duty.

on_time.

input_problems([_|_]).

wrong_type(profile).
wrong_type(critical_services_affected).
wrong_type(data_losses_malicious_access_threshold_met).
wrong_type(clients_financial_counterparts_and_transactions_threshold_met).
wrong_type(reputational_impact_threshold_met).
wrong_type(duration_and_service_downtime_threshold_met).
wrong_type(geographical_spread_threshold_met).
wrong_type(data_losses_impact_threshold_met).
wrong_type(economic_impact_threshold_met).
wrong_type(impact_on_financial_interests_of_clients).
wrong_type(initial_notification_weekend_extension).
wrong_type(intermediate_report_weekend_extension).
wrong_type(incident_classified_as_major).
wrong_type(hours_to_classification).
wrong_type(hours_to_submission).
wrong_type(hours_since_awareness).
wrong_type(hours_after_initial_notification).

test(what_if_adds_the_second_threshold) :-
    findall(NewStatus, dora_incident_reporting_what_if([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, false), attribute(clients_financial_counterparts_and_transactions_threshold_met, true), attribute(reputational_impact_threshold_met, false), attribute(duration_and_service_downtime_threshold_met, false), attribute(geographical_spread_threshold_met, false), attribute(data_losses_impact_threshold_met, false), attribute(economic_impact_threshold_met, false)], reputational_impact_threshold_met, true, NewStatus), Answers),
    Answers == [major].
test(what_if_refuses_a_bad_profile) :-
    dora_incident_reporting_what_if(not_a_profile, critical_services_affected, true, input_problems([wrong_type(profile)])).
test(what_if_checks_the_new_value) :-
    dora_incident_reporting_what_if([], incident_classified_as_major, unsure, input_problems([wrong_type(incident_classified_as_major)])).
test(the_result_vocabulary_is_defined) :-
    major,
    not_major,
    inform_clients,
    no_client_information_duty,
    on_time,
    hour_limit,
    initial_notification,
    intermediate_report,
    updated_intermediate_report,
    final_report,
    when_regular_activities_recovered,
    unsure.
test(the_refusal_constructors_are_defined) :-
    input_problems([wrong_type(profile)]),
    wrong_type(hours_after_initial_notification).

test(an_empty_problem_list_is_not_a_refusal, fail) :-
    input_problems([]).
