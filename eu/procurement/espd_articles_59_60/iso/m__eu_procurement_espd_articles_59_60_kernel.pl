% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60_kernel, [espd_articles_59_60_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

espd_articles_59_60_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [espd_is_updated_self_declaration, espd_declares_no_article_57_situation, espd_declares_selection_criteria_met, article_65_rules_set, espd_declares_article_65_rules_met, relies_on_capacities_of_other_entities, espd_contains_relied_on_entity_information, espd_provides_information_required_by_authority, espd_identifies_issuing_authority_or_third_party, espd_contains_availability_statement, documents_obtainable_from_free_national_database, espd_contains_database_access_information, espd_reused_from_previous_procedure, reused_espd_information_confirmed_correct, espd_uses_standard_form, espd_in_electronic_form, awarding_authority_already_possesses_documents, operator_is_the_successful_tenderer, call_off_under_framework_article_33_3_or_33_4_a, issued_in_country_of_origin_or_establishment, register_extract_issued, country_documents_cover_case, oath_provided_for_in_country, declaration_made_before_competent_body, valid_reason_unable_to_provide_references, authority_considers_document_appropriate],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(espd_is_updated_self_declaration, boolean).
key_type(espd_declares_no_article_57_situation, boolean).
key_type(espd_declares_selection_criteria_met, boolean).
key_type(article_65_rules_set, boolean).
key_type(espd_declares_article_65_rules_met, boolean).
key_type(relies_on_capacities_of_other_entities, boolean).
key_type(espd_contains_relied_on_entity_information, boolean).
key_type(espd_provides_information_required_by_authority, boolean).
key_type(espd_identifies_issuing_authority_or_third_party, boolean).
key_type(espd_contains_availability_statement, boolean).
key_type(documents_obtainable_from_free_national_database, boolean).
key_type(espd_contains_database_access_information, boolean).
key_type(espd_reused_from_previous_procedure, boolean).
key_type(reused_espd_information_confirmed_correct, boolean).
key_type(espd_uses_standard_form, boolean).
key_type(espd_in_electronic_form, boolean).
key_type(awarding_authority_already_possesses_documents, boolean).
key_type(operator_is_the_successful_tenderer, boolean).
key_type(call_off_under_framework_article_33_3_or_33_4_a, boolean).
key_type(issued_in_country_of_origin_or_establishment, boolean).
key_type(register_extract_issued, boolean).
key_type(country_documents_cover_case, boolean).
key_type(oath_provided_for_in_country, boolean).
key_type(declaration_made_before_competent_body, boolean).
key_type(valid_reason_unable_to_provide_references, judgement).
key_type(authority_considers_document_appropriate, judgement).

attribute_list_t(Term, false) :-
    var(Term).
attribute_list_t(Term, true) :-
    Term == [].
attribute_list_t(Term, T) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_t(Element, ElementIsAttribute),
    attribute_list_t(Elements, ElementsAreAttributes),
    truth_and(ElementIsAttribute, ElementsAreAttributes, T).
attribute_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_t(Element, false) :-
    var(Element).
attribute_t(Element, true) :-
    nonvar(Element),
    Element = attribute(_, _).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    known_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

known_t(_, [], false).
known_t(Key, [Known|_], true) :-
    Known == Key.
known_t(Key, [Known|Knowns], T) :-
    Known \== Key,
    known_t(Key, Knowns, T).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

key_problems([], _, Problems, Problems).
key_problems([Key|Keys], Profile, LaterProblems, Problems) :-
    key_type(Key, Type),
    key_occurrences(Profile, Key, Occurrences),
    key_problems(Keys, Profile, LaterProblems, KeyProblems),
    name_key_problem(Occurrences, Key, Type, Profile, KeyProblems, Problems).

key_occurrences([], _, none).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey == Key,
    key_occurrences(Elements, Key, RestOccurrences),
    one_more_occurrence(RestOccurrences, Occurrences).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey \== Key,
    key_occurrences(Elements, Key, Occurrences).

one_more_occurrence(none, one).
one_more_occurrence(one, many).
one_more_occurrence(many, many).

name_key_problem(none, _, _, _, Problems, Problems).
name_key_problem(many, Key, _, _, Problems, [duplicate_key(Key)|Problems]).
name_key_problem(one, Key, Type, Profile, KeyProblems, Problems) :-
    values_in_type_t(Profile, Key, Type, InType),
    name_wrong_type(InType, Key, KeyProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

values_in_type_t([], _, _, true).
values_in_type_t([attribute(ElementKey, Value)|Elements], Key, Type, T) :-
    ElementKey == Key,
    value_in_type_t(Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

value_in_type_t(Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, T).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, T) :-
    in_type_t(Type, Value, T).

in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).
