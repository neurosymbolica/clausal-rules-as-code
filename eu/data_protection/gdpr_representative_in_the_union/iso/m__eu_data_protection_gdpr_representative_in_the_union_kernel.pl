% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_kernel, [gdpr_representative_in_the_union_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

gdpr_representative_in_the_union_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [representative_requirement, representative_designated, representative_member_state, data_subject_member_states, mandate_covers_supervisory_authorities, mandate_covers_data_subjects, mandate_covers_all_issues_related_to_processing, issue_related_to_processing, addresser],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(representative_requirement, requirement).
key_type(representative_designated, boolean).
key_type(representative_member_state, representative_state).
key_type(data_subject_member_states, non_empty_list(member_state)).
key_type(mandate_covers_supervisory_authorities, boolean).
key_type(mandate_covers_data_subjects, boolean).
key_type(mandate_covers_all_issues_related_to_processing, judgement).
key_type(issue_related_to_processing, judgement).
key_type(addresser, addresser_kind).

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
attribute_t(Element, Truth) :-
    nonvar(Element),
    Element = attribute(Key, _),
    key_shape_t(Key, Truth).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

key_shape_t(Key, true) :-
    var(Key).
key_shape_t(Key, true) :-
    atomic(Key).
key_shape_t(Key, Truth) :-
    compound(Key),
    term_variables(Key, Variables),
    compound_key_shape(Variables, Truth).

compound_key_shape([], true).
compound_key_shape([_|_], false).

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

in_type_t(requirement, Value, T) :-
    in_type_t(enum([required, exempt_art27_2_a, exempt_art27_2_b, not_applicable, not_reached]), Value, T).
in_type_t(representative_state, Value, T) :-
    in_type_t(enum([austria, belgium, bulgaria, croatia, cyprus, czechia, denmark, estonia, finland, france, germany, greece, hungary, ireland, italy, latvia, lithuania, luxembourg, malta, netherlands, poland, portugal, romania, slovakia, slovenia, spain, sweden, not_in_a_member_state]), Value, T).
in_type_t(member_state, Value, T) :-
    in_type_t(enum([austria, belgium, bulgaria, croatia, cyprus, czechia, denmark, estonia, finland, france, germany, greece, hungary, ireland, italy, latvia, lithuania, luxembourg, malta, netherlands, poland, portugal, romania, slovakia, slovenia, spain, sweden]), Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(addresser_kind, Value, T) :-
    in_type_t(enum([supervisory_authority, data_subject, other_addresser]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).
in_type_t(non_empty_list(Type), Value, T) :-
    non_empty_list_in_type_t(Value, Type, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).

list_in_type_t(Value, _, true) :-
    Value == [].
list_in_type_t([Element|Elements], Type, T) :-
    in_type_t(Type, Element, ElementInType),
    list_in_type_t(Elements, Type, ElementsInType),
    truth_and(ElementInType, ElementsInType, T).
list_in_type_t(Value, _, false) :-
    Value \== [],
    Value \= [_|_].

non_empty_list_in_type_t(Value, _, false) :-
    Value == [].
non_empty_list_in_type_t(Value, Type, T) :-
    Value \== [],
    list_in_type_t(Value, Type, T).

test(an_empty_profile_has_no_problem) :-
    gdpr_representative_in_the_union_input_problems([], []).
test(a_well_formed_profile_has_no_problem) :-
    gdpr_representative_in_the_union_input_problems([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland, france])], []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    gdpr_representative_in_the_union_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, data_subject)|_], [wrong_type(profile)]).
test(a_compound_key_holding_a_variable_is_not_an_attribute_list) :-
    gdpr_representative_in_the_union_input_problems([attribute(foo(_), x)], [wrong_type(profile)]).
test(a_non_attribute_element_is_not_an_attribute_list) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, data_subject), other], [wrong_type(profile)]).
test(unsure_on_a_crisp_key_is_wrong_type) :-
    gdpr_representative_in_the_union_input_problems([attribute(representative_designated, unsure)], [wrong_type(representative_designated)]).
test(unsure_on_a_judgement_key_is_well_typed) :-
    gdpr_representative_in_the_union_input_problems([attribute(issue_related_to_processing, unsure)], []).
test(a_state_outside_the_union_is_wrong_type) :-
    gdpr_representative_in_the_union_input_problems([attribute(data_subject_member_states, [france, norway])], [wrong_type(data_subject_member_states)]).
test(an_empty_data_subject_list_is_wrong_type) :-
    gdpr_representative_in_the_union_input_problems([attribute(data_subject_member_states, [])], [wrong_type(data_subject_member_states)]).
test(a_status_compound_requirement_is_wrong_type) :-
    gdpr_representative_in_the_union_input_problems([attribute(representative_requirement, indeterminate([x]))], [wrong_type(representative_requirement)]).
test(a_duplicate_key_is_named_once_and_its_values_are_not_read) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, banana), attribute(addresser, banana)], [duplicate_key(addresser)]).
test(two_different_variable_keys_are_two_unknown_keys) :-
    gdpr_representative_in_the_union_input_problems([attribute(First, a), attribute(Second, b)], [unknown_key(FirstNamed), unknown_key(SecondNamed)]),
    FirstNamed == First,
    SecondNamed == Second.
test(one_variable_key_used_twice_is_one_unknown_key) :-
    gdpr_representative_in_the_union_input_problems([attribute(Key, a), attribute(Key, b)], [unknown_key(Named)]),
    Named == Key.

test(a_well_formed_profile_is_not_wrong_type, fail) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, data_subject)], [wrong_type(_)|_]).
