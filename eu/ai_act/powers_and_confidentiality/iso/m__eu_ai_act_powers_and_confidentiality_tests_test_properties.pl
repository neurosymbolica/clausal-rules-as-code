% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_subject/1, powers_and_confidentiality_assess/2]).

subject_verdict_count(Subject, Count) :-
    findall(Verdict, powers_and_confidentiality_assess(Subject, Verdict), Verdicts),
    length(Verdicts, Count).

test(totality_every_subject_classifies) :-
    findall(Subject, powers_and_confidentiality_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, (powers_and_confidentiality_subject(Subject), powers_and_confidentiality_assess(Subject, _)), Classified),
    sort(Classified, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject, powers_and_confidentiality_subject(Subject), Subjects),
    length(Subjects, Total),
    Total > 0,
    findall(Subject, (powers_and_confidentiality_subject(Subject), subject_verdict_count(Subject, 1)), Single),
    length(Single, Total).
test(the_fixture_table_covers_every_subject) :-
    findall(Subject, powers_and_confidentiality_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, expected_result(Subject, _), Expected),
    sort(Expected, SubjectSet).
test(every_subject_gets_its_expected_result) :-
    findall(Subject, expected_result(Subject, _), Expected),
    length(Expected, Total),
    findall(Subject, matching_subject(Subject), Matching),
    length(Matching, Total).
test(every_verdict_has_the_shape_of_its_status) :-
    findall(Subject, powers_and_confidentiality_subject(Subject), Subjects),
    length(Subjects, Total),
    findall(Subject, (powers_and_confidentiality_assess(Subject, Verdict), verdict_shape_holds(Verdict)), Shaped),
    length(Shaped, Total).
test(a_not_final_status_is_a_compound) :-
    powers_and_confidentiality_assess(confidentiality_missing_obtained, powers_and_confidentiality_verdict(indeterminate([obtained_in_carrying_out_its_tasks_and_activities]), [])).

expected_result(ai_office_before_application, not_applicable_on_date).
expected_result(ai_office_point_a_on_application_day, ai_office_exclusively_competent_under_article_75_1_a).
expected_result(ai_office_other_deployer, ai_office_not_competent_for_this_deployer).
expected_result(ai_office_annex_i_product_exception, ai_office_not_exclusively_competent).
expected_result(ai_office_point_two_exception, ai_office_not_exclusively_competent).
expected_result(ai_office_law_enforcement_provider_exception, ai_office_not_exclusively_competent).
expected_result(ai_office_administration_of_justice_exception, ai_office_not_exclusively_competent).
expected_result(ai_office_financial_exception_on_classification_day, ai_office_not_exclusively_competent).
expected_result(ai_office_financial_exception_day_before_classification, ai_office_exclusively_competent_under_article_75_1_a).
expected_result(ai_office_platform_point_b, ai_office_exclusively_competent_under_article_75_1_b).
expected_result(ai_office_no_point_met, ai_office_not_exclusively_competent).
expected_result(ai_office_both_points_label_a, ai_office_exclusively_competent_under_article_75_1_a).
expected_result(market_before_application, not_applicable_on_date).
expected_result(market_default_national_authority, national_market_surveillance_authority).
expected_result(market_court_of_justice, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity).
expected_result(market_union_body, european_data_protection_supervisor).
expected_result(market_data_protection_on_classification_day, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680).
expected_result(market_data_protection_day_before_classification, national_market_surveillance_authority).
expected_result(market_point_one_other_use, national_market_surveillance_authority).
expected_result(market_financial_identified, authority_identified_by_the_member_state_under_article_74_7).
expected_result(market_financial_supervisor, national_financial_supervisory_authority).
expected_result(market_financial_not_in_direct_connection, national_market_surveillance_authority).
expected_result(market_section_a_designated, authority_designated_by_the_member_state_under_article_74_3).
expected_result(market_section_a_day_before_classification, national_market_surveillance_authority).
expected_result(market_sectoral_authority, sectoral_market_surveillance_authority_under_annex_i_section_a).
expected_result(market_designation_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_74_3), cite(member_state_designation_of_a_market_surveillance_authority_under_article_74_3)), [resolution(cite(member_state_designation_of_a_market_surveillance_authority_under_article_74_3), not_attempted), inputs_relied_on([in_direct_connection_with_the_provision_of_financial_services - false, member_state_designated_another_authority_under_article_74_3 - absent])])).
expected_result(material_documentation_on_classification_day, full_access_to_be_granted_by_the_provider).
expected_result(material_documentation_day_before_classification, not_applicable_on_date).
expected_result(material_documentation_not_necessary, no_access_right_under_article_74_12).
expected_result(material_source_code_granted, source_code_access_to_be_granted).
expected_result(material_source_code_not_exhausted, no_source_code_access_under_article_74_13).
expected_result(material_not_high_risk_on_application_day, not_a_high_risk_ai_system).
expected_result(material_not_high_risk_day_before_application, not_applicable_on_date).
expected_result(material_annex_i_day_before_classification, not_applicable_on_date).
expected_result(material_annex_i_on_classification_day, full_access_to_be_granted_by_the_provider).
expected_result(rights_information_on_application_day, access_to_be_granted_by_the_market_surveillance_authority).
expected_result(rights_information_day_before_application, not_applicable_on_date).
expected_result(rights_not_a_body, not_a_body_under_article_77_1).
expected_result(rights_information_not_necessary, no_access_right_under_article_77_1).
expected_result(rights_testing_on_classification_day, testing_to_be_organised_by_the_market_surveillance_authority).
expected_result(rights_testing_day_before_classification, not_applicable_on_date).
expected_result(rights_testing_documentation_sufficient, no_testing_duty_under_article_77_3).
expected_result(rights_testing_not_high_risk, not_a_high_risk_ai_system).
expected_result(rights_testing_annex_i_day_before_classification, not_applicable_on_date).
expected_result(testing_measure_serious_incident, may_suspend_terminate_or_require_modification).
expected_result(testing_measure_day_before_application, not_applicable_on_date).
expected_result(testing_measure_no_ground, no_measure_under_article_76_3).
expected_result(testing_measure_grounds_unsure, needs_legal_review(open_textured(grounds_that_the_testing_conditions_are_not_met, cite(eu_reg_2024_1689_art_76_3)), [inputs_relied_on([grounds_that_the_testing_conditions_are_not_met - unsure])])).
expected_result(decision_meets_article_76_4, meets_article_76_4).
expected_result(decision_day_before_application, not_applicable_on_date).
expected_result(decision_grounds_only, does_not_indicate_how_to_challenge_it).
expected_result(decision_challenge_only, does_not_indicate_the_grounds).
expected_result(decision_neither, indicates_neither_the_grounds_nor_how_to_challenge_it).
expected_result(confidentiality_bound_on_application_day, bound_to_respect_confidentiality_under_article_78_1).
expected_result(confidentiality_day_before_application, not_applicable_on_date).
expected_result(confidentiality_not_obtained_in_tasks, not_bound_by_article_78_1).
expected_result(confidentiality_missing_obtained, indeterminate([obtained_in_carrying_out_its_tasks_and_activities])).
expected_result(disclosure_consultation_on_classification_day, prior_consultation_of_the_originating_authority_and_the_deployer_required).
expected_result(disclosure_day_before_classification, not_applicable_on_date).
expected_result(disclosure_no_jeopardy, no_prior_consultation_required_under_article_78_3).
expected_result(disclosure_not_exchanged, no_prior_consultation_required_under_article_78_3).
expected_result(disclosure_point_eight_not_listed, no_prior_consultation_required_under_article_78_3).
expected_result(disclosure_jeopardy_unsure, needs_legal_review(open_textured(disclosure_would_jeopardise_public_and_national_security_interests, cite(eu_reg_2024_1689_art_78_3)), [inputs_relied_on([disclosure_would_jeopardise_public_and_national_security_interests - unsure])])).
expected_result(disclosure_before_article_78, not_applicable_on_date).
expected_result(input_problems_not_an_attribute_list, input_problems([wrong_type(profile)])).
expected_result(input_problems_unknown_key, input_problems([unknown_key(no_such_key)])).
expected_result(input_problems_impossible_date, input_problems([wrong_type(assessment_date)])).

matching_subject(Subject) :-
    expected_result(Subject, Expected),
    powers_and_confidentiality_assess(Subject, powers_and_confidentiality_verdict(Actual, _)),
    Actual == Expected.

mismatching_subject(Subject) :-
    expected_result(Subject, Expected),
    powers_and_confidentiality_assess(Subject, powers_and_confidentiality_verdict(Actual, _)),
    dif(Actual, Expected).

test(no_subject_gets_another_result, fail) :-
    mismatching_subject(_).
test(a_not_final_status_carries_no_citation, fail) :-
    powers_and_confidentiality_assess(confidentiality_missing_obtained, powers_and_confidentiality_verdict(_, [_|_])).

verdict_shape_holds(powers_and_confidentiality_verdict(Result, [FirstCitation|OtherCitations])) :-
    atom(Result),
    sort([FirstCitation|OtherCitations], Sorted),
    length([FirstCitation|OtherCitations], Count),
    length(Sorted, Count).
verdict_shape_holds(powers_and_confidentiality_verdict(Result, [])) :-
    compound(Result).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, the_fixture_table_covers_every_subject, every_subject_gets_its_expected_result, every_verdict_has_the_shape_of_its_status, a_not_final_status_is_a_compound]).
cp_test_fail_names([no_subject_gets_another_result, a_not_final_status_carries_no_citation]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
