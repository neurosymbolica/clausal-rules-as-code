% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2, dora_incident_report_deadlines_calendar_date_t/2, dora_incident_report_deadlines_month_length/3]).
:- use_module(m__eu_dora_incident_report_deadlines_citations, [citation/2, implements/1]).

key_recorded(Key) :-
    citation(Key, _).

test(the_verdict_atoms_are_distinct) :-
    dif(met, not_met).
test(the_status_compounds_are_distinct) :-
    dif(indeterminate([bank_holidays]), input_problems([wrong_type(profile)])).
test(the_input_problem_terms_are_distinct) :-
    dif(duplicate_key(bank_holidays), wrong_type(bank_holidays)),
    dif(wrong_type(bank_holidays), unknown_key(bank_holidays)),
    dif(duplicate_key(bank_holidays), unknown_key(bank_holidays)).
test(the_period_end_result_builds_and_destructures) :-
    Result = ends(period_end(date(2025, 2, 28), 24, 0)),
    Result = ends(period_end(EndDate, EndHour, EndMinute)),
    EndDate == date(2025, 2, 28),
    EndHour == 24,
    EndMinute == 0.
test(the_indeterminate_status_carries_one_key) :-
    Result = indeterminate([entity_excluded_from_weekend_relief]),
    Result = indeterminate([MissingKey]),
    MissingKey == entity_excluded_from_weekend_relief.
test(the_input_problems_status_carries_its_list) :-
    Result = input_problems([wrong_type(profile), wrong_type(awareness_hour)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(profile), wrong_type(awareness_hour)].
test(the_verdict_term_carries_result_and_citations) :-
    Verdict = dora_incident_report_deadlines_verdict(met, [cite(eu_reg_2025_301_art_5_4)]),
    Verdict = dora_incident_report_deadlines_verdict(Result, Citations),
    Result == met,
    Citations == [cite(eu_reg_2025_301_art_5_4)].
test(the_initial_notification_citation_is_recorded) :-
    citation(eu_reg_2025_301_art_5_1_a, _Record).
test(every_answer_key_is_recorded) :-
    maplist(key_recorded, [eu_reg_2025_301_art_5_1_a, eu_reg_2025_301_art_5_1_b, eu_reg_2025_301_art_5_1_c, eu_reg_2025_301_art_5_2, eu_reg_2025_301_art_5_4, eu_reg_1971_1182_art_3_1, eu_reg_1971_1182_art_3_2_c]).
test(every_marker_key_is_recorded) :-
    maplist(implements, [eu_reg_2022_2554_art_19_4, eu_reg_2022_2554_art_19_4_a, eu_reg_2022_2554_art_19_4_b, eu_reg_2022_2554_art_19_4_c, eu_reg_2025_301_art_5_5, eu_reg_2025_301_art_5_6, eu_reg_1971_1182_art_1, eu_reg_1971_1182_art_2_2, eu_reg_1971_1182_art_3_2, eu_reg_1971_1182_art_3_3]).
test(the_input_check_accepts_a_well_formed_profile) :-
    findall(Problems, dora_incident_report_deadlines_input_problems([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], Problems), Answers),
    Answers == [[]].
test(the_input_check_names_an_unknown_key) :-
    dora_incident_report_deadlines_input_problems([attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(a_real_day_is_a_calendar_date) :-
    dora_incident_report_deadlines_calendar_date_t(date(2025, 1, 31), true).
test(a_missing_leap_day_is_not_a_calendar_date) :-
    dora_incident_report_deadlines_calendar_date_t(date(2025, 2, 29), false).
test(the_month_length_of_february_2025) :-
    dora_incident_report_deadlines_month_length(2025, 2, 28).

test(a_period_end_is_not_a_bare_atom, fail) :-
    ends(period_end(date(2025, 2, 28), 24, 0)) = ends.
test(a_shortened_citation_key_is_not_recorded, fail) :-
    citation(eu_reg_2025_301_art_5_1, _).
test(a_missing_leap_day_is_not_true, fail) :-
    dora_incident_report_deadlines_calendar_date_t(date(2025, 2, 29), true).
test(february_2025_is_not_a_leap_month, fail) :-
    dora_incident_report_deadlines_month_length(2025, 2, 29).

cp_test_names([the_verdict_atoms_are_distinct, the_status_compounds_are_distinct, the_input_problem_terms_are_distinct, the_period_end_result_builds_and_destructures, the_indeterminate_status_carries_one_key, the_input_problems_status_carries_its_list, the_verdict_term_carries_result_and_citations, the_initial_notification_citation_is_recorded, every_answer_key_is_recorded, every_marker_key_is_recorded, the_input_check_accepts_a_well_formed_profile, the_input_check_names_an_unknown_key, a_real_day_is_a_calendar_date, a_missing_leap_day_is_not_a_calendar_date, the_month_length_of_february_2025]).
cp_test_fail_names([a_period_end_is_not_a_bare_atom, a_shortened_citation_key_is_not_recorded, a_missing_leap_day_is_not_true, february_2025_is_not_a_leap_month]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
