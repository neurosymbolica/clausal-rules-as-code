% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_policies_and_risk_management_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_policies_and_risk_management_dora_rts_policies_and_risk_management, [dora_rts_policies_and_risk_management_status/2, dora_rts_policies_and_risk_management_status_values/1, rts_policies_and_risk_management_duties_required/3, rts_policies_and_risk_management_duties_complete/3, rts_policies_and_risk_management_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_fixtures, [dora_rts_policies_and_risk_management_profile_for/2]).

complete_result(Subject, Result) :-
    dora_rts_policies_and_risk_management_profile_for(Subject, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, Result, _Citations).

outstanding_result(Subject, Result) :-
    dora_rts_policies_and_risk_management_profile_for(Subject, Profile),
    rts_policies_and_risk_management_duties_outstanding(Profile, Result, _Citations).

required_result(Subject, Result) :-
    dora_rts_policies_and_risk_management_profile_for(Subject, Profile),
    rts_policies_and_risk_management_duties_required(Profile, Result, _Citations).

test(the_status_table_has_a_near_miss_atom) :-
    dora_rts_policies_and_risk_management_status_values(StatusValues),
    StatusValues == [complete, incomplete, simplified_framework_entity].
test(all_performed_is_complete) :-
    complete_result(all_performed, complete).
test(one_failing_duty_is_incomplete) :-
    complete_result(one_failing_network_security, incomplete).
test(article_16_1_entity_is_simplified_framework_entity) :-
    required_result(article_16_1_entity, simplified_framework_entity).
test(gate_false_requires_the_duties) :-
    required_result(all_performed, required([_|_])).
test(gate_true_with_failing_duty_is_simplified_framework_entity) :-
    complete_result(gate_true_with_failing_duty, simplified_framework_entity).
test(gate_absent_is_asked_first) :-
    outstanding_result(gate_absent, indeterminate([financial_entity_is_article_16_1_entity])).
test(one_duty_absent_is_indeterminate) :-
    complete_result(one_duty_absent, indeterminate([risk_treatment_procedure_ensures_assessment_of_corrective_actions])).
test(unsure_review_is_referred) :-
    complete_result(unsure_review, needs_legal_review(open_textured(security_policies_reviewed_in_accordance_with_article_6_5, cite(eu_reg_2024_1774_art_2_2_j)), _Context)).
test(absent_before_unsure_names_the_absent_key) :-
    complete_result(absent_before_unsure, indeterminate([risk_treatment_procedure_ensures_assessment_of_corrective_actions])).
test(failing_and_absent_is_incomplete) :-
    complete_result(failing_and_absent, incomplete).
test(failing_and_absent_outstanding_asks_the_absent_key) :-
    outstanding_result(failing_and_absent, indeterminate([size_risk_profile_and_complexity_taken_into_account])).
test(second_paragraph_failing_is_outstanding) :-
    outstanding_result(second_paragraph_failing, outstanding([assessment_of_corrective_actions])).
test(all_performed_is_none_outstanding) :-
    outstanding_result(all_performed, none_outstanding).
test(unsure_gate_is_an_input_problem) :-
    complete_result(unsure_gate, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
test(duplicate_and_unknown_keys_are_input_problems) :-
    required_result(duplicate_and_unknown_keys, input_problems([duplicate_key(security_policies_ensure_security_of_networks), unknown_key(entity_type)])).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_policies_and_risk_management_status(Profile, Other).
test(one_failing_duty_is_not_complete, fail) :-
    complete_result(one_failing_network_security, complete).
test(all_performed_is_not_incomplete, fail) :-
    complete_result(all_performed, incomplete).
test(gate_false_is_not_simplified_framework_entity, fail) :-
    required_result(all_performed, simplified_framework_entity).
test(the_gate_true_requires_no_duty, fail) :-
    required_result(article_16_1_entity, required(_)).
test(gate_true_with_failing_duty_is_not_incomplete, fail) :-
    complete_result(gate_true_with_failing_duty, incomplete).
test(gate_given_is_not_asked, fail) :-
    outstanding_result(all_performed, indeterminate(_)).
test(one_duty_absent_is_not_complete, fail) :-
    complete_result(one_duty_absent, complete).
test(all_performed_is_not_referred, fail) :-
    complete_result(all_performed, needs_legal_review(_, _)).
test(absent_before_unsure_is_not_referred, fail) :-
    complete_result(absent_before_unsure, needs_legal_review(_, _)).
test(failing_and_absent_is_not_indeterminate_in_complete, fail) :-
    complete_result(failing_and_absent, indeterminate(_)).
test(failing_and_absent_outstanding_gives_no_list, fail) :-
    outstanding_result(failing_and_absent, outstanding(_)).
test(second_paragraph_failing_is_not_none_outstanding, fail) :-
    outstanding_result(second_paragraph_failing, none_outstanding).
test(all_performed_has_no_outstanding_list, fail) :-
    outstanding_result(all_performed, outstanding(_)).
test(a_well_formed_profile_has_no_input_problem, fail) :-
    complete_result(all_performed, input_problems(_)).
test(duplicate_key_is_not_also_wrong_type, fail) :-
    required_result(duplicate_and_unknown_keys, input_problems([wrong_type(security_policies_ensure_security_of_networks)|_])).

cp_test_names([the_status_table_has_a_near_miss_atom, all_performed_is_complete, one_failing_duty_is_incomplete, article_16_1_entity_is_simplified_framework_entity, gate_false_requires_the_duties, gate_true_with_failing_duty_is_simplified_framework_entity, gate_absent_is_asked_first, one_duty_absent_is_indeterminate, unsure_review_is_referred, absent_before_unsure_names_the_absent_key, failing_and_absent_is_incomplete, failing_and_absent_outstanding_asks_the_absent_key, second_paragraph_failing_is_outstanding, all_performed_is_none_outstanding, unsure_gate_is_an_input_problem, duplicate_and_unknown_keys_are_input_problems]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, one_failing_duty_is_not_complete, all_performed_is_not_incomplete, gate_false_is_not_simplified_framework_entity, the_gate_true_requires_no_duty, gate_true_with_failing_duty_is_not_incomplete, gate_given_is_not_asked, one_duty_absent_is_not_complete, all_performed_is_not_referred, absent_before_unsure_is_not_referred, failing_and_absent_is_not_indeterminate_in_complete, failing_and_absent_outstanding_gives_no_list, second_paragraph_failing_is_not_none_outstanding, all_performed_has_no_outstanding_list, a_well_formed_profile_has_no_input_problem, duplicate_key_is_not_also_wrong_type]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
