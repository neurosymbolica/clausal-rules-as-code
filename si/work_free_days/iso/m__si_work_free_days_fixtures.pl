% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days_fixtures, [work_free_days_subject/1, work_free_days_profile_for/2, work_free_days_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_work_free_days_work_free_days, [decide_work_free_days/2]).

work_free_days_subject(first_pinned_date).
work_free_days_subject(date_before_pinned_period).
work_free_days_subject(whit_sunday_on_trubar_day_2025).
work_free_days_subject(trubar_day_2026).
work_free_days_subject(new_year_2026).
work_free_days_subject(last_day_of_text_nine).
work_free_days_subject(first_day_of_text_ten).
work_free_days_subject(last_day_of_text_ten).
work_free_days_subject(first_day_of_text_eleven).
work_free_days_subject(triglav_day_2026_not_a_holiday).
work_free_days_subject(triglav_day_2027).
work_free_days_subject(prekmurje_2026).
work_free_days_subject(prekmurje_2027).
work_free_days_subject(primorska_2026).
work_free_days_subject(primorska_2027).
work_free_days_subject(christmas_2026).
work_free_days_subject(after_the_holidays_2026).
work_free_days_subject(easter_sunday_2285).
work_free_days_subject(day_before_easter_2285).
work_free_days_subject(ordinary_date_2025).
work_free_days_subject(missing_date).
work_free_days_subject(leap_day_2028).
work_free_days_subject(wrong_type_leap_day_2025).
work_free_days_subject(wrong_type_year_zero).
work_free_days_subject(wrong_type_year_ten_thousand).
work_free_days_subject(wrong_type_float_year).
work_free_days_subject(duplicate_date_key).
work_free_days_subject(to_before_from_on_date_query).
work_free_days_subject(mixed_problem_order).
work_free_days_subject(profile_not_a_list).
work_free_days_subject(span_end_of_2026).
work_free_days_subject(span_whole_year_2026).
work_free_days_subject(span_whole_year_2027).
work_free_days_subject(span_first_pinned_week).
work_free_days_subject(span_from_before_period).
work_free_days_subject(span_to_before_period).
work_free_days_subject(span_missing_from).
work_free_days_subject(span_missing_to).
work_free_days_subject(span_from_9999_12_25_missing_to).
work_free_days_subject(span_from_9999_12_26_missing_to).
work_free_days_subject(span_from_9999_12_27_missing_to).
work_free_days_subject(empty_span).
work_free_days_subject(single_day_span).
work_free_days_subject(span_reversed).

work_free_days_profile_for(first_pinned_date, [attribute(date, date(2025, 4, 23))]).
work_free_days_profile_for(date_before_pinned_period, [attribute(date, date(2025, 4, 22))]).
work_free_days_profile_for(whit_sunday_on_trubar_day_2025, [attribute(date, date(2025, 6, 8))]).
work_free_days_profile_for(trubar_day_2026, [attribute(date, date(2026, 6, 8))]).
work_free_days_profile_for(new_year_2026, [attribute(date, date(2026, 1, 2))]).
work_free_days_profile_for(last_day_of_text_nine, [attribute(date, date(2026, 3, 3))]).
work_free_days_profile_for(first_day_of_text_ten, [attribute(date, date(2026, 3, 4))]).
work_free_days_profile_for(last_day_of_text_ten, [attribute(date, date(2026, 10, 16))]).
work_free_days_profile_for(first_day_of_text_eleven, [attribute(date, date(2026, 10, 17))]).
work_free_days_profile_for(triglav_day_2026_not_a_holiday, [attribute(date, date(2026, 8, 7))]).
work_free_days_profile_for(triglav_day_2027, [attribute(date, date(2027, 8, 7))]).
work_free_days_profile_for(prekmurje_2026, [attribute(date, date(2026, 8, 17))]).
work_free_days_profile_for(prekmurje_2027, [attribute(date, date(2027, 8, 17))]).
work_free_days_profile_for(primorska_2026, [attribute(date, date(2026, 9, 15))]).
work_free_days_profile_for(primorska_2027, [attribute(date, date(2027, 9, 15))]).
work_free_days_profile_for(christmas_2026, [attribute(date, date(2026, 12, 25))]).
work_free_days_profile_for(after_the_holidays_2026, [attribute(date, date(2026, 12, 27))]).
work_free_days_profile_for(easter_sunday_2285, [attribute(date, date(2285, 3, 22))]).
work_free_days_profile_for(day_before_easter_2285, [attribute(date, date(2285, 3, 21))]).
work_free_days_profile_for(ordinary_date_2025, [attribute(date, date(2025, 12, 1))]).
work_free_days_profile_for(missing_date, []).
work_free_days_profile_for(leap_day_2028, [attribute(date, date(2028, 2, 29))]).
work_free_days_profile_for(wrong_type_leap_day_2025, [attribute(date, date(2025, 2, 29))]).
work_free_days_profile_for(wrong_type_year_zero, [attribute(date, date(0, 1, 1))]).
work_free_days_profile_for(wrong_type_year_ten_thousand, [attribute(date, date(10000, 1, 1))]).
work_free_days_profile_for(wrong_type_float_year, [attribute(date, date(FloatYear, 1, 1))]) :-
    FloatYear is float(2025).
work_free_days_profile_for(duplicate_date_key, [attribute(date, date(2026, 1, 1)), attribute(date, date(2026, 1, 1))]).
work_free_days_profile_for(to_before_from_on_date_query, [attribute(date, date(2026, 12, 25)), attribute(from, date(2026, 5, 2)), attribute(to, date(2026, 5, 1))]).
work_free_days_profile_for(mixed_problem_order, [attribute(extra, 1), attribute(date, date(2025, 2, 29)), attribute(from, date(2026, 5, 2)), attribute(to, date(2026, 5, 1))]).
work_free_days_profile_for(profile_not_a_list, profile_term).
work_free_days_profile_for(span_end_of_2026, [attribute(from, date(2026, 12, 20)), attribute(to, date(2026, 12, 31))]).
work_free_days_profile_for(span_whole_year_2026, [attribute(from, date(2026, 1, 1)), attribute(to, date(2026, 12, 31))]).
work_free_days_profile_for(span_whole_year_2027, [attribute(from, date(2027, 1, 1)), attribute(to, date(2027, 12, 31))]).
work_free_days_profile_for(span_first_pinned_week, [attribute(from, date(2025, 4, 23)), attribute(to, date(2025, 4, 30))]).
work_free_days_profile_for(span_from_before_period, [attribute(from, date(2025, 4, 22)), attribute(to, date(2025, 4, 30))]).
work_free_days_profile_for(span_to_before_period, [attribute(to, date(2025, 4, 22))]).
work_free_days_profile_for(span_missing_from, [attribute(to, date(2026, 1, 1))]).
work_free_days_profile_for(span_missing_to, [attribute(from, date(2026, 1, 1))]).
work_free_days_profile_for(span_from_9999_12_25_missing_to, [attribute(from, date(9999, 12, 25))]).
work_free_days_profile_for(span_from_9999_12_26_missing_to, [attribute(from, date(9999, 12, 26))]).
work_free_days_profile_for(span_from_9999_12_27_missing_to, [attribute(from, date(9999, 12, 27))]).
work_free_days_profile_for(empty_span, [attribute(from, date(2025, 12, 1)), attribute(to, date(2025, 12, 1))]).
work_free_days_profile_for(single_day_span, [attribute(from, date(2026, 5, 1)), attribute(to, date(2026, 5, 1))]).
work_free_days_profile_for(span_reversed, [attribute(from, date(2026, 5, 2)), attribute(to, date(2026, 5, 1))]).

work_free_days_assess(Subject, Result) :-
    work_free_days_profile_for(Subject, Profile),
    decide_work_free_days(Profile, Result).
