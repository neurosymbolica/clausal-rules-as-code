% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_subscriber_features_kernel, [eprivacy_subscriber_features_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

eprivacy_subscriber_features_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [subscriber_of_publicly_available_service, line_identification_provider_of_publicly_available_service, line_identification_facility, calling_line_identification_presentation_offered, connected_line_identification_presentation_offered, call_route, calling_line_identification_presented_before_call_established, override_provider_of_public_network_or_service, override_ground, override_object, override_subscriber_applied_for_tracing, override_calls_malicious_or_nuisance, override_on_temporary_basis, override_organisation_recognised_for_emergency_calls, override_for_responding_to_emergency_calls, override_on_per_line_basis, automatic_forwarding_by_third_party_to_subscriber_terminal, public_directory_of_subscribers, directory_subscriber_is_natural_person, directory_subscriber_informed_before_inclusion, directory_subscriber_chose_inclusion_of_these_data, directory_data_relevant_for_directory_purpose, directory_purpose, directory_additional_consent_given, directory_item],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(subscriber_of_publicly_available_service, judgement).
key_type(line_identification_provider_of_publicly_available_service, judgement).
key_type(line_identification_facility, line_identification_facility).
key_type(calling_line_identification_presentation_offered, boolean).
key_type(connected_line_identification_presentation_offered, boolean).
key_type(call_route, call_route).
key_type(calling_line_identification_presented_before_call_established, boolean).
key_type(override_provider_of_public_network_or_service, judgement).
key_type(override_ground, override_ground).
key_type(override_object, override_object).
key_type(override_subscriber_applied_for_tracing, boolean).
key_type(override_calls_malicious_or_nuisance, judgement).
key_type(override_on_temporary_basis, judgement).
key_type(override_organisation_recognised_for_emergency_calls, boolean).
key_type(override_for_responding_to_emergency_calls, judgement).
key_type(override_on_per_line_basis, boolean).
key_type(automatic_forwarding_by_third_party_to_subscriber_terminal, judgement).
key_type(public_directory_of_subscribers, judgement).
key_type(directory_subscriber_is_natural_person, boolean).
key_type(directory_subscriber_informed_before_inclusion, judgement).
key_type(directory_subscriber_chose_inclusion_of_these_data, boolean).
key_type(directory_data_relevant_for_directory_purpose, judgement).
key_type(directory_purpose, directory_purpose).
key_type(directory_additional_consent_given, boolean).
key_type(directory_item, directory_item).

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
in_type_t(line_identification_facility, Value, T) :-
    in_type_t(enum([per_call_prevention_by_calling_user, per_line_prevention_by_calling_subscriber, incoming_prevention_by_called_subscriber, anonymous_call_rejection, connected_line_prevention, public_information]), Value, T).
in_type_t(call_route, Value, T) :-
    in_type_t(enum([within_community, outgoing_to_third_country, incoming_from_third_country, outside_community]), Value, T).
in_type_t(override_ground, Value, T) :-
    in_type_t(enum([malicious_or_nuisance_call_tracing, emergency_call_response, other_ground]), Value, T).
in_type_t(override_object, Value, T) :-
    in_type_t(enum([calling_line_identification_elimination, location_data_consent_denial_or_absence]), Value, T).
in_type_t(directory_purpose, Value, T) :-
    in_type_t(enum([contact_details_search_by_name, other_purpose]), Value, T).
in_type_t(directory_item, Value, T) :-
    in_type_t(enum([information_before_inclusion, non_inclusion, verification, correction, withdrawal, inclusion]), Value, T).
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
