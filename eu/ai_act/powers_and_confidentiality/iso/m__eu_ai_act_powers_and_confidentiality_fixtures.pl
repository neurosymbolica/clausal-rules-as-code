% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_subject/1, powers_and_confidentiality_profile_for/2, powers_and_confidentiality_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [decide_powers_and_confidentiality/2]).

powers_and_confidentiality_subject(gpai_same_provider_on_the_general_date).
powers_and_confidentiality_subject(gpai_same_provider_the_day_before).
powers_and_confidentiality_subject(gpai_related_to_an_annex_i_product).
powers_and_confidentiality_subject(deployer_outside_the_providers_undertaking).
powers_and_confidentiality_subject(designated_platform_only).
powers_and_confidentiality_subject(undesignated_platform_control).
powers_and_confidentiality_subject(financial_institution_on_the_annex_iii_date).
powers_and_confidentiality_subject(financial_institution_the_day_before_the_annex_iii_date).
powers_and_confidentiality_subject(ordinary_system_national_authority).
powers_and_confidentiality_subject(court_of_justice_in_its_judicial_capacity).
powers_and_confidentiality_subject(union_agency_and_the_european_data_protection_supervisor).
powers_and_confidentiality_subject(annex_iii_point_6_on_the_annex_iii_date).
powers_and_confidentiality_subject(annex_iii_point_6_the_day_before).
powers_and_confidentiality_subject(financial_institution_with_article_74_7_identification).
powers_and_confidentiality_subject(financial_institution_without_identification).
powers_and_confidentiality_subject(annex_i_section_a_with_article_74_3_designation).
powers_and_confidentiality_subject(annex_i_section_a_without_designation).
powers_and_confidentiality_subject(annex_i_section_a_the_day_before_the_annex_i_date).
powers_and_confidentiality_subject(documentation_access_necessary).
powers_and_confidentiality_subject(documentation_access_not_necessary).
powers_and_confidentiality_subject(source_code_all_conditions).
powers_and_confidentiality_subject(source_code_without_a_reasoned_request).
powers_and_confidentiality_subject(material_access_for_a_system_that_is_not_high_risk).
powers_and_confidentiality_subject(material_access_the_day_before_the_annex_iii_date).
powers_and_confidentiality_subject(material_access_the_day_before_the_annex_i_date).
powers_and_confidentiality_subject(material_access_on_the_annex_i_date).
powers_and_confidentiality_subject(information_access_necessary_for_the_mandate).
powers_and_confidentiality_subject(information_access_not_necessary_for_the_mandate).
powers_and_confidentiality_subject(requesting_body_outside_article_77).
powers_and_confidentiality_subject(testing_request_for_a_system_that_is_not_high_risk).
powers_and_confidentiality_subject(testing_request_with_insufficient_documentation).
powers_and_confidentiality_subject(testing_request_without_a_reasoned_request).
powers_and_confidentiality_subject(serious_incident_in_real_world_testing).
powers_and_confidentiality_subject(no_incident_and_no_grounds).
powers_and_confidentiality_subject(unsure_grounds_in_real_world_testing).
powers_and_confidentiality_subject(decision_with_grounds_and_challenge).
powers_and_confidentiality_subject(decision_with_grounds_only).
powers_and_confidentiality_subject(decision_with_challenge_only).
powers_and_confidentiality_subject(decision_with_neither).
powers_and_confidentiality_subject(confidentiality_on_the_article_78_date).
powers_and_confidentiality_subject(confidentiality_the_day_before_the_article_78_date).
powers_and_confidentiality_subject(information_not_obtained_in_carrying_out_tasks).
powers_and_confidentiality_subject(consultation_for_annex_iii_point_7_jeopardising_security).
powers_and_confidentiality_subject(consultation_without_jeopardy).
powers_and_confidentiality_subject(consultation_for_information_not_exchanged_in_confidence).
powers_and_confidentiality_subject(consultation_the_day_before_the_annex_iii_date).
powers_and_confidentiality_subject(missing_operator_key_named_first).
powers_and_confidentiality_subject(absent_platform_designation_referred).
powers_and_confidentiality_subject(unsure_direct_connection_referred).
powers_and_confidentiality_subject(duplicate_and_unknown_keys).
powers_and_confidentiality_subject(impossible_date_2026_02_29).

statement(Value, attested(Value, attestation(host_service, recorded_moment, statement_supplied, none))).

ai_office_profile(Supervised, Based, Platform, Classification, AnnexArea, Product, Category, Connection, Profile) :-
    statement(Platform, PlatformStatement),
    Profile = [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, Supervised), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, Based), attribute(part_of_a_designated_very_large_online_platform_or_search_engine, PlatformStatement), attribute(high_risk_classification, Classification), attribute(annex_iii_area, AnnexArea), attribute(annex_i_product, Product), attribute(provider_category, Category), attribute(in_direct_connection_with_the_provision_of_financial_services, Connection)].

authority_profile(Institution, Classification, AnnexArea, Product, FinancialInstitution, Connection, Designated, Identified, Profile) :-
    statement(Designated, DesignationStatement),
    statement(Identified, IdentificationStatement),
    Profile = [attribute(union_institution_status, Institution), attribute(high_risk_classification, Classification), attribute(annex_iii_area, AnnexArea), attribute(annex_i_product, Product), attribute(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, FinancialInstitution), attribute(in_direct_connection_with_the_provision_of_financial_services, Connection), attribute(member_state_designated_another_authority_under_article_74_3, DesignationStatement), attribute(member_state_identified_another_authority_under_article_74_7, IdentificationStatement)].

material_profile(Classification, AccessNecessary, RequestMade, SourceNecessary, Exhausted, Profile) :-
    Profile = [attribute(high_risk_classification, Classification), attribute(access_necessary_to_fulfil_the_tasks, AccessNecessary), attribute(reasoned_request_for_source_code_made, RequestMade), attribute(source_code_access_necessary_to_assess_conformity, SourceNecessary), attribute(verification_on_data_and_documentation_exhausted_or_insufficient, Exhausted)].

body_profile(Classification, SupervisingBody, Created, Mandate, TestingRequest, Insufficient, Profile) :-
    Profile = [attribute(high_risk_classification, Classification), attribute(body_supervises_or_enforces_union_law_protecting_fundamental_rights, SupervisingBody), attribute(information_created_or_maintained_under_this_regulation, Created), attribute(access_necessary_for_the_mandate_within_the_jurisdiction, Mandate), attribute(reasoned_request_for_testing_made, TestingRequest), attribute(documentation_insufficient_to_ascertain_an_infringement, Insufficient)].

testing_profile(Informed, Grounds, [attribute(informed_of_a_serious_incident, Informed), attribute(grounds_that_the_testing_conditions_are_not_met, Grounds)]).

decision_profile(Grounds, Challenge, [attribute(decision_indicates_the_grounds, Grounds), attribute(decision_indicates_how_to_challenge_it, Challenge)]).

confidentiality_profile(Involved, Obtained, [attribute(involved_in_the_application_of_this_regulation, Involved), attribute(obtained_in_carrying_out_its_tasks_and_activities, Obtained)]).

disclosure_profile(Classification, AnnexArea, Exchanged, UsedByAuthorities, Jeopardise, Profile) :-
    Profile = [attribute(high_risk_classification, Classification), attribute(annex_iii_area, AnnexArea), attribute(exchanged_on_a_confidential_basis_between_competent_authorities, Exchanged), attribute(used_by_law_enforcement_border_control_immigration_or_asylum_authorities, UsedByAuthorities), attribute(disclosure_would_jeopardise_public_and_national_security_interests, Jeopardise)].

ordinary_system([attribute(high_risk_classification, not_high_risk), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(provider_category, other_provider), attribute(in_direct_connection_with_the_provision_of_financial_services, false)]).

powers_and_confidentiality_profile_for(gpai_same_provider_on_the_general_date, ai_office_competence(Profile, date(2026, 8, 2))) :-
    ai_office_profile(true, true, false, not_high_risk, not_referred_to_in_annex_iii, not_related_to_an_annex_i_product, other_provider, false, Profile).
powers_and_confidentiality_profile_for(gpai_same_provider_the_day_before, ai_office_competence(Profile, date(2026, 8, 1))) :-
    ai_office_profile(true, true, false, not_high_risk, not_referred_to_in_annex_iii, not_related_to_an_annex_i_product, other_provider, false, Profile).
powers_and_confidentiality_profile_for(gpai_related_to_an_annex_i_product, ai_office_competence(Profile, date(2026, 8, 2))) :-
    ai_office_profile(true, true, false, not_high_risk, not_referred_to_in_annex_iii, annex_i_section_b, other_provider, false, Profile).
powers_and_confidentiality_profile_for(deployer_outside_the_providers_undertaking, ai_office_competence(Profile, date(2026, 8, 2))) :-
    ai_office_profile(false, true, false, not_high_risk, not_referred_to_in_annex_iii, not_related_to_an_annex_i_product, other_provider, false, Profile).
powers_and_confidentiality_profile_for(designated_platform_only, ai_office_competence(Profile, date(2026, 9, 1))) :-
    ai_office_profile(true, false, true, not_high_risk, not_referred_to_in_annex_iii, not_related_to_an_annex_i_product, other_provider, false, Profile).
powers_and_confidentiality_profile_for(undesignated_platform_control, ai_office_competence(Profile, date(2026, 9, 1))) :-
    ai_office_profile(true, false, false, not_high_risk, not_referred_to_in_annex_iii, not_related_to_an_annex_i_product, other_provider, false, Profile).
powers_and_confidentiality_profile_for(financial_institution_on_the_annex_iii_date, ai_office_competence(Profile, date(2027, 12, 2))) :-
    ai_office_profile(true, true, false, high_risk_under_annex_iii, annex_iii_point_5, not_related_to_an_annex_i_product, regulated_financial_institution, true, Profile).
powers_and_confidentiality_profile_for(financial_institution_the_day_before_the_annex_iii_date, ai_office_competence(Profile, date(2027, 12, 1))) :-
    ai_office_profile(true, true, false, high_risk_under_annex_iii, annex_iii_point_5, not_related_to_an_annex_i_product, regulated_financial_institution, true, Profile).
powers_and_confidentiality_profile_for(ordinary_system_national_authority, market_surveillance_authority(Profile, date(2026, 9, 1))) :-
    authority_profile(not_a_union_institution_body_office_or_agency, not_high_risk, not_referred_to_in_annex_iii, not_related_to_an_annex_i_product, false, false, false, false, Profile).
powers_and_confidentiality_profile_for(court_of_justice_in_its_judicial_capacity, market_surveillance_authority(Profile, date(2026, 9, 1))) :-
    authority_profile(court_of_justice_acting_in_its_judicial_capacity, not_high_risk, not_referred_to_in_annex_iii, not_related_to_an_annex_i_product, false, false, false, false, Profile).
powers_and_confidentiality_profile_for(union_agency_and_the_european_data_protection_supervisor, market_surveillance_authority(Profile, date(2026, 9, 1))) :-
    authority_profile(union_institution_body_office_or_agency, not_high_risk, not_referred_to_in_annex_iii, not_related_to_an_annex_i_product, false, false, false, false, Profile).
powers_and_confidentiality_profile_for(annex_iii_point_6_on_the_annex_iii_date, market_surveillance_authority(Profile, date(2027, 12, 2))) :-
    authority_profile(not_a_union_institution_body_office_or_agency, high_risk_under_annex_iii, annex_iii_point_6, not_related_to_an_annex_i_product, false, false, false, false, Profile).
powers_and_confidentiality_profile_for(annex_iii_point_6_the_day_before, market_surveillance_authority(Profile, date(2027, 12, 1))) :-
    authority_profile(not_a_union_institution_body_office_or_agency, high_risk_under_annex_iii, annex_iii_point_6, not_related_to_an_annex_i_product, false, false, false, false, Profile).
powers_and_confidentiality_profile_for(financial_institution_with_article_74_7_identification, market_surveillance_authority(Profile, date(2028, 1, 1))) :-
    authority_profile(not_a_union_institution_body_office_or_agency, high_risk_under_annex_iii, annex_iii_point_5, not_related_to_an_annex_i_product, true, true, false, true, Profile).
powers_and_confidentiality_profile_for(financial_institution_without_identification, market_surveillance_authority(Profile, date(2028, 1, 1))) :-
    authority_profile(not_a_union_institution_body_office_or_agency, high_risk_under_annex_iii, annex_iii_point_5, not_related_to_an_annex_i_product, true, true, false, false, Profile).
powers_and_confidentiality_profile_for(annex_i_section_a_with_article_74_3_designation, market_surveillance_authority(Profile, date(2028, 8, 2))) :-
    authority_profile(not_a_union_institution_body_office_or_agency, high_risk_under_annex_i_only, not_referred_to_in_annex_iii, annex_i_section_a, false, false, true, false, Profile).
powers_and_confidentiality_profile_for(annex_i_section_a_without_designation, market_surveillance_authority(Profile, date(2028, 8, 2))) :-
    authority_profile(not_a_union_institution_body_office_or_agency, high_risk_under_annex_i_only, not_referred_to_in_annex_iii, annex_i_section_a, false, false, false, false, Profile).
powers_and_confidentiality_profile_for(annex_i_section_a_the_day_before_the_annex_i_date, market_surveillance_authority(Profile, date(2028, 8, 1))) :-
    authority_profile(not_a_union_institution_body_office_or_agency, high_risk_under_annex_i_only, not_referred_to_in_annex_iii, annex_i_section_a, false, false, true, false, Profile).
powers_and_confidentiality_profile_for(documentation_access_necessary, provider_material_access(Profile, documentation_and_data_sets, date(2028, 1, 1))) :-
    material_profile(high_risk_under_annex_iii, true, true, true, true, Profile).
powers_and_confidentiality_profile_for(documentation_access_not_necessary, provider_material_access(Profile, documentation_and_data_sets, date(2028, 1, 1))) :-
    material_profile(high_risk_under_annex_iii, false, true, true, true, Profile).
powers_and_confidentiality_profile_for(source_code_all_conditions, provider_material_access(Profile, source_code, date(2028, 1, 1))) :-
    material_profile(high_risk_under_annex_iii, true, true, true, true, Profile).
powers_and_confidentiality_profile_for(source_code_without_a_reasoned_request, provider_material_access(Profile, source_code, date(2028, 1, 1))) :-
    material_profile(high_risk_under_annex_iii, true, false, true, true, Profile).
powers_and_confidentiality_profile_for(material_access_for_a_system_that_is_not_high_risk, provider_material_access(Profile, source_code, date(2028, 1, 1))) :-
    material_profile(not_high_risk, true, true, true, true, Profile).
powers_and_confidentiality_profile_for(material_access_the_day_before_the_annex_iii_date, provider_material_access(Profile, documentation_and_data_sets, date(2027, 12, 1))) :-
    material_profile(high_risk_under_annex_iii, true, true, true, true, Profile).
powers_and_confidentiality_profile_for(material_access_the_day_before_the_annex_i_date, provider_material_access(Profile, documentation_and_data_sets, date(2028, 8, 1))) :-
    material_profile(high_risk_under_annex_i_only, true, true, true, true, Profile).
powers_and_confidentiality_profile_for(material_access_on_the_annex_i_date, provider_material_access(Profile, documentation_and_data_sets, date(2028, 8, 2))) :-
    material_profile(high_risk_under_annex_i_only, true, true, true, true, Profile).
powers_and_confidentiality_profile_for(information_access_necessary_for_the_mandate, fundamental_rights_body_access(Profile, information_or_documentation, date(2026, 9, 1))) :-
    body_profile(not_high_risk, true, true, true, false, false, Profile).
powers_and_confidentiality_profile_for(information_access_not_necessary_for_the_mandate, fundamental_rights_body_access(Profile, information_or_documentation, date(2026, 9, 1))) :-
    body_profile(not_high_risk, true, true, false, false, false, Profile).
powers_and_confidentiality_profile_for(requesting_body_outside_article_77, fundamental_rights_body_access(Profile, information_or_documentation, date(2026, 9, 1))) :-
    body_profile(not_high_risk, false, true, true, true, true, Profile).
powers_and_confidentiality_profile_for(testing_request_for_a_system_that_is_not_high_risk, fundamental_rights_body_access(Profile, testing_of_the_high_risk_ai_system, date(2028, 1, 1))) :-
    body_profile(not_high_risk, true, false, false, true, true, Profile).
powers_and_confidentiality_profile_for(testing_request_with_insufficient_documentation, fundamental_rights_body_access(Profile, testing_of_the_high_risk_ai_system, date(2028, 1, 1))) :-
    body_profile(high_risk_under_annex_iii, true, false, false, true, true, Profile).
powers_and_confidentiality_profile_for(testing_request_without_a_reasoned_request, fundamental_rights_body_access(Profile, testing_of_the_high_risk_ai_system, date(2028, 1, 1))) :-
    body_profile(high_risk_under_annex_iii, true, false, false, false, true, Profile).
powers_and_confidentiality_profile_for(serious_incident_in_real_world_testing, real_world_testing_measure(Profile, date(2026, 9, 1))) :-
    testing_profile(true, false, Profile).
powers_and_confidentiality_profile_for(no_incident_and_no_grounds, real_world_testing_measure(Profile, date(2026, 9, 1))) :-
    testing_profile(false, false, Profile).
powers_and_confidentiality_profile_for(unsure_grounds_in_real_world_testing, real_world_testing_measure(Profile, date(2026, 9, 1))) :-
    testing_profile(false, unsure, Profile).
powers_and_confidentiality_profile_for(decision_with_grounds_and_challenge, testing_decision_statement(Profile, date(2026, 9, 1))) :-
    decision_profile(true, true, Profile).
powers_and_confidentiality_profile_for(decision_with_grounds_only, testing_decision_statement(Profile, date(2026, 9, 1))) :-
    decision_profile(true, false, Profile).
powers_and_confidentiality_profile_for(decision_with_challenge_only, testing_decision_statement(Profile, date(2026, 9, 1))) :-
    decision_profile(false, true, Profile).
powers_and_confidentiality_profile_for(decision_with_neither, testing_decision_statement(Profile, date(2026, 9, 1))) :-
    decision_profile(false, false, Profile).
powers_and_confidentiality_profile_for(confidentiality_on_the_article_78_date, confidentiality_duty(Profile, date(2025, 8, 2))) :-
    confidentiality_profile(true, true, Profile).
powers_and_confidentiality_profile_for(confidentiality_the_day_before_the_article_78_date, confidentiality_duty(Profile, date(2025, 8, 1))) :-
    confidentiality_profile(true, true, Profile).
powers_and_confidentiality_profile_for(information_not_obtained_in_carrying_out_tasks, confidentiality_duty(Profile, date(2026, 1, 1))) :-
    confidentiality_profile(true, false, Profile).
powers_and_confidentiality_profile_for(consultation_for_annex_iii_point_7_jeopardising_security, confidential_disclosure_consultation(Profile, date(2028, 1, 1))) :-
    disclosure_profile(high_risk_under_annex_iii, annex_iii_point_7, true, true, true, Profile).
powers_and_confidentiality_profile_for(consultation_without_jeopardy, confidential_disclosure_consultation(Profile, date(2028, 1, 1))) :-
    disclosure_profile(high_risk_under_annex_iii, annex_iii_point_7, true, true, false, Profile).
powers_and_confidentiality_profile_for(consultation_for_information_not_exchanged_in_confidence, confidential_disclosure_consultation(Profile, date(2028, 1, 1))) :-
    disclosure_profile(high_risk_under_annex_iii, annex_iii_point_7, false, true, true, Profile).
powers_and_confidentiality_profile_for(consultation_the_day_before_the_annex_iii_date, confidential_disclosure_consultation(Profile, date(2027, 12, 1))) :-
    disclosure_profile(high_risk_under_annex_iii, annex_iii_point_7, true, true, true, Profile).
powers_and_confidentiality_profile_for(missing_operator_key_named_first, ai_office_competence(Profile, date(2026, 9, 1))) :-
    ordinary_system(Profile).
powers_and_confidentiality_profile_for(absent_platform_designation_referred, ai_office_competence(Profile, date(2026, 9, 1))) :-
    ordinary_system(System),
    Profile = [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, false)|System].
powers_and_confidentiality_profile_for(unsure_direct_connection_referred, ai_office_competence(Profile, date(2028, 1, 1))) :-
    ai_office_profile(true, true, false, high_risk_under_annex_iii, annex_iii_point_3, not_related_to_an_annex_i_product, regulated_financial_institution, unsure, Profile).
powers_and_confidentiality_profile_for(duplicate_and_unknown_keys, real_world_testing_measure(Profile, date(2026, 9, 1))) :-
    Profile = [attribute(informed_of_a_serious_incident, true), attribute(informed_of_a_serious_incident, false), attribute(colour, blue)].
powers_and_confidentiality_profile_for(impossible_date_2026_02_29, confidentiality_duty([], date(2026, 2, 29))).
powers_and_confidentiality_profile_for(todo_baseline_subject, confidentiality_duty(Profile, date(2026, 1, 1))) :-
    confidentiality_profile(true, true, Profile).

powers_and_confidentiality_assess(Subject, Verdict) :-
    powers_and_confidentiality_profile_for(Subject, Request),
    decide_powers_and_confidentiality(Request, Verdict).
