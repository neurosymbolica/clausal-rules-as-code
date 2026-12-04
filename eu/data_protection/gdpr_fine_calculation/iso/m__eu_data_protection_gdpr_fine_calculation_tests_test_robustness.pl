% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_tests_test_robustness, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_kernel, [gdpr_fine_calculation_input_problems/2]).

test(an_empty_attribute_list_gets_exactly_one_answer) :-
    findall(Problems, gdpr_fine_calculation_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_profile_that_is_not_a_list_gets_one_non_empty_answer) :-
    findall(Problems, gdpr_fine_calculation_input_problems(not_a_profile, Problems), Answers),
    Answers = [[_|_]].
test(an_unknown_key_is_named) :-
    findall(Problems, gdpr_fine_calculation_input_problems([attribute(not_a_key_of_the_contract, true)], Problems), Answers),
    Answers = [Problems],
    memberchk(unknown_key(not_a_key_of_the_contract), Problems).
test(a_value_outside_the_type_of_infringed_provisions_is_named) :-
    findall(Problems, gdpr_fine_calculation_input_problems([attribute(infringed_provisions, outside_the_type)], Problems), Answers),
    Answers = [Problems],
    memberchk(wrong_type(infringed_provisions), Problems).
test(a_value_outside_the_type_of_infringements_concern_same_or_linked_processing_operations_is_named) :-
    findall(Problems, gdpr_fine_calculation_input_problems([attribute(infringements_concern_same_or_linked_processing_operations, outside_the_type)], Problems), Answers),
    Answers = [Problems],
    memberchk(wrong_type(infringements_concern_same_or_linked_processing_operations), Problems).
test(a_value_outside_the_type_of_total_worldwide_annual_turnover_in_euros_is_named) :-
    findall(Problems, gdpr_fine_calculation_input_problems([attribute(total_worldwide_annual_turnover_in_euros, outside_the_type)], Problems), Answers),
    Answers = [Problems],
    memberchk(wrong_type(total_worldwide_annual_turnover_in_euros), Problems).
test(a_value_outside_the_type_of_infringement_seriousness_level_is_named) :-
    findall(Problems, gdpr_fine_calculation_input_problems([attribute(infringement_seriousness_level, outside_the_type)], Problems), Answers),
    Answers = [Problems],
    memberchk(wrong_type(infringement_seriousness_level), Problems).

cp_test_names([an_empty_attribute_list_gets_exactly_one_answer, a_profile_that_is_not_a_list_gets_one_non_empty_answer, an_unknown_key_is_named, a_value_outside_the_type_of_infringed_provisions_is_named, a_value_outside_the_type_of_infringements_concern_same_or_linked_processing_operations_is_named, a_value_outside_the_type_of_total_worldwide_annual_turnover_in_euros_is_named, a_value_outside_the_type_of_infringement_seriousness_level_is_named]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
