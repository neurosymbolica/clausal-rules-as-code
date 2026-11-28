% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3, dora_ict_subcontracting_rts_status/2, dora_ict_subcontracting_rts_status_values/1]).
:- use_module(m__eu_dora_ict_subcontracting_rts_kernel, [dora_ict_subcontracting_rts_input_problems/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    findall(Status, dora_ict_subcontracting_rts_status(Profile, Status), [BaselineStatus]),
    dora_ict_subcontracting_rts_status(Profile, BaselineStatus).
test(complete_bound) :-
    dora_ict_subcontracting_rts_profile_for(full_all_performed, Profile),
    ict_subcontracting_duties_complete(Profile, complete, _).
test(incomplete_bound) :-
    dora_ict_subcontracting_rts_profile_for(termination_term_missing, Profile),
    ict_subcontracting_duties_complete(Profile, incomplete, _).
test(out_of_scope_bound_for_every_query) :-
    dora_ict_subcontracting_rts_profile_for(scope_false, Profile),
    ict_subcontracting_duties_required(Profile, no_critical_or_important_function_supported, [cite(eu_reg_2022_2554_art_30_5)]),
    ict_subcontracting_duties_complete(Profile, no_critical_or_important_function_supported, [cite(eu_reg_2022_2554_art_30_5)]),
    ict_subcontracting_duties_outstanding(Profile, no_critical_or_important_function_supported, [cite(eu_reg_2022_2554_art_30_5)]).
test(absent_scope_bound_for_every_query) :-
    dora_ict_subcontracting_rts_profile_for(scope_absent, Profile),
    ict_subcontracting_duties_required(Profile, indeterminate([supports_critical_or_important_function]), []),
    ict_subcontracting_duties_complete(Profile, indeterminate([supports_critical_or_important_function]), []),
    ict_subcontracting_duties_outstanding(Profile, indeterminate([supports_critical_or_important_function]), []).
test(required_bound_for_the_minimal_profile) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    ict_subcontracting_duties_required(Profile, required([size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified]), _).
test(outstanding_bound_for_the_missing_termination_term) :-
    dora_ict_subcontracting_rts_profile_for(termination_term_missing, Profile),
    ict_subcontracting_duties_outstanding(Profile, outstanding([termination_right_of_financial_entity]), _).
test(none_outstanding_bound) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    ict_subcontracting_duties_outstanding(Profile, none_outstanding, _).
test(an_empty_profile_has_no_problem) :-
    dora_ict_subcontracting_rts_input_problems([], Problems),
    Problems == [].
test(an_empty_profile_asks_for_the_scope_key) :-
    ict_subcontracting_duties_required([], indeterminate([supports_critical_or_important_function]), []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_ict_subcontracting_rts_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(an_atom_is_not_an_attribute_list) :-
    dora_ict_subcontracting_rts_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(a_foreign_element_is_not_an_attribute_list) :-
    dora_ict_subcontracting_rts_input_problems([attribute(dora_entity_type, bank), foreign], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_key_is_named_as_given) :-
    dora_ict_subcontracting_rts_input_problems([attribute(GivenKey, true)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == GivenKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_ict_subcontracting_rts_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(NamedFirst), unknown_key(NamedSecond)],
    NamedFirst == FirstKey,
    NamedSecond == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_ict_subcontracting_rts_input_problems([attribute(SharedKey, true), attribute(SharedKey, false)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == SharedKey.
test(an_integer_and_a_float_key_are_two_keys) :-
    dora_ict_subcontracting_rts_input_problems([attribute(7, true), attribute(7.0, true)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(the_value_of_an_unknown_key_is_not_checked) :-
    dora_ict_subcontracting_rts_input_problems([attribute(financial_entity_is_microenterprise, _)], Problems),
    Problems == [unknown_key(financial_entity_is_microenterprise)].
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, _)], Problems),
    Problems == [wrong_type(supports_critical_or_important_function)].
test(a_float_value_is_wrong_type) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, 1.0)], Problems),
    Problems == [wrong_type(supports_critical_or_important_function)].
test(an_unsure_trigger_is_wrong_type) :-
    dora_ict_subcontracting_rts_input_problems([attribute(provider_subcontracts_critical_or_important_function_services, unsure)], Problems),
    Problems == [wrong_type(provider_subcontracts_critical_or_important_function_services)].
test(an_unsure_duty_key_is_well_typed) :-
    dora_ict_subcontracting_rts_input_problems([attribute(changes_objected_to_and_modifications_requested, unsure)], Problems),
    Problems == [].
test(a_duplicate_key_with_equal_values_is_only_duplicate) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, true), attribute(supports_critical_or_important_function, true)], Problems),
    Problems == [duplicate_key(supports_critical_or_important_function)].
test(a_duplicate_key_with_bad_values_is_not_also_wrong_type) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, 3), attribute(supports_critical_or_important_function, maybe)], Problems),
    Problems == [duplicate_key(supports_critical_or_important_function)].
test(contract_problems_come_in_key_order_before_unknown_keys) :-
    dora_ict_subcontracting_rts_input_problems([attribute(dora_entity_type, bank), attribute(changes_objected_to_and_modifications_requested, 3), attribute(supports_critical_or_important_function, maybe)], Problems),
    Problems == [wrong_type(supports_critical_or_important_function), wrong_type(changes_objected_to_and_modifications_requested), unknown_key(dora_entity_type)].
test(an_unknown_key_is_named_once_however_often_it_repeats) :-
    dora_ict_subcontracting_rts_input_problems([attribute(dora_entity_type, bank), attribute(dora_entity_type, insurer)], Problems),
    Problems == [unknown_key(dora_entity_type)].
test(no_combination_of_values_is_contradictory) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, false), attribute(subcontracting_of_critical_or_important_function_services_permitted, false), attribute(provider_subcontracts_critical_or_important_function_services, true), attribute(assessed_ict_concentration_risks_at_entity_level, false)], Problems),
    Problems == [].
test(a_present_duty_key_is_checked_even_by_required) :-
    ict_subcontracting_duties_required([attribute(supports_critical_or_important_function, true), attribute(financial_entity_takes_into_account_size_risk_profile_and_complexity, 5)], Result, Citations),
    Result == input_problems([wrong_type(financial_entity_takes_into_account_size_risk_profile_and_complexity)]),
    Citations == [].
test(every_query_refuses_a_badly_formed_profile_alike) :-
    dora_ict_subcontracting_rts_profile_for(bad_input, Profile),
    Expected = input_problems([duplicate_key(subcontracting_of_critical_or_important_function_services_permitted), wrong_type(provider_subcontracts_critical_or_important_function_services), unknown_key(dora_entity_type)]),
    ict_subcontracting_duties_required(Profile, Expected, []),
    ict_subcontracting_duties_complete(Profile, Expected, []),
    ict_subcontracting_duties_outstanding(Profile, Expected, []).

test(every_other_bound_status_is_rejected, fail) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    findall(Status, dora_ict_subcontracting_rts_status(Profile, Status), [BaselineStatus]),
    dora_ict_subcontracting_rts_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    dora_ict_subcontracting_rts_status(Profile, Other).
test(a_wrong_bound_answer_is_rejected, fail) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    ict_subcontracting_duties_outstanding(Profile, outstanding(_), _).

cp_test_names([status_holds_with_the_verdict_bound, complete_bound, incomplete_bound, out_of_scope_bound_for_every_query, absent_scope_bound_for_every_query, required_bound_for_the_minimal_profile, outstanding_bound_for_the_missing_termination_term, none_outstanding_bound, an_empty_profile_has_no_problem, an_empty_profile_asks_for_the_scope_key, an_unbound_profile_is_not_an_attribute_list, an_atom_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_foreign_element_is_not_an_attribute_list, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_integer_and_a_float_key_are_two_keys, the_value_of_an_unknown_key_is_not_checked, an_unbound_value_of_a_contract_key_is_wrong_type, a_float_value_is_wrong_type, an_unsure_trigger_is_wrong_type, an_unsure_duty_key_is_well_typed, a_duplicate_key_with_equal_values_is_only_duplicate, a_duplicate_key_with_bad_values_is_not_also_wrong_type, contract_problems_come_in_key_order_before_unknown_keys, an_unknown_key_is_named_once_however_often_it_repeats, no_combination_of_values_is_contradictory, a_present_duty_key_is_checked_even_by_required, every_query_refuses_a_badly_formed_profile_alike]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_wrong_bound_answer_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
