% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [dora_incident_report_deadlines_status_values/1, initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_period_end/4, final_report_deadline_met/7, notification_period_end_other_reading/7, notification_period_end_other_reading/10, initial_notification_delay_notice_period_end/9, delay_notice_duty_content/3]).

relief_open_profile([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).

relief_open_without_holidays_profile([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false)]).

test(the_status_table_holds_met_and_not_met) :-
    dora_incident_report_deadlines_status_values(StatusValues),
    member(met, StatusValues),
    member(not_met, StatusValues).
test(r1_excluded_entity_keeps_the_saturday_end) :-
    intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, true)], date(2025, 12, 3), 10, 0, ends(period_end(date(2025, 12, 6), 10, 0)), _Citations).
test(r1_near_miss_a_non_excluded_entity_is_asked_for_the_decision) :-
    intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, false)], date(2025, 12, 3), 10, 0, indeterminate([competent_authority_decision_notified]), []).
test(r2_a_notified_decision_keeps_the_saturday_end) :-
    intermediate_report_period_end([attribute(competent_authority_decision_notified, true)], date(2025, 12, 3), 10, 0, ends(period_end(date(2025, 12, 6), 10, 0)), _Citations).
test(r2_near_miss_no_decision_asks_for_the_bank_holidays) :-
    relief_open_without_holidays_profile(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 10, 0, indeterminate([bank_holidays]), []).
test(r3_a_working_day_settles_the_end) :-
    intermediate_report_period_end([attribute(bank_holidays, [])], date(2025, 12, 1), 10, 30, ends(period_end(date(2025, 12, 4), 10, 30)), _Citations).
test(r3_near_miss_without_the_list_the_exclusion_is_asked_for) :-
    intermediate_report_period_end([], date(2025, 12, 1), 10, 30, indeterminate([entity_excluded_from_weekend_relief]), []).
test(r7_a_listed_thursday_moves_to_noon_of_friday) :-
    intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2025, 12, 4)])], date(2025, 12, 1), 10, 30, ends(period_end(date(2025, 12, 5), 12, 0)), _Citations).
test(r7_a_saturday_end_moves_to_noon_of_monday) :-
    relief_open_profile(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 10, 0, ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(r4_an_empty_profile_names_the_exclusion) :-
    intermediate_report_period_end([], date(2025, 12, 3), 10, 0, indeterminate([entity_excluded_from_weekend_relief]), []).
test(friday_midnight_stays_on_friday) :-
    relief_open_profile(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 0, 0, ends(period_end(date(2025, 12, 5), 24, 0)), _Citations).
test(near_miss_saturday_after_midnight_moves_to_monday) :-
    relief_open_profile(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 0, 1, ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(classification_at_the_day_limit_ends_at_the_day_limit) :-
    relief_open_profile(Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 2), 9, 0, ends(period_end(date(2025, 12, 2), 9, 0)), _Citations).
test(near_miss_classification_one_minute_later_has_four_hours) :-
    relief_open_profile(Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 2), 9, 1, ends(period_end(date(2025, 12, 2), 13, 1)), _Citations).
test(the_day_limit_cuts_the_four_hours_short) :-
    relief_open_profile(Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 2), 7, 0, ends(period_end(date(2025, 12, 2), 9, 0)), _Citations).
test(near_miss_an_early_classification_keeps_four_hours) :-
    relief_open_profile(Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, ends(period_end(date(2025, 12, 2), 0, 30)), _Citations).
test(s1_a_submission_at_the_end_is_met_whatever_the_keys) :-
    initial_notification_deadline_met([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 0, met, _Citations).
test(s4_one_minute_later_on_a_working_day_is_not_met) :-
    initial_notification_deadline_met([attribute(bank_holidays, [])], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 1, not_met, _Citations).
test(s2_an_excluded_entity_late_on_saturday_is_not_met) :-
    intermediate_report_deadline_met([attribute(entity_excluded_from_weekend_relief, true)], date(2025, 12, 3), 10, 0, date(2025, 12, 6), 10, 1, not_met, _Citations).
test(s3_a_notified_decision_late_on_saturday_is_not_met) :-
    intermediate_report_deadline_met([attribute(competent_authority_decision_notified, true)], date(2025, 12, 3), 10, 0, date(2025, 12, 6), 10, 1, not_met, _Citations).
test(s9_near_miss_with_the_relief_open_is_met) :-
    relief_open_profile(Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 6), 10, 1, met, _Citations).
test(s5_at_noon_of_the_next_working_day_is_met) :-
    relief_open_profile(Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 0, met, _Citations).
test(s5_near_miss_one_minute_after_noon_is_not_met) :-
    relief_open_profile(Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 1, not_met, _Citations).
test(s8_by_noon_of_the_first_weekday_is_met_without_the_list) :-
    relief_open_without_holidays_profile(Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 11, 0, met, _Citations).
test(s8_near_miss_after_noon_asks_for_the_list) :-
    relief_open_without_holidays_profile(Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 1, indeterminate([bank_holidays]), []).
test(s8_a_weekday_end_late_without_the_list_asks_for_it) :-
    relief_open_without_holidays_profile(Profile),
    initial_notification_deadline_met(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 1, indeterminate([bank_holidays]), []).
test(f1_a_friday_month_end_stays) :-
    final_report_period_end([attribute(bank_holidays, [])], date(2025, 1, 31), ends(period_end(date(2025, 2, 28), 24, 0)), _Citations).
test(f3_a_saturday_month_end_moves_to_monday_noon) :-
    final_report_period_end([attribute(bank_holidays, [])], date(2025, 11, 6), ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(f3_the_fact_keys_do_not_reach_the_final_report) :-
    final_report_period_end([attribute(entity_excluded_from_weekend_relief, true), attribute(bank_holidays, [])], date(2025, 11, 6), ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(f2_without_the_list_the_list_is_asked_for) :-
    final_report_period_end([], date(2025, 11, 6), indeterminate([bank_holidays]), []).
test(g1_at_midnight_is_met) :-
    final_report_deadline_met([attribute(bank_holidays, [])], date(2025, 1, 31), date(2025, 3, 1), 0, 0, met, _Citations).
test(g2_one_minute_after_midnight_is_not_met) :-
    final_report_deadline_met([attribute(bank_holidays, [])], date(2025, 1, 31), date(2025, 3, 1), 0, 1, not_met, _Citations).
test(g4_one_minute_after_a_weekday_month_end_without_the_list_asks_for_it) :-
    final_report_deadline_met([], date(2025, 1, 31), date(2025, 3, 1), 0, 1, indeterminate([bank_holidays]), []).
test(g3_at_noon_of_the_next_working_day_is_met) :-
    final_report_deadline_met([attribute(bank_holidays, [])], date(2025, 11, 6), date(2025, 12, 8), 12, 0, met, _Citations).
test(g3_near_miss_after_noon_is_not_met) :-
    final_report_deadline_met([attribute(bank_holidays, [])], date(2025, 11, 6), date(2025, 12, 8), 12, 1, not_met, _Citations).
test(the_other_reading_counts_from_the_start_of_the_hour) :-
    relief_open_profile(Profile),
    notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 30, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 4), 10, 0)), _Citations).
test(the_other_reading_reads_the_relief_on_the_own_day) :-
    relief_open_profile(Profile),
    notification_period_end_other_reading(Profile, date(2025, 12, 2), 0, 30, _Reading, ends(period_end(date(2025, 12, 4), 24, 0)), _Citations).
test(near_miss_an_own_saturday_end_moves_the_other_reading_too) :-
    relief_open_profile(Profile),
    notification_period_end_other_reading(Profile, date(2025, 12, 3), 0, 30, _Reading, ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(the_other_reading_of_the_initial_notification_is_on_the_hour) :-
    notification_period_end_other_reading([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 8, 0, date(2025, 12, 1), 10, 20, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 1), 14, 0)), [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).
test(the_other_reading_of_the_initial_notification_names_the_exclusion) :-
    notification_period_end_other_reading([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, drafters_reading(start_of_hour), indeterminate([entity_excluded_from_weekend_relief]), []).
test(the_delay_notice_end_cites_article_5_3) :-
    relief_open_profile(Profile),
    initial_notification_delay_notice_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, ends(period_end(date(2025, 12, 1), 13, 0)), Citations),
    member(cite(eu_reg_2025_301_art_5_3), Citations).
test(the_duty_content_for_a_good_profile) :-
    delay_notice_duty_content([], duties([inform_competent_authority_of_inability, explain_reasons_for_delay]), _Citations).
test(near_miss_the_duty_content_refuses_a_bad_profile) :-
    delay_notice_duty_content(not_a_list, input_problems([wrong_type(profile)]), []).
test(hour_twenty_three_minute_fifty_nine_is_accepted) :-
    relief_open_profile(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 1), 23, 59, ends(period_end(date(2025, 12, 4), 23, 59)), _Citations).
test(near_miss_hour_twenty_four_is_refused) :-
    relief_open_profile(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 1), 24, 0, input_problems([wrong_type(initial_notification_hour)]), []).

test(r1_near_miss_a_non_excluded_entity_does_not_keep_the_saturday_end, fail) :-
    intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, false)], date(2025, 12, 3), 10, 0, ends(period_end(date(2025, 12, 6), 10, 0)), _Citations).
test(r2_near_miss_no_decision_does_not_keep_the_saturday_end, fail) :-
    relief_open_without_holidays_profile(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 10, 0, ends(period_end(date(2025, 12, 6), 10, 0)), _Citations).
test(r3_near_miss_without_the_list_no_end, fail) :-
    intermediate_report_period_end([], date(2025, 12, 1), 10, 30, ends(period_end(date(2025, 12, 4), 10, 30)), _Citations).
test(r7_near_miss_a_listed_thursday_does_not_keep_its_end, fail) :-
    intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2025, 12, 4)])], date(2025, 12, 1), 10, 30, ends(period_end(date(2025, 12, 4), 10, 30)), _Citations).
test(r4_an_empty_profile_does_not_name_the_decision, fail) :-
    intermediate_report_period_end([], date(2025, 12, 3), 10, 0, indeterminate([competent_authority_decision_notified]), _Citations).
test(near_miss_saturday_after_midnight_does_not_stay, fail) :-
    relief_open_profile(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 0, 1, ends(period_end(date(2025, 12, 6), 0, 1)), _Citations).
test(near_miss_classification_one_minute_later_is_not_cut, fail) :-
    relief_open_profile(Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 2), 9, 1, ends(period_end(date(2025, 12, 2), 9, 0)), _Citations).
test(s4_one_minute_later_on_a_working_day_is_not_met_alone, fail) :-
    initial_notification_deadline_met([attribute(bank_holidays, [])], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 1, met, _Citations).
test(s2_an_excluded_entity_is_not_met_by_the_relief, fail) :-
    intermediate_report_deadline_met([attribute(entity_excluded_from_weekend_relief, true)], date(2025, 12, 3), 10, 0, date(2025, 12, 6), 10, 1, met, _Citations).
test(s5_near_miss_one_minute_after_noon_is_not_met_alone, fail) :-
    relief_open_profile(Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 1, met, _Citations).
test(s8_near_miss_after_noon_is_not_met_without_the_list, fail) :-
    relief_open_without_holidays_profile(Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 1, met, _Citations).
test(f3_an_excluded_entity_does_not_keep_the_saturday_month_end, fail) :-
    final_report_period_end([attribute(entity_excluded_from_weekend_relief, true), attribute(bank_holidays, [])], date(2025, 11, 6), ends(period_end(date(2025, 12, 6), 24, 0)), _Citations).
test(the_other_reading_is_not_the_own_end, fail) :-
    relief_open_profile(Profile),
    notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 30, _Reading, ends(period_end(date(2025, 12, 4), 10, 30)), _Citations).
test(near_miss_the_other_reading_of_the_initial_notification_is_not_the_own_end, fail) :-
    notification_period_end_other_reading([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 8, 0, date(2025, 12, 1), 10, 20, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 1), 14, 20)), _Citations).
test(the_own_end_does_not_cite_article_5_3, fail) :-
    relief_open_profile(Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, _Result, Citations),
    member(cite(eu_reg_2025_301_art_5_3), Citations).
test(near_miss_a_bad_profile_gets_no_duties, fail) :-
    delay_notice_duty_content(not_a_list, duties(_DutyList), _Citations).
test(near_miss_hour_twenty_four_gets_no_end, fail) :-
    relief_open_profile(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 1), 24, 0, ends(_PeriodEnd), _Citations).

cp_test_names([the_status_table_holds_met_and_not_met, r1_excluded_entity_keeps_the_saturday_end, r1_near_miss_a_non_excluded_entity_is_asked_for_the_decision, r2_a_notified_decision_keeps_the_saturday_end, r2_near_miss_no_decision_asks_for_the_bank_holidays, r3_a_working_day_settles_the_end, r3_near_miss_without_the_list_the_exclusion_is_asked_for, r7_a_listed_thursday_moves_to_noon_of_friday, r7_a_saturday_end_moves_to_noon_of_monday, r4_an_empty_profile_names_the_exclusion, friday_midnight_stays_on_friday, near_miss_saturday_after_midnight_moves_to_monday, classification_at_the_day_limit_ends_at_the_day_limit, near_miss_classification_one_minute_later_has_four_hours, the_day_limit_cuts_the_four_hours_short, near_miss_an_early_classification_keeps_four_hours, s1_a_submission_at_the_end_is_met_whatever_the_keys, s4_one_minute_later_on_a_working_day_is_not_met, s2_an_excluded_entity_late_on_saturday_is_not_met, s3_a_notified_decision_late_on_saturday_is_not_met, s9_near_miss_with_the_relief_open_is_met, s5_at_noon_of_the_next_working_day_is_met, s5_near_miss_one_minute_after_noon_is_not_met, s8_by_noon_of_the_first_weekday_is_met_without_the_list, s8_near_miss_after_noon_asks_for_the_list, s8_a_weekday_end_late_without_the_list_asks_for_it, f1_a_friday_month_end_stays, f3_a_saturday_month_end_moves_to_monday_noon, f3_the_fact_keys_do_not_reach_the_final_report, f2_without_the_list_the_list_is_asked_for, g1_at_midnight_is_met, g2_one_minute_after_midnight_is_not_met, g4_one_minute_after_a_weekday_month_end_without_the_list_asks_for_it, g3_at_noon_of_the_next_working_day_is_met, g3_near_miss_after_noon_is_not_met, the_other_reading_counts_from_the_start_of_the_hour, the_other_reading_reads_the_relief_on_the_own_day, near_miss_an_own_saturday_end_moves_the_other_reading_too, the_other_reading_of_the_initial_notification_is_on_the_hour, the_other_reading_of_the_initial_notification_names_the_exclusion, the_delay_notice_end_cites_article_5_3, the_duty_content_for_a_good_profile, near_miss_the_duty_content_refuses_a_bad_profile, hour_twenty_three_minute_fifty_nine_is_accepted, near_miss_hour_twenty_four_is_refused]).
cp_test_fail_names([r1_near_miss_a_non_excluded_entity_does_not_keep_the_saturday_end, r2_near_miss_no_decision_does_not_keep_the_saturday_end, r3_near_miss_without_the_list_no_end, r7_near_miss_a_listed_thursday_does_not_keep_its_end, r4_an_empty_profile_does_not_name_the_decision, near_miss_saturday_after_midnight_does_not_stay, near_miss_classification_one_minute_later_is_not_cut, s4_one_minute_later_on_a_working_day_is_not_met_alone, s2_an_excluded_entity_is_not_met_by_the_relief, s5_near_miss_one_minute_after_noon_is_not_met_alone, s8_near_miss_after_noon_is_not_met_without_the_list, f3_an_excluded_entity_does_not_keep_the_saturday_month_end, the_other_reading_is_not_the_own_end, near_miss_the_other_reading_of_the_initial_notification_is_not_the_own_end, the_own_end_does_not_cite_article_5_3, near_miss_a_bad_profile_gets_no_duties, near_miss_hour_twenty_four_gets_no_end]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
