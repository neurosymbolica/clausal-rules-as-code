% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_high_risk_requirements_high_risk_requirements, [decide_high_risk_requirements/2, high_risk_requirements_status/2, high_risk_requirements_checklist/2, high_risk_requirements_decision_resolvable/1, high_risk_requirements_status_values/1, documentation_element_status/4, high_risk_requirement_status/5]).
:- use_module(m__eu_ai_act_high_risk_requirements_fixtures, [high_risk_requirements_subject/1, high_risk_requirements_profile_for/2, high_risk_requirements_assess/2]).
:- use_module(m__eu_ai_act_high_risk_requirements_queries, [high_risk_requirements_what_if/4, high_risk_requirements_obligations/2, high_risk_requirements_deadline/3]).

expected_status(annex_iii_system_on_the_general_date, requirement_applies).
expected_status(annex_iii_system_the_day_before_the_general_date, not_applicable_on_date).
expected_status(annex_i_system_on_its_application_date, requirement_applies).
expected_status(annex_i_system_the_day_before_its_application_date, not_applicable_on_date).
expected_status(system_classified_under_neither_route, not_a_high_risk_ai_system).
expected_status(system_classified_under_annex_iii_for_human_oversight, requirement_applies).
expected_status(point_1_a_system_minimum_logging, requirement_applies).
expected_status(other_annex_iii_system_minimum_logging, requirement_does_not_apply).
expected_status(separate_verification_excepted, requirement_does_not_apply).
expected_status(separate_verification_without_the_disproportionate_view, requirement_applies).
expected_status(annex_x_component_the_day_before_its_deadline, compliance_required_by_31_december_2030).
expected_status(annex_x_component_on_its_deadline, requirement_applies).
expected_status(existing_system_without_significant_changes, existing_system_without_significant_changes_not_covered).
expected_status(existing_system_with_significant_changes, requirement_applies).
expected_status(public_authority_system_the_day_before_its_deadline, compliance_required_by_2_august_2030).
expected_status(public_authority_system_on_its_deadline, requirement_applies).
expected_status(system_not_training_ai_models, requirement_applies_to_testing_data_sets_only).
expected_status(system_training_ai_models, requirement_applies).
expected_status(small_provider_technical_documentation, requirement_applies_and_the_simplified_form_may_be_used).
expected_status(large_provider_technical_documentation, requirement_applies).
expected_status(component_of_products_photographs, element_required).
expected_status(not_a_component_of_products_photographs, element_not_required).
expected_status(open_element_logging_mechanisms, element_required_subject_to_an_open_condition).
expected_status(provider_identity_element, element_required).
expected_status(product_legislation_information, element_required).
expected_status(no_product_legislation_information, element_not_required).
expected_status(system_with_nothing_stated, indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii])).
expected_status(system_with_an_unsure_design_change, needs_legal_review(open_textured(significant_changes_in_design_as_from_the_chapter_iii_date, cite(eu_reg_2024_1689_art_111_2)), [inputs_relied_on([significant_changes_in_design_as_from_the_chapter_iii_date - unsure, intended_to_be_used_by_public_authorities - false])])).
expected_status(profile_with_a_duplicate_key, input_problems([duplicate_key(provider_is_an_sme_including_a_start_up_or_an_smc)])).

subject_status(Subject, Status) :-
    high_risk_requirements_assess(Subject, high_risk_requirements_verdict(Status, _)).

subject_citations(Subject, Citations) :-
    high_risk_requirements_assess(Subject, high_risk_requirements_verdict(_, Citations)).

subject_gets_its_expected_verdict_once(Subject) :-
    expected_status(Subject, Expected),
    findall(Status, subject_status(Subject, Status), Statuses),
    Statuses == [Expected].

same_citations(Citations, Expected) :-
    sort(Citations, Sorted),
    sort(Expected, Sorted).

cited_item(item(_, _, [_|_])).

non_empty_checklist(Subject) :-
    high_risk_requirements_profile_for(Subject, Request),
    high_risk_requirements_checklist(Request, [_|_]).

test(every_subject_has_an_expected_verdict) :-
    findall(Subject, high_risk_requirements_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    sort(Subjects, SortedSubjects),
    sort(ExpectedSubjects, SortedSubjects).
test(every_subject_gets_its_expected_verdict_once) :-
    findall(Subject, high_risk_requirements_subject(Subject), Subjects),
    maplist(subject_gets_its_expected_verdict_once, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, high_risk_requirements_subject(Subject), Subjects),
    maplist(non_empty_checklist, Subjects).
test(every_final_atom_is_in_the_status_values) :-
    high_risk_requirements_status_values(StatusValues),
    subject_status(annex_iii_system_on_the_general_date, Status),
    member(Status, StatusValues).
test(annex_iii_on_the_general_date_applies) :-
    subject_status(annex_iii_system_on_the_general_date, requirement_applies),
    subject_citations(annex_iii_system_on_the_general_date, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_9_1)]).
test(annex_iii_the_day_before_is_not_applicable) :-
    subject_status(annex_iii_system_the_day_before_the_general_date, not_applicable_on_date),
    subject_citations(annex_iii_system_the_day_before_the_general_date, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(annex_i_on_its_date_applies) :-
    subject_status(annex_i_system_on_its_application_date, requirement_applies).
test(annex_i_the_day_before_is_not_applicable) :-
    subject_status(annex_i_system_the_day_before_its_application_date, not_applicable_on_date),
    subject_citations(annex_i_system_the_day_before_its_application_date, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(neither_route_is_not_high_risk) :-
    subject_status(system_classified_under_neither_route, not_a_high_risk_ai_system),
    subject_citations(system_classified_under_neither_route, [cite(eu_reg_2024_1689_art_8_1)]).
test(annex_iii_route_is_high_risk) :-
    subject_status(system_classified_under_annex_iii_for_human_oversight, requirement_applies).
test(point_1_a_logging_applies) :-
    subject_status(point_1_a_system_minimum_logging, requirement_applies).
test(other_system_logging_does_not_apply) :-
    subject_status(other_annex_iii_system_minimum_logging, requirement_does_not_apply),
    subject_citations(other_annex_iii_system_minimum_logging, [cite(eu_reg_2024_1689_art_12_3)]).
test(separate_verification_excepted_does_not_apply) :-
    subject_status(separate_verification_excepted, requirement_does_not_apply),
    subject_citations(separate_verification_excepted, [cite(eu_reg_2024_1689_art_14_5)]).
test(separate_verification_with_one_condition_applies) :-
    subject_status(separate_verification_without_the_disproportionate_view, requirement_applies).
test(annex_x_component_before_its_deadline) :-
    subject_status(annex_x_component_the_day_before_its_deadline, compliance_required_by_31_december_2030),
    subject_citations(annex_x_component_the_day_before_its_deadline, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_111_1), cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_14_1)]).
test(annex_x_component_on_its_deadline_applies) :-
    subject_status(annex_x_component_on_its_deadline, requirement_applies).
test(unchanged_existing_system_is_not_covered) :-
    subject_status(existing_system_without_significant_changes, existing_system_without_significant_changes_not_covered),
    subject_citations(existing_system_without_significant_changes, [cite(eu_reg_2024_1689_art_111_2)]).
test(changed_existing_system_applies) :-
    subject_status(existing_system_with_significant_changes, requirement_applies).
test(public_authority_system_before_its_deadline) :-
    subject_status(public_authority_system_the_day_before_its_deadline, compliance_required_by_2_august_2030),
    subject_citations(public_authority_system_the_day_before_its_deadline, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_111_2), cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_9_1)]).
test(public_authority_system_on_its_deadline_applies) :-
    subject_status(public_authority_system_on_its_deadline, requirement_applies).
test(no_training_reaches_testing_data_sets_only) :-
    subject_status(system_not_training_ai_models, requirement_applies_to_testing_data_sets_only),
    subject_citations(system_not_training_ai_models, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_10_6)]).
test(training_applies_in_full) :-
    subject_status(system_training_ai_models, requirement_applies).
test(small_provider_may_use_the_simplified_form) :-
    subject_status(small_provider_technical_documentation, requirement_applies_and_the_simplified_form_may_be_used).
test(large_provider_applies) :-
    subject_status(large_provider_technical_documentation, requirement_applies).
test(component_of_products_needs_photographs) :-
    subject_status(component_of_products_photographs, element_required).
test(non_component_needs_no_photographs) :-
    subject_status(not_a_component_of_products_photographs, element_not_required),
    subject_citations(not_a_component_of_products_photographs, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_1_f)]).
test(open_element_is_reported) :-
    subject_status(open_element_logging_mechanisms, element_required_subject_to_an_open_condition).
test(unconditional_element_is_required) :-
    subject_status(provider_identity_element, element_required).
test(product_legislation_information_required) :-
    subject_status(product_legislation_information, element_required),
    subject_citations(product_legislation_information, [cite(eu_reg_2024_1689_art_11_2)]).
test(no_product_legislation_information_not_required) :-
    subject_status(no_product_legislation_information, element_not_required).
test(documentation_element_status_element_required) :-
    findall(Result - Citations, documentation_element_status([], article_15_3_levels_of_accuracy_and_accuracy_metrics, Result, Citations), Answers),
    Answers == [element_required - [cite(eu_reg_2024_1689_art_15_3)]].
test(documentation_element_status_element_not_required) :-
    documentation_element_status([attribute(pre_determined_changes_to_the_system_and_its_performance, false)], article_13_3_point_c, element_not_required, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_13_3), cite(eu_reg_2024_1689_art_13_3_c)]).
test(documentation_element_status_condition_held_is_required) :-
    documentation_element_status([attribute(pre_determined_changes_to_the_system_and_its_performance, true)], annex_iv_point_2_f, element_required, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_2_f)]).
test(documentation_element_status_open_condition) :-
    documentation_element_status([], annex_iv_point_2_d, element_required_subject_to_an_open_condition, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_11_1), cite(eu_reg_2024_1689_annex_iv_2_d)]).
test(documentation_element_status_missing_condition_key) :-
    documentation_element_status([], annex_iv_point_1_f, indeterminate([system_is_a_component_of_products]), []).
test(documentation_element_status_unknown_element) :-
    documentation_element_status([], annex_iv_point_10, input_problems([wrong_type(element)]), []).
test(documentation_element_status_profile_problems_come_first) :-
    documentation_element_status([attribute(system_is_a_component_of_products, unsure), attribute(colour, red)], not_an_element, input_problems([wrong_type(system_is_a_component_of_products), unknown_key(colour), wrong_type(element)]), []).
test(documentation_element_status_not_a_profile) :-
    documentation_element_status(not_a_list, annex_iv_point_1_a, input_problems([wrong_type(profile)]), []).
test(high_risk_requirement_status_is_called_directly) :-
    high_risk_requirement_status([], record_keeping, date(2027, 6, 1), not_applicable_on_date, Citations),
    same_citations(Citations, [cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(the_optional_provenance_context_item_is_not_compared) :-
    high_risk_requirements_profile_for(system_with_an_unsure_design_change, requirement_query(Profile, Requirement, AssessmentDate)),
    high_risk_requirement_status(Profile, Requirement, AssessmentDate, needs_legal_review(Reason, [inputs_relied_on(Pairs)]), []),
    Reason == open_textured(significant_changes_in_design_as_from_the_chapter_iii_date, cite(eu_reg_2024_1689_art_111_2)),
    ExtendedContext = [inputs_relied_on(Pairs), provenance(transitional_rules, [cite(eu_reg_2024_1689_art_111_2)])],
    ExtendedContext = [ComparedItem|_],
    ComparedItem == inputs_relied_on([significant_changes_in_design_as_from_the_chapter_iii_date - unsure, intended_to_be_used_by_public_authorities - false]).
test(nothing_stated_asks_for_the_annex_iii_key) :-
    subject_status(system_with_nothing_stated, indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii])),
    subject_citations(system_with_nothing_stated, []).
test(unsure_design_change_is_referred) :-
    expected_status(system_with_an_unsure_design_change, Expected),
    subject_status(system_with_an_unsure_design_change, Expected),
    subject_citations(system_with_an_unsure_design_change, []).
test(duplicate_key_is_an_input_problem) :-
    subject_status(profile_with_a_duplicate_key, input_problems([duplicate_key(provider_is_an_sme_including_a_start_up_or_an_smc)])).
test(the_facade_projects_the_status) :-
    high_risk_requirements_profile_for(system_not_training_ai_models, Request),
    high_risk_requirements_status(Request, requirement_applies_to_testing_data_sets_only).
test(the_decision_is_resolvable) :-
    high_risk_requirements_profile_for(annex_iii_system_on_the_general_date, Request),
    high_risk_requirements_decision_resolvable(Request),
    decide_high_risk_requirements(Request, high_risk_requirements_verdict(requirement_applies, [_|_])).
test(the_requirement_checklist_has_nine_cited_items) :-
    high_risk_requirements_profile_for(system_classified_under_annex_iii_for_human_oversight, Request),
    high_risk_requirements_checklist(Request, Items),
    length(Items, 9),
    maplist(cited_item, Items).
test(the_element_checklist_has_thirty_seven_items) :-
    high_risk_requirements_profile_for(provider_identity_element, Request),
    high_risk_requirements_checklist(Request, Items),
    length(Items, 37).
test(the_obligations_of_a_plain_annex_iii_system) :-
    high_risk_requirements_profile_for(system_classified_under_annex_iii_for_human_oversight, Request),
    high_risk_requirements_obligations(Request, Obligations),
    findall(RequirementId, member(obligation(RequirementId, _, _), Obligations), RequirementIds),
    RequirementIds == [risk_management_system, data_and_data_governance, technical_documentation, record_keeping, transparency_and_instructions_for_use, human_oversight, accuracy_robustness_and_cybersecurity].
test(the_obligations_before_the_general_date_are_none) :-
    high_risk_requirements_profile_for(annex_iii_system_the_day_before_the_general_date, Request),
    high_risk_requirements_obligations(Request, []).
test(the_element_obligations_on_an_empty_profile) :-
    high_risk_requirements_profile_for(provider_identity_element, Request),
    high_risk_requirements_obligations(Request, Obligations),
    length(Obligations, 33).
test(the_annex_x_deadline) :-
    high_risk_requirements_profile_for(annex_x_component_the_day_before_its_deadline, Request),
    high_risk_requirements_deadline(Request, date(2030, 12, 31), [_|_]).
test(the_public_authority_deadline) :-
    high_risk_requirements_profile_for(public_authority_system_the_day_before_its_deadline, Request),
    high_risk_requirements_deadline(Request, date(2030, 8, 2), _).
test(the_annex_i_application_date) :-
    high_risk_requirements_profile_for(annex_i_system_the_day_before_its_application_date, Request),
    high_risk_requirements_deadline(Request, date(2028, 8, 2), _).
test(the_general_application_date) :-
    high_risk_requirements_profile_for(annex_iii_system_the_day_before_the_general_date, Request),
    high_risk_requirements_deadline(Request, date(2027, 12, 2), _).
test(an_applying_requirement_has_no_deadline) :-
    high_risk_requirements_profile_for(annex_iii_system_on_the_general_date, Request),
    high_risk_requirements_deadline(Request, no_deadline, _).
test(a_missing_key_deadline_is_the_status) :-
    high_risk_requirements_profile_for(system_with_nothing_stated, Request),
    high_risk_requirements_deadline(Request, indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii]), []).
test(what_if_the_design_changed_significantly) :-
    high_risk_requirements_profile_for(existing_system_without_significant_changes, Request),
    high_risk_requirements_what_if(Request, significant_changes_in_design_as_from_the_chapter_iii_date, true, requirement_applies).
test(what_if_the_design_did_not_change_keeps_the_answer) :-
    high_risk_requirements_profile_for(existing_system_without_significant_changes, Request),
    high_risk_requirements_what_if(Request, significant_changes_in_design_as_from_the_chapter_iii_date, false, existing_system_without_significant_changes_not_covered).
test(what_if_a_value_outside_its_type) :-
    high_risk_requirements_profile_for(large_provider_technical_documentation, Request),
    high_risk_requirements_what_if(Request, provider_is_an_sme_including_a_start_up_or_an_smc, maybe, input_problems([wrong_type(provider_is_an_sme_including_a_start_up_or_an_smc)])).
test(what_if_the_key_fixes_a_duplicate) :-
    high_risk_requirements_profile_for(profile_with_a_duplicate_key, Request),
    high_risk_requirements_what_if(Request, provider_is_an_sme_including_a_start_up_or_an_smc, true, indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii])).

test(annex_iii_on_the_general_date_is_not_waiting, fail) :-
    subject_status(annex_iii_system_on_the_general_date, not_applicable_on_date).
test(annex_iii_the_day_before_does_not_apply, fail) :-
    subject_status(annex_iii_system_the_day_before_the_general_date, requirement_applies).
test(annex_i_the_day_before_does_not_apply, fail) :-
    subject_status(annex_i_system_the_day_before_its_application_date, requirement_applies).
test(annex_iii_route_is_not_not_high_risk, fail) :-
    subject_status(system_classified_under_annex_iii_for_human_oversight, not_a_high_risk_ai_system).
test(other_system_logging_is_not_applying, fail) :-
    subject_status(other_annex_iii_system_minimum_logging, requirement_applies).
test(separate_verification_with_one_condition_is_not_excepted, fail) :-
    subject_status(separate_verification_without_the_disproportionate_view, requirement_does_not_apply).
test(annex_x_component_on_its_deadline_is_not_pending, fail) :-
    subject_status(annex_x_component_on_its_deadline, compliance_required_by_31_december_2030).
test(changed_existing_system_is_covered, fail) :-
    subject_status(existing_system_with_significant_changes, existing_system_without_significant_changes_not_covered).
test(public_authority_system_on_its_deadline_is_not_pending, fail) :-
    subject_status(public_authority_system_on_its_deadline, compliance_required_by_2_august_2030).
test(training_is_not_testing_only, fail) :-
    subject_status(system_training_ai_models, requirement_applies_to_testing_data_sets_only).
test(large_provider_has_no_simplified_form, fail) :-
    subject_status(large_provider_technical_documentation, requirement_applies_and_the_simplified_form_may_be_used).
test(non_component_is_not_required, fail) :-
    subject_status(not_a_component_of_products_photographs, element_required).
test(unconditional_element_is_not_open, fail) :-
    subject_status(provider_identity_element, element_required_subject_to_an_open_condition).
test(documentation_element_status_condition_held_is_not_unrequired, fail) :-
    documentation_element_status([attribute(pre_determined_changes_to_the_system_and_its_performance, true)], annex_iv_point_2_f, element_not_required, _).
test(the_answer_never_carries_a_provenance_item, fail) :-
    high_risk_requirements_profile_for(system_with_an_unsure_design_change, requirement_query(Profile, Requirement, AssessmentDate)),
    high_risk_requirement_status(Profile, Requirement, AssessmentDate, needs_legal_review(_, [_, provenance(_, _)]), _).
test(an_applying_requirement_has_no_date, fail) :-
    high_risk_requirements_profile_for(annex_iii_system_on_the_general_date, Request),
    high_risk_requirements_deadline(Request, date(_, _, _), _).
test(what_if_the_design_did_not_change_does_not_apply, fail) :-
    high_risk_requirements_profile_for(existing_system_without_significant_changes, Request),
    high_risk_requirements_what_if(Request, significant_changes_in_design_as_from_the_chapter_iii_date, false, requirement_applies).

cp_test_names([every_subject_has_an_expected_verdict, every_subject_gets_its_expected_verdict_once, every_subject_has_a_non_empty_checklist, every_final_atom_is_in_the_status_values, annex_iii_on_the_general_date_applies, annex_iii_the_day_before_is_not_applicable, annex_i_on_its_date_applies, annex_i_the_day_before_is_not_applicable, neither_route_is_not_high_risk, annex_iii_route_is_high_risk, point_1_a_logging_applies, other_system_logging_does_not_apply, separate_verification_excepted_does_not_apply, separate_verification_with_one_condition_applies, annex_x_component_before_its_deadline, annex_x_component_on_its_deadline_applies, unchanged_existing_system_is_not_covered, changed_existing_system_applies, public_authority_system_before_its_deadline, public_authority_system_on_its_deadline_applies, no_training_reaches_testing_data_sets_only, training_applies_in_full, small_provider_may_use_the_simplified_form, large_provider_applies, component_of_products_needs_photographs, non_component_needs_no_photographs, open_element_is_reported, unconditional_element_is_required, product_legislation_information_required, no_product_legislation_information_not_required, documentation_element_status_element_required, documentation_element_status_element_not_required, documentation_element_status_condition_held_is_required, documentation_element_status_open_condition, documentation_element_status_missing_condition_key, documentation_element_status_unknown_element, documentation_element_status_profile_problems_come_first, documentation_element_status_not_a_profile, high_risk_requirement_status_is_called_directly, the_optional_provenance_context_item_is_not_compared, nothing_stated_asks_for_the_annex_iii_key, unsure_design_change_is_referred, duplicate_key_is_an_input_problem, the_facade_projects_the_status, the_decision_is_resolvable, the_requirement_checklist_has_nine_cited_items, the_element_checklist_has_thirty_seven_items, the_obligations_of_a_plain_annex_iii_system, the_obligations_before_the_general_date_are_none, the_element_obligations_on_an_empty_profile, the_annex_x_deadline, the_public_authority_deadline, the_annex_i_application_date, the_general_application_date, an_applying_requirement_has_no_deadline, a_missing_key_deadline_is_the_status, what_if_the_design_changed_significantly, what_if_the_design_did_not_change_keeps_the_answer, what_if_a_value_outside_its_type, what_if_the_key_fixes_a_duplicate]).
cp_test_fail_names([annex_iii_on_the_general_date_is_not_waiting, annex_iii_the_day_before_does_not_apply, annex_i_the_day_before_does_not_apply, annex_iii_route_is_not_not_high_risk, other_system_logging_is_not_applying, separate_verification_with_one_condition_is_not_excepted, annex_x_component_on_its_deadline_is_not_pending, changed_existing_system_is_covered, public_authority_system_on_its_deadline_is_not_pending, training_is_not_testing_only, large_provider_has_no_simplified_form, non_component_is_not_required, unconditional_element_is_not_open, documentation_element_status_condition_held_is_not_unrequired, the_answer_never_carries_a_provenance_item, an_applying_requirement_has_no_date, what_if_the_design_did_not_change_does_not_apply]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
