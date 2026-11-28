% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_tests_test_robustness, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).

test(an_empty_attribute_list_gets_exactly_one_answer) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_profile_that_is_not_a_list_gets_one_non_empty_answer) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems(not_a_profile, Problems), Answers),
    Answers = [[_|_]].
test(an_unknown_key_is_named) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([attribute(not_a_key_of_the_contract, applies)], Problems), Answers),
    Answers = [Problems],
    memberchk(unknown_key(not_a_key_of_the_contract), Problems).
test(a_value_outside_the_type_of_gdpr_applies_is_named) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([attribute(gdpr_applies, outside_the_type)], Problems), Answers),
    Answers = [Problems],
    memberchk(wrong_type(gdpr_applies), Problems).
test(a_value_outside_the_type_of_processing_by_body_acting_on_article_6_1_c_or_e_is_named) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([attribute(processing_by_body_acting_on_article_6_1_c_or_e, outside_the_type)], Problems), Answers),
    Answers = [Problems],
    memberchk(wrong_type(processing_by_body_acting_on_article_6_1_c_or_e), Problems).
test(a_value_outside_the_type_of_subject_matter_relates_only_to_establishment_in_seized_member_state_is_named) :-
    findall(Problems, gdpr_competence_and_lead_authority_input_problems([attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, outside_the_type)], Problems), Answers),
    Answers = [Problems],
    memberchk(wrong_type(subject_matter_relates_only_to_establishment_in_seized_member_state), Problems).

cp_test_names([an_empty_attribute_list_gets_exactly_one_answer, a_profile_that_is_not_a_list_gets_one_non_empty_answer, an_unknown_key_is_named, a_value_outside_the_type_of_gdpr_applies_is_named, a_value_outside_the_type_of_processing_by_body_acting_on_article_6_1_c_or_e_is_named, a_value_outside_the_type_of_subject_matter_relates_only_to_establishment_in_seized_member_state_is_named]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
