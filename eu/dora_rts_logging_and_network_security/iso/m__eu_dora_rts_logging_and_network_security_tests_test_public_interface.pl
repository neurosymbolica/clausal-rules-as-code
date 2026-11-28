% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_logging_and_network_security_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_logging_and_network_security_dora_rts_logging_and_network_security, [rts_logging_and_network_security_duties_required/3, rts_logging_and_network_security_duties_complete/3, rts_logging_and_network_security_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_logging_and_network_security_kernel, [dora_rts_logging_and_network_security_input_problems/2]).
:- use_module(m__eu_dora_rts_logging_and_network_security_queries, [required/1, outstanding/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, wrong_type/1, duplicate_key/1, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0, unsure/0, financial_entity_is_article_16_1_entity/0, financial_entity_is_microenterprise/0, financial_entity_has_ict_systems_supporting_critical_or_important_functions/0, network_connections_encrypted/0, logging_procedures_protocols_and_tools/0, encryption_of_network_connections/0, yearly_network_architecture_review/0, periodic_network_architecture_review/0, six_monthly_firewall_rule_verification/0, information_in_transit_design_basis/0]).
:- use_module(m__eu_dora_rts_logging_and_network_security_fixtures, [dora_rts_logging_and_network_security_profile_for/2]).

test(the_result_atoms_are_exported) :-
    complete,
    incomplete,
    none_outstanding,
    simplified_framework_entity,
    unsure.
test(the_trigger_and_gate_key_atoms_are_exported) :-
    financial_entity_is_article_16_1_entity,
    financial_entity_is_microenterprise,
    financial_entity_has_ict_systems_supporting_critical_or_important_functions,
    network_connections_encrypted.
test(duty_atoms_are_exported) :-
    logging_procedures_protocols_and_tools,
    encryption_of_network_connections,
    yearly_network_architecture_review,
    periodic_network_architecture_review,
    six_monthly_firewall_rule_verification,
    information_in_transit_design_basis.
test(constructors_accept_their_shapes) :-
    required([network_design]),
    outstanding([network_design]),
    indeterminate([financial_entity_is_microenterprise]),
    open_textured(network_connections_encrypted, cite(eu_reg_2024_1774_art_13_e)),
    needs_legal_review(open_textured(network_connections_encrypted, cite(eu_reg_2024_1774_art_13_e)), [inputs_relied_on([])]),
    inputs_relied_on([network_connections_encrypted - unsure]),
    provenance(completeness_after_unsure, [cite(eu_reg_2024_1774_art_13_e)]),
    input_problems([unknown_key(made_up_key)]),
    wrong_type(profile),
    duplicate_key(network_connections_encrypted).
test(the_input_check_yields_one_solution) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Problems, dora_rts_logging_and_network_security_input_problems(Profile, Problems), AllProblems),
    AllProblems == [[]].
test(the_required_query_yields_one_solution) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Result, rts_logging_and_network_security_duties_required(Profile, Result, _), Results),
    Results = [required(Duties)],
    length(Duties, 34).
test(the_completeness_query_yields_one_solution) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Result, rts_logging_and_network_security_duties_complete(Profile, Result, _), Results),
    Results == [complete].
test(the_outstanding_query_yields_one_solution) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Result, rts_logging_and_network_security_duties_outstanding(Profile, Result, _), Results),
    Results == [none_outstanding].
test(status_compounds_carry_no_citations) :-
    dora_rts_logging_and_network_security_profile_for(gate_absent, Profile),
    rts_logging_and_network_security_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), RequiredCitations),
    RequiredCitations == [],
    rts_logging_and_network_security_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), OutstandingCitations),
    OutstandingCitations == [].
test(a_referral_context_is_the_inputs_relied_on_item) :-
    dora_rts_logging_and_network_security_profile_for(unsure_encryption, Profile),
    rts_logging_and_network_security_duties_complete(Profile, needs_legal_review(_, Context), []),
    Context = [inputs_relied_on(Pairs)],
    length(Pairs, 38).
test(a_provenance_item_destructures) :-
    Item = provenance(completeness_after_unsure, [cite(eu_reg_2024_1774_art_13_e)]),
    Item = provenance(Clause, ClauseCitations),
    Clause == completeness_after_unsure,
    ClauseCitations == [cite(eu_reg_2024_1774_art_13_e)].

test(an_empty_outstanding_list_is_not_a_result, fail) :-
    outstanding([]).
test(an_empty_problem_list_is_not_a_status, fail) :-
    input_problems([]).
test(a_referral_context_carries_no_provenance_item, fail) :-
    dora_rts_logging_and_network_security_profile_for(unsure_encryption, Profile),
    rts_logging_and_network_security_duties_complete(Profile, needs_legal_review(_, Context), []),
    Context = [inputs_relied_on(_)|Rest],
    member(provenance(_, _), Rest).

cp_test_names([the_result_atoms_are_exported, the_trigger_and_gate_key_atoms_are_exported, duty_atoms_are_exported, constructors_accept_their_shapes, the_input_check_yields_one_solution, the_required_query_yields_one_solution, the_completeness_query_yields_one_solution, the_outstanding_query_yields_one_solution, status_compounds_carry_no_citations, a_referral_context_is_the_inputs_relied_on_item, a_provenance_item_destructures]).
cp_test_fail_names([an_empty_outstanding_list_is_not_a_result, an_empty_problem_list_is_not_a_status, a_referral_context_carries_no_provenance_item]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
