% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_queries, [nis2_incident_report_deadlines_profile_keys/1, nis2_incident_report_deadlines_what_if/4, met/0, not_met/0, ends/1, period_end/2, indeterminate/1, input_problems/1]).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [report_period_end/6, report_deadline_met/8, nis2_incident_report_deadlines_status/2]).

test(profile_keys_are_the_contract_keys) :-
    nis2_incident_report_deadlines_profile_keys(ProfileKeys),
    ProfileKeys == [trust_service_provider_incident_affects_trust_services, public_holidays].
test(the_reexported_input_check_answers) :-
    nis2_incident_report_deadlines_input_problems([attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(the_status_query_answers) :-
    nis2_incident_report_deadlines_status(period_end_case([], early_warning, date(2025, 3, 14), 10), ends(period_end(date(2025, 3, 15), 10))).
test(the_deadline_query_gives_the_end) :-
    findall(Result, report_period_end([attribute(public_holidays, [])], final_report, date(2025, 3, 12), 9, Result, _), Results),
    Results == [ends(period_end(date(2025, 4, 14), 24))].
test(the_deadline_query_gives_the_consequence) :-
    report_deadline_met([attribute(public_holidays, [])], final_report, date(2025, 3, 12), 9, date(2025, 4, 15), 0, not_met, _).
test(what_if_a_trust_service_provider_between_the_limits) :-
    nis2_incident_report_deadlines_what_if(deadline_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 16), 10), trust_service_provider_incident_affects_trust_services, true, not_met).
test(what_if_an_ordinary_entity_between_the_limits) :-
    nis2_incident_report_deadlines_what_if(deadline_case([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 16), 10), trust_service_provider_incident_affects_trust_services, false, met).
test(what_if_replaces_a_duplicate_key) :-
    findall(Status, nis2_incident_report_deadlines_what_if(period_end_case([attribute(trust_service_provider_incident_affects_trust_services, true), attribute(trust_service_provider_incident_affects_trust_services, maybe)], incident_notification, date(2025, 3, 14), 10), trust_service_provider_incident_affects_trust_services, false, Status), Statuses),
    Statuses == [ends(period_end(date(2025, 3, 17), 10))].
test(what_if_supplies_missing_holidays) :-
    nis2_incident_report_deadlines_what_if(period_end_case([], final_report, date(2025, 3, 14), 10), public_holidays, [date(2025, 4, 14)], ends(period_end(date(2025, 4, 15), 24))).
test(what_if_an_unknown_key_is_an_input_problem) :-
    nis2_incident_report_deadlines_what_if(period_end_case([], early_warning, date(2025, 3, 14), 10), colour, red, input_problems([unknown_key(colour)])).
test(the_result_constructors_are_served) :-
    met,
    not_met,
    ends(period_end(date(2025, 3, 15), 10)),
    period_end(date(2025, 4, 14), 24),
    indeterminate([public_holidays]),
    input_problems([wrong_type(step)]).
test(the_problem_constructors_are_data_terms) :-
    Problems = [unknown_key(colour), wrong_type(profile), duplicate_key(public_holidays)],
    Problems = [unknown_key(Key), wrong_type(Argument), duplicate_key(RepeatedKey)],
    Key == colour,
    Argument == profile,
    RepeatedKey == public_holidays.

test(what_if_does_not_change_an_unread_key_answer, fail) :-
    nis2_incident_report_deadlines_what_if(period_end_case([], early_warning, date(2025, 3, 14), 10), public_holidays, [date(2025, 3, 15)], ends(period_end(date(2025, 3, 16), 10))).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_answers, the_status_query_answers, the_deadline_query_gives_the_end, the_deadline_query_gives_the_consequence, what_if_a_trust_service_provider_between_the_limits, what_if_an_ordinary_entity_between_the_limits, what_if_replaces_a_duplicate_key, what_if_supplies_missing_holidays, what_if_an_unknown_key_is_an_input_problem, the_result_constructors_are_served, the_problem_constructors_are_data_terms]).
cp_test_fail_names([what_if_does_not_change_an_unread_key_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
