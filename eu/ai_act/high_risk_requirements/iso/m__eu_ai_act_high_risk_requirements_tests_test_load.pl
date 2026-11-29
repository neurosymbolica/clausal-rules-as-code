% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_high_risk_requirements_kernel, [high_risk_requirements_input_problems/2, real_calendar_day/1, day_before/2, day_on_or_after/2]).
:- use_module(m__eu_ai_act_high_risk_requirements_citations, [citation/2, implements/1, citation_vocabulary/1, referral_row/4]).

test(the_verdict_term_carries_status_and_citations) :-
    Verdict = high_risk_requirements_verdict(requirement_applies, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_9_1)]),
    Verdict = high_risk_requirements_verdict(Status, Citations),
    Status == requirement_applies,
    Citations == [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_9_1)].
test(the_indeterminate_status_names_one_key) :-
    Status = indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii]),
    Status = indeterminate([Key]),
    Key == system_is_a_high_risk_ai_system_listed_in_annex_iii.
test(the_referral_status_destructures) :-
    Status = needs_legal_review(open_textured(intended_to_be_used_by_public_authorities, cite(eu_reg_2024_1689_art_111_2)), [inputs_relied_on([intended_to_be_used_by_public_authorities - unsure])]),
    Status = needs_legal_review(open_textured(Judgement, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Judgement == intended_to_be_used_by_public_authorities,
    CitationKey == eu_reg_2024_1689_art_111_2,
    Pairs == [intended_to_be_used_by_public_authorities - unsure].
test(the_input_problems_status_destructures) :-
    Status = input_problems([wrong_type(requirement), wrong_type(assessment_date)]),
    Status = input_problems(Problems),
    Problems == [wrong_type(requirement), wrong_type(assessment_date)].
test(the_requirement_result_atoms_are_distinct) :-
    dif(not_applicable_on_date, not_a_high_risk_ai_system),
    dif(not_a_high_risk_ai_system, requirement_does_not_apply),
    dif(requirement_does_not_apply, compliance_required_by_31_december_2030),
    dif(compliance_required_by_31_december_2030, existing_system_without_significant_changes_not_covered),
    dif(existing_system_without_significant_changes_not_covered, compliance_required_by_2_august_2030),
    dif(compliance_required_by_2_august_2030, requirement_applies_to_testing_data_sets_only),
    dif(requirement_applies_to_testing_data_sets_only, requirement_applies_and_the_simplified_form_may_be_used),
    dif(requirement_applies_and_the_simplified_form_may_be_used, requirement_applies),
    dif(requirement_applies, not_applicable_on_date).
test(the_element_result_atoms_are_distinct) :-
    dif(element_not_required, element_required_subject_to_an_open_condition),
    dif(element_required_subject_to_an_open_condition, element_required),
    dif(element_required, element_not_required).
test(the_nine_result_atoms_are_nine) :-
    sort([not_applicable_on_date, not_a_high_risk_ai_system, requirement_does_not_apply, compliance_required_by_31_december_2030, existing_system_without_significant_changes_not_covered, compliance_required_by_2_august_2030, requirement_applies_to_testing_data_sets_only, requirement_applies_and_the_simplified_form_may_be_used, requirement_applies], Atoms),
    length(Atoms, 9).
test(the_article_8_1_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_8_1, _Record).
test(the_article_111_2_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_111_2, _Record).
test(the_annex_iv_point_1_a_citation_is_recorded) :-
    implements(eu_reg_2024_1689_annex_iv_1_a).
test(the_vocabulary_holds_the_article_10_6_key) :-
    citation_vocabulary(eu_reg_2024_1689_art_10_6).
test(the_referral_rows_cite_article_111_2) :-
    findall(Judgement - CitationKey, referral_row(high_risk_requirement_status/5, Judgement, CitationKey, _Inputs), Rows),
    Rows == [significant_changes_in_design_as_from_the_chapter_iii_date - eu_reg_2024_1689_art_111_2, intended_to_be_used_by_public_authorities - eu_reg_2024_1689_art_111_2].
test(an_empty_profile_has_no_problem) :-
    findall(Problems, high_risk_requirements_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    high_risk_requirements_input_problems([attribute(system_is_a_high_risk_ai_system_listed_in_annex_iii, true), attribute(intended_to_be_used_by_public_authorities, unsure)], Problems),
    Problems == [].
test(a_crisp_key_given_unsure_is_a_wrong_type) :-
    high_risk_requirements_input_problems([attribute(system_is_a_component_of_products, unsure)], Problems),
    Problems == [wrong_type(system_is_a_component_of_products)].
test(an_unknown_key_comes_after_the_contract_keys) :-
    high_risk_requirements_input_problems([attribute(colour, red), attribute(system_is_a_high_risk_ai_system_listed_in_annex_iii, maybe)], Problems),
    Problems == [wrong_type(system_is_a_high_risk_ai_system_listed_in_annex_iii), unknown_key(colour)].
test(a_repeated_key_is_a_duplicate_not_a_wrong_type) :-
    high_risk_requirements_input_problems([attribute(related_to_a_product_covered_by_annex_i_section_a, true), attribute(related_to_a_product_covered_by_annex_i_section_a, nonsense)], Problems),
    Problems == [duplicate_key(related_to_a_product_covered_by_annex_i_section_a)].
test(a_term_that_is_not_an_attribute_list_is_a_wrong_type) :-
    high_risk_requirements_input_problems([pair(a, b)], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_a_wrong_type) :-
    high_risk_requirements_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(the_annex_iii_date_is_a_real_day) :-
    real_calendar_day(date(2027, 12, 2)).
test(a_leap_day_is_a_real_day) :-
    real_calendar_day(date(2028, 2, 29)).
test(the_day_before_the_annex_iii_date_is_before_it) :-
    day_before(date(2027, 12, 1), date(2027, 12, 2)).
test(the_annex_iii_date_is_on_or_after_itself) :-
    day_on_or_after(date(2027, 12, 2), date(2027, 12, 2)).

test(the_deleted_article_10_5_is_not_recorded, fail) :-
    citation(eu_reg_2024_1689_art_10_5, _Record).
test(the_twenty_ninth_of_february_2027_is_not_a_real_day, fail) :-
    real_calendar_day(date(2027, 2, 29)).
test(the_annex_iii_date_is_not_before_itself, fail) :-
    day_before(date(2027, 12, 2), date(2027, 12, 2)).

cp_test_names([the_verdict_term_carries_status_and_citations, the_indeterminate_status_names_one_key, the_referral_status_destructures, the_input_problems_status_destructures, the_requirement_result_atoms_are_distinct, the_element_result_atoms_are_distinct, the_nine_result_atoms_are_nine, the_article_8_1_citation_is_recorded, the_article_111_2_citation_is_recorded, the_annex_iv_point_1_a_citation_is_recorded, the_vocabulary_holds_the_article_10_6_key, the_referral_rows_cite_article_111_2, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_crisp_key_given_unsure_is_a_wrong_type, an_unknown_key_comes_after_the_contract_keys, a_repeated_key_is_a_duplicate_not_a_wrong_type, a_term_that_is_not_an_attribute_list_is_a_wrong_type, an_unbound_profile_is_a_wrong_type, the_annex_iii_date_is_a_real_day, a_leap_day_is_a_real_day, the_day_before_the_annex_iii_date_is_before_it, the_annex_iii_date_is_on_or_after_itself]).
cp_test_fail_names([the_deleted_article_10_5_is_not_recorded, the_twenty_ninth_of_february_2027_is_not_a_real_day, the_annex_iii_date_is_not_before_itself]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
