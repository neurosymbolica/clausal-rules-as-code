% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [powers_and_confidentiality_status_values/1]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_assess/2]).

result_of(Subject, Result) :-
    powers_and_confidentiality_assess(Subject, powers_and_confidentiality_verdict(Result, _)).

table_atom(Result) :-
    powers_and_confidentiality_status_values(StatusValues),
    member(Result, StatusValues).

test(the_near_miss_atoms_are_table_atoms) :-
    table_atom(not_applicable_on_date),
    table_atom(ai_office_not_exclusively_competent),
    table_atom(national_market_surveillance_authority),
    table_atom(no_access_right_under_article_74_12),
    table_atom(no_testing_duty_under_article_77_3),
    table_atom(no_measure_under_article_76_3),
    table_atom(not_bound_by_article_78_1),
    table_atom(no_prior_consultation_required_under_article_78_3).
test(point_a_applies_from_the_day_of_application) :-
    result_of(ai_office_point_a_on_application_day, ai_office_exclusively_competent_under_article_75_1_a),
    result_of(ai_office_before_application, not_applicable_on_date).
test(another_deployer_is_outside_the_competence) :-
    result_of(ai_office_other_deployer, ai_office_not_competent_for_this_deployer).
test(an_annex_i_product_is_excepted_from_point_a) :-
    result_of(ai_office_annex_i_product_exception, ai_office_not_exclusively_competent).
test(point_two_law_enforcement_and_justice_are_excepted) :-
    result_of(ai_office_point_two_exception, ai_office_not_exclusively_competent),
    result_of(ai_office_law_enforcement_provider_exception, ai_office_not_exclusively_competent),
    result_of(ai_office_administration_of_justice_exception, ai_office_not_exclusively_competent).
test(the_financial_exception_reads_the_classification_date) :-
    result_of(ai_office_financial_exception_on_classification_day, ai_office_not_exclusively_competent),
    result_of(ai_office_financial_exception_day_before_classification, ai_office_exclusively_competent_under_article_75_1_a).
test(a_designated_platform_is_point_b) :-
    result_of(ai_office_platform_point_b, ai_office_exclusively_competent_under_article_75_1_b),
    result_of(ai_office_no_point_met, ai_office_not_exclusively_competent).
test(both_points_are_labelled_point_a) :-
    result_of(ai_office_both_points_label_a, ai_office_exclusively_competent_under_article_75_1_a).
test(the_court_of_justice_has_no_market_surveillance_authority) :-
    result_of(market_court_of_justice, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity),
    result_of(market_default_national_authority, national_market_surveillance_authority).
test(a_union_body_goes_to_the_supervisor) :-
    result_of(market_union_body, european_data_protection_supervisor).
test(point_six_goes_to_data_protection_from_the_classification_day) :-
    result_of(market_data_protection_on_classification_day, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680),
    result_of(market_data_protection_day_before_classification, national_market_surveillance_authority).
test(point_one_in_another_use_goes_to_the_national_authority) :-
    result_of(market_point_one_other_use, national_market_surveillance_authority).
test(an_identified_authority_takes_the_financial_system) :-
    result_of(market_financial_identified, authority_identified_by_the_member_state_under_article_74_7),
    result_of(market_financial_supervisor, national_financial_supervisory_authority).
test(the_financial_supervisor_needs_the_direct_connection) :-
    result_of(market_financial_not_in_direct_connection, national_market_surveillance_authority).
test(a_designated_authority_takes_the_section_a_system) :-
    result_of(market_section_a_designated, authority_designated_by_the_member_state_under_article_74_3),
    result_of(market_section_a_day_before_classification, national_market_surveillance_authority).
test(a_section_a_system_goes_to_the_sectoral_authority) :-
    result_of(market_sectoral_authority, sectoral_market_surveillance_authority_under_annex_i_section_a).
test(the_market_query_applies_from_the_day_of_application) :-
    result_of(market_before_application, not_applicable_on_date).
test(necessary_access_to_documentation_is_granted) :-
    result_of(material_documentation_on_classification_day, full_access_to_be_granted_by_the_provider),
    result_of(material_documentation_not_necessary, no_access_right_under_article_74_12).
test(source_code_access_needs_the_verifications_exhausted) :-
    result_of(material_source_code_granted, source_code_access_to_be_granted),
    result_of(material_source_code_not_exhausted, no_source_code_access_under_article_74_13).
test(a_system_not_high_risk_is_answered_from_the_day_of_application) :-
    result_of(material_not_high_risk_on_application_day, not_a_high_risk_ai_system),
    result_of(material_not_high_risk_day_before_application, not_applicable_on_date).
test(annex_iii_access_applies_from_the_classification_day) :-
    result_of(material_documentation_day_before_classification, not_applicable_on_date).
test(annex_i_access_applies_from_its_classification_day) :-
    result_of(material_annex_i_on_classification_day, full_access_to_be_granted_by_the_provider),
    result_of(material_annex_i_day_before_classification, not_applicable_on_date).
test(necessary_information_is_granted_from_the_day_of_application) :-
    result_of(rights_information_on_application_day, access_to_be_granted_by_the_market_surveillance_authority),
    result_of(rights_information_day_before_application, not_applicable_on_date),
    result_of(rights_information_not_necessary, no_access_right_under_article_77_1).
test(a_body_outside_article_77_has_no_access) :-
    result_of(rights_not_a_body, not_a_body_under_article_77_1).
test(insufficient_documentation_calls_for_testing) :-
    result_of(rights_testing_on_classification_day, testing_to_be_organised_by_the_market_surveillance_authority),
    result_of(rights_testing_documentation_sufficient, no_testing_duty_under_article_77_3).
test(testing_applies_from_the_classification_day) :-
    result_of(rights_testing_day_before_classification, not_applicable_on_date),
    result_of(rights_testing_annex_i_day_before_classification, not_applicable_on_date).
test(testing_of_a_system_not_high_risk_is_refused) :-
    result_of(rights_testing_not_high_risk, not_a_high_risk_ai_system).
test(a_serious_incident_allows_a_measure) :-
    result_of(testing_measure_serious_incident, may_suspend_terminate_or_require_modification),
    result_of(testing_measure_no_ground, no_measure_under_article_76_3),
    result_of(testing_measure_day_before_application, not_applicable_on_date).
test(a_decision_stating_both_meets_the_rule) :-
    result_of(decision_meets_article_76_4, meets_article_76_4),
    result_of(decision_grounds_only, does_not_indicate_how_to_challenge_it),
    result_of(decision_challenge_only, does_not_indicate_the_grounds),
    result_of(decision_neither, indicates_neither_the_grounds_nor_how_to_challenge_it),
    result_of(decision_day_before_application, not_applicable_on_date).
test(an_involved_person_is_bound_from_the_day_of_application) :-
    result_of(confidentiality_bound_on_application_day, bound_to_respect_confidentiality_under_article_78_1),
    result_of(confidentiality_day_before_application, not_applicable_on_date),
    result_of(confidentiality_not_obtained_in_tasks, not_bound_by_article_78_1).
test(jeopardy_calls_for_prior_consultation) :-
    result_of(disclosure_consultation_on_classification_day, prior_consultation_of_the_originating_authority_and_the_deployer_required),
    result_of(disclosure_no_jeopardy, no_prior_consultation_required_under_article_78_3),
    result_of(disclosure_not_exchanged, no_prior_consultation_required_under_article_78_3),
    result_of(disclosure_point_eight_not_listed, no_prior_consultation_required_under_article_78_3),
    result_of(disclosure_day_before_classification, not_applicable_on_date),
    result_of(disclosure_before_article_78, not_applicable_on_date).

test(point_a_does_not_apply_the_day_before, fail) :-
    result_of(ai_office_before_application, ai_office_exclusively_competent_under_article_75_1_a).
test(the_provider_is_not_another_deployer, fail) :-
    result_of(ai_office_point_a_on_application_day, ai_office_not_competent_for_this_deployer).
test(a_system_without_an_exception_is_not_excepted, fail) :-
    result_of(ai_office_point_a_on_application_day, ai_office_not_exclusively_competent).
test(the_financial_exception_does_not_apply_the_day_before, fail) :-
    result_of(ai_office_financial_exception_day_before_classification, ai_office_not_exclusively_competent).
test(without_a_platform_designation_there_is_no_point_b, fail) :-
    result_of(ai_office_no_point_met, ai_office_exclusively_competent_under_article_75_1_b).
test(both_points_are_not_labelled_point_b, fail) :-
    result_of(ai_office_both_points_label_a, ai_office_exclusively_competent_under_article_75_1_b).
test(a_national_operator_is_not_the_court_of_justice, fail) :-
    result_of(market_default_national_authority, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity).
test(a_national_operator_does_not_go_to_the_supervisor, fail) :-
    result_of(market_default_national_authority, european_data_protection_supervisor).
test(point_six_does_not_go_to_data_protection_the_day_before, fail) :-
    result_of(market_data_protection_day_before_classification, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680).
test(point_one_in_another_use_is_not_data_protection, fail) :-
    result_of(market_point_one_other_use, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680).
test(without_identification_there_is_no_identified_authority, fail) :-
    result_of(market_financial_supervisor, authority_identified_by_the_member_state_under_article_74_7).
test(without_the_direct_connection_there_is_no_financial_supervisor, fail) :-
    result_of(market_financial_not_in_direct_connection, national_financial_supervisory_authority).
test(the_section_a_designation_does_not_apply_the_day_before, fail) :-
    result_of(market_section_a_day_before_classification, authority_designated_by_the_member_state_under_article_74_3).
test(a_system_without_a_product_does_not_go_to_the_sectoral_authority, fail) :-
    result_of(market_default_national_authority, sectoral_market_surveillance_authority_under_annex_i_section_a).
test(the_market_query_is_not_national_the_day_before, fail) :-
    result_of(market_before_application, national_market_surveillance_authority).
test(unnecessary_access_to_documentation_is_not_granted, fail) :-
    result_of(material_documentation_not_necessary, full_access_to_be_granted_by_the_provider).
test(source_code_access_is_not_granted_before_exhaustion, fail) :-
    result_of(material_source_code_not_exhausted, source_code_access_to_be_granted).
test(a_system_not_high_risk_is_not_answered_the_day_before, fail) :-
    result_of(material_not_high_risk_day_before_application, not_a_high_risk_ai_system).
test(annex_iii_access_is_not_granted_the_day_before, fail) :-
    result_of(material_documentation_day_before_classification, full_access_to_be_granted_by_the_provider).
test(annex_i_access_is_not_granted_the_day_before, fail) :-
    result_of(material_annex_i_day_before_classification, full_access_to_be_granted_by_the_provider).
test(unnecessary_information_is_not_granted, fail) :-
    result_of(rights_information_not_necessary, access_to_be_granted_by_the_market_surveillance_authority).
test(a_body_under_article_77_is_a_body, fail) :-
    result_of(rights_information_on_application_day, not_a_body_under_article_77_1).
test(sufficient_documentation_calls_for_no_testing, fail) :-
    result_of(rights_testing_documentation_sufficient, testing_to_be_organised_by_the_market_surveillance_authority).
test(testing_is_not_organised_the_day_before, fail) :-
    result_of(rights_testing_day_before_classification, testing_to_be_organised_by_the_market_surveillance_authority).
test(testing_of_a_system_not_high_risk_is_not_organised, fail) :-
    result_of(rights_testing_not_high_risk, testing_to_be_organised_by_the_market_surveillance_authority).
test(no_ground_allows_no_measure, fail) :-
    result_of(testing_measure_no_ground, may_suspend_terminate_or_require_modification).
test(no_measure_the_day_before_application, fail) :-
    result_of(testing_measure_day_before_application, may_suspend_terminate_or_require_modification).
test(a_decision_with_grounds_only_does_not_meet_the_rule, fail) :-
    result_of(decision_grounds_only, meets_article_76_4).
test(a_decision_with_the_challenge_only_does_not_lack_the_challenge, fail) :-
    result_of(decision_challenge_only, does_not_indicate_how_to_challenge_it).
test(information_not_obtained_in_tasks_binds_no_one, fail) :-
    result_of(confidentiality_not_obtained_in_tasks, bound_to_respect_confidentiality_under_article_78_1).
test(no_one_is_bound_the_day_before, fail) :-
    result_of(confidentiality_day_before_application, bound_to_respect_confidentiality_under_article_78_1).
test(a_missing_fact_binds_no_one, fail) :-
    result_of(confidentiality_missing_obtained, bound_to_respect_confidentiality_under_article_78_1).
test(no_jeopardy_calls_for_no_consultation, fail) :-
    result_of(disclosure_no_jeopardy, prior_consultation_of_the_originating_authority_and_the_deployer_required).
test(information_not_exchanged_calls_for_no_consultation, fail) :-
    result_of(disclosure_not_exchanged, prior_consultation_of_the_originating_authority_and_the_deployer_required).
test(a_point_eight_system_calls_for_no_consultation, fail) :-
    result_of(disclosure_point_eight_not_listed, prior_consultation_of_the_originating_authority_and_the_deployer_required).
test(no_consultation_the_day_before_the_classification, fail) :-
    result_of(disclosure_day_before_classification, prior_consultation_of_the_originating_authority_and_the_deployer_required).

cp_test_names([the_near_miss_atoms_are_table_atoms, point_a_applies_from_the_day_of_application, another_deployer_is_outside_the_competence, an_annex_i_product_is_excepted_from_point_a, point_two_law_enforcement_and_justice_are_excepted, the_financial_exception_reads_the_classification_date, a_designated_platform_is_point_b, both_points_are_labelled_point_a, the_court_of_justice_has_no_market_surveillance_authority, a_union_body_goes_to_the_supervisor, point_six_goes_to_data_protection_from_the_classification_day, point_one_in_another_use_goes_to_the_national_authority, an_identified_authority_takes_the_financial_system, the_financial_supervisor_needs_the_direct_connection, a_designated_authority_takes_the_section_a_system, a_section_a_system_goes_to_the_sectoral_authority, the_market_query_applies_from_the_day_of_application, necessary_access_to_documentation_is_granted, source_code_access_needs_the_verifications_exhausted, a_system_not_high_risk_is_answered_from_the_day_of_application, annex_iii_access_applies_from_the_classification_day, annex_i_access_applies_from_its_classification_day, necessary_information_is_granted_from_the_day_of_application, a_body_outside_article_77_has_no_access, insufficient_documentation_calls_for_testing, testing_applies_from_the_classification_day, testing_of_a_system_not_high_risk_is_refused, a_serious_incident_allows_a_measure, a_decision_stating_both_meets_the_rule, an_involved_person_is_bound_from_the_day_of_application, jeopardy_calls_for_prior_consultation]).
cp_test_fail_names([point_a_does_not_apply_the_day_before, the_provider_is_not_another_deployer, a_system_without_an_exception_is_not_excepted, the_financial_exception_does_not_apply_the_day_before, without_a_platform_designation_there_is_no_point_b, both_points_are_not_labelled_point_b, a_national_operator_is_not_the_court_of_justice, a_national_operator_does_not_go_to_the_supervisor, point_six_does_not_go_to_data_protection_the_day_before, point_one_in_another_use_is_not_data_protection, without_identification_there_is_no_identified_authority, without_the_direct_connection_there_is_no_financial_supervisor, the_section_a_designation_does_not_apply_the_day_before, a_system_without_a_product_does_not_go_to_the_sectoral_authority, the_market_query_is_not_national_the_day_before, unnecessary_access_to_documentation_is_not_granted, source_code_access_is_not_granted_before_exhaustion, a_system_not_high_risk_is_not_answered_the_day_before, annex_iii_access_is_not_granted_the_day_before, annex_i_access_is_not_granted_the_day_before, unnecessary_information_is_not_granted, a_body_under_article_77_is_a_body, sufficient_documentation_calls_for_no_testing, testing_is_not_organised_the_day_before, testing_of_a_system_not_high_risk_is_not_organised, no_ground_allows_no_measure, no_measure_the_day_before_application, a_decision_with_grounds_only_does_not_meet_the_rule, a_decision_with_the_challenge_only_does_not_lack_the_challenge, information_not_obtained_in_tasks_binds_no_one, no_one_is_bound_the_day_before, a_missing_fact_binds_no_one, no_jeopardy_calls_for_no_consultation, information_not_exchanged_calls_for_no_consultation, a_point_eight_system_calls_for_no_consultation, no_consultation_the_day_before_the_classification]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
