% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [ai_office_competence/5, market_surveillance_authority/5, provider_material_access/5, fundamental_rights_body_access/5, real_world_testing_measure/4, testing_decision_statement/4, confidentiality_duty/4, confidential_disclosure_consultation/4, decide_powers_and_confidentiality/2, powers_and_confidentiality_status/2, powers_and_confidentiality_checklist/2, powers_and_confidentiality_decision_resolvable/1, powers_and_confidentiality_status_values/1]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_kernel, [powers_and_confidentiality_input_problems/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_subject/1, powers_and_confidentiality_profile_for/2, powers_and_confidentiality_assess/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_queries, [powers_and_confidentiality_what_if/4, powers_and_confidentiality_obligations/2, powers_and_confidentiality_application_date/3, powers_and_confidentiality_rule/3]).

expected_result(gpai_same_provider_on_the_general_date, ai_office_exclusively_competent_under_article_75_1_a).
expected_result(gpai_same_provider_the_day_before, not_applicable_on_date).
expected_result(gpai_related_to_an_annex_i_product, ai_office_not_exclusively_competent).
expected_result(deployer_outside_the_providers_undertaking, ai_office_not_competent_for_this_deployer).
expected_result(designated_platform_only, ai_office_exclusively_competent_under_article_75_1_b).
expected_result(undesignated_platform_control, ai_office_not_exclusively_competent).
expected_result(financial_institution_on_the_annex_iii_date, ai_office_not_exclusively_competent).
expected_result(financial_institution_the_day_before_the_annex_iii_date, ai_office_exclusively_competent_under_article_75_1_a).
expected_result(ordinary_system_national_authority, national_market_surveillance_authority).
expected_result(court_of_justice_in_its_judicial_capacity, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity).
expected_result(union_agency_and_the_european_data_protection_supervisor, european_data_protection_supervisor).
expected_result(annex_iii_point_6_on_the_annex_iii_date, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680).
expected_result(annex_iii_point_6_the_day_before, national_market_surveillance_authority).
expected_result(financial_institution_with_article_74_7_identification, authority_identified_by_the_member_state_under_article_74_7).
expected_result(financial_institution_without_identification, national_financial_supervisory_authority).
expected_result(annex_i_section_a_with_article_74_3_designation, authority_designated_by_the_member_state_under_article_74_3).
expected_result(annex_i_section_a_without_designation, sectoral_market_surveillance_authority_under_annex_i_section_a).
expected_result(annex_i_section_a_the_day_before_the_annex_i_date, national_market_surveillance_authority).
expected_result(documentation_access_necessary, full_access_to_be_granted_by_the_provider).
expected_result(documentation_access_not_necessary, no_access_right_under_article_74_12).
expected_result(source_code_all_conditions, source_code_access_to_be_granted).
expected_result(source_code_without_a_reasoned_request, no_source_code_access_under_article_74_13).
expected_result(material_access_for_a_system_that_is_not_high_risk, not_a_high_risk_ai_system).
expected_result(material_access_the_day_before_the_annex_iii_date, not_applicable_on_date).
expected_result(material_access_the_day_before_the_annex_i_date, not_applicable_on_date).
expected_result(material_access_on_the_annex_i_date, full_access_to_be_granted_by_the_provider).
expected_result(information_access_necessary_for_the_mandate, access_to_be_granted_by_the_market_surveillance_authority).
expected_result(information_access_not_necessary_for_the_mandate, no_access_right_under_article_77_1).
expected_result(requesting_body_outside_article_77, not_a_body_under_article_77_1).
expected_result(testing_request_for_a_system_that_is_not_high_risk, not_a_high_risk_ai_system).
expected_result(testing_request_with_insufficient_documentation, testing_to_be_organised_by_the_market_surveillance_authority).
expected_result(testing_request_without_a_reasoned_request, no_testing_duty_under_article_77_3).
expected_result(serious_incident_in_real_world_testing, may_suspend_terminate_or_require_modification).
expected_result(no_incident_and_no_grounds, no_measure_under_article_76_3).
expected_result(unsure_grounds_in_real_world_testing, needs_legal_review(open_textured(grounds_that_the_testing_conditions_are_not_met, cite(eu_reg_2024_1689_art_76_3)), [inputs_relied_on([grounds_that_the_testing_conditions_are_not_met - unsure])])).
expected_result(decision_with_grounds_and_challenge, meets_article_76_4).
expected_result(decision_with_grounds_only, does_not_indicate_how_to_challenge_it).
expected_result(decision_with_challenge_only, does_not_indicate_the_grounds).
expected_result(decision_with_neither, indicates_neither_the_grounds_nor_how_to_challenge_it).
expected_result(confidentiality_on_the_article_78_date, bound_to_respect_confidentiality_under_article_78_1).
expected_result(confidentiality_the_day_before_the_article_78_date, not_applicable_on_date).
expected_result(information_not_obtained_in_carrying_out_tasks, not_bound_by_article_78_1).
expected_result(consultation_for_annex_iii_point_7_jeopardising_security, prior_consultation_of_the_originating_authority_and_the_deployer_required).
expected_result(consultation_without_jeopardy, no_prior_consultation_required_under_article_78_3).
expected_result(consultation_for_information_not_exchanged_in_confidence, no_prior_consultation_required_under_article_78_3).
expected_result(consultation_the_day_before_the_annex_iii_date, not_applicable_on_date).
expected_result(missing_operator_key_named_first, indeterminate([supervised_operator_is_the_provider_or_in_the_providers_undertaking])).
expected_result(absent_platform_designation_referred, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_75_1_b), cite(designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065)), [resolution(cite(designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065), not_attempted), inputs_relied_on([part_of_a_designated_very_large_online_platform_or_search_engine - absent, in_direct_connection_with_the_provision_of_financial_services - false])])).
expected_result(unsure_direct_connection_referred, needs_legal_review(open_textured(in_direct_connection_with_the_provision_of_financial_services, cite(eu_reg_2024_1689_art_75_1_a_iii)), [inputs_relied_on([in_direct_connection_with_the_provision_of_financial_services - unsure])])).
expected_result(duplicate_and_unknown_keys, input_problems([duplicate_key(informed_of_a_serious_incident), unknown_key(colour)])).
expected_result(impossible_date_2026_02_29, input_problems([wrong_type(assessment_date)])).

subject_result(Subject, Result) :-
    powers_and_confidentiality_assess(Subject, powers_and_confidentiality_verdict(_Status, Result, _Basis, _Citations)).

subject_matches(Subject) :-
    expected_result(Subject, Expected),
    findall(Result, subject_result(Subject, Result), Results),
    Results == [Expected].

subject_registered(Subject) :-
    powers_and_confidentiality_subject(Subject).

subject_has_a_checklist(Subject) :-
    powers_and_confidentiality_profile_for(Subject, Request),
    powers_and_confidentiality_decision_resolvable(Request),
    powers_and_confidentiality_checklist(Request, [_FirstItem|_OtherItems]).

subject_status_is_known(Subject) :-
    powers_and_confidentiality_profile_for(Subject, Request),
    powers_and_confidentiality_status(Request, Status),
    powers_and_confidentiality_status_values(StatusValues),
    member(Status, StatusValues).

direct_result(ai_office_competence(Profile, AssessmentDate), Result) :-
    ai_office_competence(Profile, AssessmentDate, Result, _Basis, _Citations).
direct_result(market_surveillance_authority(Profile, AssessmentDate), Result) :-
    market_surveillance_authority(Profile, AssessmentDate, Result, _Basis, _Citations).
direct_result(provider_material_access(Profile, Item, AssessmentDate), Result) :-
    provider_material_access(Profile, Item, AssessmentDate, Result, _Citations).
direct_result(fundamental_rights_body_access(Profile, Request, AssessmentDate), Result) :-
    fundamental_rights_body_access(Profile, Request, AssessmentDate, Result, _Citations).
direct_result(real_world_testing_measure(Profile, AssessmentDate), Result) :-
    real_world_testing_measure(Profile, AssessmentDate, Result, _Citations).
direct_result(testing_decision_statement(Profile, AssessmentDate), Result) :-
    testing_decision_statement(Profile, AssessmentDate, Result, _Citations).
direct_result(confidentiality_duty(Profile, AssessmentDate), Result) :-
    confidentiality_duty(Profile, AssessmentDate, Result, _Citations).
direct_result(confidential_disclosure_consultation(Profile, AssessmentDate), Result) :-
    confidential_disclosure_consultation(Profile, AssessmentDate, Result, _Citations).

subject_matches_directly(Subject) :-
    expected_result(Subject, Expected),
    powers_and_confidentiality_profile_for(Subject, Request),
    findall(Result, direct_result(Request, Result), Results),
    Results == [Expected].

platform_statement(Value, attested(Value, attestation(host_service, recorded_moment, statement_supplied, none))).

test(every_subject_resolves_exactly_once_to_its_expected_result) :-
    findall(Subject, powers_and_confidentiality_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(subject_matches, Subjects).
test(every_subject_resolves_the_same_through_its_contract_query) :-
    findall(Subject, powers_and_confidentiality_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(subject_matches_directly, Subjects).
test(every_expected_result_names_a_registered_subject) :-
    findall(Subject, expected_result(Subject, _), Subjects),
    maplist(subject_registered, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, powers_and_confidentiality_subject(Subject), Subjects),
    maplist(subject_has_a_checklist, Subjects).
test(every_subject_has_a_status_of_the_vocabulary) :-
    findall(Subject, powers_and_confidentiality_subject(Subject), Subjects),
    maplist(subject_status_is_known, Subjects).
test(ai_office_competence_before_the_general_date) :-
    findall(Result - Basis - Citations, ai_office_competence([], date(2026, 8, 1), Result, Basis, Citations), Answers),
    Answers == [not_applicable_on_date - [] - [cite(eu_reg_2024_1689_art_113)]].
test(ai_office_competence_for_a_deployer_outside_the_undertaking) :-
    ai_office_competence([attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, false)], date(2026, 9, 1), Result, Basis, Citations),
    Result == ai_office_not_competent_for_this_deployer,
    Basis == [],
    Citations == [cite(eu_reg_2024_1689_art_75_1)].
test(ai_office_competence_copies_a_url_attestation_into_the_basis) :-
    Attested = attested(true, attestation(host_service, recorded_moment, platform_designation_supplied, url('https://eur-lex.europa.eu/eli/reg/2022/2065/oj', retrieved_moment))),
    Profile = [attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, false), attribute(part_of_a_designated_very_large_online_platform_or_search_engine, Attested), attribute(high_risk_classification, not_high_risk), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(provider_category, other_provider), attribute(in_direct_connection_with_the_provision_of_financial_services, false)],
    ai_office_competence(Profile, date(2026, 9, 1), Result, Basis, Citations),
    Result == ai_office_exclusively_competent_under_article_75_1_b,
    Basis == [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, Attested)],
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_b)], CitationSet).
test(market_surveillance_authority_before_the_general_date) :-
    market_surveillance_authority([], date(2026, 8, 1), Result, Basis, Citations),
    Result == not_applicable_on_date,
    Basis == [],
    Citations == [cite(eu_reg_2024_1689_art_113)].
test(market_surveillance_authority_copies_a_document_attestation_into_the_basis) :-
    Attested = attested(true, attestation(host_service, recorded_moment, designation_supplied, document(upload_0001, sha256_of_the_designation))),
    Profile = [attribute(union_institution_status, not_a_union_institution_body_office_or_agency), attribute(high_risk_classification, high_risk_under_annex_i_only), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, annex_i_section_a), attribute(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, false), attribute(in_direct_connection_with_the_provision_of_financial_services, false), attribute(member_state_designated_another_authority_under_article_74_3, Attested)],
    market_surveillance_authority(Profile, date(2028, 8, 2), Result, Basis, Citations),
    Result == authority_designated_by_the_member_state_under_article_74_3,
    Basis == [outside_fact(member_state_designated_another_authority_under_article_74_3, Attested)],
    Citations == [cite(eu_reg_2024_1689_art_74_3)].
test(provider_material_access_before_the_general_date) :-
    provider_material_access([], documentation_and_data_sets, date(2026, 8, 1), Result, Citations),
    Result == not_applicable_on_date,
    Citations == [cite(eu_reg_2024_1689_art_113)].
test(provider_material_access_source_code_granted) :-
    provider_material_access([attribute(high_risk_classification, high_risk_under_annex_iii), attribute(reasoned_request_for_source_code_made, true), attribute(source_code_access_necessary_to_assess_conformity, true), attribute(verification_on_data_and_documentation_exhausted_or_insufficient, true)], source_code, date(2028, 1, 1), Result, Citations),
    Result == source_code_access_to_be_granted,
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_74_13), cite(eu_reg_2024_1689_art_74_13_a), cite(eu_reg_2024_1689_art_74_13_b)], CitationSet).
test(fundamental_rights_body_access_testing_waits_for_the_annex_iii_date) :-
    fundamental_rights_body_access([attribute(body_supervises_or_enforces_union_law_protecting_fundamental_rights, true), attribute(high_risk_classification, high_risk_under_annex_iii)], testing_of_the_high_risk_ai_system, date(2027, 1, 1), Result, Citations),
    Result == not_applicable_on_date,
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_i)], CitationSet).
test(fundamental_rights_body_access_information_granted) :-
    fundamental_rights_body_access([attribute(body_supervises_or_enforces_union_law_protecting_fundamental_rights, true), attribute(information_created_or_maintained_under_this_regulation, true), attribute(access_necessary_for_the_mandate_within_the_jurisdiction, true)], information_or_documentation, date(2026, 9, 1), Result, _),
    Result == access_to_be_granted_by_the_market_surveillance_authority.
test(real_world_testing_measure_before_the_general_date) :-
    real_world_testing_measure([], date(2026, 8, 1), Result, Citations),
    Result == not_applicable_on_date,
    Citations == [cite(eu_reg_2024_1689_art_113)].
test(real_world_testing_measure_on_grounds) :-
    real_world_testing_measure([attribute(informed_of_a_serious_incident, false), attribute(grounds_that_the_testing_conditions_are_not_met, true)], date(2026, 9, 1), Result, _),
    Result == may_suspend_terminate_or_require_modification.
test(real_world_testing_measure_without_grounds) :-
    real_world_testing_measure([attribute(informed_of_a_serious_incident, false), attribute(grounds_that_the_testing_conditions_are_not_met, false)], date(2026, 9, 1), Result, _),
    Result == no_measure_under_article_76_3.
test(a_referral_context_is_the_inputs_relied_on) :-
    real_world_testing_measure([attribute(informed_of_a_serious_incident, false), attribute(grounds_that_the_testing_conditions_are_not_met, unsure)], date(2026, 9, 1), needs_legal_review(_, Context), Citations),
    Context == [inputs_relied_on([grounds_that_the_testing_conditions_are_not_met - unsure])],
    Citations == [].
test(confidential_disclosure_consultation_before_article_78_applies) :-
    confidential_disclosure_consultation([], date(2025, 8, 1), Result, Citations),
    Result == not_applicable_on_date,
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)], CitationSet).
test(confidential_disclosure_consultation_for_an_unlisted_annex_iii_point) :-
    confidential_disclosure_consultation([attribute(high_risk_classification, high_risk_under_annex_iii), attribute(annex_iii_area, annex_iii_point_3), attribute(exchanged_on_a_confidential_basis_between_competent_authorities, true)], date(2028, 1, 1), Result, Citations),
    Result == no_prior_consultation_required_under_article_78_3,
    Citations == [cite(eu_reg_2024_1689_art_78_3)].
test(confidential_disclosure_consultation_required) :-
    confidential_disclosure_consultation([attribute(high_risk_classification, high_risk_under_annex_iii), attribute(annex_iii_area, annex_iii_point_1_other_use), attribute(exchanged_on_a_confidential_basis_between_competent_authorities, true), attribute(used_by_law_enforcement_border_control_immigration_or_asylum_authorities, true), attribute(disclosure_would_jeopardise_public_and_national_security_interests, true)], date(2028, 1, 1), Result, _),
    Result == prior_consultation_of_the_originating_authority_and_the_deployer_required.
test(a_url_or_document_attestation_is_well_typed) :-
    powers_and_confidentiality_input_problems([attribute(part_of_a_designated_very_large_online_platform_or_search_engine, attested(true, attestation(host_service, recorded_moment, supplied, url('https://eur-lex.europa.eu/eli/reg/2022/2065/oj', retrieved_moment)))), attribute(member_state_designated_another_authority_under_article_74_3, attested(false, attestation(host_service, recorded_moment, supplied, document(upload_0002, sha256_value))))], Problems),
    Problems == [].
test(a_url_holding_an_unbound_part_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(part_of_a_designated_very_large_online_platform_or_search_engine, attested(true, attestation(host_service, recorded_moment, supplied, url(_, retrieved_moment))))], Problems),
    Problems == [wrong_type(part_of_a_designated_very_large_online_platform_or_search_engine)].
test(point_a_on_the_general_date) :-
    powers_and_confidentiality_assess(gpai_same_provider_on_the_general_date, powers_and_confidentiality_verdict(Status, Result, Basis, Citations)),
    Result == ai_office_exclusively_competent_under_article_75_1_a,
    Status == competence_allocated,
    Basis == [],
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a)], CitationSet).
test(the_day_before_the_general_date_is_not_applicable) :-
    powers_and_confidentiality_assess(gpai_same_provider_the_day_before, powers_and_confidentiality_verdict(Status, Result, _, Citations)),
    Result == not_applicable_on_date,
    Status == not_applicable,
    Citations == [cite(eu_reg_2024_1689_art_113)].
test(the_platform_answer_carries_its_statement) :-
    platform_statement(true, Statement),
    powers_and_confidentiality_assess(designated_platform_only, powers_and_confidentiality_verdict(_, Result, Basis, Citations)),
    Result == ai_office_exclusively_competent_under_article_75_1_b,
    Basis == [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, Statement)],
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_b)], CitationSet).
test(an_undesignated_platform_has_an_empty_basis) :-
    powers_and_confidentiality_assess(undesignated_platform_control, powers_and_confidentiality_verdict(_, Result, Basis, _)),
    Result == ai_office_not_exclusively_competent,
    Basis == [].
test(the_financial_exception_waits_for_the_annex_iii_date) :-
    subject_result(financial_institution_on_the_annex_iii_date, ai_office_not_exclusively_competent),
    subject_result(financial_institution_the_day_before_the_annex_iii_date, ai_office_exclusively_competent_under_article_75_1_a).
test(the_annex_iii_point_6_boundary) :-
    subject_result(annex_iii_point_6_on_the_annex_iii_date, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680),
    subject_result(annex_iii_point_6_the_day_before, national_market_surveillance_authority).
test(the_article_74_7_identification_is_the_basis) :-
    platform_statement(true, Statement),
    powers_and_confidentiality_assess(financial_institution_with_article_74_7_identification, powers_and_confidentiality_verdict(_, Result, Basis, _)),
    Result == authority_identified_by_the_member_state_under_article_74_7,
    Basis == [outside_fact(member_state_identified_another_authority_under_article_74_7, Statement)].
test(the_article_74_3_designation_is_the_basis) :-
    platform_statement(true, Statement),
    powers_and_confidentiality_assess(annex_i_section_a_with_article_74_3_designation, powers_and_confidentiality_verdict(_, Result, Basis, Citations)),
    Result == authority_designated_by_the_member_state_under_article_74_3,
    Basis == [outside_fact(member_state_designated_another_authority_under_article_74_3, Statement)],
    Citations == [cite(eu_reg_2024_1689_art_74_3)].
test(full_access_is_a_duty) :-
    powers_and_confidentiality_assess(documentation_access_necessary, powers_and_confidentiality_verdict(Status, Result, _, Citations)),
    Result == full_access_to_be_granted_by_the_provider,
    Status == required,
    Citations == [cite(eu_reg_2024_1689_art_74_12)].
test(material_access_waits_for_the_annex_i_date) :-
    powers_and_confidentiality_assess(material_access_the_day_before_the_annex_i_date, powers_and_confidentiality_verdict(_, Result, _, Citations)),
    Result == not_applicable_on_date,
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)], CitationSet),
    subject_result(material_access_on_the_annex_i_date, full_access_to_be_granted_by_the_provider).
test(a_serious_incident_permits_a_measure) :-
    powers_and_confidentiality_assess(serious_incident_in_real_world_testing, powers_and_confidentiality_verdict(Status, Result, _, _)),
    Result == may_suspend_terminate_or_require_modification,
    Status == permitted.
test(a_complete_decision_is_compliant) :-
    powers_and_confidentiality_status(testing_decision_statement([attribute(decision_indicates_the_grounds, true), attribute(decision_indicates_how_to_challenge_it, true)], date(2026, 9, 1)), Status),
    Status == compliant.
test(a_not_final_answer_has_no_basis_and_no_citations) :-
    powers_and_confidentiality_assess(absent_platform_designation_referred, powers_and_confidentiality_verdict(Status, _, Basis, Citations)),
    Status == needs_legal_review,
    Basis == [],
    Citations == [].
test(input_problems_status) :-
    powers_and_confidentiality_assess(duplicate_and_unknown_keys, powers_and_confidentiality_verdict(Status, _, _, Citations)),
    Status == input_problems,
    Citations == [].
test(the_missing_key_status) :-
    powers_and_confidentiality_assess(missing_operator_key_named_first, powers_and_confidentiality_verdict(Status, _, _, _)),
    Status == indeterminate.
test(the_facade_decides_a_request_directly) :-
    decide_powers_and_confidentiality(confidentiality_duty([attribute(involved_in_the_application_of_this_regulation, true), attribute(obtained_in_carrying_out_its_tasks_and_activities, true)], date(2026, 1, 1)), Verdict),
    Verdict == powers_and_confidentiality_verdict(required, bound_to_respect_confidentiality_under_article_78_1, [], [cite(eu_reg_2024_1689_art_78_1)]).
test(what_if_the_platform_is_not_designated) :-
    powers_and_confidentiality_profile_for(designated_platform_only, Request),
    platform_statement(false, Statement),
    powers_and_confidentiality_what_if(Request, part_of_a_designated_very_large_online_platform_or_search_engine, Statement, powers_and_confidentiality_verdict(_, Result, Basis, _)),
    Result == ai_office_not_exclusively_competent,
    Basis == [].
test(what_if_a_reasoned_request_is_made) :-
    powers_and_confidentiality_profile_for(source_code_without_a_reasoned_request, Request),
    powers_and_confidentiality_what_if(Request, reasoned_request_for_source_code_made, true, powers_and_confidentiality_verdict(Status, Result, _, _)),
    Result == source_code_access_to_be_granted,
    Status == required.
test(source_code_access_is_owed_by_the_provider) :-
    powers_and_confidentiality_profile_for(source_code_all_conditions, Request),
    powers_and_confidentiality_obligations(Request, Obligations),
    Obligations == [obligation(provider, grant_access_to_the_source_code, cite(eu_reg_2024_1689_art_74_13))].
test(no_source_code_access_owes_nothing) :-
    powers_and_confidentiality_profile_for(source_code_without_a_reasoned_request, Request),
    powers_and_confidentiality_obligations(Request, Obligations),
    Obligations == [].
test(a_decision_stating_neither_owes_both_statements) :-
    powers_and_confidentiality_profile_for(decision_with_neither, Request),
    powers_and_confidentiality_obligations(Request, Obligations),
    length(Obligations, 2).
test(article_78_applies_from_2_august_2025) :-
    powers_and_confidentiality_application_date(article_78, Applies, Citation),
    Applies == date(2025, 8, 2),
    Citation == cite(eu_reg_2024_1689_art_113_b).
test(annex_iii_classification_applies_from_2_december_2027) :-
    powers_and_confidentiality_application_date(annex_iii_high_risk_classification, date(2027, 12, 2), cite(eu_reg_2024_1689_art_113_c_i)).
test(the_rule_on_source_code_access) :-
    powers_and_confidentiality_rule(source_code_access, gloss(_), Citation),
    Citation == cite(eu_reg_2024_1689_art_74_13).

test(a_referral_context_carries_no_provenance_element, fail) :-
    real_world_testing_measure([attribute(informed_of_a_serious_incident, false), attribute(grounds_that_the_testing_conditions_are_not_met, unsure)], date(2026, 9, 1), needs_legal_review(_, Context), _),
    member(provenance(_, _), Context).
test(the_day_before_the_general_date_is_not_point_a, fail) :-
    subject_result(gpai_same_provider_the_day_before, ai_office_exclusively_competent_under_article_75_1_a).
test(an_annex_i_product_defeats_point_a, fail) :-
    subject_result(gpai_related_to_an_annex_i_product, ai_office_exclusively_competent_under_article_75_1_a).
test(an_undesignated_platform_is_not_point_b, fail) :-
    subject_result(undesignated_platform_control, ai_office_exclusively_competent_under_article_75_1_b).
test(the_court_of_justice_is_not_the_supervisor, fail) :-
    subject_result(court_of_justice_in_its_judicial_capacity, european_data_protection_supervisor).
test(without_identification_the_financial_supervisor, fail) :-
    subject_result(financial_institution_without_identification, authority_identified_by_the_member_state_under_article_74_7).
test(the_designation_waits_for_the_annex_i_date, fail) :-
    subject_result(annex_i_section_a_the_day_before_the_annex_i_date, authority_designated_by_the_member_state_under_article_74_3).
test(access_not_necessary_is_not_granted, fail) :-
    subject_result(documentation_access_not_necessary, full_access_to_be_granted_by_the_provider).
test(source_code_without_a_reasoned_request_is_not_granted, fail) :-
    subject_result(source_code_without_a_reasoned_request, source_code_access_to_be_granted).
test(information_access_not_necessary_is_not_granted, fail) :-
    subject_result(information_access_not_necessary_for_the_mandate, access_to_be_granted_by_the_market_surveillance_authority).
test(testing_without_a_reasoned_request_is_not_organised, fail) :-
    subject_result(testing_request_without_a_reasoned_request, testing_to_be_organised_by_the_market_surveillance_authority).
test(no_incident_permits_no_measure, fail) :-
    subject_result(no_incident_and_no_grounds, may_suspend_terminate_or_require_modification).
test(confidentiality_the_day_before_does_not_bind, fail) :-
    subject_result(confidentiality_the_day_before_the_article_78_date, bound_to_respect_confidentiality_under_article_78_1).
test(consultation_without_jeopardy_is_not_required, fail) :-
    subject_result(consultation_without_jeopardy, prior_consultation_of_the_originating_authority_and_the_deployer_required).

cp_test_names([every_subject_resolves_exactly_once_to_its_expected_result, every_subject_resolves_the_same_through_its_contract_query, every_expected_result_names_a_registered_subject, every_subject_has_a_non_empty_checklist, every_subject_has_a_status_of_the_vocabulary, ai_office_competence_before_the_general_date, ai_office_competence_for_a_deployer_outside_the_undertaking, ai_office_competence_copies_a_url_attestation_into_the_basis, market_surveillance_authority_before_the_general_date, market_surveillance_authority_copies_a_document_attestation_into_the_basis, provider_material_access_before_the_general_date, provider_material_access_source_code_granted, fundamental_rights_body_access_testing_waits_for_the_annex_iii_date, fundamental_rights_body_access_information_granted, real_world_testing_measure_before_the_general_date, real_world_testing_measure_on_grounds, real_world_testing_measure_without_grounds, a_referral_context_is_the_inputs_relied_on, confidential_disclosure_consultation_before_article_78_applies, confidential_disclosure_consultation_for_an_unlisted_annex_iii_point, confidential_disclosure_consultation_required, a_url_or_document_attestation_is_well_typed, a_url_holding_an_unbound_part_is_wrong_type, point_a_on_the_general_date, the_day_before_the_general_date_is_not_applicable, the_platform_answer_carries_its_statement, an_undesignated_platform_has_an_empty_basis, the_financial_exception_waits_for_the_annex_iii_date, the_annex_iii_point_6_boundary, the_article_74_7_identification_is_the_basis, the_article_74_3_designation_is_the_basis, full_access_is_a_duty, material_access_waits_for_the_annex_i_date, a_serious_incident_permits_a_measure, a_complete_decision_is_compliant, a_not_final_answer_has_no_basis_and_no_citations, input_problems_status, the_missing_key_status, the_facade_decides_a_request_directly, what_if_the_platform_is_not_designated, what_if_a_reasoned_request_is_made, source_code_access_is_owed_by_the_provider, no_source_code_access_owes_nothing, a_decision_stating_neither_owes_both_statements, article_78_applies_from_2_august_2025, annex_iii_classification_applies_from_2_december_2027, the_rule_on_source_code_access]).
cp_test_fail_names([a_referral_context_carries_no_provenance_element, the_day_before_the_general_date_is_not_point_a, an_annex_i_product_defeats_point_a, an_undesignated_platform_is_not_point_b, the_court_of_justice_is_not_the_supervisor, without_identification_the_financial_supervisor, the_designation_waits_for_the_annex_i_date, access_not_necessary_is_not_granted, source_code_without_a_reasoned_request_is_not_granted, information_access_not_necessary_is_not_granted, testing_without_a_reasoned_request_is_not_organised, no_incident_permits_no_measure, confidentiality_the_day_before_does_not_bind, consultation_without_jeopardy_is_not_required]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
