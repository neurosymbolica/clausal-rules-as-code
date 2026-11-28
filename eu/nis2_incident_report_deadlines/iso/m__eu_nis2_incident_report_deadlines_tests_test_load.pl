% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2, nis2_incident_report_deadlines_query_problems/5, nis2_incident_report_deadlines_query_problems/7, nis2_incident_report_deadlines_month_length/3, nis2_incident_report_deadlines_weekday/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_citations, [citation/2, implements/1]).

test(the_result_atoms_are_distinct) :-
    dif(met, not_met).
test(the_status_constructors_are_distinct) :-
    dif(indeterminate([public_holidays]), input_problems([wrong_type(step)])).
test(the_problem_constructors_are_distinct) :-
    dif(unknown_key(colour), wrong_type(colour)),
    dif(wrong_type(colour), duplicate_key(colour)),
    dif(unknown_key(colour), duplicate_key(colour)).
test(the_step_atoms_are_distinct) :-
    Steps = [early_warning, incident_notification, final_report, progress_report, final_report_after_handling],
    sort(Steps, SortedSteps),
    length(SortedSteps, 5).
test(the_end_term_builds_and_destructures) :-
    Result = ends(period_end(date(2025, 3, 15), 10)),
    Result = ends(period_end(date(Year, Month, DayOfMonth), Hour)),
    Year == 2025,
    Month == 3,
    DayOfMonth == 15,
    Hour == 10.
test(a_month_end_carries_hour_24) :-
    Result = ends(period_end(date(2025, 4, 14), 24)),
    Result = ends(period_end(_, Hour)),
    Hour == 24.
test(the_verdict_term_carries_result_and_citations) :-
    Verdict = nis2_incident_report_deadlines_verdict(met, [cite(eu_dir_2022_2555_art_23_4_a)]),
    Verdict = nis2_incident_report_deadlines_verdict(Result, Citations),
    Result == met,
    Citations == [cite(eu_dir_2022_2555_art_23_4_a)].
test(an_indeterminate_result_names_one_key) :-
    Result = indeterminate([trust_service_provider_incident_affects_trust_services]),
    Result = indeterminate([Key]),
    Key == trust_service_provider_incident_affects_trust_services.
test(the_early_warning_citation_is_recorded) :-
    citation(eu_dir_2022_2555_art_23_4_a, _).
test(the_month_citation_is_recorded) :-
    citation(eu_reg_1971_1182_art_3_2_c, _).
test(the_marker_resolves_a_recorded_key) :-
    implements(eu_dir_2022_2555_art_23_4_d).
test(an_empty_profile_has_no_problem) :-
    nis2_incident_report_deadlines_input_problems([], []).
test(a_non_list_profile_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems(profile, [wrong_type(profile)]).
test(the_input_check_has_one_answer) :-
    findall(Problems, nis2_incident_report_deadlines_input_problems([attribute(public_holidays, []), attribute(colour, red)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(good_period_arguments_have_no_problem) :-
    nis2_incident_report_deadlines_query_problems([], early_warning, date(2025, 3, 14), 10, []).
test(good_deadline_arguments_have_no_problem) :-
    nis2_incident_report_deadlines_query_problems([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 15), 9, []).
test(the_calendar_loads) :-
    nis2_incident_report_deadlines_month_length(2024, 2, 29),
    nis2_incident_report_deadlines_weekday(date(2001, 1, 1), 0).

test(an_indeterminate_result_is_not_the_bare_atom, fail) :-
    indeterminate([public_holidays]) = indeterminate.
test(a_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _).

cp_test_names([the_result_atoms_are_distinct, the_status_constructors_are_distinct, the_problem_constructors_are_distinct, the_step_atoms_are_distinct, the_end_term_builds_and_destructures, a_month_end_carries_hour_24, the_verdict_term_carries_result_and_citations, an_indeterminate_result_names_one_key, the_early_warning_citation_is_recorded, the_month_citation_is_recorded, the_marker_resolves_a_recorded_key, an_empty_profile_has_no_problem, a_non_list_profile_is_wrong_type, the_input_check_has_one_answer, good_period_arguments_have_no_problem, good_deadline_arguments_have_no_problem, the_calendar_loads]).
cp_test_fail_names([an_indeterminate_result_is_not_the_bare_atom, a_placeholder_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
