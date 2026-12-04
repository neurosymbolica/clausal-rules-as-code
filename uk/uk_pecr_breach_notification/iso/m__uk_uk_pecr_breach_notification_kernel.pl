% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

uk_pecr_breach_notification_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, authority_required_individual_notification, breach_likely_to_adversely_affect_subscriber_or_user, protection_measures_demonstrated_to_authority, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, delay_justified_by_reasons, notification_describes_nature_of_breach, notification_describes_consequences_of_breach, notification_describes_measures_taken_or_proposed, communication_made_without_undue_delay, communication_describes_nature_of_breach, communication_gives_contact_point, communication_recommends_mitigation_measures],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    contradictory_problems(Profile, ContradictionProblems),
    append(UnknownKeyProblems, ContradictionProblems, LaterProblems),
    key_problems(Keys, Profile, LaterProblems, Problems).

key_type(breach_provider_of_public_electronic_communications_service, judgement).
key_type(personal_data_breach_occurred, judgement).
key_type(authority_required_individual_notification, boolean).
key_type(breach_likely_to_adversely_affect_subscriber_or_user, judgement).
key_type(protection_measures_demonstrated_to_authority, boolean).
key_type(notification_made_without_undue_delay, judgement).
key_type(notification_accompanied_by_reasons_for_delay, boolean).
key_type(delay_justified_by_reasons, judgement).
key_type(notification_describes_nature_of_breach, boolean).
key_type(notification_describes_consequences_of_breach, boolean).
key_type(notification_describes_measures_taken_or_proposed, boolean).
key_type(communication_made_without_undue_delay, judgement).
key_type(communication_describes_nature_of_breach, boolean).
key_type(communication_gives_contact_point, boolean).
key_type(communication_recommends_mitigation_measures, boolean).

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
attribute_t(Element, T) :-
    nonvar(Element),
    Element = attribute(Key, _),
    key_shape_t(Key, T).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

key_shape_t(Key, true) :-
    var(Key).
key_shape_t(Key, T) :-
    nonvar(Key),
    term_variables(Key, Variables),
    no_variables_t(Variables, T).

no_variables_t([], true).
no_variables_t([_|_], false).

identity_member_t(_, [], false).
identity_member_t(Item, [Element|_], true) :-
    Element == Item.
identity_member_t(Item, [Element|Elements], T) :-
    Element \== Item,
    identity_member_t(Item, Elements, T).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    identity_member_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

contradictory_problems(Profile, Problems) :-
    key_occurrences(Profile, delay_justified_by_reasons, JustifiedOccurrences),
    key_occurrences(Profile, notification_accompanied_by_reasons_for_delay, ReasonsOccurrences),
    contradictory_pair_problems(JustifiedOccurrences, ReasonsOccurrences, Profile, Problems).

contradictory_pair_problems(none, _, _, []).
contradictory_pair_problems(many, _, _, []).
contradictory_pair_problems(one, none, _, []).
contradictory_pair_problems(one, many, _, []).
contradictory_pair_problems(one, one, Profile, Problems) :-
    key_value(Profile, delay_justified_by_reasons, JustifiedValue),
    key_value(Profile, notification_accompanied_by_reasons_for_delay, ReasonsValue),
    value_identical_t(JustifiedValue, true, JustifiedTrue),
    value_identical_t(ReasonsValue, false, ReasonsFalse),
    truth_and(JustifiedTrue, ReasonsFalse, Contradictory),
    contradiction_problem(Contradictory, Problems).

contradiction_problem(true, [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
contradiction_problem(false, []).

key_value([attribute(ElementKey, Value)|_], Key, Value) :-
    ElementKey == Key.
key_value([attribute(ElementKey, _)|Elements], Key, Value) :-
    ElementKey \== Key,
    key_value(Elements, Key, Value).

value_identical_t(Value, Atom, true) :-
    Value == Atom.
value_identical_t(Value, Atom, false) :-
    Value \== Atom.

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
