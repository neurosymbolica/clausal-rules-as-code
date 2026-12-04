% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_fixtures, [nis2_incident_report_deadlines_subject/1, nis2_incident_report_deadlines_profile_for/2, nis2_incident_report_deadlines_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [decide_nis2_incident_report_deadlines/2]).

nis2_incident_report_deadlines_subject(Subject) :-
    nis2_incident_report_deadlines_profile_for(Subject, _).

nis2_incident_report_deadlines_profile_for(early_warning_period_ends_one_day_later, period_end_case([], early_warning, date(2026, 12, 1), 10)).
nis2_incident_report_deadlines_profile_for(early_warning_in_the_last_hour_is_met, deadline_met_case([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 9)).
nis2_incident_report_deadlines_profile_for(early_warning_in_the_hour_of_the_end_is_not_met, deadline_met_case([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 10)).
nis2_incident_report_deadlines_profile_for(incident_notification_period_ends_after_seventy_two_hours, period_end_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10)).
nis2_incident_report_deadlines_profile_for(trust_service_notification_period_ends_after_twenty_four_hours, period_end_case([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1), 10)).
nis2_incident_report_deadlines_profile_for(incident_notification_period_asks_for_the_trust_service_fact, period_end_case([], incident_notification, date(2026, 12, 1), 10)).
nis2_incident_report_deadlines_profile_for(incident_notification_period_for_the_last_hour_of_the_day, period_end_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 23)).
nis2_incident_report_deadlines_profile_for(notification_within_twenty_four_hours_is_met_without_the_trust_service_fact, deadline_met_case([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 2), 9)).
nis2_incident_report_deadlines_profile_for(notification_after_twenty_four_hours_asks_for_the_trust_service_fact, deadline_met_case([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 2), 10)).
nis2_incident_report_deadlines_profile_for(notification_in_the_last_hour_of_seventy_two_is_met, deadline_met_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 4), 9)).
nis2_incident_report_deadlines_profile_for(notification_in_the_hour_of_the_seventy_two_hour_end_is_not_met, deadline_met_case([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 4), 10)).
nis2_incident_report_deadlines_profile_for(trust_service_notification_between_the_limits_is_not_met, deadline_met_case([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10)).
nis2_incident_report_deadlines_profile_for(other_entity_notification_between_the_limits_is_met, deadline_met_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10)).
nis2_incident_report_deadlines_profile_for(other_reading_ends_one_hour_later, other_reading_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10)).
nis2_incident_report_deadlines_profile_for(other_reading_midnight_is_hour_zero_of_the_next_day, other_reading_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 23)).
nis2_incident_report_deadlines_profile_for(other_reading_of_a_month_step_equals_the_book_end, other_reading_case([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9)).
nis2_incident_report_deadlines_profile_for(final_report_ending_on_a_saturday_moves_to_monday, period_end_case([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9)).
nis2_incident_report_deadlines_profile_for(progress_report_has_the_final_report_end, period_end_case([attribute(public_holidays, [])], progress_report, date(2026, 1, 31), 9)).
nis2_incident_report_deadlines_profile_for(final_report_period_asks_for_public_holidays, period_end_case([], final_report, date(2026, 1, 31), 9)).
nis2_incident_report_deadlines_profile_for(final_report_on_a_holiday_moves_past_the_weekend, period_end_case([attribute(public_holidays, [date(2024, 3, 29), date(2024, 4, 1)])], final_report, date(2024, 2, 29), 0)).
nis2_incident_report_deadlines_profile_for(final_report_without_holidays_ends_on_the_nominal_day, period_end_case([attribute(public_holidays, [])], final_report, date(2024, 2, 29), 0)).
nis2_incident_report_deadlines_profile_for(final_report_after_handling_crosses_the_year, period_end_case([attribute(public_holidays, [])], final_report_after_handling, date(2026, 12, 4), 9)).
nis2_incident_report_deadlines_profile_for(final_report_on_the_earliest_last_day_is_met_without_holidays, deadline_met_case([], final_report, date(2026, 1, 31), 9, date(2026, 3, 2), 23)).
nis2_incident_report_deadlines_profile_for(final_report_after_the_earliest_last_day_asks_for_holidays, deadline_met_case([], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0)).
nis2_incident_report_deadlines_profile_for(final_report_moved_by_a_holiday_is_met, deadline_met_case([attribute(public_holidays, [date(2026, 3, 2)])], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0)).
nis2_incident_report_deadlines_profile_for(final_report_without_a_holiday_is_not_met, deadline_met_case([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0)).
nis2_incident_report_deadlines_profile_for(hour_end_after_the_year_9999, period_end_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(9999, 12, 31), 23)).
nis2_incident_report_deadlines_profile_for(month_end_after_december_9999, period_end_case([attribute(public_holidays, [])], final_report, date(9999, 12, 15), 0)).
nis2_incident_report_deadlines_profile_for(submission_on_an_earlier_day_is_contradictory, deadline_met_case([], early_warning, date(2026, 12, 1), 10, date(2026, 11, 30), 23)).
nis2_incident_report_deadlines_profile_for(submission_at_an_earlier_hour_is_contradictory, deadline_met_case([], final_report, date(2026, 12, 1), 10, date(2026, 12, 1), 9)).
nis2_incident_report_deadlines_profile_for(submission_at_its_anchor_is_answered, deadline_met_case([], final_report, date(2026, 12, 1), 10, date(2026, 12, 1), 10)).
nis2_incident_report_deadlines_profile_for(contradiction_follows_the_profile_problems, deadline_met_case([attribute(extra_fact, 1)], early_warning, date(2026, 12, 1), 10, date(2026, 11, 30), 10)).
nis2_incident_report_deadlines_profile_for(repeated_trust_service_key_is_a_duplicate, period_end_case([attribute(trust_service_provider_incident_affects_trust_services, true), attribute(trust_service_provider_incident_affects_trust_services, false)], early_warning, date(2026, 12, 1), 10)).
nis2_incident_report_deadlines_profile_for(key_outside_the_contract_is_unknown, period_end_case([attribute(extra_fact, 1)], early_warning, date(2026, 12, 1), 10)).
nis2_incident_report_deadlines_profile_for(profile_that_is_not_an_attribute_list, period_end_case(foo, early_warning, date(2026, 12, 1), 10)).
nis2_incident_report_deadlines_profile_for(twenty_ninth_february_of_a_common_year_is_wrong_type, period_end_case([], early_warning, date(2025, 2, 29), 10)).
nis2_incident_report_deadlines_profile_for(twenty_ninth_february_of_a_leap_year_is_answered, period_end_case([], early_warning, date(2024, 2, 29), 10)).
nis2_incident_report_deadlines_profile_for(hour_twenty_four_is_wrong_type, period_end_case([], early_warning, date(2026, 12, 1), 24)).
nis2_incident_report_deadlines_profile_for(hour_twenty_three_is_answered, period_end_case([], early_warning, date(2026, 12, 1), 23)).

nis2_incident_report_deadlines_assess(Subject, Verdict) :-
    nis2_incident_report_deadlines_profile_for(Subject, Case),
    decide_nis2_incident_report_deadlines(Case, Verdict).
