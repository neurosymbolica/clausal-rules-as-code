% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(formalize_lib, [not_member/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [ai_office_competence/5, market_surveillance_authority/5, provider_material_access/5, fundamental_rights_body_access/5, real_world_testing_measure/4, testing_decision_statement/4, confidentiality_duty/4, confidential_disclosure_consultation/4, decide_powers_and_confidentiality/2, powers_and_confidentiality_status_values/1]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_profile_for/2, powers_and_confidentiality_assess/2]).

test(ai_office_competence_yields_one_answer) :-
    powers_and_confidentiality_profile_for(ai_office_platform_point_b, Profile),
    findall(Result - Basis - Citations, ai_office_competence(Profile, date(2026, 9, 1), Result, Basis, Citations), Answers),
    Answers == [ai_office_exclusively_competent_under_article_75_1_b - [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, attested(true, attestation(host, attested_at, attested_reason, none)))] - [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_b)]].
test(market_surveillance_authority_yields_one_answer) :-
    powers_and_confidentiality_profile_for(market_court_of_justice, Profile),
    findall(Result - Basis - Citations, market_surveillance_authority(Profile, date(2026, 9, 1), Result, Basis, Citations), Answers),
    Answers == [no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity - [] - [cite(eu_reg_2024_1689_art_74_9)]].
test(provider_material_access_yields_one_answer) :-
    powers_and_confidentiality_profile_for(material_annex_i_day_before_classification, Profile),
    findall(Result - Citations, provider_material_access(Profile, documentation_and_data_sets, date(2028, 8, 1), Result, Citations), [Result - Citations]),
    Result == not_applicable_on_date,
    sort(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(fundamental_rights_body_access_yields_one_answer) :-
    powers_and_confidentiality_profile_for(rights_information_on_application_day, Profile),
    findall(Result - Citations, fundamental_rights_body_access(Profile, information_or_documentation, date(2026, 8, 2), Result, Citations), [Result - Citations]),
    Result == access_to_be_granted_by_the_market_surveillance_authority,
    sort(Citations, [cite(eu_reg_2024_1689_art_77_1), cite(eu_reg_2024_1689_art_77_1a)]).
test(real_world_testing_measure_yields_one_answer) :-
    powers_and_confidentiality_profile_for(testing_measure_serious_incident, Profile),
    findall(Result - Citations, real_world_testing_measure(Profile, date(2026, 8, 2), Result, Citations), [Result - Citations]),
    Result == may_suspend_terminate_or_require_modification,
    sort(Citations, [cite(eu_reg_2024_1689_art_76_3), cite(eu_reg_2024_1689_art_76_3_a), cite(eu_reg_2024_1689_art_76_3_b)]).
test(real_world_testing_measure_on_a_ground_profile) :-
    real_world_testing_measure([attribute(informed_of_a_serious_incident, false), attribute(grounds_that_the_testing_conditions_are_not_met, false)], date(2026, 9, 1), Result, Citations),
    Result == no_measure_under_article_76_3,
    sort(Citations, [cite(eu_reg_2024_1689_art_76_3), cite(eu_reg_2024_1689_art_76_3_a), cite(eu_reg_2024_1689_art_76_3_b)]).
test(real_world_testing_measure_with_grounds_on_a_ground_profile) :-
    real_world_testing_measure([attribute(informed_of_a_serious_incident, false), attribute(grounds_that_the_testing_conditions_are_not_met, true)], date(2026, 9, 1), Result, Citations),
    Result == may_suspend_terminate_or_require_modification,
    sort(Citations, [cite(eu_reg_2024_1689_art_76_3), cite(eu_reg_2024_1689_art_76_3_a), cite(eu_reg_2024_1689_art_76_3_b)]).
test(testing_decision_statement_yields_one_answer) :-
    powers_and_confidentiality_profile_for(decision_challenge_only, Profile),
    findall(Result - Citations, testing_decision_statement(Profile, date(2026, 8, 2), Result, Citations), Answers),
    Answers == [does_not_indicate_the_grounds - [cite(eu_reg_2024_1689_art_76_4)]].
test(testing_decision_statement_on_a_ground_profile) :-
    testing_decision_statement([attribute(decision_indicates_the_grounds, true), attribute(decision_indicates_how_to_challenge_it, true)], date(2026, 9, 1), Result, Citations),
    Result == meets_article_76_4,
    Citations == [cite(eu_reg_2024_1689_art_76_4)].
test(testing_decision_statement_before_application_on_a_ground_profile) :-
    testing_decision_statement([attribute(decision_indicates_the_grounds, false), attribute(decision_indicates_how_to_challenge_it, false)], date(2026, 8, 1), Result, Citations),
    Result == not_applicable_on_date,
    Citations == [cite(eu_reg_2024_1689_art_113)].
test(confidentiality_duty_yields_one_answer) :-
    powers_and_confidentiality_profile_for(confidentiality_day_before_application, Profile),
    findall(Result - Citations, confidentiality_duty(Profile, date(2025, 8, 1), Result, Citations), [Result - Citations]),
    Result == not_applicable_on_date,
    sort(Citations, [cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)]).
test(confidential_disclosure_consultation_yields_one_answer) :-
    powers_and_confidentiality_profile_for(disclosure_consultation_on_classification_day, Profile),
    findall(Result - Citations, confidential_disclosure_consultation(Profile, date(2027, 12, 2), Result, Citations), Answers),
    Answers == [prior_consultation_of_the_originating_authority_and_the_deployer_required - [cite(eu_reg_2024_1689_art_78_3)]].
test(an_absent_platform_designation_is_referred_on) :-
    findall(Result - Basis - Citations, ai_office_competence([attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, false), attribute(high_risk_classification, not_high_risk), attribute(annex_iii_area, not_referred_to_in_annex_iii), attribute(annex_i_product, not_related_to_an_annex_i_product), attribute(provider_category, other_provider), attribute(in_direct_connection_with_the_provision_of_financial_services, false)], date(2026, 9, 1), Result, Basis, Citations), Answers),
    Answers == [needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_75_1_b), cite(designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065)), [resolution(cite(designation_of_a_very_large_online_platform_or_search_engine_under_regulation_2022_2065), not_attempted), inputs_relied_on([part_of_a_designated_very_large_online_platform_or_search_engine - absent, in_direct_connection_with_the_provision_of_financial_services - false])]) - [] - []].
test(pairs_carry_every_present_judgement_of_the_query) :-
    findall(Result - Citations, provider_material_access([attribute(high_risk_classification, high_risk_under_annex_iii), attribute(access_necessary_to_fulfil_the_tasks, true), attribute(reasoned_request_for_source_code_made, true), attribute(source_code_access_necessary_to_assess_conformity, unsure), attribute(verification_on_data_and_documentation_exhausted_or_insufficient, true)], source_code, date(2028, 1, 1), Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(source_code_access_necessary_to_assess_conformity, cite(eu_reg_2024_1689_art_74_13_a)), [inputs_relied_on([access_necessary_to_fulfil_the_tasks - true, source_code_access_necessary_to_assess_conformity - unsure, verification_on_data_and_documentation_exhausted_or_insufficient - true])]) - []].
test(a_missing_classification_is_named_alone) :-
    findall(Result - Citations, provider_material_access([attribute(access_necessary_to_fulfil_the_tasks, true)], documentation_and_data_sets, date(2028, 1, 1), Result, Citations), Answers),
    Answers == [indeterminate([high_risk_classification]) - []].
test(a_settled_value_decides_before_an_unread_key) :-
    findall(Result - Citations, fundamental_rights_body_access([attribute(body_supervises_or_enforces_union_law_protecting_fundamental_rights, true), attribute(information_created_or_maintained_under_this_regulation, true), attribute(access_necessary_for_the_mandate_within_the_jurisdiction, true)], information_or_documentation, date(2026, 9, 1), Result, Citations), [Result - Citations]),
    Result == access_to_be_granted_by_the_market_surveillance_authority,
    sort(Citations, [cite(eu_reg_2024_1689_art_77_1), cite(eu_reg_2024_1689_art_77_1a)]).
test(a_missing_key_is_named_before_an_unsure_judgement) :-
    findall(Result - Citations, confidential_disclosure_consultation([attribute(high_risk_classification, high_risk_under_annex_iii), attribute(annex_iii_area, annex_iii_point_7), attribute(exchanged_on_a_confidential_basis_between_competent_authorities, true), attribute(disclosure_would_jeopardise_public_and_national_security_interests, unsure)], date(2027, 12, 2), Result, Citations), Answers),
    Answers == [indeterminate([used_by_law_enforcement_border_control_immigration_or_asylum_authorities]) - []].
test(an_unsure_judgement_that_matters_goes_to_a_lawyer) :-
    powers_and_confidentiality_profile_for(disclosure_jeopardy_unsure, Profile),
    findall(Result - Citations, confidential_disclosure_consultation(Profile, date(2027, 12, 2), Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(disclosure_would_jeopardise_public_and_national_security_interests, cite(eu_reg_2024_1689_art_78_3)), [inputs_relied_on([disclosure_would_jeopardise_public_and_national_security_interests - unsure])]) - []].
test(the_facade_verdict_carries_a_citation) :-
    powers_and_confidentiality_profile_for(confidentiality_bound_on_application_day, Profile),
    decide_powers_and_confidentiality(query(confidentiality_duty, Profile, none, date(2025, 8, 2)), powers_and_confidentiality_verdict(bound_to_respect_confidentiality_under_article_78_1, [cite(eu_reg_2024_1689_art_78_1)])).
test(final_results_are_table_atoms) :-
    final_result_in_the_table(market_union_body).

final_result_in_the_table(Subject) :-
    powers_and_confidentiality_assess(Subject, powers_and_confidentiality_verdict(Result, _)),
    atom(Result),
    powers_and_confidentiality_status_values(StatusValues),
    member(Result, StatusValues).

final_result_outside_the_table(Subject) :-
    powers_and_confidentiality_assess(Subject, powers_and_confidentiality_verdict(Result, _)),
    atom(Result),
    powers_and_confidentiality_status_values(StatusValues),
    not_member(Result, StatusValues).

test(no_final_result_is_outside_the_table, fail) :-
    final_result_outside_the_table(_).

cp_test_names([ai_office_competence_yields_one_answer, market_surveillance_authority_yields_one_answer, provider_material_access_yields_one_answer, fundamental_rights_body_access_yields_one_answer, real_world_testing_measure_yields_one_answer, real_world_testing_measure_on_a_ground_profile, real_world_testing_measure_with_grounds_on_a_ground_profile, testing_decision_statement_yields_one_answer, testing_decision_statement_on_a_ground_profile, testing_decision_statement_before_application_on_a_ground_profile, confidentiality_duty_yields_one_answer, confidential_disclosure_consultation_yields_one_answer, an_absent_platform_designation_is_referred_on, pairs_carry_every_present_judgement_of_the_query, a_missing_classification_is_named_alone, a_settled_value_decides_before_an_unread_key, a_missing_key_is_named_before_an_unsure_judgement, an_unsure_judgement_that_matters_goes_to_a_lawyer, the_facade_verdict_carries_a_citation, final_results_are_table_atoms]).
cp_test_fail_names([no_final_result_is_outside_the_table]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
