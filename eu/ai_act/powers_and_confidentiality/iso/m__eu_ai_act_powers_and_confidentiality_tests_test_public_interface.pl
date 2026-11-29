% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [decide_powers_and_confidentiality/2, powers_and_confidentiality_status/2, powers_and_confidentiality_checklist/2, powers_and_confidentiality_decision_resolvable/1, powers_and_confidentiality_status_values/1]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_subject/1, powers_and_confidentiality_profile_for/2, powers_and_confidentiality_assess/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_kernel, [powers_and_confidentiality_input_problems/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [ai_office_competence/5, market_surveillance_authority/5, provider_material_access/5, fundamental_rights_body_access/5, confidential_disclosure_consultation/4]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_queries, [powers_and_confidentiality_what_if/4, powers_and_confidentiality_obligation/2, powers_and_confidentiality_application_date/3, powers_and_confidentiality_provision/2]).

verdict_is(Subject, Result, ExpectedCitations) :-
    powers_and_confidentiality_assess(Subject, powers_and_confidentiality_verdict(Result, Citations)),
    sort(Citations, SortedCitations),
    sort(ExpectedCitations, SortedCitations).

result_is(Subject, Result) :-
    powers_and_confidentiality_assess(Subject, powers_and_confidentiality_verdict(Result, _Citations)).

one_verdict(Subject) :-
    findall(Verdict, powers_and_confidentiality_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, powers_and_confidentiality_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(one_verdict, Subjects).
test(a_final_status_is_a_listed_status_value) :-
    powers_and_confidentiality_assess(market_default_national_authority, powers_and_confidentiality_verdict(Status, _)),
    powers_and_confidentiality_status_values(StatusValues),
    member(Status, StatusValues).
test(ai_office_before_application) :-
    verdict_is(ai_office_before_application, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]).
test(ai_office_point_a_on_application_day) :-
    verdict_is(ai_office_point_a_on_application_day, ai_office_exclusively_competent_under_article_75_1_a, [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a)]).
test(ai_office_other_deployer) :-
    verdict_is(ai_office_other_deployer, ai_office_not_competent_for_this_deployer, [cite(eu_reg_2024_1689_art_75_1)]).
test(ai_office_annex_i_product_exception) :-
    verdict_is(ai_office_annex_i_product_exception, ai_office_not_exclusively_competent, [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a), cite(eu_reg_2024_1689_art_75_1_a_i), cite(eu_reg_2024_1689_art_75_1_a_ii), cite(eu_reg_2024_1689_art_75_1_a_iii), cite(eu_reg_2024_1689_art_75_1_a_iv), cite(eu_reg_2024_1689_art_75_1_b)]).
test(ai_office_point_two_exception) :-
    result_is(ai_office_point_two_exception, ai_office_not_exclusively_competent).
test(ai_office_law_enforcement_provider_exception) :-
    result_is(ai_office_law_enforcement_provider_exception, ai_office_not_exclusively_competent).
test(ai_office_administration_of_justice_exception) :-
    result_is(ai_office_administration_of_justice_exception, ai_office_not_exclusively_competent).
test(ai_office_financial_exception_on_classification_day) :-
    result_is(ai_office_financial_exception_on_classification_day, ai_office_not_exclusively_competent).
test(ai_office_financial_exception_day_before_classification) :-
    verdict_is(ai_office_financial_exception_day_before_classification, ai_office_exclusively_competent_under_article_75_1_a, [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a)]).
test(ai_office_platform_point_b) :-
    verdict_is(ai_office_platform_point_b, ai_office_exclusively_competent_under_article_75_1_b, [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_b)]).
test(ai_office_no_point_met) :-
    result_is(ai_office_no_point_met, ai_office_not_exclusively_competent).
test(ai_office_both_points_label_a) :-
    result_is(ai_office_both_points_label_a, ai_office_exclusively_competent_under_article_75_1_a).
test(ai_office_point_b_carries_the_platform_basis) :-
    powers_and_confidentiality_profile_for(ai_office_platform_point_b, Profile),
    ai_office_competence(Profile, date(2026, 9, 1), ai_office_exclusively_competent_under_article_75_1_b, Basis, _),
    Basis == [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, attested(true, attestation(host, attested_at, attested_reason, none)))].
test(ai_office_both_points_have_an_empty_basis) :-
    powers_and_confidentiality_profile_for(ai_office_both_points_label_a, Profile),
    ai_office_competence(Profile, date(2026, 9, 1), ai_office_exclusively_competent_under_article_75_1_a, Basis, _),
    Basis == [].
test(ai_office_basis_copies_url_evidence_as_supplied) :-
    Attested = attested(true, attestation(host, attested_at, attested_reason, url(designation_register_entry, retrieved_on_2026_11_01))),
    Profile = [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, false), attribute(part_of_a_designated_very_large_online_platform_or_search_engine, Attested), attribute(high_risk_classification, not_high_risk), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(provider_category, other_provider), attribute(in_direct_connection_with_the_provision_of_financial_services, false)],
    ai_office_competence(Profile, date(2026, 9, 1), ai_office_exclusively_competent_under_article_75_1_b, Basis, _),
    Basis == [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, Attested)].
test(document_evidence_is_well_formed) :-
    powers_and_confidentiality_input_problems([attribute(member_state_designated_another_authority_under_article_74_3, attested(false, attestation(host, attested_at, attested_reason, document(upload_one, sha256_digest))))], []).
test(document_evidence_with_a_bare_value_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(member_state_designated_another_authority_under_article_74_3, true)], [wrong_type(member_state_designated_another_authority_under_article_74_3)]).
test(market_before_application) :-
    verdict_is(market_before_application, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]).
test(market_default_national_authority) :-
    verdict_is(market_default_national_authority, national_market_surveillance_authority, [cite(eu_reg_2024_1689_art_74_1)]).
test(market_court_of_justice) :-
    verdict_is(market_court_of_justice, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity, [cite(eu_reg_2024_1689_art_74_9)]).
test(market_union_body) :-
    verdict_is(market_union_body, european_data_protection_supervisor, [cite(eu_reg_2024_1689_art_74_9)]).
test(market_data_protection_on_classification_day) :-
    verdict_is(market_data_protection_on_classification_day, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680, [cite(eu_reg_2024_1689_art_74_8)]).
test(market_data_protection_day_before_classification) :-
    verdict_is(market_data_protection_day_before_classification, national_market_surveillance_authority, [cite(eu_reg_2024_1689_art_74_1)]).
test(market_point_one_other_use) :-
    verdict_is(market_point_one_other_use, national_market_surveillance_authority, [cite(eu_reg_2024_1689_art_74_1)]).
test(market_financial_identified) :-
    verdict_is(market_financial_identified, authority_identified_by_the_member_state_under_article_74_7, [cite(eu_reg_2024_1689_art_74_6), cite(eu_reg_2024_1689_art_74_7)]).
test(market_financial_supervisor) :-
    verdict_is(market_financial_supervisor, national_financial_supervisory_authority, [cite(eu_reg_2024_1689_art_74_6)]).
test(market_financial_not_in_direct_connection) :-
    verdict_is(market_financial_not_in_direct_connection, national_market_surveillance_authority, [cite(eu_reg_2024_1689_art_74_1)]).
test(market_section_a_designated) :-
    verdict_is(market_section_a_designated, authority_designated_by_the_member_state_under_article_74_3, [cite(eu_reg_2024_1689_art_74_3)]).
test(market_section_a_day_before_classification) :-
    verdict_is(market_section_a_day_before_classification, national_market_surveillance_authority, [cite(eu_reg_2024_1689_art_74_1)]).
test(market_sectoral_authority) :-
    verdict_is(market_sectoral_authority, sectoral_market_surveillance_authority_under_annex_i_section_a, [cite(eu_reg_2024_1689_art_74_3)]).
test(market_designation_absent_is_referred_on) :-
    verdict_is(market_designation_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_74_3), cite(member_state_designation_of_a_market_surveillance_authority_under_article_74_3)), [resolution(cite(member_state_designation_of_a_market_surveillance_authority_under_article_74_3), not_attempted), inputs_relied_on([in_direct_connection_with_the_provision_of_financial_services - false, member_state_designated_another_authority_under_article_74_3 - absent])]), []).
test(market_identified_carries_its_basis) :-
    powers_and_confidentiality_profile_for(market_financial_identified, Profile),
    market_surveillance_authority(Profile, date(2027, 12, 2), authority_identified_by_the_member_state_under_article_74_7, Basis, _),
    Basis == [outside_fact(member_state_identified_another_authority_under_article_74_7, attested(true, attestation(host, attested_at, attested_reason, none)))].
test(market_designated_carries_its_basis) :-
    powers_and_confidentiality_profile_for(market_section_a_designated, Profile),
    market_surveillance_authority(Profile, date(2028, 8, 2), authority_designated_by_the_member_state_under_article_74_3, Basis, _),
    Basis == [outside_fact(member_state_designated_another_authority_under_article_74_3, attested(true, attestation(host, attested_at, attested_reason, none)))].
test(market_sectoral_has_an_empty_basis) :-
    powers_and_confidentiality_profile_for(market_sectoral_authority, Profile),
    market_surveillance_authority(Profile, date(2028, 8, 2), sectoral_market_surveillance_authority_under_annex_i_section_a, Basis, _),
    Basis == [].
test(material_documentation_on_classification_day) :-
    verdict_is(material_documentation_on_classification_day, full_access_to_be_granted_by_the_provider, [cite(eu_reg_2024_1689_art_74_12)]).
test(material_documentation_day_before_classification) :-
    verdict_is(material_documentation_day_before_classification, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
test(material_documentation_not_necessary) :-
    verdict_is(material_documentation_not_necessary, no_access_right_under_article_74_12, [cite(eu_reg_2024_1689_art_74_12)]).
test(material_source_code_granted) :-
    verdict_is(material_source_code_granted, source_code_access_to_be_granted, [cite(eu_reg_2024_1689_art_74_13), cite(eu_reg_2024_1689_art_74_13_a), cite(eu_reg_2024_1689_art_74_13_b)]).
test(material_source_code_not_exhausted) :-
    verdict_is(material_source_code_not_exhausted, no_source_code_access_under_article_74_13, [cite(eu_reg_2024_1689_art_74_13), cite(eu_reg_2024_1689_art_74_13_a), cite(eu_reg_2024_1689_art_74_13_b)]).
test(material_not_high_risk_on_application_day) :-
    verdict_is(material_not_high_risk_on_application_day, not_a_high_risk_ai_system, [cite(eu_reg_2024_1689_art_74_12), cite(eu_reg_2024_1689_art_74_13)]).
test(material_not_high_risk_day_before_application) :-
    verdict_is(material_not_high_risk_day_before_application, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]).
test(material_annex_i_day_before_classification) :-
    verdict_is(material_annex_i_day_before_classification, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(material_annex_i_on_classification_day) :-
    verdict_is(material_annex_i_on_classification_day, full_access_to_be_granted_by_the_provider, [cite(eu_reg_2024_1689_art_74_12)]).
test(provider_material_access_called_directly) :-
    powers_and_confidentiality_profile_for(material_source_code_granted, Profile),
    provider_material_access(Profile, source_code, date(2027, 12, 2), source_code_access_to_be_granted, Citations),
    sort(Citations, [cite(eu_reg_2024_1689_art_74_13), cite(eu_reg_2024_1689_art_74_13_a), cite(eu_reg_2024_1689_art_74_13_b)]).
test(provider_material_access_unsure_necessity_is_referred) :-
    Profile = [attribute(high_risk_classification, high_risk_under_annex_iii), attribute(access_necessary_to_fulfil_the_tasks, unsure), attribute(reasoned_request_for_source_code_made, true), attribute(source_code_access_necessary_to_assess_conformity, true), attribute(verification_on_data_and_documentation_exhausted_or_insufficient, true)],
    provider_material_access(Profile, documentation_and_data_sets, date(2027, 12, 2), Result, Citations),
    Result == needs_legal_review(open_textured(access_necessary_to_fulfil_the_tasks, cite(eu_reg_2024_1689_art_74_12)), [inputs_relied_on([access_necessary_to_fulfil_the_tasks - unsure, source_code_access_necessary_to_assess_conformity - true, verification_on_data_and_documentation_exhausted_or_insufficient - true])]),
    Citations == [].
test(provider_material_access_bad_item_is_an_input_problem) :-
    powers_and_confidentiality_profile_for(material_source_code_granted, Profile),
    provider_material_access(Profile, no_such_item, date(2027, 12, 2), input_problems([wrong_type(item)]), []).
test(rights_information_on_application_day) :-
    verdict_is(rights_information_on_application_day, access_to_be_granted_by_the_market_surveillance_authority, [cite(eu_reg_2024_1689_art_77_1), cite(eu_reg_2024_1689_art_77_1a)]).
test(rights_information_day_before_application) :-
    verdict_is(rights_information_day_before_application, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]).
test(rights_not_a_body) :-
    verdict_is(rights_not_a_body, not_a_body_under_article_77_1, [cite(eu_reg_2024_1689_art_77_1)]).
test(rights_information_not_necessary) :-
    verdict_is(rights_information_not_necessary, no_access_right_under_article_77_1, [cite(eu_reg_2024_1689_art_77_1), cite(eu_reg_2024_1689_art_77_1a)]).
test(rights_testing_on_classification_day) :-
    verdict_is(rights_testing_on_classification_day, testing_to_be_organised_by_the_market_surveillance_authority, [cite(eu_reg_2024_1689_art_77_3)]).
test(rights_testing_day_before_classification) :-
    verdict_is(rights_testing_day_before_classification, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
test(rights_testing_documentation_sufficient) :-
    verdict_is(rights_testing_documentation_sufficient, no_testing_duty_under_article_77_3, [cite(eu_reg_2024_1689_art_77_3)]).
test(rights_testing_not_high_risk) :-
    verdict_is(rights_testing_not_high_risk, not_a_high_risk_ai_system, [cite(eu_reg_2024_1689_art_77_3)]).
test(rights_testing_annex_i_day_before_classification) :-
    verdict_is(rights_testing_annex_i_day_before_classification, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(fundamental_rights_body_access_called_directly) :-
    powers_and_confidentiality_profile_for(rights_testing_on_classification_day, Profile),
    fundamental_rights_body_access(Profile, testing_of_the_high_risk_ai_system, date(2027, 12, 2), testing_to_be_organised_by_the_market_surveillance_authority, [cite(eu_reg_2024_1689_art_77_3)]).
test(fundamental_rights_body_access_information_called_directly) :-
    powers_and_confidentiality_profile_for(rights_information_on_application_day, Profile),
    fundamental_rights_body_access(Profile, information_or_documentation, date(2026, 8, 2), access_to_be_granted_by_the_market_surveillance_authority, Citations),
    sort(Citations, [cite(eu_reg_2024_1689_art_77_1), cite(eu_reg_2024_1689_art_77_1a)]).
test(testing_measure_serious_incident) :-
    verdict_is(testing_measure_serious_incident, may_suspend_terminate_or_require_modification, [cite(eu_reg_2024_1689_art_76_3), cite(eu_reg_2024_1689_art_76_3_a), cite(eu_reg_2024_1689_art_76_3_b)]).
test(testing_measure_day_before_application) :-
    verdict_is(testing_measure_day_before_application, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]).
test(testing_measure_no_ground) :-
    verdict_is(testing_measure_no_ground, no_measure_under_article_76_3, [cite(eu_reg_2024_1689_art_76_3), cite(eu_reg_2024_1689_art_76_3_a), cite(eu_reg_2024_1689_art_76_3_b)]).
test(testing_measure_grounds_unsure_is_referred) :-
    verdict_is(testing_measure_grounds_unsure, needs_legal_review(open_textured(grounds_that_the_testing_conditions_are_not_met, cite(eu_reg_2024_1689_art_76_3)), [inputs_relied_on([grounds_that_the_testing_conditions_are_not_met - unsure])]), []).
test(referral_context_holds_only_the_pairs) :-
    result_is(testing_measure_grounds_unsure, needs_legal_review(_, Context)),
    Context = [inputs_relied_on(_)].
test(decision_meets_article_76_4) :-
    verdict_is(decision_meets_article_76_4, meets_article_76_4, [cite(eu_reg_2024_1689_art_76_4)]).
test(decision_day_before_application) :-
    verdict_is(decision_day_before_application, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113)]).
test(decision_grounds_only) :-
    verdict_is(decision_grounds_only, does_not_indicate_how_to_challenge_it, [cite(eu_reg_2024_1689_art_76_4)]).
test(decision_challenge_only) :-
    verdict_is(decision_challenge_only, does_not_indicate_the_grounds, [cite(eu_reg_2024_1689_art_76_4)]).
test(decision_neither) :-
    verdict_is(decision_neither, indicates_neither_the_grounds_nor_how_to_challenge_it, [cite(eu_reg_2024_1689_art_76_4)]).
test(confidentiality_bound_on_application_day) :-
    verdict_is(confidentiality_bound_on_application_day, bound_to_respect_confidentiality_under_article_78_1, [cite(eu_reg_2024_1689_art_78_1)]).
test(confidentiality_day_before_application) :-
    verdict_is(confidentiality_day_before_application, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)]).
test(confidentiality_not_obtained_in_tasks) :-
    verdict_is(confidentiality_not_obtained_in_tasks, not_bound_by_article_78_1, [cite(eu_reg_2024_1689_art_78_1)]).
test(confidentiality_missing_obtained_is_named) :-
    verdict_is(confidentiality_missing_obtained, indeterminate([obtained_in_carrying_out_its_tasks_and_activities]), []).
test(disclosure_consultation_on_classification_day) :-
    verdict_is(disclosure_consultation_on_classification_day, prior_consultation_of_the_originating_authority_and_the_deployer_required, [cite(eu_reg_2024_1689_art_78_3)]).
test(disclosure_day_before_classification) :-
    verdict_is(disclosure_day_before_classification, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)]).
test(disclosure_no_jeopardy) :-
    verdict_is(disclosure_no_jeopardy, no_prior_consultation_required_under_article_78_3, [cite(eu_reg_2024_1689_art_78_3)]).
test(disclosure_not_exchanged) :-
    verdict_is(disclosure_not_exchanged, no_prior_consultation_required_under_article_78_3, [cite(eu_reg_2024_1689_art_78_3)]).
test(disclosure_point_eight_not_listed) :-
    verdict_is(disclosure_point_eight_not_listed, no_prior_consultation_required_under_article_78_3, [cite(eu_reg_2024_1689_art_78_3)]).
test(disclosure_jeopardy_unsure_is_referred) :-
    verdict_is(disclosure_jeopardy_unsure, needs_legal_review(open_textured(disclosure_would_jeopardise_public_and_national_security_interests, cite(eu_reg_2024_1689_art_78_3)), [inputs_relied_on([disclosure_would_jeopardise_public_and_national_security_interests - unsure])]), []).
test(disclosure_before_article_78) :-
    verdict_is(disclosure_before_article_78, not_applicable_on_date, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)]).
test(confidential_disclosure_consultation_called_directly) :-
    powers_and_confidentiality_profile_for(disclosure_consultation_on_classification_day, Profile),
    confidential_disclosure_consultation(Profile, date(2027, 12, 2), prior_consultation_of_the_originating_authority_and_the_deployer_required, [cite(eu_reg_2024_1689_art_78_3)]).
test(confidential_disclosure_consultation_no_jeopardy_called_directly) :-
    powers_and_confidentiality_profile_for(disclosure_no_jeopardy, Profile),
    confidential_disclosure_consultation(Profile, date(2027, 12, 2), no_prior_consultation_required_under_article_78_3, [cite(eu_reg_2024_1689_art_78_3)]).
test(input_problems_not_an_attribute_list) :-
    verdict_is(input_problems_not_an_attribute_list, input_problems([wrong_type(profile)]), []).
test(input_problems_unknown_key) :-
    verdict_is(input_problems_unknown_key, input_problems([unknown_key(no_such_key)]), []).
test(input_problems_impossible_date) :-
    verdict_is(input_problems_impossible_date, input_problems([wrong_type(assessment_date)]), []).
test(status_projects_the_result) :-
    powers_and_confidentiality_profile_for(confidentiality_bound_on_application_day, Profile),
    powers_and_confidentiality_status(query(confidentiality_duty, Profile, none, date(2025, 8, 2)), bound_to_respect_confidentiality_under_article_78_1).
test(checklist_is_non_empty_and_cited) :-
    powers_and_confidentiality_profile_for(confidentiality_bound_on_application_day, Profile),
    powers_and_confidentiality_checklist(query(confidentiality_duty, Profile, none, date(2025, 8, 2)), [item(confidentiality_duty, bound_to_respect_confidentiality_under_article_78_1, [cite(eu_reg_2024_1689_art_78_1)])]).
test(decision_is_resolvable) :-
    powers_and_confidentiality_profile_for(market_sectoral_authority, Profile),
    powers_and_confidentiality_decision_resolvable(query(market_surveillance_authority, Profile, none, date(2028, 8, 2))).
test(decide_gives_the_verdict_term) :-
    powers_and_confidentiality_profile_for(decision_neither, Profile),
    decide_powers_and_confidentiality(query(testing_decision_statement, Profile, none, date(2026, 8, 2)), powers_and_confidentiality_verdict(indicates_neither_the_grounds_nor_how_to_challenge_it, [cite(eu_reg_2024_1689_art_76_4)])).
test(what_if_flips_the_confidentiality_duty) :-
    powers_and_confidentiality_profile_for(confidentiality_bound_on_application_day, Profile),
    powers_and_confidentiality_what_if(query(confidentiality_duty, Profile, none, date(2025, 8, 2)), obtained_in_carrying_out_its_tasks_and_activities, false, powers_and_confidentiality_verdict(not_bound_by_article_78_1, _)).
test(what_if_fills_a_missing_key) :-
    powers_and_confidentiality_profile_for(confidentiality_missing_obtained, Profile),
    powers_and_confidentiality_what_if(query(confidentiality_duty, Profile, none, date(2025, 8, 2)), obtained_in_carrying_out_its_tasks_and_activities, true, powers_and_confidentiality_verdict(bound_to_respect_confidentiality_under_article_78_1, _)).
test(obligation_of_the_bound_person) :-
    powers_and_confidentiality_profile_for(confidentiality_bound_on_application_day, Profile),
    powers_and_confidentiality_obligation(query(confidentiality_duty, Profile, none, date(2025, 8, 2)), obligation(person_involved_in_the_application_of_the_regulation, respect_the_confidentiality_of_information_and_data, cite(eu_reg_2024_1689_art_78_1))).
test(no_obligation_when_not_bound) :-
    powers_and_confidentiality_profile_for(confidentiality_not_obtained_in_tasks, Profile),
    powers_and_confidentiality_obligation(query(confidentiality_duty, Profile, none, date(2025, 8, 2)), no_obligation).
test(permission_to_suspend_a_test) :-
    powers_and_confidentiality_profile_for(testing_measure_serious_incident, Profile),
    powers_and_confidentiality_obligation(query(real_world_testing_measure, Profile, none, date(2026, 8, 2)), permission(market_surveillance_authority, suspend_terminate_or_require_modification, cite(eu_reg_2024_1689_art_76_3))).
test(obligation_passes_a_status_compound_through) :-
    powers_and_confidentiality_profile_for(confidentiality_missing_obtained, Profile),
    powers_and_confidentiality_obligation(query(confidentiality_duty, Profile, none, date(2025, 8, 2)), indeterminate([obtained_in_carrying_out_its_tasks_and_activities])).
test(application_date_of_article_78) :-
    powers_and_confidentiality_application_date(article_78, date(2025, 8, 2), [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)]).
test(application_date_of_annex_iii_classification) :-
    powers_and_confidentiality_application_date(high_risk_classification_under_annex_iii, date(2027, 12, 2), _).
test(provision_lookup_gives_a_label) :-
    powers_and_confidentiality_provision(eu_reg_2024_1689_art_78_1, Label),
    atom(Label).

test(ai_office_day_before_is_not_point_a, fail) :-
    result_is(ai_office_before_application, ai_office_exclusively_competent_under_article_75_1_a).
test(ai_office_financial_day_before_is_not_excepted, fail) :-
    result_is(ai_office_financial_exception_day_before_classification, ai_office_not_exclusively_competent).
test(ai_office_no_point_met_is_not_point_b, fail) :-
    result_is(ai_office_no_point_met, ai_office_exclusively_competent_under_article_75_1_b).
test(market_day_before_is_not_data_protection, fail) :-
    result_is(market_data_protection_day_before_classification, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680).
test(market_financial_supervisor_is_not_identified, fail) :-
    result_is(market_financial_supervisor, authority_identified_by_the_member_state_under_article_74_7).
test(market_sectoral_is_not_designated, fail) :-
    result_is(market_sectoral_authority, authority_designated_by_the_member_state_under_article_74_3).
test(material_day_before_is_not_full_access, fail) :-
    result_is(material_documentation_day_before_classification, full_access_to_be_granted_by_the_provider).
test(material_not_exhausted_is_not_granted, fail) :-
    result_is(material_source_code_not_exhausted, source_code_access_to_be_granted).
test(provider_material_access_bad_item, fail) :-
    powers_and_confidentiality_profile_for(material_source_code_granted, Profile),
    provider_material_access(Profile, no_such_item, date(2027, 12, 2), source_code_access_to_be_granted, _).
test(rights_not_necessary_is_not_granted, fail) :-
    result_is(rights_information_not_necessary, access_to_be_granted_by_the_market_surveillance_authority).
test(fundamental_rights_body_access_sufficient_is_not_organised, fail) :-
    powers_and_confidentiality_profile_for(rights_testing_documentation_sufficient, Profile),
    fundamental_rights_body_access(Profile, testing_of_the_high_risk_ai_system, date(2027, 12, 2), testing_to_be_organised_by_the_market_surveillance_authority, _).
test(testing_measure_no_ground_is_no_measure_only, fail) :-
    result_is(testing_measure_no_ground, may_suspend_terminate_or_require_modification).
test(referral_context_has_no_provenance, fail) :-
    result_is(testing_measure_grounds_unsure, needs_legal_review(_, Context)),
    member(provenance(_, _), Context).
test(decision_grounds_only_does_not_meet, fail) :-
    result_is(decision_grounds_only, meets_article_76_4).
test(confidentiality_not_obtained_is_not_bound, fail) :-
    result_is(confidentiality_not_obtained_in_tasks, bound_to_respect_confidentiality_under_article_78_1).
test(disclosure_no_jeopardy_needs_no_consultation, fail) :-
    result_is(disclosure_no_jeopardy, prior_consultation_of_the_originating_authority_and_the_deployer_required).
test(provision_lookup_of_an_unrecorded_key, fail) :-
    powers_and_confidentiality_provision(no_such_provision, _).

cp_test_names([every_subject_has_exactly_one_verdict, a_final_status_is_a_listed_status_value, ai_office_before_application, ai_office_point_a_on_application_day, ai_office_other_deployer, ai_office_annex_i_product_exception, ai_office_point_two_exception, ai_office_law_enforcement_provider_exception, ai_office_administration_of_justice_exception, ai_office_financial_exception_on_classification_day, ai_office_financial_exception_day_before_classification, ai_office_platform_point_b, ai_office_no_point_met, ai_office_both_points_label_a, ai_office_point_b_carries_the_platform_basis, ai_office_both_points_have_an_empty_basis, ai_office_basis_copies_url_evidence_as_supplied, document_evidence_is_well_formed, document_evidence_with_a_bare_value_is_wrong_type, market_before_application, market_default_national_authority, market_court_of_justice, market_union_body, market_data_protection_on_classification_day, market_data_protection_day_before_classification, market_point_one_other_use, market_financial_identified, market_financial_supervisor, market_financial_not_in_direct_connection, market_section_a_designated, market_section_a_day_before_classification, market_sectoral_authority, market_designation_absent_is_referred_on, market_identified_carries_its_basis, market_designated_carries_its_basis, market_sectoral_has_an_empty_basis, material_documentation_on_classification_day, material_documentation_day_before_classification, material_documentation_not_necessary, material_source_code_granted, material_source_code_not_exhausted, material_not_high_risk_on_application_day, material_not_high_risk_day_before_application, material_annex_i_day_before_classification, material_annex_i_on_classification_day, provider_material_access_called_directly, provider_material_access_unsure_necessity_is_referred, provider_material_access_bad_item_is_an_input_problem, rights_information_on_application_day, rights_information_day_before_application, rights_not_a_body, rights_information_not_necessary, rights_testing_on_classification_day, rights_testing_day_before_classification, rights_testing_documentation_sufficient, rights_testing_not_high_risk, rights_testing_annex_i_day_before_classification, fundamental_rights_body_access_called_directly, fundamental_rights_body_access_information_called_directly, testing_measure_serious_incident, testing_measure_day_before_application, testing_measure_no_ground, testing_measure_grounds_unsure_is_referred, referral_context_holds_only_the_pairs, decision_meets_article_76_4, decision_day_before_application, decision_grounds_only, decision_challenge_only, decision_neither, confidentiality_bound_on_application_day, confidentiality_day_before_application, confidentiality_not_obtained_in_tasks, confidentiality_missing_obtained_is_named, disclosure_consultation_on_classification_day, disclosure_day_before_classification, disclosure_no_jeopardy, disclosure_not_exchanged, disclosure_point_eight_not_listed, disclosure_jeopardy_unsure_is_referred, disclosure_before_article_78, confidential_disclosure_consultation_called_directly, confidential_disclosure_consultation_no_jeopardy_called_directly, input_problems_not_an_attribute_list, input_problems_unknown_key, input_problems_impossible_date, status_projects_the_result, checklist_is_non_empty_and_cited, decision_is_resolvable, decide_gives_the_verdict_term, what_if_flips_the_confidentiality_duty, what_if_fills_a_missing_key, obligation_of_the_bound_person, no_obligation_when_not_bound, permission_to_suspend_a_test, obligation_passes_a_status_compound_through, application_date_of_article_78, application_date_of_annex_iii_classification, provision_lookup_gives_a_label]).
cp_test_fail_names([ai_office_day_before_is_not_point_a, ai_office_financial_day_before_is_not_excepted, ai_office_no_point_met_is_not_point_b, market_day_before_is_not_data_protection, market_financial_supervisor_is_not_identified, market_sectoral_is_not_designated, material_day_before_is_not_full_access, material_not_exhausted_is_not_granted, provider_material_access_bad_item, rights_not_necessary_is_not_granted, fundamental_rights_body_access_sufficient_is_not_organised, testing_measure_no_ground_is_no_measure_only, referral_context_has_no_provenance, decision_grounds_only_does_not_meet, confidentiality_not_obtained_is_not_bound, disclosure_no_jeopardy_needs_no_consultation, provision_lookup_of_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
