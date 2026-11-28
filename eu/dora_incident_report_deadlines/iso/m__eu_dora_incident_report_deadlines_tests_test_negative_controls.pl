% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status_values/1]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_profile_for/2]).

result_of(Subject, Result) :-
    dora_incident_report_deadlines_profile_for(Subject, Case),
    decide_dora_incident_report_deadlines(Case, dora_incident_report_deadlines_verdict(Result, _)).

test(the_status_table_holds_every_near_miss_atom) :-
    dora_incident_report_deadlines_status_values(StatusValues),
    StatusValues == [met, not_met, ends, indeterminate, input_problems].
test(day_limit_governs_at_the_mark) :-
    result_of(initial_classification_at_day_limit, Result),
    Result == ends(period_end(date(2025, 3, 4), 10, 0)).
test(four_hours_govern_a_minute_after_the_mark) :-
    result_of(initial_classification_one_minute_after_day_limit, Result),
    Result == ends(period_end(date(2025, 3, 4), 14, 1)).
test(friday_midnight_end_stays) :-
    result_of(initial_friday_midnight_end, Result),
    Result == ends(period_end(date(2025, 3, 7), 24, 0)).
test(saturday_end_moves_to_monday_noon) :-
    result_of(initial_saturday_end_with_relief, Result),
    Result == ends(period_end(date(2025, 3, 10), 12, 0)).
test(excluded_entity_keeps_the_saturday_end) :-
    result_of(initial_saturday_end_excluded_entity, Result),
    Result == ends(period_end(date(2025, 3, 8), 0, 1)).
test(decision_notified_keeps_the_saturday_end) :-
    result_of(initial_saturday_end_decision_notified, Result),
    Result == ends(period_end(date(2025, 3, 8), 0, 1)).
test(absent_exclusion_is_named) :-
    result_of(initial_saturday_end_exclusion_unknown, Result),
    Result == indeterminate([entity_excluded_from_weekend_relief]).
test(absent_decision_is_named) :-
    result_of(initial_saturday_end_decision_unknown, Result),
    Result == indeterminate([competent_authority_decision_notified]).
test(absent_holidays_are_named) :-
    result_of(initial_saturday_end_holidays_unknown, Result),
    Result == indeterminate([bank_holidays]).
test(monday_holiday_moves_to_tuesday_noon) :-
    result_of(initial_saturday_end_monday_holiday, Result),
    Result == ends(period_end(date(2025, 3, 11), 12, 0)).
test(working_day_needs_no_fact_key) :-
    result_of(initial_working_day_end_holidays_only, Result),
    Result == ends(period_end(date(2025, 3, 3), 14, 0)).
test(hour_twenty_four_is_an_input_problem) :-
    result_of(initial_hour_out_of_range, Result),
    Result == input_problems([wrong_type(awareness_hour)]).
test(hour_twenty_three_is_answered) :-
    result_of(initial_last_hour_of_the_day, Result),
    Result == ends(period_end(date(2025, 3, 4), 3, 0)).
test(year_ten_thousand_end_for_an_excluded_entity) :-
    result_of(initial_end_in_the_year_ten_thousand_excluded_entity, Result),
    Result == ends(period_end(date(10000, 1, 1), 3, 0)).
test(year_ten_thousand_saturday_moves_to_monday_noon) :-
    result_of(initial_end_in_the_year_ten_thousand_with_relief, Result),
    Result == ends(period_end(date(10000, 1, 3), 12, 0)).
test(submission_on_the_end_is_met) :-
    result_of(initial_submission_on_the_end, Result),
    Result == met.
test(submission_a_minute_late_is_not_met) :-
    result_of(initial_submission_one_minute_late, Result),
    Result == not_met.
test(twenty_three_hours_fifty_is_within_twenty_four) :-
    result_of(initial_submission_within_twenty_four_hours_rounded_up, Result),
    Result == met.
test(twenty_four_hours_one_minute_is_outside) :-
    result_of(initial_submission_one_minute_past_twenty_four_hours, Result),
    Result == not_met.
test(by_monday_noon_is_met) :-
    result_of(initial_submission_by_monday_noon, Result),
    Result == met.
test(after_monday_noon_is_not_met) :-
    result_of(initial_submission_after_monday_noon, Result),
    Result == not_met.
test(excluded_entity_on_the_end_is_met) :-
    result_of(initial_submission_excluded_entity_on_the_end, Result),
    Result == met.
test(excluded_entity_after_the_end_is_not_met) :-
    result_of(initial_submission_excluded_entity_after_the_end, Result),
    Result == not_met.
test(decision_notified_on_the_end_is_met) :-
    result_of(initial_submission_decision_notified_on_the_end, Result),
    Result == met.
test(decision_notified_in_relief_is_not_met) :-
    result_of(initial_submission_decision_notified_in_relief, Result),
    Result == not_met.
test(holidays_unknown_by_first_weekday_noon_is_met) :-
    result_of(initial_submission_holidays_unknown_by_first_weekday_noon, Result),
    Result == met.
test(holidays_unknown_after_first_weekday_noon_names_them) :-
    result_of(initial_submission_holidays_unknown_after_first_weekday_noon, Result),
    Result == indeterminate([bank_holidays]).
test(exclusion_unknown_in_relief_names_it) :-
    result_of(initial_submission_exclusion_unknown_in_relief, Result),
    Result == indeterminate([entity_excluded_from_weekend_relief]).
test(exclusion_unknown_after_noon_is_not_met) :-
    result_of(initial_submission_exclusion_unknown_after_noon, Result),
    Result == not_met.
test(decision_unknown_in_relief_names_it) :-
    result_of(initial_submission_decision_unknown_in_relief, Result),
    Result == indeterminate([competent_authority_decision_notified]).
test(decision_unknown_after_noon_is_not_met) :-
    result_of(initial_submission_decision_unknown_after_noon, Result),
    Result == not_met.
test(minute_sixty_is_an_input_problem) :-
    result_of(initial_submission_minute_out_of_range, Result),
    Result == input_problems([wrong_type(initial_notification_minute)]).
test(minute_fifty_nine_is_answered) :-
    result_of(initial_submission_last_minute_of_the_hour, Result),
    Result == met.
test(intermediate_weekday_end) :-
    result_of(intermediate_weekday_end, Result),
    Result == ends(period_end(date(2025, 3, 6), 10, 0)).
test(intermediate_friday_midnight_end_stays) :-
    result_of(intermediate_friday_midnight_end, Result),
    Result == ends(period_end(date(2025, 3, 7), 24, 0)).
test(intermediate_saturday_end_moves) :-
    result_of(intermediate_saturday_end_with_relief, Result),
    Result == ends(period_end(date(2025, 3, 10), 12, 0)).
test(intermediate_excluded_entity_keeps_the_end) :-
    result_of(intermediate_saturday_end_excluded_entity, Result),
    Result == ends(period_end(date(2025, 3, 8), 0, 1)).
test(intermediate_decision_notified_keeps_the_end) :-
    result_of(intermediate_saturday_end_decision_notified, Result),
    Result == ends(period_end(date(2025, 3, 8), 0, 1)).
test(intermediate_absent_exclusion_is_named) :-
    result_of(intermediate_saturday_end_exclusion_unknown, Result),
    Result == indeterminate([entity_excluded_from_weekend_relief]).
test(intermediate_absent_holidays_are_named) :-
    result_of(intermediate_saturday_end_holidays_unknown, Result),
    Result == indeterminate([bank_holidays]).
test(intermediate_new_year_holiday_moves_to_friday_noon) :-
    result_of(intermediate_new_year_holiday, Result),
    Result == ends(period_end(date(2026, 1, 2), 12, 0)).
test(intermediate_new_year_without_holiday_stays) :-
    result_of(intermediate_new_year_without_holiday, Result),
    Result == ends(period_end(date(2026, 1, 1), 23, 0)).
test(intermediate_minute_sixty_is_an_input_problem) :-
    result_of(intermediate_minute_out_of_range, Result),
    Result == input_problems([wrong_type(initial_notification_minute)]).
test(intermediate_minute_fifty_nine_is_answered) :-
    result_of(intermediate_last_minute_of_the_hour, Result),
    Result == ends(period_end(date(2025, 3, 6), 10, 59)).
test(intermediate_submission_on_the_end_is_met) :-
    result_of(intermediate_submission_on_the_end, Result),
    Result == met.
test(intermediate_submission_a_minute_late_is_not_met) :-
    result_of(intermediate_submission_one_minute_late, Result),
    Result == not_met.
test(intermediate_by_holiday_noon_is_met) :-
    result_of(intermediate_submission_by_holiday_relief_noon, Result),
    Result == met.
test(intermediate_after_holiday_noon_is_not_met) :-
    result_of(intermediate_submission_after_holiday_relief_noon, Result),
    Result == not_met.
test(intermediate_in_relief_is_met) :-
    result_of(intermediate_submission_in_relief, Result),
    Result == met.
test(intermediate_excluded_in_relief_is_not_met) :-
    result_of(intermediate_submission_excluded_entity_in_relief, Result),
    Result == not_met.
test(final_working_day_end) :-
    result_of(final_same_day_number, Result),
    Result == ends(period_end(date(2025, 4, 15), 24, 0)).
test(final_bank_holiday_end_moves) :-
    result_of(final_bank_holiday_end, Result),
    Result == ends(period_end(date(2025, 4, 16), 12, 0)).
test(final_end_of_february) :-
    result_of(final_end_of_february, Result),
    Result == ends(period_end(date(2025, 2, 28), 24, 0)).
test(final_end_of_leap_february) :-
    result_of(final_end_of_leap_february, Result),
    Result == ends(period_end(date(2028, 2, 29), 24, 0)).
test(final_sunday_end_moves_to_monday_noon) :-
    result_of(final_sunday_end, Result),
    Result == ends(period_end(date(2025, 6, 2), 12, 0)).
test(final_sunday_end_ignores_the_exclusion) :-
    result_of(final_sunday_end_fact_keys_not_read, Result),
    Result == ends(period_end(date(2025, 6, 2), 12, 0)).
test(final_absent_holidays_are_named) :-
    result_of(final_holidays_unknown, Result),
    Result == indeterminate([bank_holidays]).
test(final_real_date_is_answered) :-
    result_of(final_real_date, Result),
    Result == ends(period_end(date(2025, 3, 28), 24, 0)).
test(final_date_that_does_not_exist_is_an_input_problem) :-
    result_of(final_date_that_does_not_exist, Result),
    Result == input_problems([wrong_type(latest_intermediate_report_date)]).
test(final_duplicate_holidays_is_an_input_problem) :-
    result_of(final_duplicate_holidays, Result),
    Result == input_problems([duplicate_key(bank_holidays)]).
test(final_unknown_key_is_an_input_problem) :-
    result_of(final_unknown_key, Result),
    Result == input_problems([unknown_key(colour)]).
test(final_not_an_attribute_list_is_an_input_problem) :-
    result_of(final_not_an_attribute_list, Result),
    Result == input_problems([wrong_type(profile)]).
test(final_last_minute_of_the_end_day_is_met) :-
    result_of(final_submission_last_minute_of_the_end_day, Result),
    Result == met.
test(final_midnight_after_the_end_is_met) :-
    result_of(final_submission_at_midnight_after_the_end, Result),
    Result == met.
test(final_one_minute_after_midnight_is_not_met) :-
    result_of(final_submission_one_minute_after_midnight, Result),
    Result == not_met.
test(final_by_monday_noon_is_met) :-
    result_of(final_submission_by_monday_noon, Result),
    Result == met.
test(final_after_monday_noon_is_not_met) :-
    result_of(final_submission_after_monday_noon, Result),
    Result == not_met.
test(final_holidays_unknown_by_monday_noon_is_met) :-
    result_of(final_submission_holidays_unknown_by_monday_noon, Result),
    Result == met.
test(final_holidays_unknown_after_monday_noon_names_them) :-
    result_of(final_submission_holidays_unknown_after_monday_noon, Result),
    Result == indeterminate([bank_holidays]).

test(a_minute_after_the_mark_is_not_cut_short, fail) :-
    result_of(initial_classification_one_minute_after_day_limit, ends(period_end(date(2025, 3, 4), 10, 0))).
test(saturday_end_with_relief_does_not_stay, fail) :-
    result_of(initial_saturday_end_with_relief, ends(period_end(date(2025, 3, 8), 0, 1))).
test(friday_midnight_end_does_not_move, fail) :-
    result_of(initial_friday_midnight_end, ends(period_end(date(2025, 3, 10), 12, 0))).
test(excluded_entity_gets_no_monday_noon, fail) :-
    result_of(initial_saturday_end_excluded_entity, ends(period_end(date(2025, 3, 10), 12, 0))).
test(decision_notified_gets_no_monday_noon, fail) :-
    result_of(initial_saturday_end_decision_notified, ends(period_end(date(2025, 3, 10), 12, 0))).
test(absent_exclusion_is_not_an_end, fail) :-
    result_of(initial_saturday_end_exclusion_unknown, ends(_)).
test(absent_decision_is_not_an_end, fail) :-
    result_of(initial_saturday_end_decision_unknown, ends(_)).
test(absent_holidays_are_not_an_end, fail) :-
    result_of(initial_saturday_end_holidays_unknown, ends(_)).
test(given_keys_are_not_indeterminate, fail) :-
    result_of(initial_saturday_end_with_relief, indeterminate(_)).
test(monday_holiday_is_not_monday_noon, fail) :-
    result_of(initial_saturday_end_monday_holiday, ends(period_end(date(2025, 3, 10), 12, 0))).
test(working_day_with_the_list_is_not_indeterminate, fail) :-
    result_of(initial_working_day_end_holidays_only, indeterminate(_)).
test(hour_twenty_three_is_no_input_problem, fail) :-
    result_of(initial_last_hour_of_the_day, input_problems(_)).
test(submission_a_minute_late_is_not_met_pair, fail) :-
    result_of(initial_submission_one_minute_late, met).
test(twenty_four_hours_one_minute_is_not_met_pair, fail) :-
    result_of(initial_submission_one_minute_past_twenty_four_hours, met).
test(after_monday_noon_is_not_met_pair, fail) :-
    result_of(initial_submission_after_monday_noon, met).
test(excluded_entity_after_the_end_is_not_met_pair, fail) :-
    result_of(initial_submission_excluded_entity_after_the_end, met).
test(decision_notified_in_relief_is_not_met_pair, fail) :-
    result_of(initial_submission_decision_notified_in_relief, met).
test(holidays_unknown_after_noon_is_not_met_pair, fail) :-
    result_of(initial_submission_holidays_unknown_after_first_weekday_noon, met).
test(exclusion_unknown_after_noon_is_not_indeterminate, fail) :-
    result_of(initial_submission_exclusion_unknown_after_noon, indeterminate(_)).
test(decision_unknown_after_noon_is_not_indeterminate, fail) :-
    result_of(initial_submission_decision_unknown_after_noon, indeterminate(_)).
test(minute_fifty_nine_is_no_input_problem, fail) :-
    result_of(initial_submission_last_minute_of_the_hour, input_problems(_)).
test(intermediate_saturday_end_with_relief_does_not_stay, fail) :-
    result_of(intermediate_saturday_end_with_relief, ends(period_end(date(2025, 3, 8), 0, 1))).
test(intermediate_new_year_without_holiday_does_not_move, fail) :-
    result_of(intermediate_new_year_without_holiday, ends(period_end(date(2026, 1, 2), 12, 0))).
test(intermediate_submission_a_minute_late_is_not_met_pair, fail) :-
    result_of(intermediate_submission_one_minute_late, met).
test(intermediate_excluded_in_relief_is_not_met_pair, fail) :-
    result_of(intermediate_submission_excluded_entity_in_relief, met).
test(final_bank_holiday_end_does_not_stay, fail) :-
    result_of(final_bank_holiday_end, ends(period_end(date(2025, 4, 15), 24, 0))).
test(final_end_of_leap_february_is_not_the_twenty_eighth, fail) :-
    result_of(final_end_of_leap_february, ends(period_end(date(2028, 2, 28), 24, 0))).
test(final_sunday_end_excluded_entity_keeps_its_relief, fail) :-
    result_of(final_sunday_end_fact_keys_not_read, ends(period_end(date(2025, 6, 1), 24, 0))).
test(final_given_holidays_are_not_indeterminate, fail) :-
    result_of(final_same_day_number, indeterminate(_)).
test(final_date_that_does_not_exist_is_not_an_end, fail) :-
    result_of(final_date_that_does_not_exist, ends(_)).
test(final_one_minute_after_midnight_is_not_met_pair, fail) :-
    result_of(final_submission_one_minute_after_midnight, met).
test(final_after_monday_noon_is_not_met_pair, fail) :-
    result_of(final_submission_after_monday_noon, met).
test(final_holidays_unknown_after_monday_noon_is_not_met_pair, fail) :-
    result_of(final_submission_holidays_unknown_after_monday_noon, met).

cp_test_names([the_status_table_holds_every_near_miss_atom, day_limit_governs_at_the_mark, four_hours_govern_a_minute_after_the_mark, friday_midnight_end_stays, saturday_end_moves_to_monday_noon, excluded_entity_keeps_the_saturday_end, decision_notified_keeps_the_saturday_end, absent_exclusion_is_named, absent_decision_is_named, absent_holidays_are_named, monday_holiday_moves_to_tuesday_noon, working_day_needs_no_fact_key, hour_twenty_four_is_an_input_problem, hour_twenty_three_is_answered, year_ten_thousand_end_for_an_excluded_entity, year_ten_thousand_saturday_moves_to_monday_noon, submission_on_the_end_is_met, submission_a_minute_late_is_not_met, twenty_three_hours_fifty_is_within_twenty_four, twenty_four_hours_one_minute_is_outside, by_monday_noon_is_met, after_monday_noon_is_not_met, excluded_entity_on_the_end_is_met, excluded_entity_after_the_end_is_not_met, decision_notified_on_the_end_is_met, decision_notified_in_relief_is_not_met, holidays_unknown_by_first_weekday_noon_is_met, holidays_unknown_after_first_weekday_noon_names_them, exclusion_unknown_in_relief_names_it, exclusion_unknown_after_noon_is_not_met, decision_unknown_in_relief_names_it, decision_unknown_after_noon_is_not_met, minute_sixty_is_an_input_problem, minute_fifty_nine_is_answered, intermediate_weekday_end, intermediate_friday_midnight_end_stays, intermediate_saturday_end_moves, intermediate_excluded_entity_keeps_the_end, intermediate_decision_notified_keeps_the_end, intermediate_absent_exclusion_is_named, intermediate_absent_holidays_are_named, intermediate_new_year_holiday_moves_to_friday_noon, intermediate_new_year_without_holiday_stays, intermediate_minute_sixty_is_an_input_problem, intermediate_minute_fifty_nine_is_answered, intermediate_submission_on_the_end_is_met, intermediate_submission_a_minute_late_is_not_met, intermediate_by_holiday_noon_is_met, intermediate_after_holiday_noon_is_not_met, intermediate_in_relief_is_met, intermediate_excluded_in_relief_is_not_met, final_working_day_end, final_bank_holiday_end_moves, final_end_of_february, final_end_of_leap_february, final_sunday_end_moves_to_monday_noon, final_sunday_end_ignores_the_exclusion, final_absent_holidays_are_named, final_real_date_is_answered, final_date_that_does_not_exist_is_an_input_problem, final_duplicate_holidays_is_an_input_problem, final_unknown_key_is_an_input_problem, final_not_an_attribute_list_is_an_input_problem, final_last_minute_of_the_end_day_is_met, final_midnight_after_the_end_is_met, final_one_minute_after_midnight_is_not_met, final_by_monday_noon_is_met, final_after_monday_noon_is_not_met, final_holidays_unknown_by_monday_noon_is_met, final_holidays_unknown_after_monday_noon_names_them]).
cp_test_fail_names([a_minute_after_the_mark_is_not_cut_short, saturday_end_with_relief_does_not_stay, friday_midnight_end_does_not_move, excluded_entity_gets_no_monday_noon, decision_notified_gets_no_monday_noon, absent_exclusion_is_not_an_end, absent_decision_is_not_an_end, absent_holidays_are_not_an_end, given_keys_are_not_indeterminate, monday_holiday_is_not_monday_noon, working_day_with_the_list_is_not_indeterminate, hour_twenty_three_is_no_input_problem, submission_a_minute_late_is_not_met_pair, twenty_four_hours_one_minute_is_not_met_pair, after_monday_noon_is_not_met_pair, excluded_entity_after_the_end_is_not_met_pair, decision_notified_in_relief_is_not_met_pair, holidays_unknown_after_noon_is_not_met_pair, exclusion_unknown_after_noon_is_not_indeterminate, decision_unknown_after_noon_is_not_indeterminate, minute_fifty_nine_is_no_input_problem, intermediate_saturday_end_with_relief_does_not_stay, intermediate_new_year_without_holiday_does_not_move, intermediate_submission_a_minute_late_is_not_met_pair, intermediate_excluded_in_relief_is_not_met_pair, final_bank_holiday_end_does_not_stay, final_end_of_leap_february_is_not_the_twenty_eighth, final_sunday_end_excluded_entity_keeps_its_relief, final_given_holidays_are_not_indeterminate, final_date_that_does_not_exist_is_not_an_end, final_one_minute_after_midnight_is_not_met_pair, final_after_monday_noon_is_not_met_pair, final_holidays_unknown_after_monday_noon_is_not_met_pair]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
