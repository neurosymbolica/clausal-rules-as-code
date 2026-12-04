% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_work_free_days_kernel, [work_free_days_input_problems/2]).
:- use_module(m__si_work_free_days_queries, [work_free_day/3, work_free_days_between/3]).
:- use_module(m__si_work_free_days_work_free_days, [work_free_days_status/2, work_free_days_status_values/1]).
:- use_module(m__si_work_free_days_fixtures, [work_free_days_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    work_free_days_profile_for(ordinary_date_2025, Profile),
    findall(Status, work_free_days_status(Profile, Status), [BaselineStatus]),
    BaselineStatus == not_a_holiday,
    work_free_days_status(Profile, not_a_holiday).
test(christmas_holds_with_the_result_bound) :-
    work_free_days_profile_for(christmas_2026, Profile),
    work_free_day(Profile, work_free(christmas), Citations),
    Citations == [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)].
test(trubar_day_2026_holds_with_result_and_citations_bound) :-
    work_free_days_profile_for(trubar_day_2026, Profile),
    work_free_day(Profile, holiday_not_work_free(primoz_trubar_day), [cite(si_zpdpd_npb10_art_1_1), cite(si_zpdpd_npb10_art_1_2), cite(si_zpdpd_h_art_2)]).
test(the_day_before_the_period_holds_outside_bound) :-
    work_free_days_profile_for(date_before_pinned_period, Profile),
    work_free_day(Profile, outside_pinned_period, []).
test(a_missing_date_holds_indeterminate_bound) :-
    work_free_days_profile_for(missing_date, Profile),
    work_free_day(Profile, indeterminate([date]), []).
test(the_span_holds_with_the_list_bound) :-
    work_free_days_profile_for(span_end_of_2026, Profile),
    work_free_days_between(Profile, [work_free(date(2026, 12, 25), christmas), work_free(date(2026, 12, 26), independence_and_unity_day)], _).
test(the_reversed_span_holds_input_problems_bound) :-
    work_free_days_profile_for(span_reversed, Profile),
    work_free_days_between(Profile, input_problems([to_before_from]), []).
test(an_unbound_profile_is_wrong_type_profile) :-
    work_free_days_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_gets_input_problems) :-
    work_free_day(_Profile, Result, Citations),
    Result == input_problems([wrong_type(profile)]),
    Citations == [].
test(a_partial_list_is_wrong_type_profile) :-
    work_free_days_input_problems([attribute(date, date(2026, 12, 25))|_Rest], Problems),
    Problems == [wrong_type(profile)].
test(a_list_holding_an_unbound_element_is_wrong_type_profile) :-
    work_free_days_input_problems([attribute(date, date(2026, 12, 25)), _Element], Problems),
    Problems == [wrong_type(profile)].
test(an_element_that_is_not_an_attribute_is_wrong_type_profile) :-
    work_free_days_input_problems([attribute(date, date(2026, 12, 25)), holiday], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_key_is_named_as_given) :-
    work_free_days_input_problems([attribute(Key, date(2026, 12, 25))], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == Key,
    var(Key).
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    work_free_days_input_problems([attribute(Key, 1), attribute(Key, 2)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == Key.
test(two_unbound_keys_are_two_unknown_keys) :-
    work_free_days_input_problems([attribute(FirstKey, 1), attribute(SecondKey, 2)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(a_number_key_is_an_unknown_key) :-
    work_free_days_input_problems([attribute(42, christmas)], Problems),
    Problems == [unknown_key(42)].
test(a_compound_key_is_an_unknown_key) :-
    work_free_days_input_problems([attribute(key(date), date(2026, 12, 25))], Problems),
    Problems == [unknown_key(key(date))].
test(an_unknown_key_value_is_never_checked) :-
    work_free_days_input_problems([attribute(extra, _Anything)], Problems),
    Problems == [unknown_key(extra)].
test(a_repeated_unknown_key_is_named_once) :-
    work_free_days_input_problems([attribute(extra, 1), attribute(extra, 2)], Problems),
    Problems == [unknown_key(extra)].
test(an_unbound_date_value_is_wrong_type) :-
    work_free_days_input_problems([attribute(date, _Value)], Problems),
    Problems == [wrong_type(date)].
test(a_partly_unbound_date_is_wrong_type) :-
    work_free_days_input_problems([attribute(date, date(2026, _MonthNumber, 25))], Problems),
    Problems == [wrong_type(date)].
test(an_atom_from_is_wrong_type) :-
    work_free_days_input_problems([attribute(from, christmas)], Problems),
    Problems == [wrong_type(from)].
test(a_duplicate_key_with_equal_values_is_named_once) :-
    work_free_days_input_problems([attribute(to, date(2026, 1, 1)), attribute(to, date(2026, 1, 1))], Problems),
    Problems == [duplicate_key(to)].
test(a_duplicate_key_is_not_also_wrong_type) :-
    work_free_days_input_problems([attribute(date, christmas), attribute(date, 7)], Problems),
    Problems == [duplicate_key(date)].
test(an_absent_key_is_not_a_problem) :-
    work_free_days_input_problems([], Problems),
    Problems == [].
test(a_query_checks_a_key_it_does_not_read) :-
    work_free_days_profile_for(to_before_from_on_date_query, Profile),
    work_free_day(Profile, input_problems([to_before_from]), []).

test(every_other_bound_status_is_rejected, fail) :-
    work_free_days_profile_for(ordinary_date_2025, Profile),
    findall(Status, work_free_days_status(Profile, Status), [BaselineStatus]),
    work_free_days_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    work_free_days_status(Profile, Other).
test(christmas_rejects_a_bound_not_a_holiday, fail) :-
    work_free_days_profile_for(christmas_2026, Profile),
    work_free_day(Profile, not_a_holiday, _).
test(trubar_day_2026_rejects_a_bound_work_free, fail) :-
    work_free_days_profile_for(trubar_day_2026, Profile),
    work_free_day(Profile, work_free(_), _).
test(the_day_before_the_period_rejects_not_a_holiday, fail) :-
    work_free_days_profile_for(date_before_pinned_period, Profile),
    work_free_day(Profile, not_a_holiday, _).
test(a_missing_date_rejects_a_bound_missing_from, fail) :-
    work_free_days_profile_for(missing_date, Profile),
    work_free_day(Profile, indeterminate([from]), _).
test(the_span_rejects_a_list_in_the_wrong_order, fail) :-
    work_free_days_profile_for(span_end_of_2026, Profile),
    work_free_days_between(Profile, [work_free(date(2026, 12, 26), independence_and_unity_day), work_free(date(2026, 12, 25), christmas)], _).
test(the_reversed_span_rejects_an_empty_list, fail) :-
    work_free_days_profile_for(span_reversed, Profile),
    work_free_days_between(Profile, [], _).

cp_test_names([status_holds_with_the_verdict_bound, christmas_holds_with_the_result_bound, trubar_day_2026_holds_with_result_and_citations_bound, the_day_before_the_period_holds_outside_bound, a_missing_date_holds_indeterminate_bound, the_span_holds_with_the_list_bound, the_reversed_span_holds_input_problems_bound, an_unbound_profile_is_wrong_type_profile, an_unbound_profile_gets_input_problems, a_partial_list_is_wrong_type_profile, a_list_holding_an_unbound_element_is_wrong_type_profile, an_element_that_is_not_an_attribute_is_wrong_type_profile, an_unbound_key_is_named_as_given, the_same_unbound_key_twice_is_one_unknown_key, two_unbound_keys_are_two_unknown_keys, a_number_key_is_an_unknown_key, a_compound_key_is_an_unknown_key, an_unknown_key_value_is_never_checked, a_repeated_unknown_key_is_named_once, an_unbound_date_value_is_wrong_type, a_partly_unbound_date_is_wrong_type, an_atom_from_is_wrong_type, a_duplicate_key_with_equal_values_is_named_once, a_duplicate_key_is_not_also_wrong_type, an_absent_key_is_not_a_problem, a_query_checks_a_key_it_does_not_read]).
cp_test_fail_names([every_other_bound_status_is_rejected, christmas_rejects_a_bound_not_a_holiday, trubar_day_2026_rejects_a_bound_work_free, the_day_before_the_period_rejects_not_a_holiday, a_missing_date_rejects_a_bound_missing_from, the_span_rejects_a_list_in_the_wrong_order, the_reversed_span_rejects_an_empty_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
