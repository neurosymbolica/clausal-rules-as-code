% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_citations, [citation/2, implements/1]).

test(the_kernel_input_check_accepts_an_empty_profile) :-
    nis2_incident_report_deadlines_input_problems([], []).
test(the_kernel_input_check_accepts_both_contract_keys) :-
    nis2_incident_report_deadlines_input_problems([attribute(trust_service_provider_incident_affects_trust_services, true), attribute(public_holidays, [date(2026, 12, 25)])], []).
test(the_kernel_input_check_names_an_unknown_key) :-
    nis2_incident_report_deadlines_input_problems([attribute(sector, energy)], [unknown_key(sector)]).
test(the_kernel_input_check_gives_exactly_one_answer) :-
    findall(Problems, nis2_incident_report_deadlines_input_problems([attribute(public_holidays, nothing)], Problems), Answers),
    Answers == [[wrong_type(public_holidays)]].
test(an_hour_end_builds_and_destructures) :-
    Result = ends(period_end(date(2026, 12, 4), 10)),
    Result = ends(period_end(date(EndYear, EndMonth, EndDay), EndHour)),
    EndYear == 2026,
    EndMonth == 12,
    EndDay == 4,
    EndHour == 10.
test(a_month_end_uses_hour_twenty_four) :-
    Result = ends(period_end(date(2027, 1, 4), 24)),
    Result = ends(period_end(EndDate, EndHour)),
    EndDate == date(2027, 1, 4),
    EndHour == 24.
test(an_end_after_year_9999_is_written_in_the_same_form) :-
    Result = ends(period_end(date(10000, 1, 3), 23)),
    Result = ends(period_end(date(EndYear, _, _), _)),
    EndYear == 10000.
test(the_missing_key_status_holds_one_key) :-
    Result = indeterminate([public_holidays]),
    Result = indeterminate(MissingKeys),
    MissingKeys == [public_holidays].
test(the_input_problems_status_keeps_its_order) :-
    Result = input_problems([wrong_type(trust_service_provider_incident_affects_trust_services), contradictory_inputs([anchor_date, action_date])]),
    Result = input_problems([FirstProblem, SecondProblem]),
    FirstProblem == wrong_type(trust_service_provider_incident_affects_trust_services),
    SecondProblem = contradictory_inputs([AnchorArgument, ActionArgument]),
    AnchorArgument == anchor_date,
    ActionArgument == action_date.
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = nis2_incident_report_deadlines_verdict(met, [cite(eu_dir_2022_2555_art_23_4_a)]),
    Verdict = nis2_incident_report_deadlines_verdict(Status, Citations),
    Status == met,
    Citations == [cite(eu_dir_2022_2555_art_23_4_a)].
test(the_verdict_atoms_are_distinct) :-
    dif(met, not_met).
test(the_reading_atom_is_not_a_verdict) :-
    dif(end_of_hour, met),
    dif(end_of_hour, not_met).
test(the_status_compounds_are_distinct) :-
    dif(indeterminate([public_holidays]), input_problems([public_holidays])).
test(the_step_atoms_are_five_distinct_atoms) :-
    Steps = [early_warning, incident_notification, final_report, progress_report, final_report_after_handling],
    sort(Steps, SortedSteps),
    length(SortedSteps, StepCount),
    StepCount == 5.
test(the_point_b_citation_is_recorded) :-
    citation(eu_dir_2022_2555_art_23_4_b, Record),
    member(label - _, Record),
    member(ref - _, Record),
    member(verbatim - _, Record).
test(the_trust_service_citation_is_recorded) :-
    citation(eu_dir_2022_2555_art_23_4, _).
test(the_month_citations_are_recorded) :-
    citation(eu_dir_2022_2555_art_23_4_d, _),
    citation(eu_dir_2022_2555_art_23_4_e, _),
    citation(eu_reg_1971_1182_art_3_2_c, _),
    citation(eu_reg_1971_1182_art_3_4, _),
    citation(eu_reg_1971_1182_art_3_5, _).
test(the_other_reading_citation_is_recorded) :-
    citation(eu_reg_1971_1182_art_3_2_a, _).
test(a_recorded_key_is_implemented) :-
    implements(eu_dir_2022_2555_art_23_4_a).

test(a_well_formed_profile_has_no_wrong_type_profile, fail) :-
    nis2_incident_report_deadlines_input_problems([], [wrong_type(profile)]).
test(met_does_not_unify_with_not_met, fail) :-
    met = not_met.
test(the_deferred_point_c_is_not_recorded, fail) :-
    citation(eu_dir_2022_2555_art_23_4_c, _).
test(the_deferred_point_c_is_not_implemented, fail) :-
    implements(eu_dir_2022_2555_art_23_4_c).

cp_test_names([the_kernel_input_check_accepts_an_empty_profile, the_kernel_input_check_accepts_both_contract_keys, the_kernel_input_check_names_an_unknown_key, the_kernel_input_check_gives_exactly_one_answer, an_hour_end_builds_and_destructures, a_month_end_uses_hour_twenty_four, an_end_after_year_9999_is_written_in_the_same_form, the_missing_key_status_holds_one_key, the_input_problems_status_keeps_its_order, the_verdict_term_carries_status_and_citations, the_verdict_atoms_are_distinct, the_reading_atom_is_not_a_verdict, the_status_compounds_are_distinct, the_step_atoms_are_five_distinct_atoms, the_point_b_citation_is_recorded, the_trust_service_citation_is_recorded, the_month_citations_are_recorded, the_other_reading_citation_is_recorded, a_recorded_key_is_implemented]).
cp_test_fail_names([a_well_formed_profile_has_no_wrong_type_profile, met_does_not_unify_with_not_met, the_deferred_point_c_is_not_recorded, the_deferred_point_c_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
