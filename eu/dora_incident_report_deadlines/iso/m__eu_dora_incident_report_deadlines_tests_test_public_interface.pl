% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_checklist/2, dora_incident_report_deadlines_decision_resolvable/1, dora_incident_report_deadlines_status_values/1, initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_period_end/4, final_report_deadline_met/7, notification_period_end_other_reading/7, notification_period_end_other_reading/10, initial_notification_delay_notice_period_end/9, initial_notification_delay_notice_deadline_met/12, intermediate_report_delay_notice_period_end/6, intermediate_report_delay_notice_deadline_met/9, final_report_delay_notice_period_end/4, final_report_delay_notice_deadline_met/7, delay_notice_duty_content/3]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_subject/1, dora_incident_report_deadlines_profile_for/2, dora_incident_report_deadlines_assess/2]).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_request_for/2, dora_incident_report_deadlines_expected_status/2]).
:- use_module(m__eu_dora_incident_report_deadlines_queries, [dora_incident_report_deadlines_what_if/4, dora_incident_report_deadlines_deadline/3, dora_incident_report_deadlines_compliance_check/3, dora_incident_report_deadlines_obligations/3, dora_incident_report_deadlines_reading_comparison/3]).

status_of(Subject, Status) :-
    dora_incident_report_deadlines_assess(Subject, dora_incident_report_deadlines_verdict(Status, _Citations)).

citations_of(Subject, Citations) :-
    dora_incident_report_deadlines_assess(Subject, dora_incident_report_deadlines_verdict(_Status, Citations)).

resolves_once_to_expected(Subject) :-
    findall(Status, status_of(Subject, Status), Statuses),
    dora_incident_report_deadlines_expected_status(Subject, Expected),
    Statuses == [Expected].

has_checklist(Subject) :-
    dora_incident_report_deadlines_request_for(Subject, Request),
    dora_incident_report_deadlines_checklist(Request, [_FirstItem|_OtherItems]).

status_in_vocabulary(Subject) :-
    status_of(Subject, Status),
    functor(Status, Functor, _Arity),
    dora_incident_report_deadlines_status_values(StatusValues),
    member(Functor, StatusValues).

same_citation_set(Citations, Expected) :-
    clausal_msort(Citations, Sorted),
    clausal_msort(Expected, Sorted).

relief_open([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).

fact_keys_false_only([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false)]).

initial_citations([cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).

initial_notice_citations([cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).

intermediate_citations([cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).

intermediate_notice_citations([cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).

final_citations([cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]).

final_notice_citations([cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).

test(every_subject_resolves_once_to_its_expected_status) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(resolves_once_to_expected, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    maplist(has_checklist, Subjects).
test(every_status_is_in_the_verdict_vocabulary) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    maplist(status_in_vocabulary, Subjects).
test(profile_for_gives_the_profile_of_the_request) :-
    dora_incident_report_deadlines_profile_for(final_report_saturday_without_holidays, Profile),
    Profile == [].
test(direct_initial_notification_period_end_ends) :-
    relief_open(Profile),
    findall(Result - Citations, initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, Result, Citations), [ends(period_end(date(2025, 12, 1), 13, 0)) - Citations]),
    initial_citations(Expected),
    same_citation_set(Citations, Expected).
test(direct_initial_notification_period_end_indeterminate) :-
    findall(Result - Citations, initial_notification_period_end([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, Result, Citations), Answers),
    Answers == [indeterminate([entity_excluded_from_weekend_relief]) - []].
test(direct_initial_notification_period_end_input_problems) :-
    initial_notification_period_end([], date(2025, 12, 1), 24, 0, date(2025, 12, 1), 9, 0, input_problems([wrong_type(awareness_hour)]), []).
test(direct_initial_notification_deadline_met_met) :-
    findall(Result, initial_notification_deadline_met([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 0, Result, _Citations), Results),
    Results == [met].
test(direct_initial_notification_deadline_met_not_met) :-
    findall(Result, initial_notification_deadline_met([attribute(bank_holidays, [])], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 1, Result, _Citations), Results),
    Results == [not_met].
test(direct_initial_notification_deadline_met_indeterminate) :-
    initial_notification_deadline_met([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 1, indeterminate([entity_excluded_from_weekend_relief]), []).
test(direct_intermediate_report_period_end_working_day) :-
    relief_open(Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 1), 10, 30, ends(period_end(date(2025, 12, 4), 10, 30)), Citations),
    intermediate_citations(Expected),
    same_citation_set(Citations, Expected).
test(direct_intermediate_report_period_end_relieved) :-
    relief_open(Profile),
    findall(Result, intermediate_report_period_end(Profile, date(2025, 12, 3), 10, 0, Result, _Citations), Results),
    Results == [ends(period_end(date(2025, 12, 8), 12, 0))].
test(direct_intermediate_report_period_end_indeterminate) :-
    intermediate_report_period_end([], date(2025, 12, 3), 10, 0, indeterminate([entity_excluded_from_weekend_relief]), []).
test(direct_intermediate_report_deadline_met_met) :-
    relief_open(Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 0, met, Citations),
    intermediate_citations(Expected),
    same_citation_set(Citations, Expected).
test(direct_intermediate_report_deadline_met_not_met) :-
    relief_open(Profile),
    findall(Result, intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 1, Result, _Citations), Results),
    Results == [not_met].
test(direct_intermediate_report_deadline_met_indeterminate) :-
    fact_keys_false_only(Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 13, 0, indeterminate([bank_holidays]), []).
test(direct_final_report_period_end_ends) :-
    final_report_period_end([attribute(bank_holidays, [])], date(2025, 3, 15), ends(period_end(date(2025, 4, 15), 24, 0)), Citations),
    final_citations(Expected),
    same_citation_set(Citations, Expected).
test(direct_final_report_deadline_met_met) :-
    final_report_deadline_met([attribute(bank_holidays, [])], date(2025, 1, 31), date(2025, 3, 1), 0, 0, met, Citations),
    final_citations(Expected),
    same_citation_set(Citations, Expected).
test(direct_final_report_deadline_met_not_met) :-
    findall(Result, final_report_deadline_met([attribute(bank_holidays, [])], date(2025, 1, 31), date(2025, 3, 1), 0, 1, Result, _Citations), Results),
    Results == [not_met].
test(direct_final_report_deadline_met_indeterminate) :-
    final_report_deadline_met([], date(2025, 11, 6), date(2025, 12, 8), 12, 1, indeterminate([bank_holidays]), []).
test(direct_final_report_deadline_met_input_problems) :-
    final_report_deadline_met([], date(2025, 1, 31), date(2025, 3, 1), 0, 60, input_problems([wrong_type(final_report_minute)]), []).
test(direct_initial_notification_delay_notice_period_end_ends) :-
    relief_open(Profile),
    findall(Result - Citations, initial_notification_delay_notice_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, Result, Citations), [ends(period_end(date(2025, 12, 1), 13, 0)) - Citations]),
    initial_notice_citations(Expected),
    same_citation_set(Citations, Expected).
test(direct_initial_notification_delay_notice_period_end_indeterminate) :-
    initial_notification_delay_notice_period_end([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, indeterminate([entity_excluded_from_weekend_relief]), []).
test(direct_initial_notification_delay_notice_deadline_met_met) :-
    initial_notification_delay_notice_deadline_met([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 0, met, Citations),
    initial_notice_citations(Expected),
    same_citation_set(Citations, Expected).
test(direct_initial_notification_delay_notice_deadline_met_not_met) :-
    findall(Result, initial_notification_delay_notice_deadline_met([attribute(bank_holidays, [])], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 1, Result, _Citations), Results),
    Results == [not_met].
test(direct_intermediate_report_delay_notice_period_end_ends) :-
    relief_open(Profile),
    intermediate_report_delay_notice_period_end(Profile, date(2025, 12, 3), 10, 0, ends(period_end(date(2025, 12, 8), 12, 0)), Citations),
    intermediate_notice_citations(Expected),
    same_citation_set(Citations, Expected).
test(direct_intermediate_report_delay_notice_period_end_indeterminate) :-
    intermediate_report_delay_notice_period_end([], date(2025, 12, 3), 10, 0, indeterminate([entity_excluded_from_weekend_relief]), []).
test(direct_intermediate_report_delay_notice_deadline_met_met) :-
    relief_open(Profile),
    intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 0, met, Citations),
    intermediate_notice_citations(Expected),
    same_citation_set(Citations, Expected).
test(direct_intermediate_report_delay_notice_deadline_met_not_met) :-
    relief_open(Profile),
    findall(Result, intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 3), 10, 0, date(2025, 12, 8), 12, 1, Result, _Citations), Results),
    Results == [not_met].
test(direct_final_report_delay_notice_period_end_ends) :-
    final_report_delay_notice_period_end([attribute(bank_holidays, [])], date(2025, 11, 6), ends(period_end(date(2025, 12, 8), 12, 0)), Citations),
    final_notice_citations(Expected),
    same_citation_set(Citations, Expected).
test(direct_final_report_delay_notice_period_end_indeterminate) :-
    final_report_delay_notice_period_end([], date(2025, 11, 6), indeterminate([bank_holidays]), []).
test(direct_final_report_delay_notice_deadline_met_met) :-
    final_report_delay_notice_deadline_met([attribute(bank_holidays, [])], date(2025, 1, 31), date(2025, 2, 28), 23, 59, met, Citations),
    final_notice_citations(Expected),
    same_citation_set(Citations, Expected).
test(direct_final_report_delay_notice_deadline_met_not_met) :-
    findall(Result, final_report_delay_notice_deadline_met([attribute(bank_holidays, [])], date(2025, 1, 31), date(2025, 3, 1), 0, 1, Result, _Citations), Results),
    Results == [not_met].
test(final_report_end_of_february) :-
    status_of(final_report_end_of_february, ends(period_end(date(2025, 2, 28), 24, 0))).
test(final_report_leap_february) :-
    status_of(final_report_leap_february, ends(period_end(date(2028, 2, 29), 24, 0))).
test(final_report_same_date_next_month) :-
    status_of(final_report_same_date_next_month, ends(period_end(date(2025, 4, 15), 24, 0))).
test(final_report_saturday_moves_to_monday_noon) :-
    status_of(final_report_saturday_moves_to_monday_noon, ends(period_end(date(2025, 12, 8), 12, 0))).
test(final_report_bank_holiday_monday_moves_to_tuesday) :-
    status_of(final_report_bank_holiday_monday_moves_to_tuesday, ends(period_end(date(2025, 12, 9), 12, 0))).
test(final_report_saturday_without_holidays_names_the_list) :-
    status_of(final_report_saturday_without_holidays, indeterminate([bank_holidays])).
test(final_report_status_compound_cites_nothing) :-
    citations_of(final_report_saturday_without_holidays, []).
test(final_report_citations_are_the_fixed_set) :-
    citations_of(final_report_end_of_february, Citations),
    same_citation_set(Citations, [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]).
test(final_report_submitted_at_midnight_is_met) :-
    status_of(final_report_submitted_at_midnight, met).
test(final_report_one_minute_after_midnight_is_not_met) :-
    status_of(final_report_submitted_one_minute_after_midnight, not_met).
test(final_report_by_noon_of_first_weekday_is_met) :-
    status_of(final_report_by_noon_of_first_weekday, met).
test(final_report_after_noon_without_holidays_names_the_list) :-
    status_of(final_report_after_noon_without_holidays, indeterminate([bank_holidays])).
test(final_report_after_noon_with_holidays_is_not_met) :-
    status_of(final_report_after_noon_with_holidays, not_met).
test(initial_notification_four_hours_past_midnight) :-
    status_of(initial_notification_four_hours_past_midnight, ends(period_end(date(2025, 12, 2), 0, 30))).
test(initial_notification_other_reading_is_midnight_of_the_day_before) :-
    status_of(initial_notification_other_reading_past_midnight, ends(period_end(date(2025, 12, 1), 24, 0))).
test(initial_notification_citations_are_the_fixed_set) :-
    citations_of(initial_notification_four_hours_past_midnight, Citations),
    same_citation_set(Citations, [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).
test(classification_at_the_day_limit_leaves_no_time) :-
    status_of(initial_notification_classification_at_day_limit, ends(period_end(date(2025, 12, 2), 9, 0))).
test(classification_one_minute_after_the_day_limit_keeps_four_hours) :-
    status_of(initial_notification_classification_one_minute_after_day_limit, ends(period_end(date(2025, 12, 2), 13, 1))).
test(initial_notification_late_classification) :-
    status_of(initial_notification_late_classification, ends(period_end(date(2025, 12, 3), 14, 15))).
test(initial_notification_day_limit_cuts_four_hours) :-
    status_of(initial_notification_day_limit_cuts_four_hours, ends(period_end(date(2025, 12, 2), 9, 0))).
test(initial_notification_at_its_end_is_met) :-
    status_of(initial_notification_submitted_at_end, met).
test(initial_notification_one_minute_late_on_a_working_day_is_not_met) :-
    status_of(initial_notification_one_minute_late_on_working_day, not_met).
test(initial_notification_one_minute_late_empty_profile_names_the_exclusion) :-
    status_of(initial_notification_one_minute_late_empty_profile, indeterminate([entity_excluded_from_weekend_relief])).
test(twenty_three_hours_fifty_minutes_is_met) :-
    status_of(initial_notification_twenty_three_hours_fifty, met).
test(twenty_four_hours_one_minute_is_not_met) :-
    status_of(initial_notification_twenty_four_hours_one_minute, not_met).
test(initial_notification_into_the_year_ten_thousand) :-
    status_of(initial_notification_into_year_ten_thousand, ends(period_end(date(10000, 1, 1), 3, 0))).
test(intermediate_report_to_the_minute) :-
    status_of(intermediate_report_to_the_minute, ends(period_end(date(2025, 12, 4), 10, 30))).
test(intermediate_report_citations_are_the_fixed_set) :-
    citations_of(intermediate_report_to_the_minute, Citations),
    same_citation_set(Citations, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).
test(intermediate_report_other_reading_from_the_start_of_the_hour) :-
    status_of(intermediate_report_other_reading_start_of_hour, ends(period_end(date(2025, 12, 4), 10, 0))).
test(intermediate_report_ending_at_midnight) :-
    status_of(intermediate_report_ending_at_midnight, ends(period_end(date(2025, 12, 4), 24, 0))).
test(friday_midnight_does_not_fall_on_the_weekend) :-
    status_of(intermediate_report_friday_midnight_stays_friday, ends(period_end(date(2025, 12, 5), 24, 0))).
test(saturday_one_minute_after_midnight_is_relieved) :-
    status_of(intermediate_report_saturday_after_midnight_relieved, ends(period_end(date(2025, 12, 8), 12, 0))).
test(other_reading_relief_read_on_the_own_day) :-
    status_of(intermediate_report_other_reading_relief_on_own_day, ends(period_end(date(2025, 12, 4), 24, 0))).
test(saturday_end_empty_profile_names_the_exclusion) :-
    status_of(intermediate_report_saturday_empty_profile, indeterminate([entity_excluded_from_weekend_relief])).
test(saturday_end_then_names_the_decision) :-
    status_of(intermediate_report_saturday_decision_absent, indeterminate([competent_authority_decision_notified])).
test(saturday_end_then_names_the_holidays) :-
    status_of(intermediate_report_saturday_holidays_absent, indeterminate([bank_holidays])).
test(saturday_end_relieved_to_monday_noon) :-
    status_of(intermediate_report_saturday_relieved, ends(period_end(date(2025, 12, 8), 12, 0))).
test(an_excluded_entity_keeps_the_saturday_end) :-
    status_of(intermediate_report_saturday_excluded_entity, ends(period_end(date(2025, 12, 6), 10, 0))).
test(an_authority_decision_keeps_the_saturday_end) :-
    status_of(intermediate_report_saturday_authority_decision, ends(period_end(date(2025, 12, 6), 10, 0))).
test(by_noon_of_the_first_weekday_is_met_whatever_the_holidays) :-
    status_of(intermediate_report_by_noon_of_first_weekday, met).
test(at_noon_of_the_next_working_day_is_met) :-
    status_of(intermediate_report_at_noon_of_next_working_day, met).
test(after_noon_of_the_next_working_day_is_not_met) :-
    status_of(intermediate_report_after_noon_of_next_working_day, not_met).
test(delay_notice_end_is_the_relieved_report_end) :-
    status_of(delay_notice_intermediate_end, ends(period_end(date(2025, 12, 8), 12, 0))).
test(delay_notice_citations_add_article_5_3) :-
    citations_of(delay_notice_intermediate_end, Citations),
    same_citation_set(Citations, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).
test(delay_notice_at_noon_is_met) :-
    status_of(delay_notice_intermediate_at_noon, met).
test(delay_notice_after_noon_is_not_met) :-
    status_of(delay_notice_intermediate_after_noon, not_met).
test(delay_notice_initial_end) :-
    status_of(delay_notice_initial_end, ends(period_end(date(2025, 12, 1), 13, 0))).
test(delay_notice_initial_at_end_is_met) :-
    status_of(delay_notice_initial_at_end, met).
test(delay_notice_initial_one_minute_late_is_not_met) :-
    status_of(delay_notice_initial_one_minute_late, not_met).
test(delay_notice_final_end) :-
    status_of(delay_notice_final_end, ends(period_end(date(2025, 12, 8), 12, 0))).
test(delay_notice_final_citations) :-
    citations_of(delay_notice_final_end, Citations),
    same_citation_set(Citations, [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).
test(delay_notice_final_before_midnight_is_met) :-
    status_of(delay_notice_final_before_midnight, met).
test(delay_notice_final_after_midnight_is_not_met) :-
    status_of(delay_notice_final_after_midnight, not_met).
test(delay_notice_duty_in_the_order_of_the_unit) :-
    findall(Result - Citations, delay_notice_duty_content([], Result, Citations), Answers),
    Answers == [duties([inform_competent_authority_of_inability, explain_reasons_for_delay]) - [cite(eu_reg_2025_301_art_5_3)]].
test(delay_notice_duty_through_the_facade) :-
    status_of(delay_notice_duty, duties([inform_competent_authority_of_inability, explain_reasons_for_delay])).
test(delay_notice_duty_bad_profile) :-
    status_of(delay_notice_duty_bad_profile, input_problems([wrong_type(profile)])).
test(hour_and_minute_out_of_range) :-
    status_of(input_hour_and_minute_out_of_range, input_problems([wrong_type(initial_notification_hour), wrong_type(initial_notification_minute)])).
test(hour_and_minute_out_of_range_cite_nothing) :-
    citations_of(input_hour_and_minute_out_of_range, []).
test(hour_and_minute_at_their_bounds) :-
    status_of(input_hour_and_minute_at_their_bounds, ends(period_end(date(2025, 12, 4), 23, 59))).
test(profile_not_a_list_other_reading) :-
    status_of(input_profile_not_a_list_other_reading, input_problems([wrong_type(profile)])).
test(wrong_holiday_then_unknown_key) :-
    status_of(input_wrong_holiday_and_unknown_key, input_problems([wrong_type(bank_holidays), unknown_key(foo)])).
test(duplicate_key) :-
    status_of(input_duplicate_key, input_problems([duplicate_key(entity_excluded_from_weekend_relief)])).
test(date_not_a_real_day) :-
    status_of(input_date_not_a_real_day, input_problems([wrong_type(latest_intermediate_report_date)])).
test(leap_day_is_a_real_day) :-
    status_of(input_leap_day_is_a_real_day, ends(period_end(date(2024, 3, 29), 24, 0))).
test(input_check_well_formed_profile) :-
    dora_incident_report_deadlines_input_problems([attribute(bank_holidays, [])], []).
test(input_check_not_a_list) :-
    dora_incident_report_deadlines_input_problems(not_a_list, [wrong_type(profile)]).
test(other_reading_seven_gives_the_reading) :-
    notification_period_end_other_reading([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 10, 30, Reading, ends(period_end(date(2025, 12, 4), 10, 0)), _Citations),
    Reading == drafters_reading(start_of_hour).
test(other_reading_ten_gives_the_reading_on_a_status) :-
    findall(Reading - Result - Citations, notification_period_end_other_reading([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, Reading, Result, Citations), Answers),
    Answers == [drafters_reading(start_of_hour) - indeterminate([entity_excluded_from_weekend_relief]) - []].
test(status_projection_matches_the_decision) :-
    dora_incident_report_deadlines_request_for(final_report_end_of_february, Request),
    dora_incident_report_deadlines_status(Request, ends(period_end(date(2025, 2, 28), 24, 0))).
test(decide_gives_one_verdict) :-
    dora_incident_report_deadlines_request_for(intermediate_report_saturday_relieved, Request),
    findall(Verdict, decide_dora_incident_report_deadlines(Request, Verdict), Verdicts),
    length(Verdicts, 1).
test(checklist_names_the_routed_query) :-
    dora_incident_report_deadlines_request_for(final_report_end_of_february, Request),
    dora_incident_report_deadlines_checklist(Request, [item(final_report_period_end, _Status, _Citations)]).
test(a_final_answer_is_resolvable) :-
    dora_incident_report_deadlines_request_for(final_report_end_of_february, Request),
    dora_incident_report_deadlines_decision_resolvable(Request).
test(deadline_adapter_gives_the_end) :-
    dora_incident_report_deadlines_request_for(intermediate_report_saturday_relieved, Request),
    dora_incident_report_deadlines_deadline(Request, ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(compliance_adapter_gives_not_met) :-
    dora_incident_report_deadlines_request_for(intermediate_report_after_noon_of_next_working_day, Request),
    dora_incident_report_deadlines_compliance_check(Request, not_met, _Citations).
test(obligations_adapter_gives_the_duty) :-
    dora_incident_report_deadlines_obligations([], duties([inform_competent_authority_of_inability, explain_reasons_for_delay]), _Citations).
test(what_if_the_decision_is_notified) :-
    dora_incident_report_deadlines_request_for(intermediate_report_saturday_decision_absent, Request),
    dora_incident_report_deadlines_what_if(Request, competent_authority_decision_notified, true, ends(period_end(date(2025, 12, 6), 10, 0))).
test(reading_comparison_after_midnight) :-
    dora_incident_report_deadlines_request_for(intermediate_report_other_reading_relief_on_own_day, Request),
    dora_incident_report_deadlines_reading_comparison(Request, ends(period_end(date(2025, 12, 5), 0, 30)), ends(period_end(date(2025, 12, 4), 24, 0))).

test(direct_initial_notification_deadline_met_not_met_is_not_met, fail) :-
    initial_notification_deadline_met([attribute(bank_holidays, [])], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 13, 1, met, _Citations).
test(final_report_saturday_does_not_stay_on_saturday, fail) :-
    status_of(final_report_saturday_moves_to_monday_noon, ends(period_end(date(2025, 12, 6), 24, 0))).
test(final_report_one_minute_after_midnight_is_not_met_alone, fail) :-
    status_of(final_report_submitted_one_minute_after_midnight, met).
test(classification_one_minute_after_is_not_cut_short, fail) :-
    status_of(initial_notification_classification_one_minute_after_day_limit, ends(period_end(date(2025, 12, 2), 9, 0))).
test(initial_notification_one_minute_late_is_not_met_alone, fail) :-
    status_of(initial_notification_one_minute_late_on_working_day, met).
test(twenty_four_hours_one_minute_is_not_met_alone, fail) :-
    status_of(initial_notification_twenty_four_hours_one_minute, met).
test(friday_midnight_is_not_relieved, fail) :-
    status_of(intermediate_report_friday_midnight_stays_friday, ends(period_end(date(2025, 12, 8), 12, 0))).
test(an_excluded_entity_is_not_relieved, fail) :-
    status_of(intermediate_report_saturday_excluded_entity, ends(period_end(date(2025, 12, 8), 12, 0))).
test(after_noon_of_the_next_working_day_is_not_met_alone, fail) :-
    status_of(intermediate_report_after_noon_of_next_working_day, met).
test(delay_notice_after_noon_is_not_met_alone, fail) :-
    status_of(delay_notice_intermediate_after_noon, met).
test(an_indeterminate_answer_is_not_resolvable, fail) :-
    dora_incident_report_deadlines_request_for(final_report_saturday_without_holidays, Request),
    dora_incident_report_deadlines_decision_resolvable(Request).
test(compliance_adapter_refuses_a_period_end_request, fail) :-
    dora_incident_report_deadlines_request_for(intermediate_report_saturday_relieved, Request),
    dora_incident_report_deadlines_compliance_check(Request, _Result, _Citations).

cp_test_names([every_subject_resolves_once_to_its_expected_status, every_subject_has_a_non_empty_checklist, every_status_is_in_the_verdict_vocabulary, profile_for_gives_the_profile_of_the_request, direct_initial_notification_period_end_ends, direct_initial_notification_period_end_indeterminate, direct_initial_notification_period_end_input_problems, direct_initial_notification_deadline_met_met, direct_initial_notification_deadline_met_not_met, direct_initial_notification_deadline_met_indeterminate, direct_intermediate_report_period_end_working_day, direct_intermediate_report_period_end_relieved, direct_intermediate_report_period_end_indeterminate, direct_intermediate_report_deadline_met_met, direct_intermediate_report_deadline_met_not_met, direct_intermediate_report_deadline_met_indeterminate, direct_final_report_period_end_ends, direct_final_report_deadline_met_met, direct_final_report_deadline_met_not_met, direct_final_report_deadline_met_indeterminate, direct_final_report_deadline_met_input_problems, direct_initial_notification_delay_notice_period_end_ends, direct_initial_notification_delay_notice_period_end_indeterminate, direct_initial_notification_delay_notice_deadline_met_met, direct_initial_notification_delay_notice_deadline_met_not_met, direct_intermediate_report_delay_notice_period_end_ends, direct_intermediate_report_delay_notice_period_end_indeterminate, direct_intermediate_report_delay_notice_deadline_met_met, direct_intermediate_report_delay_notice_deadline_met_not_met, direct_final_report_delay_notice_period_end_ends, direct_final_report_delay_notice_period_end_indeterminate, direct_final_report_delay_notice_deadline_met_met, direct_final_report_delay_notice_deadline_met_not_met, final_report_end_of_february, final_report_leap_february, final_report_same_date_next_month, final_report_saturday_moves_to_monday_noon, final_report_bank_holiday_monday_moves_to_tuesday, final_report_saturday_without_holidays_names_the_list, final_report_status_compound_cites_nothing, final_report_citations_are_the_fixed_set, final_report_submitted_at_midnight_is_met, final_report_one_minute_after_midnight_is_not_met, final_report_by_noon_of_first_weekday_is_met, final_report_after_noon_without_holidays_names_the_list, final_report_after_noon_with_holidays_is_not_met, initial_notification_four_hours_past_midnight, initial_notification_other_reading_is_midnight_of_the_day_before, initial_notification_citations_are_the_fixed_set, classification_at_the_day_limit_leaves_no_time, classification_one_minute_after_the_day_limit_keeps_four_hours, initial_notification_late_classification, initial_notification_day_limit_cuts_four_hours, initial_notification_at_its_end_is_met, initial_notification_one_minute_late_on_a_working_day_is_not_met, initial_notification_one_minute_late_empty_profile_names_the_exclusion, twenty_three_hours_fifty_minutes_is_met, twenty_four_hours_one_minute_is_not_met, initial_notification_into_the_year_ten_thousand, intermediate_report_to_the_minute, intermediate_report_citations_are_the_fixed_set, intermediate_report_other_reading_from_the_start_of_the_hour, intermediate_report_ending_at_midnight, friday_midnight_does_not_fall_on_the_weekend, saturday_one_minute_after_midnight_is_relieved, other_reading_relief_read_on_the_own_day, saturday_end_empty_profile_names_the_exclusion, saturday_end_then_names_the_decision, saturday_end_then_names_the_holidays, saturday_end_relieved_to_monday_noon, an_excluded_entity_keeps_the_saturday_end, an_authority_decision_keeps_the_saturday_end, by_noon_of_the_first_weekday_is_met_whatever_the_holidays, at_noon_of_the_next_working_day_is_met, after_noon_of_the_next_working_day_is_not_met, delay_notice_end_is_the_relieved_report_end, delay_notice_citations_add_article_5_3, delay_notice_at_noon_is_met, delay_notice_after_noon_is_not_met, delay_notice_initial_end, delay_notice_initial_at_end_is_met, delay_notice_initial_one_minute_late_is_not_met, delay_notice_final_end, delay_notice_final_citations, delay_notice_final_before_midnight_is_met, delay_notice_final_after_midnight_is_not_met, delay_notice_duty_in_the_order_of_the_unit, delay_notice_duty_through_the_facade, delay_notice_duty_bad_profile, hour_and_minute_out_of_range, hour_and_minute_out_of_range_cite_nothing, hour_and_minute_at_their_bounds, profile_not_a_list_other_reading, wrong_holiday_then_unknown_key, duplicate_key, date_not_a_real_day, leap_day_is_a_real_day, input_check_well_formed_profile, input_check_not_a_list, other_reading_seven_gives_the_reading, other_reading_ten_gives_the_reading_on_a_status, status_projection_matches_the_decision, decide_gives_one_verdict, checklist_names_the_routed_query, a_final_answer_is_resolvable, deadline_adapter_gives_the_end, compliance_adapter_gives_not_met, obligations_adapter_gives_the_duty, what_if_the_decision_is_notified, reading_comparison_after_midnight]).
cp_test_fail_names([direct_initial_notification_deadline_met_not_met_is_not_met, final_report_saturday_does_not_stay_on_saturday, final_report_one_minute_after_midnight_is_not_met_alone, classification_one_minute_after_is_not_cut_short, initial_notification_one_minute_late_is_not_met_alone, twenty_four_hours_one_minute_is_not_met_alone, friday_midnight_is_not_relieved, an_excluded_entity_is_not_relieved, after_noon_of_the_next_working_day_is_not_met_alone, delay_notice_after_noon_is_not_met_alone, an_indeterminate_answer_is_not_resolvable, compliance_adapter_refuses_a_period_end_request]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
