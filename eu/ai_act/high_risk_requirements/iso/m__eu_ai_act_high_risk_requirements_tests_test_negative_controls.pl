% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_high_risk_requirements_high_risk_requirements, [high_risk_requirements_status/2, high_risk_requirements_status_values/1]).
:- use_module(m__eu_ai_act_high_risk_requirements_fixtures, [high_risk_requirements_profile_for/2]).

subject_status(Subject, Status) :-
    high_risk_requirements_profile_for(Subject, Request),
    high_risk_requirements_status(Request, Status).

in_status_table(Status) :-
    high_risk_requirements_status_values(StatusValues),
    member(Status, StatusValues).

test(every_near_miss_atom_is_in_the_status_table) :-
    in_status_table(not_applicable_on_date),
    in_status_table(not_a_high_risk_ai_system),
    in_status_table(requirement_does_not_apply),
    in_status_table(compliance_required_by_31_december_2030),
    in_status_table(existing_system_without_significant_changes_not_covered),
    in_status_table(compliance_required_by_2_august_2030),
    in_status_table(requirement_applies_to_testing_data_sets_only),
    in_status_table(requirement_applies_and_the_simplified_form_may_be_used),
    in_status_table(requirement_applies),
    in_status_table(element_not_required),
    in_status_table(element_required_subject_to_an_open_condition),
    in_status_table(element_required).
test(general_date_positive) :-
    subject_status(annex_iii_system_the_day_before_the_general_date, not_applicable_on_date).
test(general_date_near_miss) :-
    subject_status(annex_iii_system_on_the_general_date, requirement_applies).
test(not_high_risk_positive) :-
    subject_status(system_classified_under_neither_route, not_a_high_risk_ai_system).
test(not_high_risk_near_miss) :-
    subject_status(system_classified_under_annex_iii_for_human_oversight, requirement_applies).
test(annex_i_date_positive) :-
    subject_status(annex_i_system_the_day_before_its_application_date, not_applicable_on_date).
test(annex_i_date_near_miss) :-
    subject_status(annex_i_system_on_its_application_date, requirement_applies).
test(minimum_logging_positive) :-
    subject_status(other_annex_iii_system_minimum_logging, requirement_does_not_apply).
test(minimum_logging_near_miss) :-
    subject_status(point_1_a_system_minimum_logging, requirement_applies).
test(separate_verification_positive) :-
    subject_status(separate_verification_excepted, requirement_does_not_apply).
test(separate_verification_near_miss) :-
    subject_status(separate_verification_without_the_disproportionate_view, requirement_applies).
test(annex_x_positive) :-
    subject_status(annex_x_component_the_day_before_its_deadline, compliance_required_by_31_december_2030).
test(annex_x_near_miss) :-
    subject_status(annex_x_component_on_its_deadline, requirement_applies).
test(not_covered_positive) :-
    subject_status(existing_system_without_significant_changes, existing_system_without_significant_changes_not_covered).
test(not_covered_near_miss) :-
    subject_status(existing_system_with_significant_changes, requirement_applies).
test(public_authority_positive) :-
    subject_status(public_authority_system_the_day_before_its_deadline, compliance_required_by_2_august_2030).
test(public_authority_near_miss) :-
    subject_status(public_authority_system_on_its_deadline, requirement_applies).
test(testing_data_sets_positive) :-
    subject_status(system_not_training_ai_models, requirement_applies_to_testing_data_sets_only).
test(testing_data_sets_near_miss) :-
    subject_status(system_training_ai_models, requirement_applies).
test(simplified_form_positive) :-
    subject_status(small_provider_technical_documentation, requirement_applies_and_the_simplified_form_may_be_used).
test(simplified_form_near_miss) :-
    subject_status(large_provider_technical_documentation, requirement_applies).
test(element_condition_positive) :-
    subject_status(not_a_component_of_products_photographs, element_not_required).
test(element_condition_near_miss) :-
    subject_status(component_of_products_photographs, element_required).
test(product_legislation_positive) :-
    subject_status(no_product_legislation_information, element_not_required).
test(product_legislation_near_miss) :-
    subject_status(product_legislation_information, element_required).
test(open_element_positive) :-
    subject_status(open_element_logging_mechanisms, element_required_subject_to_an_open_condition).
test(open_element_near_miss) :-
    subject_status(provider_identity_element, element_required).
test(missing_key_positive) :-
    subject_status(system_with_nothing_stated, indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii])).
test(unsure_judgement_positive) :-
    subject_status(system_with_an_unsure_design_change, needs_legal_review(open_textured(significant_changes_in_design_as_from_the_chapter_iii_date, cite(eu_reg_2024_1689_art_111_2)), _)).
test(duplicate_key_positive) :-
    subject_status(profile_with_a_duplicate_key, input_problems([duplicate_key(provider_is_an_sme_including_a_start_up_or_an_smc)])).

test(general_date_near_miss_is_not_waiting, fail) :-
    subject_status(annex_iii_system_on_the_general_date, not_applicable_on_date).
test(not_high_risk_near_miss_is_high_risk, fail) :-
    subject_status(system_classified_under_annex_iii_for_human_oversight, not_a_high_risk_ai_system).
test(annex_i_date_near_miss_is_not_waiting, fail) :-
    subject_status(annex_i_system_on_its_application_date, not_applicable_on_date).
test(minimum_logging_near_miss_applies, fail) :-
    subject_status(point_1_a_system_minimum_logging, requirement_does_not_apply).
test(separate_verification_near_miss_is_not_excepted, fail) :-
    subject_status(separate_verification_without_the_disproportionate_view, requirement_does_not_apply).
test(annex_x_near_miss_is_due, fail) :-
    subject_status(annex_x_component_on_its_deadline, compliance_required_by_31_december_2030).
test(not_covered_near_miss_is_covered, fail) :-
    subject_status(existing_system_with_significant_changes, existing_system_without_significant_changes_not_covered).
test(public_authority_near_miss_is_due, fail) :-
    subject_status(public_authority_system_on_its_deadline, compliance_required_by_2_august_2030).
test(testing_data_sets_near_miss_reaches_all_data_sets, fail) :-
    subject_status(system_training_ai_models, requirement_applies_to_testing_data_sets_only).
test(simplified_form_near_miss_has_no_simplified_form, fail) :-
    subject_status(large_provider_technical_documentation, requirement_applies_and_the_simplified_form_may_be_used).
test(element_condition_near_miss_is_required, fail) :-
    subject_status(component_of_products_photographs, element_not_required).
test(open_element_near_miss_is_not_open, fail) :-
    subject_status(provider_identity_element, element_required_subject_to_an_open_condition).
test(missing_key_is_not_a_final_answer, fail) :-
    subject_status(system_with_nothing_stated, requirement_applies).
test(unsure_judgement_is_not_settled, fail) :-
    subject_status(system_with_an_unsure_design_change, existing_system_without_significant_changes_not_covered).
test(duplicate_key_is_never_answered, fail) :-
    subject_status(profile_with_a_duplicate_key, requirement_applies_and_the_simplified_form_may_be_used).

cp_test_names([every_near_miss_atom_is_in_the_status_table, general_date_positive, general_date_near_miss, not_high_risk_positive, not_high_risk_near_miss, annex_i_date_positive, annex_i_date_near_miss, minimum_logging_positive, minimum_logging_near_miss, separate_verification_positive, separate_verification_near_miss, annex_x_positive, annex_x_near_miss, not_covered_positive, not_covered_near_miss, public_authority_positive, public_authority_near_miss, testing_data_sets_positive, testing_data_sets_near_miss, simplified_form_positive, simplified_form_near_miss, element_condition_positive, element_condition_near_miss, product_legislation_positive, product_legislation_near_miss, open_element_positive, open_element_near_miss, missing_key_positive, unsure_judgement_positive, duplicate_key_positive]).
cp_test_fail_names([general_date_near_miss_is_not_waiting, not_high_risk_near_miss_is_high_risk, annex_i_date_near_miss_is_not_waiting, minimum_logging_near_miss_applies, separate_verification_near_miss_is_not_excepted, annex_x_near_miss_is_due, not_covered_near_miss_is_covered, public_authority_near_miss_is_due, testing_data_sets_near_miss_reaches_all_data_sets, simplified_form_near_miss_has_no_simplified_form, element_condition_near_miss_is_required, open_element_near_miss_is_not_open, missing_key_is_not_a_final_answer, unsure_judgement_is_not_settled, duplicate_key_is_never_answered]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
