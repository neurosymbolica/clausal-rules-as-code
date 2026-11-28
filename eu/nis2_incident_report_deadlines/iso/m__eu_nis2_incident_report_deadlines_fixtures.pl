% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_fixtures, [nis2_incident_report_deadlines_subject/1, nis2_incident_report_deadlines_profile_for/2, nis2_incident_report_deadlines_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [decide_nis2_incident_report_deadlines/2]).

nis2_incident_report_deadlines_subject(Subject) :-
    subject_request(Subject, _).

nis2_incident_report_deadlines_profile_for(Subject, Profile) :-
    subject_request(Subject, Request),
    request_profile(Request, Profile).

request_profile(period_end_case(Profile, _, _, _), Profile).
request_profile(deadline_case(Profile, _, _, _, _, _), Profile).

nis2_incident_report_deadlines_assess(Subject, Verdict) :-
    subject_request(Subject, Request),
    decide_nis2_incident_report_deadlines(Request, Verdict).

covering_holidays([date(2025, 3, 17)|Rest]) :-
    covering_holidays_after_first(Rest).

covering_holidays_after_first([date(2025, 3, 18), date(2025, 3, 19), date(2025, 3, 20), date(2025, 3, 21), date(2025, 3, 24), date(2025, 3, 25), date(2025, 3, 26), date(2025, 3, 27), date(2025, 3, 28), date(2025, 3, 31), date(2025, 4, 1), date(2025, 4, 2), date(2025, 4, 3), date(2025, 4, 4), date(2025, 4, 7), date(2025, 4, 8), date(2025, 4, 9), date(2025, 4, 10), date(2025, 4, 11), date(2025, 4, 14)]).

subject_request(early_warning_end, period_end_case([], early_warning, date(2025, 3, 14), 10)).
subject_request(early_warning_end_from_the_last_hour, period_end_case([], early_warning, date(2025, 3, 14), 23)).
subject_request(notification_end_ordinary, period_end_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2025, 3, 14), 10)).
subject_request(notification_end_trust_service, period_end_case([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2025, 3, 14), 10)).
subject_request(notification_end_missing_key, period_end_case([], incident_notification, date(2025, 3, 14), 10)).
subject_request(notification_end_past_year_9999, period_end_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(9999, 12, 31), 23)).
subject_request(final_report_end_plain, period_end_case([attribute(public_holidays, [])], final_report, date(2025, 3, 14), 10)).
subject_request(final_report_end_short_month, period_end_case([attribute(public_holidays, [])], final_report, date(2025, 1, 31), 0)).
subject_request(final_report_end_leap_month, period_end_case([attribute(public_holidays, [])], final_report, date(2024, 1, 31), 0)).
subject_request(progress_report_end_saturday_move, period_end_case([attribute(public_holidays, [])], progress_report, date(2025, 3, 12), 0)).
subject_request(final_report_after_handling_end_holiday_move, period_end_case([attribute(public_holidays, [date(2025, 4, 14)])], final_report_after_handling, date(2025, 3, 12), 0)).
subject_request(final_report_after_handling_end_other_holiday, period_end_case([attribute(public_holidays, [date(2025, 4, 15)])], final_report_after_handling, date(2025, 3, 12), 0)).
subject_request(final_report_end_two_working_days, period_end_case([attribute(public_holidays, Holidays)], final_report, date(2025, 3, 14), 0)) :-
    covering_holidays(Holidays).
subject_request(final_report_end_two_working_days_control, period_end_case([attribute(public_holidays, Holidays)], final_report, date(2025, 3, 14), 0)) :-
    covering_holidays_after_first(Holidays).
subject_request(final_report_end_past_year_9999, period_end_case([attribute(public_holidays, [])], final_report, date(9999, 12, 15), 0)).
subject_request(final_report_end_missing_holidays, period_end_case([], final_report, date(2025, 3, 14), 10)).
subject_request(period_end_unknown_step, period_end_case([], annual_report, date(2025, 3, 14), 10)).
subject_request(early_warning_at_the_last_hour, deadline_case([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 9)).
subject_request(early_warning_one_hour_late, deadline_case([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 10)).
subject_request(notification_within_24_hours, deadline_case([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 15), 9)).
subject_request(notification_between_limits_missing_key, deadline_case([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 16), 10)).
subject_request(notification_between_limits_ordinary, deadline_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 16), 10)).
subject_request(notification_between_limits_trust_service, deadline_case([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 16), 10)).
subject_request(notification_at_the_72_hour_limit, deadline_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 17), 9)).
subject_request(notification_after_72_hours, deadline_case([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 17), 10)).
subject_request(final_report_on_the_earliest_last_day, deadline_case([], final_report, date(2025, 3, 12), 0, date(2025, 4, 14), 23)).
subject_request(final_report_after_the_earliest_missing_holidays, deadline_case([], final_report, date(2025, 3, 12), 0, date(2025, 4, 15), 0)).
subject_request(final_report_after_the_earliest_no_holidays, deadline_case([attribute(public_holidays, [])], final_report, date(2025, 3, 12), 0, date(2025, 4, 15), 0)).
subject_request(final_report_on_the_moved_last_day, deadline_case([attribute(public_holidays, [date(2025, 4, 14)])], final_report, date(2025, 3, 12), 0, date(2025, 4, 15), 23)).
subject_request(final_report_after_the_moved_last_day, deadline_case([attribute(public_holidays, [date(2025, 4, 14)])], final_report, date(2025, 3, 12), 0, date(2025, 4, 16), 0)).
subject_request(deadline_bad_action_hour, deadline_case([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 24)).
subject_request(deadline_profile_not_a_list, deadline_case(profile, early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 9)).
