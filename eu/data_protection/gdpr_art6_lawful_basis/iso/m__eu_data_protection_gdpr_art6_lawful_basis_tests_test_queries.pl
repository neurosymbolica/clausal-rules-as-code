% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_art6_lawful_basis_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_queries, [gdpr_art6_lawful_basis_profile_keys/1, gdpr_art6_lawful_basis_what_if/4, eligible/0, ineligible/0, purpose_compatible/0, purpose_not_compatible/0, compatibility_test_not_engaged/0, compatibility_not_ascertained/0]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_kernel, [gdpr_art6_lawful_basis_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_gdpr_art6_lawful_basis, [lawful_basis_status/4, gdpr_art6_lawful_basis_status/2, gdpr_art6_lawful_basis_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_fixtures, [gdpr_art6_lawful_basis_profile_for/2, gdpr_art6_lawful_basis_assess/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_art6_lawful_basis_profile_keys(ProfileKeys),
    ProfileKeys == [basis_claimed, consent_given_and_conditions_met, contract_necessary, legal_obligation_necessary, legal_obligation_laid_down_by_law, vital_interests_necessary, public_interest_task_necessary, public_interest_task_laid_down_by_law, processing_by_public_authority_in_its_tasks, legitimate_interests_pursued, interests_overridden, child_data_subject, special_category, new_purpose_processing, compatible_purpose, link_between_purposes_taken_into_account, collection_context_taken_into_account, nature_of_data_taken_into_account, possible_consequences_taken_into_account, appropriate_safeguards_taken_into_account].
test(eligibility_query_answers_once) :-
    gdpr_art6_lawful_basis_profile_for(todo_baseline_subject, Profile),
    findall(Result, lawful_basis_status(Profile, Result, _, _), Results),
    Results == [eligible].
test(status_query_projects_the_functor) :-
    gdpr_art6_lawful_basis_profile_for(unsure_contract_necessity, Profile),
    findall(Status, gdpr_art6_lawful_basis_status(Profile, Status), Statuses),
    Statuses == [needs_legal_review].
test(status_query_of_an_input_problem) :-
    gdpr_art6_lawful_basis_profile_for(duplicate_key_profile, Profile),
    gdpr_art6_lawful_basis_status(Profile, input_problems).
test(justification_rows_carry_their_citation) :-
    gdpr_art6_lawful_basis_profile_for(legitimate_interests_claimed_not_overridden, Profile),
    gdpr_art6_lawful_basis_checklist(Profile, Items),
    Items == [item(way_f, met, cite(eu_reg_2016_679_art_6_1_f))].
test(justification_of_an_input_problem) :-
    gdpr_art6_lawful_basis_profile_for(unknown_key_profile, Profile),
    gdpr_art6_lawful_basis_checklist(Profile, [item(input_check, unmet(input_problems([unknown_key(colour)])), cite(eu_reg_2016_679_art_6_1))]).
test(the_fixture_wrapper_assesses) :-
    gdpr_art6_lawful_basis_assess(contract_claimed_not_necessary, gdpr_art6_lawful_basis_verdict(ineligible, _)).
test(what_if_a_stated_necessity_makes_the_empty_profile_eligible) :-
    gdpr_art6_lawful_basis_what_if([], contract_necessary, true, Status),
    Status == eligible.
test(what_if_a_claimed_consent_refers_the_statement) :-
    gdpr_art6_lawful_basis_what_if([], basis_claimed, consent, Status),
    Status == needs_legal_review.
test(what_if_an_unread_key_keeps_the_baseline_eligible) :-
    gdpr_art6_lawful_basis_profile_for(todo_baseline_subject, Profile),
    gdpr_art6_lawful_basis_what_if(Profile, vital_interests_necessary, false, Status),
    Status == eligible.
test(what_if_a_wrong_value_answers_with_input_problems) :-
    gdpr_art6_lawful_basis_what_if([], new_purpose_processing, unsure, Status),
    Status == input_problems.
test(the_re_exported_input_check_answers) :-
    gdpr_art6_lawful_basis_input_problems([attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(the_result_atoms_are_defined) :-
    eligible,
    ineligible,
    purpose_compatible,
    purpose_not_compatible,
    compatibility_test_not_engaged,
    compatibility_not_ascertained.

cp_test_names([profile_keys_are_the_contract_keys, eligibility_query_answers_once, status_query_projects_the_functor, status_query_of_an_input_problem, justification_rows_carry_their_citation, justification_of_an_input_problem, the_fixture_wrapper_assesses, what_if_a_stated_necessity_makes_the_empty_profile_eligible, what_if_a_claimed_consent_refers_the_statement, what_if_an_unread_key_keeps_the_baseline_eligible, what_if_a_wrong_value_answers_with_input_problems, the_re_exported_input_check_answers, the_result_atoms_are_defined]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
