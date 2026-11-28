% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_logging_and_network_security_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_rts_logging_and_network_security_dora_rts_logging_and_network_security, [decide_dora_rts_logging_and_network_security/2, dora_rts_logging_and_network_security_status/2, rts_logging_and_network_security_duties_required/3, rts_logging_and_network_security_duties_complete/3, rts_logging_and_network_security_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_logging_and_network_security_fixtures, [dora_rts_logging_and_network_security_profile_for/2]).

expected_completeness(all_performed_large, complete).
expected_completeness(one_duty_unperformed_large, incomplete).
expected_completeness(all_performed_microenterprise, complete).
expected_completeness(microenterprise_periodic_review_unperformed, incomplete).
expected_completeness(article_16_1_entity_with_duties_unperformed, simplified_framework_entity).
expected_completeness(non_article_16_1_entity_with_duties_unperformed, incomplete).
expected_completeness(gate_absent, indeterminate([financial_entity_is_article_16_1_entity])).
expected_completeness(both_reviews_unperformed_size_unknown, incomplete).
expected_completeness(one_review_unperformed_size_unknown, indeterminate([financial_entity_is_microenterprise])).
expected_completeness(always_duty_absent_size_unknown, indeterminate([logging_procedures_protocols_and_tools_developed_documented_and_implemented])).
expected_completeness(always_duty_absent_size_decides, indeterminate([financial_entity_is_microenterprise])).
expected_completeness(unsure_encryption_with_logging_unperformed, incomplete).
expected_completeness(critical_systems_verification_unperformed, incomplete).
expected_completeness(no_critical_systems_verification_unperformed, complete).
expected_completeness(malformed_encryption_value, input_problems([wrong_type(network_connections_encrypted)])).

expected_outstanding(all_performed_large, none_outstanding).
expected_outstanding(one_duty_unperformed_large, outstanding([encryption_of_network_connections])).
expected_outstanding(all_performed_microenterprise, none_outstanding).
expected_outstanding(microenterprise_periodic_review_unperformed, outstanding([periodic_network_architecture_review])).
expected_outstanding(article_16_1_entity_with_duties_unperformed, simplified_framework_entity).
expected_outstanding(non_article_16_1_entity_with_duties_unperformed, outstanding([logging_procedures_protocols_and_tools])).
expected_outstanding(gate_absent, indeterminate([financial_entity_is_article_16_1_entity])).
expected_outstanding(both_reviews_unperformed_size_unknown, indeterminate([financial_entity_is_microenterprise])).
expected_outstanding(one_review_unperformed_size_unknown, indeterminate([financial_entity_is_microenterprise])).
expected_outstanding(always_duty_absent_size_unknown, indeterminate([financial_entity_is_microenterprise])).
expected_outstanding(always_duty_absent_size_decides, indeterminate([financial_entity_is_microenterprise])).
expected_outstanding(critical_systems_verification_unperformed, outstanding([six_monthly_firewall_rule_verification])).
expected_outstanding(no_critical_systems_verification_unperformed, none_outstanding).
expected_outstanding(malformed_encryption_value, input_problems([wrong_type(network_connections_encrypted)])).

completeness_results(Subject, Results) :-
    dora_rts_logging_and_network_security_profile_for(Subject, Profile),
    findall(Result, rts_logging_and_network_security_duties_complete(Profile, Result, _), Results).

outstanding_results(Subject, Results) :-
    dora_rts_logging_and_network_security_profile_for(Subject, Profile),
    findall(Result, rts_logging_and_network_security_duties_outstanding(Profile, Result, _), Results).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Status, dora_rts_logging_and_network_security_status(Profile, Status), Statuses),
    Statuses == [complete].
test(the_verdict_carries_a_citation) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    decide_dora_rts_logging_and_network_security(Profile, dora_rts_logging_and_network_security_verdict(complete, [_FirstCitation|_OtherCitations])).
test(every_subject_has_its_one_completeness_answer) :-
    findall(Subject - Results, (expected_completeness(Subject, _), completeness_results(Subject, Results)), Got),
    findall(Subject - [Expected], expected_completeness(Subject, Expected), Want),
    Got == Want.
test(every_subject_has_its_one_outstanding_answer) :-
    findall(Subject - Results, (expected_outstanding(Subject, _), outstanding_results(Subject, Results)), Got),
    findall(Subject - [Expected], expected_outstanding(Subject, Expected), Want),
    Got == Want.
test(the_referral_carries_every_present_pair) :-
    dora_rts_logging_and_network_security_profile_for(unsure_encryption, Profile),
    findall(Result - Citations, rts_logging_and_network_security_duties_complete(Profile, Result, Citations), Answers),
    Answers = [needs_legal_review(Reason, [inputs_relied_on(Pairs)]) - []],
    Reason == open_textured(network_connections_encrypted, cite(eu_reg_2024_1774_art_13_e)),
    length(Pairs, 38),
    Pairs = [financial_entity_is_article_16_1_entity - false|_],
    member(network_connections_encrypted - unsure, Pairs).
test(the_outstanding_query_refers_an_unsure_duty_before_listing) :-
    dora_rts_logging_and_network_security_profile_for(unsure_encryption_with_logging_unperformed, Profile),
    findall(Result, rts_logging_and_network_security_duties_outstanding(Profile, Result, _), Results),
    Results = [needs_legal_review(open_textured(network_connections_encrypted, cite(eu_reg_2024_1774_art_13_e)), _)].
test(outstanding_cites_only_the_outstanding_duties) :-
    dora_rts_logging_and_network_security_profile_for(critical_systems_verification_unperformed, Profile),
    findall(Citations, rts_logging_and_network_security_duties_outstanding(Profile, _, Citations), AllCitations),
    AllCitations == [[cite(eu_reg_2024_1774_art_13)]].
test(required_lists_the_duties_in_duty_order) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Result, rts_logging_and_network_security_duties_required(Profile, Result, _), Results),
    Results = [required(Duties)],
    length(Duties, 34),
    Duties = [logging_procedures_protocols_and_tools, logged_events_retention_and_log_data_security|_],
    last(Duties, information_in_transit_design_basis).
test(required_without_critical_systems_has_thirty_three_duties) :-
    dora_rts_logging_and_network_security_profile_for(no_critical_systems_verification_unperformed, Profile),
    rts_logging_and_network_security_duties_required(Profile, required(Duties), Citations),
    length(Duties, 33),
    length(Citations, 35).
test(required_for_a_microenterprise_has_the_periodic_review) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_microenterprise, Profile),
    rts_logging_and_network_security_duties_required(Profile, required(Duties), _),
    member(periodic_network_architecture_review, Duties).

test(required_for_a_microenterprise_has_no_yearly_review, fail) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_microenterprise, Profile),
    rts_logging_and_network_security_duties_required(Profile, required(Duties), _),
    member(yearly_network_architecture_review, Duties).

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, every_subject_has_its_one_completeness_answer, every_subject_has_its_one_outstanding_answer, the_referral_carries_every_present_pair, the_outstanding_query_refers_an_unsure_duty_before_listing, outstanding_cites_only_the_outstanding_duties, required_lists_the_duties_in_duty_order, required_without_critical_systems_has_thirty_three_duties, required_for_a_microenterprise_has_the_periodic_review]).
cp_test_fail_names([required_for_a_microenterprise_has_no_yearly_review]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
