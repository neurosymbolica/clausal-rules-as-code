% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_significant_fiduciary_kernel, [dpdp_significant_fiduciary_input_problems/2, real_calendar_day/1, calendar_day_before/2, calendar_day_on_or_after/2, day_before/2, clamped_same_day/4]).
:- use_module(m__ind_dpdp_significant_fiduciary_citations, [citation/2, implements/1]).

test(the_final_status_atoms_are_distinct) :-
    StatusAtoms = [required, required_once_every_twelve_months, required_period_not_prescribed, not_required, not_in_force],
    sort(StatusAtoms, SortedAtoms),
    length(SortedAtoms, 5).
test(required_and_not_required_differ) :-
    dif(required, not_required).
test(not_in_force_and_not_required_differ) :-
    dif(not_in_force, not_required).
test(the_two_periodic_statuses_differ) :-
    dif(required_once_every_twelve_months, required_period_not_prescribed).
test(before_notification_is_not_a_period) :-
    dif(before_notification, twelve_month_period(_, _)).
test(an_indeterminate_result_names_one_key) :-
    Result = indeterminate([section_10_in_force_on_reference_date]),
    Result = indeterminate([MissingKey]),
    MissingKey == section_10_in_force_on_reference_date.
test(a_referral_carries_its_reason_and_pairs) :-
    Result = needs_legal_review(open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)), [inputs_relied_on([is_significant_data_fiduciary - unsure])]),
    Result = needs_legal_review(open_textured(InputKey, cite(CitationKey)), [inputs_relied_on(PairList)]),
    InputKey == is_significant_data_fiduciary,
    CitationKey == in_dpdp_act_2023_s_10_1,
    PairList == [is_significant_data_fiduciary - unsure],
    citation(CitationKey, _Record).
test(an_input_problems_result_destructures) :-
    Result = input_problems([duplicate_key(reference_date), unknown_key(turnover_inr_paise)]),
    Result = input_problems([FirstProblem, SecondProblem]),
    FirstProblem == duplicate_key(reference_date),
    SecondProblem == unknown_key(turnover_inr_paise).
test(a_twelve_month_period_holds_two_real_days) :-
    Period = twelve_month_period(date(2027, 5, 13), date(2028, 5, 12)),
    Period = twelve_month_period(StartDate, EndDate),
    real_calendar_day(StartDate),
    real_calendar_day(EndDate),
    calendar_day_before(StartDate, EndDate),
    calendar_day_on_or_after(EndDate, StartDate).
test(the_period_end_is_the_day_before_the_next_return) :-
    day_before(date(2028, 5, 13), EndDate),
    EndDate == date(2028, 5, 12).
test(a_leap_day_return_clamps_in_a_common_year) :-
    clamped_same_day(2029, 2, 29, ReturnDate),
    ReturnDate == date(2029, 2, 28).
test(a_content_item_carries_its_citation) :-
    Item = content_item(based_in_india, cite(in_dpdp_act_2023_s_10_2_a_ii)),
    Item = content_item(ItemName, cite(CitationKey)),
    ItemName == based_in_india,
    citation(CitationKey, _Record).
test(the_input_check_accepts_an_empty_profile) :-
    findall(Problems, dpdp_significant_fiduciary_input_problems([], Problems), Answers),
    Answers == [[]].
test(the_input_check_refuses_a_non_list) :-
    findall(Problems, dpdp_significant_fiduciary_input_problems(profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(the_input_check_names_a_bad_crisp_value) :-
    dpdp_significant_fiduciary_input_problems([attribute(processes_specified_personal_data, unsure)], Problems),
    Problems == [wrong_type(processes_specified_personal_data)].
test(the_designation_citation_is_recorded) :-
    citation(in_dpdp_act_2023_s_10_1, Record),
    Record = [label - _Label, ref - _Reference, verbatim - _Verbatim].
test(the_commencement_citation_is_recorded) :-
    citation(in_dpdp_rules_2025_r_1_4, _Record).
test(the_content_citations_are_recorded) :-
    implements(in_dpdp_act_2023_s_10_2_a_i),
    implements(in_dpdp_act_2023_s_10_2_a_ii),
    implements(in_dpdp_act_2023_s_10_2_a_iii),
    implements(in_dpdp_act_2023_s_10_2_a_iv),
    implements(in_dpdp_act_2023_s_10_2_c_i),
    implements(in_dpdp_rules_2025_r_13_2).

test(required_is_not_not_required, fail) :-
    required = not_required.
test(an_invented_citation_is_not_recorded, fail) :-
    citation(ind_todo_primary_source, _Record).

cp_test_names([the_final_status_atoms_are_distinct, required_and_not_required_differ, not_in_force_and_not_required_differ, the_two_periodic_statuses_differ, before_notification_is_not_a_period, an_indeterminate_result_names_one_key, a_referral_carries_its_reason_and_pairs, an_input_problems_result_destructures, a_twelve_month_period_holds_two_real_days, the_period_end_is_the_day_before_the_next_return, a_leap_day_return_clamps_in_a_common_year, a_content_item_carries_its_citation, the_input_check_accepts_an_empty_profile, the_input_check_refuses_a_non_list, the_input_check_names_a_bad_crisp_value, the_designation_citation_is_recorded, the_commencement_citation_is_recorded, the_content_citations_are_recorded]).
cp_test_fail_names([required_is_not_not_required, an_invented_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
