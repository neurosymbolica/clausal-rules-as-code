% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [report_period_end/6, report_deadline_met/8, notification_period_end_other_reading/7, nis2_incident_report_deadlines_status/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_fixtures, [nis2_incident_report_deadlines_profile_for/2]).

test(early_warning_end_holds_when_bound) :-
    report_period_end([], early_warning, date(2026, 12, 1), 10, ends(period_end(date(2026, 12, 2), 10)), [cite(eu_dir_2022_2555_art_23_4_a)]).
test(incident_notification_end_holds_when_bound) :-
    report_period_end([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10, ends(period_end(date(2026, 12, 4), 10)), [cite(eu_dir_2022_2555_art_23_4_b)]).
test(the_missing_trust_service_fact_holds_when_bound) :-
    report_period_end([], incident_notification, date(2026, 12, 1), 10, indeterminate([trust_service_provider_incident_affects_trust_services]), []).
test(final_report_end_holds_when_bound) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9, ends(period_end(date(2026, 3, 2), 24)), _).
test(met_holds_when_bound) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 9, met, [cite(eu_dir_2022_2555_art_23_4_a)]).
test(not_met_holds_when_bound) :-
    report_deadline_met([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10, not_met, _).
test(the_missing_holidays_hold_when_bound) :-
    report_deadline_met([], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0, indeterminate([public_holidays]), []).
test(the_contradiction_holds_when_bound) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 11, 30), 23, input_problems([contradictory_inputs([anchor_date, action_date])]), []).
test(other_reading_holds_when_bound) :-
    notification_period_end_other_reading([], early_warning, date(2026, 12, 1), 10, end_of_hour, ends(period_end(date(2026, 12, 2), 11)), _).
test(the_input_check_holds_when_bound) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, [])], []).
test(status_holds_with_the_verdict_bound) :-
    nis2_incident_report_deadlines_profile_for(early_warning_in_the_last_hour_is_met, Case),
    nis2_incident_report_deadlines_status(Case, met).

test(a_later_bound_early_warning_end_is_rejected, fail) :-
    report_period_end([], early_warning, date(2026, 12, 1), 10, ends(period_end(date(2026, 12, 2), 11)), _).
test(the_trust_service_end_is_rejected_for_other_entities, fail) :-
    report_period_end([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10, ends(period_end(date(2026, 12, 2), 10)), _).
test(the_unmoved_saturday_end_is_rejected, fail) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9, ends(period_end(date(2026, 2, 28), 24)), _).
test(not_met_is_rejected_for_a_timely_early_warning, fail) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 9, not_met, _).
test(met_is_rejected_for_a_late_trust_service_notification, fail) :-
    report_deadline_met([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10, met, _).
test(the_hour_contradiction_is_rejected_on_an_earlier_day, fail) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 11, 30), 23, input_problems([contradictory_inputs([anchor_hour, action_hour])]), _).
test(other_reading_rejects_the_book_end, fail) :-
    notification_period_end_other_reading([], early_warning, date(2026, 12, 1), 10, end_of_hour, ends(period_end(date(2026, 12, 2), 10)), _).
test(other_reading_rejects_another_reading_atom, fail) :-
    notification_period_end_other_reading([], early_warning, date(2026, 12, 1), 10, start_of_hour, _, _).
test(the_input_check_rejects_a_problem_for_a_good_profile, fail) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, [])], [wrong_type(public_holidays)]).
test(the_other_status_is_rejected_when_bound, fail) :-
    nis2_incident_report_deadlines_profile_for(early_warning_in_the_last_hour_is_met, Case),
    nis2_incident_report_deadlines_status(Case, not_met).

cp_test_names([early_warning_end_holds_when_bound, incident_notification_end_holds_when_bound, the_missing_trust_service_fact_holds_when_bound, final_report_end_holds_when_bound, met_holds_when_bound, not_met_holds_when_bound, the_missing_holidays_hold_when_bound, the_contradiction_holds_when_bound, other_reading_holds_when_bound, the_input_check_holds_when_bound, status_holds_with_the_verdict_bound]).
cp_test_fail_names([a_later_bound_early_warning_end_is_rejected, the_trust_service_end_is_rejected_for_other_entities, the_unmoved_saturday_end_is_rejected, not_met_is_rejected_for_a_timely_early_warning, met_is_rejected_for_a_late_trust_service_notification, the_hour_contradiction_is_rejected_on_an_earlier_day, other_reading_rejects_the_book_end, other_reading_rejects_another_reading_atom, the_input_check_rejects_a_problem_for_a_good_profile, the_other_status_is_rejected_when_bound]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
