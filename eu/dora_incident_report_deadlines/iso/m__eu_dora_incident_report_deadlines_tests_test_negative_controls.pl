% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_status_values/1, initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_deadline_met/7, notification_period_end_other_reading/7, intermediate_report_delay_notice_deadline_met/9, delay_notice_duty_content/3]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_profile_for/2]).

test(the_status_table_names_both_relief_atoms) :-
    dora_incident_report_deadlines_status_values(StatusValues),
    StatusValues == [weekend_relief_applies, weekend_relief_excluded].
test(the_ordinary_entity_has_the_relief) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_applies).
test(the_credit_institution_is_excluded) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_excluded).
test(a_notified_decision_excludes_the_relief) :-
    dora_incident_report_deadlines_profile_for(systemic_entity_with_decision, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_excluded).
test(an_unstated_exclusion_is_named) :-
    dora_incident_report_deadlines_profile_for(entity_exclusion_unstated, Profile),
    dora_incident_report_deadlines_status(Profile, indeterminate([entity_excluded_from_weekend_relief])).
test(an_unreal_holiday_is_refused) :-
    dora_incident_report_deadlines_profile_for(holiday_list_with_unreal_day, Profile),
    dora_incident_report_deadlines_status(Profile, input_problems([wrong_type(bank_holidays)])).
test(a_leap_day_holiday_is_accepted) :-
    dora_incident_report_deadlines_profile_for(holiday_list_with_leap_day, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_applies).
test(a_classification_at_the_mark_keeps_the_twenty_four_hours) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 2), 10, 0, ends(period_end(date(2025, 12, 2), 10, 0)), _Citations).
test(a_classification_past_the_mark_keeps_four_hours) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 2), 10, 1, ends(period_end(date(2025, 12, 2), 14, 1)), _Citations).
test(a_notification_at_twenty_three_hours_fifty_is_met) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 2), 8, 0, date(2025, 12, 2), 9, 50, met, _Citations).
test(a_notification_at_twenty_four_hours_one_is_not_met) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 2), 8, 0, date(2025, 12, 2), 10, 1, not_met, _Citations).
test(a_saturday_end_moves_to_monday_noon) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(an_excluded_saturday_end_stays) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 6), 9, 15)), _Citations).
test(an_excluded_late_report_is_not_met) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 6), 9, 16, not_met, _Citations).
test(a_relieved_late_report_is_met) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 6), 9, 16, met, _Citations).
test(a_monday_bank_holiday_moves_noon_to_tuesday) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_italy_december, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 9), 12, 0)), _Citations).
test(an_excluded_entity_keeps_the_final_relief) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    final_report_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 0, met, _Citations).
test(a_final_report_after_monday_noon_is_not_met) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    final_report_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 1, not_met, _Citations).
test(by_noon_of_the_first_weekday_is_met_without_holidays) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_holidays_unstated, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 8), 11, 0, met, _Citations).
test(after_noon_of_the_first_weekday_names_the_holidays) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_holidays_unstated, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 8), 13, 0, indeterminate([bank_holidays]), []).
test(a_report_one_minute_before_its_start_is_refused) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 1), 10, 29, input_problems([contradictory_inputs([initial_notification_minute, intermediate_report_minute])]), []).
test(a_report_at_its_start_minute_is_met) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 1), 10, 30, met, _Citations).
test(a_notice_at_the_end_is_met) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 4), 10, 30, met, _Citations).
test(a_notice_one_minute_late_is_not_met) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 4), 10, 31, not_met, _Citations).
test(the_other_reading_starts_at_the_hour) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 30, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 4), 10, 0)), _Citations).
test(the_duty_lists_its_parts_in_order) :-
    delay_notice_duty_content([], duties([inform_competent_authority_of_inability, explain_reasons_for_delay]), [cite(eu_reg_2025_301_art_5_3)]).

test(the_ordinary_entity_is_not_excluded, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_excluded).
test(the_credit_institution_has_no_relief, fail) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_applies).
test(a_notified_decision_does_not_give_the_relief, fail) :-
    dora_incident_report_deadlines_profile_for(systemic_entity_with_decision, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_applies).
test(an_unstated_exclusion_does_not_give_the_relief, fail) :-
    dora_incident_report_deadlines_profile_for(entity_exclusion_unstated, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_applies).
test(a_leap_day_holiday_is_not_refused, fail) :-
    dora_incident_report_deadlines_profile_for(holiday_list_with_leap_day, Profile),
    dora_incident_report_deadlines_status(Profile, input_problems(_Problems)).
test(a_classification_past_the_mark_is_not_cut_short, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 2), 10, 1, ends(period_end(date(2025, 12, 2), 10, 0)), _Citations).
test(a_notification_at_twenty_four_hours_one_is_never_met, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 2), 8, 0, date(2025, 12, 2), 10, 1, met, _Citations).
test(an_excluded_saturday_end_does_not_move, fail) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(a_monday_bank_holiday_does_not_keep_monday_noon, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_italy_december, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(a_final_report_after_monday_noon_is_never_met, fail) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    final_report_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 1, met, _Citations).
test(after_noon_of_the_first_weekday_is_not_met_yet, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_holidays_unstated, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 8), 13, 0, met, _Citations).
test(a_report_before_its_start_is_not_met, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 1), 10, 29, met, _Citations).
test(a_notice_one_minute_late_is_never_met, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 4), 10, 31, met, _Citations).
test(the_other_reading_is_not_the_own_end, fail) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 30, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 4), 10, 30)), _Citations).
test(the_duty_is_not_listed_in_reverse, fail) :-
    delay_notice_duty_content([], duties([explain_reasons_for_delay, inform_competent_authority_of_inability]), _Citations).

cp_test_names([the_status_table_names_both_relief_atoms, the_ordinary_entity_has_the_relief, the_credit_institution_is_excluded, a_notified_decision_excludes_the_relief, an_unstated_exclusion_is_named, an_unreal_holiday_is_refused, a_leap_day_holiday_is_accepted, a_classification_at_the_mark_keeps_the_twenty_four_hours, a_classification_past_the_mark_keeps_four_hours, a_notification_at_twenty_three_hours_fifty_is_met, a_notification_at_twenty_four_hours_one_is_not_met, a_saturday_end_moves_to_monday_noon, an_excluded_saturday_end_stays, an_excluded_late_report_is_not_met, a_relieved_late_report_is_met, a_monday_bank_holiday_moves_noon_to_tuesday, an_excluded_entity_keeps_the_final_relief, a_final_report_after_monday_noon_is_not_met, by_noon_of_the_first_weekday_is_met_without_holidays, after_noon_of_the_first_weekday_names_the_holidays, a_report_one_minute_before_its_start_is_refused, a_report_at_its_start_minute_is_met, a_notice_at_the_end_is_met, a_notice_one_minute_late_is_not_met, the_other_reading_starts_at_the_hour, the_duty_lists_its_parts_in_order]).
cp_test_fail_names([the_ordinary_entity_is_not_excluded, the_credit_institution_has_no_relief, a_notified_decision_does_not_give_the_relief, an_unstated_exclusion_does_not_give_the_relief, a_leap_day_holiday_is_not_refused, a_classification_past_the_mark_is_not_cut_short, a_notification_at_twenty_four_hours_one_is_never_met, an_excluded_saturday_end_does_not_move, a_monday_bank_holiday_does_not_keep_monday_noon, a_final_report_after_monday_noon_is_never_met, after_noon_of_the_first_weekday_is_not_met_yet, a_report_before_its_start_is_not_met, a_notice_one_minute_late_is_never_met, the_other_reading_is_not_the_own_end, the_duty_is_not_listed_in_reverse]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
