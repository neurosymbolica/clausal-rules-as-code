% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_espd_articles_59_60_espd_articles_59_60, [espd_articles_59_60_status/2, espd_articles_59_60_status_values/1, espd_item_status/5, espd_verdict/4, supporting_documents_position/5, means_of_proof_status/6, requested_means_permission/5]).
:- use_module(m__eu_procurement_espd_articles_59_60_fixtures, [espd_articles_59_60_profile_for/2]).

test(the_status_table_holds_both_verdicts) :-
    espd_articles_59_60_status_values(StatusValues),
    StatusValues == [espd_complete, espd_incomplete].
test(all_items_applicable_is_complete) :-
    espd_articles_59_60_profile_for(complete_espd_all_items_applicable, Profile),
    espd_articles_59_60_status(Profile, espd_complete).
test(missing_electronic_form_is_incomplete) :-
    espd_articles_59_60_profile_for(incomplete_missing_electronic_form, Profile),
    espd_articles_59_60_status(Profile, espd_incomplete).
test(article_65_rules_set_but_not_declared_is_incomplete) :-
    espd_articles_59_60_profile_for(incomplete_article_65_rules_not_declared, Profile),
    espd_verdict(Profile, espd_incomplete, article_65_rules_declared, _).
test(article_65_rules_not_set_is_complete) :-
    espd_articles_59_60_profile_for(complete_article_65_rules_not_set, Profile),
    espd_verdict(Profile, espd_complete, no_item, []).
test(relied_on_item_not_contained_where_relied_on) :-
    espd_articles_59_60_profile_for(incomplete_missing_relied_on_entity_information, Profile),
    espd_item_status(Profile, relied_on_entity_information, not_contained, [item_not_contained], _).
test(relied_on_item_not_applicable_without_reliance) :-
    espd_articles_59_60_profile_for(complete_no_reliance_entity_information_missing, Profile),
    espd_item_status(Profile, relied_on_entity_information, not_applicable, [no_reliance_on_other_entities], _).
test(later_item_key_is_asked_first) :-
    espd_articles_59_60_profile_for(unknown_article_65_both_absent_later_item_absent, Profile),
    espd_verdict(Profile, indeterminate([espd_uses_standard_form]), standard_form, []).
test(article_65_key_is_asked_when_alone) :-
    espd_articles_59_60_profile_for(unknown_article_65_both_absent_only, Profile),
    espd_verdict(Profile, indeterminate([article_65_rules_set]), article_65_rules_declared, []).
test(missing_selection_declaration_is_asked) :-
    espd_articles_59_60_profile_for(unknown_selection_criteria_declaration, Profile),
    espd_verdict(Profile, indeterminate([espd_declares_selection_criteria_met]), selection_criteria_declared, []).
test(successful_tenderer_shall_be_required) :-
    espd_articles_59_60_profile_for(pre_award_successful_tenderer, Profile),
    supporting_documents_position(Profile, before_award, shall_be_required, [pre_award_duty_for_successful_tenderer], _).
test(call_off_may_be_requested) :-
    espd_articles_59_60_profile_for(pre_award_framework_call_off, Profile),
    supporting_documents_position(Profile, before_award, may_be_requested, [framework_call_off_exception], _).
test(unsuccessful_tenderer_may_be_requested) :-
    espd_articles_59_60_profile_for(pre_award_unsuccessful_tenderer, Profile),
    supporting_documents_position(Profile, before_award, may_be_requested, [may_ask_where_necessary], _).
test(successful_tenderer_during_procedure_may_be_requested) :-
    espd_articles_59_60_profile_for(pre_award_successful_tenderer, Profile),
    supporting_documents_position(Profile, during_procedure, may_be_requested, [may_ask_where_necessary], _).
test(already_possessed_shall_not_be_required) :-
    espd_articles_59_60_profile_for(documents_already_possessed, Profile),
    supporting_documents_position(Profile, before_award, shall_not_be_required, [already_possessed_by_awarding_authority], _).
test(free_database_shall_not_be_required) :-
    supporting_documents_position([attribute(documents_obtainable_from_free_national_database, true)], before_award, shall_not_be_required, [obtainable_from_free_national_database], [cite(eu_dir_2014_24_art_59_4), cite(eu_dir_2014_24_art_59_5)]).
test(no_free_database_unknown_possession_is_asked) :-
    supporting_documents_position([attribute(documents_obtainable_from_free_national_database, false)], before_award, indeterminate([awarding_authority_already_possesses_documents]), [], []).
test(home_country_extract_is_sufficient) :-
    espd_articles_59_60_profile_for(register_extract_home_country, Profile),
    means_of_proof_status(Profile, no_article_57_1_ground, extract_from_relevant_register, shall_be_accepted_as_sufficient, [sufficient_under_article_60_2], _).
test(foreign_extract_is_not_a_means) :-
    espd_articles_59_60_profile_for(register_extract_foreign_country, Profile),
    means_of_proof_status(Profile, no_article_57_1_ground, extract_from_relevant_register, not_a_means_under_article_60, [not_issued_in_country_of_origin_or_establishment], _).
test(equivalent_document_without_extract_is_sufficient) :-
    espd_articles_59_60_profile_for(equivalent_document_no_register_extract, Profile),
    means_of_proof_status(Profile, no_article_57_1_ground, equivalent_document_from_competent_authority, shall_be_accepted_as_sufficient, [sufficient_under_article_60_2], _).
test(equivalent_document_with_extract_is_not_a_means) :-
    espd_articles_59_60_profile_for(equivalent_document_register_extract_available, Profile),
    means_of_proof_status(Profile, no_article_57_1_ground, equivalent_document_from_competent_authority, not_a_means_under_article_60, [register_extract_issued_instead], _).
test(certificate_for_tax_ground_is_sufficient) :-
    means_of_proof_status([attribute(issued_in_country_of_origin_or_establishment, true)], no_article_57_2_or_57_4_b_ground, certificate_from_competent_authority, shall_be_accepted_as_sufficient, [sufficient_under_article_60_2], _).
test(certificate_for_tax_ground_unknown_country_is_asked) :-
    means_of_proof_status([], no_article_57_2_or_57_4_b_ground, certificate_from_competent_authority, indeterminate([issued_in_country_of_origin_or_establishment]), [], []).
test(solemn_declaration_without_oath_is_sufficient) :-
    espd_articles_59_60_profile_for(solemn_declaration_no_oath_provision, Profile),
    means_of_proof_status(Profile, no_article_57_1_ground, solemn_declaration, shall_be_accepted_as_sufficient, [declaration_replaces_documents], _).
test(solemn_declaration_with_oath_is_not_a_means) :-
    espd_articles_59_60_profile_for(solemn_declaration_oath_provided, Profile),
    means_of_proof_status(Profile, no_article_57_1_ground, solemn_declaration, not_a_means_under_article_60, [declaration_on_oath_available], _).
test(declaration_on_oath_where_documents_cover_is_not_a_means) :-
    means_of_proof_status([attribute(country_documents_cover_case, true)], no_article_57_2_or_57_4_b_ground, declaration_on_oath, not_a_means_under_article_60, [country_documents_cover_the_case], _).
test(declaration_on_oath_not_before_body_is_not_a_means) :-
    means_of_proof_status([attribute(country_documents_cover_case, false), attribute(declaration_made_before_competent_body, false)], no_article_57_1_ground, declaration_on_oath, not_a_means_under_article_60, [declaration_not_made_before_competent_body], _).
test(other_document_is_acceptable_proof) :-
    espd_articles_59_60_profile_for(other_document_accepted, Profile),
    means_of_proof_status(Profile, economic_and_financial_standing, other_document_considered_appropriate, acceptable_proof, [other_document_accepted], _).
test(other_document_without_valid_reason_is_not_a_means) :-
    espd_articles_59_60_profile_for(other_document_no_valid_reason, Profile),
    means_of_proof_status(Profile, economic_and_financial_standing, other_document_considered_appropriate, not_a_means_under_article_60, [no_valid_reason_for_other_document], _).
test(other_document_not_appropriate_is_not_a_means) :-
    means_of_proof_status([attribute(valid_reason_unable_to_provide_references, unsure), attribute(authority_considers_document_appropriate, false)], economic_and_financial_standing, other_document_considered_appropriate, not_a_means_under_article_60, [document_not_considered_appropriate], _).
test(unsure_reason_is_referred) :-
    espd_articles_59_60_profile_for(other_document_reason_unsure, Profile),
    means_of_proof_status(Profile, economic_and_financial_standing, other_document_considered_appropriate, needs_legal_review(open_textured(valid_reason_unable_to_provide_references, _), _), [], []).
test(absent_reason_is_asked) :-
    espd_articles_59_60_profile_for(other_document_reason_absent, Profile),
    means_of_proof_status(Profile, economic_and_financial_standing, other_document_considered_appropriate, indeterminate([valid_reason_unable_to_provide_references]), [], []).
test(technical_listed_means) :-
    means_of_proof_status([], technical_and_professional_ability, annex_xii_part_ii_means, listed_means, [listed_in_annex_xii_part_ii], _).
test(technical_part_i_reference_is_not_listed) :-
    means_of_proof_status([], technical_and_professional_ability, annex_xii_part_i_reference, not_a_means_under_article_60, [means_not_listed_for_purpose], _).
test(suitability_has_no_rule) :-
    means_of_proof_status([], suitability_to_pursue_professional_activity, extract_from_relevant_register, no_rule_in_article_60, [purpose_not_covered_by_article_60], [cite(eu_dir_2014_24_art_60_1)]).
test(other_article_57_4_ground_has_no_rule) :-
    means_of_proof_status([], no_other_article_57_4_ground, certificate_from_competent_authority, no_rule_in_article_60, [purpose_not_covered_by_article_60], _).
test(standing_article_62_certificate_has_no_rule) :-
    means_of_proof_status([], economic_and_financial_standing, article_62_certificate, no_rule_in_article_60, [means_under_article_62], _).
test(extract_may_be_required_for_article_57_1) :-
    requested_means_permission(no_article_57_1_ground, extract_from_relevant_register, may_require, [means_referred_to_in_article_60], _).
test(extract_shall_not_be_required_for_article_57_2) :-
    requested_means_permission(no_article_57_2_or_57_4_b_ground, extract_from_relevant_register, shall_not_require, [means_not_listed_for_purpose], _).
test(other_means_shall_not_be_required) :-
    requested_means_permission(no_article_57_1_ground, other_means, shall_not_require, [means_outside_articles_60_and_62], _).
test(article_62_certificate_permission_has_no_rule) :-
    requested_means_permission(technical_and_professional_ability, article_62_certificate, no_rule_in_article_60, [means_under_article_62], _).
test(suitability_permission_has_no_rule) :-
    requested_means_permission(suitability_to_pursue_professional_activity, other_means, no_rule_in_article_60, [purpose_not_covered_by_article_60], [cite(eu_dir_2014_24_art_60_1)]).
test(other_document_may_be_required_for_standing) :-
    requested_means_permission(economic_and_financial_standing, other_document_considered_appropriate, may_require, [means_referred_to_in_article_60], _).

test(missing_electronic_form_is_not_complete, fail) :-
    espd_articles_59_60_profile_for(incomplete_missing_electronic_form, Profile),
    espd_articles_59_60_status(Profile, espd_complete).
test(all_items_applicable_is_not_incomplete, fail) :-
    espd_articles_59_60_profile_for(complete_espd_all_items_applicable, Profile),
    espd_articles_59_60_status(Profile, espd_incomplete).
test(article_65_rules_not_set_is_not_incomplete, fail) :-
    espd_articles_59_60_profile_for(complete_article_65_rules_not_set, Profile),
    espd_verdict(Profile, espd_incomplete, _, _).
test(relied_on_item_without_reliance_is_not_not_contained, fail) :-
    espd_articles_59_60_profile_for(complete_no_reliance_entity_information_missing, Profile),
    espd_item_status(Profile, relied_on_entity_information, not_contained, _, _).
test(article_65_key_is_not_asked_before_a_later_single_key, fail) :-
    espd_articles_59_60_profile_for(unknown_article_65_both_absent_later_item_absent, Profile),
    espd_verdict(Profile, indeterminate([article_65_rules_set]), _, _).
test(call_off_is_not_shall_be_required, fail) :-
    espd_articles_59_60_profile_for(pre_award_framework_call_off, Profile),
    supporting_documents_position(Profile, before_award, shall_be_required, _, _).
test(already_possessed_is_not_shall_be_required, fail) :-
    espd_articles_59_60_profile_for(documents_already_possessed, Profile),
    supporting_documents_position(Profile, before_award, shall_be_required, _, _).
test(foreign_extract_is_not_sufficient, fail) :-
    espd_articles_59_60_profile_for(register_extract_foreign_country, Profile),
    means_of_proof_status(Profile, no_article_57_1_ground, extract_from_relevant_register, shall_be_accepted_as_sufficient, _, _).
test(other_document_without_valid_reason_is_not_acceptable, fail) :-
    espd_articles_59_60_profile_for(other_document_no_valid_reason, Profile),
    means_of_proof_status(Profile, economic_and_financial_standing, other_document_considered_appropriate, acceptable_proof, _, _).
test(absent_reason_is_not_referred, fail) :-
    espd_articles_59_60_profile_for(other_document_reason_absent, Profile),
    means_of_proof_status(Profile, economic_and_financial_standing, other_document_considered_appropriate, needs_legal_review(_, _), _, _).
test(technical_part_i_reference_is_not_listed_means, fail) :-
    means_of_proof_status([], technical_and_professional_ability, annex_xii_part_i_reference, listed_means, _, _).
test(extract_for_article_57_2_is_not_may_require, fail) :-
    requested_means_permission(no_article_57_2_or_57_4_b_ground, extract_from_relevant_register, may_require, _, _).

cp_test_names([the_status_table_holds_both_verdicts, all_items_applicable_is_complete, missing_electronic_form_is_incomplete, article_65_rules_set_but_not_declared_is_incomplete, article_65_rules_not_set_is_complete, relied_on_item_not_contained_where_relied_on, relied_on_item_not_applicable_without_reliance, later_item_key_is_asked_first, article_65_key_is_asked_when_alone, missing_selection_declaration_is_asked, successful_tenderer_shall_be_required, call_off_may_be_requested, unsuccessful_tenderer_may_be_requested, successful_tenderer_during_procedure_may_be_requested, already_possessed_shall_not_be_required, free_database_shall_not_be_required, no_free_database_unknown_possession_is_asked, home_country_extract_is_sufficient, foreign_extract_is_not_a_means, equivalent_document_without_extract_is_sufficient, equivalent_document_with_extract_is_not_a_means, certificate_for_tax_ground_is_sufficient, certificate_for_tax_ground_unknown_country_is_asked, solemn_declaration_without_oath_is_sufficient, solemn_declaration_with_oath_is_not_a_means, declaration_on_oath_where_documents_cover_is_not_a_means, declaration_on_oath_not_before_body_is_not_a_means, other_document_is_acceptable_proof, other_document_without_valid_reason_is_not_a_means, other_document_not_appropriate_is_not_a_means, unsure_reason_is_referred, absent_reason_is_asked, technical_listed_means, technical_part_i_reference_is_not_listed, suitability_has_no_rule, other_article_57_4_ground_has_no_rule, standing_article_62_certificate_has_no_rule, extract_may_be_required_for_article_57_1, extract_shall_not_be_required_for_article_57_2, other_means_shall_not_be_required, article_62_certificate_permission_has_no_rule, suitability_permission_has_no_rule, other_document_may_be_required_for_standing]).
cp_test_fail_names([missing_electronic_form_is_not_complete, all_items_applicable_is_not_incomplete, article_65_rules_not_set_is_not_incomplete, relied_on_item_without_reliance_is_not_not_contained, article_65_key_is_not_asked_before_a_later_single_key, call_off_is_not_shall_be_required, already_possessed_is_not_shall_be_required, foreign_extract_is_not_sufficient, other_document_without_valid_reason_is_not_acceptable, absent_reason_is_not_referred, technical_part_i_reference_is_not_listed_means, extract_for_article_57_2_is_not_may_require]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
