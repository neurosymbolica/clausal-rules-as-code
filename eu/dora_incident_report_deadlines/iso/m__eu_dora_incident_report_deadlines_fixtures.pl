% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_subject/1, dora_incident_report_deadlines_profile_for/2, dora_incident_report_deadlines_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2]).

fixture_profile(no_exclusion, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
fixture_profile(excluded_entity, [attribute(entity_excluded_from_weekend_relief, true), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
fixture_profile(decision_notified, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, true), attribute(bank_holidays, [])]).
fixture_profile(exclusion_unknown, [attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
fixture_profile(decision_unknown, [attribute(entity_excluded_from_weekend_relief, false), attribute(bank_holidays, [])]).
fixture_profile(holidays_unknown, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false)]).
fixture_profile(monday_holiday, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2025, 3, 10)])]).
fixture_profile(new_year_holiday, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2026, 1, 1)])]).
fixture_profile(april_holiday, [attribute(bank_holidays, [date(2025, 4, 15)])]).
fixture_profile(holidays_only, [attribute(bank_holidays, [])]).
fixture_profile(empty_profile, []).
fixture_profile(duplicate_holidays, [attribute(bank_holidays, []), attribute(bank_holidays, [])]).
fixture_profile(unknown_colour, [attribute(bank_holidays, []), attribute(colour, red)]).
fixture_profile(not_an_attribute_list, [foo]).

fixture_case(initial_working_day_end, initial_notification_period_end(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 12, 30)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_classification_at_day_limit, initial_notification_period_end(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 4), 10, 0)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_classification_one_minute_after_day_limit, initial_notification_period_end(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 4), 10, 1)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_friday_midnight_end, initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 0)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_saturday_end_with_relief, initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_saturday_end_excluded_entity, initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1)) :-
    fixture_profile(excluded_entity, Profile).
fixture_case(initial_saturday_end_decision_notified, initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1)) :-
    fixture_profile(decision_notified, Profile).
fixture_case(initial_saturday_end_exclusion_unknown, initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1)) :-
    fixture_profile(exclusion_unknown, Profile).
fixture_case(initial_saturday_end_decision_unknown, initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1)) :-
    fixture_profile(decision_unknown, Profile).
fixture_case(initial_saturday_end_holidays_unknown, initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1)) :-
    fixture_profile(holidays_unknown, Profile).
fixture_case(initial_saturday_end_monday_holiday, initial_notification_period_end(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1)) :-
    fixture_profile(monday_holiday, Profile).
fixture_case(initial_working_day_end_holidays_only, initial_notification_period_end(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0)) :-
    fixture_profile(holidays_only, Profile).
fixture_case(initial_hour_out_of_range, initial_notification_period_end(Profile, date(2025, 3, 3), 24, 0, date(2025, 3, 3), 23, 0)) :-
    fixture_profile(holidays_only, Profile).
fixture_case(initial_last_hour_of_the_day, initial_notification_period_end(Profile, date(2025, 3, 3), 23, 0, date(2025, 3, 3), 23, 0)) :-
    fixture_profile(holidays_only, Profile).
fixture_case(initial_end_in_the_year_ten_thousand_excluded_entity, initial_notification_period_end(Profile, date(9999, 12, 31), 23, 0, date(9999, 12, 31), 23, 0)) :-
    fixture_profile(excluded_entity, Profile).
fixture_case(initial_end_in_the_year_ten_thousand_with_relief, initial_notification_period_end(Profile, date(9999, 12, 31), 23, 0, date(9999, 12, 31), 23, 0)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_submission_on_the_end, initial_notification_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 14, 0)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_submission_one_minute_late, initial_notification_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 14, 1)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_submission_within_twenty_four_hours_rounded_up, initial_notification_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 4), 8, 0, date(2025, 3, 4), 9, 50)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_submission_one_minute_past_twenty_four_hours, initial_notification_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 4), 8, 0, date(2025, 3, 4), 10, 1)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_submission_by_monday_noon, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 10), 12, 0)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_submission_after_monday_noon, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 10), 12, 1)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_submission_excluded_entity_on_the_end, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 8), 0, 1)) :-
    fixture_profile(excluded_entity, Profile).
fixture_case(initial_submission_excluded_entity_after_the_end, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 8), 1, 0)) :-
    fixture_profile(excluded_entity, Profile).
fixture_case(initial_submission_decision_notified_on_the_end, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 8), 0, 1)) :-
    fixture_profile(decision_notified, Profile).
fixture_case(initial_submission_decision_notified_in_relief, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 10), 11, 0)) :-
    fixture_profile(decision_notified, Profile).
fixture_case(initial_submission_holidays_unknown_by_first_weekday_noon, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 10), 12, 0)) :-
    fixture_profile(holidays_unknown, Profile).
fixture_case(initial_submission_holidays_unknown_after_first_weekday_noon, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 10), 12, 1)) :-
    fixture_profile(holidays_unknown, Profile).
fixture_case(initial_submission_exclusion_unknown_in_relief, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 10), 11, 0)) :-
    fixture_profile(exclusion_unknown, Profile).
fixture_case(initial_submission_exclusion_unknown_after_noon, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 10), 13, 0)) :-
    fixture_profile(exclusion_unknown, Profile).
fixture_case(initial_submission_decision_unknown_in_relief, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 10), 11, 0)) :-
    fixture_profile(decision_unknown, Profile).
fixture_case(initial_submission_decision_unknown_after_noon, initial_notification_deadline_met(Profile, date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1, date(2025, 3, 10), 13, 0)) :-
    fixture_profile(decision_unknown, Profile).
fixture_case(initial_submission_minute_out_of_range, initial_notification_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 13, 60)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(initial_submission_last_minute_of_the_hour, initial_notification_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 13, 59)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(intermediate_weekday_end, intermediate_report_period_end(Profile, date(2025, 3, 3), 10, 0)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(intermediate_friday_midnight_end, intermediate_report_period_end(Profile, date(2025, 3, 5), 0, 0)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(intermediate_saturday_end_with_relief, intermediate_report_period_end(Profile, date(2025, 3, 5), 0, 1)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(intermediate_saturday_end_excluded_entity, intermediate_report_period_end(Profile, date(2025, 3, 5), 0, 1)) :-
    fixture_profile(excluded_entity, Profile).
fixture_case(intermediate_saturday_end_decision_notified, intermediate_report_period_end(Profile, date(2025, 3, 5), 0, 1)) :-
    fixture_profile(decision_notified, Profile).
fixture_case(intermediate_saturday_end_exclusion_unknown, intermediate_report_period_end(Profile, date(2025, 3, 5), 0, 1)) :-
    fixture_profile(exclusion_unknown, Profile).
fixture_case(intermediate_saturday_end_holidays_unknown, intermediate_report_period_end(Profile, date(2025, 3, 5), 0, 1)) :-
    fixture_profile(holidays_unknown, Profile).
fixture_case(intermediate_new_year_holiday, intermediate_report_period_end(Profile, date(2025, 12, 29), 23, 0)) :-
    fixture_profile(new_year_holiday, Profile).
fixture_case(intermediate_new_year_without_holiday, intermediate_report_period_end(Profile, date(2025, 12, 29), 23, 0)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(intermediate_minute_out_of_range, intermediate_report_period_end(Profile, date(2025, 3, 3), 10, 60)) :-
    fixture_profile(holidays_only, Profile).
fixture_case(intermediate_last_minute_of_the_hour, intermediate_report_period_end(Profile, date(2025, 3, 3), 10, 59)) :-
    fixture_profile(holidays_only, Profile).
fixture_case(intermediate_submission_on_the_end, intermediate_report_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 6), 10, 0)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(intermediate_submission_one_minute_late, intermediate_report_deadline_met(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 6), 10, 1)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(intermediate_submission_by_holiday_relief_noon, intermediate_report_deadline_met(Profile, date(2025, 12, 29), 23, 0, date(2026, 1, 2), 12, 0)) :-
    fixture_profile(new_year_holiday, Profile).
fixture_case(intermediate_submission_after_holiday_relief_noon, intermediate_report_deadline_met(Profile, date(2025, 12, 29), 23, 0, date(2026, 1, 2), 12, 1)) :-
    fixture_profile(new_year_holiday, Profile).
fixture_case(intermediate_submission_in_relief, intermediate_report_deadline_met(Profile, date(2025, 3, 5), 0, 1, date(2025, 3, 10), 11, 0)) :-
    fixture_profile(no_exclusion, Profile).
fixture_case(intermediate_submission_excluded_entity_in_relief, intermediate_report_deadline_met(Profile, date(2025, 3, 5), 0, 1, date(2025, 3, 10), 11, 0)) :-
    fixture_profile(excluded_entity, Profile).
fixture_case(final_same_day_number, final_report_period_end(Profile, date(2025, 3, 15))) :-
    fixture_profile(holidays_only, Profile).
fixture_case(final_end_of_february, final_report_period_end(Profile, date(2025, 1, 31))) :-
    fixture_profile(holidays_only, Profile).
fixture_case(final_end_of_leap_february, final_report_period_end(Profile, date(2028, 1, 31))) :-
    fixture_profile(holidays_only, Profile).
fixture_case(final_bank_holiday_end, final_report_period_end(Profile, date(2025, 3, 15))) :-
    fixture_profile(april_holiday, Profile).
fixture_case(final_sunday_end, final_report_period_end(Profile, date(2025, 5, 1))) :-
    fixture_profile(holidays_only, Profile).
fixture_case(final_sunday_end_fact_keys_not_read, final_report_period_end(Profile, date(2025, 5, 1))) :-
    fixture_profile(excluded_entity, Profile).
fixture_case(final_holidays_unknown, final_report_period_end(Profile, date(2025, 3, 15))) :-
    fixture_profile(empty_profile, Profile).
fixture_case(final_real_date, final_report_period_end(Profile, date(2025, 2, 28))) :-
    fixture_profile(holidays_only, Profile).
fixture_case(final_date_that_does_not_exist, final_report_period_end(Profile, date(2025, 2, 29))) :-
    fixture_profile(holidays_only, Profile).
fixture_case(final_duplicate_holidays, final_report_period_end(Profile, date(2025, 3, 15))) :-
    fixture_profile(duplicate_holidays, Profile).
fixture_case(final_unknown_key, final_report_period_end(Profile, date(2025, 3, 15))) :-
    fixture_profile(unknown_colour, Profile).
fixture_case(final_not_an_attribute_list, final_report_period_end(Profile, date(2025, 3, 15))) :-
    fixture_profile(not_an_attribute_list, Profile).
fixture_case(final_submission_last_minute_of_the_end_day, final_report_deadline_met(Profile, date(2025, 3, 15), date(2025, 4, 15), 23, 59)) :-
    fixture_profile(holidays_only, Profile).
fixture_case(final_submission_at_midnight_after_the_end, final_report_deadline_met(Profile, date(2025, 3, 15), date(2025, 4, 16), 0, 0)) :-
    fixture_profile(holidays_only, Profile).
fixture_case(final_submission_one_minute_after_midnight, final_report_deadline_met(Profile, date(2025, 3, 15), date(2025, 4, 16), 0, 1)) :-
    fixture_profile(holidays_only, Profile).
fixture_case(final_submission_by_monday_noon, final_report_deadline_met(Profile, date(2025, 5, 1), date(2025, 6, 2), 12, 0)) :-
    fixture_profile(holidays_only, Profile).
fixture_case(final_submission_after_monday_noon, final_report_deadline_met(Profile, date(2025, 5, 1), date(2025, 6, 2), 12, 1)) :-
    fixture_profile(holidays_only, Profile).
fixture_case(final_submission_holidays_unknown_by_monday_noon, final_report_deadline_met(Profile, date(2025, 5, 1), date(2025, 6, 2), 11, 0)) :-
    fixture_profile(empty_profile, Profile).
fixture_case(final_submission_holidays_unknown_after_monday_noon, final_report_deadline_met(Profile, date(2025, 5, 1), date(2025, 6, 2), 13, 0)) :-
    fixture_profile(empty_profile, Profile).

dora_incident_report_deadlines_subject(Subject) :-
    fixture_case(Subject, _).

dora_incident_report_deadlines_profile_for(Subject, Case) :-
    fixture_case(Subject, Case).

dora_incident_report_deadlines_assess(Subject, Verdict) :-
    fixture_case(Subject, Case),
    decide_dora_incident_report_deadlines(Case, Verdict).
