% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_period_end/4, final_report_deadline_met/7, decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_profile_for/2]).

profile_named(no_exclusion, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
profile_named(excluded_entity, [attribute(entity_excluded_from_weekend_relief, true), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
profile_named(exclusion_unknown, [attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
profile_named(new_year_holiday, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2026, 1, 1)])]).
profile_named(april_holiday, [attribute(bank_holidays, [date(2025, 4, 15)])]).
profile_named(holidays_only, [attribute(bank_holidays, [])]).
profile_named(empty_profile, []).

initial_end(ProfileName, Awareness, Classification, Result) :-
    profile_named(ProfileName, Profile),
    Awareness = moment(AwarenessDate, AwarenessHour, AwarenessMinute),
    Classification = moment(ClassificationDate, ClassificationHour, ClassificationMinute),
    findall(Answer, initial_notification_period_end(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, Answer, _), Answers),
    Answers = [Result].

initial_met(ProfileName, Awareness, Classification, Submission, Result) :-
    profile_named(ProfileName, Profile),
    Awareness = moment(AwarenessDate, AwarenessHour, AwarenessMinute),
    Classification = moment(ClassificationDate, ClassificationHour, ClassificationMinute),
    Submission = moment(SubmissionDate, SubmissionHour, SubmissionMinute),
    findall(Answer, initial_notification_deadline_met(Profile, AwarenessDate, AwarenessHour, AwarenessMinute, ClassificationDate, ClassificationHour, ClassificationMinute, SubmissionDate, SubmissionHour, SubmissionMinute, Answer, _), Answers),
    Answers = [Result].

intermediate_end(ProfileName, Initial, Result) :-
    profile_named(ProfileName, Profile),
    Initial = moment(InitialDate, InitialHour, InitialMinute),
    findall(Answer, intermediate_report_period_end(Profile, InitialDate, InitialHour, InitialMinute, Answer, _), Answers),
    Answers = [Result].

intermediate_met(ProfileName, Initial, Submission, Result) :-
    profile_named(ProfileName, Profile),
    Initial = moment(InitialDate, InitialHour, InitialMinute),
    Submission = moment(SubmissionDate, SubmissionHour, SubmissionMinute),
    findall(Answer, intermediate_report_deadline_met(Profile, InitialDate, InitialHour, InitialMinute, SubmissionDate, SubmissionHour, SubmissionMinute, Answer, _), Answers),
    Answers = [Result].

final_end(ProfileName, LatestDate, Result) :-
    profile_named(ProfileName, Profile),
    findall(Answer, final_report_period_end(Profile, LatestDate, Answer, _), Answers),
    Answers = [Result].

final_met(ProfileName, LatestDate, Submission, Result) :-
    profile_named(ProfileName, Profile),
    Submission = moment(SubmissionDate, SubmissionHour, SubmissionMinute),
    findall(Answer, final_report_deadline_met(Profile, LatestDate, SubmissionDate, SubmissionHour, SubmissionMinute, Answer, _), Answers),
    Answers = [Result].

test(the_baseline_subject_yields_exactly_one_status) :-
    dora_incident_report_deadlines_profile_for(initial_working_day_end, Case),
    findall(Status, dora_incident_report_deadlines_status(Case, Status), Statuses),
    Statuses == [ends].
test(the_verdict_carries_a_citation) :-
    dora_incident_report_deadlines_profile_for(initial_working_day_end, Case),
    decide_dora_incident_report_deadlines(Case, dora_incident_report_deadlines_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(initial_four_hours_on_a_working_day) :-
    initial_end(no_exclusion, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 3), 12, 30), Result),
    Result == ends(period_end(date(2025, 3, 3), 16, 30)).
test(initial_day_limit_cuts_the_four_hours_short) :-
    initial_end(no_exclusion, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 4), 8, 0), Result),
    Result == ends(period_end(date(2025, 3, 4), 10, 0)).
test(initial_classification_at_the_day_limit_leaves_none) :-
    initial_end(no_exclusion, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 4), 10, 0), Result),
    Result == ends(period_end(date(2025, 3, 4), 10, 0)).
test(initial_classification_a_minute_later_keeps_four_hours) :-
    initial_end(no_exclusion, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 4), 10, 1), Result),
    Result == ends(period_end(date(2025, 3, 4), 14, 1)).
test(initial_friday_midnight_end_is_friday_twenty_four_hundred) :-
    initial_end(no_exclusion, moment(date(2025, 3, 7), 20, 0), moment(date(2025, 3, 7), 20, 0), Result),
    Result == ends(period_end(date(2025, 3, 7), 24, 0)).
test(initial_saturday_end_moves_to_monday_noon) :-
    initial_end(no_exclusion, moment(date(2025, 3, 7), 20, 0), moment(date(2025, 3, 7), 20, 1), Result),
    Result == ends(period_end(date(2025, 3, 10), 12, 0)).
test(initial_month_end_to_a_saturday_moves_to_monday_noon) :-
    initial_end(no_exclusion, moment(date(2025, 2, 28), 23, 30), moment(date(2025, 2, 28), 23, 30), Result),
    Result == ends(period_end(date(2025, 3, 3), 12, 0)).
test(initial_month_end_excluded_entity_keeps_the_saturday) :-
    initial_end(excluded_entity, moment(date(2025, 2, 28), 23, 30), moment(date(2025, 2, 28), 23, 30), Result),
    Result == ends(period_end(date(2025, 3, 1), 3, 30)).
test(initial_end_on_a_leap_day) :-
    initial_end(no_exclusion, moment(date(2028, 2, 28), 22, 0), moment(date(2028, 2, 28), 22, 0), Result),
    Result == ends(period_end(date(2028, 2, 29), 2, 0)).
test(initial_year_end_without_a_holiday) :-
    initial_end(no_exclusion, moment(date(2025, 12, 31), 22, 30), moment(date(2025, 12, 31), 22, 30), Result),
    Result == ends(period_end(date(2026, 1, 1), 2, 30)).
test(initial_year_end_on_a_new_year_holiday) :-
    initial_end(new_year_holiday, moment(date(2025, 12, 31), 22, 30), moment(date(2025, 12, 31), 22, 30), Result),
    Result == ends(period_end(date(2026, 1, 2), 12, 0)).
test(initial_working_day_end_with_the_exclusion_unknown) :-
    initial_end(exclusion_unknown, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 3), 10, 0), Result),
    Result == ends(period_end(date(2025, 3, 3), 14, 0)).
test(initial_empty_profile_names_the_exclusion_first) :-
    initial_end(empty_profile, moment(date(2025, 3, 7), 20, 0), moment(date(2025, 3, 7), 20, 1), Result),
    Result == indeterminate([entity_excluded_from_weekend_relief]).
test(initial_empty_profile_on_a_weekday_still_names_the_exclusion) :-
    initial_end(empty_profile, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 3), 10, 0), Result),
    Result == indeterminate([entity_excluded_from_weekend_relief]).
test(initial_citations_are_the_fixed_set) :-
    profile_named(no_exclusion, Profile),
    findall(Citations, initial_notification_period_end(Profile, date(2025, 3, 3), 10, 0, date(2025, 3, 3), 10, 0, _, Citations), [Citations]),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)].
test(initial_twenty_three_hours_fifty_counts_twenty_four) :-
    initial_met(no_exclusion, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 4), 8, 0), moment(date(2025, 3, 4), 9, 50), Result),
    Result == met.
test(initial_twenty_four_hours_one_minute_counts_twenty_five) :-
    initial_met(no_exclusion, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 4), 8, 0), moment(date(2025, 3, 4), 10, 1), Result),
    Result == not_met.
test(initial_twenty_four_hours_thirty_counts_twenty_five) :-
    initial_met(no_exclusion, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 4), 8, 0), moment(date(2025, 3, 4), 10, 30), Result),
    Result == not_met.
test(initial_submission_before_the_start_is_met) :-
    initial_met(no_exclusion, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 4), 8, 0), moment(date(2025, 3, 3), 9, 0), Result),
    Result == met.
test(initial_midnight_of_the_next_day_is_the_same_instant) :-
    initial_met(no_exclusion, moment(date(2025, 3, 7), 20, 0), moment(date(2025, 3, 7), 20, 0), moment(date(2025, 3, 8), 0, 0), Result),
    Result == met.
test(initial_a_minute_past_friday_midnight_is_late) :-
    initial_met(no_exclusion, moment(date(2025, 3, 7), 20, 0), moment(date(2025, 3, 7), 20, 0), moment(date(2025, 3, 8), 0, 1), Result),
    Result == not_met.
test(initial_late_on_a_working_day_with_the_exclusion_unknown) :-
    initial_met(exclusion_unknown, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 3), 14, 1), Result),
    Result == not_met.
test(initial_empty_profile_in_relief_names_the_exclusion) :-
    initial_met(empty_profile, moment(date(2025, 3, 7), 20, 0), moment(date(2025, 3, 7), 20, 1), moment(date(2025, 3, 10), 11, 0), Result),
    Result == indeterminate([entity_excluded_from_weekend_relief]).
test(intermediate_seventy_two_hours) :-
    intermediate_end(no_exclusion, moment(date(2025, 3, 3), 10, 0), Result),
    Result == ends(period_end(date(2025, 3, 6), 10, 0)).
test(intermediate_across_a_leap_day) :-
    intermediate_end(no_exclusion, moment(date(2028, 2, 27), 12, 0), Result),
    Result == ends(period_end(date(2028, 3, 1), 12, 0)).
test(intermediate_across_the_year_end) :-
    intermediate_end(no_exclusion, moment(date(2025, 12, 29), 23, 0), Result),
    Result == ends(period_end(date(2026, 1, 1), 23, 0)).
test(intermediate_friday_midnight_end) :-
    intermediate_end(no_exclusion, moment(date(2025, 3, 5), 0, 0), Result),
    Result == ends(period_end(date(2025, 3, 7), 24, 0)).
test(intermediate_saturday_end_moves_to_monday_noon) :-
    intermediate_end(no_exclusion, moment(date(2025, 3, 5), 0, 1), Result),
    Result == ends(period_end(date(2025, 3, 10), 12, 0)).
test(intermediate_on_the_end_is_met) :-
    intermediate_met(no_exclusion, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 6), 10, 0), Result),
    Result == met.
test(intermediate_a_minute_late_is_not_met) :-
    intermediate_met(no_exclusion, moment(date(2025, 3, 3), 10, 0), moment(date(2025, 3, 6), 10, 1), Result),
    Result == not_met.
test(intermediate_by_the_holiday_relief_noon_is_met) :-
    intermediate_met(new_year_holiday, moment(date(2025, 12, 29), 23, 0), moment(date(2026, 1, 2), 12, 0), Result),
    Result == met.
test(intermediate_citations_are_the_fixed_set) :-
    profile_named(no_exclusion, Profile),
    findall(Citations, intermediate_report_period_end(Profile, date(2025, 3, 3), 10, 0, _, Citations), [Citations]),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)].
test(final_same_day_number_next_month) :-
    final_end(holidays_only, date(2025, 3, 15), Result),
    Result == ends(period_end(date(2025, 4, 15), 24, 0)).
test(final_thirty_first_to_end_of_february) :-
    final_end(holidays_only, date(2025, 1, 31), Result),
    Result == ends(period_end(date(2025, 2, 28), 24, 0)).
test(final_thirtieth_to_end_of_february) :-
    final_end(holidays_only, date(2025, 1, 30), Result),
    Result == ends(period_end(date(2025, 2, 28), 24, 0)).
test(final_thirty_first_to_end_of_leap_february) :-
    final_end(holidays_only, date(2028, 1, 31), Result),
    Result == ends(period_end(date(2028, 2, 29), 24, 0)).
test(final_thirty_first_of_march_to_thirtieth_of_april) :-
    final_end(holidays_only, date(2025, 3, 31), Result),
    Result == ends(period_end(date(2025, 4, 30), 24, 0)).
test(final_bank_holiday_end_moves_to_noon) :-
    final_end(april_holiday, date(2025, 3, 15), Result),
    Result == ends(period_end(date(2025, 4, 16), 12, 0)).
test(final_december_to_a_saturday_in_january) :-
    final_end(holidays_only, date(2025, 12, 31), Result),
    Result == ends(period_end(date(2026, 2, 2), 12, 0)).
test(final_end_in_the_year_ten_thousand) :-
    final_end(holidays_only, date(9999, 12, 31), Result),
    Result == ends(period_end(date(10000, 1, 31), 24, 0)).
test(final_saturday_end_in_the_year_ten_thousand) :-
    final_end(holidays_only, date(9999, 12, 15), Result),
    Result == ends(period_end(date(10000, 1, 17), 12, 0)).
test(final_without_holidays_names_them) :-
    final_end(empty_profile, date(2025, 3, 15), Result),
    Result == indeterminate([bank_holidays]).
test(final_last_minute_is_met) :-
    final_met(holidays_only, date(2025, 3, 15), moment(date(2025, 4, 15), 23, 59), Result),
    Result == met.
test(final_midnight_after_the_end_is_met) :-
    final_met(holidays_only, date(2025, 3, 15), moment(date(2025, 4, 16), 0, 0), Result),
    Result == met.
test(final_a_minute_after_midnight_is_not_met) :-
    final_met(holidays_only, date(2025, 3, 15), moment(date(2025, 4, 16), 0, 1), Result),
    Result == not_met.
test(final_by_holiday_noon_is_met) :-
    final_met(april_holiday, date(2025, 3, 15), moment(date(2025, 4, 16), 12, 0), Result),
    Result == met.
test(final_after_holiday_noon_is_not_met) :-
    final_met(april_holiday, date(2025, 3, 15), moment(date(2025, 4, 16), 12, 1), Result),
    Result == not_met.
test(final_weekday_end_without_holidays_late_names_them) :-
    final_met(empty_profile, date(2025, 3, 15), moment(date(2025, 4, 16), 1, 0), Result),
    Result == indeterminate([bank_holidays]).
test(final_sunday_end_without_holidays_by_monday_noon_is_met) :-
    final_met(empty_profile, date(2025, 5, 1), moment(date(2025, 6, 2), 12, 0), Result),
    Result == met.
test(final_sunday_end_without_holidays_after_noon_names_them) :-
    final_met(empty_profile, date(2025, 5, 1), moment(date(2025, 6, 2), 12, 1), Result),
    Result == indeterminate([bank_holidays]).
test(final_citations_are_the_fixed_set) :-
    profile_named(holidays_only, Profile),
    findall(Citations, final_report_deadline_met(Profile, date(2025, 3, 15), date(2025, 4, 1), 9, 0, _, Citations), [Citations]),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_2025_301_art_5_4)].
test(a_status_compound_has_no_citations) :-
    findall(Citations, final_report_period_end([], date(2025, 3, 15), _, Citations), Answers),
    Answers == [[]].

cp_test_names([the_baseline_subject_yields_exactly_one_status, the_verdict_carries_a_citation, initial_four_hours_on_a_working_day, initial_day_limit_cuts_the_four_hours_short, initial_classification_at_the_day_limit_leaves_none, initial_classification_a_minute_later_keeps_four_hours, initial_friday_midnight_end_is_friday_twenty_four_hundred, initial_saturday_end_moves_to_monday_noon, initial_month_end_to_a_saturday_moves_to_monday_noon, initial_month_end_excluded_entity_keeps_the_saturday, initial_end_on_a_leap_day, initial_year_end_without_a_holiday, initial_year_end_on_a_new_year_holiday, initial_working_day_end_with_the_exclusion_unknown, initial_empty_profile_names_the_exclusion_first, initial_empty_profile_on_a_weekday_still_names_the_exclusion, initial_citations_are_the_fixed_set, initial_twenty_three_hours_fifty_counts_twenty_four, initial_twenty_four_hours_one_minute_counts_twenty_five, initial_twenty_four_hours_thirty_counts_twenty_five, initial_submission_before_the_start_is_met, initial_midnight_of_the_next_day_is_the_same_instant, initial_a_minute_past_friday_midnight_is_late, initial_late_on_a_working_day_with_the_exclusion_unknown, initial_empty_profile_in_relief_names_the_exclusion, intermediate_seventy_two_hours, intermediate_across_a_leap_day, intermediate_across_the_year_end, intermediate_friday_midnight_end, intermediate_saturday_end_moves_to_monday_noon, intermediate_on_the_end_is_met, intermediate_a_minute_late_is_not_met, intermediate_by_the_holiday_relief_noon_is_met, intermediate_citations_are_the_fixed_set, final_same_day_number_next_month, final_thirty_first_to_end_of_february, final_thirtieth_to_end_of_february, final_thirty_first_to_end_of_leap_february, final_thirty_first_of_march_to_thirtieth_of_april, final_bank_holiday_end_moves_to_noon, final_december_to_a_saturday_in_january, final_end_in_the_year_ten_thousand, final_saturday_end_in_the_year_ten_thousand, final_without_holidays_names_them, final_last_minute_is_met, final_midnight_after_the_end_is_met, final_a_minute_after_midnight_is_not_met, final_by_holiday_noon_is_met, final_after_holiday_noon_is_not_met, final_weekday_end_without_holidays_late_names_them, final_sunday_end_without_holidays_by_monday_noon_is_met, final_sunday_end_without_holidays_after_noon_names_them, final_citations_are_the_fixed_set, a_status_compound_has_no_citations]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
