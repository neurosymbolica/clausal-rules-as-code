% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60_queries, [espd_articles_59_60_profile_keys/1, espd_articles_59_60_what_if/4, espd_is_updated_self_declaration/0, espd_declares_no_article_57_situation/0, espd_declares_selection_criteria_met/0, article_65_rules_set/0, espd_declares_article_65_rules_met/0, relies_on_capacities_of_other_entities/0, espd_contains_relied_on_entity_information/0, espd_provides_information_required_by_authority/0, espd_identifies_issuing_authority_or_third_party/0, espd_contains_availability_statement/0, documents_obtainable_from_free_national_database/0, espd_contains_database_access_information/0, espd_reused_from_previous_procedure/0, reused_espd_information_confirmed_correct/0, espd_uses_standard_form/0, espd_in_electronic_form/0, awarding_authority_already_possesses_documents/0, operator_is_the_successful_tenderer/0, call_off_under_framework_article_33_3_or_33_4_a/0, issued_in_country_of_origin_or_establishment/0, register_extract_issued/0, country_documents_cover_case/0, oath_provided_for_in_country/0, declaration_made_before_competent_body/0, valid_reason_unable_to_provide_references/0, authority_considers_document_appropriate/0, updated_self_declaration/0, no_article_57_situation_declared/0, selection_criteria_declared/0, article_65_rules_declared/0, relied_on_entity_information/0, information_required_by_authority/0, issuing_authority_identified/0, availability_statement/0, database_access_information/0, reuse_confirmed/0, standard_form/0, electronic_form/0, during_procedure/0, before_award/0, no_article_57_1_ground/0, no_article_57_2_or_57_4_b_ground/0, no_other_article_57_4_ground/0, suitability_to_pursue_professional_activity/0, economic_and_financial_standing/0, technical_and_professional_ability/0, extract_from_relevant_register/0, equivalent_document_from_competent_authority/0, certificate_from_competent_authority/0, declaration_on_oath/0, solemn_declaration/0, annex_xii_part_i_reference/0, other_document_considered_appropriate/0, annex_xii_part_ii_means/0, article_62_certificate/0, other_means/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_espd_articles_59_60_kernel, [espd_articles_59_60_input_problems/2]).
:- use_module(m__eu_procurement_espd_articles_59_60_espd_articles_59_60, [espd_articles_59_60_status/2]).

espd_is_updated_self_declaration.

espd_declares_no_article_57_situation.

espd_declares_selection_criteria_met.

article_65_rules_set.

espd_declares_article_65_rules_met.

relies_on_capacities_of_other_entities.

espd_contains_relied_on_entity_information.

espd_provides_information_required_by_authority.

espd_identifies_issuing_authority_or_third_party.

espd_contains_availability_statement.

documents_obtainable_from_free_national_database.

espd_contains_database_access_information.

espd_reused_from_previous_procedure.

reused_espd_information_confirmed_correct.

espd_uses_standard_form.

espd_in_electronic_form.

awarding_authority_already_possesses_documents.

operator_is_the_successful_tenderer.

call_off_under_framework_article_33_3_or_33_4_a.

issued_in_country_of_origin_or_establishment.

register_extract_issued.

country_documents_cover_case.

oath_provided_for_in_country.

declaration_made_before_competent_body.

valid_reason_unable_to_provide_references.

authority_considers_document_appropriate.

updated_self_declaration.

no_article_57_situation_declared.

selection_criteria_declared.

article_65_rules_declared.

relied_on_entity_information.

information_required_by_authority.

issuing_authority_identified.

availability_statement.

database_access_information.

reuse_confirmed.

standard_form.

electronic_form.

during_procedure.

before_award.

no_article_57_1_ground.

no_article_57_2_or_57_4_b_ground.

no_other_article_57_4_ground.

suitability_to_pursue_professional_activity.

economic_and_financial_standing.

technical_and_professional_ability.

extract_from_relevant_register.

equivalent_document_from_competent_authority.

certificate_from_competent_authority.

declaration_on_oath.

solemn_declaration.

annex_xii_part_i_reference.

other_document_considered_appropriate.

annex_xii_part_ii_means.

article_62_certificate.

other_means.

unsure.

espd_articles_59_60_profile_keys([espd_is_updated_self_declaration, espd_declares_no_article_57_situation, espd_declares_selection_criteria_met, article_65_rules_set, espd_declares_article_65_rules_met, relies_on_capacities_of_other_entities, espd_contains_relied_on_entity_information, espd_provides_information_required_by_authority, espd_identifies_issuing_authority_or_third_party, espd_contains_availability_statement, documents_obtainable_from_free_national_database, espd_contains_database_access_information, espd_reused_from_previous_procedure, reused_espd_information_confirmed_correct, espd_uses_standard_form, espd_in_electronic_form, awarding_authority_already_possesses_documents, operator_is_the_successful_tenderer, call_off_under_framework_article_33_3_or_33_4_a, issued_in_country_of_origin_or_establishment, register_extract_issued, country_documents_cover_case, oath_provided_for_in_country, declaration_made_before_competent_body, valid_reason_unable_to_provide_references, authority_considers_document_appropriate]).

espd_articles_59_60_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    espd_articles_59_60_status(Hypothesis, NewStatus).

override_attribute(Profile, OverriddenKey, NewValue, Hypothesis) :-
    replace_attributes(Profile, OverriddenKey, NewValue, Replaced, Found),
    finish_override(Found, OverriddenKey, NewValue, Replaced, Hypothesis).

replace_attributes([], _, _, [], absent).
replace_attributes([attribute(ElementKey, _)|Elements], OverriddenKey, NewValue, [attribute(ElementKey, NewValue)|Replaced], present) :-
    ElementKey == OverriddenKey,
    replace_attributes(Elements, OverriddenKey, NewValue, Replaced, _).
replace_attributes([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, NewValue, [attribute(ElementKey, ElementValue)|Replaced], Found) :-
    ElementKey \== OverriddenKey,
    replace_attributes(Elements, OverriddenKey, NewValue, Replaced, Found).

finish_override(present, _, _, Replaced, Replaced).
finish_override(absent, OverriddenKey, NewValue, Replaced, Hypothesis) :-
    append(Replaced, [attribute(OverriddenKey, NewValue)], Hypothesis).
