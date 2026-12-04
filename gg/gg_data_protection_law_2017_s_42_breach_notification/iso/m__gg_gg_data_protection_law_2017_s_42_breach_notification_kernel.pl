% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).

gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [personal_data_breach_occurred, personal_data_breach, party_role, breach_unlikely_to_result_in_any_risk_to_significant_interests, breach_likely_to_pose_high_risk_to_significant_interests, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_given_in_writing, notification_made_as_soon_as_practicable, hours_from_awareness_to_notification, notification_within_72_hours_practicable, notification_describes_nature_of_breach, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_explains_reasons_for_delay],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(personal_data_breach_occurred, judgement).
key_type(personal_data_breach, judgement).
key_type(party_role, party_role_value).
key_type(breach_unlikely_to_result_in_any_risk_to_significant_interests, judgement).
key_type(breach_likely_to_pose_high_risk_to_significant_interests, judgement).
key_type(appropriate_protection_measures_applied_to_affected_data, judgement).
key_type(subsequent_measures_ensure_high_risk_no_longer_likely, judgement).
key_type(communication_would_involve_disproportionate_effort, judgement).
key_type(notification_given_in_writing, boolean).
key_type(notification_made_as_soon_as_practicable, judgement).
key_type(hours_from_awareness_to_notification, non_negative_integer).
key_type(notification_within_72_hours_practicable, judgement).
key_type(notification_describes_nature_of_breach, boolean).
key_type(notification_gives_contact_point, boolean).
key_type(notification_describes_likely_consequences, boolean).
key_type(notification_describes_measures_taken_or_proposed, boolean).
key_type(notification_explains_reasons_for_delay, boolean).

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
    added_check_t(ValueInType, Key, Value, ValueChecked),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueChecked, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

added_check_t(false, _, _, false).
added_check_t(true, Key, Value, T) :-
    memberd_t(Key, [hours_from_awareness_to_notification], HasUpperBound),
    upper_bound_t(HasUpperBound, Value, T).

upper_bound_t(false, _, true).
upper_bound_t(true, Value, true) :-
    Value #< 100001.
upper_bound_t(true, Value, false) :-
    Value #> 100000.

value_in_type_t(Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, T).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, T) :-
    in_type_t(Type, Value, T).

in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(party_role_value, Value, T) :-
    in_type_t(enum([controller, processor]), Value, T).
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

test(an_empty_profile_has_no_problem) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([], []).
test(the_hours_upper_end_is_in_type) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(hours_from_awareness_to_notification, 100000)], []).
test(the_hours_above_the_upper_end_are_wrong_type) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(hours_from_awareness_to_notification, 100001)], [wrong_type(hours_from_awareness_to_notification)]).
test(negative_hours_are_wrong_type) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(hours_from_awareness_to_notification, -1)], [wrong_type(hours_from_awareness_to_notification)]).
test(zero_hours_are_in_type) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(hours_from_awareness_to_notification, 0)], []).
test(unsure_on_a_boolean_is_wrong_type) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(notification_given_in_writing, unsure)], [wrong_type(notification_given_in_writing)]).
test(unsure_on_the_shared_breach_key_is_in_type) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(personal_data_breach_occurred, unsure)], []).
test(a_duplicate_key_is_named_once) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(party_role, controller), attribute(party_role, banana)], [duplicate_key(party_role)]).
test(an_unknown_key_value_is_never_checked) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(colour, _), attribute(colour, 7)], [unknown_key(colour)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(_, [wrong_type(profile)]).
test(the_check_has_one_answer) :-
    findall(Problems, gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(hours_from_awareness_to_notification, 72)], Problems), Answers),
    Answers == [[]].

test(the_hours_above_the_upper_end_are_not_accepted, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(hours_from_awareness_to_notification, 100001)], []).
