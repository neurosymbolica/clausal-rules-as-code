% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [powers_and_confidentiality_status/2, powers_and_confidentiality_status_values/1]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_profile_for/2, powers_and_confidentiality_assess/2]).

result_of(Subject, Result) :-
    powers_and_confidentiality_assess(Subject, powers_and_confidentiality_verdict(_Status, Result, _Basis, _Citations)).

test(the_status_table_has_a_near_miss_atom) :-
    powers_and_confidentiality_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_baseline_request_yields_required) :-
    powers_and_confidentiality_profile_for(todo_baseline_subject, Request),
    findall(Status, powers_and_confidentiality_status(Request, Status), Statuses),
    Statuses == [required].
test(point_a_route) :-
    result_of(gpai_same_provider_on_the_general_date, ai_office_exclusively_competent_under_article_75_1_a).
test(point_a_near_miss_the_day_before) :-
    result_of(gpai_same_provider_the_day_before, not_applicable_on_date).
test(exception_i_near_miss_annex_i_product) :-
    result_of(gpai_related_to_an_annex_i_product, ai_office_not_exclusively_competent).
test(deployer_route) :-
    result_of(deployer_outside_the_providers_undertaking, ai_office_not_competent_for_this_deployer).
test(point_b_route) :-
    result_of(designated_platform_only, ai_office_exclusively_competent_under_article_75_1_b).
test(point_b_near_miss_undesignated) :-
    result_of(undesignated_platform_control, ai_office_not_exclusively_competent).
test(exception_iii_route_on_the_annex_iii_date) :-
    result_of(financial_institution_on_the_annex_iii_date, ai_office_not_exclusively_competent).
test(exception_iii_near_miss_the_day_before) :-
    result_of(financial_institution_the_day_before_the_annex_iii_date, ai_office_exclusively_competent_under_article_75_1_a).
test(court_of_justice_route) :-
    result_of(court_of_justice_in_its_judicial_capacity, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity).
test(union_agency_route) :-
    result_of(union_agency_and_the_european_data_protection_supervisor, european_data_protection_supervisor).
test(union_agency_near_miss_ordinary_system) :-
    result_of(ordinary_system_national_authority, national_market_surveillance_authority).
test(article_74_8_route) :-
    result_of(annex_iii_point_6_on_the_annex_iii_date, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680).
test(article_74_8_near_miss_the_day_before) :-
    result_of(annex_iii_point_6_the_day_before, national_market_surveillance_authority).
test(article_74_7_route) :-
    result_of(financial_institution_with_article_74_7_identification, authority_identified_by_the_member_state_under_article_74_7).
test(article_74_6_route_without_identification) :-
    result_of(financial_institution_without_identification, national_financial_supervisory_authority).
test(article_74_3_designation_route) :-
    result_of(annex_i_section_a_with_article_74_3_designation, authority_designated_by_the_member_state_under_article_74_3).
test(article_74_3_sectoral_route) :-
    result_of(annex_i_section_a_without_designation, sectoral_market_surveillance_authority_under_annex_i_section_a).
test(article_74_3_near_miss_the_day_before) :-
    result_of(annex_i_section_a_the_day_before_the_annex_i_date, national_market_surveillance_authority).
test(documentation_route) :-
    result_of(documentation_access_necessary, full_access_to_be_granted_by_the_provider).
test(documentation_near_miss_not_necessary) :-
    result_of(documentation_access_not_necessary, no_access_right_under_article_74_12).
test(source_code_route) :-
    result_of(source_code_all_conditions, source_code_access_to_be_granted).
test(source_code_near_miss_without_a_reasoned_request) :-
    result_of(source_code_without_a_reasoned_request, no_source_code_access_under_article_74_13).
test(material_access_not_high_risk_route) :-
    result_of(material_access_for_a_system_that_is_not_high_risk, not_a_high_risk_ai_system).
test(material_access_annex_iii_date_route) :-
    result_of(material_access_the_day_before_the_annex_iii_date, not_applicable_on_date).
test(material_access_annex_i_on_the_date) :-
    result_of(material_access_on_the_annex_i_date, full_access_to_be_granted_by_the_provider).
test(material_access_annex_i_the_day_before) :-
    result_of(material_access_the_day_before_the_annex_i_date, not_applicable_on_date).
test(information_route) :-
    result_of(information_access_necessary_for_the_mandate, access_to_be_granted_by_the_market_surveillance_authority).
test(information_near_miss_not_necessary) :-
    result_of(information_access_not_necessary_for_the_mandate, no_access_right_under_article_77_1).
test(body_outside_article_77_route) :-
    result_of(requesting_body_outside_article_77, not_a_body_under_article_77_1).
test(testing_route) :-
    result_of(testing_request_with_insufficient_documentation, testing_to_be_organised_by_the_market_surveillance_authority).
test(testing_near_miss_without_a_reasoned_request) :-
    result_of(testing_request_without_a_reasoned_request, no_testing_duty_under_article_77_3).
test(testing_not_high_risk_route) :-
    result_of(testing_request_for_a_system_that_is_not_high_risk, not_a_high_risk_ai_system).
test(testing_measure_route) :-
    result_of(serious_incident_in_real_world_testing, may_suspend_terminate_or_require_modification).
test(testing_measure_near_miss_no_incident) :-
    result_of(no_incident_and_no_grounds, no_measure_under_article_76_3).
test(testing_measure_unsure_grounds_referred) :-
    result_of(unsure_grounds_in_real_world_testing, needs_legal_review(open_textured(grounds_that_the_testing_conditions_are_not_met, cite(eu_reg_2024_1689_art_76_3)), _)).
test(decision_statement_route) :-
    result_of(decision_with_grounds_and_challenge, meets_article_76_4).
test(decision_statement_grounds_only) :-
    result_of(decision_with_grounds_only, does_not_indicate_how_to_challenge_it).
test(decision_statement_challenge_only) :-
    result_of(decision_with_challenge_only, does_not_indicate_the_grounds).
test(decision_statement_neither) :-
    result_of(decision_with_neither, indicates_neither_the_grounds_nor_how_to_challenge_it).
test(confidentiality_route) :-
    result_of(confidentiality_on_the_article_78_date, bound_to_respect_confidentiality_under_article_78_1).
test(confidentiality_near_miss_the_day_before) :-
    result_of(confidentiality_the_day_before_the_article_78_date, not_applicable_on_date).
test(confidentiality_near_miss_not_obtained_in_tasks) :-
    result_of(information_not_obtained_in_carrying_out_tasks, not_bound_by_article_78_1).
test(consultation_route) :-
    result_of(consultation_for_annex_iii_point_7_jeopardising_security, prior_consultation_of_the_originating_authority_and_the_deployer_required).
test(consultation_near_miss_without_jeopardy) :-
    result_of(consultation_without_jeopardy, no_prior_consultation_required_under_article_78_3).
test(consultation_near_miss_not_exchanged_in_confidence) :-
    result_of(consultation_for_information_not_exchanged_in_confidence, no_prior_consultation_required_under_article_78_3).
test(consultation_near_miss_the_day_before) :-
    result_of(consultation_the_day_before_the_annex_iii_date, not_applicable_on_date).
test(missing_key_route) :-
    result_of(missing_operator_key_named_first, indeterminate([supervised_operator_is_the_provider_or_in_the_providers_undertaking])).
test(absent_outside_fact_route) :-
    result_of(absent_platform_designation_referred, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_75_1_b), cite(designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065)), _)).
test(unsure_judgement_route) :-
    result_of(unsure_direct_connection_referred, needs_legal_review(open_textured(in_direct_connection_with_the_provision_of_financial_services, cite(eu_reg_2024_1689_art_75_1_a_iii)), _)).
test(input_problems_route) :-
    result_of(duplicate_and_unknown_keys, input_problems([duplicate_key(informed_of_a_serious_incident), unknown_key(colour)])).
test(impossible_date_route) :-
    result_of(impossible_date_2026_02_29, input_problems([wrong_type(assessment_date)])).

test(the_baseline_request_yields_no_other_table_status, fail) :-
    powers_and_confidentiality_profile_for(todo_baseline_subject, Request),
    powers_and_confidentiality_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, required),
    powers_and_confidentiality_status(Request, Other).
test(point_a_not_given_the_day_before, fail) :-
    result_of(gpai_same_provider_the_day_before, ai_office_exclusively_competent_under_article_75_1_a).
test(exception_i_removes_point_a, fail) :-
    result_of(gpai_related_to_an_annex_i_product, ai_office_exclusively_competent_under_article_75_1_a).
test(deployer_outside_the_undertaking_gets_no_point_a, fail) :-
    result_of(deployer_outside_the_providers_undertaking, ai_office_exclusively_competent_under_article_75_1_a).
test(provider_is_not_the_deployer_answer, fail) :-
    result_of(gpai_same_provider_on_the_general_date, ai_office_not_competent_for_this_deployer).
test(point_b_not_given_without_designation, fail) :-
    result_of(undesignated_platform_control, ai_office_exclusively_competent_under_article_75_1_b).
test(exception_iii_removes_point_a_on_the_date, fail) :-
    result_of(financial_institution_on_the_annex_iii_date, ai_office_exclusively_competent_under_article_75_1_a).
test(court_of_justice_is_not_the_supervisor, fail) :-
    result_of(court_of_justice_in_its_judicial_capacity, european_data_protection_supervisor).
test(ordinary_system_is_not_the_supervisor, fail) :-
    result_of(ordinary_system_national_authority, european_data_protection_supervisor).
test(article_74_8_not_given_the_day_before, fail) :-
    result_of(annex_iii_point_6_the_day_before, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680).
test(article_74_7_not_given_without_identification, fail) :-
    result_of(financial_institution_without_identification, authority_identified_by_the_member_state_under_article_74_7).
test(article_74_6_not_given_with_identification, fail) :-
    result_of(financial_institution_with_article_74_7_identification, national_financial_supervisory_authority).
test(article_74_3_designation_not_given_without_it, fail) :-
    result_of(annex_i_section_a_without_designation, authority_designated_by_the_member_state_under_article_74_3).
test(article_74_3_not_given_the_day_before, fail) :-
    result_of(annex_i_section_a_the_day_before_the_annex_i_date, authority_designated_by_the_member_state_under_article_74_3).
test(documentation_not_granted_when_not_necessary, fail) :-
    result_of(documentation_access_not_necessary, full_access_to_be_granted_by_the_provider).
test(source_code_not_granted_without_a_reasoned_request, fail) :-
    result_of(source_code_without_a_reasoned_request, source_code_access_to_be_granted).
test(material_access_not_high_risk_gets_no_source_code, fail) :-
    result_of(material_access_for_a_system_that_is_not_high_risk, source_code_access_to_be_granted).
test(material_access_not_granted_before_the_annex_iii_date, fail) :-
    result_of(material_access_the_day_before_the_annex_iii_date, full_access_to_be_granted_by_the_provider).
test(material_access_not_granted_before_the_annex_i_date, fail) :-
    result_of(material_access_the_day_before_the_annex_i_date, full_access_to_be_granted_by_the_provider).
test(information_not_granted_when_not_necessary, fail) :-
    result_of(information_access_not_necessary_for_the_mandate, access_to_be_granted_by_the_market_surveillance_authority).
test(body_outside_article_77_gets_no_access, fail) :-
    result_of(requesting_body_outside_article_77, access_to_be_granted_by_the_market_surveillance_authority).
test(testing_not_organised_without_a_reasoned_request, fail) :-
    result_of(testing_request_without_a_reasoned_request, testing_to_be_organised_by_the_market_surveillance_authority).
test(testing_not_organised_for_a_system_that_is_not_high_risk, fail) :-
    result_of(testing_request_for_a_system_that_is_not_high_risk, testing_to_be_organised_by_the_market_surveillance_authority).
test(testing_measure_not_given_without_incident_or_grounds, fail) :-
    result_of(no_incident_and_no_grounds, may_suspend_terminate_or_require_modification).
test(testing_measure_unsure_grounds_not_final, fail) :-
    result_of(unsure_grounds_in_real_world_testing, no_measure_under_article_76_3).
test(decision_statement_grounds_only_does_not_meet, fail) :-
    result_of(decision_with_grounds_only, meets_article_76_4).
test(decision_statement_challenge_only_is_not_grounds_only, fail) :-
    result_of(decision_with_challenge_only, does_not_indicate_how_to_challenge_it).
test(confidentiality_not_binding_the_day_before, fail) :-
    result_of(confidentiality_the_day_before_the_article_78_date, bound_to_respect_confidentiality_under_article_78_1).
test(confidentiality_not_binding_outside_tasks, fail) :-
    result_of(information_not_obtained_in_carrying_out_tasks, bound_to_respect_confidentiality_under_article_78_1).
test(consultation_not_required_without_jeopardy, fail) :-
    result_of(consultation_without_jeopardy, prior_consultation_of_the_originating_authority_and_the_deployer_required).
test(consultation_not_required_when_not_exchanged_in_confidence, fail) :-
    result_of(consultation_for_information_not_exchanged_in_confidence, prior_consultation_of_the_originating_authority_and_the_deployer_required).
test(consultation_not_required_the_day_before, fail) :-
    result_of(consultation_the_day_before_the_annex_iii_date, prior_consultation_of_the_originating_authority_and_the_deployer_required).
test(missing_key_route_is_not_a_referral, fail) :-
    result_of(missing_operator_key_named_first, needs_legal_review(_, _)).
test(absent_outside_fact_is_never_a_missing_key, fail) :-
    result_of(absent_platform_designation_referred, indeterminate(_)).
test(unsure_judgement_is_not_settled, fail) :-
    result_of(unsure_direct_connection_referred, ai_office_exclusively_competent_under_article_75_1_a).
test(input_problems_come_before_the_ladder, fail) :-
    result_of(duplicate_and_unknown_keys, may_suspend_terminate_or_require_modification).
test(impossible_date_is_not_judged, fail) :-
    result_of(impossible_date_2026_02_29, not_bound_by_article_78_1).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_request_yields_required, point_a_route, point_a_near_miss_the_day_before, exception_i_near_miss_annex_i_product, deployer_route, point_b_route, point_b_near_miss_undesignated, exception_iii_route_on_the_annex_iii_date, exception_iii_near_miss_the_day_before, court_of_justice_route, union_agency_route, union_agency_near_miss_ordinary_system, article_74_8_route, article_74_8_near_miss_the_day_before, article_74_7_route, article_74_6_route_without_identification, article_74_3_designation_route, article_74_3_sectoral_route, article_74_3_near_miss_the_day_before, documentation_route, documentation_near_miss_not_necessary, source_code_route, source_code_near_miss_without_a_reasoned_request, material_access_not_high_risk_route, material_access_annex_iii_date_route, material_access_annex_i_on_the_date, material_access_annex_i_the_day_before, information_route, information_near_miss_not_necessary, body_outside_article_77_route, testing_route, testing_near_miss_without_a_reasoned_request, testing_not_high_risk_route, testing_measure_route, testing_measure_near_miss_no_incident, testing_measure_unsure_grounds_referred, decision_statement_route, decision_statement_grounds_only, decision_statement_challenge_only, decision_statement_neither, confidentiality_route, confidentiality_near_miss_the_day_before, confidentiality_near_miss_not_obtained_in_tasks, consultation_route, consultation_near_miss_without_jeopardy, consultation_near_miss_not_exchanged_in_confidence, consultation_near_miss_the_day_before, missing_key_route, absent_outside_fact_route, unsure_judgement_route, input_problems_route, impossible_date_route]).
cp_test_fail_names([the_baseline_request_yields_no_other_table_status, point_a_not_given_the_day_before, exception_i_removes_point_a, deployer_outside_the_undertaking_gets_no_point_a, provider_is_not_the_deployer_answer, point_b_not_given_without_designation, exception_iii_removes_point_a_on_the_date, court_of_justice_is_not_the_supervisor, ordinary_system_is_not_the_supervisor, article_74_8_not_given_the_day_before, article_74_7_not_given_without_identification, article_74_6_not_given_with_identification, article_74_3_designation_not_given_without_it, article_74_3_not_given_the_day_before, documentation_not_granted_when_not_necessary, source_code_not_granted_without_a_reasoned_request, material_access_not_high_risk_gets_no_source_code, material_access_not_granted_before_the_annex_iii_date, material_access_not_granted_before_the_annex_i_date, information_not_granted_when_not_necessary, body_outside_article_77_gets_no_access, testing_not_organised_without_a_reasoned_request, testing_not_organised_for_a_system_that_is_not_high_risk, testing_measure_not_given_without_incident_or_grounds, testing_measure_unsure_grounds_not_final, decision_statement_grounds_only_does_not_meet, decision_statement_challenge_only_is_not_grounds_only, confidentiality_not_binding_the_day_before, confidentiality_not_binding_outside_tasks, consultation_not_required_without_jeopardy, consultation_not_required_when_not_exchanged_in_confidence, consultation_not_required_the_day_before, missing_key_route_is_not_a_referral, absent_outside_fact_is_never_a_missing_key, unsure_judgement_is_not_settled, input_problems_come_before_the_ladder, impossible_date_is_not_judged]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
