% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3, dora_rts_continuity_policy_components_status/2, dora_rts_continuity_policy_components_status_values/1]).
:- use_module(m__eu_dora_rts_continuity_policy_components_kernel, [dora_rts_continuity_policy_components_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_queries, [dora_rts_continuity_policy_components_what_if/4]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_profile_for/2]).

replace_attribute(Profile, Key, Value, NewProfile) :-
    exclude(attribute_has_key(Key), Profile, OtherAttributes),
    append(OtherAttributes, [attribute(Key, Value)], NewProfile).

attribute_has_key(Key, attribute(ElementKey, _)) :-
    ElementKey == Key.

test(the_status_table_holds_the_three_final_atoms) :-
    dora_rts_continuity_policy_components_status_values(StatusValues),
    clausal_msort(StatusValues, [complete, incomplete, simplified_framework_entity]).
test(complete_route_positive) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(complete_route_near_miss_is_incomplete) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_not_in_place, Profile),
    dora_rts_continuity_policy_components_status(Profile, incomplete).
test(gate_route_positive) :-
    dora_rts_continuity_policy_components_profile_for(article_16_1_entity, Profile),
    dora_rts_continuity_policy_components_status(Profile, simplified_framework_entity).
test(gate_route_near_miss_asks_for_the_gate) :-
    dora_rts_continuity_policy_components_profile_for(article_16_1_question_unanswered, Profile),
    dora_rts_continuity_policy_components_status(Profile, indeterminate([financial_entity_is_article_16_1_entity])).
test(gate_false_lets_the_failing_duty_decide) :-
    dora_rts_continuity_policy_components_profile_for(article_16_1_entity, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, financial_entity_is_article_16_1_entity, false, incomplete).
test(type_route_positive_end_of_day_false_binds_a_central_counterparty) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_end_of_day_not_completed, Profile),
    dora_rts_continuity_policy_components_status(Profile, incomplete).
test(type_route_near_miss_credit_institution_is_complete) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_end_of_day_not_completed, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, dora_entity_type, credit_institution, complete).
test(required_route_positive_central_counterparty_has_end_of_day) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_required(Profile, required(DutyAtoms), _),
    member(central_counterparty_end_of_day_procedures_and_payments, DutyAtoms).
test(required_route_type_absent_asks_for_the_type) :-
    dora_rts_continuity_policy_components_profile_for(type_absent_always_duties_performed, Profile),
    rts_continuity_policy_components_duties_required(Profile, indeterminate([dora_entity_type]), []).
test(referral_route_positive) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_objectives_unsure, Profile),
    dora_rts_continuity_policy_components_status(Profile, needs_legal_review(open_textured(continuity_policy_describes_objectives, cite(eu_reg_2024_1774_art_24_1_a_i)), _)).
test(referral_route_near_miss_is_complete) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_objectives_unsure, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, continuity_policy_describes_objectives, true, complete).
test(a_false_duty_beats_an_unsure_one_in_complete) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_objectives_unsure, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, crisis_communication_plans_in_place, false, incomplete).
test(an_unsure_duty_beats_a_false_one_in_outstanding) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_objectives_unsure, BaseProfile),
    replace_attribute(BaseProfile, crisis_communication_plans_in_place, false, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, needs_legal_review(open_textured(continuity_policy_describes_objectives, cite(eu_reg_2024_1774_art_24_1_a_i)), _), []).
test(missing_key_route_positive_always_key_first) :-
    dora_rts_continuity_policy_components_profile_for(always_duty_absent_type_absent, Profile),
    dora_rts_continuity_policy_components_status(Profile, indeterminate([continuity_policy_describes_objectives])).
test(missing_key_route_near_miss_false_type_key_puts_the_type_first) :-
    dora_rts_continuity_policy_components_profile_for(always_duty_absent_type_absent, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, trading_venue_data_loss_close_to_zero, false, indeterminate([dora_entity_type])).
test(outstanding_still_asks_for_the_always_key) :-
    dora_rts_continuity_policy_components_profile_for(type_absent_with_trading_venue_key_false, BaseProfile),
    exclude(attribute_has_key(continuity_policy_describes_objectives), BaseProfile, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, indeterminate([dora_entity_type]), []).
test(outstanding_route_positive) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_data_loss_not_close_to_zero, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([trading_venue_data_loss]), _).
test(outstanding_route_near_miss_is_none_outstanding) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, none_outstanding, _).
test(input_route_positive) :-
    dora_rts_continuity_policy_components_profile_for(unsure_gate, Profile),
    rts_continuity_policy_components_duties_complete(Profile, input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(input_route_near_miss_has_no_problem) :-
    dora_rts_continuity_policy_components_profile_for(unsure_gate, BaseProfile),
    replace_attribute(BaseProfile, financial_entity_is_article_16_1_entity, false, Profile),
    dora_rts_continuity_policy_components_input_problems(Profile, []).

test(complete_route_near_miss_is_not_complete, fail) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_not_in_place, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(gate_route_near_miss_is_not_simplified_framework_entity, fail) :-
    dora_rts_continuity_policy_components_profile_for(article_16_1_question_unanswered, Profile),
    dora_rts_continuity_policy_components_status(Profile, simplified_framework_entity).
test(type_route_near_miss_credit_institution_is_not_incomplete, fail) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_end_of_day_not_completed, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, dora_entity_type, credit_institution, incomplete).
test(required_route_near_miss_credit_institution_lacks_end_of_day, fail) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_required(Profile, required(DutyAtoms), _),
    member(central_counterparty_end_of_day_procedures_and_payments, DutyAtoms).
test(referral_route_near_miss_is_not_referred, fail) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_status(Profile, needs_legal_review(_, _)).
test(an_unsure_duty_is_not_outstanding_yet, fail) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_objectives_unsure, BaseProfile),
    replace_attribute(BaseProfile, crisis_communication_plans_in_place, false, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding(_), _).
test(missing_key_route_near_miss_does_not_ask_for_the_always_key, fail) :-
    dora_rts_continuity_policy_components_profile_for(always_duty_absent_type_absent, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, trading_venue_data_loss_close_to_zero, false, indeterminate([continuity_policy_describes_objectives])).
test(outstanding_route_near_miss_lists_nothing, fail) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding(_), _).
test(input_route_near_miss_is_not_an_input_problem, fail) :-
    dora_rts_continuity_policy_components_profile_for(unsure_gate, BaseProfile),
    replace_attribute(BaseProfile, financial_entity_is_article_16_1_entity, false, Profile),
    rts_continuity_policy_components_duties_complete(Profile, input_problems(_), _).

cp_test_names([the_status_table_holds_the_three_final_atoms, complete_route_positive, complete_route_near_miss_is_incomplete, gate_route_positive, gate_route_near_miss_asks_for_the_gate, gate_false_lets_the_failing_duty_decide, type_route_positive_end_of_day_false_binds_a_central_counterparty, type_route_near_miss_credit_institution_is_complete, required_route_positive_central_counterparty_has_end_of_day, required_route_type_absent_asks_for_the_type, referral_route_positive, referral_route_near_miss_is_complete, a_false_duty_beats_an_unsure_one_in_complete, an_unsure_duty_beats_a_false_one_in_outstanding, missing_key_route_positive_always_key_first, missing_key_route_near_miss_false_type_key_puts_the_type_first, outstanding_still_asks_for_the_always_key, outstanding_route_positive, outstanding_route_near_miss_is_none_outstanding, input_route_positive, input_route_near_miss_has_no_problem]).
cp_test_fail_names([complete_route_near_miss_is_not_complete, gate_route_near_miss_is_not_simplified_framework_entity, type_route_near_miss_credit_institution_is_not_incomplete, required_route_near_miss_credit_institution_lacks_end_of_day, referral_route_near_miss_is_not_referred, an_unsure_duty_is_not_outstanding_yet, missing_key_route_near_miss_does_not_ask_for_the_always_key, outstanding_route_near_miss_lists_nothing, input_route_near_miss_is_not_an_input_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
