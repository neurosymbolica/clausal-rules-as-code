% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_gpai_models_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_gpai_models_gpai_models, [gpai_models_status/2, gpai_models_status_values/1, systemic_risk_classification_status/4, systemic_risk_notification_status/5, provider_obligation_status/5, documentation_elements/3]).
:- use_module(m__eu_ai_act_gpai_models_kernel, [gpai_models_input_problems/2]).
:- use_module(m__eu_ai_act_gpai_models_fixtures, [gpai_models_profile_for/2]).

bound_status(Subject, Status) :-
    gpai_models_profile_for(Subject, Request),
    gpai_models_status(Request, Status).

other_bound_status(Subject) :-
    gpai_models_profile_for(Subject, Request),
    findall(Status, gpai_models_status(Request, Status), [BaselineStatus]),
    gpai_models_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    gpai_models_status(Request, Other).

test(classification_not_applicable_holds_bound) :-
    bound_status(classification_before_chapter_five_applies, not_applicable_on_date).
test(classification_not_general_purpose_holds_bound) :-
    bound_status(classification_research_model, not_a_general_purpose_ai_model).
test(classification_with_systemic_risk_holds_bound) :-
    bound_status(classification_above_the_computation_threshold, general_purpose_ai_model_with_systemic_risk).
test(classification_without_systemic_risk_holds_bound) :-
    bound_status(classification_at_the_computation_threshold, general_purpose_ai_model_without_systemic_risk).
test(notification_not_general_purpose_holds_bound) :-
    bound_status(notification_not_general_purpose, not_a_general_purpose_ai_model).
test(notification_no_duty_holds_bound) :-
    bound_status(notification_at_the_computation_threshold, no_notification_duty).
test(notification_late_holds_bound) :-
    bound_status(notification_the_day_after_the_two_week_day, notification_after_the_time_limit).
test(notification_within_holds_bound) :-
    bound_status(notification_on_the_two_week_day, notification_within_the_time_limit).
test(obligation_not_applicable_holds_bound) :-
    bound_status(obligation_copyright_policy_before_chapter_five, not_applicable_on_date).
test(obligation_not_general_purpose_holds_bound) :-
    bound_status(obligation_cooperation_research_model, not_a_general_purpose_ai_model).
test(obligation_does_not_apply_holds_bound) :-
    bound_status(obligation_representative_union_provider, obligation_does_not_apply).
test(obligation_compliance_required_holds_bound) :-
    bound_status(obligation_copyright_policy_on_1_august_2027, compliance_required_by_2_august_2027).
test(obligation_applies_holds_bound) :-
    bound_status(obligation_copyright_policy_on_2_august_2027, obligation_applies).
test(the_citations_hold_bound) :-
    gpai_models_profile_for(obligation_representative_union_provider, obligation(Profile, Obligation, AssessmentDate)),
    provider_obligation_status(Profile, Obligation, AssessmentDate, obligation_does_not_apply, [cite(eu_reg_2024_1689_art_54_1), cite(eu_reg_2024_1689_art_54_6)]).
test(the_elements_hold_bound) :-
    documentation_elements(additional_technical_documentation_for_models_with_systemic_risk, [evaluation_strategies_and_results, adversarial_testing_and_model_adaptation_measures, system_architecture], [cite(eu_reg_2024_1689_annex_xi), cite(eu_reg_2024_1689_annex_xi_section_2), cite(eu_reg_2024_1689_annex_xi_section_2_1), cite(eu_reg_2024_1689_annex_xi_section_2_2), cite(eu_reg_2024_1689_annex_xi_section_2_3)]).
test(a_well_formed_profile_has_no_problem) :-
    gpai_models_input_problems([attribute(general_purpose_ai_model, true), attribute(high_impact_capabilities, unsure)], []).
test(the_empty_profile_has_no_problem) :-
    gpai_models_input_problems([], []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    gpai_models_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    gpai_models_input_problems([attribute(general_purpose_ai_model, true)|_], [wrong_type(profile)]).
test(an_atom_is_not_an_attribute_list) :-
    gpai_models_input_problems(profile, [wrong_type(profile)]).
test(a_foreign_element_makes_it_not_an_attribute_list) :-
    gpai_models_input_problems([attribute(colour, blue), colour], [wrong_type(profile)]).
test(an_unbound_element_makes_it_not_an_attribute_list) :-
    gpai_models_input_problems([attribute(general_purpose_ai_model, true), _], [wrong_type(profile)]).
test(a_number_key_is_an_unknown_key) :-
    gpai_models_input_problems([attribute(7, true)], [unknown_key(7)]).
test(an_unbound_value_is_a_wrong_type) :-
    gpai_models_input_problems([attribute(high_impact_capabilities, _)], [wrong_type(high_impact_capabilities)]).
test(a_crisp_key_given_unsure_is_a_wrong_type) :-
    gpai_models_input_problems([attribute(provider_established_in_a_third_country, unsure)], [wrong_type(provider_established_in_a_third_country)]).
test(a_judgement_given_yes_is_a_wrong_type) :-
    gpai_models_input_problems([attribute(general_purpose_ai_model, yes)], [wrong_type(general_purpose_ai_model)]).
test(a_negative_computation_is_a_wrong_type) :-
    gpai_models_input_problems([attribute(cumulative_training_computation_in_floating_point_operations, -1)], [wrong_type(cumulative_training_computation_in_floating_point_operations)]).
test(a_float_computation_is_a_wrong_type) :-
    gpai_models_input_problems([attribute(cumulative_training_computation_in_floating_point_operations, 1.0e+25)], [wrong_type(cumulative_training_computation_in_floating_point_operations)]).
test(an_atom_computation_is_a_wrong_type) :-
    gpai_models_input_problems([attribute(cumulative_training_computation_in_floating_point_operations, large)], [wrong_type(cumulative_training_computation_in_floating_point_operations)]).
test(a_very_large_integer_is_well_typed) :-
    gpai_models_input_problems([attribute(cumulative_training_computation_in_floating_point_operations, 10000000000000000000000001)], []).
test(a_duplicate_with_equal_values_is_named_once) :-
    gpai_models_input_problems([attribute(general_purpose_ai_model, true), attribute(general_purpose_ai_model, true)], [duplicate_key(general_purpose_ai_model)]).
test(a_duplicate_is_never_also_a_wrong_type) :-
    gpai_models_input_problems([attribute(placed_on_the_market_before_2_august_2025, maybe), attribute(placed_on_the_market_before_2_august_2025, true)], [duplicate_key(placed_on_the_market_before_2_august_2025)]).
test(a_repeated_unknown_key_is_named_once) :-
    gpai_models_input_problems([attribute(colour, blue), attribute(colour, red)], [unknown_key(colour)]).
test(problems_come_in_contract_order_then_unknown_keys) :-
    gpai_models_input_problems([attribute(colour, blue), attribute(placed_on_the_market_before_2_august_2025, maybe), attribute(general_purpose_ai_model, true), attribute(general_purpose_ai_model, true), attribute(size, big)], [duplicate_key(general_purpose_ai_model), wrong_type(placed_on_the_market_before_2_august_2025), unknown_key(colour), unknown_key(size)]).
test(the_input_check_yields_one_solution) :-
    findall(Problems, gpai_models_input_problems([attribute(colour, blue), attribute(general_purpose_ai_model, true)], Problems), Solutions),
    Solutions == [[unknown_key(colour)]].
test(classification_profile_problems_come_before_the_date) :-
    systemic_risk_classification_status([attribute(colour, blue)], not_a_date, input_problems([unknown_key(colour), wrong_type(assessment_date)]), []).
test(classification_unbound_date_is_a_wrong_type) :-
    systemic_risk_classification_status([], _, input_problems([wrong_type(assessment_date)]), []).
test(classification_unbound_profile_is_a_wrong_type) :-
    systemic_risk_classification_status(_, date(2026, 1, 1), input_problems([wrong_type(profile)]), []).
test(classification_29_february_2027_is_not_a_day) :-
    systemic_risk_classification_status([], date(2027, 2, 29), input_problems([wrong_type(assessment_date)]), []).
test(obligation_problems_come_in_order) :-
    provider_obligation_status([attribute(colour, blue)], swimming, not_a_date, input_problems([unknown_key(colour), wrong_type(obligation), wrong_type(assessment_date)]), []).
test(notification_bad_trigger_only) :-
    systemic_risk_notification_status([], not_a_date, date(2026, 3, 1), input_problems([wrong_type(trigger_date)]), []).
test(notification_both_dates_bad) :-
    systemic_risk_notification_status([], not_a_date, not_a_date, input_problems([wrong_type(trigger_date), wrong_type(notification_date)]), []).
test(notification_before_trigger_is_the_added_check) :-
    systemic_risk_notification_status([attribute(general_purpose_ai_model, true)], date(2026, 3, 1), date(2026, 2, 28), input_problems([wrong_type(notification_date)]), []).
test(documentation_unknown_document) :-
    documentation_elements(brochure, input_problems([wrong_type(document)]), []).
test(documentation_obligation_atom_that_is_not_a_document) :-
    documentation_elements(copyright_policy, input_problems([wrong_type(document)]), []).

test(no_other_status_holds_at_the_threshold, fail) :-
    other_bound_status(classification_at_the_computation_threshold).
test(no_other_status_holds_on_the_two_week_day, fail) :-
    other_bound_status(notification_on_the_two_week_day).
test(no_other_status_holds_for_the_union_provider, fail) :-
    other_bound_status(obligation_representative_union_provider).
test(the_elements_in_another_order_do_not_hold, fail) :-
    documentation_elements(additional_technical_documentation_for_models_with_systemic_risk, [system_architecture, evaluation_strategies_and_results, adversarial_testing_and_model_adaptation_measures], _).
test(notification_on_the_trigger_day_passes_the_added_check, fail) :-
    systemic_risk_notification_status([attribute(general_purpose_ai_model, true), attribute(cumulative_training_computation_in_floating_point_operations, 0), attribute(high_impact_capabilities, true), attribute(placed_on_the_market_before_2_august_2025, false)], date(2026, 3, 1), date(2026, 3, 1), input_problems(_), _).

cp_test_names([classification_not_applicable_holds_bound, classification_not_general_purpose_holds_bound, classification_with_systemic_risk_holds_bound, classification_without_systemic_risk_holds_bound, notification_not_general_purpose_holds_bound, notification_no_duty_holds_bound, notification_late_holds_bound, notification_within_holds_bound, obligation_not_applicable_holds_bound, obligation_not_general_purpose_holds_bound, obligation_does_not_apply_holds_bound, obligation_compliance_required_holds_bound, obligation_applies_holds_bound, the_citations_hold_bound, the_elements_hold_bound, a_well_formed_profile_has_no_problem, the_empty_profile_has_no_problem, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_atom_is_not_an_attribute_list, a_foreign_element_makes_it_not_an_attribute_list, an_unbound_element_makes_it_not_an_attribute_list, a_number_key_is_an_unknown_key, an_unbound_value_is_a_wrong_type, a_crisp_key_given_unsure_is_a_wrong_type, a_judgement_given_yes_is_a_wrong_type, a_negative_computation_is_a_wrong_type, a_float_computation_is_a_wrong_type, an_atom_computation_is_a_wrong_type, a_very_large_integer_is_well_typed, a_duplicate_with_equal_values_is_named_once, a_duplicate_is_never_also_a_wrong_type, a_repeated_unknown_key_is_named_once, problems_come_in_contract_order_then_unknown_keys, the_input_check_yields_one_solution, classification_profile_problems_come_before_the_date, classification_unbound_date_is_a_wrong_type, classification_unbound_profile_is_a_wrong_type, classification_29_february_2027_is_not_a_day, obligation_problems_come_in_order, notification_bad_trigger_only, notification_both_dates_bad, notification_before_trigger_is_the_added_check, documentation_unknown_document, documentation_obligation_atom_that_is_not_a_document]).
cp_test_fail_names([no_other_status_holds_at_the_threshold, no_other_status_holds_on_the_two_week_day, no_other_status_holds_for_the_union_provider, the_elements_in_another_order_do_not_hold, notification_on_the_trigger_day_passes_the_added_check]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
