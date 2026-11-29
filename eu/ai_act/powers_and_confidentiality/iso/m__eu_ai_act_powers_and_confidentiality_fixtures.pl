% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_subject/1, powers_and_confidentiality_profile_for/2, powers_and_confidentiality_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [decide_powers_and_confidentiality/2]).

powers_and_confidentiality_subject(Subject) :-
    fixture(Subject, _, _, _, _).

powers_and_confidentiality_profile_for(Subject, Profile) :-
    fixture(Subject, _, _, _, Specification),
    build_profile(Specification, Profile).

powers_and_confidentiality_assess(Subject, Verdict) :-
    fixture(Subject, Query, Arguments, AssessmentDate, Specification),
    build_profile(Specification, Profile),
    decide_powers_and_confidentiality(query(Query, Profile, Arguments, AssessmentDate), Verdict).

base_profile(ai_office_base, [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, true), attribute(part_of_a_designated_very_large_online_platform_or_search_engine, attested(false, attestation(host, attested_at, attested_reason, none))), attribute(high_risk_classification, not_high_risk), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(provider_category, other_provider), attribute(in_direct_connection_with_the_provision_of_financial_services, false)]).
base_profile(market_base, [attribute(union_institution_status, not_a_union_institution_body_office_or_agency), attribute(high_risk_classification, not_high_risk), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, false), attribute(in_direct_connection_with_the_provision_of_financial_services, false), attribute(member_state_designated_another_authority_under_article_74_3, attested(false, attestation(host, attested_at, attested_reason, none))), attribute(member_state_identified_another_authority_under_article_74_7, attested(false, attestation(host, attested_at, attested_reason, none)))]).
base_profile(material_access_base, [attribute(high_risk_classification, high_risk_under_annex_iii), attribute(access_necessary_to_fulfil_the_tasks, true), attribute(reasoned_request_for_source_code_made, true), attribute(source_code_access_necessary_to_assess_conformity, true), attribute(verification_on_data_and_documentation_exhausted_or_insufficient, true)]).
base_profile(fundamental_rights_base, [attribute(high_risk_classification, high_risk_under_annex_iii), attribute(body_supervises_or_enforces_union_law_protecting_fundamental_rights, true), attribute(information_created_or_maintained_under_this_regulation, true), attribute(access_necessary_for_the_mandate_within_the_jurisdiction, true), attribute(reasoned_request_for_testing_made, true), attribute(documentation_insufficient_to_ascertain_an_infringement, true)]).
base_profile(real_world_testing_base, [attribute(informed_of_a_serious_incident, true), attribute(grounds_that_the_testing_conditions_are_not_met, false)]).
base_profile(testing_decision_base, [attribute(decision_indicates_the_grounds, true), attribute(decision_indicates_how_to_challenge_it, true)]).
base_profile(confidentiality_base, [attribute(involved_in_the_application_of_this_regulation, true), attribute(obtained_in_carrying_out_its_tasks_and_activities, true)]).
base_profile(disclosure_base, [attribute(high_risk_classification, high_risk_under_annex_iii), attribute(annex_iii_area, annex_iii_point_6), attribute(exchanged_on_a_confidential_basis_between_competent_authorities, true), attribute(used_by_law_enforcement_border_control_immigration_or_asylum_authorities, true), attribute(disclosure_would_jeopardise_public_and_national_security_interests, true)]).

build_profile(overrides(Base, Overrides), Profile) :-
    base_profile(Base, BaseProfile),
    with_overrides(BaseProfile, Overrides, Profile).
build_profile(overrides_without(Base, Overrides, LeftOutKey), Profile) :-
    base_profile(Base, BaseProfile),
    with_overrides(BaseProfile, Overrides, OverriddenProfile),
    without_key(OverriddenProfile, LeftOutKey, Profile).
build_profile(given(Profile), Profile).

with_overrides([], _, []).
with_overrides([attribute(Key, Value)|Attributes], Overrides, [attribute(Key, Chosen)|Kept]) :-
    override_value(Overrides, Key, Value, Chosen),
    with_overrides(Attributes, Overrides, Kept).

override_value([], _, Value, Value).
override_value([Key - NewValue|_], Key, _, NewValue).
override_value([OtherKey - _|Overrides], Key, Value, Chosen) :-
    dif(OtherKey, Key),
    override_value(Overrides, Key, Value, Chosen).

without_key([], _, []).
without_key([attribute(Key, _)|Attributes], Key, Kept) :-
    without_key(Attributes, Key, Kept).
without_key([attribute(OtherKey, Value)|Attributes], Key, [attribute(OtherKey, Value)|Kept]) :-
    dif(OtherKey, Key),
    without_key(Attributes, Key, Kept).

fixture(ai_office_before_application, ai_office_competence, none, date(2026, 8, 1), overrides(ai_office_base, [])).
fixture(ai_office_point_a_on_application_day, ai_office_competence, none, date(2026, 8, 2), overrides(ai_office_base, [])).
fixture(ai_office_other_deployer, ai_office_competence, none, date(2026, 9, 1), overrides(ai_office_base, [supervised_operator_is_the_provider_or_in_the_providers_undertaking - false])).
fixture(ai_office_annex_i_product_exception, ai_office_competence, none, date(2026, 9, 1), overrides(ai_office_base, [annex_i_product - annex_i_section_b])).
fixture(ai_office_point_two_exception, ai_office_competence, none, date(2026, 9, 1), overrides(ai_office_base, [annex_iii_area - annex_iii_point_2])).
fixture(ai_office_law_enforcement_provider_exception, ai_office_competence, none, date(2026, 9, 1), overrides(ai_office_base, [provider_category - law_enforcement_or_border_management_authority])).
fixture(ai_office_administration_of_justice_exception, ai_office_competence, none, date(2026, 9, 1), overrides(ai_office_base, [annex_iii_area - annex_iii_point_8_administration_of_justice])).
fixture(ai_office_financial_exception_on_classification_day, ai_office_competence, none, date(2027, 12, 2), overrides(ai_office_base, [provider_category - regulated_financial_institution, high_risk_classification - high_risk_under_annex_iii, annex_iii_area - annex_iii_point_5, in_direct_connection_with_the_provision_of_financial_services - true])).
fixture(ai_office_financial_exception_day_before_classification, ai_office_competence, none, date(2027, 12, 1), overrides(ai_office_base, [provider_category - regulated_financial_institution, high_risk_classification - high_risk_under_annex_iii, annex_iii_area - annex_iii_point_5, in_direct_connection_with_the_provision_of_financial_services - true])).
fixture(ai_office_platform_point_b, ai_office_competence, none, date(2026, 9, 1), overrides(ai_office_base, [based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking - false, part_of_a_designated_very_large_online_platform_or_search_engine - attested(true, attestation(host, attested_at, attested_reason, none))])).
fixture(ai_office_no_point_met, ai_office_competence, none, date(2026, 9, 1), overrides(ai_office_base, [based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking - false])).
fixture(ai_office_both_points_label_a, ai_office_competence, none, date(2026, 9, 1), overrides(ai_office_base, [part_of_a_designated_very_large_online_platform_or_search_engine - attested(true, attestation(host, attested_at, attested_reason, none))])).
fixture(market_before_application, market_surveillance_authority, none, date(2026, 8, 1), overrides(market_base, [])).
fixture(market_default_national_authority, market_surveillance_authority, none, date(2026, 8, 2), overrides(market_base, [])).
fixture(market_court_of_justice, market_surveillance_authority, none, date(2026, 9, 1), overrides(market_base, [union_institution_status - court_of_justice_acting_in_its_judicial_capacity])).
fixture(market_union_body, market_surveillance_authority, none, date(2026, 9, 1), overrides(market_base, [union_institution_status - union_institution_body_office_or_agency])).
fixture(market_data_protection_on_classification_day, market_surveillance_authority, none, date(2027, 12, 2), overrides(market_base, [high_risk_classification - high_risk_under_annex_iii, annex_iii_area - annex_iii_point_6])).
fixture(market_data_protection_day_before_classification, market_surveillance_authority, none, date(2027, 12, 1), overrides(market_base, [high_risk_classification - high_risk_under_annex_iii, annex_iii_area - annex_iii_point_6])).
fixture(market_point_one_other_use, market_surveillance_authority, none, date(2027, 12, 2), overrides(market_base, [high_risk_classification - high_risk_under_annex_iii, annex_iii_area - annex_iii_point_1_other_use])).
fixture(market_financial_identified, market_surveillance_authority, none, date(2027, 12, 2), overrides(market_base, [high_risk_classification - high_risk_under_annex_iii, annex_iii_area - annex_iii_point_5, placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution - true, in_direct_connection_with_the_provision_of_financial_services - true, member_state_identified_another_authority_under_article_74_7 - attested(true, attestation(host, attested_at, attested_reason, none))])).
fixture(market_financial_supervisor, market_surveillance_authority, none, date(2027, 12, 2), overrides(market_base, [high_risk_classification - high_risk_under_annex_iii, annex_iii_area - annex_iii_point_5, placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution - true, in_direct_connection_with_the_provision_of_financial_services - true])).
fixture(market_financial_not_in_direct_connection, market_surveillance_authority, none, date(2027, 12, 2), overrides(market_base, [high_risk_classification - high_risk_under_annex_iii, annex_iii_area - annex_iii_point_5, placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution - true])).
fixture(market_section_a_designated, market_surveillance_authority, none, date(2028, 8, 2), overrides(market_base, [high_risk_classification - high_risk_under_annex_i_only, annex_i_product - annex_i_section_a, member_state_designated_another_authority_under_article_74_3 - attested(true, attestation(host, attested_at, attested_reason, none))])).
fixture(market_section_a_day_before_classification, market_surveillance_authority, none, date(2028, 8, 1), overrides(market_base, [high_risk_classification - high_risk_under_annex_i_only, annex_i_product - annex_i_section_a, member_state_designated_another_authority_under_article_74_3 - attested(true, attestation(host, attested_at, attested_reason, none))])).
fixture(market_sectoral_authority, market_surveillance_authority, none, date(2028, 8, 2), overrides(market_base, [high_risk_classification - high_risk_under_annex_i_only, annex_i_product - annex_i_section_a])).
fixture(market_designation_absent, market_surveillance_authority, none, date(2028, 9, 1), overrides_without(market_base, [high_risk_classification - high_risk_under_annex_i_only, annex_i_product - annex_i_section_a], member_state_designated_another_authority_under_article_74_3)).
fixture(material_documentation_on_classification_day, provider_material_access, item(documentation_and_data_sets), date(2027, 12, 2), overrides(material_access_base, [])).
fixture(material_documentation_day_before_classification, provider_material_access, item(documentation_and_data_sets), date(2027, 12, 1), overrides(material_access_base, [])).
fixture(material_documentation_not_necessary, provider_material_access, item(documentation_and_data_sets), date(2027, 12, 2), overrides(material_access_base, [access_necessary_to_fulfil_the_tasks - false])).
fixture(material_source_code_granted, provider_material_access, item(source_code), date(2027, 12, 2), overrides(material_access_base, [])).
fixture(material_source_code_not_exhausted, provider_material_access, item(source_code), date(2027, 12, 2), overrides(material_access_base, [verification_on_data_and_documentation_exhausted_or_insufficient - false])).
fixture(material_not_high_risk_on_application_day, provider_material_access, item(documentation_and_data_sets), date(2026, 8, 2), overrides(material_access_base, [high_risk_classification - not_high_risk])).
fixture(material_not_high_risk_day_before_application, provider_material_access, item(documentation_and_data_sets), date(2026, 8, 1), overrides(material_access_base, [high_risk_classification - not_high_risk])).
fixture(material_annex_i_day_before_classification, provider_material_access, item(documentation_and_data_sets), date(2028, 8, 1), overrides(material_access_base, [high_risk_classification - high_risk_under_annex_i_only])).
fixture(material_annex_i_on_classification_day, provider_material_access, item(documentation_and_data_sets), date(2028, 8, 2), overrides(material_access_base, [high_risk_classification - high_risk_under_annex_i_only])).
fixture(rights_information_on_application_day, fundamental_rights_body_access, request(information_or_documentation), date(2026, 8, 2), overrides(fundamental_rights_base, [])).
fixture(rights_information_day_before_application, fundamental_rights_body_access, request(information_or_documentation), date(2026, 8, 1), overrides(fundamental_rights_base, [])).
fixture(rights_not_a_body, fundamental_rights_body_access, request(information_or_documentation), date(2026, 9, 1), overrides(fundamental_rights_base, [body_supervises_or_enforces_union_law_protecting_fundamental_rights - false])).
fixture(rights_information_not_necessary, fundamental_rights_body_access, request(information_or_documentation), date(2026, 9, 1), overrides(fundamental_rights_base, [access_necessary_for_the_mandate_within_the_jurisdiction - false])).
fixture(rights_testing_on_classification_day, fundamental_rights_body_access, request(testing_of_the_high_risk_ai_system), date(2027, 12, 2), overrides(fundamental_rights_base, [])).
fixture(rights_testing_day_before_classification, fundamental_rights_body_access, request(testing_of_the_high_risk_ai_system), date(2027, 12, 1), overrides(fundamental_rights_base, [])).
fixture(rights_testing_documentation_sufficient, fundamental_rights_body_access, request(testing_of_the_high_risk_ai_system), date(2027, 12, 2), overrides(fundamental_rights_base, [documentation_insufficient_to_ascertain_an_infringement - false])).
fixture(rights_testing_not_high_risk, fundamental_rights_body_access, request(testing_of_the_high_risk_ai_system), date(2026, 9, 1), overrides(fundamental_rights_base, [high_risk_classification - not_high_risk])).
fixture(rights_testing_annex_i_day_before_classification, fundamental_rights_body_access, request(testing_of_the_high_risk_ai_system), date(2028, 8, 1), overrides(fundamental_rights_base, [high_risk_classification - high_risk_under_annex_i_only])).
fixture(testing_measure_serious_incident, real_world_testing_measure, none, date(2026, 8, 2), overrides(real_world_testing_base, [])).
fixture(testing_measure_day_before_application, real_world_testing_measure, none, date(2026, 8, 1), overrides(real_world_testing_base, [])).
fixture(testing_measure_no_ground, real_world_testing_measure, none, date(2026, 8, 2), overrides(real_world_testing_base, [informed_of_a_serious_incident - false])).
fixture(testing_measure_grounds_unsure, real_world_testing_measure, none, date(2026, 8, 2), overrides(real_world_testing_base, [informed_of_a_serious_incident - false, grounds_that_the_testing_conditions_are_not_met - unsure])).
fixture(decision_meets_article_76_4, testing_decision_statement, none, date(2026, 8, 2), overrides(testing_decision_base, [])).
fixture(decision_day_before_application, testing_decision_statement, none, date(2026, 8, 1), overrides(testing_decision_base, [])).
fixture(decision_grounds_only, testing_decision_statement, none, date(2026, 8, 2), overrides(testing_decision_base, [decision_indicates_how_to_challenge_it - false])).
fixture(decision_challenge_only, testing_decision_statement, none, date(2026, 8, 2), overrides(testing_decision_base, [decision_indicates_the_grounds - false])).
fixture(decision_neither, testing_decision_statement, none, date(2026, 8, 2), overrides(testing_decision_base, [decision_indicates_the_grounds - false, decision_indicates_how_to_challenge_it - false])).
fixture(confidentiality_bound_on_application_day, confidentiality_duty, none, date(2025, 8, 2), overrides(confidentiality_base, [])).
fixture(confidentiality_day_before_application, confidentiality_duty, none, date(2025, 8, 1), overrides(confidentiality_base, [])).
fixture(confidentiality_not_obtained_in_tasks, confidentiality_duty, none, date(2025, 8, 2), overrides(confidentiality_base, [obtained_in_carrying_out_its_tasks_and_activities - false])).
fixture(confidentiality_missing_obtained, confidentiality_duty, none, date(2025, 8, 2), overrides_without(confidentiality_base, [], obtained_in_carrying_out_its_tasks_and_activities)).
fixture(disclosure_consultation_on_classification_day, confidential_disclosure_consultation, none, date(2027, 12, 2), overrides(disclosure_base, [])).
fixture(disclosure_day_before_classification, confidential_disclosure_consultation, none, date(2027, 12, 1), overrides(disclosure_base, [])).
fixture(disclosure_no_jeopardy, confidential_disclosure_consultation, none, date(2027, 12, 2), overrides(disclosure_base, [disclosure_would_jeopardise_public_and_national_security_interests - false])).
fixture(disclosure_not_exchanged, confidential_disclosure_consultation, none, date(2027, 12, 2), overrides(disclosure_base, [exchanged_on_a_confidential_basis_between_competent_authorities - false])).
fixture(disclosure_point_eight_not_listed, confidential_disclosure_consultation, none, date(2027, 12, 2), overrides(disclosure_base, [annex_iii_area - annex_iii_point_8_other_part])).
fixture(disclosure_jeopardy_unsure, confidential_disclosure_consultation, none, date(2027, 12, 2), overrides(disclosure_base, [disclosure_would_jeopardise_public_and_national_security_interests - unsure])).
fixture(disclosure_before_article_78, confidential_disclosure_consultation, none, date(2025, 8, 1), overrides(disclosure_base, [])).
fixture(input_problems_not_an_attribute_list, confidentiality_duty, none, date(2026, 1, 1), given(not_a_profile)).
fixture(input_problems_unknown_key, confidentiality_duty, none, date(2026, 1, 1), given([attribute(no_such_key, some_value)])).
fixture(input_problems_impossible_date, confidentiality_duty, none, date(2026, 2, 30), overrides(confidentiality_base, [])).
