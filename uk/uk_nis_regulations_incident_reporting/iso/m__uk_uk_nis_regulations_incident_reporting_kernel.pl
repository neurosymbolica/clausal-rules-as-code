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
    Keys = [entity_class, significant_impact_on_continuity_of_essential_service, substantial_impact_on_provision_of_digital_service, digital_service_provider_has_information_to_assess_impact, operator_notification_without_undue_delay, provider_notification_without_undue_delay],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(entity_class, enum([operator_of_essential_services, relevant_digital_service_provider])).
key_type(significant_impact_on_continuity_of_essential_service, judgement).
key_type(substantial_impact_on_provision_of_digital_service, judgement).
key_type(digital_service_provider_has_information_to_assess_impact, boolean).
key_type(operator_notification_without_undue_delay, judgement).
key_type(provider_notification_without_undue_delay, judgement).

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
    identical_member_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

identical_member_t(_, [], false).
identical_member_t(Term, [Element|_], true) :-
    Term == Element.
identical_member_t(Term, [Element|Elements], T) :-
    Term \== Element,
    identical_member_t(Term, Elements, T).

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

test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, operator_of_essential_services), attribute(significant_impact_on_continuity_of_essential_service, unsure)], Problems), Answers),
    Answers == [[]].
test(an_empty_profile_has_no_problem) :-
    uk_nis_regulations_incident_reporting_input_problems([], []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    uk_nis_regulations_incident_reporting_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, operator_of_essential_services)|_], [wrong_type(profile)]).
test(a_stray_element_is_not_an_attribute_list) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, operator_of_essential_services), stray], [wrong_type(profile)]).
test(a_repeated_key_is_a_duplicate_and_not_a_wrong_type) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, banana), attribute(entity_class, banana)], [duplicate_key(entity_class)]).
test(a_crisp_key_given_unsure_is_a_wrong_type) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(digital_service_provider_has_information_to_assess_impact, unsure)], [wrong_type(digital_service_provider_has_information_to_assess_impact)]).
test(an_unbound_value_is_a_wrong_type) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(operator_notification_without_undue_delay, _)], [wrong_type(operator_notification_without_undue_delay)]).
test(an_unbound_key_is_an_unknown_key) :-
    findall(Key - Problems, uk_nis_regulations_incident_reporting_input_problems([attribute(Key, true)], Problems), Answers),
    Answers = [AnswerKey - [unknown_key(ProblemKey)]],
    AnswerKey == ProblemKey,
    var(AnswerKey).
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(First, true), attribute(Second, true), attribute(First, false)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == First,
    SecondNamed == Second.
test(problems_follow_contract_order_then_unknown_keys) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(colour, red), attribute(provider_notification_without_undue_delay, maybe), attribute(entity_class, operator_of_essential_services), attribute(entity_class, operator_of_essential_services), attribute(colour, blue)], [duplicate_key(entity_class), wrong_type(provider_notification_without_undue_delay), unknown_key(colour)]).

test(a_well_formed_profile_is_not_wrong_type, fail) :-
    uk_nis_regulations_incident_reporting_input_problems([attribute(entity_class, relevant_digital_service_provider)], [wrong_type(profile)]).
