% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_reporting_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_reporting_queries, [dora_incident_reporting_profile_keys/1, dora_incident_reporting_what_if/4, critical_services_affected/0, data_losses_malicious_access_threshold_met/0, clients_financial_counterparts_and_transactions_threshold_met/0, reputational_impact_threshold_met/0, duration_and_service_downtime_threshold_met/0, geographical_spread_threshold_met/0, data_losses_impact_threshold_met/0, economic_impact_threshold_met/0, impact_on_financial_interests_of_clients/0, initial_notification_weekend_extension/0, intermediate_report_weekend_extension/0, incident_classified_as_major/0, unsure/0, major/0, not_major/0, on_time/0, hour_limit/0]).
:- use_module(m__eu_dora_incident_reporting_kernel, [dora_incident_reporting_input_problems/2]).
:- use_module(m__eu_dora_incident_reporting_fixtures, [dora_incident_reporting_profile_for/2]).

what_if_answers(Subject, OverriddenKey, NewValue, Answers) :-
    dora_incident_reporting_profile_for(Subject, Profile),
    findall(NewStatus, dora_incident_reporting_what_if(Profile, OverriddenKey, NewValue, NewStatus), Answers).

test(profile_keys_are_the_contract_keys) :-
    dora_incident_reporting_profile_keys(ProfileKeys),
    ProfileKeys == [critical_services_affected, data_losses_malicious_access_threshold_met, clients_financial_counterparts_and_transactions_threshold_met, reputational_impact_threshold_met, duration_and_service_downtime_threshold_met, geographical_spread_threshold_met, data_losses_impact_threshold_met, economic_impact_threshold_met, impact_on_financial_interests_of_clients, initial_notification_weekend_extension, intermediate_report_weekend_extension, incident_classified_as_major].
test(the_twelve_keys_and_unsure_are_defined) :-
    critical_services_affected,
    data_losses_malicious_access_threshold_met,
    clients_financial_counterparts_and_transactions_threshold_met,
    reputational_impact_threshold_met,
    duration_and_service_downtime_threshold_met,
    geographical_spread_threshold_met,
    data_losses_impact_threshold_met,
    economic_impact_threshold_met,
    impact_on_financial_interests_of_clients,
    initial_notification_weekend_extension,
    intermediate_report_weekend_extension,
    incident_classified_as_major,
    unsure.
test(the_verdict_atoms_are_defined) :-
    major,
    not_major,
    on_time,
    hour_limit.
test(the_re_exported_input_check_answers) :-
    dora_incident_reporting_input_problems([], Problems),
    Problems == [].
test(what_if_adds_the_second_threshold) :-
    what_if_answers(malicious_access_not_met_one_other_threshold, reputational_impact_threshold_met, true, Answers),
    Answers == [major].
test(what_if_replaces_the_value_given) :-
    what_if_answers(major_by_malicious_access, critical_services_affected, false, Answers),
    Answers == [not_major].
test(what_if_records_the_classification) :-
    what_if_answers(not_major_no_critical_services, incident_classified_as_major, true, Answers),
    Answers == [major].
test(what_if_recorded_false_reads_the_keys) :-
    what_if_answers(major_by_recorded_classification_with_contrary_critical_services, incident_classified_as_major, false, Answers),
    Answers == [not_major].
test(what_if_gives_the_missing_key) :-
    what_if_answers(referral_on_critical_services, data_losses_malicious_access_threshold_met, unsure, Answers),
    Answers == [indeterminate([clients_financial_counterparts_and_transactions_threshold_met])].
test(what_if_refuses_a_bad_profile_first) :-
    what_if_answers(bad_profile_duplicate_and_unknown, critical_services_affected, true, Answers),
    Answers == [input_problems([duplicate_key(critical_services_affected), unknown_key(colour)])].
test(what_if_checks_the_new_value) :-
    what_if_answers(major_by_malicious_access, critical_services_affected, maybe, Answers),
    Answers == [input_problems([wrong_type(critical_services_affected)])].

test(what_if_does_not_give_the_old_status, fail) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    dora_incident_reporting_what_if(Profile, critical_services_affected, false, major).

cp_test_names([profile_keys_are_the_contract_keys, the_twelve_keys_and_unsure_are_defined, the_verdict_atoms_are_defined, the_re_exported_input_check_answers, what_if_adds_the_second_threshold, what_if_replaces_the_value_given, what_if_records_the_classification, what_if_recorded_false_reads_the_keys, what_if_gives_the_missing_key, what_if_refuses_a_bad_profile_first, what_if_checks_the_new_value]).
cp_test_fail_names([what_if_does_not_give_the_old_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
