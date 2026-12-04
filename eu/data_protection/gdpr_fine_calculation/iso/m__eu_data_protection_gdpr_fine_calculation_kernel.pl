% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_kernel, [gdpr_fine_calculation_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

gdpr_fine_calculation_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [infringed_provisions, infringements_concern_same_or_linked_processing_operations, infringements_intentional_or_negligent, infringer_is_undertaking, total_worldwide_annual_turnover_in_euros, infringement_seriousness_level, proposed_fine_amount_in_euro_cents, appropriate_measures_taken_to_mitigate_damage, controller_or_processor_went_above_and_beyond_its_obligations, relevant_previous_infringements_established, cooperation_limited_or_avoided_negative_consequences, infringement_notified_of_own_motion_before_authority_knew, notification_required_by_specific_notification_obligation, measures_previously_ordered_on_same_subject_matter, previously_ordered_measures_complied_with, reinforced_commitment_beyond_measures_ordered, adheres_to_approved_code_of_conduct_or_certification_mechanism, failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, financial_benefit_gained_from_infringement, calculated_amount_is_effective, calculated_amount_is_proportionate, calculated_amount_is_dissuasive, inability_to_pay_criteria_met],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(infringed_provisions, non_empty_list(provision)).
key_type(infringements_concern_same_or_linked_processing_operations, judgement).
key_type(infringements_intentional_or_negligent, judgement).
key_type(infringer_is_undertaking, judgement).
key_type(total_worldwide_annual_turnover_in_euros, non_negative_integer).
key_type(infringement_seriousness_level, seriousness_level).
key_type(proposed_fine_amount_in_euro_cents, non_negative_integer).
key_type(appropriate_measures_taken_to_mitigate_damage, judgement).
key_type(controller_or_processor_went_above_and_beyond_its_obligations, judgement).
key_type(relevant_previous_infringements_established, judgement).
key_type(cooperation_limited_or_avoided_negative_consequences, judgement).
key_type(infringement_notified_of_own_motion_before_authority_knew, judgement).
key_type(notification_required_by_specific_notification_obligation, judgement).
key_type(measures_previously_ordered_on_same_subject_matter, judgement).
key_type(previously_ordered_measures_complied_with, judgement).
key_type(reinforced_commitment_beyond_measures_ordered, judgement).
key_type(adheres_to_approved_code_of_conduct_or_certification_mechanism, judgement).
key_type(failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, judgement).
key_type(financial_benefit_gained_from_infringement, judgement).
key_type(calculated_amount_is_effective, judgement).
key_type(calculated_amount_is_proportionate, judgement).
key_type(calculated_amount_is_dissuasive, judgement).
key_type(inability_to_pay_criteria_met, judgement).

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

in_type_t(provision, Value, T) :-
    in_type_t(atom, Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(seriousness_level, Value, T) :-
    in_type_t(enum([low_seriousness, medium_seriousness, high_seriousness, unsure]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).
in_type_t(non_negative_integer, Value, T) :-
    non_negative_integer_t(Value, T).
in_type_t(non_empty_list(Type), Value, T) :-
    non_empty_list_in_type_t(Value, Type, T).
in_type_t(atom, Value, T) :-
    atom_t(Value, T).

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

atom_t(Value, true) :-
    atom(Value),
    Value \== [].
atom_t(Value, false) :-
    Value == [].
atom_t(Value, false) :-
    integer(Value).
atom_t(Value, false) :-
    float(Value).
atom_t(Value, false) :-
    compound(Value).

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
