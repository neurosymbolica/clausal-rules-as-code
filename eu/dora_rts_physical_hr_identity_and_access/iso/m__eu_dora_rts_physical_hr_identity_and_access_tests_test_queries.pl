% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_queries, [dora_rts_physical_hr_identity_and_access_profile_keys/1, dora_rts_physical_hr_identity_and_access_what_if/4, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0, unsure/0, financial_entity_is_article_16_1_entity/0, access_control_policy_contains_segregation_of_duties/0, segregation_of_duties/0, access_control_policy/0, automated_privileged_access_management/0]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_profile_for/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_contract_keys/1]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_physical_hr_identity_and_access_profile_keys(ProfileKeys),
    dora_rts_physical_hr_identity_and_access_contract_keys(ContractKeys),
    ProfileKeys == ContractKeys.
test(profile_keys_start_with_the_gate_and_end_with_the_last_duty_key) :-
    dora_rts_physical_hr_identity_and_access_profile_keys([financial_entity_is_article_16_1_entity|Keys]),
    last(Keys, automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate).
test(the_reexported_input_check_answers) :-
    dora_rts_physical_hr_identity_and_access_input_problems(not_an_attribute_list, [wrong_type(profile)]).
test(what_if_a_duty_turns_false) :-
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile),
    dora_rts_physical_hr_identity_and_access_what_if(Profile, access_control_policy_contains_segregation_of_duties, false, incomplete).
test(what_if_the_false_duty_turns_true) :-
    dora_rts_physical_hr_identity_and_access_profile_for(segregation_of_duties_not_performed, Profile),
    dora_rts_physical_hr_identity_and_access_what_if(Profile, access_control_policy_contains_segregation_of_duties, true, complete).
test(what_if_the_gate_turns_true) :-
    dora_rts_physical_hr_identity_and_access_profile_for(segregation_of_duties_not_performed, Profile),
    dora_rts_physical_hr_identity_and_access_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_the_absent_gate_is_stated) :-
    dora_rts_physical_hr_identity_and_access_profile_for(gate_not_stated, Profile),
    dora_rts_physical_hr_identity_and_access_what_if(Profile, financial_entity_is_article_16_1_entity, false, complete).
test(what_if_a_duty_turns_unsure) :-
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile),
    dora_rts_physical_hr_identity_and_access_what_if(Profile, access_control_policy_contains_segregation_of_duties, unsure, needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), _)).
test(what_if_overrides_every_occurrence_of_a_repeated_key) :-
    dora_rts_physical_hr_identity_and_access_profile_for(repeated_gate_key, Profile),
    dora_rts_physical_hr_identity_and_access_what_if(Profile, financial_entity_is_article_16_1_entity, false, complete).
test(what_if_a_value_outside_its_type_is_an_input_problem) :-
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile),
    dora_rts_physical_hr_identity_and_access_what_if(Profile, access_control_policy_contains_segregation_of_duties, 1, input_problems([wrong_type(access_control_policy_contains_segregation_of_duties)])).
test(what_if_has_one_answer) :-
    dora_rts_physical_hr_identity_and_access_profile_for(every_duty_performed, Profile),
    findall(Status, dora_rts_physical_hr_identity_and_access_what_if(Profile, access_control_policy_contains_segregation_of_duties, false, Status), Statuses),
    Statuses == [incomplete].
test(the_result_atoms_are_served) :-
    complete,
    incomplete,
    none_outstanding,
    simplified_framework_entity,
    unsure.
test(key_and_duty_atoms_are_served) :-
    financial_entity_is_article_16_1_entity,
    access_control_policy_contains_segregation_of_duties,
    segregation_of_duties,
    access_control_policy,
    automated_privileged_access_management.
test(the_result_constructors_build_as_terms) :-
    Terms = [required([segregation_of_duties]), outstanding([segregation_of_duties]), indeterminate([financial_entity_is_article_16_1_entity]), needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), [inputs_relied_on([])]), provenance(clause, []), input_problems([unknown_key(colour), wrong_type(profile), duplicate_key(financial_entity_is_article_16_1_entity)])],
    findall(Name/Arity, (member(Term, Terms), functor(Term, Name, Arity)), Signatures),
    Signatures == [required/1, outstanding/1, indeterminate/1, needs_legal_review/2, provenance/2, input_problems/1].

test(what_if_on_a_non_list_profile_has_no_answer, fail) :-
    dora_rts_physical_hr_identity_and_access_what_if(not_an_attribute_list, financial_entity_is_article_16_1_entity, false, _).

cp_test_names([profile_keys_are_the_contract_keys, profile_keys_start_with_the_gate_and_end_with_the_last_duty_key, the_reexported_input_check_answers, what_if_a_duty_turns_false, what_if_the_false_duty_turns_true, what_if_the_gate_turns_true, what_if_the_absent_gate_is_stated, what_if_a_duty_turns_unsure, what_if_overrides_every_occurrence_of_a_repeated_key, what_if_a_value_outside_its_type_is_an_input_problem, what_if_has_one_answer, the_result_atoms_are_served, key_and_duty_atoms_are_served, the_result_constructors_build_as_terms]).
cp_test_fail_names([what_if_on_a_non_list_profile_has_no_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
