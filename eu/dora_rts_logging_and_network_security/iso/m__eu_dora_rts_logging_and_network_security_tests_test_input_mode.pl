% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_logging_and_network_security_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_logging_and_network_security_dora_rts_logging_and_network_security, [rts_logging_and_network_security_duties_required/3, rts_logging_and_network_security_duties_complete/3, rts_logging_and_network_security_duties_outstanding/3, dora_rts_logging_and_network_security_status/2, dora_rts_logging_and_network_security_status_values/1]).
:- use_module(m__eu_dora_rts_logging_and_network_security_kernel, [dora_rts_logging_and_network_security_input_problems/2]).
:- use_module(m__eu_dora_rts_logging_and_network_security_fixtures, [dora_rts_logging_and_network_security_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    dora_rts_logging_and_network_security_status(Profile, complete).
test(incomplete_holds_bound) :-
    dora_rts_logging_and_network_security_profile_for(one_duty_unperformed_large, Profile),
    rts_logging_and_network_security_duties_complete(Profile, incomplete, Citations),
    length(Citations, 35).
test(simplified_framework_entity_holds_bound_in_every_query) :-
    dora_rts_logging_and_network_security_profile_for(article_16_1_entity_with_duties_unperformed, Profile),
    rts_logging_and_network_security_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_logging_and_network_security_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_logging_and_network_security_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(the_gate_question_holds_bound) :-
    dora_rts_logging_and_network_security_profile_for(gate_absent, Profile),
    rts_logging_and_network_security_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(the_outstanding_list_holds_bound) :-
    dora_rts_logging_and_network_security_profile_for(one_duty_unperformed_large, Profile),
    rts_logging_and_network_security_duties_outstanding(Profile, outstanding([encryption_of_network_connections]), [cite(eu_reg_2024_1774_art_13_e)]).
test(the_referral_holds_bound) :-
    dora_rts_logging_and_network_security_profile_for(unsure_encryption, Profile),
    rts_logging_and_network_security_duties_complete(Profile, needs_legal_review(open_textured(network_connections_encrypted, cite(eu_reg_2024_1774_art_13_e)), [inputs_relied_on(_)]), []).
test(none_outstanding_holds_bound) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    rts_logging_and_network_security_duties_outstanding(Profile, none_outstanding, Citations),
    length(Citations, 35).
test(an_unbound_profile_is_refused) :-
    rts_logging_and_network_security_duties_complete(_, Result, Citations),
    Result == input_problems([wrong_type(profile)]),
    Citations == [].
test(an_atom_is_not_a_profile) :-
    dora_rts_logging_and_network_security_input_problems(no_profile, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_a_profile) :-
    dora_rts_logging_and_network_security_input_problems([attribute(network_connections_encrypted, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_key_is_named_as_given) :-
    dora_rts_logging_and_network_security_input_problems([attribute(UnboundKey, true)], Problems),
    Problems == [unknown_key(UnboundKey)].
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_logging_and_network_security_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_logging_and_network_security_input_problems([attribute(SameKey, true), attribute(SameKey, false)], Problems),
    Problems == [unknown_key(SameKey)].
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_rts_logging_and_network_security_input_problems([attribute(network_connections_encrypted, _)], Problems),
    Problems == [wrong_type(network_connections_encrypted)].
test(a_float_is_wrong_type_for_a_fact) :-
    dora_rts_logging_and_network_security_input_problems([attribute(financial_entity_is_microenterprise, 1.0)], Problems),
    Problems == [wrong_type(financial_entity_is_microenterprise)].
test(problems_follow_the_contract_order) :-
    dora_rts_logging_and_network_security_input_problems([attribute(network_connections_encrypted, maybe), attribute(made_up_key, true), attribute(financial_entity_is_article_16_1_entity, unsure), attribute(network_connections_encrypted, false)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity), duplicate_key(network_connections_encrypted), unknown_key(made_up_key)].
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    dora_rts_logging_and_network_security_input_problems(Profile, Problems),
    Problems == [].
test(a_present_duty_key_is_checked_in_the_required_query) :-
    rts_logging_and_network_security_duties_required([attribute(financial_entity_is_article_16_1_entity, true), attribute(network_connections_encrypted, maybe)], Result, Citations),
    Result == input_problems([wrong_type(network_connections_encrypted)]),
    Citations == [].
test(unread_keys_beside_the_gate_are_not_a_problem) :-
    dora_rts_logging_and_network_security_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_microenterprise, true), attribute(network_architecture_and_security_design_reviewed_once_a_year, true)], Problems),
    Problems == [].

test(every_other_bound_status_is_rejected, fail) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    dora_rts_logging_and_network_security_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_logging_and_network_security_status(Profile, Other).
test(an_unperformed_duty_is_not_complete_bound, fail) :-
    dora_rts_logging_and_network_security_profile_for(one_duty_unperformed_large, Profile),
    rts_logging_and_network_security_duties_complete(Profile, complete, _).
test(a_wrong_outstanding_list_is_rejected, fail) :-
    dora_rts_logging_and_network_security_profile_for(one_duty_unperformed_large, Profile),
    rts_logging_and_network_security_duties_outstanding(Profile, outstanding([network_access_controls]), _).

cp_test_names([status_holds_with_the_verdict_bound, incomplete_holds_bound, simplified_framework_entity_holds_bound_in_every_query, the_gate_question_holds_bound, the_outstanding_list_holds_bound, the_referral_holds_bound, none_outstanding_holds_bound, an_unbound_profile_is_refused, an_atom_is_not_a_profile, a_partial_list_is_not_a_profile, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_unbound_value_of_a_contract_key_is_wrong_type, a_float_is_wrong_type_for_a_fact, problems_follow_the_contract_order, a_well_formed_profile_has_no_problem, a_present_duty_key_is_checked_in_the_required_query, unread_keys_beside_the_gate_are_not_a_problem]).
cp_test_fail_names([every_other_bound_status_is_rejected, an_unperformed_duty_is_not_complete_bound, a_wrong_outstanding_list_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
