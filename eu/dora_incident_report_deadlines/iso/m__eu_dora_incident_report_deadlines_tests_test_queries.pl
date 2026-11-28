% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_queries, [dora_incident_report_deadlines_profile_keys/1, dora_incident_report_deadlines_what_if/4, entity_excluded_from_weekend_relief/0, competent_authority_decision_notified/0, bank_holidays/0]).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, met/0, not_met/0]).

relief_request(initial_notification_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1)).

in_relief_request(intermediate_report_deadline_met([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 3, 5), 0, 1, date(2025, 3, 10), 11, 0)).

test(profile_keys_are_the_contract_keys) :-
    dora_incident_report_deadlines_profile_keys(ProfileKeys),
    ProfileKeys == [entity_excluded_from_weekend_relief, competent_authority_decision_notified, bank_holidays].
test(the_profile_key_atoms_are_served) :-
    entity_excluded_from_weekend_relief,
    competent_authority_decision_notified,
    bank_holidays.
test(the_result_atoms_are_served) :-
    met,
    not_met.
test(what_if_exclusion_true_keeps_the_saturday_end) :-
    relief_request(Request),
    dora_incident_report_deadlines_what_if(Request, entity_excluded_from_weekend_relief, true, dora_incident_report_deadlines_verdict(Result, _)),
    Result == ends(period_end(date(2025, 3, 8), 0, 1)).
test(what_if_decision_true_keeps_the_saturday_end) :-
    relief_request(Request),
    dora_incident_report_deadlines_what_if(Request, competent_authority_decision_notified, true, dora_incident_report_deadlines_verdict(Result, _)),
    Result == ends(period_end(date(2025, 3, 8), 0, 1)).
test(what_if_a_monday_holiday_moves_to_tuesday) :-
    relief_request(Request),
    dora_incident_report_deadlines_what_if(Request, bank_holidays, [date(2025, 3, 10)], dora_incident_report_deadlines_verdict(Result, _)),
    Result == ends(period_end(date(2025, 3, 11), 12, 0)).
test(what_if_the_same_value_changes_nothing) :-
    relief_request(Request),
    dora_incident_report_deadlines_what_if(Request, bank_holidays, [], HypotheticalVerdict),
    decide_dora_incident_report_deadlines(Request, ActualVerdict),
    HypotheticalVerdict = dora_incident_report_deadlines_verdict(HypotheticalResult, _),
    ActualVerdict = dora_incident_report_deadlines_verdict(ActualResult, _),
    HypotheticalResult == ActualResult.
test(what_if_a_decision_takes_the_relief_away) :-
    in_relief_request(Request),
    dora_incident_report_deadlines_what_if(Request, competent_authority_decision_notified, true, dora_incident_report_deadlines_verdict(Result, _)),
    Result == not_met.
test(what_if_no_decision_keeps_the_relief) :-
    in_relief_request(Request),
    dora_incident_report_deadlines_what_if(Request, competent_authority_decision_notified, false, dora_incident_report_deadlines_verdict(Result, _)),
    Result == met.
test(what_if_adds_an_absent_key) :-
    dora_incident_report_deadlines_what_if(final_report_period_end([], date(2025, 3, 15)), bank_holidays, [], dora_incident_report_deadlines_verdict(Result, _)),
    Result == ends(period_end(date(2025, 4, 15), 24, 0)).
test(what_if_adds_a_bank_holiday) :-
    dora_incident_report_deadlines_what_if(final_report_period_end([], date(2025, 3, 15)), bank_holidays, [date(2025, 4, 15)], dora_incident_report_deadlines_verdict(Result, _)),
    Result == ends(period_end(date(2025, 4, 16), 12, 0)).
test(what_if_replaces_every_duplicate) :-
    dora_incident_report_deadlines_what_if(final_report_period_end([attribute(bank_holidays, []), attribute(bank_holidays, [])], date(2025, 3, 15)), bank_holidays, [], dora_incident_report_deadlines_verdict(Result, _)),
    Result == ends(period_end(date(2025, 4, 15), 24, 0)).
test(what_if_a_bad_value_is_an_input_problem) :-
    dora_incident_report_deadlines_what_if(final_report_period_end([], date(2025, 3, 15)), bank_holidays, maybe, dora_incident_report_deadlines_verdict(Result, Citations)),
    Result == input_problems([wrong_type(bank_holidays)]),
    Citations == [].
test(what_if_an_unknown_key_is_an_input_problem) :-
    dora_incident_report_deadlines_what_if(final_report_period_end([attribute(bank_holidays, [])], date(2025, 3, 15)), colour, red, dora_incident_report_deadlines_verdict(Result, _)),
    Result == input_problems([unknown_key(colour)]).
test(what_if_keeps_an_element_that_is_not_an_attribute) :-
    dora_incident_report_deadlines_what_if(final_report_period_end([foo], date(2025, 3, 15)), bank_holidays, [], dora_incident_report_deadlines_verdict(Result, _)),
    Result == input_problems([wrong_type(profile)]).
test(what_if_has_exactly_one_answer) :-
    relief_request(Request),
    findall(Verdict, dora_incident_report_deadlines_what_if(Request, entity_excluded_from_weekend_relief, true, Verdict), Verdicts),
    length(Verdicts, 1).

test(what_if_on_a_profile_that_is_not_a_list_has_no_answer, fail) :-
    dora_incident_report_deadlines_what_if(final_report_period_end(foo, date(2025, 3, 15)), bank_holidays, [], _).
test(what_if_on_an_unbound_profile_has_no_answer, fail) :-
    dora_incident_report_deadlines_what_if(final_report_period_end(_, date(2025, 3, 15)), bank_holidays, [], _).
test(what_if_on_an_atom_request_has_no_answer, fail) :-
    dora_incident_report_deadlines_what_if(final_report_period_end, bank_holidays, [], _).

cp_test_names([profile_keys_are_the_contract_keys, the_profile_key_atoms_are_served, the_result_atoms_are_served, what_if_exclusion_true_keeps_the_saturday_end, what_if_decision_true_keeps_the_saturday_end, what_if_a_monday_holiday_moves_to_tuesday, what_if_the_same_value_changes_nothing, what_if_a_decision_takes_the_relief_away, what_if_no_decision_keeps_the_relief, what_if_adds_an_absent_key, what_if_adds_a_bank_holiday, what_if_replaces_every_duplicate, what_if_a_bad_value_is_an_input_problem, what_if_an_unknown_key_is_an_input_problem, what_if_keeps_an_element_that_is_not_an_attribute, what_if_has_exactly_one_answer]).
cp_test_fail_names([what_if_on_a_profile_that_is_not_a_list_has_no_answer, what_if_on_an_unbound_profile_has_no_answer, what_if_on_an_atom_request_has_no_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
