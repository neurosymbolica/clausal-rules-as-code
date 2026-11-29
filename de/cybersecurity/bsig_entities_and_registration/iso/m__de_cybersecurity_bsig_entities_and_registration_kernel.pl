% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration_kernel, [bsig_entities_and_registration_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

bsig_entities_and_registration_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [excluded_under_section_28_absatz_8, operator_of_critical_facility, entity_of_the_federal_administration, einrichtungsart, qualified_trust_service_provider, offers_goods_or_services_for_payment, activities_of_the_einrichtungsart_negligible, employee_count, annual_turnover_euro, annual_balance_sheet_total_euro, federal_body_named_in_section_29_absatz_3, einrichtungsart_named_in_section_60_absatz_1_satz_1],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(excluded_under_section_28_absatz_8, boolean).
key_type(operator_of_critical_facility, boolean).
key_type(entity_of_the_federal_administration, boolean).
key_type(einrichtungsart, einrichtungsart_atom).
key_type(qualified_trust_service_provider, boolean).
key_type(offers_goods_or_services_for_payment, boolean).
key_type(activities_of_the_einrichtungsart_negligible, judgement).
key_type(employee_count, non_negative_integer).
key_type(annual_turnover_euro, non_negative_integer).
key_type(annual_balance_sheet_total_euro, non_negative_integer).
key_type(federal_body_named_in_section_29_absatz_3, boolean).
key_type(einrichtungsart_named_in_section_60_absatz_1_satz_1, boolean).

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

in_type_t(einrichtungsart_atom, Value, T) :-
    in_type_t(enum([anlage_1_nummer_1_1_1, anlage_1_nummer_1_1_2, anlage_1_nummer_1_1_3, anlage_1_nummer_1_1_4, anlage_1_nummer_1_1_5, anlage_1_nummer_1_1_6, anlage_1_nummer_1_1_7, anlage_1_nummer_1_1_8, anlage_1_nummer_1_1_9, anlage_1_nummer_1_2_1, anlage_1_nummer_1_3_1, anlage_1_nummer_1_3_2, anlage_1_nummer_1_3_3, anlage_1_nummer_1_4_1, anlage_1_nummer_1_4_2, anlage_1_nummer_1_4_3, anlage_1_nummer_1_4_4, anlage_1_nummer_1_4_5, anlage_1_nummer_1_4_6, anlage_1_nummer_1_4_7, anlage_1_nummer_1_4_8, anlage_1_nummer_2_1_1, anlage_1_nummer_2_1_2, anlage_1_nummer_2_1_3, anlage_1_nummer_2_2_1, anlage_1_nummer_2_2_2, anlage_1_nummer_2_3_1, anlage_1_nummer_2_3_2, anlage_1_nummer_2_3_3, anlage_1_nummer_2_4_1, anlage_1_nummer_2_4_2, anlage_1_nummer_3_1_1, anlage_1_nummer_3_2_1, anlage_1_nummer_3_2_2, anlage_1_nummer_4_1_1, anlage_1_nummer_4_1_2, anlage_1_nummer_4_1_3, anlage_1_nummer_4_1_4, anlage_1_nummer_4_1_5, anlage_1_nummer_5_1_1, anlage_1_nummer_5_2_1, anlage_1_nummer_6_1_1, anlage_1_nummer_6_1_2, anlage_1_nummer_6_1_3, anlage_1_nummer_6_1_4, anlage_1_nummer_6_1_5, anlage_1_nummer_6_1_6, anlage_1_nummer_6_1_7, anlage_1_nummer_6_1_8, anlage_1_nummer_6_1_9, anlage_1_nummer_6_1_10, anlage_1_nummer_6_1_11, anlage_1_nummer_7_1_1, anlage_2_nummer_1_1_1, anlage_2_nummer_2_1_1, anlage_2_nummer_3_1_1, anlage_2_nummer_4_1_1, anlage_2_nummer_5_1_1, anlage_2_nummer_5_2_1, anlage_2_nummer_5_3_1, anlage_2_nummer_5_4_1, anlage_2_nummer_5_5_1, anlage_2_nummer_5_6_1, anlage_2_nummer_6_1_1, anlage_2_nummer_6_1_2, anlage_2_nummer_6_1_3, anlage_2_nummer_7_1_1, domain_name_registry_dienstleister, none_of_the_listed_einrichtungsarten]), Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).
in_type_t(non_negative_integer, Value, T) :-
    non_negative_integer_t(Value, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).

integer_t(Value, true) :-
    integer(Value).
integer_t(Value, false) :-
    float(Value).
integer_t(Value, false) :-
    atom(Value).
integer_t(Value, false) :-
    compound(Value).

non_negative_integer_t(Value, T) :-
    integer_t(Value, IsInteger),
    not_below_zero_t(IsInteger, Value, T).

not_below_zero_t(false, _, false).
not_below_zero_t(true, Value, true) :-
    Value >= 0.
not_below_zero_t(true, Value, false) :-
    Value < 0.
