% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [nis2_incident_report_deadlines_status_values/1]).
:- use_module(m__eu_nis2_incident_report_deadlines_fixtures, [nis2_incident_report_deadlines_assess/2]).

result_of(Subject, Result) :-
    nis2_incident_report_deadlines_assess(Subject, nis2_incident_report_deadlines_verdict(Result, _Citations)).

test(the_status_table_names_every_result_family) :-
    nis2_incident_report_deadlines_status_values(StatusValues),
    StatusValues == [ends, met, not_met, indeterminate, input_problems].
test(an_unknown_step_is_an_input_problem) :-
    result_of(period_end_unknown_step, input_problems([wrong_type(step)])).
test(a_known_step_is_answered) :-
    result_of(early_warning_end, ends(_)).
test(the_early_warning_ends_24_hours_after_the_anchor_hour) :-
    result_of(early_warning_end, ends(period_end(date(2025, 3, 15), 10))).
test(a_later_anchor_hour_ends_later) :-
    result_of(early_warning_end_from_the_last_hour, ends(period_end(date(2025, 3, 15), 23))).
test(an_ordinary_notification_ends_after_72_hours) :-
    result_of(notification_end_ordinary, ends(period_end(date(2025, 3, 17), 10))).
test(a_trust_service_notification_ends_after_24_hours) :-
    result_of(notification_end_trust_service, ends(period_end(date(2025, 3, 15), 10))).
test(an_absent_trust_service_key_is_asked_for) :-
    result_of(notification_end_missing_key, indeterminate([trust_service_provider_incident_affects_trust_services])).
test(an_hour_end_past_year_9999_is_valid) :-
    result_of(notification_end_past_year_9999, ends(period_end(date(10000, 1, 3), 23))).
test(a_final_report_ends_on_the_same_day_next_month) :-
    result_of(final_report_end_plain, ends(period_end(date(2025, 4, 14), 24))).
test(a_short_month_ends_on_its_last_day) :-
    result_of(final_report_end_short_month, ends(period_end(date(2025, 2, 28), 24))).
test(a_leap_february_ends_on_the_29th) :-
    result_of(final_report_end_leap_month, ends(period_end(date(2024, 2, 29), 24))).
test(a_saturday_last_day_moves_to_monday) :-
    result_of(progress_report_end_saturday_move, ends(period_end(date(2025, 4, 14), 24))).
test(a_holiday_monday_moves_to_tuesday) :-
    result_of(final_report_after_handling_end_holiday_move, ends(period_end(date(2025, 4, 15), 24))).
test(another_holiday_leaves_monday) :-
    result_of(final_report_after_handling_end_other_holiday, ends(period_end(date(2025, 4, 14), 24))).
test(one_working_day_is_stretched_to_the_second) :-
    result_of(final_report_end_two_working_days, ends(period_end(date(2025, 4, 16), 24))).
test(two_working_days_are_not_stretched) :-
    result_of(final_report_end_two_working_days_control, ends(period_end(date(2025, 4, 15), 24))).
test(a_month_end_past_year_9999_moves_off_a_saturday) :-
    result_of(final_report_end_past_year_9999, ends(period_end(date(10000, 1, 17), 24))).
test(absent_holidays_are_asked_for_a_month_end) :-
    result_of(final_report_end_missing_holidays, indeterminate([public_holidays])).
test(an_early_warning_in_the_last_hour_is_met) :-
    result_of(early_warning_at_the_last_hour, met).
test(an_early_warning_one_hour_late_is_not_met) :-
    result_of(early_warning_one_hour_late, not_met).
test(a_notification_within_24_hours_is_met_without_the_key) :-
    result_of(notification_within_24_hours, met).
test(a_notification_after_72_hours_is_not_met_without_the_key) :-
    result_of(notification_after_72_hours, not_met).
test(a_notification_at_the_72_hour_end_is_met) :-
    result_of(notification_at_the_72_hour_limit, met).
test(between_the_limits_the_key_is_asked_for) :-
    result_of(notification_between_limits_missing_key, indeterminate([trust_service_provider_incident_affects_trust_services])).
test(between_the_limits_an_ordinary_notification_is_met) :-
    result_of(notification_between_limits_ordinary, met).
test(between_the_limits_a_trust_service_notification_is_not_met) :-
    result_of(notification_between_limits_trust_service, not_met).
test(a_report_by_the_earliest_last_day_is_met_without_holidays) :-
    result_of(final_report_on_the_earliest_last_day, met).
test(a_report_after_the_earliest_last_day_asks_for_holidays) :-
    result_of(final_report_after_the_earliest_missing_holidays, indeterminate([public_holidays])).
test(a_report_after_the_last_day_with_no_holidays_is_not_met) :-
    result_of(final_report_after_the_earliest_no_holidays, not_met).
test(a_report_on_the_moved_last_day_is_met) :-
    result_of(final_report_on_the_moved_last_day, met).
test(a_report_after_the_moved_last_day_is_not_met) :-
    result_of(final_report_after_the_moved_last_day, not_met).
test(a_bad_action_hour_is_an_input_problem) :-
    result_of(deadline_bad_action_hour, input_problems([wrong_type(action_hour)])).
test(a_profile_that_is_not_a_list_is_an_input_problem) :-
    result_of(deadline_profile_not_a_list, input_problems([wrong_type(profile)])).

test(a_known_step_is_not_an_input_problem, fail) :-
    result_of(early_warning_end, input_problems(_)).
test(a_later_anchor_hour_does_not_end_at_the_earlier_end, fail) :-
    result_of(early_warning_end_from_the_last_hour, ends(period_end(date(2025, 3, 15), 10))).
test(a_trust_service_notification_does_not_end_after_72_hours, fail) :-
    result_of(notification_end_trust_service, ends(period_end(date(2025, 3, 17), 10))).
test(a_given_trust_service_key_is_not_asked_for, fail) :-
    result_of(notification_end_ordinary, indeterminate(_)).
test(a_short_month_does_not_overflow_into_march, fail) :-
    result_of(final_report_end_short_month, ends(period_end(date(2025, 3, 3), 24))).
test(a_saturday_last_day_does_not_stay_on_saturday, fail) :-
    result_of(progress_report_end_saturday_move, ends(period_end(date(2025, 4, 12), 24))).
test(another_holiday_does_not_move_to_tuesday, fail) :-
    result_of(final_report_after_handling_end_other_holiday, ends(period_end(date(2025, 4, 15), 24))).
test(two_working_days_do_not_end_on_the_stretched_day, fail) :-
    result_of(final_report_end_two_working_days_control, ends(period_end(date(2025, 4, 16), 24))).
test(given_holidays_are_not_asked_for, fail) :-
    result_of(final_report_end_plain, indeterminate(_)).
test(an_early_warning_one_hour_late_is_not_met_as_met, fail) :-
    result_of(early_warning_one_hour_late, met).
test(a_notification_at_the_72_hour_end_is_not_late, fail) :-
    result_of(notification_at_the_72_hour_limit, not_met).
test(between_the_limits_a_trust_service_notification_is_not_met_as_met, fail) :-
    result_of(notification_between_limits_trust_service, met).
test(a_report_after_the_earliest_last_day_is_not_met_without_the_holidays, fail) :-
    result_of(final_report_after_the_earliest_missing_holidays, met).
test(a_report_after_the_moved_last_day_is_not_met_as_met, fail) :-
    result_of(final_report_after_the_moved_last_day, met).
test(a_good_action_hour_is_not_an_input_problem, fail) :-
    result_of(early_warning_at_the_last_hour, input_problems(_)).

cp_test_names([the_status_table_names_every_result_family, an_unknown_step_is_an_input_problem, a_known_step_is_answered, the_early_warning_ends_24_hours_after_the_anchor_hour, a_later_anchor_hour_ends_later, an_ordinary_notification_ends_after_72_hours, a_trust_service_notification_ends_after_24_hours, an_absent_trust_service_key_is_asked_for, an_hour_end_past_year_9999_is_valid, a_final_report_ends_on_the_same_day_next_month, a_short_month_ends_on_its_last_day, a_leap_february_ends_on_the_29th, a_saturday_last_day_moves_to_monday, a_holiday_monday_moves_to_tuesday, another_holiday_leaves_monday, one_working_day_is_stretched_to_the_second, two_working_days_are_not_stretched, a_month_end_past_year_9999_moves_off_a_saturday, absent_holidays_are_asked_for_a_month_end, an_early_warning_in_the_last_hour_is_met, an_early_warning_one_hour_late_is_not_met, a_notification_within_24_hours_is_met_without_the_key, a_notification_after_72_hours_is_not_met_without_the_key, a_notification_at_the_72_hour_end_is_met, between_the_limits_the_key_is_asked_for, between_the_limits_an_ordinary_notification_is_met, between_the_limits_a_trust_service_notification_is_not_met, a_report_by_the_earliest_last_day_is_met_without_holidays, a_report_after_the_earliest_last_day_asks_for_holidays, a_report_after_the_last_day_with_no_holidays_is_not_met, a_report_on_the_moved_last_day_is_met, a_report_after_the_moved_last_day_is_not_met, a_bad_action_hour_is_an_input_problem, a_profile_that_is_not_a_list_is_an_input_problem]).
cp_test_fail_names([a_known_step_is_not_an_input_problem, a_later_anchor_hour_does_not_end_at_the_earlier_end, a_trust_service_notification_does_not_end_after_72_hours, a_given_trust_service_key_is_not_asked_for, a_short_month_does_not_overflow_into_march, a_saturday_last_day_does_not_stay_on_saturday, another_holiday_does_not_move_to_tuesday, two_working_days_do_not_end_on_the_stretched_day, given_holidays_are_not_asked_for, an_early_warning_one_hour_late_is_not_met_as_met, a_notification_at_the_72_hour_end_is_not_late, between_the_limits_a_trust_service_notification_is_not_met_as_met, a_report_after_the_earliest_last_day_is_not_met_without_the_holidays, a_report_after_the_moved_last_day_is_not_met_as_met, a_good_action_hour_is_not_an_input_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
