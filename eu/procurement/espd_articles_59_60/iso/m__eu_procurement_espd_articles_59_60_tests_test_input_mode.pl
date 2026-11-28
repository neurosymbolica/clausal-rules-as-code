% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_espd_articles_59_60_espd_articles_59_60, [espd_articles_59_60_status/2, espd_articles_59_60_status_values/1, espd_item_status/5, espd_verdict/4, espd_checklist/2, supporting_documents_position/5, means_of_proof_status/6, requested_means_permission/5]).
:- use_module(m__eu_procurement_espd_articles_59_60_kernel, [espd_articles_59_60_input_problems/2]).
:- use_module(m__eu_procurement_espd_articles_59_60_fixtures, [espd_articles_59_60_profile_for/2]).

test(complete_status_holds_bound) :-
    espd_articles_59_60_profile_for(complete_espd_nothing_optional_applies, Profile),
    espd_articles_59_60_status(Profile, espd_complete).
test(incomplete_verdict_holds_bound) :-
    espd_articles_59_60_profile_for(incomplete_missing_electronic_form, Profile),
    espd_verdict(Profile, espd_incomplete, electronic_form, [cite(eu_dir_2014_24_art_59_2)]).
test(indeterminate_verdict_holds_bound) :-
    espd_articles_59_60_profile_for(unknown_selection_criteria_declaration, Profile),
    espd_verdict(Profile, indeterminate([espd_declares_selection_criteria_met]), selection_criteria_declared, []).
test(item_status_holds_bound) :-
    espd_articles_59_60_profile_for(incomplete_article_65_rules_not_declared, Profile),
    espd_item_status(Profile, article_65_rules_declared, not_contained, [item_not_contained], [cite(eu_dir_2014_24_art_59_1), cite(eu_dir_2014_24_art_59_1_c), cite(eu_dir_2014_24_art_59_1_subparas_2_to_5)]).
test(pre_award_duty_holds_bound) :-
    espd_articles_59_60_profile_for(pre_award_successful_tenderer, Profile),
    supporting_documents_position(Profile, before_award, shall_be_required, [pre_award_duty_for_successful_tenderer], [cite(eu_dir_2014_24_art_59_4), cite(eu_dir_2014_24_art_59_5)]).
test(sufficient_extract_holds_bound) :-
    espd_articles_59_60_profile_for(register_extract_home_country, Profile),
    means_of_proof_status(Profile, no_article_57_1_ground, extract_from_relevant_register, shall_be_accepted_as_sufficient, [sufficient_under_article_60_2], [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_2), cite(eu_dir_2014_24_art_60_2_a), cite(eu_dir_2014_24_art_60_2_subparas_2_and_3)]).
test(permission_holds_bound) :-
    requested_means_permission(technical_and_professional_ability, annex_xii_part_ii_means, may_require, [means_referred_to_in_article_60], [cite(eu_dir_2014_24_art_60_1), cite(eu_dir_2014_24_art_60_4), cite(eu_dir_2014_24_annex_12_part_2)]).
test(well_formed_profile_has_no_problem) :-
    espd_articles_59_60_profile_for(other_document_reason_unsure, Profile),
    espd_articles_59_60_input_problems(Profile, []).
test(empty_profile_has_no_problem) :-
    espd_articles_59_60_input_problems([], []).
test(unbound_profile_is_wrong_type) :-
    espd_articles_59_60_input_problems(_, [wrong_type(profile)]).
test(partial_list_is_wrong_type) :-
    espd_articles_59_60_input_problems([attribute(espd_uses_standard_form, true)|_], [wrong_type(profile)]).
test(non_list_is_wrong_type) :-
    espd_articles_59_60_input_problems(profile_text, [wrong_type(profile)]).
test(non_attribute_element_is_wrong_type_alone) :-
    espd_articles_59_60_input_problems([attribute(other_fact, true), espd_uses_standard_form], [wrong_type(profile)]).
test(unbound_element_is_wrong_type) :-
    espd_articles_59_60_input_problems([attribute(espd_uses_standard_form, true), _], [wrong_type(profile)]).
test(unsure_on_crisp_key_is_wrong_type) :-
    espd_articles_59_60_input_problems([attribute(espd_uses_standard_form, unsure)], [wrong_type(espd_uses_standard_form)]).
test(unsure_on_judgement_key_is_well_formed) :-
    espd_articles_59_60_input_problems([attribute(authority_considers_document_appropriate, unsure)], []).
test(unbound_value_is_wrong_type) :-
    espd_articles_59_60_input_problems([attribute(oath_provided_for_in_country, _)], [wrong_type(oath_provided_for_in_country)]).
test(duplicate_key_is_named_once_without_wrong_type) :-
    espd_articles_59_60_input_problems([attribute(espd_uses_standard_form, true), attribute(espd_uses_standard_form, maybe), attribute(espd_uses_standard_form, false)], [duplicate_key(espd_uses_standard_form)]).
test(numeric_key_is_unknown_as_given) :-
    espd_articles_59_60_input_problems([attribute(42, true)], [unknown_key(42)]).
test(unbound_key_is_unknown_as_given) :-
    espd_articles_59_60_input_problems([attribute(GivenKey, true)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == GivenKey.
test(problems_follow_contract_order_then_unknown_keys) :-
    espd_articles_59_60_input_problems([attribute(other_fact, true), attribute(authority_considers_document_appropriate, maybe), attribute(other_fact, false), attribute(espd_is_updated_self_declaration, unsure), attribute(second_fact, true)], [wrong_type(espd_is_updated_self_declaration), wrong_type(authority_considers_document_appropriate), unknown_key(other_fact), unknown_key(second_fact)]).
test(item_query_adds_argument_problem_after_profile_problems) :-
    espd_item_status([attribute(other_fact, true)], bogus_item, input_problems([unknown_key(other_fact), wrong_type(item)]), [], []).
test(stage_query_rejects_unknown_stage) :-
    supporting_documents_position([], after_award, input_problems([wrong_type(stage)]), [], []).
test(means_query_rejects_unknown_purpose_and_means) :-
    means_of_proof_status([], bogus_purpose, bogus_means, input_problems([wrong_type(purpose), wrong_type(means)]), [], []).
test(checklist_with_problems_is_input_problems_alone) :-
    espd_checklist([attribute(espd_in_electronic_form, yes)], input_problems([wrong_type(espd_in_electronic_form)])).
test(verdict_with_problems_names_no_item) :-
    espd_verdict(profile_text, input_problems([wrong_type(profile)]), no_item, []).

test(every_other_bound_status_is_rejected, fail) :-
    espd_articles_59_60_profile_for(complete_espd_nothing_optional_applies, Profile),
    espd_articles_59_60_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, espd_complete),
    espd_articles_59_60_status(Profile, Other).

cp_test_names([complete_status_holds_bound, incomplete_verdict_holds_bound, indeterminate_verdict_holds_bound, item_status_holds_bound, pre_award_duty_holds_bound, sufficient_extract_holds_bound, permission_holds_bound, well_formed_profile_has_no_problem, empty_profile_has_no_problem, unbound_profile_is_wrong_type, partial_list_is_wrong_type, non_list_is_wrong_type, non_attribute_element_is_wrong_type_alone, unbound_element_is_wrong_type, unsure_on_crisp_key_is_wrong_type, unsure_on_judgement_key_is_well_formed, unbound_value_is_wrong_type, duplicate_key_is_named_once_without_wrong_type, numeric_key_is_unknown_as_given, unbound_key_is_unknown_as_given, problems_follow_contract_order_then_unknown_keys, item_query_adds_argument_problem_after_profile_problems, stage_query_rejects_unknown_stage, means_query_rejects_unknown_purpose_and_means, checklist_with_problems_is_input_problems_alone, verdict_with_problems_names_no_item]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
