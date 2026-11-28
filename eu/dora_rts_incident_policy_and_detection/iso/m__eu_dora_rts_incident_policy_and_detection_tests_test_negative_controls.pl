% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3, dora_rts_incident_policy_and_detection_status_values/1]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_profile_for/2]).

complete_result(Subject, Result) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, Result, _Citations).

outstanding_result(Subject, Result) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, Result, _Citations).

required_result(Subject, Result) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    rts_incident_policy_and_detection_duties_required(Profile, Result, _Citations).

test(the_status_table_holds_the_near_miss_atoms) :-
    dora_rts_incident_policy_and_detection_status_values(StatusValues),
    member(complete, StatusValues),
    member(incomplete, StatusValues),
    member(simplified_framework_entity, StatusValues).
test(complete_positive) :-
    complete_result(all_duties_performed, complete).
test(incomplete_positive) :-
    complete_result(one_duty_not_performed, incomplete).
test(gate_true_positive) :-
    complete_result(article_16_1_entity, simplified_framework_entity).
test(gate_true_required_positive) :-
    required_result(article_16_1_entity, simplified_framework_entity).
test(gate_true_outstanding_positive) :-
    outstanding_result(article_16_1_entity, simplified_framework_entity).
test(gate_absent_positive) :-
    complete_result(gate_absent, indeterminate([financial_entity_is_article_16_1_entity])).
test(gate_absent_required_positive) :-
    required_result(gate_absent, indeterminate([financial_entity_is_article_16_1_entity])).
test(absent_duty_positive) :-
    complete_result(one_duty_absent, indeterminate([alerts_prioritised_within_expected_resolution_time])).
test(absent_duty_outstanding_positive) :-
    outstanding_result(one_duty_absent, indeterminate([alerts_prioritised_within_expected_resolution_time])).
test(false_with_absent_is_incomplete_positive) :-
    complete_result(one_duty_not_performed_others_absent, incomplete).
test(false_with_absent_outstanding_names_absent_key) :-
    outstanding_result(one_duty_not_performed_others_absent, indeterminate([ict_related_incident_policy_developed_documented_and_implemented])).
test(unsure_positive) :-
    complete_result(one_duty_unsure, needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), _Context)).
test(unsure_outstanding_positive) :-
    outstanding_result(one_duty_unsure, needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), _Context)).
test(none_outstanding_positive) :-
    outstanding_result(all_duties_performed, none_outstanding).
test(outstanding_positive) :-
    outstanding_result(one_duty_not_performed, outstanding([consideration_of_criticality_of_affected_services])).
test(required_positive) :-
    required_result(all_duties_performed, required([ict_related_incident_policy|_])).
test(input_problem_positive) :-
    complete_result(gate_given_unsure, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
test(duplicate_and_unknown_positive) :-
    required_result(duplicate_and_unknown_keys, input_problems([duplicate_key(financial_entity_is_article_16_1_entity), unknown_key(entity_size)])).

test(complete_near_miss_one_false_duty_is_not_complete, fail) :-
    complete_result(one_duty_not_performed, complete).
test(incomplete_near_miss_all_true_is_not_incomplete, fail) :-
    complete_result(all_duties_performed, incomplete).
test(gate_false_near_miss_is_not_simplified, fail) :-
    complete_result(all_duties_performed, simplified_framework_entity).
test(gate_true_gives_no_duty_list, fail) :-
    required_result(article_16_1_entity, required(_Duties)).
test(gate_true_outstanding_is_not_none_outstanding, fail) :-
    outstanding_result(article_16_1_entity, none_outstanding).
test(gate_given_near_miss_is_not_indeterminate, fail) :-
    complete_result(all_duties_performed, indeterminate(_MissingKeys)).
test(gate_absent_gives_no_duty_list, fail) :-
    required_result(gate_absent, required(_Duties)).
test(absent_duty_is_not_complete, fail) :-
    complete_result(one_duty_absent, complete).
test(absent_duty_outstanding_is_not_none_outstanding, fail) :-
    outstanding_result(one_duty_absent, none_outstanding).
test(false_with_absent_outstanding_gives_no_list, fail) :-
    outstanding_result(one_duty_not_performed_others_absent, outstanding(_Duties)).
test(true_near_miss_is_not_referred, fail) :-
    complete_result(all_duties_performed, needs_legal_review(_Reason, _Context)).
test(unsure_is_not_none_outstanding, fail) :-
    outstanding_result(one_duty_unsure, none_outstanding).
test(one_false_near_miss_is_not_none_outstanding, fail) :-
    outstanding_result(one_duty_not_performed, none_outstanding).
test(all_true_near_miss_has_no_outstanding_list, fail) :-
    outstanding_result(all_duties_performed, outstanding(_Duties)).
test(required_does_not_shrink_for_a_false_duty, fail) :-
    required_result(one_duty_not_performed, required([ict_related_incident_policy, documentation_of_incident_management_process])).
test(gate_true_near_miss_has_no_input_problem, fail) :-
    complete_result(article_16_1_entity, input_problems(_Problems)).
test(duplicate_is_not_answered_as_required, fail) :-
    required_result(duplicate_and_unknown_keys, required(_Duties)).

cp_test_names([the_status_table_holds_the_near_miss_atoms, complete_positive, incomplete_positive, gate_true_positive, gate_true_required_positive, gate_true_outstanding_positive, gate_absent_positive, gate_absent_required_positive, absent_duty_positive, absent_duty_outstanding_positive, false_with_absent_is_incomplete_positive, false_with_absent_outstanding_names_absent_key, unsure_positive, unsure_outstanding_positive, none_outstanding_positive, outstanding_positive, required_positive, input_problem_positive, duplicate_and_unknown_positive]).
cp_test_fail_names([complete_near_miss_one_false_duty_is_not_complete, incomplete_near_miss_all_true_is_not_incomplete, gate_false_near_miss_is_not_simplified, gate_true_gives_no_duty_list, gate_true_outstanding_is_not_none_outstanding, gate_given_near_miss_is_not_indeterminate, gate_absent_gives_no_duty_list, absent_duty_is_not_complete, absent_duty_outstanding_is_not_none_outstanding, false_with_absent_outstanding_gives_no_list, true_near_miss_is_not_referred, unsure_is_not_none_outstanding, one_false_near_miss_is_not_none_outstanding, all_true_near_miss_has_no_outstanding_list, required_does_not_shrink_for_a_false_duty, gate_true_near_miss_has_no_input_problem, duplicate_is_not_answered_as_required]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
