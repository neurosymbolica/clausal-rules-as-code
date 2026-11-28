% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3, dora_rts_continuity_policy_components_status/2, dora_rts_continuity_policy_components_status_values/1]).
:- use_module(m__eu_dora_rts_continuity_policy_components_kernel, [dora_rts_continuity_policy_components_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_profile_for/2]).

expected_status(credit_institution_all_duties_performed, complete).
expected_status(credit_institution_crisis_plans_not_in_place, incomplete).
expected_status(credit_institution_objectives_unsure, needs_legal_review(open_textured(continuity_policy_describes_objectives, cite(eu_reg_2024_1774_art_24_1_a_i)), _)).
expected_status(article_16_1_entity, simplified_framework_entity).
expected_status(article_16_1_question_unanswered, indeterminate([financial_entity_is_article_16_1_entity])).
expected_status(central_counterparty_all_duties_performed, complete).
expected_status(central_counterparty_end_of_day_not_completed, incomplete).
expected_status(central_securities_depository_all_duties_performed, complete).
expected_status(central_securities_depository_recovery_time_objective_unsure, needs_legal_review(open_textured(central_securities_depository_recovery_time_objective_not_longer_than_two_hours, cite(eu_reg_2024_1774_art_24_3_b)), _)).
expected_status(trading_venue_all_duties_performed, complete).
expected_status(trading_venue_data_loss_not_close_to_zero, incomplete).
expected_status(always_duty_absent_type_absent, indeterminate([continuity_policy_describes_objectives])).
expected_status(type_absent_always_duties_performed, indeterminate([dora_entity_type])).
expected_status(type_absent_with_trading_venue_key_false, indeterminate([dora_entity_type])).
expected_status(third_party_service_provider_all_duties_performed, complete).
expected_status(duplicate_and_unknown_keys, input_problems([duplicate_key(financial_entity_is_article_16_1_entity), unknown_key(financial_entity_is_microenterprise)])).
expected_status(unsure_gate, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
expected_status(not_an_attribute_list, input_problems([wrong_type(profile)])).

status_holds_bound(Subject - Status) :-
    dora_rts_continuity_policy_components_profile_for(Subject, Profile),
    dora_rts_continuity_policy_components_status(Profile, Status).

test(every_fixture_status_holds_with_the_verdict_bound) :-
    findall(Subject - Status, expected_status(Subject, Status), Pairs),
    length(Pairs, 18),
    maplist(status_holds_bound, Pairs).
test(a_complete_profile_holds_complete_bound) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_status(Profile, complete).
test(an_incomplete_profile_holds_incomplete_bound) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_not_in_place, Profile),
    dora_rts_continuity_policy_components_status(Profile, incomplete).
test(required_holds_with_result_and_citations_bound) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_required(Profile, required([description_of_continuity_policy_objectives, description_of_continuity_scope, description_of_continuity_timeframe, description_of_activation_and_deactivation_criteria, provisions_on_governance_and_organisation, provisions_on_alignment_on_failure_scenarios, provisions_on_alignment_on_recovery_objectives, provisions_on_severe_disruption_plans_and_prioritisation, provisions_on_response_and_recovery_plans, provisions_on_review_of_effectiveness, alignment_to_communication_policy, alignment_to_communication_and_crisis_communication_actions, crisis_communication_plans, communication_policies, differentiation_of_staff_in_communication_policies, communication_strategy_and_public_and_media_function]), [cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3), cite(eu_reg_2024_1774_art_24_1)]).
test(complete_holds_with_the_fixed_citations_bound) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_all_duties_performed, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, [cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2024_1774_art_24_2), cite(eu_reg_2024_1774_art_24_3), cite(eu_reg_2024_1774_art_24_4), cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3)]).
test(outstanding_holds_with_result_and_citations_bound) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_not_in_place, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([crisis_communication_plans]), [cite(eu_reg_2022_2554_art_14_1)]).
test(gate_true_holds_bound_in_every_query) :-
    dora_rts_continuity_policy_components_profile_for(article_16_1_entity, Profile),
    rts_continuity_policy_components_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_continuity_policy_components_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_continuity_policy_components_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_input_problems(Profile, []).
test(an_empty_profile_has_no_problem) :-
    dora_rts_continuity_policy_components_input_problems([], []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_rts_continuity_policy_components_input_problems(_Profile, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    dora_rts_continuity_policy_components_input_problems([attribute(dora_entity_type, trading_venue)|_Rest], [wrong_type(profile)]).
test(a_list_with_a_foreign_element_is_not_an_attribute_list) :-
    dora_rts_continuity_policy_components_input_problems([attribute(dora_entity_type, trading_venue), dora_entity_type - trading_venue], [wrong_type(profile)]).
test(an_unbound_key_is_named_as_given) :-
    dora_rts_continuity_policy_components_input_problems([attribute(FreeKey, true)], [unknown_key(NamedKey)]),
    NamedKey == FreeKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_continuity_policy_components_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    length(Problems, 2),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_continuity_policy_components_input_problems([attribute(FreeKey, true), attribute(FreeKey, false)], Problems),
    length(Problems, 1).
test(a_duplicate_key_with_different_values_is_only_a_duplicate) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_article_16_1_entity, maybe)], [duplicate_key(financial_entity_is_article_16_1_entity)]).
test(a_float_judgement_is_wrong_type) :-
    dora_rts_continuity_policy_components_input_problems([attribute(continuity_policy_describes_objectives, 1.0)], [wrong_type(continuity_policy_describes_objectives)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_rts_continuity_policy_components_input_problems([attribute(dora_entity_type, _Value)], [wrong_type(dora_entity_type)]).
test(an_unknown_entity_type_is_wrong_type) :-
    dora_rts_continuity_policy_components_input_problems([attribute(dora_entity_type, bank)], [wrong_type(dora_entity_type)]).
test(the_value_beside_an_unknown_key_is_not_checked) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_microenterprise, _Value)], [unknown_key(financial_entity_is_microenterprise)]).
test(problems_come_in_contract_order_then_unknown_keys) :-
    dora_rts_continuity_policy_components_input_problems([attribute(extra_key, true), attribute(crisis_communication_plans_in_place, yes), attribute(dora_entity_type, unsure)], [wrong_type(dora_entity_type), wrong_type(crisis_communication_plans_in_place), unknown_key(extra_key)]).
test(an_input_problem_answers_every_query_first) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, true), attribute(trading_venue_data_loss_close_to_zero, 0)],
    rts_continuity_policy_components_duties_required(Profile, input_problems([wrong_type(trading_venue_data_loss_close_to_zero)]), []),
    rts_continuity_policy_components_duties_complete(Profile, input_problems([wrong_type(trading_venue_data_loss_close_to_zero)]), []),
    rts_continuity_policy_components_duties_outstanding(Profile, input_problems([wrong_type(trading_venue_data_loss_close_to_zero)]), []).

test(a_complete_profile_rejects_every_other_final_status, fail) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_continuity_policy_components_status(Profile, Other).
test(an_incomplete_profile_rejects_every_other_final_status, fail) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_not_in_place, Profile),
    dora_rts_continuity_policy_components_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, incomplete),
    dora_rts_continuity_policy_components_status(Profile, Other).

cp_test_names([every_fixture_status_holds_with_the_verdict_bound, a_complete_profile_holds_complete_bound, an_incomplete_profile_holds_incomplete_bound, required_holds_with_result_and_citations_bound, complete_holds_with_the_fixed_citations_bound, outstanding_holds_with_result_and_citations_bound, gate_true_holds_bound_in_every_query, a_well_formed_profile_has_no_problem, an_empty_profile_has_no_problem, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_list_with_a_foreign_element_is_not_an_attribute_list, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, a_duplicate_key_with_different_values_is_only_a_duplicate, a_float_judgement_is_wrong_type, an_unbound_value_of_a_contract_key_is_wrong_type, an_unknown_entity_type_is_wrong_type, the_value_beside_an_unknown_key_is_not_checked, problems_come_in_contract_order_then_unknown_keys, an_input_problem_answers_every_query_first]).
cp_test_fail_names([a_complete_profile_rejects_every_other_final_status, an_incomplete_profile_rejects_every_other_final_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
