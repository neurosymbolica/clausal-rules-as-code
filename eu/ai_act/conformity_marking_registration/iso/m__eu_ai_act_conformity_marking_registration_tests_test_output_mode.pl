% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_conformity_marking_registration_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_conformity_marking_registration_conformity_marking_registration, [decide_conformity_marking_registration/2, conformity_marking_registration_checklist/2]).
:- use_module(m__eu_ai_act_conformity_marking_registration_fixtures, [conformity_marking_registration_profile_for/2]).

expected_answer(before_annex_iii_day, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
expected_answer(annex_iii_day_itself, internal_control_under_annex_vi, [cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_annex_vi)]).
expected_answer(section_a_only_before_annex_i_day, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
expected_answer(section_a_only_on_annex_i_day, procedure_of_the_union_harmonisation_legislation, [cite(eu_reg_2024_1689_art_43_3)]).
expected_answer(section_a_option_standards_in_full, procedure_of_the_union_harmonisation_legislation_with_the_option_without_a_third_party, [cite(eu_reg_2024_1689_art_43_3)]).
expected_answer(section_a_option_standards_not_in_full, procedure_of_the_union_harmonisation_legislation_with_third_party_assessment, [cite(eu_reg_2024_1689_art_43_3)]).
expected_answer(point_one_standards_not_in_full, notified_body_procedure_under_annex_vii, [cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_1_second_subparagraph_a), cite(eu_reg_2024_1689_art_43_1_second_subparagraph_b), cite(eu_reg_2024_1689_art_43_1_second_subparagraph_c), cite(eu_reg_2024_1689_annex_vii)]).
expected_answer(point_one_restricted_standard, choice_of_annex_vi_or_annex_vii_with_annex_vii_for_the_restricted_part, [cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_1_first_subparagraph_a), cite(eu_reg_2024_1689_art_43_1_first_subparagraph_b), cite(eu_reg_2024_1689_art_43_1_second_subparagraph_d), cite(eu_reg_2024_1689_annex_vi), cite(eu_reg_2024_1689_annex_vii)]).
expected_answer(point_one_standards_in_full, choice_of_internal_control_under_annex_vi_or_notified_body_procedure_under_annex_vii, [cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_1_first_subparagraph_a), cite(eu_reg_2024_1689_art_43_1_first_subparagraph_b), cite(eu_reg_2024_1689_annex_vi), cite(eu_reg_2024_1689_annex_vii)]).
expected_answer(not_listed_and_not_covered, not_high_risk_under_annex_iii_or_section_a_of_annex_i, [cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_art_43_3)]).
expected_answer(concluded_not_high_risk_procedure, not_high_risk_under_annex_iii_or_section_a_of_annex_i, [cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_art_43_3)]).
expected_answer(annex_x_component_2030_12_30, compliance_required_by_31_december_2030, [cite(eu_reg_2024_1689_art_111_1)]).
expected_answer(annex_x_component_2030_12_31, internal_control_under_annex_vi, [cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_annex_vi)]).
expected_answer(public_authority_2030_08_01, compliance_required_by_2_august_2030, [cite(eu_reg_2024_1689_art_111_2)]).
expected_answer(public_authority_2030_08_02, internal_control_under_annex_vi, [cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_annex_vi)]).
expected_answer(placed_before_application_day_no_change, not_applicable_to_a_system_placed_before_the_application_day, [cite(eu_reg_2024_1689_art_111_2)]).
expected_answer(placed_before_application_day_significant_change, internal_control_under_annex_vi, [cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_annex_vi)]).
expected_answer(law_enforcement_market_surveillance_authority, market_surveillance_authority_acts_as_notified_body, [cite(eu_reg_2024_1689_art_43_1)]).
expected_answer(notified_body_of_the_providers_choice_case, notified_body_of_the_providers_choice, [cite(eu_reg_2024_1689_art_43_1)]).
expected_answer(notified_body_point_three, article_43_1_not_applicable, [cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_art_43_3)]).
expected_answer(no_previous_assessment, no_previous_conformity_assessment, [cite(eu_reg_2024_1689_art_43_4)]).
expected_answer(continuous_learning_pre_determined_change, new_conformity_assessment_not_required, [cite(eu_reg_2024_1689_art_43_4), cite(eu_reg_2024_1689_art_3_23)]).
expected_answer(substantial_modification_made, new_conformity_assessment_required, [cite(eu_reg_2024_1689_art_43_4), cite(eu_reg_2024_1689_art_3_23)]).
expected_answer(substantial_modification_not_made, new_conformity_assessment_not_required, [cite(eu_reg_2024_1689_art_43_4), cite(eu_reg_2024_1689_art_3_23)]).
expected_answer(single_declaration, single_declaration_for_all_applicable_union_law, [cite(eu_reg_2024_1689_art_47_1), cite(eu_reg_2024_1689_art_47_3)]).
expected_answer(declaration_under_this_regulation_case, declaration_under_this_regulation, [cite(eu_reg_2024_1689_art_47_1)]).
expected_answer(keeping_leap_day_end_day, declaration_to_be_kept, [cite(eu_reg_2024_1689_art_47_1)]).
expected_answer(keeping_leap_day_day_after, keeping_period_ended, [cite(eu_reg_2024_1689_art_47_1)]).
expected_answer(keeping_ordinary_end_day, declaration_to_be_kept, [cite(eu_reg_2024_1689_art_47_1)]).
expected_answer(keeping_ordinary_day_after, keeping_period_ended, [cite(eu_reg_2024_1689_art_47_1)]).
expected_answer(digital_marking_required, marking_element_required, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_2)]).
expected_answer(digital_marking_not_required, marking_element_not_required, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_2)]).
expected_answer(marking_affixed_to_the_system, marking_element_required, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_2), cite(eu_reg_2024_1689_art_48_3)]).
expected_answer(marking_affixed_to_a_digital_system_not_required, marking_element_not_required, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_2), cite(eu_reg_2024_1689_art_48_3)]).
expected_answer(marking_on_the_packaging, marking_element_required, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_2), cite(eu_reg_2024_1689_art_48_3)]).
expected_answer(marking_on_the_packaging_not_required, marking_element_not_required, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_2), cite(eu_reg_2024_1689_art_48_3)]).
expected_answer(notified_body_number_required, marking_element_required, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_4)]).
expected_answer(notified_body_number_not_required, marking_element_not_required, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_4)]).
expected_answer(other_union_law_indication, marking_element_required, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_5)]).
expected_answer(other_union_law_indication_not_required, marking_element_not_required, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_5)]).
expected_answer(registration_before_annex_iii_day, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
expected_answer(registration_point_two_provider, registration_at_national_level, [cite(eu_reg_2024_1689_art_49_1), cite(eu_reg_2024_1689_art_49_5)]).
expected_answer(registration_point_three_provider, registration_in_the_eu_database, [cite(eu_reg_2024_1689_art_49_1)]).
expected_answer(registration_point_one_provider, registration_in_the_secure_non_public_section_of_the_eu_database, [cite(eu_reg_2024_1689_art_49_1), cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_a)]).
expected_answer(registration_point_two_concluded_not_high_risk, registration_in_the_eu_database, [cite(eu_reg_2024_1689_art_49_2)]).
expected_answer(registration_point_one_concluded_not_high_risk, registration_in_the_secure_non_public_section_of_the_eu_database, [cite(eu_reg_2024_1689_art_49_2), cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_b)]).
expected_answer(registration_not_listed, no_registration_duty, [cite(eu_reg_2024_1689_art_49_1), cite(eu_reg_2024_1689_art_49_2)]).
expected_answer(registration_annex_x_concluded_2030_12_30, compliance_required_by_31_december_2030, [cite(eu_reg_2024_1689_art_111_1)]).
expected_answer(registration_annex_x_concluded_2030_12_31, registration_in_the_eu_database, [cite(eu_reg_2024_1689_art_49_2)]).
expected_answer(deployer_private, no_registration_duty, [cite(eu_reg_2024_1689_art_49_3)]).
expected_answer(deployer_public_point_four, registration_in_the_eu_database, [cite(eu_reg_2024_1689_art_49_3)]).
expected_answer(deployer_public_point_six, registration_in_the_secure_non_public_section_of_the_eu_database, [cite(eu_reg_2024_1689_art_49_3), cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_c)]).
expected_answer(deployer_public_point_two, no_registration_duty, [cite(eu_reg_2024_1689_art_49_3)]).

only_answer(Subject, Status, Citations) :-
    conformity_marking_registration_profile_for(Subject, Request),
    findall(Verdict, decide_conformity_marking_registration(Request, Verdict), Verdicts),
    Verdicts = [conformity_marking_registration_verdict(Status, Citations)].

answer_matches(Subject) :-
    expected_answer(Subject, ExpectedStatus, ExpectedCitations),
    only_answer(Subject, Status, Citations),
    Status == ExpectedStatus,
    sort(ExpectedCitations, ExpectedSet),
    sort(Citations, CitationSet),
    CitationSet == ExpectedSet.

test(every_expected_final_answer_is_read_out_alone) :-
    findall(Subject, expected_answer(Subject, _, _), Subjects),
    Subjects = [_|_],
    maplist(answer_matches, Subjects).
test(a_missing_point_is_named_alone) :-
    only_answer(missing_annex_iii_point, indeterminate([annex_iii_point]), []).
test(an_empty_registration_profile_names_the_point) :-
    only_answer(empty_registration_profile, indeterminate([annex_iii_point]), []).
test(an_unsure_substantial_modification_is_referred) :-
    only_answer(substantial_modification_unsure, Status, Citations),
    Status == needs_legal_review(open_textured(substantial_modification, cite(eu_reg_2024_1689_art_3_23)), [inputs_relied_on([significant_changes_in_design_from_the_application_day - false, intended_to_be_used_by_public_authorities - false, substantial_modification - unsure])]),
    Citations == [].
test(an_unsure_affixing_is_referred) :-
    only_answer(affixing_unsure, Status, Citations),
    Status == needs_legal_review(open_textured(affixing_to_the_system_possible_and_warranted, cite(eu_reg_2024_1689_art_48_3)), [inputs_relied_on([significant_changes_in_design_from_the_application_day - false, intended_to_be_used_by_public_authorities - false, affixing_to_the_system_possible_and_warranted - unsure])]),
    Citations == [].
test(duplicate_and_unknown_keys_are_input_problems) :-
    only_answer(duplicate_and_unknown_keys, input_problems([duplicate_key(provided_digitally), unknown_key(colour)]), []).
test(an_impossible_date_is_an_input_problem) :-
    only_answer(invalid_date_2027_02_30, input_problems([wrong_type(assessment_date)]), []).
test(a_wrong_registrant_is_an_input_problem) :-
    only_answer(wrong_registrant, input_problems([wrong_type(registrant)]), []).
test(an_assessment_before_placing_is_an_input_problem) :-
    only_answer(keeping_assessment_before_placing, input_problems([wrong_type(assessment_date)]), []).
test(the_section_b_items_come_in_annex_order) :-
    only_answer(listed_items_section_b, Items, _),
    Items == [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose, conditions_under_article_6_3_on_which_the_system_is_considered_not_high_risk, status_of_the_ai_system].
test(the_section_b_secure_items_drop_points_6_7_and_9) :-
    only_answer(listed_items_section_b_secure_section, Items, Citations),
    Items == [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose, status_of_the_ai_system],
    member(cite(eu_reg_2024_1689_art_49_4_b), Citations).
test(an_unknown_list_is_an_input_problem) :-
    only_answer(listed_items_unknown_list, input_problems([wrong_type(item_list)]), []).
test(the_checklist_row_carries_the_citations) :-
    conformity_marking_registration_profile_for(registration_point_one_provider, Request),
    conformity_marking_registration_checklist(Request, [item(registration_status, registration_in_the_secure_non_public_section_of_the_eu_database, Citations)]),
    member(cite(eu_reg_2024_1689_art_49_4_a), Citations).

cp_test_names([every_expected_final_answer_is_read_out_alone, a_missing_point_is_named_alone, an_empty_registration_profile_names_the_point, an_unsure_substantial_modification_is_referred, an_unsure_affixing_is_referred, duplicate_and_unknown_keys_are_input_problems, an_impossible_date_is_an_input_problem, a_wrong_registrant_is_an_input_problem, an_assessment_before_placing_is_an_input_problem, the_section_b_items_come_in_annex_order, the_section_b_secure_items_drop_points_6_7_and_9, an_unknown_list_is_an_input_problem, the_checklist_row_carries_the_citations]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
