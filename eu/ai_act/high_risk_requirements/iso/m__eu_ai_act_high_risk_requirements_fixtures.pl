% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements_fixtures, [high_risk_requirements_subject/1, high_risk_requirements_profile_for/2, high_risk_requirements_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_high_risk_requirements_high_risk_requirements, [decide_high_risk_requirements/2]).

high_risk_requirements_subject(annex_iii_system_on_the_general_date).
high_risk_requirements_subject(annex_iii_system_the_day_before_the_general_date).
high_risk_requirements_subject(annex_i_system_on_its_application_date).
high_risk_requirements_subject(annex_i_system_the_day_before_its_application_date).
high_risk_requirements_subject(system_classified_under_neither_route).
high_risk_requirements_subject(system_classified_under_annex_iii_for_human_oversight).
high_risk_requirements_subject(point_1_a_system_minimum_logging).
high_risk_requirements_subject(other_annex_iii_system_minimum_logging).
high_risk_requirements_subject(separate_verification_excepted).
high_risk_requirements_subject(separate_verification_without_the_disproportionate_view).
high_risk_requirements_subject(annex_x_component_the_day_before_its_deadline).
high_risk_requirements_subject(annex_x_component_on_its_deadline).
high_risk_requirements_subject(existing_system_without_significant_changes).
high_risk_requirements_subject(existing_system_with_significant_changes).
high_risk_requirements_subject(public_authority_system_the_day_before_its_deadline).
high_risk_requirements_subject(public_authority_system_on_its_deadline).
high_risk_requirements_subject(system_not_training_ai_models).
high_risk_requirements_subject(system_training_ai_models).
high_risk_requirements_subject(small_provider_technical_documentation).
high_risk_requirements_subject(large_provider_technical_documentation).
high_risk_requirements_subject(component_of_products_photographs).
high_risk_requirements_subject(not_a_component_of_products_photographs).
high_risk_requirements_subject(open_element_logging_mechanisms).
high_risk_requirements_subject(provider_identity_element).
high_risk_requirements_subject(product_legislation_information).
high_risk_requirements_subject(no_product_legislation_information).
high_risk_requirements_subject(system_with_nothing_stated).
high_risk_requirements_subject(system_with_an_unsure_design_change).
high_risk_requirements_subject(profile_with_a_duplicate_key).

high_risk_requirements_profile_for(Subject, Request) :-
    fixture_case(Subject, Request).

system_profile(AnnexThree, AnnexOne, PointListed, Purposes, Disproportionate, Training, SmallProvider, AnnexTenComponent, PlacedBefore, SignificantChanges, PublicAuthorities, [attribute(system_is_a_high_risk_ai_system_listed_in_annex_iii, AnnexThree), attribute(system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i, AnnexOne), attribute(system_listed_under_point_1_a_of_annex_iii, PointListed), attribute(used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum, Purposes), attribute(union_or_national_law_considers_the_separate_verification_disproportionate, Disproportionate), attribute(uses_techniques_involving_the_training_of_ai_models_with_data, Training), attribute(provider_is_an_sme_including_a_start_up_or_an_smc, SmallProvider), attribute(component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, AnnexTenComponent), attribute(placed_on_the_market_or_put_into_service_before_the_chapter_iii_date, PlacedBefore), attribute(significant_changes_in_design_as_from_the_chapter_iii_date, SignificantChanges), attribute(intended_to_be_used_by_public_authorities, PublicAuthorities)]).

annex_three_profile(Profile) :-
    system_profile(true, false, false, false, false, true, false, false, false, false, false, Profile).

fixture_case(annex_iii_system_on_the_general_date, requirement_query(Profile, risk_management_system, date(2027, 12, 2))) :-
    annex_three_profile(Profile).
fixture_case(annex_iii_system_the_day_before_the_general_date, requirement_query(Profile, risk_management_system, date(2027, 12, 1))) :-
    annex_three_profile(Profile).
fixture_case(annex_i_system_on_its_application_date, requirement_query(Profile, record_keeping, date(2028, 8, 2))) :-
    system_profile(false, true, false, false, false, true, false, false, false, false, false, Profile).
fixture_case(annex_i_system_the_day_before_its_application_date, requirement_query(Profile, record_keeping, date(2028, 8, 1))) :-
    system_profile(false, true, false, false, false, true, false, false, false, false, false, Profile).
fixture_case(system_classified_under_neither_route, requirement_query(Profile, human_oversight, date(2029, 1, 1))) :-
    system_profile(false, false, false, false, false, true, false, false, false, false, false, Profile).
fixture_case(system_classified_under_annex_iii_for_human_oversight, requirement_query(Profile, human_oversight, date(2029, 1, 1))) :-
    annex_three_profile(Profile).
fixture_case(point_1_a_system_minimum_logging, requirement_query(Profile, minimum_logging_capabilities_for_point_1_a_systems, date(2028, 1, 1))) :-
    system_profile(true, false, true, false, false, true, false, false, false, false, false, Profile).
fixture_case(other_annex_iii_system_minimum_logging, requirement_query(Profile, minimum_logging_capabilities_for_point_1_a_systems, date(2028, 1, 1))) :-
    annex_three_profile(Profile).
fixture_case(separate_verification_excepted, requirement_query(Profile, separate_verification_by_at_least_two_natural_persons, date(2028, 1, 1))) :-
    system_profile(true, false, true, true, true, true, false, false, false, false, false, Profile).
fixture_case(separate_verification_without_the_disproportionate_view, requirement_query(Profile, separate_verification_by_at_least_two_natural_persons, date(2028, 1, 1))) :-
    system_profile(true, false, true, true, false, true, false, false, false, false, false, Profile).
fixture_case(annex_x_component_the_day_before_its_deadline, requirement_query(Profile, human_oversight, date(2030, 12, 30))) :-
    system_profile(true, false, false, false, false, true, false, true, false, false, false, Profile).
fixture_case(annex_x_component_on_its_deadline, requirement_query(Profile, human_oversight, date(2030, 12, 31))) :-
    system_profile(true, false, false, false, false, true, false, true, false, false, false, Profile).
fixture_case(existing_system_without_significant_changes, requirement_query(Profile, risk_management_system, date(2029, 1, 1))) :-
    system_profile(true, false, false, false, false, true, false, false, true, false, false, Profile).
fixture_case(existing_system_with_significant_changes, requirement_query(Profile, risk_management_system, date(2029, 1, 1))) :-
    system_profile(true, false, false, false, false, true, false, false, true, true, false, Profile).
fixture_case(public_authority_system_the_day_before_its_deadline, requirement_query(Profile, risk_management_system, date(2030, 8, 1))) :-
    system_profile(true, false, false, false, false, true, false, false, true, false, true, Profile).
fixture_case(public_authority_system_on_its_deadline, requirement_query(Profile, risk_management_system, date(2030, 8, 2))) :-
    system_profile(true, false, false, false, false, true, false, false, true, false, true, Profile).
fixture_case(system_not_training_ai_models, requirement_query(Profile, data_and_data_governance, date(2028, 1, 1))) :-
    system_profile(true, false, false, false, false, false, false, false, false, false, false, Profile).
fixture_case(system_training_ai_models, requirement_query(Profile, data_and_data_governance, date(2028, 1, 1))) :-
    annex_three_profile(Profile).
fixture_case(small_provider_technical_documentation, requirement_query(Profile, technical_documentation, date(2028, 1, 1))) :-
    system_profile(true, false, false, false, false, true, true, false, false, false, false, Profile).
fixture_case(large_provider_technical_documentation, requirement_query(Profile, technical_documentation, date(2028, 1, 1))) :-
    annex_three_profile(Profile).
fixture_case(component_of_products_photographs, element_query([attribute(system_is_a_component_of_products, true)], annex_iv_point_1_f)).
fixture_case(not_a_component_of_products_photographs, element_query([attribute(system_is_a_component_of_products, false)], annex_iv_point_1_f)).
fixture_case(open_element_logging_mechanisms, element_query([], article_13_3_point_f)).
fixture_case(provider_identity_element, element_query([], article_13_3_point_a)).
fixture_case(product_legislation_information, element_query([attribute(related_to_a_product_covered_by_annex_i_section_a, true)], article_11_2_information_under_annex_i_section_a_legislation)).
fixture_case(no_product_legislation_information, element_query([attribute(related_to_a_product_covered_by_annex_i_section_a, false)], article_11_2_information_under_annex_i_section_a_legislation)).
fixture_case(system_with_nothing_stated, requirement_query([], risk_management_system, date(2028, 1, 1))).
fixture_case(system_with_an_unsure_design_change, requirement_query(Profile, risk_management_system, date(2029, 1, 1))) :-
    system_profile(true, false, false, false, false, true, false, false, true, unsure, false, Profile).
fixture_case(profile_with_a_duplicate_key, requirement_query([attribute(provider_is_an_sme_including_a_start_up_or_an_smc, true), attribute(provider_is_an_sme_including_a_start_up_or_an_smc, false)], technical_documentation, date(2028, 1, 1))).

high_risk_requirements_assess(Subject, Verdict) :-
    high_risk_requirements_profile_for(Subject, Request),
    decide_high_risk_requirements(Request, Verdict).
