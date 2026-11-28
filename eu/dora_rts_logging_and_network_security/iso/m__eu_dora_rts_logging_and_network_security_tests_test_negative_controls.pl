% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_logging_and_network_security_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_logging_and_network_security_dora_rts_logging_and_network_security, [rts_logging_and_network_security_duties_complete/3, rts_logging_and_network_security_duties_outstanding/3, dora_rts_logging_and_network_security_status/2, dora_rts_logging_and_network_security_status_values/1]).
:- use_module(m__eu_dora_rts_logging_and_network_security_fixtures, [dora_rts_logging_and_network_security_profile_for/2]).

completeness_of(Subject, Result) :-
    dora_rts_logging_and_network_security_profile_for(Subject, Profile),
    rts_logging_and_network_security_duties_complete(Profile, Result, _Citations).

outstanding_of(Subject, Result) :-
    dora_rts_logging_and_network_security_profile_for(Subject, Profile),
    rts_logging_and_network_security_duties_outstanding(Profile, Result, _Citations).

test(the_status_table_has_the_near_miss_atoms) :-
    dora_rts_logging_and_network_security_status_values(StatusValues),
    StatusValues == [complete, incomplete, simplified_framework_entity].
test(the_baseline_profile_yields_exactly_one_status) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Status, dora_rts_logging_and_network_security_status(Profile, Status), Statuses),
    Statuses == [complete].
test(all_performed_large_is_complete) :-
    completeness_of(all_performed_large, complete).
test(one_duty_unperformed_large_is_incomplete) :-
    completeness_of(one_duty_unperformed_large, incomplete).
test(all_performed_microenterprise_is_complete) :-
    completeness_of(all_performed_microenterprise, complete).
test(microenterprise_periodic_review_unperformed_is_incomplete) :-
    completeness_of(microenterprise_periodic_review_unperformed, incomplete).
test(article_16_1_entity_is_simplified_framework_entity) :-
    completeness_of(article_16_1_entity_with_duties_unperformed, simplified_framework_entity).
test(non_article_16_1_entity_is_incomplete) :-
    completeness_of(non_article_16_1_entity_with_duties_unperformed, incomplete).
test(gate_absent_asks_for_the_gate) :-
    completeness_of(gate_absent, indeterminate([financial_entity_is_article_16_1_entity])).
test(both_reviews_unperformed_is_incomplete) :-
    completeness_of(both_reviews_unperformed_size_unknown, incomplete).
test(one_review_unperformed_asks_for_the_size) :-
    completeness_of(one_review_unperformed_size_unknown, indeterminate([financial_entity_is_microenterprise])).
test(an_absent_always_duty_is_named_before_the_size) :-
    completeness_of(always_duty_absent_size_unknown, indeterminate([logging_procedures_protocols_and_tools_developed_documented_and_implemented])).
test(the_size_is_named_when_it_decides_alone) :-
    completeness_of(always_duty_absent_size_decides, indeterminate([financial_entity_is_microenterprise])).
test(unsure_encryption_is_referred) :-
    completeness_of(unsure_encryption, needs_legal_review(open_textured(network_connections_encrypted, cite(eu_reg_2024_1774_art_13_e)), _)).
test(a_false_duty_decides_before_the_referral) :-
    completeness_of(unsure_encryption_with_logging_unperformed, incomplete).
test(critical_systems_verification_unperformed_is_incomplete) :-
    completeness_of(critical_systems_verification_unperformed, incomplete).
test(no_critical_systems_verification_unperformed_is_complete) :-
    completeness_of(no_critical_systems_verification_unperformed, complete).
test(malformed_encryption_value_is_an_input_problem) :-
    completeness_of(malformed_encryption_value, input_problems([wrong_type(network_connections_encrypted)])).
test(all_performed_large_has_none_outstanding) :-
    outstanding_of(all_performed_large, none_outstanding).
test(one_duty_unperformed_large_has_one_outstanding) :-
    outstanding_of(one_duty_unperformed_large, outstanding([encryption_of_network_connections])).
test(a_false_key_does_not_end_the_outstanding_query) :-
    outstanding_of(both_reviews_unperformed_size_unknown, indeterminate([financial_entity_is_microenterprise])).

test(all_performed_large_is_not_incomplete, fail) :-
    completeness_of(all_performed_large, incomplete).
test(one_duty_unperformed_large_is_not_complete, fail) :-
    completeness_of(one_duty_unperformed_large, complete).
test(microenterprise_periodic_review_unperformed_is_not_complete, fail) :-
    completeness_of(microenterprise_periodic_review_unperformed, complete).
test(article_16_1_entity_is_not_incomplete, fail) :-
    completeness_of(article_16_1_entity_with_duties_unperformed, incomplete).
test(non_article_16_1_entity_is_not_simplified_framework_entity, fail) :-
    completeness_of(non_article_16_1_entity_with_duties_unperformed, simplified_framework_entity).
test(gate_absent_is_not_complete, fail) :-
    completeness_of(gate_absent, complete).
test(one_review_unperformed_is_not_incomplete, fail) :-
    completeness_of(one_review_unperformed_size_unknown, incomplete).
test(the_size_is_not_named_while_behind, fail) :-
    completeness_of(always_duty_absent_size_unknown, indeterminate([financial_entity_is_microenterprise])).
test(the_always_duty_is_not_named_when_the_size_decides, fail) :-
    completeness_of(always_duty_absent_size_decides, indeterminate([logging_procedures_protocols_and_tools_developed_documented_and_implemented])).
test(a_false_duty_leaves_no_referral, fail) :-
    completeness_of(unsure_encryption_with_logging_unperformed, needs_legal_review(_, _)).
test(no_critical_systems_verification_unperformed_is_not_incomplete, fail) :-
    completeness_of(no_critical_systems_verification_unperformed, incomplete).
test(malformed_encryption_value_is_not_referred, fail) :-
    completeness_of(malformed_encryption_value, needs_legal_review(_, _)).
test(unsure_encryption_is_not_an_input_problem, fail) :-
    completeness_of(unsure_encryption, input_problems(_)).
test(one_duty_unperformed_large_has_some_outstanding, fail) :-
    outstanding_of(one_duty_unperformed_large, none_outstanding).
test(both_reviews_unperformed_gives_no_list_yet, fail) :-
    outstanding_of(both_reviews_unperformed_size_unknown, outstanding(_)).

cp_test_names([the_status_table_has_the_near_miss_atoms, the_baseline_profile_yields_exactly_one_status, all_performed_large_is_complete, one_duty_unperformed_large_is_incomplete, all_performed_microenterprise_is_complete, microenterprise_periodic_review_unperformed_is_incomplete, article_16_1_entity_is_simplified_framework_entity, non_article_16_1_entity_is_incomplete, gate_absent_asks_for_the_gate, both_reviews_unperformed_is_incomplete, one_review_unperformed_asks_for_the_size, an_absent_always_duty_is_named_before_the_size, the_size_is_named_when_it_decides_alone, unsure_encryption_is_referred, a_false_duty_decides_before_the_referral, critical_systems_verification_unperformed_is_incomplete, no_critical_systems_verification_unperformed_is_complete, malformed_encryption_value_is_an_input_problem, all_performed_large_has_none_outstanding, one_duty_unperformed_large_has_one_outstanding, a_false_key_does_not_end_the_outstanding_query]).
cp_test_fail_names([all_performed_large_is_not_incomplete, one_duty_unperformed_large_is_not_complete, microenterprise_periodic_review_unperformed_is_not_complete, article_16_1_entity_is_not_incomplete, non_article_16_1_entity_is_not_simplified_framework_entity, gate_absent_is_not_complete, one_review_unperformed_is_not_incomplete, the_size_is_not_named_while_behind, the_always_duty_is_not_named_when_the_size_decides, a_false_duty_leaves_no_referral, no_critical_systems_verification_unperformed_is_not_incomplete, malformed_encryption_value_is_not_referred, unsure_encryption_is_not_an_input_problem, one_duty_unperformed_large_has_some_outstanding, both_reviews_unperformed_gives_no_list_yet]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
