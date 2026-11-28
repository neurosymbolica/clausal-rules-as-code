% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60_fixtures, [espd_articles_59_60_subject/1, espd_articles_59_60_profile_for/2, espd_articles_59_60_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_espd_articles_59_60_espd_articles_59_60, [decide_espd_articles_59_60/2]).

espd_articles_59_60_subject(complete_espd_all_items_applicable).
espd_articles_59_60_subject(incomplete_missing_electronic_form).
espd_articles_59_60_subject(complete_espd_nothing_optional_applies).
espd_articles_59_60_subject(incomplete_article_65_rules_not_declared).
espd_articles_59_60_subject(complete_article_65_rules_not_set).
espd_articles_59_60_subject(incomplete_missing_relied_on_entity_information).
espd_articles_59_60_subject(complete_no_reliance_entity_information_missing).
espd_articles_59_60_subject(unknown_article_65_both_absent_later_item_absent).
espd_articles_59_60_subject(unknown_article_65_both_absent_only).
espd_articles_59_60_subject(unknown_selection_criteria_declaration).
espd_articles_59_60_subject(pre_award_successful_tenderer).
espd_articles_59_60_subject(pre_award_framework_call_off).
espd_articles_59_60_subject(pre_award_unsuccessful_tenderer).
espd_articles_59_60_subject(pre_award_tenderer_unknown).
espd_articles_59_60_subject(documents_already_possessed).
espd_articles_59_60_subject(register_extract_home_country).
espd_articles_59_60_subject(register_extract_foreign_country).
espd_articles_59_60_subject(equivalent_document_no_register_extract).
espd_articles_59_60_subject(equivalent_document_register_extract_available).
espd_articles_59_60_subject(solemn_declaration_no_oath_provision).
espd_articles_59_60_subject(solemn_declaration_oath_provided).
espd_articles_59_60_subject(other_document_accepted).
espd_articles_59_60_subject(other_document_reason_unsure).
espd_articles_59_60_subject(other_document_reason_absent).
espd_articles_59_60_subject(other_document_no_valid_reason).

espd_articles_59_60_profile_for(Subject, Profile) :-
    subject_parts(Subject, Parts),
    append(Parts, Profile).

declarations_without_selection([attribute(espd_is_updated_self_declaration, true), attribute(espd_declares_no_article_57_situation, true), attribute(espd_provides_information_required_by_authority, true), attribute(espd_identifies_issuing_authority_or_third_party, true), attribute(espd_contains_availability_statement, true)]).

declarations_contained([attribute(espd_declares_selection_criteria_met, true)|Others]) :-
    declarations_without_selection(Others).

optional_items_applicable_and_contained([attribute(article_65_rules_set, true), attribute(espd_declares_article_65_rules_met, true), attribute(relies_on_capacities_of_other_entities, true), attribute(espd_contains_relied_on_entity_information, true), attribute(documents_obtainable_from_free_national_database, true), attribute(espd_contains_database_access_information, true), attribute(espd_reused_from_previous_procedure, true), attribute(reused_espd_information_confirmed_correct, true)]).

nothing_optional_applies([attribute(article_65_rules_set, false), attribute(relies_on_capacities_of_other_entities, false), attribute(documents_obtainable_from_free_national_database, false), attribute(espd_reused_from_previous_procedure, false)]).

forms(Standard, Electronic, [attribute(espd_uses_standard_form, Standard), attribute(espd_in_electronic_form, Electronic)]).

complete_espd_base(Profile) :-
    declarations_contained(Declarations),
    nothing_optional_applies(Optional),
    forms(true, true, Forms),
    append([Declarations, Optional, Forms], Profile).

documents_facts(Possession, Tenderer, CallOff, [attribute(awarding_authority_already_possesses_documents, Possession), attribute(operator_is_the_successful_tenderer, Tenderer), attribute(call_off_under_framework_article_33_3_or_33_4_a, CallOff)]).

subject_parts(complete_espd_all_items_applicable, [Declarations, Optional, Forms]) :-
    declarations_contained(Declarations),
    optional_items_applicable_and_contained(Optional),
    forms(true, true, Forms).
subject_parts(incomplete_missing_electronic_form, [Declarations, Optional, Forms]) :-
    declarations_contained(Declarations),
    optional_items_applicable_and_contained(Optional),
    forms(true, false, Forms).
subject_parts(complete_espd_nothing_optional_applies, [Base]) :-
    complete_espd_base(Base).
subject_parts(incomplete_article_65_rules_not_declared, [Declarations, Optional, Forms]) :-
    declarations_contained(Declarations),
    Optional = [attribute(article_65_rules_set, true), attribute(espd_declares_article_65_rules_met, false), attribute(relies_on_capacities_of_other_entities, false), attribute(documents_obtainable_from_free_national_database, false), attribute(espd_reused_from_previous_procedure, false)],
    forms(true, true, Forms).
subject_parts(complete_article_65_rules_not_set, [Declarations, Optional, Forms]) :-
    declarations_contained(Declarations),
    Optional = [attribute(article_65_rules_set, false), attribute(espd_declares_article_65_rules_met, false), attribute(relies_on_capacities_of_other_entities, false), attribute(documents_obtainable_from_free_national_database, false), attribute(espd_reused_from_previous_procedure, false)],
    forms(true, true, Forms).
subject_parts(incomplete_missing_relied_on_entity_information, [Declarations, Optional, Forms]) :-
    declarations_contained(Declarations),
    Optional = [attribute(article_65_rules_set, false), attribute(relies_on_capacities_of_other_entities, true), attribute(espd_contains_relied_on_entity_information, false), attribute(documents_obtainable_from_free_national_database, false), attribute(espd_reused_from_previous_procedure, false)],
    forms(true, true, Forms).
subject_parts(complete_no_reliance_entity_information_missing, [Declarations, Optional, Forms]) :-
    declarations_contained(Declarations),
    Optional = [attribute(article_65_rules_set, false), attribute(relies_on_capacities_of_other_entities, false), attribute(espd_contains_relied_on_entity_information, false), attribute(documents_obtainable_from_free_national_database, false), attribute(espd_reused_from_previous_procedure, false)],
    forms(true, true, Forms).
subject_parts(unknown_article_65_both_absent_later_item_absent, [Declarations, Optional, Forms]) :-
    declarations_contained(Declarations),
    Optional = [attribute(relies_on_capacities_of_other_entities, false), attribute(documents_obtainable_from_free_national_database, false), attribute(espd_reused_from_previous_procedure, false)],
    Forms = [attribute(espd_in_electronic_form, true)].
subject_parts(unknown_article_65_both_absent_only, [Declarations, Optional, Forms]) :-
    declarations_contained(Declarations),
    Optional = [attribute(relies_on_capacities_of_other_entities, false), attribute(documents_obtainable_from_free_national_database, false), attribute(espd_reused_from_previous_procedure, false)],
    forms(true, true, Forms).
subject_parts(unknown_selection_criteria_declaration, [Declarations, Optional, Forms]) :-
    declarations_without_selection(Declarations),
    nothing_optional_applies(Optional),
    forms(true, true, Forms).
subject_parts(pre_award_successful_tenderer, [Base, Documents]) :-
    complete_espd_base(Base),
    documents_facts(false, true, false, Documents).
subject_parts(pre_award_framework_call_off, [Base, Documents]) :-
    complete_espd_base(Base),
    documents_facts(false, true, true, Documents).
subject_parts(pre_award_unsuccessful_tenderer, [Base, Documents]) :-
    complete_espd_base(Base),
    documents_facts(false, false, false, Documents).
subject_parts(pre_award_tenderer_unknown, [Base, Documents]) :-
    complete_espd_base(Base),
    Documents = [attribute(awarding_authority_already_possesses_documents, false), attribute(call_off_under_framework_article_33_3_or_33_4_a, false)].
subject_parts(documents_already_possessed, [Base, Documents]) :-
    complete_espd_base(Base),
    documents_facts(true, true, false, Documents).
subject_parts(register_extract_home_country, [Base, [attribute(issued_in_country_of_origin_or_establishment, true)]]) :-
    complete_espd_base(Base).
subject_parts(register_extract_foreign_country, [Base, [attribute(issued_in_country_of_origin_or_establishment, false)]]) :-
    complete_espd_base(Base).
subject_parts(equivalent_document_no_register_extract, [Base, Means]) :-
    complete_espd_base(Base),
    Means = [attribute(issued_in_country_of_origin_or_establishment, true), attribute(register_extract_issued, false)].
subject_parts(equivalent_document_register_extract_available, [Base, Means]) :-
    complete_espd_base(Base),
    Means = [attribute(issued_in_country_of_origin_or_establishment, true), attribute(register_extract_issued, true)].
subject_parts(solemn_declaration_no_oath_provision, [Base, Means]) :-
    complete_espd_base(Base),
    Means = [attribute(country_documents_cover_case, false), attribute(oath_provided_for_in_country, false), attribute(declaration_made_before_competent_body, true)].
subject_parts(solemn_declaration_oath_provided, [Base, Means]) :-
    complete_espd_base(Base),
    Means = [attribute(country_documents_cover_case, false), attribute(oath_provided_for_in_country, true), attribute(declaration_made_before_competent_body, true)].
subject_parts(other_document_accepted, [Base, Means]) :-
    complete_espd_base(Base),
    Means = [attribute(valid_reason_unable_to_provide_references, true), attribute(authority_considers_document_appropriate, true)].
subject_parts(other_document_reason_unsure, [Base, Means]) :-
    complete_espd_base(Base),
    Means = [attribute(valid_reason_unable_to_provide_references, unsure), attribute(authority_considers_document_appropriate, true)].
subject_parts(other_document_reason_absent, [Base, Means]) :-
    complete_espd_base(Base),
    Means = [attribute(authority_considers_document_appropriate, true)].
subject_parts(other_document_no_valid_reason, [Base, Means]) :-
    complete_espd_base(Base),
    Means = [attribute(valid_reason_unable_to_provide_references, false), attribute(authority_considers_document_appropriate, true)].

espd_articles_59_60_assess(Subject, Result) :-
    espd_articles_59_60_profile_for(Subject, Profile),
    decide_espd_articles_59_60(Profile, Result).
