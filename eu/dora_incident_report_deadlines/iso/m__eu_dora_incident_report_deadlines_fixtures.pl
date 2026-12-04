% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_subject/1, dora_incident_report_deadlines_profile_for/2, dora_incident_report_deadlines_assess/2, dora_incident_report_deadlines_request_for/2, dora_incident_report_deadlines_expected_status/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2]).

relief_open_profile([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).

relief_open_without_holidays_profile([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false)]).

holidays_only_profile([attribute(bank_holidays, [])]).

dora_incident_report_deadlines_case(final_report_end_of_february, final_report_period_end(Profile, date(2025, 1, 31)), ends(period_end(date(2025, 2, 28), 24, 0))) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(final_report_leap_february, final_report_period_end(Profile, date(2028, 1, 31)), ends(period_end(date(2028, 2, 29), 24, 0))) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(final_report_same_date_next_month, final_report_period_end(Profile, date(2025, 3, 15)), ends(period_end(date(2025, 4, 15), 24, 0))) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(final_report_saturday_moves_to_monday_noon, final_report_period_end(Profile, date(2025, 11, 6)), ends(period_end(date(2025, 12, 8), 12, 0))) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(final_report_bank_holiday_monday_moves_to_tuesday, final_report_period_end([attribute(bank_holidays, [date(2025, 12, 8)])], date(2025, 11, 6)), ends(period_end(date(2025, 12, 9), 12, 0))).
dora_incident_report_deadlines_case(final_report_saturday_without_holidays, final_report_period_end([], date(2025, 11, 6)), indeterminate([bank_holidays])).
dora_incident_report_deadlines_case(final_report_submitted_at_midnight, final_report_deadline_met(Profile, date(2025, 1, 31), date(2025, 3, 1), 0, 0), met) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(final_report_submitted_one_minute_after_midnight, final_report_deadline_met(Profile, date(2025, 1, 31), date(2025, 3, 1), 0, 1), not_met) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(final_report_by_noon_of_first_weekday, final_report_deadline_met([], date(2025, 11, 6), date(2025, 12, 8), 12, 0), met).
dora_incident_report_deadlines_case(final_report_after_noon_without_holidays, final_report_deadline_met([], date(2025, 11, 6), date(2025, 12, 8), 12, 1), indeterminate([bank_holidays])).
dora_incident_report_deadlines_case(final_report_after_noon_with_holidays, final_report_deadline_met(Profile, date(2025, 11, 6), date(2025, 12, 8), 12, 1), not_met) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(initial_notification_four_hours_past_midnight, initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30), ends(period_end(date(2025, 12, 2), 0, 30))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(initial_notification_other_reading_past_midnight, notification_period_end_other_reading(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30), ends(period_end(date(2025, 12, 1), 24, 0))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(initial_notification_classification_at_day_limit, initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 2), 9, 0), ends(period_end(date(2025, 12, 2), 9, 0))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(initial_notification_classification_one_minute_after_day_limit, initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 2), 9, 1), ends(period_end(date(2025, 12, 2), 13, 1))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(initial_notification_late_classification, initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 3), 10, 15), ends(period_end(date(2025, 12, 3), 14, 15))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(initial_notification_day_limit_cuts_four_hours, initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 2), 7, 0), ends(period_end(date(2025, 12, 2), 9, 0))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(initial_notification_submitted_at_end, initial_notification_deadline_met([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 0), met).
dora_incident_report_deadlines_case(initial_notification_one_minute_late_on_working_day, initial_notification_deadline_met(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 1), not_met) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(initial_notification_one_minute_late_empty_profile, initial_notification_deadline_met([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 1), indeterminate([entity_excluded_from_weekend_relief])).
dora_incident_report_deadlines_case(initial_notification_twenty_three_hours_fifty, initial_notification_deadline_met(Profile, date(2025, 12, 1), 8, 0, date(2025, 12, 2), 7, 0, date(2025, 12, 2), 7, 50), met) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(initial_notification_twenty_four_hours_one_minute, initial_notification_deadline_met(Profile, date(2025, 12, 1), 8, 0, date(2025, 12, 2), 7, 0, date(2025, 12, 2), 8, 1), not_met) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(initial_notification_into_year_ten_thousand, initial_notification_period_end([attribute(entity_excluded_from_weekend_relief, true)], date(9999, 12, 31), 23, 0, date(9999, 12, 31), 23, 0), ends(period_end(date(10000, 1, 1), 3, 0))).
dora_incident_report_deadlines_case(intermediate_report_to_the_minute, intermediate_report_period_end(Profile, date(2025, 12, 1), 10, 30), ends(period_end(date(2025, 12, 4), 10, 30))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(intermediate_report_other_reading_start_of_hour, notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 30), ends(period_end(date(2025, 12, 4), 10, 0))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(intermediate_report_ending_at_midnight, intermediate_report_period_end(Profile, date(2025, 12, 2), 0, 0), ends(period_end(date(2025, 12, 4), 24, 0))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(intermediate_report_friday_midnight_stays_friday, intermediate_report_period_end(Profile, date(2025, 12, 3), 0, 0), ends(period_end(date(2025, 12, 5), 24, 0))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(intermediate_report_saturday_after_midnight_relieved, intermediate_report_period_end(Profile, date(2025, 12, 3), 0, 1), ends(period_end(date(2025, 12, 8), 12, 0))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(intermediate_report_other_reading_relief_on_own_day, notification_period_end_other_reading(Profile, date(2025, 12, 2), 0, 30), ends(period_end(date(2025, 12, 4), 24, 0))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(intermediate_report_saturday_empty_profile, intermediate_report_period_end([], date(2025, 12, 3), 10, 0), indeterminate([entity_excluded_from_weekend_relief])).
dora_incident_report_deadlines_case(intermediate_report_saturday_decision_absent, intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, false)], date(2025, 12, 3), 10, 0), indeterminate([competent_authority_decision_notified])).
dora_incident_report_deadlines_case(intermediate_report_saturday_holidays_absent, intermediate_report_period_end(Profile, date(2025, 12, 3), 10, 0), indeterminate([bank_holidays])) :-
    relief_open_without_holidays_profile(Profile).
dora_incident_report_deadlines_case(intermediate_report_saturday_relieved, intermediate_report_period_end(Profile, date(2025, 12, 3), 10, 0), ends(period_end(date(2025, 12, 8), 12, 0))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(intermediate_report_saturday_excluded_entity, intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, true)], date(2025, 12, 3), 10, 0), ends(period_end(date(2025, 12, 6), 10, 0))).
dora_incident_report_deadlines_case(intermediate_report_saturday_authority_decision, intermediate_report_period_end([attribute(competent_authority_decision_notified, true)], date(2025, 12, 3), 10, 0), ends(period_end(date(2025, 12, 6), 10, 0))).
dora_incident_report_deadlines_case(intermediate_report_by_noon_of_first_weekday, intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 11, 0), met) :-
    relief_open_without_holidays_profile(Profile).
dora_incident_report_deadlines_case(intermediate_report_at_noon_of_next_working_day, intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 0), met) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(intermediate_report_after_noon_of_next_working_day, intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 1), not_met) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(delay_notice_intermediate_end, intermediate_report_delay_notice_period_end(Profile, date(2025, 12, 3), 10, 0), ends(period_end(date(2025, 12, 8), 12, 0))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(delay_notice_intermediate_at_noon, intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 0), met) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(delay_notice_intermediate_after_noon, intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 1), not_met) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(delay_notice_initial_end, initial_notification_delay_notice_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0), ends(period_end(date(2025, 12, 1), 13, 0))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(delay_notice_initial_at_end, initial_notification_delay_notice_deadline_met([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 0), met).
dora_incident_report_deadlines_case(delay_notice_initial_one_minute_late, initial_notification_delay_notice_deadline_met(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 1), not_met) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(delay_notice_final_end, final_report_delay_notice_period_end(Profile, date(2025, 11, 6)), ends(period_end(date(2025, 12, 8), 12, 0))) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(delay_notice_final_before_midnight, final_report_delay_notice_deadline_met(Profile, date(2025, 1, 31), date(2025, 2, 28), 23, 59), met) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(delay_notice_final_after_midnight, final_report_delay_notice_deadline_met(Profile, date(2025, 1, 31), date(2025, 3, 1), 0, 1), not_met) :-
    holidays_only_profile(Profile).
dora_incident_report_deadlines_case(delay_notice_duty, delay_notice_duty_content([]), duties([inform_competent_authority_of_inability, explain_reasons_for_delay])).
dora_incident_report_deadlines_case(delay_notice_duty_bad_profile, delay_notice_duty_content(not_a_list), input_problems([wrong_type(profile)])).
dora_incident_report_deadlines_case(input_hour_and_minute_out_of_range, intermediate_report_period_end([], date(2025, 12, 1), 24, 60), input_problems([wrong_type(initial_notification_hour), wrong_type(initial_notification_minute)])).
dora_incident_report_deadlines_case(input_hour_and_minute_at_their_bounds, intermediate_report_period_end(Profile, date(2025, 12, 1), 23, 59), ends(period_end(date(2025, 12, 4), 23, 59))) :-
    relief_open_profile(Profile).
dora_incident_report_deadlines_case(input_profile_not_a_list_other_reading, notification_period_end_other_reading(not_a_list, date(2025, 12, 1), 10, 30), input_problems([wrong_type(profile)])).
dora_incident_report_deadlines_case(input_wrong_holiday_and_unknown_key, delay_notice_duty_content([attribute(foo, 1), attribute(bank_holidays, [date(2025, 2, 29)])]), input_problems([wrong_type(bank_holidays), unknown_key(foo)])).
dora_incident_report_deadlines_case(input_duplicate_key, delay_notice_duty_content([attribute(entity_excluded_from_weekend_relief, true), attribute(entity_excluded_from_weekend_relief, true)]), input_problems([duplicate_key(entity_excluded_from_weekend_relief)])).
dora_incident_report_deadlines_case(input_date_not_a_real_day, final_report_period_end([], date(2025, 2, 29)), input_problems([wrong_type(latest_intermediate_report_date)])).
dora_incident_report_deadlines_case(input_leap_day_is_a_real_day, final_report_period_end(Profile, date(2024, 2, 29)), ends(period_end(date(2024, 3, 29), 24, 0))) :-
    holidays_only_profile(Profile).

dora_incident_report_deadlines_subject(Subject) :-
    dora_incident_report_deadlines_case(Subject, _Request, _Expected).

dora_incident_report_deadlines_request_for(Subject, Request) :-
    dora_incident_report_deadlines_case(Subject, Request, _Expected).

dora_incident_report_deadlines_expected_status(Subject, Expected) :-
    dora_incident_report_deadlines_case(Subject, _Request, Expected).

dora_incident_report_deadlines_profile_for(Subject, Profile) :-
    dora_incident_report_deadlines_case(Subject, Request, _Expected),
    arg(1, Request, Profile).

dora_incident_report_deadlines_assess(Subject, Verdict) :-
    dora_incident_report_deadlines_case(Subject, Request, _Expected),
    decide_dora_incident_report_deadlines(Request, Verdict).
