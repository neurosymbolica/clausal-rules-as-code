% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_compensation_and_liability_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_gdpr_compensation_and_liability, [compensation_liability/4]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_queries, [gdpr_compensation_and_liability_profile_keys/1, gdpr_compensation_and_liability_what_if/4, indeterminate/1, input_problems/1, outside_fact/2, attested/2, attestation/4]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_kernel, [gdpr_compensation_and_liability_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_gdpr_compensation_and_liability, [gdpr_compensation_and_liability_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_fixtures, [gdpr_compensation_and_liability_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_compensation_and_liability_profile_keys(ProfileKeys),
    ProfileKeys == [party_role, involved_in_the_processing, processor_breached_obligations_directed_to_processors, processor_acted_outside_or_contrary_to_lawful_instructions, damage_suffered, infringement_of_the_regulation_occurred, damage_resulted_from_the_infringement, not_in_any_way_responsible_for_the_event].
test(the_reexported_query_answers) :-
    gdpr_compensation_and_liability_profile_for(controller_exempt, Profile),
    compensation_liability(Profile, exempt_from_liability, _Basis, _Citations).
test(the_reexported_input_check_answers) :-
    gdpr_compensation_and_liability_profile_for(input_wrong_type_crisp, Profile),
    gdpr_compensation_and_liability_input_problems(Profile, [wrong_type(involved_in_the_processing)]).
test(the_checklist_names_the_open_exemption) :-
    gdpr_compensation_and_liability_profile_for(inside_statement_absent, Profile),
    gdpr_compensation_and_liability_checklist(Profile, Items),
    member(item(no_exemption, cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), cite(eu_reg_2016_679_art_82_3)), Items).
test(the_checklist_marks_an_outside_caller) :-
    gdpr_compensation_and_liability_profile_for(controller_not_involved, Profile),
    gdpr_compensation_and_liability_checklist(Profile, Items),
    member(item(liability_limb, unmet(outside_article_82_2), cite(eu_reg_2016_679_art_82_2)), Items).
test(what_if_the_statement_is_attested_true) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    gdpr_compensation_and_liability_what_if(Profile, not_in_any_way_responsible_for_the_event, attested(true, attestation(host, moment, reason, none)), exempt_from_liability).
test(what_if_the_statement_is_supplied) :-
    gdpr_compensation_and_liability_profile_for(inside_statement_absent, Profile),
    gdpr_compensation_and_liability_what_if(Profile, not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)), liable_for_damage).
test(what_if_the_controller_was_not_involved) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    gdpr_compensation_and_liability_what_if(Profile, involved_in_the_processing, false, not_liable_for_damage).
test(what_if_a_judgement_turns_false) :-
    gdpr_compensation_and_liability_profile_for(inside_unsure, Profile),
    gdpr_compensation_and_liability_what_if(Profile, damage_suffered, false, right_not_established).
test(what_if_replaces_every_duplicate) :-
    gdpr_compensation_and_liability_profile_for(input_duplicate_key, Profile),
    gdpr_compensation_and_liability_what_if(Profile, damage_suffered, true, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), _Context)).
test(what_if_a_wrong_value_is_an_input_problem) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    gdpr_compensation_and_liability_what_if(Profile, involved_in_the_processing, unsure, input_problems([wrong_type(involved_in_the_processing)])).
test(what_if_gives_one_answer) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    findall(Status, gdpr_compensation_and_liability_what_if(Profile, damage_suffered, unsure, Status), Statuses),
    Statuses == [needs_legal_review(open_textured(damage_suffered, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on([damage_suffered - unsure, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true])])].
test(indeterminate_names_a_key) :-
    indeterminate([party_role]).
test(input_problems_lists_a_problem) :-
    input_problems([unknown_key(colour)]).
test(an_outside_fact_carries_an_attestation) :-
    outside_fact(not_in_any_way_responsible_for_the_event, attested(true, attestation(host, moment, reason, none))),
    attested(true, attestation(host, moment, reason, none)),
    attestation(host, moment, reason, none).

test(what_if_the_statement_is_supplied_is_no_longer_referred, fail) :-
    gdpr_compensation_and_liability_profile_for(inside_statement_absent, Profile),
    gdpr_compensation_and_liability_what_if(Profile, not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)), needs_legal_review(_, _)).
test(indeterminate_never_names_no_key, fail) :-
    indeterminate([]).
test(input_problems_is_never_empty, fail) :-
    input_problems([]).
test(an_attestation_with_an_unbound_argument_is_not_one, fail) :-
    attestation(_By, moment, reason, none).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_query_answers, the_reexported_input_check_answers, the_checklist_names_the_open_exemption, the_checklist_marks_an_outside_caller, what_if_the_statement_is_attested_true, what_if_the_statement_is_supplied, what_if_the_controller_was_not_involved, what_if_a_judgement_turns_false, what_if_replaces_every_duplicate, what_if_a_wrong_value_is_an_input_problem, what_if_gives_one_answer, indeterminate_names_a_key, input_problems_lists_a_problem, an_outside_fact_carries_an_attestation]).
cp_test_fail_names([what_if_the_statement_is_supplied_is_no_longer_referred, indeterminate_never_names_no_key, input_problems_is_never_empty, an_attestation_with_an_unbound_argument_is_not_one]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
