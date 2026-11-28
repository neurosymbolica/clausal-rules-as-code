% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_testing_and_recovery_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_dora_rts_continuity_testing_and_recovery, [rts_continuity_testing_and_recovery_duties_required/3, rts_continuity_testing_and_recovery_duties_complete/3, rts_continuity_testing_and_recovery_duties_outstanding/3, dora_rts_continuity_testing_and_recovery_status_values/1]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_kernel, [dora_rts_continuity_testing_and_recovery_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_fixtures, [dora_rts_continuity_testing_and_recovery_profile_for/2]).

complete_result(Subject, Result) :-
    dora_rts_continuity_testing_and_recovery_profile_for(Subject, Profile),
    rts_continuity_testing_and_recovery_duties_complete(Profile, Result, _Citations).

outstanding_result(Subject, Result) :-
    dora_rts_continuity_testing_and_recovery_profile_for(Subject, Profile),
    rts_continuity_testing_and_recovery_duties_outstanding(Profile, Result, _Citations).

required_result(Subject, Result) :-
    dora_rts_continuity_testing_and_recovery_profile_for(Subject, Profile),
    rts_continuity_testing_and_recovery_duties_required(Profile, Result, _Citations).

test(the_status_table_has_a_near_miss_atom) :-
    dora_rts_continuity_testing_and_recovery_status_values(StatusValues),
    member(complete, StatusValues),
    member(incomplete, StatusValues),
    member(simplified_framework_entity, StatusValues).
test(all_duties_performed_is_complete) :-
    complete_result(credit_institution_all_duties_performed, complete).
test(results_not_documented_is_incomplete) :-
    complete_result(credit_institution_test_results_not_documented, incomplete).
test(article_16_1_entity_is_simplified) :-
    complete_result(article_16_1_entity, simplified_framework_entity).
test(gate_absent_asks_for_the_gate) :-
    complete_result(article_16_1_gate_absent, indeterminate([financial_entity_is_article_16_1_entity])).
test(central_counterparty_parties_not_involved_is_incomplete) :-
    complete_result(central_counterparty_parties_not_involved, incomplete).
test(credit_institution_with_that_key_false_is_complete) :-
    complete_result(credit_institution_central_counterparty_key_false, complete).
test(depository_parties_not_involved_is_incomplete) :-
    complete_result(central_securities_depository_parties_not_involved, incomplete).
test(central_counterparty_with_depository_key_false_is_complete) :-
    complete_result(central_counterparty_depository_key_false, complete).
test(larger_entity_without_switchover_is_incomplete) :-
    complete_result(larger_entity_without_switchover, incomplete).
test(microenterprise_without_switchover_is_complete) :-
    complete_result(microenterprise_without_providers, complete).
test(larger_entity_has_the_switchover_duty) :-
    required_result(larger_entity_without_switchover, required(Duties)),
    member(testing_of_switchover_scenarios, Duties).
test(provider_user_without_continuity_measures_is_incomplete) :-
    complete_result(provider_user_without_continuity_measures, incomplete).
test(non_provider_user_without_continuity_measures_is_complete) :-
    complete_result(non_provider_user_without_continuity_measures, complete).
test(trigger_absent_with_a_false_governed_duty_asks_for_the_trigger) :-
    complete_result(provider_use_absent_continuity_measures_false, indeterminate([financial_entity_uses_ict_services_of_ict_third_party_service_providers])).
test(an_applying_duty_key_is_asked_before_the_type) :-
    complete_result(applying_duty_key_absent_entity_type_absent, indeterminate([continuity_testing_takes_into_account_business_impact_analysis_and_ict_risk_assessment])).
test(the_type_is_asked_once_applying_duty_keys_are_present) :-
    complete_result(entity_type_absent_central_counterparty_key_unsure, indeterminate([dora_entity_type])).
test(an_unsure_deciding_judgement_is_referred) :-
    complete_result(alternative_options_unsure, needs_legal_review(_Reason, _Context)).
test(a_failing_duty_decides_before_the_unsure_judgement) :-
    complete_result(alternative_options_unsure_with_failing_duty, incomplete).
test(an_undocumented_result_is_outstanding) :-
    outstanding_result(credit_institution_test_results_not_documented, outstanding([documentation_of_test_results])).
test(all_duties_performed_has_none_outstanding) :-
    outstanding_result(credit_institution_all_duties_performed, none_outstanding).
test(duplicate_and_wrongly_typed_keys_are_problems) :-
    complete_result(duplicate_and_wrongly_typed_keys, input_problems([_|_])).
test(a_well_formed_partial_profile_has_no_problem) :-
    dora_rts_continuity_testing_and_recovery_profile_for(gate_and_size_only, Profile),
    dora_rts_continuity_testing_and_recovery_input_problems(Profile, []).

test(all_duties_performed_is_not_incomplete, fail) :-
    complete_result(credit_institution_all_duties_performed, incomplete).
test(results_not_documented_is_not_complete, fail) :-
    complete_result(credit_institution_test_results_not_documented, complete).
test(gate_false_is_not_simplified, fail) :-
    complete_result(credit_institution_all_duties_performed, simplified_framework_entity).
test(gate_present_does_not_ask, fail) :-
    complete_result(credit_institution_all_duties_performed, indeterminate(_)).
test(credit_institution_with_that_key_false_is_not_incomplete, fail) :-
    complete_result(credit_institution_central_counterparty_key_false, incomplete).
test(central_counterparty_with_depository_key_false_is_not_incomplete, fail) :-
    complete_result(central_counterparty_depository_key_false, incomplete).
test(microenterprise_without_switchover_is_not_incomplete, fail) :-
    complete_result(microenterprise_without_providers, incomplete).
test(microenterprise_has_no_switchover_duty, fail) :-
    required_result(microenterprise_without_providers, required(Duties)),
    member(testing_of_switchover_scenarios, Duties).
test(non_provider_user_without_continuity_measures_is_not_incomplete, fail) :-
    complete_result(non_provider_user_without_continuity_measures, incomplete).
test(trigger_given_does_not_ask, fail) :-
    complete_result(provider_user_without_continuity_measures, indeterminate(_)).
test(the_type_is_not_asked_while_an_applying_duty_key_is_absent, fail) :-
    complete_result(applying_duty_key_absent_entity_type_absent, indeterminate([dora_entity_type])).
test(a_failing_duty_is_not_referred, fail) :-
    complete_result(alternative_options_unsure_with_failing_duty, needs_legal_review(_Reason, _Context)).
test(all_duties_performed_has_no_outstanding_list, fail) :-
    outstanding_result(credit_institution_all_duties_performed, outstanding(_)).
test(a_well_formed_partial_profile_is_not_refused, fail) :-
    complete_result(gate_and_size_only, input_problems(_)).

cp_test_names([the_status_table_has_a_near_miss_atom, all_duties_performed_is_complete, results_not_documented_is_incomplete, article_16_1_entity_is_simplified, gate_absent_asks_for_the_gate, central_counterparty_parties_not_involved_is_incomplete, credit_institution_with_that_key_false_is_complete, depository_parties_not_involved_is_incomplete, central_counterparty_with_depository_key_false_is_complete, larger_entity_without_switchover_is_incomplete, microenterprise_without_switchover_is_complete, larger_entity_has_the_switchover_duty, provider_user_without_continuity_measures_is_incomplete, non_provider_user_without_continuity_measures_is_complete, trigger_absent_with_a_false_governed_duty_asks_for_the_trigger, an_applying_duty_key_is_asked_before_the_type, the_type_is_asked_once_applying_duty_keys_are_present, an_unsure_deciding_judgement_is_referred, a_failing_duty_decides_before_the_unsure_judgement, an_undocumented_result_is_outstanding, all_duties_performed_has_none_outstanding, duplicate_and_wrongly_typed_keys_are_problems, a_well_formed_partial_profile_has_no_problem]).
cp_test_fail_names([all_duties_performed_is_not_incomplete, results_not_documented_is_not_complete, gate_false_is_not_simplified, gate_present_does_not_ask, credit_institution_with_that_key_false_is_not_incomplete, central_counterparty_with_depository_key_false_is_not_incomplete, microenterprise_without_switchover_is_not_incomplete, microenterprise_has_no_switchover_duty, non_provider_user_without_continuity_measures_is_not_incomplete, trigger_given_does_not_ask, the_type_is_not_asked_while_an_applying_duty_key_is_absent, a_failing_duty_is_not_referred, all_duties_performed_has_no_outstanding_list, a_well_formed_partial_profile_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
