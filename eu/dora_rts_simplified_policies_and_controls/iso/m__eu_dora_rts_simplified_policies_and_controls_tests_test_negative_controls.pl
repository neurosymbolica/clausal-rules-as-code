% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_policies_and_controls_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_dora_rts_simplified_policies_and_controls, [simplified_policies_and_controls_duties_required/3, simplified_policies_and_controls_duties_outstanding/3, dora_rts_simplified_policies_and_controls_status/2, dora_rts_simplified_policies_and_controls_status_values/1]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_fixtures, [dora_rts_simplified_policies_and_controls_profile_for/2]).

status_of(Subject, Status) :-
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    dora_rts_simplified_policies_and_controls_status(Profile, Status).

outstanding_of(Subject, Result) :-
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    simplified_policies_and_controls_duties_outstanding(Profile, Result, _).

required_of(Subject, Result) :-
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    simplified_policies_and_controls_duties_required(Profile, Result, _).

test(complete_is_a_table_atom) :-
    dora_rts_simplified_policies_and_controls_status_values(StatusValues),
    member(complete, StatusValues).
test(incomplete_is_a_table_atom) :-
    dora_rts_simplified_policies_and_controls_status_values(StatusValues),
    member(incomplete, StatusValues).
test(not_article_16_1_entity_is_a_table_atom) :-
    dora_rts_simplified_policies_and_controls_status_values(StatusValues),
    member(not_article_16_1_entity, StatusValues).
test(all_performed_is_complete) :-
    status_of(all_duties_performed, complete).
test(one_duty_not_performed_is_incomplete) :-
    status_of(one_duty_not_performed, incomplete).
test(gate_false_is_not_an_article_16_1_entity) :-
    status_of(article_16_1_entity_false, not_article_16_1_entity).
test(gate_not_stated_asks_the_gate) :-
    status_of(gate_not_stated, indeterminate([financial_entity_is_article_16_1_entity])).
test(gate_is_asked_before_a_false_duty) :-
    status_of(gate_not_stated_with_duty_not_performed, indeterminate([financial_entity_is_article_16_1_entity])).
test(one_duty_not_stated_asks_it) :-
    status_of(one_duty_not_stated, indeterminate([user_accountability_ensured])).
test(one_duty_unsure_refers) :-
    status_of(one_duty_unsure, needs_legal_review(open_textured(premises_and_data_centres_protected, cite(eu_reg_2024_1774_art_32_2)), _)).
test(absent_key_named_before_unsure) :-
    status_of(unsure_with_later_duty_not_stated, indeterminate([teleworking_and_private_device_measures_implemented])).
test(false_duty_decides_before_unsure) :-
    status_of(duty_not_performed_and_duty_unsure, incomplete).
test(microenterprise_key_is_refused) :-
    status_of(microenterprise_key_given, input_problems([unknown_key(financial_entity_is_microenterprise)])).
test(gate_given_twice_is_refused) :-
    status_of(gate_given_twice, input_problems([duplicate_key(financial_entity_is_article_16_1_entity)])).
test(gate_unsure_is_refused) :-
    status_of(gate_unsure, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
test(not_an_attribute_list_is_refused) :-
    status_of(not_an_attribute_list, input_problems([wrong_type(profile)])).
test(gate_true_requires_the_duties) :-
    required_of(all_duties_performed, required(_)).
test(two_failing_duties_are_outstanding) :-
    outstanding_of(two_duties_not_performed, outstanding([protection_of_premises_and_data_centres, secure_data_deletion])).
test(all_performed_has_none_outstanding) :-
    outstanding_of(all_duties_performed, none_outstanding).
test(outstanding_refers_past_a_false_duty) :-
    outstanding_of(duty_not_performed_and_duty_unsure, needs_legal_review(open_textured(user_accountability_ensured, cite(eu_reg_2024_1774_art_33)), _)).

test(one_duty_not_performed_is_not_complete, fail) :-
    status_of(one_duty_not_performed, complete).
test(all_performed_is_not_incomplete, fail) :-
    status_of(all_duties_performed, incomplete).
test(gate_true_is_an_article_16_1_entity, fail) :-
    status_of(all_duties_performed, not_article_16_1_entity).
test(gate_stated_is_not_asked, fail) :-
    status_of(all_duties_performed, indeterminate(_)).
test(gate_absent_does_not_give_incomplete, fail) :-
    status_of(gate_not_stated_with_duty_not_performed, incomplete).
test(one_duty_not_stated_is_not_complete, fail) :-
    status_of(one_duty_not_stated, complete).
test(performed_duty_does_not_refer, fail) :-
    status_of(all_duties_performed, needs_legal_review(_, _)).
test(absent_key_before_unsure_does_not_refer, fail) :-
    status_of(unsure_with_later_duty_not_stated, needs_legal_review(_, _)).
test(false_duty_before_unsure_does_not_refer, fail) :-
    status_of(duty_not_performed_and_duty_unsure, needs_legal_review(_, _)).
test(microenterprise_key_is_not_complete, fail) :-
    status_of(microenterprise_key_given, complete).
test(gate_given_twice_is_not_complete, fail) :-
    status_of(gate_given_twice, complete).
test(gate_unsure_is_not_referred, fail) :-
    status_of(gate_unsure, needs_legal_review(_, _)).
test(gate_false_requires_no_duty, fail) :-
    required_of(article_16_1_entity_false, required(_)).
test(all_performed_has_no_outstanding_list, fail) :-
    outstanding_of(all_duties_performed, outstanding(_)).
test(one_failing_duty_is_not_none_outstanding, fail) :-
    outstanding_of(one_duty_not_performed, none_outstanding).
test(outstanding_does_not_list_before_every_duty_is_known, fail) :-
    outstanding_of(duty_not_performed_and_duty_unsure, outstanding(_)).

cp_test_names([complete_is_a_table_atom, incomplete_is_a_table_atom, not_article_16_1_entity_is_a_table_atom, all_performed_is_complete, one_duty_not_performed_is_incomplete, gate_false_is_not_an_article_16_1_entity, gate_not_stated_asks_the_gate, gate_is_asked_before_a_false_duty, one_duty_not_stated_asks_it, one_duty_unsure_refers, absent_key_named_before_unsure, false_duty_decides_before_unsure, microenterprise_key_is_refused, gate_given_twice_is_refused, gate_unsure_is_refused, not_an_attribute_list_is_refused, gate_true_requires_the_duties, two_failing_duties_are_outstanding, all_performed_has_none_outstanding, outstanding_refers_past_a_false_duty]).
cp_test_fail_names([one_duty_not_performed_is_not_complete, all_performed_is_not_incomplete, gate_true_is_an_article_16_1_entity, gate_stated_is_not_asked, gate_absent_does_not_give_incomplete, one_duty_not_stated_is_not_complete, performed_duty_does_not_refer, absent_key_before_unsure_does_not_refer, false_duty_before_unsure_does_not_refer, microenterprise_key_is_not_complete, gate_given_twice_is_not_complete, gate_unsure_is_not_referred, gate_false_requires_no_duty, all_performed_has_no_outstanding_list, one_failing_duty_is_not_none_outstanding, outstanding_does_not_list_before_every_duty_is_known]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
