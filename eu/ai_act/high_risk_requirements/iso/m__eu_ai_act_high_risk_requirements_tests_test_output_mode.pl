% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_ai_act_high_risk_requirements_high_risk_requirements, [decide_high_risk_requirements/2, high_risk_requirements_status/2, high_risk_requirements_checklist/2, high_risk_requirement_status/5, documentation_element_status/4]).
:- use_module(m__eu_ai_act_high_risk_requirements_fixtures, [high_risk_requirements_profile_for/2]).

expected(annex_iii_system_on_the_general_date, requirement_applies).
expected(annex_iii_system_the_day_before_the_general_date, not_applicable_on_date).
expected(annex_i_system_on_its_application_date, requirement_applies).
expected(annex_i_system_the_day_before_its_application_date, not_applicable_on_date).
expected(system_classified_under_neither_route, not_a_high_risk_ai_system).
expected(system_classified_under_annex_iii_for_human_oversight, requirement_applies).
expected(point_1_a_system_minimum_logging, requirement_applies).
expected(other_annex_iii_system_minimum_logging, requirement_does_not_apply).
expected(separate_verification_excepted, requirement_does_not_apply).
expected(separate_verification_without_the_disproportionate_view, requirement_applies).
expected(annex_x_component_the_day_before_its_deadline, compliance_required_by_31_december_2030).
expected(annex_x_component_on_its_deadline, requirement_applies).
expected(existing_system_without_significant_changes, existing_system_without_significant_changes_not_covered).
expected(existing_system_with_significant_changes, requirement_applies).
expected(public_authority_system_the_day_before_its_deadline, compliance_required_by_2_august_2030).
expected(public_authority_system_on_its_deadline, requirement_applies).
expected(system_not_training_ai_models, requirement_applies_to_testing_data_sets_only).
expected(system_training_ai_models, requirement_applies).
expected(small_provider_technical_documentation, requirement_applies_and_the_simplified_form_may_be_used).
expected(large_provider_technical_documentation, requirement_applies).
expected(component_of_products_photographs, element_required).
expected(not_a_component_of_products_photographs, element_not_required).
expected(open_element_logging_mechanisms, element_required_subject_to_an_open_condition).
expected(provider_identity_element, element_required).
expected(product_legislation_information, element_required).
expected(no_product_legislation_information, element_not_required).
expected(system_with_nothing_stated, indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii])).
expected(system_with_an_unsure_design_change, needs_legal_review(open_textured(significant_changes_in_design_as_from_the_chapter_iii_date, cite(eu_reg_2024_1689_art_111_2)), [inputs_relied_on([significant_changes_in_design_as_from_the_chapter_iii_date - unsure, intended_to_be_used_by_public_authorities - false])])).
expected(profile_with_a_duplicate_key, input_problems([duplicate_key(provider_is_an_sme_including_a_start_up_or_an_smc)])).

subject_statuses(Subject, Statuses) :-
    high_risk_requirements_profile_for(Subject, Request),
    findall(Status, high_risk_requirements_status(Request, Status), Statuses).

subject_citations(Subject, SortedCitations) :-
    high_risk_requirements_profile_for(Subject, Request),
    decide_high_risk_requirements(Request, high_risk_requirements_verdict(_, Citations)),
    clausal_msort(Citations, SortedCitations).

same_set(Citations, Expected) :-
    clausal_msort(Citations, Sorted),
    clausal_msort(Expected, Sorted).

test(every_subject_reads_out_its_one_expected_status) :-
    findall(Subject - Status, expected(Subject, Status), Expected),
    findall(Subject - Status, (expected(Subject, _), subject_statuses(Subject, [Status])), Expected).
test(annex_x_citations_join_the_requirement_citations) :-
    subject_citations(annex_x_component_the_day_before_its_deadline, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_111_1), cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_14_1)]).
test(public_authority_citations_join_the_requirement_citations) :-
    subject_citations(public_authority_system_the_day_before_its_deadline, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_111_2), cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_9_1)]).
test(annex_i_waiting_cites_point_c_ii_only) :-
    subject_citations(annex_i_system_the_day_before_its_application_date, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_113_c), cite(eu_reg_2024_1689_art_113_c_ii)]).
test(not_covered_cites_article_111_2) :-
    subject_citations(existing_system_without_significant_changes, [cite(eu_reg_2024_1689_art_111_2)]).
test(not_final_answers_carry_no_citation) :-
    subject_citations(system_with_nothing_stated, []),
    subject_citations(system_with_an_unsure_design_change, []),
    subject_citations(profile_with_a_duplicate_key, []).
test(transparency_cites_both_paragraphs) :-
    high_risk_requirements_profile_for(annex_iii_system_on_the_general_date, requirement_query(Profile, _, Day)),
    high_risk_requirement_status(Profile, transparency_and_instructions_for_use, Day, Result, Citations),
    Result == requirement_applies,
    same_set(Citations, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_13_1), cite(eu_reg_2024_1689_art_13_2)]).
test(the_nine_requirements_read_out_in_order) :-
    high_risk_requirements_profile_for(system_training_ai_models, Request),
    high_risk_requirements_checklist(Request, Items),
    findall(Result, member(item(_, Result, _), Items), Results),
    Results == [requirement_applies, requirement_applies, requirement_applies, requirement_applies, requirement_does_not_apply, requirement_applies, requirement_applies, requirement_does_not_apply, requirement_applies].
test(the_element_checklist_has_thirty_seven_rows) :-
    high_risk_requirements_profile_for(provider_identity_element, Request),
    high_risk_requirements_checklist(Request, Items),
    length(Items, 37).
test(article_15_3_reads_out_its_citation) :-
    documentation_element_status([], article_15_3_levels_of_accuracy_and_accuracy_metrics, Result, Citations),
    Result == element_required,
    Citations == [cite(eu_reg_2024_1689_art_15_3)].
test(a_missing_condition_key_reads_out_the_key) :-
    documentation_element_status([], article_13_3_point_c, Result, Citations),
    Result == indeterminate([pre_determined_changes_to_the_system_and_its_performance]),
    Citations == [].

cp_test_names([every_subject_reads_out_its_one_expected_status, annex_x_citations_join_the_requirement_citations, public_authority_citations_join_the_requirement_citations, annex_i_waiting_cites_point_c_ii_only, not_covered_cites_article_111_2, not_final_answers_carry_no_citation, transparency_cites_both_paragraphs, the_nine_requirements_read_out_in_order, the_element_checklist_has_thirty_seven_rows, article_15_3_reads_out_its_citation, a_missing_condition_key_reads_out_the_key]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
