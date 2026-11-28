% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_third_party_contract_policy_dora_ict_third_party_contract_policy, [ict_third_party_contract_policy_duties_required/3, ict_third_party_contract_policy_duties_complete/3, ict_third_party_contract_policy_duties_outstanding/3, dora_ict_third_party_contract_policy_status/2, dora_ict_third_party_contract_policy_status_values/1]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_kernel, [dora_ict_third_party_contract_policy_input_problems/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_fixtures, [dora_ict_third_party_contract_policy_profile_for/2]).

route_subject(all_duties_performed_not_parent, complete).
route_subject(one_duty_not_performed, incomplete).
route_subject(exempt_microenterprise, policy_not_required).
route_subject(nothing_stated, indeterminate).
route_subject(one_duty_unsure, needs_legal_review).
route_subject(unknown_key_given, input_problems).

test(complete_holds_bound) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_status(Profile, complete).
test(incomplete_holds_bound) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_not_performed, Profile),
    dora_ict_third_party_contract_policy_status(Profile, incomplete).
test(policy_not_required_holds_bound) :-
    dora_ict_third_party_contract_policy_profile_for(exempt_microenterprise, Profile),
    dora_ict_third_party_contract_policy_status(Profile, policy_not_required).
test(indeterminate_holds_bound) :-
    dora_ict_third_party_contract_policy_profile_for(nothing_stated, Profile),
    dora_ict_third_party_contract_policy_status(Profile, indeterminate).
test(needs_legal_review_holds_bound) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_unsure, Profile),
    dora_ict_third_party_contract_policy_status(Profile, needs_legal_review).
test(input_problems_holds_bound) :-
    dora_ict_third_party_contract_policy_profile_for(unknown_key_given, Profile),
    dora_ict_third_party_contract_policy_status(Profile, input_problems).
test(every_route_atom_is_a_table_status) :-
    dora_ict_third_party_contract_policy_status_values(StatusValues),
    findall(Status, route_subject(_, Status), Statuses),
    maplist(table_member(StatusValues), Statuses).
test(complete_query_holds_with_result_bound) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, complete, [_|_]).
test(outstanding_query_holds_with_list_bound) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_not_performed, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, outstanding([reporting_frequency]), [cite(eu_reg_2024_1773_art_3_5)]).
test(required_query_holds_with_status_bound) :-
    dora_ict_third_party_contract_policy_profile_for(microenterprise_not_stated, Profile),
    ict_third_party_contract_policy_duties_required(Profile, indeterminate([financial_entity_is_microenterprise]), []).
test(unbound_profile_is_wrong_type) :-
    dora_ict_third_party_contract_policy_input_problems(_UnboundProfile, Problems),
    Problems == [wrong_type(profile)].
test(atom_profile_is_wrong_type) :-
    dora_ict_third_party_contract_policy_input_problems(profile, [wrong_type(profile)]).
test(partial_list_is_wrong_type) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(financial_entity_is_microenterprise, true)|_Rest], Problems),
    Problems == [wrong_type(profile)].
test(non_attribute_element_is_wrong_type_alone) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(dora_entity_type, bank), pair(first, second)], Problems),
    Problems == [wrong_type(profile)].
test(unbound_element_is_wrong_type) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(financial_entity_is_microenterprise, true), _Element], Problems),
    Problems == [wrong_type(profile)].
test(empty_profile_has_no_problem) :-
    dora_ict_third_party_contract_policy_input_problems([], []).
test(number_key_is_unknown_as_given) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(7, true)], Problems),
    Problems == [unknown_key(7)].
test(integer_and_float_keys_are_two_keys) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(7, true), attribute(7.0, true)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(unbound_key_is_reported_as_that_variable) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(UnboundKey, true)], [unknown_key(ReportedKey)]),
    ReportedKey == UnboundKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], [unknown_key(FirstReported), unknown_key(SecondReported)]),
    FirstReported == FirstKey,
    SecondReported == SecondKey.
test(same_unbound_key_twice_is_one_key) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(SharedKey, true), attribute(SharedKey, false)], [unknown_key(Reported)]),
    Reported == SharedKey.
test(unknown_key_value_is_not_checked) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(dora_entity_type, _AnyValue)], Problems),
    Problems == [unknown_key(dora_entity_type)].
test(unknown_key_repeated_is_named_once) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(dora_entity_type, bank), attribute(dora_entity_type, insurer)], [unknown_key(dora_entity_type)]).
test(fact_key_unsure_is_wrong_type) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(financial_entity_is_microenterprise, unsure)], [wrong_type(financial_entity_is_microenterprise)]).
test(judgement_key_unsure_is_well_formed) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(policy_sets_out_reporting_frequency, unsure)], []).
test(number_value_is_wrong_type) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(policy_sets_out_reporting_frequency, 1)], [wrong_type(policy_sets_out_reporting_frequency)]).
test(string_value_is_wrong_type) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(policy_sets_out_reporting_frequency, "true")], [wrong_type(policy_sets_out_reporting_frequency)]).
test(unbound_value_is_wrong_type) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(policy_sets_out_reporting_frequency, _UnboundValue)], Problems),
    Problems == [wrong_type(policy_sets_out_reporting_frequency)].
test(duplicate_with_equal_values_is_duplicate_only) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(policy_sets_out_reporting_frequency, true), attribute(policy_sets_out_reporting_frequency, true)], [duplicate_key(policy_sets_out_reporting_frequency)]).
test(duplicate_with_bad_values_is_duplicate_only) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(financial_entity_is_microenterprise, maybe), attribute(financial_entity_is_microenterprise, 3)], [duplicate_key(financial_entity_is_microenterprise)]).
test(contract_problems_come_in_contract_order_before_unknown_keys) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(dora_entity_type, bank), attribute(financial_entity_is_microenterprise, maybe), attribute(financial_entity_is_article_16_1_entity, unsure)], [wrong_type(financial_entity_is_article_16_1_entity), wrong_type(financial_entity_is_microenterprise), unknown_key(dora_entity_type)]).
test(both_exemption_keys_true_is_not_a_problem) :-
    dora_ict_third_party_contract_policy_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_microenterprise, true)], []).
test(every_query_refuses_a_problem_profile) :-
    dora_ict_third_party_contract_policy_profile_for(fact_key_given_unsure, Profile),
    ict_third_party_contract_policy_duties_required(Profile, input_problems([wrong_type(financial_entity_is_microenterprise)]), []),
    ict_third_party_contract_policy_duties_complete(Profile, input_problems([wrong_type(financial_entity_is_microenterprise)]), []),
    ict_third_party_contract_policy_duties_outstanding(Profile, input_problems([wrong_type(financial_entity_is_microenterprise)]), []).
test(required_checks_a_present_duty_key) :-
    ict_third_party_contract_policy_duties_required([attribute(financial_entity_is_article_16_1_entity, true), attribute(policy_sets_out_reporting_frequency, yes)], input_problems([wrong_type(policy_sets_out_reporting_frequency)]), []).

table_member(StatusValues, Status) :-
    member(Status, StatusValues).

test(no_other_bound_status_holds_on_any_route, fail) :-
    route_subject(Subject, Status),
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile),
    dora_ict_third_party_contract_policy_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, Status),
    dora_ict_third_party_contract_policy_status(Profile, Other).
test(complete_query_rejects_incomplete_bound, fail) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    ict_third_party_contract_policy_duties_complete(Profile, incomplete, _).

cp_test_names([complete_holds_bound, incomplete_holds_bound, policy_not_required_holds_bound, indeterminate_holds_bound, needs_legal_review_holds_bound, input_problems_holds_bound, every_route_atom_is_a_table_status, complete_query_holds_with_result_bound, outstanding_query_holds_with_list_bound, required_query_holds_with_status_bound, unbound_profile_is_wrong_type, atom_profile_is_wrong_type, partial_list_is_wrong_type, non_attribute_element_is_wrong_type_alone, unbound_element_is_wrong_type, empty_profile_has_no_problem, number_key_is_unknown_as_given, integer_and_float_keys_are_two_keys, unbound_key_is_reported_as_that_variable, two_distinct_unbound_keys_are_two_keys, same_unbound_key_twice_is_one_key, unknown_key_value_is_not_checked, unknown_key_repeated_is_named_once, fact_key_unsure_is_wrong_type, judgement_key_unsure_is_well_formed, number_value_is_wrong_type, string_value_is_wrong_type, unbound_value_is_wrong_type, duplicate_with_equal_values_is_duplicate_only, duplicate_with_bad_values_is_duplicate_only, contract_problems_come_in_contract_order_before_unknown_keys, both_exemption_keys_true_is_not_a_problem, every_query_refuses_a_problem_profile, required_checks_a_present_duty_key]).
cp_test_fail_names([no_other_bound_status_holds_on_any_route, complete_query_rejects_incomplete_bound]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
