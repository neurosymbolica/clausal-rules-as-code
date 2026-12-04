% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [report_period_end/6, report_deadline_met/8, notification_period_end_other_reading/7, nis2_incident_report_deadlines_status_values/1]).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2]).

test(the_status_table_has_a_near_miss_atom) :-
    nis2_incident_report_deadlines_status_values(StatusValues),
    StatusValues = [_, _|_].
test(e1_positive_early_warning_end) :-
    report_period_end([], early_warning, date(2026, 12, 1), 10, ends(period_end(date(2026, 12, 2), 10)), _).
test(e2_positive_trust_service_end) :-
    report_period_end([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1), 10, ends(period_end(date(2026, 12, 2), 10)), _).
test(e3_positive_saturday_moves_to_monday) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9, ends(period_end(date(2026, 3, 2), 24)), _).
test(e3_positive_a_holiday_moves_the_end) :-
    report_period_end([attribute(public_holidays, [date(2024, 3, 29), date(2024, 4, 1)])], final_report, date(2024, 2, 29), 0, ends(period_end(date(2024, 4, 2), 24)), _).
test(d1_positive_last_hour_is_met) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 9, met, _).
test(d2a_positive_within_twenty_four_hours_is_met) :-
    report_deadline_met([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 2), 9, met, _).
test(d2b_positive_after_seventy_two_hours_is_not_met) :-
    report_deadline_met([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 4), 10, not_met, _).
test(d2c_positive_other_entity_is_met) :-
    report_deadline_met([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10, met, _).
test(d3a_positive_earliest_last_day_is_met_without_holidays) :-
    report_deadline_met([], final_report, date(2026, 1, 31), 9, date(2026, 3, 2), 23, met, _).
test(d3c_positive_a_holiday_makes_it_met) :-
    report_deadline_met([attribute(public_holidays, [date(2026, 3, 2)])], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0, met, _).
test(d0_positive_an_earlier_hour_is_contradictory) :-
    report_deadline_met([], final_report, date(2026, 12, 1), 10, date(2026, 12, 1), 9, input_problems([contradictory_inputs([anchor_hour, action_hour])]), []).
test(d0_near_miss_at_the_anchor_is_answered) :-
    report_deadline_met([], final_report, date(2026, 12, 1), 10, date(2026, 12, 1), 10, met, _).
test(o1_positive_other_reading_is_one_hour_later) :-
    notification_period_end_other_reading([], early_warning, date(2026, 12, 1), 10, end_of_hour, ends(period_end(date(2026, 12, 2), 11)), _).
test(e0_positive_a_common_year_29_february_is_wrong_type) :-
    report_period_end([], early_warning, date(2025, 2, 29), 10, input_problems([wrong_type(anchor_date)]), []).
test(e0_positive_a_bad_holiday_list_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, [date(2025, 2, 29)])], [wrong_type(public_holidays)]).

test(e1_near_miss_one_hour_later_anchor_moves_the_end, fail) :-
    report_period_end([], early_warning, date(2026, 12, 1), 11, ends(period_end(date(2026, 12, 2), 10)), _).
test(e2_near_miss_other_entity_does_not_get_the_trust_service_end, fail) :-
    report_period_end([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10, ends(period_end(date(2026, 12, 2), 10)), _).
test(e3_near_miss_the_saturday_is_not_the_end, fail) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9, ends(period_end(date(2026, 2, 28), 24)), _).
test(e3_near_miss_without_the_holiday_the_end_does_not_move, fail) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2024, 2, 29), 0, ends(period_end(date(2024, 4, 2), 24)), _).
test(d1_near_miss_hour_of_the_end_is_not_met_as_met, fail) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 10, met, _).
test(d2a_near_miss_one_hour_later_is_not_met_without_the_fact, fail) :-
    report_deadline_met([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 2), 10, met, _).
test(d2b_near_miss_one_hour_earlier_is_not_decided_without_the_fact, fail) :-
    report_deadline_met([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 4), 9, not_met, _).
test(d2c_near_miss_trust_service_provider_is_not_met_as_met, fail) :-
    report_deadline_met([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10, met, _).
test(d3a_near_miss_the_next_day_is_not_met_without_holidays, fail) :-
    report_deadline_met([], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0, met, _).
test(d3c_near_miss_without_a_holiday_it_is_not_met_as_met, fail) :-
    report_deadline_met([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0, met, _).
test(d0_near_miss_at_the_anchor_is_not_refused, fail) :-
    report_deadline_met([], final_report, date(2026, 12, 1), 10, date(2026, 12, 1), 10, input_problems(_), _).
test(o1_near_miss_the_book_end_is_not_the_other_reading, fail) :-
    notification_period_end_other_reading([], early_warning, date(2026, 12, 1), 10, end_of_hour, ends(period_end(date(2026, 12, 2), 10)), _).
test(e0_near_miss_a_leap_year_29_february_is_not_wrong_type, fail) :-
    report_period_end([], early_warning, date(2024, 2, 29), 10, input_problems(_), _).
test(e0_near_miss_a_good_holiday_list_is_not_wrong_type, fail) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, [date(2024, 2, 29)])], [wrong_type(public_holidays)]).

cp_test_names([the_status_table_has_a_near_miss_atom, e1_positive_early_warning_end, e2_positive_trust_service_end, e3_positive_saturday_moves_to_monday, e3_positive_a_holiday_moves_the_end, d1_positive_last_hour_is_met, d2a_positive_within_twenty_four_hours_is_met, d2b_positive_after_seventy_two_hours_is_not_met, d2c_positive_other_entity_is_met, d3a_positive_earliest_last_day_is_met_without_holidays, d3c_positive_a_holiday_makes_it_met, d0_positive_an_earlier_hour_is_contradictory, d0_near_miss_at_the_anchor_is_answered, o1_positive_other_reading_is_one_hour_later, e0_positive_a_common_year_29_february_is_wrong_type, e0_positive_a_bad_holiday_list_is_wrong_type]).
cp_test_fail_names([e1_near_miss_one_hour_later_anchor_moves_the_end, e2_near_miss_other_entity_does_not_get_the_trust_service_end, e3_near_miss_the_saturday_is_not_the_end, e3_near_miss_without_the_holiday_the_end_does_not_move, d1_near_miss_hour_of_the_end_is_not_met_as_met, d2a_near_miss_one_hour_later_is_not_met_without_the_fact, d2b_near_miss_one_hour_earlier_is_not_decided_without_the_fact, d2c_near_miss_trust_service_provider_is_not_met_as_met, d3a_near_miss_the_next_day_is_not_met_without_holidays, d3c_near_miss_without_a_holiday_it_is_not_met_as_met, d0_near_miss_at_the_anchor_is_not_refused, o1_near_miss_the_book_end_is_not_the_other_reading, e0_near_miss_a_leap_year_29_february_is_not_wrong_type, e0_near_miss_a_good_holiday_list_is_not_wrong_type]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
