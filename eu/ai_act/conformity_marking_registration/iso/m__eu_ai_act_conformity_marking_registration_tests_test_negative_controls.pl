% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_conformity_marking_registration_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_conformity_marking_registration_conformity_marking_registration, [conformity_marking_registration_status/2, conformity_marking_registration_status_values/1]).
:- use_module(m__eu_ai_act_conformity_marking_registration_fixtures, [conformity_marking_registration_profile_for/2]).

subject_status(Subject, Status) :-
    conformity_marking_registration_profile_for(Subject, Request),
    conformity_marking_registration_status(Request, Status).

verdict_atom(Status) :-
    conformity_marking_registration_status_values(StatusValues),
    member(Status, StatusValues).

test(every_atom_named_here_is_a_verdict_atom) :-
    maplist(verdict_atom, [not_applicable_on_date, internal_control_under_annex_vi, procedure_of_the_union_harmonisation_legislation, procedure_of_the_union_harmonisation_legislation_with_the_option_without_a_third_party, procedure_of_the_union_harmonisation_legislation_with_third_party_assessment, notified_body_procedure_under_annex_vii, choice_of_internal_control_under_annex_vi_or_notified_body_procedure_under_annex_vii, choice_of_annex_vi_or_annex_vii_with_annex_vii_for_the_restricted_part, not_high_risk_under_annex_iii_or_section_a_of_annex_i, compliance_required_by_31_december_2030, compliance_required_by_2_august_2030, not_applicable_to_a_system_placed_before_the_application_day, market_surveillance_authority_acts_as_notified_body, notified_body_of_the_providers_choice, article_43_1_not_applicable, no_previous_conformity_assessment, new_conformity_assessment_required, new_conformity_assessment_not_required, single_declaration_for_all_applicable_union_law, declaration_under_this_regulation, declaration_to_be_kept, keeping_period_ended, marking_element_required, marking_element_not_required, registration_at_national_level, registration_in_the_eu_database, registration_in_the_secure_non_public_section_of_the_eu_database, no_registration_duty]).
test(the_day_before_the_classification_day_is_not_applicable) :-
    subject_status(before_annex_iii_day, not_applicable_on_date).
test(the_classification_day_itself_gets_internal_control) :-
    subject_status(annex_iii_day_itself, internal_control_under_annex_vi).
test(section_a_only_waits_for_august_2028) :-
    subject_status(section_a_only_before_annex_i_day, not_applicable_on_date).
test(section_a_only_on_the_annex_i_day_follows_its_legislation) :-
    subject_status(section_a_only_on_annex_i_day, procedure_of_the_union_harmonisation_legislation).
test(standards_in_full_keep_the_option) :-
    subject_status(section_a_option_standards_in_full, procedure_of_the_union_harmonisation_legislation_with_the_option_without_a_third_party).
test(standards_not_in_full_need_third_party_assessment) :-
    subject_status(section_a_option_standards_not_in_full, procedure_of_the_union_harmonisation_legislation_with_third_party_assessment).
test(point_one_without_full_standards_follows_annex_vii) :-
    subject_status(point_one_standards_not_in_full, notified_body_procedure_under_annex_vii).
test(point_one_with_full_standards_has_the_choice) :-
    subject_status(point_one_standards_in_full, choice_of_internal_control_under_annex_vi_or_notified_body_procedure_under_annex_vii).
test(a_restricted_standard_sends_the_restricted_part_to_annex_vii) :-
    subject_status(point_one_restricted_standard, choice_of_annex_vi_or_annex_vii_with_annex_vii_for_the_restricted_part).
test(a_system_not_listed_and_not_covered_is_not_high_risk) :-
    subject_status(not_listed_and_not_covered, not_high_risk_under_annex_iii_or_section_a_of_annex_i).
test(a_listed_system_with_a_significant_change_follows_its_procedure) :-
    subject_status(placed_before_application_day_significant_change, internal_control_under_annex_vi).
test(an_annex_x_component_has_until_31_december_2030) :-
    subject_status(annex_x_component_2030_12_30, compliance_required_by_31_december_2030).
test(on_31_december_2030_the_annex_x_component_follows_its_procedure) :-
    subject_status(annex_x_component_2030_12_31, internal_control_under_annex_vi).
test(a_public_authority_system_has_until_2_august_2030) :-
    subject_status(public_authority_2030_08_01, compliance_required_by_2_august_2030).
test(on_2_august_2030_the_public_authority_system_follows_its_procedure) :-
    subject_status(public_authority_2030_08_02, internal_control_under_annex_vi).
test(an_unchanged_system_placed_early_is_outside_the_regulation) :-
    subject_status(placed_before_application_day_no_change, not_applicable_to_a_system_placed_before_the_application_day).
test(law_enforcement_use_makes_the_authority_the_notified_body) :-
    subject_status(law_enforcement_market_surveillance_authority, market_surveillance_authority_acts_as_notified_body).
test(other_use_gets_the_providers_choice) :-
    subject_status(notified_body_of_the_providers_choice_case, notified_body_of_the_providers_choice).
test(a_point_three_system_is_outside_article_43_1) :-
    subject_status(notified_body_point_three, article_43_1_not_applicable).
test(a_substantial_modification_needs_a_new_assessment) :-
    subject_status(substantial_modification_made, new_conformity_assessment_required).
test(another_change_is_not_required) :-
    subject_status(substantial_modification_not_made, new_conformity_assessment_not_required).
test(a_pre_determined_change_is_settled_not_required) :-
    subject_status(continuous_learning_pre_determined_change, new_conformity_assessment_not_required).
test(a_first_assessment_is_no_new_assessment) :-
    subject_status(no_previous_assessment, no_previous_conformity_assessment).
test(other_legislation_asks_for_a_single_declaration) :-
    subject_status(single_declaration, single_declaration_for_all_applicable_union_law).
test(without_other_legislation_a_declaration_under_this_regulation) :-
    subject_status(declaration_under_this_regulation_case, declaration_under_this_regulation).
test(the_end_day_is_kept) :-
    subject_status(keeping_ordinary_end_day, declaration_to_be_kept).
test(the_day_after_the_end_day_has_ended) :-
    subject_status(keeping_ordinary_day_after, keeping_period_ended).
test(the_leap_day_end_day_is_28_february) :-
    subject_status(keeping_leap_day_end_day, declaration_to_be_kept).
test(a_digital_system_needs_the_digital_marking) :-
    subject_status(digital_marking_required, marking_element_required).
test(a_physical_system_digital_marking_not_required) :-
    subject_status(digital_marking_not_required, marking_element_not_required).
test(a_physical_system_bears_the_marking) :-
    subject_status(marking_affixed_to_the_system, marking_element_required).
test(the_packaging_carries_the_marking_when_the_system_cannot) :-
    subject_status(marking_on_the_packaging, marking_element_required).
test(a_notified_body_adds_its_number) :-
    subject_status(notified_body_number_required, marking_element_required).
test(other_union_law_is_indicated) :-
    subject_status(other_union_law_indication, marking_element_required).
test(a_point_two_system_registers_at_national_level) :-
    subject_status(registration_point_two_provider, registration_at_national_level).
test(a_point_three_system_registers_in_the_eu_database) :-
    subject_status(registration_point_three_provider, registration_in_the_eu_database).
test(a_point_one_system_registers_in_the_secure_section) :-
    subject_status(registration_point_one_provider, registration_in_the_secure_non_public_section_of_the_eu_database).
test(a_concluded_point_two_system_registers_in_the_eu_database) :-
    subject_status(registration_point_two_concluded_not_high_risk, registration_in_the_eu_database).
test(an_unlisted_system_has_no_registration_duty) :-
    subject_status(registration_not_listed, no_registration_duty).
test(a_public_deployer_registers_its_use) :-
    subject_status(deployer_public_point_four, registration_in_the_eu_database).
test(a_private_deployer_has_no_registration_duty) :-
    subject_status(deployer_private, no_registration_duty).
test(a_public_deployer_of_a_point_six_system_uses_the_secure_section) :-
    subject_status(deployer_public_point_six, registration_in_the_secure_non_public_section_of_the_eu_database).
test(a_public_deployer_of_a_point_two_system_has_no_duty) :-
    subject_status(deployer_public_point_two, no_registration_duty).
test(a_duplicated_key_is_an_input_problem) :-
    subject_status(duplicate_and_unknown_keys, input_problems([_|_])).

test(the_classification_day_itself_is_applicable, fail) :-
    subject_status(annex_iii_day_itself, not_applicable_on_date).
test(section_a_only_on_the_annex_i_day_applies, fail) :-
    subject_status(section_a_only_on_annex_i_day, not_applicable_on_date).
test(standards_not_in_full_lose_the_option, fail) :-
    subject_status(section_a_option_standards_not_in_full, procedure_of_the_union_harmonisation_legislation_with_the_option_without_a_third_party).
test(point_one_with_full_standards_is_not_bound_to_annex_vii, fail) :-
    subject_status(point_one_standards_in_full, notified_body_procedure_under_annex_vii).
test(an_unrestricted_standard_has_no_restricted_part, fail) :-
    subject_status(point_one_standards_in_full, choice_of_annex_vi_or_annex_vii_with_annex_vii_for_the_restricted_part).
test(a_listed_system_is_high_risk, fail) :-
    subject_status(placed_before_application_day_significant_change, not_high_risk_under_annex_iii_or_section_a_of_annex_i).
test(on_31_december_2030_the_annex_x_component_must_comply, fail) :-
    subject_status(annex_x_component_2030_12_31, compliance_required_by_31_december_2030).
test(on_2_august_2030_the_public_authority_system_must_comply, fail) :-
    subject_status(public_authority_2030_08_02, compliance_required_by_2_august_2030).
test(a_significantly_changed_system_placed_early_is_inside, fail) :-
    subject_status(placed_before_application_day_significant_change, not_applicable_to_a_system_placed_before_the_application_day).
test(other_use_leaves_the_choice_to_the_provider, fail) :-
    subject_status(notified_body_of_the_providers_choice_case, market_surveillance_authority_acts_as_notified_body).
test(a_point_three_system_gets_no_market_surveillance_authority, fail) :-
    subject_status(notified_body_point_three, market_surveillance_authority_acts_as_notified_body).
test(another_change_needs_no_new_assessment, fail) :-
    subject_status(substantial_modification_not_made, new_conformity_assessment_required).
test(a_pre_determined_change_needs_no_new_assessment, fail) :-
    subject_status(continuous_learning_pre_determined_change, new_conformity_assessment_required).
test(an_assessed_system_has_a_previous_assessment, fail) :-
    subject_status(substantial_modification_made, no_previous_conformity_assessment).
test(without_other_legislation_no_single_declaration, fail) :-
    subject_status(declaration_under_this_regulation_case, single_declaration_for_all_applicable_union_law).
test(the_day_after_the_end_day_is_not_kept, fail) :-
    subject_status(keeping_ordinary_day_after, declaration_to_be_kept).
test(the_leap_day_end_day_is_not_ended, fail) :-
    subject_status(keeping_leap_day_end_day, keeping_period_ended).
test(a_physical_system_needs_no_digital_marking, fail) :-
    subject_status(digital_marking_not_required, marking_element_required).
test(a_digital_system_bears_no_affixed_marking, fail) :-
    subject_status(marking_affixed_to_a_digital_system_not_required, marking_element_required).
test(the_packaging_does_not_when_the_system_can, fail) :-
    subject_status(marking_on_the_packaging_not_required, marking_element_required).
test(no_notified_body_no_number, fail) :-
    subject_status(notified_body_number_not_required, marking_element_required).
test(no_other_union_law_no_indication, fail) :-
    subject_status(other_union_law_indication_not_required, marking_element_required).
test(a_point_three_system_does_not_register_at_national_level, fail) :-
    subject_status(registration_point_three_provider, registration_at_national_level).
test(a_point_three_system_is_not_in_the_secure_section, fail) :-
    subject_status(registration_point_three_provider, registration_in_the_secure_non_public_section_of_the_eu_database).
test(a_concluded_point_two_system_is_not_national, fail) :-
    subject_status(registration_point_two_concluded_not_high_risk, registration_at_national_level).
test(a_listed_system_has_a_registration_duty, fail) :-
    subject_status(registration_point_three_provider, no_registration_duty).
test(a_private_deployer_registers_nothing, fail) :-
    subject_status(deployer_private, registration_in_the_eu_database).
test(a_public_deployer_of_a_point_four_system_does_not, fail) :-
    subject_status(deployer_public_point_four, registration_in_the_secure_non_public_section_of_the_eu_database).
test(the_well_formed_baseline_is_no_input_problem, fail) :-
    subject_status(registration_point_three_provider, input_problems(_)).

cp_test_names([every_atom_named_here_is_a_verdict_atom, the_day_before_the_classification_day_is_not_applicable, the_classification_day_itself_gets_internal_control, section_a_only_waits_for_august_2028, section_a_only_on_the_annex_i_day_follows_its_legislation, standards_in_full_keep_the_option, standards_not_in_full_need_third_party_assessment, point_one_without_full_standards_follows_annex_vii, point_one_with_full_standards_has_the_choice, a_restricted_standard_sends_the_restricted_part_to_annex_vii, a_system_not_listed_and_not_covered_is_not_high_risk, a_listed_system_with_a_significant_change_follows_its_procedure, an_annex_x_component_has_until_31_december_2030, on_31_december_2030_the_annex_x_component_follows_its_procedure, a_public_authority_system_has_until_2_august_2030, on_2_august_2030_the_public_authority_system_follows_its_procedure, an_unchanged_system_placed_early_is_outside_the_regulation, law_enforcement_use_makes_the_authority_the_notified_body, other_use_gets_the_providers_choice, a_point_three_system_is_outside_article_43_1, a_substantial_modification_needs_a_new_assessment, another_change_is_not_required, a_pre_determined_change_is_settled_not_required, a_first_assessment_is_no_new_assessment, other_legislation_asks_for_a_single_declaration, without_other_legislation_a_declaration_under_this_regulation, the_end_day_is_kept, the_day_after_the_end_day_has_ended, the_leap_day_end_day_is_28_february, a_digital_system_needs_the_digital_marking, a_physical_system_digital_marking_not_required, a_physical_system_bears_the_marking, the_packaging_carries_the_marking_when_the_system_cannot, a_notified_body_adds_its_number, other_union_law_is_indicated, a_point_two_system_registers_at_national_level, a_point_three_system_registers_in_the_eu_database, a_point_one_system_registers_in_the_secure_section, a_concluded_point_two_system_registers_in_the_eu_database, an_unlisted_system_has_no_registration_duty, a_public_deployer_registers_its_use, a_private_deployer_has_no_registration_duty, a_public_deployer_of_a_point_six_system_uses_the_secure_section, a_public_deployer_of_a_point_two_system_has_no_duty, a_duplicated_key_is_an_input_problem]).
cp_test_fail_names([the_classification_day_itself_is_applicable, section_a_only_on_the_annex_i_day_applies, standards_not_in_full_lose_the_option, point_one_with_full_standards_is_not_bound_to_annex_vii, an_unrestricted_standard_has_no_restricted_part, a_listed_system_is_high_risk, on_31_december_2030_the_annex_x_component_must_comply, on_2_august_2030_the_public_authority_system_must_comply, a_significantly_changed_system_placed_early_is_inside, other_use_leaves_the_choice_to_the_provider, a_point_three_system_gets_no_market_surveillance_authority, another_change_needs_no_new_assessment, a_pre_determined_change_needs_no_new_assessment, an_assessed_system_has_a_previous_assessment, without_other_legislation_no_single_declaration, the_day_after_the_end_day_is_not_kept, the_leap_day_end_day_is_not_ended, a_physical_system_needs_no_digital_marking, a_digital_system_bears_no_affixed_marking, the_packaging_does_not_when_the_system_can, no_notified_body_no_number, no_other_union_law_no_indication, a_point_three_system_does_not_register_at_national_level, a_point_three_system_is_not_in_the_secure_section, a_concluded_point_two_system_is_not_national, a_listed_system_has_a_registration_duty, a_private_deployer_registers_nothing, a_public_deployer_of_a_point_four_system_does_not, the_well_formed_baseline_is_no_input_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
