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
    contract_keys(Keys),
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    contradiction_problems(Profile, ContradictionProblems),
    append(UnknownKeyProblems, ContradictionProblems, LaterProblems),
    key_problems(Keys, Profile, LaterProblems, Problems).

contract_keys([breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, authority_required_individual_notification, breach_likely_to_adversely_affect_subscriber_or_user, protection_measures_demonstrated_to_authority, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, delay_justified_by_reasons, notification_describes_nature_of_breach, notification_describes_consequences_of_breach, notification_describes_measures_taken_or_proposed, communication_made_without_undue_delay, communication_describes_nature_of_breach, communication_gives_contact_point, communication_recommends_mitigation_measures]).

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

identical_member_t(_, [], false).
identical_member_t(Term, [Element|_], true) :-
    Term == Element.
identical_member_t(Term, [Element|Elements], T) :-
    Term \== Element,
    identical_member_t(Term, Elements, T).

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

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_and(true, T, T).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, T, T).

contradiction_problems(Profile, Problems) :-
    single_value_is_t(Profile, delay_justified_by_reasons, true, JustifiedTrue),
    single_value_is_t(Profile, notification_accompanied_by_reasons_for_delay, false, ReasonsFalse),
    truth_and(JustifiedTrue, ReasonsFalse, Contradictory),
    contradiction_list(Contradictory, Problems).

contradiction_list(true, [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
contradiction_list(false, []).

single_value_is_t(Profile, Key, Wanted, T) :-
    key_occurrences(Profile, Key, Occurrences),
    occurrence_value_is_t(Occurrences, Profile, Key, Wanted, T).

occurrence_value_is_t(none, _, _, _, false).
occurrence_value_is_t(many, _, _, _, false).
occurrence_value_is_t(one, Profile, Key, Wanted, T) :-
    values_identical_t(Profile, Key, Wanted, T).

values_identical_t([], _, _, true).
values_identical_t([attribute(ElementKey, Value)|Elements], Key, Wanted, T) :-
    ElementKey == Key,
    identical_t(Value, Wanted, ValueIdentical),
    values_identical_t(Elements, Key, Wanted, RestIdentical),
    truth_and(ValueIdentical, RestIdentical, T).
values_identical_t([attribute(ElementKey, _)|Elements], Key, Wanted, T) :-
    ElementKey \== Key,
    values_identical_t(Elements, Key, Wanted, T).

identical_t(Value, Wanted, true) :-
    Value == Wanted.
identical_t(Value, Wanted, false) :-
    Value \== Wanted.

test(a_well_formed_profile_has_no_problem) :-
    uk_pecr_breach_notification_input_problems([attribute(personal_data_breach_occurred, unsure)], []).
test(the_empty_profile_has_no_problem) :-
    uk_pecr_breach_notification_input_problems([], []).
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    uk_pecr_breach_notification_input_problems(profile, [wrong_type(profile)]).
test(a_partial_list_is_not_a_profile) :-
    uk_pecr_breach_notification_input_problems([attribute(personal_data_breach_occurred, true)|_], [wrong_type(profile)]).
test(a_compound_key_holding_a_variable_is_not_a_profile) :-
    uk_pecr_breach_notification_input_problems([attribute(key(_), true)], [wrong_type(profile)]).
test(an_unbound_key_is_an_unknown_key) :-
    uk_pecr_breach_notification_input_problems([attribute(Key, anything)], Problems),
    Problems == [unknown_key(Key)].
test(two_unbound_keys_are_two_unknown_keys) :-
    uk_pecr_breach_notification_input_problems([attribute(First, one), attribute(Second, two), attribute(First, three)], Problems),
    Problems == [unknown_key(First), unknown_key(Second)].
test(a_duplicate_key_is_not_also_a_wrong_type) :-
    uk_pecr_breach_notification_input_problems([attribute(personal_data_breach_occurred, true), attribute(personal_data_breach_occurred, maybe)], [duplicate_key(personal_data_breach_occurred)]).
test(an_unsure_boolean_is_a_wrong_type) :-
    uk_pecr_breach_notification_input_problems([attribute(protection_measures_demonstrated_to_authority, unsure)], [wrong_type(protection_measures_demonstrated_to_authority)]).
test(an_unbound_value_is_a_wrong_type) :-
    uk_pecr_breach_notification_input_problems([attribute(personal_data_breach_occurred, _)], [wrong_type(personal_data_breach_occurred)]).
test(the_contradictory_pair_is_refused) :-
    uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
test(justified_reasons_that_were_given_are_not_contradictory) :-
    uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, true)], []).
test(problems_come_in_the_stated_order) :-
    uk_pecr_breach_notification_input_problems([attribute(extra_key, 1), attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false), attribute(personal_data_breach_occurred, 7)], [wrong_type(personal_data_breach_occurred), unknown_key(extra_key), contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
test(the_check_has_exactly_one_answer) :-
    findall(Problems, uk_pecr_breach_notification_input_problems([attribute(extra_key, 1), attribute(extra_key, 2)], Problems), Answers),
    Answers == [[unknown_key(extra_key)]].

test(a_wrong_type_profile_has_some_problem, fail) :-
    uk_pecr_breach_notification_input_problems(profile, []).
