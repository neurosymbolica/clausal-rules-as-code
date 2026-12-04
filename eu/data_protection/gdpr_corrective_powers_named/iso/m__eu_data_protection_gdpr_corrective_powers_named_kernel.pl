% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_corrective_powers_named_kernel, [gdpr_corrective_powers_named_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

gdpr_corrective_powers_named_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [intended_processing_likely_to_infringe, processing_has_infringed, data_subject_request_to_exercise_rights_made, processing_not_in_compliance, personal_data_breach_occurred, rectification_erasure_or_restriction_ground_met, certification_issued_or_applied_for, certification_requirements_not_met, data_flows_to_third_country_or_international_organisation],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(intended_processing_likely_to_infringe, judgement).
key_type(processing_has_infringed, judgement).
key_type(data_subject_request_to_exercise_rights_made, boolean).
key_type(processing_not_in_compliance, judgement).
key_type(personal_data_breach_occurred, boolean).
key_type(rectification_erasure_or_restriction_ground_met, judgement).
key_type(certification_issued_or_applied_for, boolean).
key_type(certification_requirements_not_met, judgement).
key_type(data_flows_to_third_country_or_international_organisation, boolean).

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

test(an_empty_profile_has_no_problem) :-
    gdpr_corrective_powers_named_input_problems([], Problems),
    Problems == [].
test(a_well_typed_profile_has_no_problem) :-
    gdpr_corrective_powers_named_input_problems([attribute(processing_has_infringed, unsure), attribute(personal_data_breach_occurred, true)], Problems),
    Problems == [].
test(unsure_for_a_crisp_key_is_wrong_type) :-
    gdpr_corrective_powers_named_input_problems([attribute(personal_data_breach_occurred, unsure)], Problems),
    Problems == [wrong_type(personal_data_breach_occurred)].
test(an_attested_value_is_wrong_type) :-
    gdpr_corrective_powers_named_input_problems([attribute(processing_has_infringed, attested(finding))], Problems),
    Problems == [wrong_type(processing_has_infringed)].
test(a_repeated_key_is_a_duplicate_only) :-
    gdpr_corrective_powers_named_input_problems([attribute(processing_has_infringed, true), attribute(processing_has_infringed, bogus)], Problems),
    Problems == [duplicate_key(processing_has_infringed)].
test(an_unbound_profile_is_not_an_attribute_list) :-
    gdpr_corrective_powers_named_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    gdpr_corrective_powers_named_input_problems([attribute(processing_has_infringed, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(a_stray_element_is_not_an_attribute_list) :-
    gdpr_corrective_powers_named_input_problems([attribute(processing_has_infringed, true), stray], Problems),
    Problems == [wrong_type(profile)].
test(variable_keys_are_unknown_as_given) :-
    gdpr_corrective_powers_named_input_problems([attribute(First, true), attribute(Second, true), attribute(First, false)], Problems),
    Problems == [unknown_key(First), unknown_key(Second)].
test(contract_problems_come_before_unknown_keys) :-
    gdpr_corrective_powers_named_input_problems([attribute(stranger, true), attribute(processing_has_infringed, maybe)], Problems),
    Problems == [wrong_type(processing_has_infringed), unknown_key(stranger)].
test(the_check_has_exactly_one_answer) :-
    findall(Problems, gdpr_corrective_powers_named_input_problems([attribute(stranger, true), attribute(stranger, false)], Problems), Answers),
    Answers == [[unknown_key(stranger)]].

test(a_well_typed_profile_is_not_refused, fail) :-
    gdpr_corrective_powers_named_input_problems([attribute(processing_has_infringed, unsure)], [_|_]).
