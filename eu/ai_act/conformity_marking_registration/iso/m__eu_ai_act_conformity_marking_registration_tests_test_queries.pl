% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_conformity_marking_registration_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_conformity_marking_registration_queries, [conformity_marking_registration_profile_keys/1, conformity_marking_registration_what_if/4, not_applicable_on_date/0, registration_at_national_level/0, status_of_the_ai_system/0]).
:- use_module(m__eu_ai_act_conformity_marking_registration_kernel, [conformity_marking_registration_input_problems/2]).
:- use_module(m__eu_ai_act_conformity_marking_registration_conformity_marking_registration, [conformity_marking_registration_status/2, conformity_marking_registration_checklist/2, conformity_assessment_procedure/4, registration_status/5, declaration_keeping_status/4, listed_items/3]).
:- use_module(m__eu_ai_act_conformity_marking_registration_fixtures, [conformity_marking_registration_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    conformity_marking_registration_profile_keys(ProfileKeys),
    ProfileKeys == [annex_iii_point, provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, covered_by_union_harmonisation_legislation_listed_in_section_a_of_annex_i, component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, placed_on_the_market_or_put_into_service_before_the_application_day, significant_changes_in_design_from_the_application_day, intended_to_be_used_by_public_authorities, harmonised_standards_or_common_specifications_applied_in_full, applied_harmonised_standard_published_with_a_restriction, harmonisation_legislation_offers_an_option_without_third_party_conformity_assessment, intended_to_be_put_into_service_by_law_enforcement_immigration_or_asylum_authorities_or_union_institutions_bodies_offices_or_agencies, already_subject_to_a_conformity_assessment_procedure, change_pre_determined_for_a_system_that_continues_to_learn, substantial_modification, other_union_harmonisation_legislation_requires_an_eu_declaration_of_conformity, provided_digitally, affixing_to_the_system_possible_and_warranted, notified_body_involved_in_the_conformity_assessment, other_union_law_provides_for_affixing_the_ce_marking, deployer_is_a_public_authority_or_union_institution_body_office_or_agency_or_acts_on_their_behalf].
test(the_reexported_input_check_names_an_unknown_key) :-
    conformity_marking_registration_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(the_result_vocabulary_is_exported) :-
    not_applicable_on_date,
    registration_at_national_level,
    status_of_the_ai_system.
test(a_what_if_on_the_point_moves_a_registration_to_the_secure_section) :-
    conformity_marking_registration_profile_for(registration_point_two_provider, Request),
    conformity_marking_registration_what_if(Request, annex_iii_point, annex_iii_point_1, registration_in_the_secure_non_public_section_of_the_eu_database).
test(a_what_if_settles_an_unsure_judgement) :-
    conformity_marking_registration_profile_for(substantial_modification_unsure, Request),
    conformity_marking_registration_what_if(Request, substantial_modification, true, new_conformity_assessment_required).
test(a_what_if_supplies_the_missing_point) :-
    conformity_marking_registration_profile_for(missing_annex_iii_point, Request),
    conformity_marking_registration_what_if(Request, annex_iii_point, annex_iii_point_1, choice_of_internal_control_under_annex_vi_or_notified_body_procedure_under_annex_vii).
test(a_what_if_with_a_wrong_value_is_an_input_problem) :-
    conformity_marking_registration_profile_for(digital_marking_required, Request),
    conformity_marking_registration_what_if(Request, provided_digitally, maybe, input_problems([wrong_type(provided_digitally)])).
test(a_what_if_gives_one_answer) :-
    conformity_marking_registration_profile_for(deployer_private, Request),
    findall(Status, conformity_marking_registration_what_if(Request, deployer_is_a_public_authority_or_union_institution_body_office_or_agency_or_acts_on_their_behalf, true, Status), Statuses),
    Statuses == [registration_in_the_eu_database].
test(the_status_of_a_request) :-
    conformity_marking_registration_profile_for(single_declaration, Request),
    conformity_marking_registration_status(Request, single_declaration_for_all_applicable_union_law).
test(the_procedure_of_a_point_two_system) :-
    conformity_marking_registration_profile_for(registration_point_two_provider, registration_status(Profile, provider, AssessmentDate)),
    conformity_assessment_procedure(Profile, AssessmentDate, internal_control_under_annex_vi, _).
test(the_registration_obligation_of_a_point_one_provider) :-
    conformity_marking_registration_profile_for(registration_point_one_provider, registration_status(Profile, provider, AssessmentDate)),
    registration_status(Profile, provider, AssessmentDate, registration_in_the_secure_non_public_section_of_the_eu_database, Citations),
    member(cite(eu_reg_2024_1689_art_49_4_a), Citations).
test(the_keeping_period_ends_after_the_end_day) :-
    declaration_keeping_status(date(2027, 12, 2), date(2037, 12, 2), declaration_to_be_kept, _),
    declaration_keeping_status(date(2027, 12, 2), date(2037, 12, 3), keeping_period_ended, _).
test(the_annex_vi_list) :-
    listed_items(annex_vi_internal_control, Items, _),
    Items == [verification_of_the_quality_management_system_against_article_17, examination_of_the_technical_documentation_against_the_essential_requirements, verification_of_the_consistency_of_design_development_and_post_market_monitoring_with_the_technical_documentation].
test(the_annex_ix_secure_list_drops_point_four) :-
    listed_items(annex_ix_secure_section, Items, _),
    Items == [union_wide_unique_single_identification_number_of_the_testing, name_and_contact_details_of_the_provider_and_of_the_deployers_involved_in_the_testing, brief_description_of_the_ai_system_and_of_its_intended_purpose, information_on_suspension_or_termination_of_the_testing].
test(the_checklist_carries_cite_provenance) :-
    conformity_marking_registration_profile_for(registration_point_two_provider, Request),
    conformity_marking_registration_checklist(Request, [item(registration_status, registration_at_national_level, Citations)]),
    member(cite(eu_reg_2024_1689_art_49_5), Citations).

test(a_what_if_does_not_keep_the_old_answer, fail) :-
    conformity_marking_registration_profile_for(deployer_private, Request),
    conformity_marking_registration_what_if(Request, deployer_is_a_public_authority_or_union_institution_body_office_or_agency_or_acts_on_their_behalf, true, no_registration_duty).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_names_an_unknown_key, the_result_vocabulary_is_exported, a_what_if_on_the_point_moves_a_registration_to_the_secure_section, a_what_if_settles_an_unsure_judgement, a_what_if_supplies_the_missing_point, a_what_if_with_a_wrong_value_is_an_input_problem, a_what_if_gives_one_answer, the_status_of_a_request, the_procedure_of_a_point_two_system, the_registration_obligation_of_a_point_one_provider, the_keeping_period_ends_after_the_end_day, the_annex_vi_list, the_annex_ix_secure_list_drops_point_four, the_checklist_carries_cite_provenance]).
cp_test_fail_names([a_what_if_does_not_keep_the_old_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
