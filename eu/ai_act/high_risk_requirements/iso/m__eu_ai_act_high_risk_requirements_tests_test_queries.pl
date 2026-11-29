% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_high_risk_requirements_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_ai_act_high_risk_requirements_queries, [high_risk_requirements_profile_keys/1, high_risk_requirements_what_if/4, high_risk_requirements_obligations/2, high_risk_requirements_deadline/3]).
:- use_module(m__eu_ai_act_high_risk_requirements_kernel, [high_risk_requirements_input_problems/2]).
:- use_module(m__eu_ai_act_high_risk_requirements_fixtures, [high_risk_requirements_profile_for/2]).

same_set(Citations, Expected) :-
    clausal_msort(Citations, Sorted),
    clausal_msort(Expected, Sorted).

test(profile_keys_are_the_contract_keys) :-
    high_risk_requirements_profile_keys(ProfileKeys),
    ProfileKeys == [system_is_a_high_risk_ai_system_listed_in_annex_iii, system_is_a_high_risk_ai_system_under_article_6_1_and_annex_i, system_listed_under_point_1_a_of_annex_iii, used_for_the_purposes_of_law_enforcement_migration_border_control_or_asylum, union_or_national_law_considers_the_separate_verification_disproportionate, uses_techniques_involving_the_training_of_ai_models_with_data, provider_is_an_sme_including_a_start_up_or_an_smc, component_of_an_annex_x_large_scale_it_system_placed_on_the_market_or_put_into_service_before_2_august_2027, placed_on_the_market_or_put_into_service_before_the_chapter_iii_date, significant_changes_in_design_as_from_the_chapter_iii_date, intended_to_be_used_by_public_authorities, system_is_a_component_of_products, pre_determined_changes_to_the_system_and_its_performance, related_to_a_product_covered_by_annex_i_section_a].
test(the_input_check_is_served_by_the_query_layer) :-
    high_risk_requirements_input_problems([attribute(foreign_key, true)], [unknown_key(foreign_key)]).
test(what_if_a_point_1_a_system_needs_the_minimum_logging) :-
    high_risk_requirements_profile_for(other_annex_iii_system_minimum_logging, Request),
    high_risk_requirements_what_if(Request, system_listed_under_point_1_a_of_annex_iii, true, requirement_applies).
test(what_if_the_design_changed_the_existing_system_is_covered) :-
    high_risk_requirements_profile_for(existing_system_without_significant_changes, Request),
    high_risk_requirements_what_if(Request, significant_changes_in_design_as_from_the_chapter_iii_date, true, requirement_applies).
test(what_if_the_unsure_judgement_is_settled) :-
    high_risk_requirements_profile_for(system_with_an_unsure_design_change, Request),
    high_risk_requirements_what_if(Request, significant_changes_in_design_as_from_the_chapter_iii_date, false, existing_system_without_significant_changes_not_covered).
test(what_if_the_classification_is_stated_another_key_is_asked) :-
    high_risk_requirements_profile_for(system_with_nothing_stated, Request),
    high_risk_requirements_what_if(Request, system_is_a_high_risk_ai_system_listed_in_annex_iii, true, indeterminate([NextKey])),
    dif(NextKey, system_is_a_high_risk_ai_system_listed_in_annex_iii).
test(what_if_a_crisp_key_is_unsure_it_is_an_input_problem) :-
    high_risk_requirements_profile_for(system_training_ai_models, Request),
    high_risk_requirements_what_if(Request, uses_techniques_involving_the_training_of_ai_models_with_data, unsure, input_problems([wrong_type(uses_techniques_involving_the_training_of_ai_models_with_data)])).
test(what_if_on_a_malformed_profile_keeps_the_problem) :-
    high_risk_requirements_what_if(requirement_query(not_a_list, risk_management_system, date(2028, 1, 1)), system_is_a_high_risk_ai_system_listed_in_annex_iii, true, input_problems([wrong_type(profile)])).
test(what_if_an_element_condition_holds) :-
    high_risk_requirements_profile_for(not_a_component_of_products_photographs, Request),
    high_risk_requirements_what_if(Request, system_is_a_component_of_products, true, element_required).
test(the_obligations_of_a_plain_annex_iii_system) :-
    high_risk_requirements_profile_for(system_training_ai_models, Request),
    high_risk_requirements_obligations(Request, Obligations),
    findall(Requirement, member(obligation(Requirement, _, _), Obligations), Requirements),
    Requirements == [risk_management_system, data_and_data_governance, technical_documentation, record_keeping, transparency_and_instructions_for_use, human_oversight, accuracy_robustness_and_cybersecurity].
test(every_obligation_carries_its_citations) :-
    high_risk_requirements_profile_for(system_training_ai_models, Request),
    high_risk_requirements_obligations(Request, Obligations),
    member(obligation(human_oversight, requirement_applies, Citations), Obligations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_14_1)]).
test(nothing_is_owed_before_the_general_date) :-
    high_risk_requirements_profile_for(annex_iii_system_the_day_before_the_general_date, Request),
    high_risk_requirements_obligations(Request, []).
test(the_elements_owed_on_an_empty_profile) :-
    high_risk_requirements_obligations(element_query([], annex_iv_point_1_a), Obligations),
    length(Obligations, 33).
test(an_annex_x_component_is_due_by_31_december_2030) :-
    high_risk_requirements_profile_for(annex_x_component_the_day_before_its_deadline, Request),
    high_risk_requirements_deadline(Request, date(2030, 12, 31), Citations),
    member(cite(eu_reg_2024_1689_art_111_1), Citations).
test(a_public_authority_system_is_due_by_2_august_2030) :-
    high_risk_requirements_profile_for(public_authority_system_the_day_before_its_deadline, Request),
    high_risk_requirements_deadline(Request, date(2030, 8, 2), _).
test(an_annex_iii_system_waits_for_2_december_2027) :-
    high_risk_requirements_profile_for(annex_iii_system_the_day_before_the_general_date, Request),
    high_risk_requirements_deadline(Request, date(2027, 12, 2), _).
test(an_annex_i_system_waits_for_2_august_2028) :-
    high_risk_requirements_profile_for(annex_i_system_the_day_before_its_application_date, Request),
    high_risk_requirements_deadline(Request, date(2028, 8, 2), _).
test(a_requirement_that_applies_has_no_deadline) :-
    high_risk_requirements_profile_for(annex_iii_system_on_the_general_date, Request),
    high_risk_requirements_deadline(Request, no_deadline, Citations),
    same_set(Citations, [cite(eu_reg_2024_1689_art_8_1), cite(eu_reg_2024_1689_art_9_1)]).
test(a_missing_key_passes_through_the_deadline) :-
    high_risk_requirements_profile_for(system_with_nothing_stated, Request),
    high_risk_requirements_deadline(Request, indeterminate([system_is_a_high_risk_ai_system_listed_in_annex_iii]), []).
test(a_deadline_is_answered_once) :-
    high_risk_requirements_profile_for(annex_x_component_the_day_before_its_deadline, Request),
    findall(Deadline, high_risk_requirements_deadline(Request, Deadline, _), [_]).

test(a_requirement_that_does_not_apply_is_not_an_obligation, fail) :-
    high_risk_requirements_profile_for(system_training_ai_models, Request),
    high_risk_requirements_obligations(Request, Obligations),
    member(obligation(minimum_logging_capabilities_for_point_1_a_systems, _, _), Obligations).
test(an_element_with_an_unknown_condition_is_not_surfaced, fail) :-
    high_risk_requirements_obligations(element_query([], annex_iv_point_1_a), Obligations),
    member(obligation(annex_iv_point_1_f, _, _), Obligations).

cp_test_names([profile_keys_are_the_contract_keys, the_input_check_is_served_by_the_query_layer, what_if_a_point_1_a_system_needs_the_minimum_logging, what_if_the_design_changed_the_existing_system_is_covered, what_if_the_unsure_judgement_is_settled, what_if_the_classification_is_stated_another_key_is_asked, what_if_a_crisp_key_is_unsure_it_is_an_input_problem, what_if_on_a_malformed_profile_keeps_the_problem, what_if_an_element_condition_holds, the_obligations_of_a_plain_annex_iii_system, every_obligation_carries_its_citations, nothing_is_owed_before_the_general_date, the_elements_owed_on_an_empty_profile, an_annex_x_component_is_due_by_31_december_2030, a_public_authority_system_is_due_by_2_august_2030, an_annex_iii_system_waits_for_2_december_2027, an_annex_i_system_waits_for_2_august_2028, a_requirement_that_applies_has_no_deadline, a_missing_key_passes_through_the_deadline, a_deadline_is_answered_once]).
cp_test_fail_names([a_requirement_that_does_not_apply_is_not_an_obligation, an_element_with_an_unknown_condition_is_not_surfaced]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
