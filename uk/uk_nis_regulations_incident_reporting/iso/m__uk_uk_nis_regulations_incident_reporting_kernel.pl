% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

uk_nis_regulations_incident_reporting_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [entity_class, significant_impact_on_continuity_of_essential_service, substantial_impact_on_provision_of_digital_service, digital_service_provider_has_information_to_assess_impact, operator_notification_without_undue_delay, provider_notification_without_undue_delay, notification_made_in_writing, notification_gives_name_and_services, notification_gives_time_incident_occurred, notification_gives_duration_of_incident, notification_gives_nature_and_impact_of_incident, notification_gives_cross_border_impact_information, notification_gives_other_helpful_information, notification_in_form_and_manner_determined_by_competent_authority, notification_sufficient_to_determine_cross_border_significance],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(entity_class, enum([operator_of_essential_services, relevant_digital_service_provider])).
key_type(significant_impact_on_continuity_of_essential_service, judgement).
key_type(substantial_impact_on_provision_of_digital_service, judgement).
key_type(digital_service_provider_has_information_to_assess_impact, boolean).
key_type(operator_notification_without_undue_delay, judgement).
key_type(provider_notification_without_undue_delay, judgement).
key_type(notification_made_in_writing, boolean).
key_type(notification_gives_name_and_services, judgement).
key_type(notification_gives_time_incident_occurred, judgement).
key_type(notification_gives_duration_of_incident, judgement).
key_type(notification_gives_nature_and_impact_of_incident, judgement).
key_type(notification_gives_cross_border_impact_information, judgement).
key_type(notification_gives_other_helpful_information, judgement).
key_type(notification_in_form_and_manner_determined_by_competent_authority, boolean).
key_type(notification_sufficient_to_determine_cross_border_significance, judgement).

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

identical_member_t(_, [], false).
identical_member_t(Item, [Element|_], true) :-
    Item == Element.
identical_member_t(Item, [Element|Elements], T) :-
    Item \== Element,
    identical_member_t(Item, Elements, T).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    identical_member_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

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

test(an_empty_profile_has_no_problem) :-
    uk_nis_regulations_incident_reporting_input_problems([], []).
test(a_wrong_enumeration_value) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, x)], [wrong_type(entity_class)]).
test(a_crisp_key_refuses_unsure) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(notification_made_in_writing, unsure)], [wrong_type(notification_made_in_writing)]).
test(a_duplicate_is_only_a_duplicate) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, x), attribute(entity_class, y)], [duplicate_key(entity_class)]).
test(an_unknown_key_is_named_once) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(foo, 1), attribute(foo, 2)], [unknown_key(foo)]).
test(two_variable_keys_are_two_keys) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(First, true), attribute(Second, true)], Problems),
    Problems = [unknown_key(NamedFirst), unknown_key(NamedSecond)],
    NamedFirst == First,
    NamedSecond == Second.
test(one_variable_key_twice_is_one_key) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(Key, true), attribute(Key, false)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(a_partial_list_is_not_a_profile) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, operator_of_essential_services)|_], [wrong_type(profile)]).
test(a_foreign_element_is_not_a_profile) :-
    uk_nis_regulations_incident_reporting_input_problems([foo], [wrong_type(profile)]).
test(an_unbound_value_is_wrong_type) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, _)], [wrong_type(entity_class)]).
