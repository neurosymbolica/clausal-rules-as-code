% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_breach_intimation_dpdp_breach_intimation, [dpdp_breach_intimation_status/2, data_principal_intimation/3, board_intimation/3, board_report_period_end/2, intimation_contents/2]).
:- use_module(m__ind_dpdp_breach_intimation_kernel, [dpdp_breach_intimation_input_problems/2]).
:- use_module(m__ind_dpdp_breach_intimation_fixtures, [dpdp_breach_intimation_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    dpdp_breach_intimation_status(Profile, intimation_required).
test(principal_required_with_result_and_citations_bound) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    data_principal_intimation(Profile, required, [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_1)]).
test(board_seventy_two_hours_bound) :-
    dpdp_breach_intimation_profile_for(longer_period_refused, Profile),
    board_intimation(Profile, required_report_within_seventy_two_hours, _).
test(board_longer_period_bound) :-
    dpdp_breach_intimation_profile_for(longer_period_allowed, Profile),
    board_intimation(Profile, required_report_within_longer_period_allowed, _).
test(not_in_force_bound) :-
    dpdp_breach_intimation_profile_for(section_8_6_not_in_force, Profile),
    data_principal_intimation(Profile, not_in_force, [cite(in_dpdp_act_2023_s_8_6)]).
test(period_end_bound) :-
    board_report_period_end(date(2027, 5, 13), date(2027, 5, 16)).
test(contents_bound_list) :-
    intimation_contents(board_initial, [content_item(breach_description_nature_extent_timing_location_likely_impact, cite(in_dpdp_rules_2025_r_7_2_a))]).
test(reordered_keys_give_the_same_answer) :-
    Profile = [attribute(board_allowed_longer_period, false), attribute(is_personal_data_breach, true), attribute(acts_as_data_fiduciary, true), attribute(became_aware_date, date(2027, 5, 13)), attribute(section_8_6_in_force_when_aware, true)],
    findall(Result, data_principal_intimation(Profile, Result, _), Results),
    Results == [required].
test(an_empty_profile_asks_for_the_first_key) :-
    findall(Result - Citations, board_intimation([], Result, Citations), Answers),
    Answers == [indeterminate([section_8_6_in_force_when_aware]) - []].
test(an_unbound_profile_is_wrong_type) :-
    findall(Result - Citations, data_principal_intimation(_, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(a_partial_list_is_not_a_profile) :-
    findall(Problems, dpdp_breach_intimation_input_problems([attribute(acts_as_data_fiduciary, true)|_], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_partial_list_is_wrong_type) :-
    findall(Result - Citations, board_intimation([attribute(section_8_6_in_force_when_aware, true)|_], Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(a_non_attribute_element_is_wrong_type_alone) :-
    dpdp_breach_intimation_input_problems([attribute(severity, high), foo], [wrong_type(profile)]).
test(a_number_key_is_an_unknown_key) :-
    dpdp_breach_intimation_input_problems([attribute(7, true)], [unknown_key(7)]).
test(a_string_date_is_wrong_type) :-
    dpdp_breach_intimation_input_problems([attribute(became_aware_date, '2027-05-13')], [wrong_type(became_aware_date)]).
test(problems_in_contract_order_then_unknown_keys) :-
    dpdp_breach_intimation_input_problems([attribute(severity, high), attribute(board_allowed_longer_period, maybe), attribute(section_8_6_in_force_when_aware, yes), attribute(severity, low)], [wrong_type(section_8_6_in_force_when_aware), wrong_type(board_allowed_longer_period), unknown_key(severity)]).
test(a_duplicate_with_equal_values_is_a_duplicate) :-
    dpdp_breach_intimation_input_problems([attribute(is_personal_data_breach, true), attribute(is_personal_data_breach, true)], [duplicate_key(is_personal_data_breach)]).
test(a_crisp_key_given_unsure_is_refused_by_the_query) :-
    dpdp_breach_intimation_profile_for(crisp_key_given_unsure, Profile),
    findall(Result - Citations, board_intimation(Profile, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(board_allowed_longer_period)]) - []].
test(an_unbound_aware_date_is_wrong_type) :-
    findall(End, board_report_period_end(_, End), Ends),
    Ends == [input_problems([wrong_type(aware_date)])].
test(month_thirteen_is_wrong_type) :-
    board_report_period_end(date(2027, 13, 1), input_problems([wrong_type(aware_date)])).
test(an_atom_aware_date_is_wrong_type) :-
    board_report_period_end(today, input_problems([wrong_type(aware_date)])).
test(a_float_day_is_wrong_type) :-
    board_report_period_end(date(2027, 5, 13.0), input_problems([wrong_type(aware_date)])).

test(the_wrong_bound_status_is_rejected, fail) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    dpdp_breach_intimation_status(Profile, intimation_not_required).
test(principal_required_with_wrong_citations_bound, fail) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    data_principal_intimation(Profile, required, []).
test(board_longer_period_bound_on_a_refusal_is_rejected, fail) :-
    dpdp_breach_intimation_profile_for(longer_period_refused, Profile),
    board_intimation(Profile, required_report_within_longer_period_allowed, _).
test(period_end_wrong_day_bound_is_rejected, fail) :-
    board_report_period_end(date(2027, 5, 13), date(2027, 5, 15)).

cp_test_names([status_holds_with_the_verdict_bound, principal_required_with_result_and_citations_bound, board_seventy_two_hours_bound, board_longer_period_bound, not_in_force_bound, period_end_bound, contents_bound_list, reordered_keys_give_the_same_answer, an_empty_profile_asks_for_the_first_key, an_unbound_profile_is_wrong_type, a_partial_list_is_not_a_profile, a_partial_list_is_wrong_type, a_non_attribute_element_is_wrong_type_alone, a_number_key_is_an_unknown_key, a_string_date_is_wrong_type, problems_in_contract_order_then_unknown_keys, a_duplicate_with_equal_values_is_a_duplicate, a_crisp_key_given_unsure_is_refused_by_the_query, an_unbound_aware_date_is_wrong_type, month_thirteen_is_wrong_type, an_atom_aware_date_is_wrong_type, a_float_day_is_wrong_type]).
cp_test_fail_names([the_wrong_bound_status_is_rejected, principal_required_with_wrong_citations_bound, board_longer_period_bound_on_a_refusal_is_rejected, period_end_wrong_day_bound_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
