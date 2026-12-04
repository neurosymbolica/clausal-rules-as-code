% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_kernel, [adgm_dpr_breach_notification_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(library(clpz)).

adgm_dpr_breach_notification_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [processing_within_material_scope, processing_for_personal_household_or_criminal_law_purposes, processing_in_context_of_adgm_establishment, personal_data_breach, actor_role, breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, protection_measures_applied_to_affected_data, subsequent_measures_make_high_risk_unlikely, communication_involves_disproportionate_effort, notified_without_undue_delay, hours_from_awareness_to_notification, notification_within_72_hours_feasible, notification_accompanied_by_reasons_for_delay, notification_describes_nature_of_breach, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(processing_within_material_scope, judgement).
key_type(processing_for_personal_household_or_criminal_law_purposes, judgement).
key_type(processing_in_context_of_adgm_establishment, judgement).
key_type(personal_data_breach, judgement).
key_type(actor_role, actor_role_value).
key_type(breach_unlikely_to_result_in_risk, judgement).
key_type(breach_likely_to_result_in_high_risk, judgement).
key_type(protection_measures_applied_to_affected_data, judgement).
key_type(subsequent_measures_make_high_risk_unlikely, judgement).
key_type(communication_involves_disproportionate_effort, judgement).
key_type(notified_without_undue_delay, judgement).
key_type(hours_from_awareness_to_notification, hours_from_awareness_count).
key_type(notification_within_72_hours_feasible, judgement).
key_type(notification_accompanied_by_reasons_for_delay, boolean).
key_type(notification_describes_nature_of_breach, boolean).
key_type(notification_gives_contact_point, boolean).
key_type(notification_describes_likely_consequences, boolean).
key_type(notification_describes_measures, boolean).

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
in_type_t(actor_role_value, Value, T) :-
    in_type_t(enum([controller, processor]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).
in_type_t(non_negative_integer, Value, T) :-
    non_negative_integer_t(Value, T).
in_type_t(hours_from_awareness_count, Value, T) :-
    non_negative_integer_t(Value, IsNonNegativeInteger),
    within_hours_maximum_t(IsNonNegativeInteger, Value, T).

within_hours_maximum_t(false, _, false).
within_hours_maximum_t(true, Value, true) :-
    Value #< 100001.
within_hours_maximum_t(true, Value, false) :-
    Value #> 100000.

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

test(an_empty_profile_has_no_problem) :-
    adgm_dpr_breach_notification_input_problems([], []).
test(hours_at_the_added_maximum_is_in_type) :-
    adgm_dpr_breach_notification_input_problems([attribute(hours_from_awareness_to_notification, 100000)], []).
test(hours_above_the_added_maximum_is_wrong_type) :-
    adgm_dpr_breach_notification_input_problems([attribute(hours_from_awareness_to_notification, 100001)], [wrong_type(hours_from_awareness_to_notification)]).
test(negative_hours_is_wrong_type) :-
    adgm_dpr_breach_notification_input_problems([attribute(hours_from_awareness_to_notification, -1)], [wrong_type(hours_from_awareness_to_notification)]).
test(unsure_role_is_wrong_type) :-
    adgm_dpr_breach_notification_input_problems([attribute(actor_role, unsure)], [wrong_type(actor_role)]).
test(unsure_judgement_is_in_type) :-
    adgm_dpr_breach_notification_input_problems([attribute(personal_data_breach, unsure)], []).
test(a_repeated_key_is_a_duplicate_only) :-
    adgm_dpr_breach_notification_input_problems([attribute(actor_role, controller), attribute(actor_role, banana)], [duplicate_key(actor_role)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    adgm_dpr_breach_notification_input_problems(_, [wrong_type(profile)]).
test(an_unknown_key_comes_after_contract_problems) :-
    adgm_dpr_breach_notification_input_problems([attribute(colour, blue), attribute(actor_role, unsure)], [wrong_type(actor_role), unknown_key(colour)]).
