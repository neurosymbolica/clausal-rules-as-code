% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_scope_confidentiality_restrictions_kernel, [eprivacy_scope_confidentiality_restrictions_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

eprivacy_scope_confidentiality_restrictions_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [scope_processing_of_personal_data, scope_in_connection_with_publicly_available_electronic_communications_service, scope_in_public_communications_network, scope_network_in_the_community, confidentiality_communication_over_public_network_and_service, confidentiality_act_by_user_concerned, confidentiality_consent_of_all_users_concerned, confidentiality_authorised_by_national_legislative_measure, confidentiality_measure_within_article_15_1, confidentiality_act_kind, confidentiality_technical_storage_necessary_for_conveyance, recording_legally_authorised, recording_in_lawful_business_practice_for_evidence, restriction_by_legislative_measure, restricted_provision, restriction_objective, restriction_necessary_appropriate_proportionate_in_democratic_society, restriction_in_accordance_with_general_principles_of_community_law, restriction_provides_for_data_retention, retention_for_limited_period_justified_on_these_grounds],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(scope_processing_of_personal_data, judgement).
key_type(scope_in_connection_with_publicly_available_electronic_communications_service, judgement).
key_type(scope_in_public_communications_network, judgement).
key_type(scope_network_in_the_community, boolean).
key_type(confidentiality_communication_over_public_network_and_service, judgement).
key_type(confidentiality_act_by_user_concerned, judgement).
key_type(confidentiality_consent_of_all_users_concerned, boolean).
key_type(confidentiality_authorised_by_national_legislative_measure, boolean).
key_type(confidentiality_measure_within_article_15_1, judgement).
key_type(confidentiality_act_kind, confidentiality_act_kind).
key_type(confidentiality_technical_storage_necessary_for_conveyance, judgement).
key_type(recording_legally_authorised, judgement).
key_type(recording_in_lawful_business_practice_for_evidence, judgement).
key_type(restriction_by_legislative_measure, boolean).
key_type(restricted_provision, restricted_provision).
key_type(restriction_objective, restriction_objective).
key_type(restriction_necessary_appropriate_proportionate_in_democratic_society, judgement).
key_type(restriction_in_accordance_with_general_principles_of_community_law, judgement).
key_type(restriction_provides_for_data_retention, boolean).
key_type(retention_for_limited_period_justified_on_these_grounds, judgement).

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
in_type_t(confidentiality_act_kind, Value, T) :-
    in_type_t(enum([listening, tapping, recording, other_storage, other_interception_or_surveillance]), Value, T).
in_type_t(restricted_provision, Value, T) :-
    in_type_t(enum([article_5, article_6, article_8_1_to_4, article_9, other_provision]), Value, T).
in_type_t(restriction_objective, Value, T) :-
    in_type_t(enum([national_security, defence, public_security, criminal_offences, unauthorised_use_of_electronic_communication_system, other_objective]), Value, T).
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
