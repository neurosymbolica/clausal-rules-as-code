% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_ai_act_high_risk_requirements_high_risk_requirements, [high_risk_requirements_status/2, high_risk_requirements_status_values/1, high_risk_requirement_status/5, documentation_element_status/4]).
:- use_module(m__eu_ai_act_high_risk_requirements_kernel, [high_risk_requirements_input_problems/2]).
:- use_module(m__eu_ai_act_high_risk_requirements_fixtures, [high_risk_requirements_profile_for/2]).

subject_status(Subject, Status) :-
    high_risk_requirements_profile_for(Subject, Request),
    high_risk_requirements_status(Request, Status).

test(general_date_bound) :-
    subject_status(annex_iii_system_the_day_before_the_general_date, not_applicable_on_date).
test(applies_bound) :-
    subject_status(annex_iii_system_on_the_general_date, requirement_applies).
test(not_high_risk_bound) :-
    subject_status(system_classified_under_neither_route, not_a_high_risk_ai_system).
test(annex_i_date_bound) :-
    subject_status(annex_i_system_the_day_before_its_application_date, not_applicable_on_date).
test(own_condition_bound) :-
    subject_status(other_annex_iii_system_minimum_logging, requirement_does_not_apply).
test(annex_x_bound) :-
    subject_status(annex_x_component_the_day_before_its_deadline, compliance_required_by_31_december_2030).
test(not_covered_bound) :-
    subject_status(existing_system_without_significant_changes, existing_system_without_significant_changes_not_covered).
test(public_authority_bound) :-
    subject_status(public_authority_system_the_day_before_its_deadline, compliance_required_by_2_august_2030).
test(testing_data_sets_bound) :-
    subject_status(system_not_training_ai_models, requirement_applies_to_testing_data_sets_only).
test(simplified_form_bound) :-
    subject_status(small_provider_technical_documentation, requirement_applies_and_the_simplified_form_may_be_used).
test(element_not_required_bound) :-
    subject_status(not_a_component_of_products_photographs, element_not_required).
test(open_element_bound) :-
    subject_status(open_element_logging_mechanisms, element_required_subject_to_an_open_condition).
test(element_required_bound) :-
    subject_status(provider_identity_element, element_required).
test(missing_key_bound) :-
    subject_status(system_with_nothing_stated, indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii])).
test(citations_bound_in_another_order) :-
    high_risk_requirements_profile_for(annex_iii_system_the_day_before_the_general_date, requirement_query(Profile, Requirement, Day)),
    high_risk_requirement_status(Profile, Requirement, Day, not_applicable_on_date, Citations),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2024_1689_art_113_c_ii), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)], Sorted).
test(an_unbound_profile_is_not_an_attribute_list) :-
    high_risk_requirements_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    high_risk_requirements_input_problems([attribute(system_is_a_component_of_products, true)|_], [wrong_type(profile)]).
test(a_list_with_a_foreign_item_is_not_an_attribute_list) :-
    high_risk_requirements_input_problems([attribute(system_is_a_component_of_products, true), foreign], [wrong_type(profile)]).
test(a_well_formed_profile_has_no_problem) :-
    high_risk_requirements_input_problems([attribute(intended_to_be_used_by_public_authorities, unsure), attribute(system_is_a_component_of_products, false)], []).
test(an_empty_profile_has_no_problem) :-
    high_risk_requirements_input_problems([], []).
test(a_crisp_key_refuses_unsure) :-
    high_risk_requirements_input_problems([attribute(system_is_a_component_of_products, unsure)], [wrong_type(system_is_a_component_of_products)]).
test(an_unbound_value_is_a_wrong_type) :-
    high_risk_requirements_input_problems([attribute(intended_to_be_used_by_public_authorities, _)], [wrong_type(intended_to_be_used_by_public_authorities)]).
test(contract_problems_come_before_unknown_keys) :-
    high_risk_requirements_input_problems([attribute(foreign_key, true), attribute(system_is_a_high_risk_ai_system_listed_in_annex_iii, maybe)], [wrong_type(system_is_a_high_risk_ai_system_listed_in_annex_iii), unknown_key(foreign_key)]).
test(an_unknown_key_repeated_is_named_once) :-
    high_risk_requirements_input_problems([attribute(foreign_key, true), attribute(foreign_key, false)], [unknown_key(foreign_key)]).
test(a_duplicate_key_is_never_also_a_wrong_type) :-
    high_risk_requirements_input_problems([attribute(system_is_a_component_of_products, maybe), attribute(system_is_a_component_of_products, maybe)], [duplicate_key(system_is_a_component_of_products)]).
test(an_impossible_day_is_a_wrong_type) :-
    high_risk_requirement_status([], risk_management_system, date(2027, 2, 29), input_problems([wrong_type(assessment_date)]), []).
test(an_unbound_day_is_a_wrong_type) :-
    high_risk_requirement_status([], risk_management_system, _, input_problems([wrong_type(assessment_date)]), []).
test(profile_problems_come_before_argument_problems) :-
    high_risk_requirement_status([foreign], unknown_requirement, date(2028, 13, 1), input_problems([wrong_type(profile), wrong_type(requirement), wrong_type(assessment_date)]), []).
test(an_unknown_element_is_a_wrong_type) :-
    documentation_element_status([foreign], unknown_element, input_problems([wrong_type(profile), wrong_type(element)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    high_risk_requirements_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, requirement_applies),
    subject_status(annex_iii_system_on_the_general_date, Other).

cp_test_names([general_date_bound, applies_bound, not_high_risk_bound, annex_i_date_bound, own_condition_bound, annex_x_bound, not_covered_bound, public_authority_bound, testing_data_sets_bound, simplified_form_bound, element_not_required_bound, open_element_bound, element_required_bound, missing_key_bound, citations_bound_in_another_order, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_list_with_a_foreign_item_is_not_an_attribute_list, a_well_formed_profile_has_no_problem, an_empty_profile_has_no_problem, a_crisp_key_refuses_unsure, an_unbound_value_is_a_wrong_type, contract_problems_come_before_unknown_keys, an_unknown_key_repeated_is_named_once, a_duplicate_key_is_never_also_a_wrong_type, an_impossible_day_is_a_wrong_type, an_unbound_day_is_a_wrong_type, profile_problems_come_before_argument_problems, an_unknown_element_is_a_wrong_type]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
