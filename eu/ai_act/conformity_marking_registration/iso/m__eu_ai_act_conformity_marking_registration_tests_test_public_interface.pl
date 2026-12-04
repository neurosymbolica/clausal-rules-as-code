% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_conformity_marking_registration_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_ai_act_conformity_marking_registration_conformity_marking_registration, [decide_conformity_marking_registration/2, conformity_marking_registration_status/2, conformity_marking_registration_checklist/2, conformity_marking_registration_decision_resolvable/1, conformity_marking_registration_status_values/1, conformity_assessment_procedure/4, annex_vii_notified_body/4, new_conformity_assessment_status/4, declaration_of_conformity_status/4, declaration_keeping_status/4, ce_marking_status/5, registration_status/5, listed_items/3]).
:- use_module(m__eu_ai_act_conformity_marking_registration_fixtures, [conformity_marking_registration_subject/1, conformity_marking_registration_profile_for/2, conformity_marking_registration_assess/2]).
:- use_module(m__eu_ai_act_conformity_marking_registration_kernel, [conformity_marking_registration_input_problems/2]).

expected_answer(before_annex_iii_day, not_applicable_on_date, final).
expected_answer(annex_iii_day_itself, internal_control_under_annex_vi, final).
expected_answer(section_a_only_before_annex_i_day, not_applicable_on_date, final).
expected_answer(section_a_only_on_annex_i_day, procedure_of_the_union_harmonisation_legislation, final).
expected_answer(section_a_option_standards_in_full, procedure_of_the_union_harmonisation_legislation_with_the_option_without_a_third_party, final).
expected_answer(section_a_option_standards_not_in_full, procedure_of_the_union_harmonisation_legislation_with_third_party_assessment, final).
expected_answer(point_one_standards_not_in_full, notified_body_procedure_under_annex_vii, final).
expected_answer(point_one_restricted_standard, choice_of_annex_vi_or_annex_vii_with_annex_vii_for_the_restricted_part, final).
expected_answer(point_one_standards_in_full, choice_of_internal_control_under_annex_vi_or_notified_body_procedure_under_annex_vii, final).
expected_answer(not_listed_and_not_covered, not_high_risk_under_annex_iii_or_section_a_of_annex_i, final).
expected_answer(concluded_not_high_risk_procedure, not_high_risk_under_annex_iii_or_section_a_of_annex_i, final).
expected_answer(annex_x_component_2030_12_30, compliance_required_by_31_december_2030, final).
expected_answer(annex_x_component_2030_12_31, internal_control_under_annex_vi, final).
expected_answer(public_authority_2030_08_01, compliance_required_by_2_august_2030, final).
expected_answer(public_authority_2030_08_02, internal_control_under_annex_vi, final).
expected_answer(placed_before_application_day_no_change, not_applicable_to_a_system_placed_before_the_application_day, final).
expected_answer(placed_before_application_day_significant_change, internal_control_under_annex_vi, final).
expected_answer(missing_annex_iii_point, indeterminate([annex_iii_point]), not_final).
expected_answer(law_enforcement_market_surveillance_authority, market_surveillance_authority_acts_as_notified_body, final).
expected_answer(notified_body_of_the_providers_choice_case, notified_body_of_the_providers_choice, final).
expected_answer(notified_body_point_three, article_43_1_not_applicable, final).
expected_answer(no_previous_assessment, no_previous_conformity_assessment, final).
expected_answer(continuous_learning_pre_determined_change, new_conformity_assessment_not_required, final).
expected_answer(substantial_modification_made, new_conformity_assessment_required, final).
expected_answer(substantial_modification_not_made, new_conformity_assessment_not_required, final).
expected_answer(substantial_modification_unsure, needs_legal_review(open_textured(substantial_modification, cite(eu_reg_2024_1689_art_3_23)), [inputs_relied_on([significant_changes_in_design_from_the_application_day - false, intended_to_be_used_by_public_authorities - false, substantial_modification - unsure])]), not_final).
expected_answer(single_declaration, single_declaration_for_all_applicable_union_law, final).
expected_answer(declaration_under_this_regulation_case, declaration_under_this_regulation, final).
expected_answer(keeping_leap_day_end_day, declaration_to_be_kept, final).
expected_answer(keeping_leap_day_day_after, keeping_period_ended, final).
expected_answer(keeping_ordinary_end_day, declaration_to_be_kept, final).
expected_answer(keeping_ordinary_day_after, keeping_period_ended, final).
expected_answer(keeping_assessment_before_placing, input_problems([wrong_type(assessment_date)]), not_final).
expected_answer(digital_marking_required, marking_element_required, final).
expected_answer(digital_marking_not_required, marking_element_not_required, final).
expected_answer(marking_affixed_to_the_system, marking_element_required, final).
expected_answer(marking_affixed_to_a_digital_system_not_required, marking_element_not_required, final).
expected_answer(marking_on_the_packaging, marking_element_required, final).
expected_answer(marking_on_the_packaging_not_required, marking_element_not_required, final).
expected_answer(notified_body_number_required, marking_element_required, final).
expected_answer(notified_body_number_not_required, marking_element_not_required, final).
expected_answer(other_union_law_indication, marking_element_required, final).
expected_answer(other_union_law_indication_not_required, marking_element_not_required, final).
expected_answer(affixing_unsure, needs_legal_review(open_textured(affixing_to_the_system_possible_and_warranted, cite(eu_reg_2024_1689_art_48_3)), [inputs_relied_on([significant_changes_in_design_from_the_application_day - false, intended_to_be_used_by_public_authorities - false, affixing_to_the_system_possible_and_warranted - unsure])]), not_final).
expected_answer(registration_before_annex_iii_day, not_applicable_on_date, final).
expected_answer(registration_point_two_provider, registration_at_national_level, final).
expected_answer(registration_point_three_provider, registration_in_the_eu_database, final).
expected_answer(registration_point_one_provider, registration_in_the_secure_non_public_section_of_the_eu_database, final).
expected_answer(registration_point_two_concluded_not_high_risk, registration_in_the_eu_database, final).
expected_answer(registration_point_one_concluded_not_high_risk, registration_in_the_secure_non_public_section_of_the_eu_database, final).
expected_answer(registration_not_listed, no_registration_duty, final).
expected_answer(registration_annex_x_concluded_2030_12_30, compliance_required_by_31_december_2030, final).
expected_answer(registration_annex_x_concluded_2030_12_31, registration_in_the_eu_database, final).
expected_answer(empty_registration_profile, indeterminate([annex_iii_point]), not_final).
expected_answer(deployer_private, no_registration_duty, final).
expected_answer(deployer_public_point_four, registration_in_the_eu_database, final).
expected_answer(deployer_public_point_six, registration_in_the_secure_non_public_section_of_the_eu_database, final).
expected_answer(deployer_public_point_two, no_registration_duty, final).
expected_answer(duplicate_and_unknown_keys, input_problems([duplicate_key(provided_digitally), unknown_key(colour)]), not_final).
expected_answer(invalid_date_2027_02_30, input_problems([wrong_type(assessment_date)]), not_final).
expected_answer(wrong_registrant, input_problems([wrong_type(registrant)]), not_final).
expected_answer(listed_items_section_b, [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose, conditions_under_article_6_3_on_which_the_system_is_considered_not_high_risk, status_of_the_ai_system], items).
expected_answer(listed_items_section_b_secure_section, [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose, status_of_the_ai_system], items).
expected_answer(listed_items_unknown_list, input_problems([wrong_type(item_list)]), not_final).

expected_items(annex_vi_internal_control, [verification_of_the_quality_management_system_against_article_17, examination_of_the_technical_documentation_against_the_essential_requirements, verification_of_the_consistency_of_design_development_and_post_market_monitoring_with_the_technical_documentation]).
expected_items(annex_vii_quality_management_system_application, [name_and_address_of_the_provider_and_of_any_authorised_representative_lodging_the_application, list_of_ai_systems_covered_by_the_quality_management_system, technical_documentation_for_each_ai_system_covered, documentation_of_the_quality_management_system, description_of_the_procedures_keeping_the_quality_management_system_adequate_and_effective, written_declaration_that_the_application_has_not_been_lodged_with_another_notified_body]).
expected_items(annex_vii_technical_documentation_application, [name_and_address_of_the_provider, written_declaration_that_the_application_has_not_been_lodged_with_another_notified_body, technical_documentation_referred_to_in_annex_iv]).
expected_items(annex_viii_section_a, [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose_and_of_the_components_and_functions, description_of_the_information_used_and_of_the_operating_logic, status_of_the_ai_system, type_number_and_expiry_date_of_the_certificate_and_name_or_number_of_the_notified_body, scanned_copy_of_the_certificate, member_states_where_placed_on_the_market_put_into_service_or_made_available, copy_of_the_eu_declaration_of_conformity, electronic_instructions_for_use, url_for_additional_information]).
expected_items(annex_viii_section_b, [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose, conditions_under_article_6_3_on_which_the_system_is_considered_not_high_risk, status_of_the_ai_system]).
expected_items(annex_viii_section_c, [name_address_and_contact_details_of_the_deployer, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_deployer, url_of_the_providers_entry_in_the_eu_database, summary_of_the_findings_of_the_fundamental_rights_impact_assessment, summary_of_the_data_protection_impact_assessment]).
expected_items(annex_ix, [union_wide_unique_single_identification_number_of_the_testing, name_and_contact_details_of_the_provider_and_of_the_deployers_involved_in_the_testing, brief_description_of_the_ai_system_and_of_its_intended_purpose, summary_of_the_main_characteristics_of_the_testing_plan, information_on_suspension_or_termination_of_the_testing]).
expected_items(annex_viii_section_a_secure_section, [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose_and_of_the_components_and_functions, status_of_the_ai_system, member_states_where_placed_on_the_market_put_into_service_or_made_available]).
expected_items(annex_viii_section_b_secure_section, [name_address_and_contact_details_of_the_provider, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_provider, name_address_and_contact_details_of_the_authorised_representative, trade_name_and_unambiguous_reference_for_identification_and_traceability, description_of_the_intended_purpose, status_of_the_ai_system]).
expected_items(annex_viii_section_c_secure_section, [name_address_and_contact_details_of_the_deployer, name_address_and_contact_details_of_the_person_submitting_on_behalf_of_the_deployer, url_of_the_providers_entry_in_the_eu_database]).
expected_items(annex_ix_secure_section, [union_wide_unique_single_identification_number_of_the_testing, name_and_contact_details_of_the_provider_and_of_the_deployers_involved_in_the_testing, brief_description_of_the_ai_system_and_of_its_intended_purpose, information_on_suspension_or_termination_of_the_testing]).

resolves_as_expected(Subject) :-
    expected_answer(Subject, Expected, _),
    findall(Status, conformity_marking_registration_assess(Subject, conformity_marking_registration_verdict(Status, _)), Statuses),
    Statuses == [Expected].

has_expectation(Subject) :-
    expected_answer(Subject, _, _).

citations_have_their_shape(Subject) :-
    expected_answer(Subject, _, AnswerKind),
    conformity_marking_registration_assess(Subject, conformity_marking_registration_verdict(_, Citations)),
    citations_shape(AnswerKind, Citations).

citations_shape(final, [Citation|Citations]) :-
    maplist(citation_term, [Citation|Citations]).
citations_shape(items, [Citation|Citations]) :-
    maplist(citation_term, [Citation|Citations]).
citations_shape(not_final, Citations) :-
    Citations == [].

citation_term(cite(CitationKey)) :-
    atom(CitationKey).

status_in_vocabulary(Subject) :-
    expected_answer(Subject, Expected, AnswerKind),
    conformity_marking_registration_status_values(StatusValues),
    vocabulary_check(AnswerKind, Expected, StatusValues).

vocabulary_check(final, Expected, StatusValues) :-
    member(Expected, StatusValues).
vocabulary_check(items, _, _).
vocabulary_check(not_final, _, _).

checklist_carries_the_answer(Subject) :-
    expected_answer(Subject, Expected, _),
    conformity_marking_registration_profile_for(Subject, Request),
    conformity_marking_registration_decision_resolvable(Request),
    conformity_marking_registration_checklist(Request, [item(_, Status, _)|_]),
    Status == Expected.

subject_citations(Subject, SortedCitations) :-
    conformity_marking_registration_assess(Subject, conformity_marking_registration_verdict(_, Citations)),
    clausal_msort(Citations, SortedCitations).

list_as_expected(ItemList) :-
    expected_items(ItemList, Expected),
    findall(Items - Citations, listed_items(ItemList, Items, Citations), Answers),
    Answers = [Items - [Citation|Citations]],
    Items == Expected,
    maplist(citation_term, [Citation|Citations]).

all_item_lists([annex_vi_internal_control, annex_vii_quality_management_system_application, annex_vii_technical_documentation_application, annex_viii_section_a, annex_viii_section_b, annex_viii_section_c, annex_ix, annex_viii_section_a_secure_section, annex_viii_section_b_secure_section, annex_viii_section_c_secure_section, annex_ix_secure_section]).

test(every_subject_resolves_to_its_expected_status_exactly_once) :-
    findall(Subject, conformity_marking_registration_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(resolves_as_expected, Subjects).
test(every_subject_has_an_expectation) :-
    findall(Subject, conformity_marking_registration_subject(Subject), Subjects),
    maplist(has_expectation, Subjects).
test(every_expectation_has_a_subject) :-
    findall(Subject, expected_answer(Subject, _, _), Subjects),
    maplist(conformity_marking_registration_subject, Subjects).
test(final_answers_cite_and_open_answers_do_not) :-
    findall(Subject, conformity_marking_registration_subject(Subject), Subjects),
    maplist(citations_have_their_shape, Subjects).
test(final_status_atoms_are_in_the_vocabulary) :-
    findall(Subject, conformity_marking_registration_subject(Subject), Subjects),
    maplist(status_in_vocabulary, Subjects).
test(every_checklist_is_non_empty_and_carries_the_answer) :-
    findall(Subject, conformity_marking_registration_subject(Subject), Subjects),
    maplist(checklist_carries_the_answer, Subjects).
test(conformity_assessment_procedure_gives_the_choice_for_point_one) :-
    conformity_marking_registration_profile_for(point_one_standards_in_full, conformity_assessment_procedure(Profile, AssessmentDate)),
    findall(Result, conformity_assessment_procedure(Profile, AssessmentDate, Result, _), Results),
    Results == [choice_of_internal_control_under_annex_vi_or_notified_body_procedure_under_annex_vii].
test(conformity_assessment_procedure_gives_internal_control_for_point_three) :-
    conformity_marking_registration_profile_for(annex_iii_day_itself, conformity_assessment_procedure(Profile, AssessmentDate)),
    conformity_assessment_procedure(Profile, AssessmentDate, internal_control_under_annex_vi, Citations),
    clausal_msort(Citations, [cite(eu_reg_2024_1689_annex_vi), cite(eu_reg_2024_1689_art_43_2)]).
test(annex_vii_notified_body_names_the_market_surveillance_authority) :-
    conformity_marking_registration_profile_for(law_enforcement_market_surveillance_authority, annex_vii_notified_body(Profile, AssessmentDate)),
    annex_vii_notified_body(Profile, AssessmentDate, market_surveillance_authority_acts_as_notified_body, [cite(eu_reg_2024_1689_art_43_1)]).
test(annex_vii_notified_body_leaves_the_choice_to_the_provider) :-
    conformity_marking_registration_profile_for(notified_body_of_the_providers_choice_case, annex_vii_notified_body(Profile, AssessmentDate)),
    annex_vii_notified_body(Profile, AssessmentDate, notified_body_of_the_providers_choice, _).
test(annex_vii_notified_body_does_not_apply_to_point_three) :-
    conformity_marking_registration_profile_for(notified_body_point_three, annex_vii_notified_body(Profile, AssessmentDate)),
    annex_vii_notified_body(Profile, AssessmentDate, article_43_1_not_applicable, _).
test(new_conformity_assessment_status_requires_a_new_assessment) :-
    conformity_marking_registration_profile_for(substantial_modification_made, new_conformity_assessment_status(Profile, AssessmentDate)),
    new_conformity_assessment_status(Profile, AssessmentDate, new_conformity_assessment_required, Citations),
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_3_23), cite(eu_reg_2024_1689_art_43_4)]).
test(new_conformity_assessment_status_without_modification_is_not_required) :-
    conformity_marking_registration_profile_for(substantial_modification_not_made, new_conformity_assessment_status(Profile, AssessmentDate)),
    new_conformity_assessment_status(Profile, AssessmentDate, new_conformity_assessment_not_required, _).
test(new_conformity_assessment_status_without_a_first_assessment) :-
    conformity_marking_registration_profile_for(no_previous_assessment, new_conformity_assessment_status(Profile, AssessmentDate)),
    new_conformity_assessment_status(Profile, AssessmentDate, no_previous_conformity_assessment, [cite(eu_reg_2024_1689_art_43_4)]).
test(declaration_of_conformity_status_single_declaration) :-
    conformity_marking_registration_profile_for(single_declaration, declaration_of_conformity_status(Profile, AssessmentDate)),
    declaration_of_conformity_status(Profile, AssessmentDate, single_declaration_for_all_applicable_union_law, _).
test(declaration_of_conformity_status_under_this_regulation) :-
    conformity_marking_registration_profile_for(declaration_under_this_regulation_case, declaration_of_conformity_status(Profile, AssessmentDate)),
    declaration_of_conformity_status(Profile, AssessmentDate, declaration_under_this_regulation, [cite(eu_reg_2024_1689_art_47_1)]).
test(declaration_keeping_status_keeps_on_the_end_day) :-
    declaration_keeping_status(date(2027, 12, 2), date(2037, 12, 2), declaration_to_be_kept, [cite(eu_reg_2024_1689_art_47_1)]).
test(declaration_keeping_status_ends_the_day_after) :-
    declaration_keeping_status(date(2027, 12, 2), date(2037, 12, 3), keeping_period_ended, [cite(eu_reg_2024_1689_art_47_1)]).
test(declaration_keeping_status_rejects_a_bad_placing_date) :-
    declaration_keeping_status(date(2027, 2, 30), date(2037, 12, 3), input_problems([wrong_type(placing_date)]), []).
test(ce_marking_status_digital_marking_required) :-
    conformity_marking_registration_profile_for(digital_marking_required, ce_marking_status(Profile, Element, AssessmentDate)),
    ce_marking_status(Profile, Element, AssessmentDate, marking_element_required, Citations),
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_2)]).
test(ce_marking_status_digital_marking_not_required) :-
    conformity_marking_registration_profile_for(digital_marking_not_required, ce_marking_status(Profile, Element, AssessmentDate)),
    ce_marking_status(Profile, Element, AssessmentDate, marking_element_not_required, _).
test(registration_status_provider_point_two) :-
    conformity_marking_registration_profile_for(registration_point_two_provider, registration_status(Profile, Registrant, AssessmentDate)),
    registration_status(Profile, Registrant, AssessmentDate, registration_at_national_level, Citations),
    clausal_msort(Citations, [cite(eu_reg_2024_1689_art_49_1), cite(eu_reg_2024_1689_art_49_5)]).
test(registration_status_private_deployer) :-
    conformity_marking_registration_profile_for(deployer_private, registration_status(Profile, Registrant, AssessmentDate)),
    registration_status(Profile, Registrant, AssessmentDate, no_registration_duty, [cite(eu_reg_2024_1689_art_49_3)]).
test(registration_status_public_deployer) :-
    conformity_marking_registration_profile_for(deployer_public_point_four, registration_status(Profile, Registrant, AssessmentDate)),
    registration_status(Profile, Registrant, AssessmentDate, registration_in_the_eu_database, [cite(eu_reg_2024_1689_art_49_3)]).
test(listed_items_gives_every_list_in_annex_order) :-
    all_item_lists(ItemLists),
    maplist(list_as_expected, ItemLists).
test(listed_items_names_an_unknown_list) :-
    listed_items(annex_x, input_problems([wrong_type(item_list)]), []).
test(listed_items_names_an_unbound_list) :-
    listed_items(_, input_problems([wrong_type(item_list)]), []).
test(the_input_check_accepts_an_empty_profile) :-
    conformity_marking_registration_input_problems([], []).
test(the_input_check_rejects_a_non_list) :-
    conformity_marking_registration_input_problems(profile, [wrong_type(profile)]).
test(the_referral_context_is_the_inputs_relied_on) :-
    conformity_marking_registration_profile_for(substantial_modification_unsure, new_conformity_assessment_status(Profile, AssessmentDate)),
    new_conformity_assessment_status(Profile, AssessmentDate, needs_legal_review(_, Context), []),
    Context = [inputs_relied_on(_)].
test(the_day_before_2_december_2027_is_not_applicable) :-
    conformity_marking_registration_assess(before_annex_iii_day, conformity_marking_registration_verdict(not_applicable_on_date, _)),
    subject_citations(before_annex_iii_day, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
test(the_section_a_only_system_waits_under_point_c_ii) :-
    subject_citations(section_a_only_before_annex_i_day, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(the_annex_x_component_is_due_on_31_december_2030) :-
    conformity_marking_registration_assess(annex_x_component_2030_12_30, conformity_marking_registration_verdict(compliance_required_by_31_december_2030, [cite(eu_reg_2024_1689_art_111_1)])).
test(the_public_authority_system_is_due_on_2_august_2030) :-
    conformity_marking_registration_assess(public_authority_2030_08_01, conformity_marking_registration_verdict(compliance_required_by_2_august_2030, [cite(eu_reg_2024_1689_art_111_2)])).
test(the_end_day_of_a_leap_day_placing_is_28_february) :-
    conformity_marking_registration_assess(keeping_leap_day_end_day, conformity_marking_registration_verdict(declaration_to_be_kept, [cite(eu_reg_2024_1689_art_47_1)])).
test(point_one_without_full_standards_cites_points_a_to_c) :-
    subject_citations(point_one_standards_not_in_full, [cite(eu_reg_2024_1689_annex_vii), cite(eu_reg_2024_1689_art_43_1), cite(eu_reg_2024_1689_art_43_1_second_subparagraph_a), cite(eu_reg_2024_1689_art_43_1_second_subparagraph_b), cite(eu_reg_2024_1689_art_43_1_second_subparagraph_c)]).
test(a_pre_determined_change_is_settled_with_the_judgement_unsure) :-
    subject_citations(continuous_learning_pre_determined_change, [cite(eu_reg_2024_1689_art_3_23), cite(eu_reg_2024_1689_art_43_4)]).
test(a_single_declaration_cites_article_47_3) :-
    subject_citations(single_declaration, [cite(eu_reg_2024_1689_art_47_1), cite(eu_reg_2024_1689_art_47_3)]).
test(the_packaging_marking_cites_article_48_3) :-
    subject_citations(marking_on_the_packaging, [cite(eu_reg_2024_1689_art_48_1), cite(eu_reg_2024_1689_art_48_2), cite(eu_reg_2024_1689_art_48_3)]).
test(a_point_two_provider_registration_cites_article_49_5) :-
    subject_citations(registration_point_two_provider, [cite(eu_reg_2024_1689_art_49_1), cite(eu_reg_2024_1689_art_49_5)]).
test(a_concluded_system_registers_under_article_49_2) :-
    subject_citations(registration_point_two_concluded_not_high_risk, [cite(eu_reg_2024_1689_art_49_2)]).
test(a_high_risk_system_registers_under_article_49_1) :-
    subject_citations(registration_point_three_provider, [cite(eu_reg_2024_1689_art_49_1)]).
test(a_concluded_point_one_system_uses_the_section_b_secure_list) :-
    subject_citations(registration_point_one_concluded_not_high_risk, [cite(eu_reg_2024_1689_art_49_2), cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_b)]).
test(a_high_risk_point_one_system_uses_the_section_a_secure_list) :-
    subject_citations(registration_point_one_provider, [cite(eu_reg_2024_1689_art_49_1), cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_a)]).
test(a_public_deployer_of_a_point_six_system_registers_in_the_secure_section) :-
    subject_citations(deployer_public_point_six, [cite(eu_reg_2024_1689_art_49_3), cite(eu_reg_2024_1689_art_49_4), cite(eu_reg_2024_1689_art_49_4_c)]).
test(the_status_projection_gives_the_verdict_status) :-
    conformity_marking_registration_profile_for(registration_point_two_provider, Request),
    findall(Status, conformity_marking_registration_status(Request, Status), Statuses),
    Statuses == [registration_at_national_level].
test(the_decide_predicate_wraps_one_verdict) :-
    conformity_marking_registration_profile_for(listed_items_section_b, Request),
    findall(Verdict, decide_conformity_marking_registration(Request, Verdict), Verdicts),
    length(Verdicts, 1).

test(conformity_assessment_procedure_before_the_day_is_not_internal_control, fail) :-
    conformity_marking_registration_profile_for(before_annex_iii_day, conformity_assessment_procedure(Profile, AssessmentDate)),
    conformity_assessment_procedure(Profile, AssessmentDate, internal_control_under_annex_vi, _).
test(listed_items_section_b_has_no_deleted_point, fail) :-
    listed_items(annex_viii_section_b, Items, _),
    member(description_of_the_information_used_and_of_the_operating_logic, Items).
test(the_referral_context_carries_no_provenance_element, fail) :-
    conformity_marking_registration_profile_for(substantial_modification_unsure, new_conformity_assessment_status(Profile, AssessmentDate)),
    new_conformity_assessment_status(Profile, AssessmentDate, needs_legal_review(_, Context), []),
    member(provenance(_, _), Context).
test(on_2_december_2027_itself_the_answer_is_not_the_not_applicable_answer, fail) :-
    conformity_marking_registration_assess(annex_iii_day_itself, conformity_marking_registration_verdict(not_applicable_on_date, _)).
test(on_2_august_2028_itself_the_section_a_procedure_applies, fail) :-
    conformity_marking_registration_assess(section_a_only_on_annex_i_day, conformity_marking_registration_verdict(not_applicable_on_date, _)).
test(on_31_december_2030_the_annex_x_component_is_answered_as_any_other, fail) :-
    conformity_marking_registration_assess(annex_x_component_2030_12_31, conformity_marking_registration_verdict(compliance_required_by_31_december_2030, _)).
test(on_2_august_2030_the_public_authority_system_is_answered_as_any_other, fail) :-
    conformity_marking_registration_assess(public_authority_2030_08_02, conformity_marking_registration_verdict(compliance_required_by_2_august_2030, _)).
test(a_significant_change_lifts_the_placed_before_answer, fail) :-
    conformity_marking_registration_assess(placed_before_application_day_significant_change, conformity_marking_registration_verdict(not_applicable_to_a_system_placed_before_the_application_day, _)).
test(the_day_after_the_end_day_is_not_kept, fail) :-
    conformity_marking_registration_assess(keeping_leap_day_day_after, conformity_marking_registration_verdict(declaration_to_be_kept, _)).
test(the_ordinary_day_after_the_end_day_is_not_kept, fail) :-
    conformity_marking_registration_assess(keeping_ordinary_day_after, conformity_marking_registration_verdict(declaration_to_be_kept, _)).
test(standards_in_full_keep_the_option_without_a_third_party, fail) :-
    conformity_marking_registration_assess(section_a_option_standards_not_in_full, conformity_marking_registration_verdict(procedure_of_the_union_harmonisation_legislation_with_the_option_without_a_third_party, _)).
test(point_one_with_full_standards_is_not_the_annex_vii_procedure, fail) :-
    conformity_marking_registration_assess(point_one_standards_in_full, conformity_marking_registration_verdict(notified_body_procedure_under_annex_vii, _)).
test(a_provider_conclusion_takes_the_system_out_of_the_procedure, fail) :-
    conformity_marking_registration_assess(concluded_not_high_risk_procedure, conformity_marking_registration_verdict(internal_control_under_annex_vi, _)).
test(without_law_enforcement_the_provider_chooses, fail) :-
    conformity_marking_registration_assess(notified_body_of_the_providers_choice_case, conformity_marking_registration_verdict(market_surveillance_authority_acts_as_notified_body, _)).
test(no_substantial_modification_needs_no_new_assessment, fail) :-
    conformity_marking_registration_assess(substantial_modification_not_made, conformity_marking_registration_verdict(new_conformity_assessment_required, _)).
test(a_digital_system_has_no_marking_affixed_to_it, fail) :-
    conformity_marking_registration_assess(marking_affixed_to_a_digital_system_not_required, conformity_marking_registration_verdict(marking_element_required, _)).
test(a_concluded_point_two_system_is_not_registered_at_national_level, fail) :-
    conformity_marking_registration_assess(registration_point_two_concluded_not_high_risk, conformity_marking_registration_verdict(registration_at_national_level, _)).
test(a_private_deployer_does_not_register, fail) :-
    conformity_marking_registration_assess(deployer_private, conformity_marking_registration_verdict(registration_in_the_eu_database, _)).

cp_test_names([every_subject_resolves_to_its_expected_status_exactly_once, every_subject_has_an_expectation, every_expectation_has_a_subject, final_answers_cite_and_open_answers_do_not, final_status_atoms_are_in_the_vocabulary, every_checklist_is_non_empty_and_carries_the_answer, conformity_assessment_procedure_gives_the_choice_for_point_one, conformity_assessment_procedure_gives_internal_control_for_point_three, annex_vii_notified_body_names_the_market_surveillance_authority, annex_vii_notified_body_leaves_the_choice_to_the_provider, annex_vii_notified_body_does_not_apply_to_point_three, new_conformity_assessment_status_requires_a_new_assessment, new_conformity_assessment_status_without_modification_is_not_required, new_conformity_assessment_status_without_a_first_assessment, declaration_of_conformity_status_single_declaration, declaration_of_conformity_status_under_this_regulation, declaration_keeping_status_keeps_on_the_end_day, declaration_keeping_status_ends_the_day_after, declaration_keeping_status_rejects_a_bad_placing_date, ce_marking_status_digital_marking_required, ce_marking_status_digital_marking_not_required, registration_status_provider_point_two, registration_status_private_deployer, registration_status_public_deployer, listed_items_gives_every_list_in_annex_order, listed_items_names_an_unknown_list, listed_items_names_an_unbound_list, the_input_check_accepts_an_empty_profile, the_input_check_rejects_a_non_list, the_referral_context_is_the_inputs_relied_on, the_day_before_2_december_2027_is_not_applicable, the_section_a_only_system_waits_under_point_c_ii, the_annex_x_component_is_due_on_31_december_2030, the_public_authority_system_is_due_on_2_august_2030, the_end_day_of_a_leap_day_placing_is_28_february, point_one_without_full_standards_cites_points_a_to_c, a_pre_determined_change_is_settled_with_the_judgement_unsure, a_single_declaration_cites_article_47_3, the_packaging_marking_cites_article_48_3, a_point_two_provider_registration_cites_article_49_5, a_concluded_system_registers_under_article_49_2, a_high_risk_system_registers_under_article_49_1, a_concluded_point_one_system_uses_the_section_b_secure_list, a_high_risk_point_one_system_uses_the_section_a_secure_list, a_public_deployer_of_a_point_six_system_registers_in_the_secure_section, the_status_projection_gives_the_verdict_status, the_decide_predicate_wraps_one_verdict]).
cp_test_fail_names([conformity_assessment_procedure_before_the_day_is_not_internal_control, listed_items_section_b_has_no_deleted_point, the_referral_context_carries_no_provenance_element, on_2_december_2027_itself_the_answer_is_not_the_not_applicable_answer, on_2_august_2028_itself_the_section_a_procedure_applies, on_31_december_2030_the_annex_x_component_is_answered_as_any_other, on_2_august_2030_the_public_authority_system_is_answered_as_any_other, a_significant_change_lifts_the_placed_before_answer, the_day_after_the_end_day_is_not_kept, the_ordinary_day_after_the_end_day_is_not_kept, standards_in_full_keep_the_option_without_a_third_party, point_one_with_full_standards_is_not_the_annex_vii_procedure, a_provider_conclusion_takes_the_system_out_of_the_procedure, without_law_enforcement_the_provider_chooses, no_substantial_modification_needs_no_new_assessment, a_digital_system_has_no_marking_affixed_to_it, a_concluded_point_two_system_is_not_registered_at_national_level, a_private_deployer_does_not_register]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
