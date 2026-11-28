% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative_kernel, [uk_gdpr_art27_representative_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

uk_gdpr_art27_representative_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [established_in_united_kingdom, processing_in_context_of_establishment_activities, relevant_processing_of_personal_data, data_subjects_in_united_kingdom, offering_goods_or_services_to_data_subjects_in_united_kingdom, monitoring_behaviour_of_data_subjects_in_united_kingdom, party_role, domestic_law_applies_by_public_international_law, public_authority_or_body, occasional_processing, special_or_criminal_data_on_large_scale, unlikely_to_result_in_risk, representative_designated, representative_designated_in_writing, representative_in_united_kingdom, representative_mandated_to_be_addressed_by_commission_and_data_subjects, mandate_covers_all_issues_related_to_processing],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(established_in_united_kingdom, boolean).
key_type(processing_in_context_of_establishment_activities, judgement).
key_type(relevant_processing_of_personal_data, judgement).
key_type(data_subjects_in_united_kingdom, boolean).
key_type(offering_goods_or_services_to_data_subjects_in_united_kingdom, judgement).
key_type(monitoring_behaviour_of_data_subjects_in_united_kingdom, judgement).
key_type(party_role, enum([controller, processor])).
key_type(domestic_law_applies_by_public_international_law, judgement).
key_type(public_authority_or_body, boolean).
key_type(occasional_processing, judgement).
key_type(special_or_criminal_data_on_large_scale, judgement).
key_type(unlikely_to_result_in_risk, judgement).
key_type(representative_designated, boolean).
key_type(representative_designated_in_writing, boolean).
key_type(representative_in_united_kingdom, boolean).
key_type(representative_mandated_to_be_addressed_by_commission_and_data_subjects, boolean).
key_type(mandate_covers_all_issues_related_to_processing, boolean).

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
identical_member_t(Term, [Item|_], true) :-
    Term == Item.
identical_member_t(Term, [Item|Items], T) :-
    Term \== Item,
    identical_member_t(Term, Items, T).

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
    uk_gdpr_art27_representative_input_problems([], []).
test(a_good_profile_has_no_problem) :-
    uk_gdpr_art27_representative_input_problems([attribute(established_in_united_kingdom, false), attribute(party_role, controller), attribute(occasional_processing, unsure)], []).
test(a_non_list_is_not_a_profile) :-
    uk_gdpr_art27_representative_input_problems(profile, [wrong_type(profile)]).
test(an_unbound_profile_is_not_a_profile) :-
    uk_gdpr_art27_representative_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_not_a_profile) :-
    uk_gdpr_art27_representative_input_problems([attribute(party_role, controller)|_], [wrong_type(profile)]).
test(an_unbound_element_is_not_a_profile) :-
    uk_gdpr_art27_representative_input_problems([_], [wrong_type(profile)]).
test(a_compound_key_holding_a_variable_is_not_a_profile) :-
    uk_gdpr_art27_representative_input_problems([attribute(key(_), true)], [wrong_type(profile)]).
test(a_duplicate_key_is_named_once) :-
    uk_gdpr_art27_representative_input_problems([attribute(party_role, controller), attribute(party_role, joint)], [duplicate_key(party_role)]).
test(a_wrong_value_is_named) :-
    uk_gdpr_art27_representative_input_problems([attribute(public_authority_or_body, unsure)], [wrong_type(public_authority_or_body)]).
test(an_unbound_value_is_a_wrong_type) :-
    uk_gdpr_art27_representative_input_problems([attribute(occasional_processing, _)], [wrong_type(occasional_processing)]).
test(an_unknown_key_value_is_not_checked) :-
    uk_gdpr_art27_representative_input_problems([attribute(colour, _), attribute(colour, blue)], [unknown_key(colour)]).
test(an_unbound_key_is_named_as_given) :-
    uk_gdpr_art27_representative_input_problems([attribute(Key, true), attribute(Key, false)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(two_unbound_keys_are_two_keys) :-
    uk_gdpr_art27_representative_input_problems([attribute(First, true), attribute(Second, true)], Problems),
    Problems = [unknown_key(NamedFirst), unknown_key(NamedSecond)],
    NamedFirst == First,
    NamedSecond == Second.
test(a_wrong_type_comes_before_an_unknown_key) :-
    uk_gdpr_art27_representative_input_problems([attribute(colour, blue), attribute(party_role, joint)], [wrong_type(party_role), unknown_key(colour)]).

test(a_good_profile_is_not_refused, fail) :-
    uk_gdpr_art27_representative_input_problems([attribute(party_role, processor)], [_|_]).
