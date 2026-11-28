% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [dora_rts_continuity_policy_components_status/2, dora_rts_continuity_policy_components_status_values/1, rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_profile_for/2]).

with_value(ProfileKey, Value, ProfileIn, ProfileOut) :-
    maplist(replaced_value(ProfileKey, Value), ProfileIn, ProfileOut).

replaced_value(ProfileKey, Value, attribute(ElementKey, _), attribute(ProfileKey, Value)) :-
    ElementKey == ProfileKey.
replaced_value(ProfileKey, _, attribute(ElementKey, ElementValue), attribute(ElementKey, ElementValue)) :-
    ElementKey \== ProfileKey.

test(the_status_table_has_a_near_miss_atom) :-
    dora_rts_continuity_policy_components_status_values(StatusValues),
    member(complete, StatusValues),
    member(incomplete, StatusValues),
    member(simplified_framework_entity, StatusValues).
test(gate_true_is_simplified_framework) :-
    dora_rts_continuity_policy_components_profile_for(simplified_framework_subject, Profile),
    rts_continuity_policy_components_duties_complete(Profile, simplified_framework_entity, _).
test(gate_false_asks_the_first_always_key) :-
    dora_rts_continuity_policy_components_profile_for(simplified_framework_subject, BaseProfile),
    with_value(financial_entity_is_article_16_1_entity, false, BaseProfile, Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([continuity_policy_describes_objectives]), []).
test(gate_absent_asks_the_gate) :-
    dora_rts_continuity_policy_components_profile_for(gate_absent_subject, Profile),
    rts_continuity_policy_components_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(gate_given_lists_the_duties) :-
    dora_rts_continuity_policy_components_profile_for(gate_absent_subject, BaseProfile),
    rts_continuity_policy_components_duties_required([attribute(financial_entity_is_article_16_1_entity, false)|BaseProfile], required(Duties), _),
    length(Duties, 18).
test(all_performed_is_complete) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_complete, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(one_duty_false_is_incomplete) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_missing, Profile),
    dora_rts_continuity_policy_components_status(Profile, incomplete).
test(false_type_duty_with_failing_condition_is_complete) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_counterparty_duty_false, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(false_type_duty_with_holding_condition_is_incomplete) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_counterparty_duty_false, BaseProfile),
    with_value(dora_entity_type, central_counterparty, BaseProfile, Profile),
    dora_rts_continuity_policy_components_status(Profile, incomplete).
test(central_counterparty_all_performed_is_complete) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_complete, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, none_outstanding, _).
test(central_counterparty_end_of_day_false_is_outstanding) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_end_of_day_not_performed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([central_counterparty_end_of_day_procedures_and_payments]), _).
test(depository_all_performed_is_complete) :-
    dora_rts_continuity_policy_components_profile_for(central_securities_depository_complete, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(depository_recovery_objective_false_is_incomplete) :-
    dora_rts_continuity_policy_components_profile_for(central_securities_depository_recovery_objective_not_performed, Profile),
    dora_rts_continuity_policy_components_status(Profile, incomplete).
test(trading_venue_all_performed_is_complete) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_complete, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(trading_venue_unsure_is_referred) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_data_loss_unsure, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, needs_legal_review(open_textured(trading_venue_data_loss_close_to_zero, cite(eu_reg_2024_1774_art_24_4_b)), _), []).
test(absent_always_key_is_named_before_the_type) :-
    dora_rts_continuity_policy_components_profile_for(type_absent_objectives_absent, Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([continuity_policy_describes_objectives]), []).
test(false_type_duty_makes_the_type_decide) :-
    dora_rts_continuity_policy_components_profile_for(type_absent_type_duty_false, Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([dora_entity_type]), []).
test(malformed_profile_is_refused) :-
    dora_rts_continuity_policy_components_profile_for(malformed_profile_subject, Profile),
    rts_continuity_policy_components_duties_required(Profile, input_problems([_|_]), []).
test(well_formed_near_miss_is_answered) :-
    rts_continuity_policy_components_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], simplified_framework_entity, _).

test(gate_false_is_not_simplified_framework, fail) :-
    dora_rts_continuity_policy_components_profile_for(simplified_framework_subject, BaseProfile),
    with_value(financial_entity_is_article_16_1_entity, false, BaseProfile, Profile),
    rts_continuity_policy_components_duties_complete(Profile, simplified_framework_entity, _).
test(gate_given_does_not_ask_the_gate, fail) :-
    dora_rts_continuity_policy_components_profile_for(gate_absent_subject, BaseProfile),
    rts_continuity_policy_components_duties_required([attribute(financial_entity_is_article_16_1_entity, false)|BaseProfile], indeterminate(_), _).
test(one_duty_false_is_not_complete, fail) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_missing, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(false_type_duty_with_holding_condition_is_not_complete, fail) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_counterparty_duty_false, BaseProfile),
    with_value(dora_entity_type, central_counterparty, BaseProfile, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(central_counterparty_end_of_day_false_is_not_none_outstanding, fail) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_end_of_day_not_performed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, none_outstanding, _).
test(depository_recovery_objective_false_is_not_complete, fail) :-
    dora_rts_continuity_policy_components_profile_for(central_securities_depository_recovery_objective_not_performed, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(trading_venue_unsure_is_not_complete, fail) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_data_loss_unsure, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(absent_always_key_is_not_behind_the_type, fail) :-
    dora_rts_continuity_policy_components_profile_for(type_absent_objectives_absent, Profile),
    rts_continuity_policy_components_duties_complete(Profile, indeterminate([dora_entity_type]), []).
test(well_formed_near_miss_is_not_refused, fail) :-
    rts_continuity_policy_components_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], input_problems(_), _).

cp_test_names([the_status_table_has_a_near_miss_atom, gate_true_is_simplified_framework, gate_false_asks_the_first_always_key, gate_absent_asks_the_gate, gate_given_lists_the_duties, all_performed_is_complete, one_duty_false_is_incomplete, false_type_duty_with_failing_condition_is_complete, false_type_duty_with_holding_condition_is_incomplete, central_counterparty_all_performed_is_complete, central_counterparty_end_of_day_false_is_outstanding, depository_all_performed_is_complete, depository_recovery_objective_false_is_incomplete, trading_venue_all_performed_is_complete, trading_venue_unsure_is_referred, absent_always_key_is_named_before_the_type, false_type_duty_makes_the_type_decide, malformed_profile_is_refused, well_formed_near_miss_is_answered]).
cp_test_fail_names([gate_false_is_not_simplified_framework, gate_given_does_not_ask_the_gate, one_duty_false_is_not_complete, false_type_duty_with_holding_condition_is_not_complete, central_counterparty_end_of_day_false_is_not_none_outstanding, depository_recovery_objective_false_is_not_complete, trading_venue_unsure_is_not_complete, absent_always_key_is_not_behind_the_type, well_formed_near_miss_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
