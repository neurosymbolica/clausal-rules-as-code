% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [dora_ict_subcontracting_rts_status/2, dora_ict_subcontracting_rts_status_values/1, ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3, ict_subcontracting_termination_grounds/3, ict_subcontracting_termination_cases_occurred/3]).
:- use_module(m__eu_dora_ict_subcontracting_rts_kernel, [dora_ict_subcontracting_rts_input_problems/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_profile_for/2]).

test(complete_holds_with_the_verdict_bound) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile),
    ict_subcontracting_duties_complete(Profile, complete, _Citations).
test(incomplete_holds_with_the_verdict_bound) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_size_not_taken_into_account, Profile),
    ict_subcontracting_duties_complete(Profile, incomplete, _Citations).
test(required_list_holds_bound) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile),
    ict_subcontracting_duties_required(Profile, required([size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified]), _Citations).
test(outstanding_list_holds_bound) :-
    dora_ict_subcontracting_rts_profile_for(full_arrangement_objection_not_made, Profile),
    ict_subcontracting_duties_outstanding(Profile, outstanding([objection_and_request_for_modifications]), _Citations).
test(none_outstanding_holds_bound) :-
    dora_ict_subcontracting_rts_profile_for(full_arrangement_all_duties_performed, Profile),
    ict_subcontracting_duties_outstanding(Profile, none_outstanding, _Citations).
test(scope_false_holds_bound_in_the_termination_queries) :-
    dora_ict_subcontracting_rts_profile_for(arrangement_supports_no_critical_function, Profile),
    ict_subcontracting_termination_grounds(Profile, no_critical_or_important_function_supported, [cite(eu_reg_2022_2554_art_30_5)]),
    ict_subcontracting_termination_cases_occurred(Profile, no_critical_or_important_function_supported, [cite(eu_reg_2022_2554_art_30_5)]).
test(no_case_holds_bound) :-
    dora_ict_subcontracting_rts_profile_for(record_nothing_implemented, Profile),
    ict_subcontracting_termination_cases_occurred(Profile, no_case_occurred, _Citations).
test(an_empty_profile_is_well_formed) :-
    dora_ict_subcontracting_rts_input_problems([], Problems),
    Problems == [].
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_ict_subcontracting_rts_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, true)|_Rest], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_element_is_not_an_attribute) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, true), _Element], Problems),
    Problems == [wrong_type(profile)].
test(a_bare_atom_element_is_not_an_attribute) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, true), supports_critical_or_important_function], Problems),
    Problems == [wrong_type(profile)].
test(a_dict_is_not_an_attribute_list) :-
    dora_ict_subcontracting_rts_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_key_is_named_as_that_variable) :-
    dora_ict_subcontracting_rts_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(Found)],
    Found == UnboundKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_ict_subcontracting_rts_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems = [unknown_key(FirstFound), unknown_key(SecondFound)],
    FirstFound == FirstKey,
    SecondFound == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_ict_subcontracting_rts_input_problems([attribute(SharedKey, true), attribute(SharedKey, false)], Problems),
    Problems = [unknown_key(Found)],
    Found == SharedKey.
test(a_number_key_is_an_unknown_key) :-
    dora_ict_subcontracting_rts_input_problems([attribute(7, true), attribute(7.0, true)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(the_value_beside_an_unknown_key_is_not_checked) :-
    dora_ict_subcontracting_rts_input_problems([attribute(dora_entity_type, _AnyValue), attribute(financial_entity_is_microenterprise, 42)], Problems),
    Problems == [unknown_key(dora_entity_type), unknown_key(financial_entity_is_microenterprise)].
test(numbers_are_never_in_type) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, 1), attribute(provider_implemented_recorded_changes, 1.0)], Problems),
    Problems == [wrong_type(supports_critical_or_important_function), wrong_type(provider_implemented_recorded_changes)].
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, _Value)], Problems),
    Problems == [wrong_type(supports_critical_or_important_function)].
test(unsure_is_wrong_type_for_a_trigger_and_a_record_fact) :-
    dora_ict_subcontracting_rts_input_problems([attribute(financial_entity_approved_recorded_changes, unsure), attribute(financial_entity_is_responsible_parent_undertaking, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_responsible_parent_undertaking), wrong_type(financial_entity_approved_recorded_changes)].
test(unsure_is_in_type_for_a_judgement) :-
    dora_ict_subcontracting_rts_input_problems([attribute(recorded_changes_are_material_changes_to_subcontracting_arrangements, unsure), attribute(supports_critical_or_important_function, unsure)], Problems),
    Problems == [].
test(a_duplicate_key_is_never_also_wrong_type) :-
    dora_ict_subcontracting_rts_input_problems([attribute(supports_critical_or_important_function, true), attribute(supports_critical_or_important_function, 7)], Problems),
    Problems == [duplicate_key(supports_critical_or_important_function)].
test(problems_come_in_contract_order_then_unknown_keys) :-
    dora_ict_subcontracting_rts_input_problems([attribute(zeta_key, 1), attribute(provider_implemented_recorded_changes, unsure), attribute(zeta_key, 2), attribute(supports_critical_or_important_function, maybe)], Problems),
    Problems == [wrong_type(supports_critical_or_important_function), wrong_type(provider_implemented_recorded_changes), unknown_key(zeta_key)].
test(the_input_check_answers_once_for_a_malformed_profile) :-
    findall(Problems, dora_ict_subcontracting_rts_input_problems([attribute(UnboundKey, _Value), oops], Problems), Answers),
    Answers == [[wrong_type(profile)]],
    var(UnboundKey).
test(an_input_problem_refuses_every_query) :-
    Profile = [attribute(supports_critical_or_important_function, false), attribute(dora_entity_type, bank)],
    ict_subcontracting_duties_required(Profile, RequiredResult, RequiredCitations),
    ict_subcontracting_duties_complete(Profile, CompleteResult, CompleteCitations),
    ict_subcontracting_duties_outstanding(Profile, OutstandingResult, OutstandingCitations),
    ict_subcontracting_termination_grounds(Profile, GroundsResult, GroundsCitations),
    ict_subcontracting_termination_cases_occurred(Profile, CasesResult, CasesCitations),
    RequiredResult == input_problems([unknown_key(dora_entity_type)]),
    CompleteResult == input_problems([unknown_key(dora_entity_type)]),
    OutstandingResult == input_problems([unknown_key(dora_entity_type)]),
    GroundsResult == input_problems([unknown_key(dora_entity_type)]),
    CasesResult == input_problems([unknown_key(dora_entity_type)]),
    RequiredCitations == [],
    CompleteCitations == [],
    OutstandingCitations == [],
    GroundsCitations == [],
    CasesCitations == [].
test(a_present_duty_key_is_checked_even_by_required) :-
    Profile = [attribute(supports_critical_or_important_function, true), attribute(planned_implementation_timeline_documented, yes)],
    ict_subcontracting_duties_required(Profile, Result, _Citations),
    Result == input_problems([wrong_type(planned_implementation_timeline_documented)]).

test(incomplete_bound_is_rejected_for_a_complete_profile, fail) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile),
    ict_subcontracting_duties_complete(Profile, incomplete, _Citations).
test(every_other_bound_status_is_rejected, fail) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile),
    dora_ict_subcontracting_rts_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_ict_subcontracting_rts_status(Profile, Other).
test(cases_occurred_bound_to_a_wrong_list_is_rejected, fail) :-
    dora_ict_subcontracting_rts_profile_for(record_point_a_only, Profile),
    ict_subcontracting_termination_cases_occurred(Profile, cases_occurred([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval]), _Citations).

cp_test_names([complete_holds_with_the_verdict_bound, incomplete_holds_with_the_verdict_bound, required_list_holds_bound, outstanding_list_holds_bound, none_outstanding_holds_bound, scope_false_holds_bound_in_the_termination_queries, no_case_holds_bound, an_empty_profile_is_well_formed, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_unbound_element_is_not_an_attribute, a_bare_atom_element_is_not_an_attribute, a_dict_is_not_an_attribute_list, an_unbound_key_is_named_as_that_variable, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, a_number_key_is_an_unknown_key, the_value_beside_an_unknown_key_is_not_checked, numbers_are_never_in_type, an_unbound_value_of_a_contract_key_is_wrong_type, unsure_is_wrong_type_for_a_trigger_and_a_record_fact, unsure_is_in_type_for_a_judgement, a_duplicate_key_is_never_also_wrong_type, problems_come_in_contract_order_then_unknown_keys, the_input_check_answers_once_for_a_malformed_profile, an_input_problem_refuses_every_query, a_present_duty_key_is_checked_even_by_required]).
cp_test_fail_names([incomplete_bound_is_rejected_for_a_complete_profile, every_other_bound_status_is_rejected, cases_occurred_bound_to_a_wrong_list_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
