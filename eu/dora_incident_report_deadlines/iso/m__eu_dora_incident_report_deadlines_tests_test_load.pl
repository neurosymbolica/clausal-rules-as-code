% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2, dora_incident_report_deadlines_argument_problems/2]).
:- use_module(m__eu_dora_incident_report_deadlines_citations, [citation/2, implements/1]).

test(the_kernel_input_check_loads) :-
    dora_incident_report_deadlines_input_problems([], []).
test(the_kernel_input_check_gives_one_answer) :-
    findall(Problems, dora_incident_report_deadlines_input_problems([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2025, 12, 25)])], Problems), Answers),
    Answers == [[]].
test(the_kernel_input_check_refuses_a_non_list) :-
    dora_incident_report_deadlines_input_problems(profile, [wrong_type(profile)]).
test(the_kernel_argument_check_loads) :-
    dora_incident_report_deadlines_argument_problems([date_argument(awareness_date, date(2025, 12, 1)), hour_argument(awareness_hour, 10), minute_argument(awareness_minute, 30)], []).
test(the_kernel_argument_check_names_an_hour_at_fault) :-
    dora_incident_report_deadlines_argument_problems([hour_argument(intermediate_report_hour, 24)], [wrong_type(intermediate_report_hour)]).
test(the_deadline_atoms_are_distinct) :-
    dif(met, not_met).
test(the_duty_atoms_are_distinct) :-
    dif(inform_competent_authority_of_inability, explain_reasons_for_delay).
test(the_reading_atom_is_not_a_deadline_atom) :-
    dif(start_of_hour, met),
    dif(start_of_hour, not_met).
test(met_is_met) :-
    met == met.
test(the_period_end_result_builds_and_destructures) :-
    Result = ends(period_end(date(2025, 12, 4), 10, 30)),
    Result = ends(period_end(EndDate, EndHour, EndMinute)),
    EndDate == date(2025, 12, 4),
    EndHour == 10,
    EndMinute == 30.
test(a_midnight_end_is_hour_twenty_four) :-
    Result = ends(period_end(date(2025, 12, 5), 24, 0)),
    Result = ends(period_end(_, EndHour, EndMinute)),
    EndHour == 24,
    EndMinute == 0.
test(the_reading_term_builds_and_destructures) :-
    Reading = drafters_reading(start_of_hour),
    Reading = drafters_reading(ReadingName),
    ReadingName == start_of_hour.
test(the_duty_term_keeps_the_order_of_the_unit) :-
    Result = duties([inform_competent_authority_of_inability, explain_reasons_for_delay]),
    Result = duties([FirstDuty, SecondDuty]),
    FirstDuty == inform_competent_authority_of_inability,
    SecondDuty == explain_reasons_for_delay.
test(the_indeterminate_status_names_one_key) :-
    Status = indeterminate([bank_holidays]),
    Status = indeterminate([MissingKey]),
    MissingKey == bank_holidays.
test(the_input_problems_status_carries_its_items) :-
    Status = input_problems([wrong_type(profile), contradictory_inputs([awareness_date, initial_notification_date])]),
    Status = input_problems([FirstProblem, SecondProblem]),
    FirstProblem == wrong_type(profile),
    SecondProblem = contradictory_inputs([StartKey, MomentKey]),
    StartKey == awareness_date,
    MomentKey == initial_notification_date.
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = dora_incident_report_deadlines_verdict(met, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]),
    Verdict = dora_incident_report_deadlines_verdict(Status, Citations),
    Status == met,
    Citations == [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)].
test(the_initial_notification_citation_is_recorded) :-
    citation(eu_reg_2025_301_art_5_1_a, _Record).
test(the_final_report_citations_are_recorded) :-
    citation(eu_reg_2025_301_art_5_1_c, _MonthRecord),
    citation(eu_reg_1971_1182_art_3_1, _DayRecord),
    citation(eu_reg_1971_1182_art_3_2_c, _EndRecord).
test(the_delay_notice_citation_is_recorded) :-
    citation(eu_reg_2025_301_art_5_3, Record),
    member(label - _Label, Record),
    member(ref - _Reference, Record),
    member(verbatim - _Verbatim, Record).
test(a_provision_marker_is_implemented) :-
    implements(eu_reg_2025_301_art_5_5).

test(a_good_hour_is_not_named_at_fault, fail) :-
    dora_incident_report_deadlines_argument_problems([hour_argument(intermediate_report_hour, 23)], [wrong_type(intermediate_report_hour)]).
test(met_is_not_not_met, fail) :-
    met == not_met.
test(a_shortened_citation_is_not_recorded, fail) :-
    citation(eu_reg_2025_301_art_5, _Record).

cp_test_names([the_kernel_input_check_loads, the_kernel_input_check_gives_one_answer, the_kernel_input_check_refuses_a_non_list, the_kernel_argument_check_loads, the_kernel_argument_check_names_an_hour_at_fault, the_deadline_atoms_are_distinct, the_duty_atoms_are_distinct, the_reading_atom_is_not_a_deadline_atom, met_is_met, the_period_end_result_builds_and_destructures, a_midnight_end_is_hour_twenty_four, the_reading_term_builds_and_destructures, the_duty_term_keeps_the_order_of_the_unit, the_indeterminate_status_names_one_key, the_input_problems_status_carries_its_items, the_verdict_term_carries_status_and_citations, the_initial_notification_citation_is_recorded, the_final_report_citations_are_recorded, the_delay_notice_citation_is_recorded, a_provision_marker_is_implemented]).
cp_test_fail_names([a_good_hour_is_not_named_at_fault, met_is_not_not_met, a_shortened_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
