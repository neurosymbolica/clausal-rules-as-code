% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__si_work_free_days_queries, [work_free_day/3, work_free_days_between/3]).
:- use_module(m__si_work_free_days_kernel, [work_free_days_input_problems/2]).
:- use_module(m__si_work_free_days_work_free_days, [decide_work_free_days/2, work_free_days_status/2, work_free_days_checklist/2, work_free_days_decision_resolvable/1, work_free_days_status_values/1]).
:- use_module(m__si_work_free_days_fixtures, [work_free_days_subject/1, work_free_days_profile_for/2, work_free_days_assess/2]).

same_citations(ActualCitations, ExpectedCitations) :-
    clausal_msort(ActualCitations, SortedActual),
    clausal_msort(ExpectedCitations, SortedExpected),
    SortedActual == SortedExpected.

day_answer_is(Subject, ExpectedResult, ExpectedCitations) :-
    work_free_days_profile_for(Subject, Profile),
    findall(Result - Citations, work_free_day(Profile, Result, Citations), Answers),
    Answers = [ActualResult - ActualCitations],
    ActualResult == ExpectedResult,
    same_citations(ActualCitations, ExpectedCitations).

span_answer_is(Subject, ExpectedResult, ExpectedCitations) :-
    work_free_days_profile_for(Subject, Profile),
    findall(Result - Citations, work_free_days_between(Profile, Result, Citations), Answers),
    Answers = [ActualResult - ActualCitations],
    ActualResult == ExpectedResult,
    same_citations(ActualCitations, ExpectedCitations).

text_nine_citations([cite(si_zpdpd_npb9_art_1_1), cite(si_zpdpd_npb9_art_1_2), cite(si_zpdpd_npb9_art_2), cite(si_zpdpd_npb9_art_3)]).

text_ten_citations([cite(si_zpdpd_npb10_art_1_1), cite(si_zpdpd_npb10_art_1_2), cite(si_zpdpd_npb10_art_2), cite(si_zpdpd_npb10_art_3), cite(si_zpdpd_h_art_2)]).

text_eleven_citations([cite(si_zpdpd_npb11_art_1_1), cite(si_zpdpd_npb11_art_1_2), cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_npb11_art_3), cite(si_zpdpd_i_art_2)]).

test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, work_free_days_subject(Subject), Subjects),
    length(Subjects, SubjectCount),
    SubjectCount > 0,
    findall(Subject - Verdict, (work_free_days_subject(Subject), work_free_days_assess(Subject, Verdict)), Verdicts),
    length(Verdicts, SubjectCount).
test(every_subject_is_resolvable) :-
    findall(Subject, (work_free_days_subject(Subject), work_free_days_profile_for(Subject, Profile), work_free_days_decision_resolvable(Profile)), Resolved),
    findall(Subject, work_free_days_subject(Subject), Subjects),
    Resolved == Subjects.
test(first_pinned_date_is_not_a_holiday) :-
    text_nine_citations(Citations),
    day_answer_is(first_pinned_date, not_a_holiday, Citations).
test(date_before_pinned_period_is_outside) :-
    day_answer_is(date_before_pinned_period, outside_pinned_period, []).
test(whit_sunday_on_trubar_day_2025_is_work_free) :-
    day_answer_is(whit_sunday_on_trubar_day_2025, work_free(whit_sunday), [cite(si_zpdpd_npb9_art_2)]).
test(trubar_day_2026_is_a_holiday_not_work_free) :-
    day_answer_is(trubar_day_2026, holiday_not_work_free(primoz_trubar_day), [cite(si_zpdpd_npb10_art_1_1), cite(si_zpdpd_npb10_art_1_2), cite(si_zpdpd_h_art_2)]).
test(new_year_2026_is_work_free_in_text_nine) :-
    day_answer_is(new_year_2026, work_free(new_year), [cite(si_zpdpd_npb9_art_1_1), cite(si_zpdpd_npb9_art_1_2)]).
test(last_day_of_text_nine_reads_text_nine) :-
    text_nine_citations(Citations),
    day_answer_is(last_day_of_text_nine, not_a_holiday, Citations).
test(first_day_of_text_ten_reads_text_ten) :-
    text_ten_citations(Citations),
    day_answer_is(first_day_of_text_ten, not_a_holiday, Citations).
test(last_day_of_text_ten_reads_text_ten) :-
    text_ten_citations(Citations),
    day_answer_is(last_day_of_text_ten, not_a_holiday, Citations).
test(first_day_of_text_eleven_reads_text_eleven) :-
    text_eleven_citations(Citations),
    day_answer_is(first_day_of_text_eleven, not_a_holiday, Citations).
test(triglav_day_2026_is_not_a_holiday) :-
    text_ten_citations(Citations),
    day_answer_is(triglav_day_2026_not_a_holiday, not_a_holiday, Citations).
test(triglav_day_2027_is_a_holiday_not_work_free) :-
    day_answer_is(triglav_day_2027, holiday_not_work_free(triglav_day), [cite(si_zpdpd_npb11_art_1_1), cite(si_zpdpd_npb11_art_1_2), cite(si_zpdpd_i_art_2)]).
test(prekmurje_2026_has_its_text_ten_name) :-
    day_answer_is(prekmurje_2026, holiday_not_work_free(annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation), [cite(si_zpdpd_npb10_art_1_1), cite(si_zpdpd_npb10_art_1_2), cite(si_zpdpd_h_art_2)]).
test(prekmurje_2027_has_its_text_eleven_name) :-
    day_answer_is(prekmurje_2027, holiday_not_work_free(unification_of_prekmurje_slovenes_with_the_mother_nation), [cite(si_zpdpd_npb11_art_1_1), cite(si_zpdpd_npb11_art_1_2), cite(si_zpdpd_i_art_2)]).
test(primorska_2026_is_incorporation) :-
    day_answer_is(primorska_2026, holiday_not_work_free(incorporation_of_primorska_into_the_homeland), [cite(si_zpdpd_npb10_art_1_1), cite(si_zpdpd_npb10_art_1_2), cite(si_zpdpd_h_art_2)]).
test(primorska_2027_is_return) :-
    day_answer_is(primorska_2027, holiday_not_work_free(return_of_primorska_to_the_homeland), [cite(si_zpdpd_npb11_art_1_1), cite(si_zpdpd_npb11_art_1_2), cite(si_zpdpd_i_art_2)]).
test(christmas_2026_is_work_free) :-
    day_answer_is(christmas_2026, work_free(christmas), [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)]).
test(after_the_holidays_2026_is_not_a_holiday) :-
    text_eleven_citations(Citations),
    day_answer_is(after_the_holidays_2026, not_a_holiday, Citations).
test(easter_sunday_2285_is_work_free) :-
    day_answer_is(easter_sunday_2285, work_free(easter_sunday), [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)]).
test(day_before_easter_2285_is_not_a_holiday) :-
    text_eleven_citations(Citations),
    day_answer_is(day_before_easter_2285, not_a_holiday, Citations).
test(ordinary_date_2025_is_not_a_holiday) :-
    text_nine_citations(Citations),
    day_answer_is(ordinary_date_2025, not_a_holiday, Citations).
test(leap_day_2028_is_a_real_day_and_not_a_holiday) :-
    text_eleven_citations(Citations),
    day_answer_is(leap_day_2028, not_a_holiday, Citations).
test(missing_date_is_named) :-
    day_answer_is(missing_date, indeterminate([date]), []).
test(leap_day_2025_is_wrong_type) :-
    day_answer_is(wrong_type_leap_day_2025, input_problems([wrong_type(date)]), []).
test(year_zero_is_wrong_type) :-
    day_answer_is(wrong_type_year_zero, input_problems([wrong_type(date)]), []).
test(year_ten_thousand_is_wrong_type) :-
    day_answer_is(wrong_type_year_ten_thousand, input_problems([wrong_type(date)]), []).
test(float_year_is_wrong_type) :-
    day_answer_is(wrong_type_float_year, input_problems([wrong_type(date)]), []).
test(duplicate_date_key_is_named_alone) :-
    day_answer_is(duplicate_date_key, input_problems([duplicate_key(date)]), []).
test(a_reversed_span_refuses_the_date_query) :-
    day_answer_is(to_before_from_on_date_query, input_problems([to_before_from]), []).
test(problems_come_in_the_order_of_the_input_check) :-
    work_free_days_profile_for(mixed_problem_order, Profile),
    work_free_days_input_problems(Profile, Problems),
    Problems == [wrong_type(date), unknown_key(extra), to_before_from].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    day_answer_is(profile_not_a_list, input_problems([wrong_type(profile)]), []).
test(a_well_formed_profile_has_no_problem) :-
    work_free_days_profile_for(christmas_2026, Profile),
    work_free_days_input_problems(Profile, []).
test(two_unbound_keys_are_two_unknown_keys) :-
    work_free_days_input_problems([attribute(FirstKey, 1), attribute(SecondKey, 2), attribute(FirstKey, 3)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(an_unbound_profile_is_wrong_type_profile) :-
    work_free_days_input_problems(_UnboundProfile, Problems),
    Problems == [wrong_type(profile)].
test(span_end_of_2026_lists_two_days) :-
    text_eleven_citations(Citations),
    span_answer_is(span_end_of_2026, [work_free(date(2026, 12, 25), christmas), work_free(date(2026, 12, 26), independence_and_unity_day)], Citations).
test(span_whole_year_2026_reads_three_texts) :-
    work_free_days_profile_for(span_whole_year_2026, Profile),
    work_free_days_between(Profile, Entries, Citations),
    length(Entries, 22),
    member(holiday_not_work_free(date(2026, 8, 17), annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation), Entries),
    text_nine_citations(NineCitations),
    text_ten_citations(TenCitations),
    text_eleven_citations(ElevenCitations),
    append([NineCitations, TenCitations, ElevenCitations], ExpectedCitations),
    same_citations(Citations, ExpectedCitations).
test(span_whole_year_2027_reads_text_eleven_alone) :-
    work_free_days_profile_for(span_whole_year_2027, Profile),
    work_free_days_between(Profile, Entries, Citations),
    length(Entries, 23),
    member(holiday_not_work_free(date(2027, 8, 7), triglav_day), Entries),
    text_eleven_citations(ExpectedCitations),
    same_citations(Citations, ExpectedCitations).
test(span_first_pinned_week_lists_the_uprising_day) :-
    text_nine_citations(Citations),
    span_answer_is(span_first_pinned_week, [work_free(date(2025, 4, 27), day_of_uprising_against_occupation)], Citations).
test(span_from_before_period_is_outside) :-
    span_answer_is(span_from_before_period, outside_pinned_period, []).
test(span_to_before_period_is_outside) :-
    span_answer_is(span_to_before_period, outside_pinned_period, []).
test(span_missing_from_is_named) :-
    span_answer_is(span_missing_from, indeterminate([from]), []).
test(span_missing_to_is_named) :-
    span_answer_is(span_missing_to, indeterminate([to]), []).
test(span_from_9999_12_25_still_needs_the_key_to) :-
    span_answer_is(span_from_9999_12_25_missing_to, indeterminate([to]), []).
test(span_from_9999_12_26_needs_no_key_to) :-
    text_eleven_citations(Citations),
    span_answer_is(span_from_9999_12_26_missing_to, [work_free(date(9999, 12, 26), independence_and_unity_day)], Citations).
test(span_from_9999_12_27_is_empty) :-
    text_eleven_citations(Citations),
    span_answer_is(span_from_9999_12_27_missing_to, [], Citations).
test(empty_span_gives_the_empty_list) :-
    text_nine_citations(Citations),
    span_answer_is(empty_span, [], Citations).
test(single_day_span_lists_labour_day) :-
    text_ten_citations(Citations),
    span_answer_is(single_day_span, [work_free(date(2026, 5, 1), labour_day)], Citations).
test(span_reversed_is_refused) :-
    span_answer_is(span_reversed, input_problems([to_before_from]), []).
test(decide_gives_the_verdict_term) :-
    work_free_days_assess(christmas_2026, work_free_days_verdict(work_free(christmas), _)).
test(the_status_projects_the_result) :-
    work_free_days_profile_for(trubar_day_2026, Profile),
    work_free_days_status(Profile, holiday_not_work_free(primoz_trubar_day)).
test(the_status_of_an_ordinary_date_is_a_status_value) :-
    work_free_days_profile_for(ordinary_date_2025, Profile),
    work_free_days_status(Profile, Status),
    Status == not_a_holiday,
    work_free_days_status_values(StatusValues),
    member(Status, StatusValues).
test(the_status_before_the_period_is_outside) :-
    work_free_days_profile_for(date_before_pinned_period, Profile),
    work_free_days_status(Profile, outside_pinned_period).
test(the_checklist_justifies_christmas_with_citations) :-
    work_free_days_profile_for(christmas_2026, Profile),
    work_free_days_checklist(Profile, [_FirstItem|_OtherItems]),
    work_free_days_checklist(Profile, Items),
    member(item(day_classification, value(work_free(christmas)), Citations), Items),
    same_citations(Citations, [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)]).
test(the_checklist_names_the_text_in_force) :-
    work_free_days_profile_for(trubar_day_2026, Profile),
    work_free_days_checklist(Profile, Items),
    member(item(text_in_force, value(consolidated_text_10), _), Items).
test(the_checklist_of_a_missing_date_is_not_empty) :-
    work_free_days_profile_for(missing_date, Profile),
    work_free_days_checklist(Profile, [_FirstItem|_OtherItems]).
test(decide_is_deterministic_on_two_days_on_one_date) :-
    work_free_days_profile_for(whit_sunday_on_trubar_day_2025, Profile),
    findall(Verdict, decide_work_free_days(Profile, Verdict), Verdicts),
    length(Verdicts, 1).

test(date_before_pinned_period_is_not_answered_by_a_text, fail) :-
    day_answer_is(date_before_pinned_period, not_a_holiday, _).
test(whit_sunday_on_trubar_day_2025_is_not_the_holiday, fail) :-
    day_answer_is(whit_sunday_on_trubar_day_2025, holiday_not_work_free(primoz_trubar_day), _).
test(trubar_day_2026_is_not_work_free, fail) :-
    day_answer_is(trubar_day_2026, work_free(_), _).
test(first_day_of_text_ten_does_not_read_text_nine, fail) :-
    text_nine_citations(Citations),
    day_answer_is(first_day_of_text_ten, not_a_holiday, Citations).
test(first_day_of_text_eleven_does_not_read_text_ten, fail) :-
    text_ten_citations(Citations),
    day_answer_is(first_day_of_text_eleven, not_a_holiday, Citations).
test(triglav_day_2026_is_not_triglav_day, fail) :-
    day_answer_is(triglav_day_2026_not_a_holiday, holiday_not_work_free(triglav_day), _).
test(prekmurje_2027_does_not_have_the_text_ten_name, fail) :-
    day_answer_is(prekmurje_2027, holiday_not_work_free(annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation), _).
test(primorska_2027_is_not_incorporation, fail) :-
    day_answer_is(primorska_2027, holiday_not_work_free(incorporation_of_primorska_into_the_homeland), _).
test(after_the_holidays_2026_is_not_work_free, fail) :-
    day_answer_is(after_the_holidays_2026, work_free(_), _).
test(a_wrong_type_profile_has_problems, fail) :-
    work_free_days_profile_for(wrong_type_leap_day_2025, Profile),
    work_free_days_input_problems(Profile, []).
test(span_whole_year_2026_does_not_list_seventh_august, fail) :-
    work_free_days_profile_for(span_whole_year_2026, Profile),
    work_free_days_between(Profile, Entries, _),
    member(holiday_not_work_free(date(2026, 8, 7), _), Entries).
test(span_from_before_period_has_no_list, fail) :-
    span_answer_is(span_from_before_period, [_|_], _).
test(span_reversed_has_no_list, fail) :-
    span_answer_is(span_reversed, [], _).

cp_test_names([every_subject_has_exactly_one_verdict, every_subject_is_resolvable, first_pinned_date_is_not_a_holiday, date_before_pinned_period_is_outside, whit_sunday_on_trubar_day_2025_is_work_free, trubar_day_2026_is_a_holiday_not_work_free, new_year_2026_is_work_free_in_text_nine, last_day_of_text_nine_reads_text_nine, first_day_of_text_ten_reads_text_ten, last_day_of_text_ten_reads_text_ten, first_day_of_text_eleven_reads_text_eleven, triglav_day_2026_is_not_a_holiday, triglav_day_2027_is_a_holiday_not_work_free, prekmurje_2026_has_its_text_ten_name, prekmurje_2027_has_its_text_eleven_name, primorska_2026_is_incorporation, primorska_2027_is_return, christmas_2026_is_work_free, after_the_holidays_2026_is_not_a_holiday, easter_sunday_2285_is_work_free, day_before_easter_2285_is_not_a_holiday, ordinary_date_2025_is_not_a_holiday, leap_day_2028_is_a_real_day_and_not_a_holiday, missing_date_is_named, leap_day_2025_is_wrong_type, year_zero_is_wrong_type, year_ten_thousand_is_wrong_type, float_year_is_wrong_type, duplicate_date_key_is_named_alone, a_reversed_span_refuses_the_date_query, problems_come_in_the_order_of_the_input_check, a_term_that_is_not_a_list_is_wrong_type_profile, a_well_formed_profile_has_no_problem, two_unbound_keys_are_two_unknown_keys, an_unbound_profile_is_wrong_type_profile, span_end_of_2026_lists_two_days, span_whole_year_2026_reads_three_texts, span_whole_year_2027_reads_text_eleven_alone, span_first_pinned_week_lists_the_uprising_day, span_from_before_period_is_outside, span_to_before_period_is_outside, span_missing_from_is_named, span_missing_to_is_named, span_from_9999_12_25_still_needs_the_key_to, span_from_9999_12_26_needs_no_key_to, span_from_9999_12_27_is_empty, empty_span_gives_the_empty_list, single_day_span_lists_labour_day, span_reversed_is_refused, decide_gives_the_verdict_term, the_status_projects_the_result, the_status_of_an_ordinary_date_is_a_status_value, the_status_before_the_period_is_outside, the_checklist_justifies_christmas_with_citations, the_checklist_names_the_text_in_force, the_checklist_of_a_missing_date_is_not_empty, decide_is_deterministic_on_two_days_on_one_date]).
cp_test_fail_names([date_before_pinned_period_is_not_answered_by_a_text, whit_sunday_on_trubar_day_2025_is_not_the_holiday, trubar_day_2026_is_not_work_free, first_day_of_text_ten_does_not_read_text_nine, first_day_of_text_eleven_does_not_read_text_ten, triglav_day_2026_is_not_triglav_day, prekmurje_2027_does_not_have_the_text_ten_name, primorska_2027_is_not_incorporation, after_the_holidays_2026_is_not_work_free, a_wrong_type_profile_has_problems, span_whole_year_2026_does_not_list_seventh_august, span_from_before_period_has_no_list, span_reversed_has_no_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
