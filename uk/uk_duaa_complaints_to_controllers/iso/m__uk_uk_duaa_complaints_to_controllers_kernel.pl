% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_kernel, [uk_duaa_complaints_to_controllers_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

uk_duaa_complaints_to_controllers_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [is_a_controller, steps_taken_to_facilitate_complaints, complaint_received_under_section_164a, enquiries_made_to_extent_appropriate, complainant_informed_about_progress, appropriate_response_steps_taken_without_undue_delay, complainant_informed_of_outcome_without_undue_delay],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(is_a_controller, boolean).
key_type(steps_taken_to_facilitate_complaints, judgement).
key_type(complaint_received_under_section_164a, boolean).
key_type(enquiries_made_to_extent_appropriate, judgement).
key_type(complainant_informed_about_progress, judgement).
key_type(appropriate_response_steps_taken_without_undue_delay, judgement).
key_type(complainant_informed_of_outcome_without_undue_delay, judgement).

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

identical_member_t(_, [], false).
identical_member_t(Key, [Known|_], true) :-
    Key == Known.
identical_member_t(Key, [Known|Knowns], T) :-
    Key \== Known,
    identical_member_t(Key, Knowns, T).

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
    uk_duaa_complaints_to_controllers_input_problems([], []).
test(a_well_formed_profile_has_no_problem) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, unsure)], []).
test(a_duplicate_key_is_named_once) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(is_a_controller, true), attribute(is_a_controller, maybe)], [duplicate_key(is_a_controller)]).
test(a_crisp_key_given_unsure_is_wrong_type) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(complaint_received_under_section_164a, unsure)], [wrong_type(complaint_received_under_section_164a)]).
test(an_unbound_value_is_wrong_type) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(is_a_controller, _)], [wrong_type(is_a_controller)]).
test(two_unbound_keys_are_two_unknown_keys) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(First, 1), attribute(Second, 2)], Problems),
    Problems == [unknown_key(First), unknown_key(Second)].
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(Same, 1), attribute(Same, 2)], Problems),
    Problems == [unknown_key(Same)].
test(a_key_compound_holding_a_variable_is_not_an_attribute_list) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(foo(_), 1)], [wrong_type(profile)]).
test(an_unbound_profile_is_wrong_type) :-
    uk_duaa_complaints_to_controllers_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_wrong_type) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(is_a_controller, true)|_], [wrong_type(profile)]).
test(the_check_has_exactly_one_solution) :-
    findall(Problems, uk_duaa_complaints_to_controllers_input_problems([attribute(other, 1), attribute(is_a_controller, yes), attribute(other, 2)], Problems), Solutions),
    Solutions == [[wrong_type(is_a_controller), unknown_key(other)]].
