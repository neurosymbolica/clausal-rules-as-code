% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__si_work_free_days_queries, [work_free_day/3, work_free_days_between/3]).
:- use_module(m__si_work_free_days_work_free_days, [decide_work_free_days/2, work_free_days_status/2]).
:- use_module(m__si_work_free_days_fixtures, [work_free_days_profile_for/2]).

version_citations(nine, [cite(si_zpdpd_npb9_art_1_1), cite(si_zpdpd_npb9_art_1_2), cite(si_zpdpd_npb9_art_2), cite(si_zpdpd_npb9_art_3)]).
version_citations(ten, [cite(si_zpdpd_npb10_art_1_1), cite(si_zpdpd_npb10_art_1_2), cite(si_zpdpd_npb10_art_2), cite(si_zpdpd_npb10_art_3), cite(si_zpdpd_h_art_2)]).
version_citations(eleven, [cite(si_zpdpd_npb11_art_1_1), cite(si_zpdpd_npb11_art_1_2), cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_npb11_art_3), cite(si_zpdpd_i_art_2)]).

day_answers(Subject, Answers) :-
    work_free_days_profile_for(Subject, Profile),
    findall(Result - Citations, work_free_day(Profile, Result, Citations), Answers).

span_answers(Subject, Answers) :-
    work_free_days_profile_for(Subject, Profile),
    findall(Result - Citations, work_free_days_between(Profile, Result, Citations), Answers).

test(the_baseline_profile_yields_exactly_one_status) :-
    work_free_days_profile_for(ordinary_date_2025, Profile),
    findall(Status, work_free_days_status(Profile, Status), Statuses),
    Statuses == [not_a_holiday].
test(the_verdict_carries_a_citation) :-
    work_free_days_profile_for(ordinary_date_2025, Profile),
    decide_work_free_days(Profile, work_free_days_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_first_pinned_date_is_answered_by_text_nine) :-
    version_citations(nine, Citations),
    day_answers(first_pinned_date, Answers),
    Answers == [not_a_holiday - Citations].
test(the_day_before_is_outside_the_pinned_period) :-
    day_answers(date_before_pinned_period, Answers),
    Answers == [outside_pinned_period - []].
test(the_last_day_of_text_nine) :-
    version_citations(nine, Citations),
    day_answers(last_day_of_text_nine, Answers),
    Answers == [not_a_holiday - Citations].
test(the_first_day_of_text_ten) :-
    version_citations(ten, Citations),
    day_answers(first_day_of_text_ten, Answers),
    Answers == [not_a_holiday - Citations].
test(the_last_day_of_text_ten) :-
    version_citations(ten, Citations),
    day_answers(last_day_of_text_ten, Answers),
    Answers == [not_a_holiday - Citations].
test(the_first_day_of_text_eleven) :-
    version_citations(eleven, Citations),
    day_answers(first_day_of_text_eleven, Answers),
    Answers == [not_a_holiday - Citations].
test(new_year_2026_is_work_free_by_article_one) :-
    day_answers(new_year_2026, Answers),
    Answers == [work_free(new_year) - [cite(si_zpdpd_npb9_art_1_1), cite(si_zpdpd_npb9_art_1_2)]].
test(christmas_2026_is_work_free_by_article_two) :-
    day_answers(christmas_2026, Answers),
    Answers == [work_free(christmas) - [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)]].
test(trubar_day_2026_is_a_holiday_not_work_free) :-
    day_answers(trubar_day_2026, Answers),
    Answers == [holiday_not_work_free(primoz_trubar_day) - [cite(si_zpdpd_npb10_art_1_1), cite(si_zpdpd_npb10_art_1_2), cite(si_zpdpd_h_art_2)]].
test(whit_sunday_on_trubar_day_answers_the_work_free_day_once) :-
    day_answers(whit_sunday_on_trubar_day_2025, Answers),
    Answers == [work_free(whit_sunday) - [cite(si_zpdpd_npb9_art_2)]].
test(seventh_august_2026_is_not_a_holiday) :-
    version_citations(ten, Citations),
    day_answers(triglav_day_2026_not_a_holiday, Answers),
    Answers == [not_a_holiday - Citations].
test(seventh_august_2027_is_triglav_day) :-
    day_answers(triglav_day_2027, Answers),
    Answers == [holiday_not_work_free(triglav_day) - [cite(si_zpdpd_npb11_art_1_1), cite(si_zpdpd_npb11_art_1_2), cite(si_zpdpd_i_art_2)]].
test(seventeenth_august_2026_has_the_text_ten_name) :-
    day_answers(prekmurje_2026, [holiday_not_work_free(annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation) - _]).
test(seventeenth_august_2027_has_the_text_eleven_name) :-
    day_answers(prekmurje_2027, [holiday_not_work_free(unification_of_prekmurje_slovenes_with_the_mother_nation) - _]).
test(fifteenth_september_2026_is_incorporation) :-
    day_answers(primorska_2026, [holiday_not_work_free(incorporation_of_primorska_into_the_homeland) - _]).
test(fifteenth_september_2027_is_return) :-
    day_answers(primorska_2027, [holiday_not_work_free(return_of_primorska_to_the_homeland) - _]).
test(the_sunday_after_christmas_2026_is_not_moved) :-
    version_citations(eleven, Citations),
    day_answers(after_the_holidays_2026, Answers),
    Answers == [not_a_holiday - Citations].
test(the_earliest_easter_2285) :-
    day_answers(easter_sunday_2285, Answers),
    Answers == [work_free(easter_sunday) - [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)]].
test(the_day_before_the_earliest_easter) :-
    version_citations(eleven, Citations),
    day_answers(day_before_easter_2285, Answers),
    Answers == [not_a_holiday - Citations].
test(a_real_leap_day_is_answered) :-
    version_citations(eleven, Citations),
    day_answers(leap_day_2028, Answers),
    Answers == [not_a_holiday - Citations].
test(a_missing_date_is_named) :-
    day_answers(missing_date, Answers),
    Answers == [indeterminate([date]) - []].
test(a_leap_day_of_a_common_year_is_wrong_type) :-
    day_answers(wrong_type_leap_day_2025, Answers),
    Answers == [input_problems([wrong_type(date)]) - []].
test(the_year_zero_is_wrong_type) :-
    day_answers(wrong_type_year_zero, Answers),
    Answers == [input_problems([wrong_type(date)]) - []].
test(the_year_ten_thousand_is_wrong_type) :-
    day_answers(wrong_type_year_ten_thousand, Answers),
    Answers == [input_problems([wrong_type(date)]) - []].
test(a_float_year_is_wrong_type) :-
    day_answers(wrong_type_float_year, Answers),
    Answers == [input_problems([wrong_type(date)]) - []].
test(a_duplicate_date_is_named) :-
    day_answers(duplicate_date_key, Answers),
    Answers == [input_problems([duplicate_key(date)]) - []].
test(the_problems_come_in_their_order) :-
    day_answers(mixed_problem_order, Answers),
    Answers == [input_problems([wrong_type(date), unknown_key(extra), to_before_from]) - []].
test(a_profile_that_is_not_a_list) :-
    day_answers(profile_not_a_list, Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(the_first_pinned_week) :-
    version_citations(nine, Citations),
    span_answers(span_first_pinned_week, Answers),
    Answers == [[work_free(date(2025, 4, 27), day_of_uprising_against_occupation)] - Citations].
test(the_end_of_2026) :-
    version_citations(eleven, Citations),
    span_answers(span_end_of_2026, Answers),
    Answers == [[work_free(date(2026, 12, 25), christmas), work_free(date(2026, 12, 26), independence_and_unity_day)] - Citations].
test(the_whole_of_2026_reads_three_texts) :-
    version_citations(nine, NineCitations),
    version_citations(ten, TenCitations),
    version_citations(eleven, ElevenCitations),
    append([NineCitations, TenCitations, ElevenCitations], Citations),
    span_answers(span_whole_year_2026, Answers),
    Answers == [[work_free(date(2026, 1, 1), new_year), work_free(date(2026, 1, 2), new_year), work_free(date(2026, 2, 8), preseren_day_slovenian_cultural_holiday), work_free(date(2026, 4, 5), easter_sunday), work_free(date(2026, 4, 6), easter_monday), work_free(date(2026, 4, 27), day_of_uprising_against_occupation), work_free(date(2026, 5, 1), labour_day), work_free(date(2026, 5, 2), labour_day), work_free(date(2026, 5, 24), whit_sunday), holiday_not_work_free(date(2026, 6, 8), primoz_trubar_day), work_free(date(2026, 6, 25), statehood_day), work_free(date(2026, 8, 15), assumption_day), holiday_not_work_free(date(2026, 8, 17), annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation), holiday_not_work_free(date(2026, 9, 15), incorporation_of_primorska_into_the_homeland), holiday_not_work_free(date(2026, 9, 23), slovenian_sports_day), holiday_not_work_free(date(2026, 10, 25), sovereignty_day), work_free(date(2026, 10, 31), reformation_day), work_free(date(2026, 11, 1), remembrance_day_for_the_dead), holiday_not_work_free(date(2026, 11, 10), science_day), holiday_not_work_free(date(2026, 11, 23), rudolf_maister_day), work_free(date(2026, 12, 25), christmas), work_free(date(2026, 12, 26), independence_and_unity_day)] - Citations].
test(the_whole_of_2027_has_twenty_three_days) :-
    version_citations(eleven, Citations),
    span_answers(span_whole_year_2027, [Entries - SpanCitations]),
    SpanCitations == Citations,
    length(Entries, 23),
    Entries = [FirstEntry|_],
    FirstEntry == work_free(date(2027, 1, 1), new_year),
    last(Entries, LastEntry),
    LastEntry == work_free(date(2027, 12, 26), independence_and_unity_day),
    member(holiday_not_work_free(date(2027, 8, 7), triglav_day), Entries).
test(a_span_from_before_the_period_is_outside) :-
    span_answers(span_from_before_period, Answers),
    Answers == [outside_pinned_period - []].
test(a_span_to_before_the_period_is_outside) :-
    span_answers(span_to_before_period, Answers),
    Answers == [outside_pinned_period - []].
test(a_missing_from_is_named) :-
    span_answers(span_missing_from, Answers),
    Answers == [indeterminate([from]) - []].
test(a_missing_to_is_named) :-
    span_answers(span_missing_to, Answers),
    Answers == [indeterminate([to]) - []].
test(a_missing_to_is_named_before_the_last_table_day) :-
    span_answers(span_from_9999_12_25_missing_to, Answers),
    Answers == [indeterminate([to]) - []].
test(from_the_last_table_day_no_to_is_needed) :-
    version_citations(eleven, Citations),
    span_answers(span_from_9999_12_26_missing_to, Answers),
    Answers == [[work_free(date(9999, 12, 26), independence_and_unity_day)] - Citations].
test(after_the_last_table_day_the_list_is_empty) :-
    version_citations(eleven, Citations),
    span_answers(span_from_9999_12_27_missing_to, Answers),
    Answers == [[] - Citations].
test(an_empty_span_keeps_its_citations) :-
    version_citations(nine, Citations),
    span_answers(empty_span, Answers),
    Answers == [[] - Citations].
test(a_one_day_span) :-
    version_citations(ten, Citations),
    span_answers(single_day_span, Answers),
    Answers == [[work_free(date(2026, 5, 1), labour_day)] - Citations].
test(a_reversed_span_is_refused) :-
    span_answers(span_reversed, Answers),
    Answers == [input_problems([to_before_from]) - []].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_first_pinned_date_is_answered_by_text_nine, the_day_before_is_outside_the_pinned_period, the_last_day_of_text_nine, the_first_day_of_text_ten, the_last_day_of_text_ten, the_first_day_of_text_eleven, new_year_2026_is_work_free_by_article_one, christmas_2026_is_work_free_by_article_two, trubar_day_2026_is_a_holiday_not_work_free, whit_sunday_on_trubar_day_answers_the_work_free_day_once, seventh_august_2026_is_not_a_holiday, seventh_august_2027_is_triglav_day, seventeenth_august_2026_has_the_text_ten_name, seventeenth_august_2027_has_the_text_eleven_name, fifteenth_september_2026_is_incorporation, fifteenth_september_2027_is_return, the_sunday_after_christmas_2026_is_not_moved, the_earliest_easter_2285, the_day_before_the_earliest_easter, a_real_leap_day_is_answered, a_missing_date_is_named, a_leap_day_of_a_common_year_is_wrong_type, the_year_zero_is_wrong_type, the_year_ten_thousand_is_wrong_type, a_float_year_is_wrong_type, a_duplicate_date_is_named, the_problems_come_in_their_order, a_profile_that_is_not_a_list, the_first_pinned_week, the_end_of_2026, the_whole_of_2026_reads_three_texts, the_whole_of_2027_has_twenty_three_days, a_span_from_before_the_period_is_outside, a_span_to_before_the_period_is_outside, a_missing_from_is_named, a_missing_to_is_named, a_missing_to_is_named_before_the_last_table_day, from_the_last_table_day_no_to_is_needed, after_the_last_table_day_the_list_is_empty, an_empty_span_keeps_its_citations, a_one_day_span, a_reversed_span_is_refused]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
