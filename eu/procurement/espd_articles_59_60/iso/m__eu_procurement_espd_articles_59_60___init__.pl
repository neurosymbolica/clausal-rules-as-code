% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_espd_articles_59_60_kernel, [espd_articles_59_60_input_problems/2]).
:- use_module(m__eu_procurement_espd_articles_59_60_citations, [citation/2, implements/1]).
:- use_module(m__eu_procurement_espd_articles_59_60_espd_articles_59_60, [acceptable_proof/0, already_possessed_by_awarding_authority/0, article_65_rules_not_set/0, contained/0, country_documents_cover_the_case/0, decide_espd_articles_59_60/2, declaration_not_made_before_competent_body/0, declaration_on_oath_available/0, declaration_replaces_documents/0, document_not_considered_appropriate/0, documents_not_obtainable_from_free_national_database/0, duplicate_key/1, espd_articles_59_60_checklist/2, espd_articles_59_60_decision_resolvable/1, espd_articles_59_60_status/2, espd_articles_59_60_status_values/1, espd_checklist/2, espd_complete/0, espd_incomplete/0, espd_item_status/5, espd_not_reused/0, espd_verdict/4, framework_call_off_exception/0, indeterminate/1, input_problems/1, inputs_relied_on/1, item_contained/0, item_not_contained/0, listed_in_annex_xii_part_i/0, listed_in_annex_xii_part_ii/0, listed_means/0, may_ask_where_necessary/0, may_be_requested/0, may_require/0, means_not_listed_for_purpose/0, means_of_proof_status/6, means_outside_articles_60_and_62/0, means_referred_to_in_article_60/0, means_under_article_62/0, needs_legal_review/2, no_item/0, no_reliance_on_other_entities/0, no_rule_in_article_60/0, no_valid_reason_for_other_document/0, not_a_means_under_article_60/0, not_applicable/0, not_contained/0, not_issued_in_country_of_origin_or_establishment/0, obtainable_from_free_national_database/0, open_textured/2, other_document_accepted/0, pre_award_duty_for_successful_tenderer/0, purpose_not_covered_by_article_60/0, register_extract_issued_instead/0, requested_means_permission/5, row/4, shall_be_accepted_as_sufficient/0, shall_be_required/0, shall_not_be_required/0, shall_not_require/0, sufficient_under_article_60_2/0, supporting_documents_position/5, unknown_key/1, wrong_type/1]).
:- use_module(m__eu_procurement_espd_articles_59_60_queries, [annex_xii_part_i_reference/0, annex_xii_part_ii_means/0, article_62_certificate/0, article_65_rules_declared/0, article_65_rules_set/0, authority_considers_document_appropriate/0, availability_statement/0, awarding_authority_already_possesses_documents/0, before_award/0, call_off_under_framework_article_33_3_or_33_4_a/0, certificate_from_competent_authority/0, country_documents_cover_case/0, database_access_information/0, declaration_made_before_competent_body/0, declaration_on_oath/0, documents_obtainable_from_free_national_database/0, during_procedure/0, economic_and_financial_standing/0, electronic_form/0, equivalent_document_from_competent_authority/0, espd_articles_59_60_profile_keys/1, espd_articles_59_60_what_if/4, espd_contains_availability_statement/0, espd_contains_database_access_information/0, espd_contains_relied_on_entity_information/0, espd_declares_article_65_rules_met/0, espd_declares_no_article_57_situation/0, espd_declares_selection_criteria_met/0, espd_identifies_issuing_authority_or_third_party/0, espd_in_electronic_form/0, espd_is_updated_self_declaration/0, espd_provides_information_required_by_authority/0, espd_reused_from_previous_procedure/0, espd_uses_standard_form/0, extract_from_relevant_register/0, information_required_by_authority/0, issued_in_country_of_origin_or_establishment/0, issuing_authority_identified/0, no_article_57_1_ground/0, no_article_57_2_or_57_4_b_ground/0, no_article_57_situation_declared/0, no_other_article_57_4_ground/0, oath_provided_for_in_country/0, operator_is_the_successful_tenderer/0, other_document_considered_appropriate/0, other_means/0, register_extract_issued/0, relied_on_entity_information/0, relies_on_capacities_of_other_entities/0, reuse_confirmed/0, reused_espd_information_confirmed_correct/0, selection_criteria_declared/0, solemn_declaration/0, standard_form/0, suitability_to_pursue_professional_activity/0, technical_and_professional_ability/0, unsure/0, updated_self_declaration/0, valid_reason_unable_to_provide_references/0]).
:- use_module(m__eu_procurement_espd_articles_59_60_fixtures, [espd_articles_59_60_assess/2, espd_articles_59_60_profile_for/2, espd_articles_59_60_subject/1]).

root_export(acceptable_proof).
root_export(already_possessed_by_awarding_authority).
root_export(annex_xii_part_i_reference).
root_export(annex_xii_part_ii_means).
root_export(article_62_certificate).
root_export(article_65_rules_declared).
root_export(article_65_rules_not_set).
root_export(article_65_rules_set).
root_export(authority_considers_document_appropriate).
root_export(availability_statement).
root_export(awarding_authority_already_possesses_documents).
root_export(before_award).
root_export(call_off_under_framework_article_33_3_or_33_4_a).
root_export(certificate_from_competent_authority).
root_export(contained).
root_export(country_documents_cover_case).
root_export(country_documents_cover_the_case).
root_export(database_access_information).
root_export(declaration_made_before_competent_body).
root_export(declaration_not_made_before_competent_body).
root_export(declaration_on_oath).
root_export(declaration_on_oath_available).
root_export(declaration_replaces_documents).
root_export(document_not_considered_appropriate).
root_export(documents_not_obtainable_from_free_national_database).
root_export(documents_obtainable_from_free_national_database).
root_export(during_procedure).
root_export(economic_and_financial_standing).
root_export(electronic_form).
root_export(equivalent_document_from_competent_authority).
root_export(espd_complete).
root_export(espd_contains_availability_statement).
root_export(espd_contains_database_access_information).
root_export(espd_contains_relied_on_entity_information).
root_export(espd_declares_article_65_rules_met).
root_export(espd_declares_no_article_57_situation).
root_export(espd_declares_selection_criteria_met).
root_export(espd_identifies_issuing_authority_or_third_party).
root_export(espd_in_electronic_form).
root_export(espd_incomplete).
root_export(espd_is_updated_self_declaration).
root_export(espd_not_reused).
root_export(espd_provides_information_required_by_authority).
root_export(espd_reused_from_previous_procedure).
root_export(espd_uses_standard_form).
root_export(extract_from_relevant_register).
root_export(framework_call_off_exception).
root_export(information_required_by_authority).
root_export(issued_in_country_of_origin_or_establishment).
root_export(issuing_authority_identified).
root_export(item_contained).
root_export(item_not_contained).
root_export(listed_in_annex_xii_part_i).
root_export(listed_in_annex_xii_part_ii).
root_export(listed_means).
root_export(may_ask_where_necessary).
root_export(may_be_requested).
root_export(may_require).
root_export(means_not_listed_for_purpose).
root_export(means_outside_articles_60_and_62).
root_export(means_referred_to_in_article_60).
root_export(means_under_article_62).
root_export(no_article_57_1_ground).
root_export(no_article_57_2_or_57_4_b_ground).
root_export(no_article_57_situation_declared).
root_export(no_item).
root_export(no_other_article_57_4_ground).
root_export(no_reliance_on_other_entities).
root_export(no_rule_in_article_60).
root_export(no_valid_reason_for_other_document).
root_export(not_a_means_under_article_60).
root_export(not_applicable).
root_export(not_contained).
root_export(not_issued_in_country_of_origin_or_establishment).
root_export(oath_provided_for_in_country).
root_export(obtainable_from_free_national_database).
root_export(operator_is_the_successful_tenderer).
root_export(other_document_accepted).
root_export(other_document_considered_appropriate).
root_export(other_means).
root_export(pre_award_duty_for_successful_tenderer).
root_export(purpose_not_covered_by_article_60).
root_export(register_extract_issued).
root_export(register_extract_issued_instead).
root_export(relied_on_entity_information).
root_export(relies_on_capacities_of_other_entities).
root_export(reuse_confirmed).
root_export(reused_espd_information_confirmed_correct).
root_export(selection_criteria_declared).
root_export(shall_be_accepted_as_sufficient).
root_export(shall_be_required).
root_export(shall_not_be_required).
root_export(shall_not_require).
root_export(solemn_declaration).
root_export(standard_form).
root_export(sufficient_under_article_60_2).
root_export(suitability_to_pursue_professional_activity).
root_export(technical_and_professional_ability).
root_export(unsure).
root_export(updated_self_declaration).
root_export(valid_reason_unable_to_provide_references).
