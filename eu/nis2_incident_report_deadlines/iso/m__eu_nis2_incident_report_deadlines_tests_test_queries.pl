% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_queries, [nis2_incident_report_deadlines_profile_keys/1, nis2_incident_report_deadlines_what_if/4, met/0, not_met/0, end_of_hour/0, trust_service_provider_incident_affects_trust_services/0, public_holidays/0, early_warning/0, incident_notification/0, final_report/0, progress_report/0, final_report_after_handling/0]).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [report_period_end/6]).

test(profile_keys_are_the_contract_keys) :-
    nis2_incident_report_deadlines_profile_keys(ProfileKeys),
    ProfileKeys == [trust_service_provider_incident_affects_trust_services, public_holidays].
test(the_input_check_is_re_exported) :-
    nis2_incident_report_deadlines_input_problems([attribute(extra_fact, 1)], [unknown_key(extra_fact)]).
test(deadline_query_gives_the_end) :-
    report_period_end([], early_warning, date(2026, 12, 1), 10, Result, _),
    Result == ends(period_end(date(2026, 12, 2), 10)).
test(what_if_a_trust_service_provider_is_not_met) :-
    nis2_incident_report_deadlines_what_if(deadline_met_case([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10), trust_service_provider_incident_affects_trust_services, true, Status),
    Status == not_met.
test(what_if_another_entity_is_met) :-
    nis2_incident_report_deadlines_what_if(deadline_met_case([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10), trust_service_provider_incident_affects_trust_services, false, Status),
    Status == met.
test(what_if_replaces_a_present_key_without_a_duplicate) :-
    findall(Status, nis2_incident_report_deadlines_what_if(deadline_met_case([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0), public_holidays, [date(2026, 3, 2)], Status), Statuses),
    Statuses == [met].
test(what_if_on_a_period_end_case) :-
    nis2_incident_report_deadlines_what_if(period_end_case([], incident_notification, date(2026, 12, 1), 10), trust_service_provider_incident_affects_trust_services, false, Status),
    Status == ends(period_end(date(2026, 12, 4), 10)).
test(what_if_on_an_other_reading_case) :-
    nis2_incident_report_deadlines_what_if(other_reading_case([], final_report, date(2026, 1, 31), 9), public_holidays, [], Status),
    Status == ends(period_end(date(2026, 3, 2), 24)).
test(the_root_atoms_are_served) :-
    met,
    not_met,
    end_of_hour,
    trust_service_provider_incident_affects_trust_services,
    public_holidays,
    early_warning,
    incident_notification,
    final_report,
    progress_report,
    final_report_after_handling.

test(what_if_does_not_give_the_old_status, fail) :-
    nis2_incident_report_deadlines_what_if(deadline_met_case([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10), trust_service_provider_incident_affects_trust_services, false, indeterminate([trust_service_provider_incident_affects_trust_services])).

cp_test_names([profile_keys_are_the_contract_keys, the_input_check_is_re_exported, deadline_query_gives_the_end, what_if_a_trust_service_provider_is_not_met, what_if_another_entity_is_met, what_if_replaces_a_present_key_without_a_duplicate, what_if_on_a_period_end_case, what_if_on_an_other_reading_case, the_root_atoms_are_served]).
cp_test_fail_names([what_if_does_not_give_the_old_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
