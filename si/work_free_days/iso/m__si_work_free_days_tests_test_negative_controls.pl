% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_work_free_days_queries, [work_free_day/3, work_free_days_between/3]).
:- use_module(m__si_work_free_days_work_free_days, [work_free_days_status/2, work_free_days_status_values/1]).
:- use_module(m__si_work_free_days_fixtures, [work_free_days_profile_for/2]).

day_result(Subject, Result) :-
    work_free_days_profile_for(Subject, Profile),
    work_free_day(Profile, Result, _).

day_citations(Subject, Citations) :-
    work_free_days_profile_for(Subject, Profile),
    work_free_day(Profile, _, Citations).

span_result(Subject, Result) :-
    work_free_days_profile_for(Subject, Profile),
    work_free_days_between(Profile, Answer, _),
    Answer = Result.

test(the_status_table_has_a_near_miss_atom) :-
    work_free_days_status_values(StatusValues),
    StatusValues == [not_a_holiday, outside_pinned_period].
test(the_baseline_profile_yields_exactly_one_status) :-
    work_free_days_profile_for(ordinary_date_2025, Profile),
    findall(Status, work_free_days_status(Profile, Status), [not_a_holiday]).
test(route_input_problems_positive) :-
    day_result(to_before_from_on_date_query, input_problems([to_before_from])).
test(route_input_problems_near_miss_is_answered) :-
    work_free_day([attribute(date, date(2026, 12, 25)), attribute(from, date(2026, 5, 1)), attribute(to, date(2026, 5, 1))], work_free(christmas), _).
test(route_missing_date_positive) :-
    day_result(missing_date, indeterminate([date])).
test(route_missing_date_near_miss_is_answered) :-
    day_result(christmas_2026, work_free(christmas)).
test(route_outside_positive) :-
    day_result(date_before_pinned_period, outside_pinned_period).
test(route_outside_near_miss_is_answered) :-
    day_result(first_pinned_date, not_a_holiday).
test(route_article_one_work_free_positive) :-
    day_result(new_year_2026, work_free(new_year)).
test(route_article_one_near_miss_is_not_a_holiday) :-
    work_free_day([attribute(date, date(2026, 1, 3))], not_a_holiday, _).
test(route_article_two_work_free_positive) :-
    day_result(christmas_2026, work_free(christmas)).
test(route_article_two_near_miss_is_not_a_holiday) :-
    day_result(after_the_holidays_2026, not_a_holiday).
test(route_not_work_free_positive) :-
    day_result(trubar_day_2026, holiday_not_work_free(primoz_trubar_day)).
test(route_not_work_free_near_miss_is_whit_sunday) :-
    day_result(whit_sunday_on_trubar_day_2025, work_free(whit_sunday)).
test(route_added_holiday_positive) :-
    day_result(triglav_day_2027, holiday_not_work_free(triglav_day)).
test(route_added_holiday_near_miss_is_not_a_holiday) :-
    day_result(triglav_day_2026_not_a_holiday, not_a_holiday).
test(route_renamed_day_positive) :-
    day_result(primorska_2027, holiday_not_work_free(return_of_primorska_to_the_homeland)).
test(route_renamed_day_near_miss_keeps_the_old_name) :-
    day_result(primorska_2026, holiday_not_work_free(incorporation_of_primorska_into_the_homeland)).
test(route_text_change_positive) :-
    day_citations(first_day_of_text_eleven, Citations),
    member(cite(si_zpdpd_i_art_2), Citations).
test(route_text_change_near_miss_cites_amendment_h) :-
    day_citations(last_day_of_text_ten, Citations),
    member(cite(si_zpdpd_h_art_2), Citations).
test(route_easter_positive) :-
    day_result(easter_sunday_2285, work_free(easter_sunday)).
test(route_easter_near_miss_is_not_a_holiday) :-
    day_result(day_before_easter_2285, not_a_holiday).
test(route_real_day_positive) :-
    day_result(wrong_type_leap_day_2025, input_problems([wrong_type(date)])).
test(route_real_day_near_miss_is_answered) :-
    day_result(leap_day_2028, not_a_holiday).
test(route_span_outside_positive) :-
    span_result(span_from_before_period, outside_pinned_period).
test(route_span_outside_near_miss_is_a_list) :-
    span_result(span_first_pinned_week, [work_free(date(2025, 4, 27), day_of_uprising_against_occupation)]).
test(route_span_missing_from_positive) :-
    span_result(span_missing_from, indeterminate([from])).
test(route_span_missing_from_near_miss_is_outside) :-
    span_result(span_to_before_period, outside_pinned_period).
test(route_span_missing_to_positive) :-
    span_result(span_from_9999_12_25_missing_to, indeterminate([to])).
test(route_span_missing_to_near_miss_is_a_list) :-
    span_result(span_from_9999_12_26_missing_to, [work_free(date(9999, 12, 26), independence_and_unity_day)]).
test(route_span_reversed_positive) :-
    span_result(span_reversed, input_problems([to_before_from])).
test(route_span_reversed_near_miss_is_a_list) :-
    span_result(single_day_span, [work_free(date(2026, 5, 1), labour_day)]).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    work_free_days_profile_for(ordinary_date_2025, Profile),
    findall(Status, work_free_days_status(Profile, Status), [BaselineStatus]),
    work_free_days_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    work_free_days_status(Profile, Other).
test(route_input_problems_near_miss_is_not_refused, fail) :-
    work_free_day([attribute(date, date(2026, 12, 25)), attribute(from, date(2026, 5, 1)), attribute(to, date(2026, 5, 1))], input_problems(_), _).
test(route_missing_date_near_miss_is_not_indeterminate, fail) :-
    day_result(christmas_2026, indeterminate(_)).
test(route_outside_near_miss_is_not_outside, fail) :-
    day_result(first_pinned_date, outside_pinned_period).
test(route_article_one_near_miss_is_not_work_free, fail) :-
    work_free_day([attribute(date, date(2026, 1, 3))], work_free(_), _).
test(route_article_two_near_miss_is_not_work_free, fail) :-
    day_result(after_the_holidays_2026, work_free(_)).
test(route_not_work_free_near_miss_is_not_the_holiday, fail) :-
    day_result(whit_sunday_on_trubar_day_2025, holiday_not_work_free(_)).
test(route_added_holiday_near_miss_is_not_triglav_day, fail) :-
    day_result(triglav_day_2026_not_a_holiday, holiday_not_work_free(triglav_day)).
test(route_renamed_day_near_miss_is_not_the_new_name, fail) :-
    day_result(primorska_2026, holiday_not_work_free(return_of_primorska_to_the_homeland)).
test(route_text_change_near_miss_does_not_cite_amendment_i, fail) :-
    day_citations(last_day_of_text_ten, Citations),
    member(cite(si_zpdpd_i_art_2), Citations).
test(route_easter_near_miss_is_not_work_free, fail) :-
    day_result(day_before_easter_2285, work_free(_)).
test(route_real_day_near_miss_is_not_refused, fail) :-
    day_result(leap_day_2028, input_problems(_)).
test(route_span_outside_near_miss_is_not_outside, fail) :-
    span_result(span_first_pinned_week, outside_pinned_period).
test(route_span_missing_from_near_miss_is_not_indeterminate, fail) :-
    span_result(span_to_before_period, indeterminate(_)).
test(route_span_missing_to_near_miss_is_not_indeterminate, fail) :-
    span_result(span_from_9999_12_26_missing_to, indeterminate(_)).
test(route_span_reversed_near_miss_is_not_refused, fail) :-
    span_result(single_day_span, input_problems(_)).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, route_input_problems_positive, route_input_problems_near_miss_is_answered, route_missing_date_positive, route_missing_date_near_miss_is_answered, route_outside_positive, route_outside_near_miss_is_answered, route_article_one_work_free_positive, route_article_one_near_miss_is_not_a_holiday, route_article_two_work_free_positive, route_article_two_near_miss_is_not_a_holiday, route_not_work_free_positive, route_not_work_free_near_miss_is_whit_sunday, route_added_holiday_positive, route_added_holiday_near_miss_is_not_a_holiday, route_renamed_day_positive, route_renamed_day_near_miss_keeps_the_old_name, route_text_change_positive, route_text_change_near_miss_cites_amendment_h, route_easter_positive, route_easter_near_miss_is_not_a_holiday, route_real_day_positive, route_real_day_near_miss_is_answered, route_span_outside_positive, route_span_outside_near_miss_is_a_list, route_span_missing_from_positive, route_span_missing_from_near_miss_is_outside, route_span_missing_to_positive, route_span_missing_to_near_miss_is_a_list, route_span_reversed_positive, route_span_reversed_near_miss_is_a_list]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, route_input_problems_near_miss_is_not_refused, route_missing_date_near_miss_is_not_indeterminate, route_outside_near_miss_is_not_outside, route_article_one_near_miss_is_not_work_free, route_article_two_near_miss_is_not_work_free, route_not_work_free_near_miss_is_not_the_holiday, route_added_holiday_near_miss_is_not_triglav_day, route_renamed_day_near_miss_is_not_the_new_name, route_text_change_near_miss_does_not_cite_amendment_i, route_easter_near_miss_is_not_work_free, route_real_day_near_miss_is_not_refused, route_span_outside_near_miss_is_not_outside, route_span_missing_from_near_miss_is_not_indeterminate, route_span_missing_to_near_miss_is_not_indeterminate, route_span_reversed_near_miss_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
