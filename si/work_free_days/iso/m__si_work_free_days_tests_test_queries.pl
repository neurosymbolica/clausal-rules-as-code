% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_work_free_days_queries, [work_free_day/3, work_free_days_between/3, work_free_days_profile_keys/1, work_free_days_what_if/4, work_free/1, work_free/2, indeterminate/1]).
:- use_module(m__si_work_free_days_work_free_days, [work_free_days_status/2, work_free_days_checklist/2]).

test(profile_keys_are_the_contract_keys) :-
    work_free_days_profile_keys(ProfileKeys),
    ProfileKeys == [date, from, to].
test(factual_lookup_names_the_day) :-
    findall(Result, work_free_day([attribute(date, date(2026, 5, 2))], Result, _), Results),
    Results == [work_free(labour_day)].
test(factual_lookup_reads_only_the_key_date) :-
    work_free_day([attribute(date, date(2026, 5, 2)), attribute(from, date(2026, 1, 1)), attribute(to, date(2026, 1, 2))], work_free(labour_day), _).
test(status_projects_the_result) :-
    findall(Status, work_free_days_status([attribute(date, date(2027, 8, 7))], Status), Statuses),
    Statuses == [holiday_not_work_free(triglav_day)].
test(enumeration_lists_the_days_of_a_span_in_order) :-
    findall(Result, work_free_days_between([attribute(from, date(2026, 4, 1)), attribute(to, date(2026, 5, 2))], Result, _), Results),
    Results == [[work_free(date(2026, 4, 5), easter_sunday), work_free(date(2026, 4, 6), easter_monday), work_free(date(2026, 4, 27), day_of_uprising_against_occupation), work_free(date(2026, 5, 1), labour_day), work_free(date(2026, 5, 2), labour_day)]].
test(enumeration_crosses_a_change_of_text) :-
    work_free_days_between([attribute(from, date(2026, 10, 16)), attribute(to, date(2026, 10, 31))], Entries, Citations),
    Entries == [holiday_not_work_free(date(2026, 10, 25), sovereignty_day), work_free(date(2026, 10, 31), reformation_day)],
    member(cite(si_zpdpd_h_art_2), Citations),
    member(cite(si_zpdpd_i_art_2), Citations).
test(justification_carries_the_text_and_its_citations) :-
    work_free_days_checklist([attribute(date, date(2026, 12, 25))], Items),
    Items = [item(input_check, met, []), item(date_given, met, []), item(text_in_force, value(consolidated_text_11), TextCitations), item(day_classification, value(work_free(christmas)), DayCitations)],
    TextCitations == [cite(si_zpdpd_npb11_art_1_1), cite(si_zpdpd_npb11_art_1_2), cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_npb11_art_3), cite(si_zpdpd_i_art_2)],
    DayCitations == [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)].
test(justification_names_an_absent_date) :-
    work_free_days_checklist([], Items),
    Items == [item(input_check, met, []), item(date_given, unknown([date]), [])].
test(justification_marks_the_pinned_period_unmet) :-
    work_free_days_checklist([attribute(date, date(2025, 1, 1))], Items),
    Items == [item(input_check, met, []), item(date_given, met, []), item(pinned_period, unmet(outside_pinned_period), [])].
test(justification_refuses_a_bad_profile) :-
    work_free_days_checklist([attribute(date, christmas)], Items),
    Items == [item(input_check, unmet(input_problems([wrong_type(date)])), [])].
test(what_if_moves_the_date_to_christmas) :-
    work_free_days_what_if([attribute(date, date(2026, 12, 24))], date, date(2026, 12, 25), NewStatus),
    NewStatus == work_free(christmas).
test(what_if_moves_the_date_before_the_period) :-
    work_free_days_what_if([attribute(date, date(2026, 12, 24))], date, date(2025, 1, 1), NewStatus),
    NewStatus == outside_pinned_period.
test(the_arity_one_constructor_holds_for_every_day_atom) :-
    findall(DayName, work_free(DayName), DayNames),
    sort(DayNames, DayNameSet),
    length(DayNameSet, 23).
test(the_arity_two_constructor_takes_a_date) :-
    work_free(date(2026, 12, 25), christmas).
test(the_indeterminate_constructor_names_one_key) :-
    indeterminate([to]).

test(the_indeterminate_constructor_refuses_two_keys, fail) :-
    indeterminate([from, to]).

cp_test_names([profile_keys_are_the_contract_keys, factual_lookup_names_the_day, factual_lookup_reads_only_the_key_date, status_projects_the_result, enumeration_lists_the_days_of_a_span_in_order, enumeration_crosses_a_change_of_text, justification_carries_the_text_and_its_citations, justification_names_an_absent_date, justification_marks_the_pinned_period_unmet, justification_refuses_a_bad_profile, what_if_moves_the_date_to_christmas, what_if_moves_the_date_before_the_period, the_arity_one_constructor_holds_for_every_day_atom, the_arity_two_constructor_takes_a_date, the_indeterminate_constructor_names_one_key]).
cp_test_fail_names([the_indeterminate_constructor_refuses_two_keys]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
