% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [dora_rts_continuity_policy_components_status/2, dora_rts_continuity_policy_components_status_values/1, rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_continuity_policy_components_kernel, [dora_rts_continuity_policy_components_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_profile_for/2]).

test(complete_holds_with_the_verdict_bound) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_complete, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(incomplete_holds_with_the_verdict_bound) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_missing, Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, [_|_]).
test(simplified_framework_holds_with_the_verdict_bound) :-
    dora_rts_continuity_policy_components_profile_for(simplified_framework_subject, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(referral_holds_with_the_reason_bound) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_data_loss_unsure, Profile),
    rts_continuity_policy_components_duties_complete(Profile, needs_legal_review(open_textured(trading_venue_data_loss_close_to_zero, cite(eu_reg_2024_1774_art_24_4_b)), [inputs_relied_on(_)]), []).
test(gate_question_holds_with_the_key_bound) :-
    dora_rts_continuity_policy_components_profile_for(gate_absent_subject, Profile),
    rts_continuity_policy_components_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(malformed_profile_gives_its_problems_in_order) :-
    dora_rts_continuity_policy_components_profile_for(malformed_profile_subject, Profile),
    rts_continuity_policy_components_duties_complete(Profile, input_problems([duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(continuity_policy_describes_objectives), unknown_key(financial_entity_is_microenterprise)]), []).
test(an_unbound_profile_is_wrong_type_profile) :-
    dora_rts_continuity_policy_components_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_wrong_type_profile) :-
    dora_rts_continuity_policy_components_input_problems([attribute(dora_entity_type, trading_venue)|_], [wrong_type(profile)]).
test(a_non_attribute_element_is_wrong_type_profile_alone) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure), stray_element], [wrong_type(profile)]).
test(an_atom_profile_is_wrong_type_profile) :-
    dora_rts_continuity_policy_components_input_problems(profile_atom, [wrong_type(profile)]).
test(an_unsure_type_is_wrong_type) :-
    dora_rts_continuity_policy_components_input_problems([attribute(dora_entity_type, unsure)], [wrong_type(dora_entity_type)]).
test(a_float_judgement_is_wrong_type) :-
    dora_rts_continuity_policy_components_input_problems([attribute(crisis_communication_plans_in_place, 1.0)], [wrong_type(crisis_communication_plans_in_place)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_rts_continuity_policy_components_input_problems([attribute(continuity_policy_describes_timeframe, _)], [wrong_type(continuity_policy_describes_timeframe)]).
test(a_duplicate_with_equal_values_is_duplicate_key_only) :-
    dora_rts_continuity_policy_components_input_problems([attribute(dora_entity_type, trading_venue), attribute(dora_entity_type, trading_venue)], [duplicate_key(dora_entity_type)]).
test(an_unknown_key_value_is_not_checked) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_microenterprise, _), attribute(financial_entity_is_microenterprise, 3)], [unknown_key(financial_entity_is_microenterprise)]).
test(a_compound_key_is_unknown_as_given) :-
    dora_rts_continuity_policy_components_input_problems([attribute(key_term(one), true)], [unknown_key(key_term(one))]).
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    dora_rts_continuity_policy_components_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(FirstFound), unknown_key(SecondFound)],
    FirstFound == FirstKey,
    SecondFound == SecondKey.
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    dora_rts_continuity_policy_components_input_problems([attribute(SharedKey, true), attribute(SharedKey, false)], Problems),
    Problems = [unknown_key(FoundKey)],
    FoundKey == SharedKey.
test(integer_and_float_keys_are_two_keys) :-
    dora_rts_continuity_policy_components_input_problems([attribute(7, true), attribute(7.0, true)], [unknown_key(7), unknown_key(7.0)]).
test(a_present_type_duty_key_with_failing_condition_is_no_problem) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_counterparty_duty_false, Profile),
    dora_rts_continuity_policy_components_input_problems(Profile, []).
test(the_required_query_checks_a_duty_key_it_does_not_read) :-
    rts_continuity_policy_components_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution), attribute(trading_venue_data_loss_close_to_zero, maybe)], input_problems([wrong_type(trading_venue_data_loss_close_to_zero)]), []).

test(complete_profile_rejects_every_other_status, fail) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_complete, Profile),
    dora_rts_continuity_policy_components_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_continuity_policy_components_status(Profile, Other).

cp_test_names([complete_holds_with_the_verdict_bound, incomplete_holds_with_the_verdict_bound, simplified_framework_holds_with_the_verdict_bound, referral_holds_with_the_reason_bound, gate_question_holds_with_the_key_bound, malformed_profile_gives_its_problems_in_order, an_unbound_profile_is_wrong_type_profile, a_partial_list_is_wrong_type_profile, a_non_attribute_element_is_wrong_type_profile_alone, an_atom_profile_is_wrong_type_profile, an_unsure_type_is_wrong_type, a_float_judgement_is_wrong_type, an_unbound_value_of_a_contract_key_is_wrong_type, a_duplicate_with_equal_values_is_duplicate_key_only, an_unknown_key_value_is_not_checked, a_compound_key_is_unknown_as_given, two_distinct_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, integer_and_float_keys_are_two_keys, a_present_type_duty_key_with_failing_condition_is_no_problem, the_required_query_checks_a_duty_key_it_does_not_read]).
cp_test_fail_names([complete_profile_rejects_every_other_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
