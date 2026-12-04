% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_work_free_days_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_work_free_days_kernel, [work_free_days_input_problems/2, work_free_days_date_before/2, work_free_days_date_on_or_before/2]).
:- use_module(m__si_work_free_days_citations, [citation/2, implements/1]).

test(the_kernel_input_check_loads) :-
    work_free_days_input_problems([attribute(date, date(2026, 12, 25))], []).
test(the_kernel_input_check_has_one_answer) :-
    findall(Problems, work_free_days_input_problems([attribute(date, date(2026, 12, 25))], Problems), Answers),
    Answers == [[]].
test(the_kernel_names_a_reversed_span) :-
    work_free_days_input_problems([attribute(from, date(2026, 5, 2)), attribute(to, date(2026, 5, 1))], [to_before_from]).
test(the_kernel_names_an_unknown_key) :-
    work_free_days_input_problems([attribute(place, ljubljana)], [unknown_key(place)]).
test(the_kernel_refuses_a_term_that_is_not_an_attribute_list) :-
    work_free_days_input_problems(profile_term, [wrong_type(profile)]).
test(the_kernel_orders_dates_by_integers) :-
    work_free_days_date_before(date(2025, 4, 22), date(2025, 4, 23)).
test(the_start_of_the_pinned_period_is_on_or_before_itself) :-
    work_free_days_date_on_or_before(date(2025, 4, 23), date(2025, 4, 23)).
test(the_work_free_result_carries_its_day) :-
    Result = work_free(christmas),
    Result = work_free(Name),
    Name == christmas.
test(the_holiday_not_work_free_result_carries_its_day) :-
    Result = holiday_not_work_free(primoz_trubar_day),
    Result = holiday_not_work_free(Name),
    Name == primoz_trubar_day.
test(the_span_entry_carries_its_date_and_day) :-
    Entry = work_free(date(2026, 12, 25), christmas),
    Entry = work_free(date(Year, Month, DayNumber), Name),
    Year == 2026,
    Month == 12,
    DayNumber == 25,
    Name == christmas.
test(the_span_holiday_entry_carries_its_date_and_day) :-
    Entry = holiday_not_work_free(date(2027, 8, 7), triglav_day),
    Entry = holiday_not_work_free(Date, Name),
    Date == date(2027, 8, 7),
    Name == triglav_day.
test(the_indeterminate_status_names_one_key) :-
    Status = indeterminate([date]),
    Status = indeterminate([MissingKey]),
    MissingKey == date.
test(the_input_problems_status_carries_the_problems) :-
    Status = input_problems([wrong_type(date), unknown_key(extra), to_before_from]),
    Status = input_problems(Problems),
    Problems == [wrong_type(date), unknown_key(extra), to_before_from].
test(the_verdict_term_carries_result_and_citations) :-
    Verdict = work_free_days_verdict(work_free(christmas), [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)]),
    Verdict = work_free_days_verdict(Result, Citations),
    Result == work_free(christmas),
    Citations == [cite(si_zpdpd_npb11_art_2), cite(si_zpdpd_i_art_2)].
test(the_final_atoms_are_distinct) :-
    dif(not_a_holiday, outside_pinned_period).
test(a_final_atom_is_not_a_status) :-
    dif(outside_pinned_period, indeterminate([date])),
    dif(not_a_holiday, input_problems([])).
test(the_renamed_days_are_distinct_atoms) :-
    dif(unification_of_prekmurje_slovenes_with_the_mother_nation, annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation),
    dif(incorporation_of_primorska_into_the_homeland, return_of_primorska_to_the_homeland).
test(the_twenty_three_day_atoms_are_distinct) :-
    Days = [new_year, preseren_day_slovenian_cultural_holiday, day_of_uprising_against_occupation, labour_day, primoz_trubar_day, statehood_day, unification_of_prekmurje_slovenes_with_the_mother_nation, incorporation_of_primorska_into_the_homeland, slovenian_sports_day, sovereignty_day, remembrance_day_for_the_dead, science_day, rudolf_maister_day, independence_and_unity_day, easter_sunday, easter_monday, whit_sunday, assumption_day, reformation_day, christmas, annexation_of_prekmurje_and_unification_of_prekmurje_slovenes_with_the_mother_nation, triglav_day, return_of_primorska_to_the_homeland],
    sort(Days, DistinctDays),
    length(DistinctDays, 23).
test(the_three_profile_keys_are_distinct) :-
    sort([date, from, to], Keys),
    length(Keys, 3).
test(the_npb11_art_2_citation_is_recorded) :-
    citation(si_zpdpd_npb11_art_2, _Record).
test(the_entry_key_citations_are_recorded) :-
    citation(si_zpdpd_h_art_2, _EntryRecordH),
    citation(si_zpdpd_i_art_2, _EntryRecordI).
test(every_answer_key_is_recorded) :-
    Keys = [si_zpdpd_npb9_art_1_1, si_zpdpd_npb9_art_1_2, si_zpdpd_npb9_art_2, si_zpdpd_npb9_art_3, si_zpdpd_npb10_art_1_1, si_zpdpd_npb10_art_1_2, si_zpdpd_npb10_art_2, si_zpdpd_npb10_art_3, si_zpdpd_npb11_art_1_1, si_zpdpd_npb11_art_1_2, si_zpdpd_npb11_art_2, si_zpdpd_npb11_art_3, si_zpdpd_h_art_2, si_zpdpd_i_art_2],
    maplist(implements, Keys).
test(the_marker_keys_are_recorded) :-
    implements(si_zpdpd_h_art_1),
    implements(si_zpdpd_i_art_1).
test(the_citation_record_has_label_ref_and_verbatim) :-
    citation(si_zpdpd_npb11_art_3, [label - _Label, ref - _Reference, verbatim - Verbatim]),
    Verbatim == 'Praznik Republike Slovenije oziroma dela prost dan v Republiki Sloveniji, ki pride na nedeljo, se ne prena\x161\a na naslednji delovni dan.'.

test(the_start_of_the_pinned_period_is_not_before_itself, fail) :-
    work_free_days_date_before(date(2025, 4, 23), date(2025, 4, 23)).
test(the_arity_one_and_arity_two_constructors_differ, fail) :-
    work_free(christmas) = work_free(date(2026, 12, 25), christmas).
test(an_unrecorded_key_does_not_resolve, fail) :-
    citation(si_zpdpd_npb9_art_4, _Record).

cp_test_names([the_kernel_input_check_loads, the_kernel_input_check_has_one_answer, the_kernel_names_a_reversed_span, the_kernel_names_an_unknown_key, the_kernel_refuses_a_term_that_is_not_an_attribute_list, the_kernel_orders_dates_by_integers, the_start_of_the_pinned_period_is_on_or_before_itself, the_work_free_result_carries_its_day, the_holiday_not_work_free_result_carries_its_day, the_span_entry_carries_its_date_and_day, the_span_holiday_entry_carries_its_date_and_day, the_indeterminate_status_names_one_key, the_input_problems_status_carries_the_problems, the_verdict_term_carries_result_and_citations, the_final_atoms_are_distinct, a_final_atom_is_not_a_status, the_renamed_days_are_distinct_atoms, the_twenty_three_day_atoms_are_distinct, the_three_profile_keys_are_distinct, the_npb11_art_2_citation_is_recorded, the_entry_key_citations_are_recorded, every_answer_key_is_recorded, the_marker_keys_are_recorded, the_citation_record_has_label_ref_and_verbatim]).
cp_test_fail_names([the_start_of_the_pinned_period_is_not_before_itself, the_arity_one_and_arity_two_constructors_differ, an_unrecorded_key_does_not_resolve]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
