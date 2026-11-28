% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_change_management_dora_rts_change_management, [dora_rts_change_management_status/2, dora_rts_change_management_status_values/1, ict_change_management_duties_required/3, ict_change_management_duties_complete/3, ict_change_management_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_change_management_kernel, [dora_rts_change_management_input_problems/2]).
:- use_module(m__eu_dora_rts_change_management_fixtures, [dora_rts_change_management_profile_for/2]).

subject_status(Subject, Status) :-
    dora_rts_change_management_profile_for(Subject, Profile),
    dora_rts_change_management_status(Profile, Status).

test(complete_holds_with_the_verdict_bound) :-
    subject_status(credit_institution_all_performed, complete).
test(incomplete_holds_with_the_verdict_bound) :-
    subject_status(credit_institution_one_not_performed, incomplete).
test(simplified_framework_entity_holds_with_the_verdict_bound) :-
    subject_status(article_16_1_entity, simplified_framework_entity).
test(the_bound_missing_key_holds) :-
    subject_status(entity_type_absent_significant_changes, indeterminate([dora_entity_type])).
test(the_bound_required_list_head_holds) :-
    dora_rts_change_management_profile_for(central_securities_depository_testing_performed, Profile),
    ict_change_management_duties_required(Profile, required([verification_of_ict_security_requirements|_]), _).
test(the_bound_outstanding_answer_holds) :-
    dora_rts_change_management_profile_for(central_counterparty_parties_not_involved, Profile),
    ict_change_management_duties_outstanding(Profile, outstanding([central_counterparty_involvement_of_parties_in_testing]), [cite(eu_reg_2024_1774_art_17_2)]).
test(unsure_is_wrong_type_for_the_trigger) :-
    dora_rts_change_management_input_problems([attribute(significant_changes_made_to_ict_systems, unsure)], [wrong_type(significant_changes_made_to_ict_systems)]).
test(a_float_is_wrong_type_for_the_gate) :-
    dora_rts_change_management_input_problems([attribute(financial_entity_is_article_16_1_entity, 1.0)], [wrong_type(financial_entity_is_article_16_1_entity)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_rts_change_management_input_problems([attribute(dora_entity_type, _)], [wrong_type(dora_entity_type)]).
test(an_unknown_key_value_is_not_checked) :-
    dora_rts_change_management_input_problems([attribute(entity_size_band, _)], [unknown_key(entity_size_band)]).
test(an_unknown_key_repeated_is_named_once) :-
    dora_rts_change_management_input_problems([attribute(entity_size_band, small), attribute(entity_size_band, large)], [unknown_key(entity_size_band)]).
test(a_compound_key_is_an_unknown_key_as_given) :-
    dora_rts_change_management_input_problems([attribute(entity(size), small)], [unknown_key(entity(size))]).
test(seven_and_seven_point_zero_are_two_keys) :-
    dora_rts_change_management_input_problems([attribute(7, a), attribute(7.0, b)], [unknown_key(7), unknown_key(7.0)]).
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_change_management_input_problems([attribute(Key, true), attribute(Key, false)], [unknown_key(Named)]),
    Named == Key.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_change_management_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], [unknown_key(FirstNamed), unknown_key(SecondNamed)]),
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(contract_problems_come_in_key_order_before_unknown_keys) :-
    dora_rts_change_management_input_problems([attribute(entity_size_band, small), attribute(change_impact_on_ict_security_measures_identified_and_assessed, maybe), attribute(financial_entity_is_article_16_1_entity, unsure)], [wrong_type(financial_entity_is_article_16_1_entity), wrong_type(change_impact_on_ict_security_measures_identified_and_assessed), unknown_key(entity_size_band)]).
test(a_duplicate_with_equal_values_is_still_a_duplicate) :-
    dora_rts_change_management_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_article_16_1_entity, false)], [duplicate_key(financial_entity_is_article_16_1_entity)]).
test(a_partial_list_is_not_an_attribute_list) :-
    dora_rts_change_management_input_problems([attribute(financial_entity_is_article_16_1_entity, false)|_], [wrong_type(profile)]).
test(a_stray_element_makes_it_not_an_attribute_list) :-
    dora_rts_change_management_input_problems([attribute(financial_entity_is_article_16_1_entity, false), stray], [wrong_type(profile)]).
test(a_present_duty_key_is_checked_even_in_required) :-
    ict_change_management_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution), attribute(change_impact_on_ict_security_measures_identified_and_assessed, maybe)], input_problems([wrong_type(change_impact_on_ict_security_measures_identified_and_assessed)]), []).
test(every_query_refuses_a_profile_with_problems) :-
    Profile = [attribute(dora_entity_type, bank)],
    ict_change_management_duties_required(Profile, input_problems([wrong_type(dora_entity_type)]), []),
    ict_change_management_duties_complete(Profile, input_problems([wrong_type(dora_entity_type)]), []),
    ict_change_management_duties_outstanding(Profile, input_problems([wrong_type(dora_entity_type)]), []).

test(a_complete_profile_rejects_every_other_bound_status, fail) :-
    dora_rts_change_management_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    subject_status(credit_institution_all_performed, Other).
test(an_incomplete_profile_rejects_every_other_bound_status, fail) :-
    dora_rts_change_management_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, incomplete),
    subject_status(credit_institution_one_not_performed, Other).
test(a_wrong_bound_missing_key_is_rejected, fail) :-
    subject_status(entity_type_absent_significant_changes, indeterminate([significant_changes_made_to_ict_systems])).
test(a_profile_with_problems_gets_no_final_answer, fail) :-
    ict_change_management_duties_complete([attribute(financial_entity_is_article_16_1_entity, true), attribute(dora_entity_type, bank)], simplified_framework_entity, _).

cp_test_names([complete_holds_with_the_verdict_bound, incomplete_holds_with_the_verdict_bound, simplified_framework_entity_holds_with_the_verdict_bound, the_bound_missing_key_holds, the_bound_required_list_head_holds, the_bound_outstanding_answer_holds, unsure_is_wrong_type_for_the_trigger, a_float_is_wrong_type_for_the_gate, an_unbound_value_of_a_contract_key_is_wrong_type, an_unknown_key_value_is_not_checked, an_unknown_key_repeated_is_named_once, a_compound_key_is_an_unknown_key_as_given, seven_and_seven_point_zero_are_two_keys, the_same_unbound_key_twice_is_one_key, two_distinct_unbound_keys_are_two_keys, contract_problems_come_in_key_order_before_unknown_keys, a_duplicate_with_equal_values_is_still_a_duplicate, a_partial_list_is_not_an_attribute_list, a_stray_element_makes_it_not_an_attribute_list, a_present_duty_key_is_checked_even_in_required, every_query_refuses_a_profile_with_problems]).
cp_test_fail_names([a_complete_profile_rejects_every_other_bound_status, an_incomplete_profile_rejects_every_other_bound_status, a_wrong_bound_missing_key_is_rejected, a_profile_with_problems_gets_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
