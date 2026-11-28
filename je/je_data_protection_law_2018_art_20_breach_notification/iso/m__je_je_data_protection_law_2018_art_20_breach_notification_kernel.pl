% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2, key_state/3, judgement_pairs/3, referral_context/2, timing_context/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).

je_data_protection_law_2018_art_20_breach_notification_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    contract_keys(Keys),
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    contradiction_problems(Profile, ContradictionProblems),
    append(UnknownKeyProblems, ContradictionProblems, LaterProblems),
    key_problems(Keys, Profile, LaterProblems, Problems).

contract_keys([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, notification_made_in_writing, supervisory_authority_decision_on_communication, proportionate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures]).

key_type(breach_unlikely_to_result_in_risk, judgement).
key_type(breach_likely_to_result_in_high_risk, judgement).
key_type(delay_justified_by_reasons, judgement).
key_type(party_role, enum([controller, processor])).
key_type(notification_made_without_undue_delay, judgement).
key_type(notification_accompanied_by_reasons_for_delay, boolean).
key_type(notification_made_in_writing, boolean).
key_type(supervisory_authority_decision_on_communication, enum([no_decision, required_communication, decided_point_a_condition_met, decided_point_b_condition_met, decided_point_c_condition_met])).
key_type(proportionate_protection_measures_applied_to_affected_data, judgement).
key_type(subsequent_measures_ensure_high_risk_no_longer_likely, judgement).
key_type(communication_would_involve_disproportionate_effort, judgement).
key_type(notification_describes_nature_of_breach, boolean).
key_type(notification_gives_categories_and_approximate_numbers, boolean).
key_type(categories_and_approximate_numbers_possible, judgement).
key_type(notification_gives_contact_point, boolean).
key_type(notification_describes_likely_consequences, boolean).
key_type(notification_describes_measures_taken_or_proposed, boolean).
key_type(notification_describes_mitigation_measures, boolean).
key_type(mitigation_measures_appropriate, judgement).
key_type(information_not_possible_to_provide_at_the_same_time, judgement).
key_type(communication_made_without_undue_delay, judgement).
key_type(communication_describes_nature_in_clear_and_plain_language, judgement).
key_type(communication_gives_contact_point, boolean).
key_type(communication_describes_likely_consequences, boolean).
key_type(communication_describes_measures_taken_or_proposed, boolean).
key_type(communication_describes_mitigation_measures, boolean).

attribute_list_t(Term, false) :-
    var(Term).
attribute_list_t(Term, true) :-
    Term == [].
attribute_list_t(Term, Truth) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_t(Element, ElementIsAttribute),
    attribute_list_t(Elements, ElementsAreAttributes),
    truth_and(ElementIsAttribute, ElementsAreAttributes, Truth).
attribute_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_t(Element, false) :-
    var(Element).
attribute_t(Element, true) :-
    nonvar(Element),
    Element = attribute(Key, _),
    var(Key).
attribute_t(Element, Truth) :-
    nonvar(Element),
    Element = attribute(Key, _),
    nonvar(Key),
    term_variables(Key, Variables),
    no_variables_t(Variables, Truth).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

no_variables_t([], true).
no_variables_t([_|_], false).

identical_t(Left, Right, true) :-
    Left == Right.
identical_t(Left, Right, false) :-
    Left \== Right.

identical_member_t(_, [], false).
identical_member_t(Term, [Element|_], true) :-
    Term == Element.
identical_member_t(Term, [Element|Elements], Truth) :-
    Term \== Element,
    identical_member_t(Term, Elements, Truth).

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
    single_value(Profile, Key, Value),
    value_in_type_t(Type, Value, InType),
    name_wrong_type(InType, Key, KeyProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

single_value([attribute(ElementKey, Value)|_], Key, Value) :-
    ElementKey == Key.
single_value([attribute(ElementKey, _)|Elements], Key, Value) :-
    ElementKey \== Key,
    single_value(Elements, Key, Value).

value_in_type_t(Type, Value, Truth) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, Truth).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, Truth) :-
    in_type_t(Type, Value, Truth).

in_type_t(judgement, Value, Truth) :-
    memberd_t(Value, [true, false, unsure], Truth).
in_type_t(boolean, Value, Truth) :-
    memberd_t(Value, [true, false], Truth).
in_type_t(enum(Values), Value, Truth) :-
    memberd_t(Value, Values, Truth).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

contradictory_combinations([combination([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk], [true, true], cite(je_dp_law_2018_art_20_p_6)), combination([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay], [true, false], cite(je_dp_law_2018_art_20_p_2))]).

contradiction_problems(Profile, Problems) :-
    contradictory_combinations(Rows),
    combination_problems(Rows, Profile, Problems).

combination_problems([], _, []).
combination_problems([combination(Keys, Values, _Citation)|Rows], Profile, Problems) :-
    keys_hold_values_t(Keys, Values, Profile, Holds),
    combination_problems(Rows, Profile, LaterProblems),
    add_contradiction(Holds, Keys, LaterProblems, Problems).

keys_hold_values_t([], [], _, true).
keys_hold_values_t([Key|Keys], [Wanted|Values], Profile, Truth) :-
    key_occurrences(Profile, Key, Occurrences),
    occurrence_holds_t(Occurrences, Profile, Key, Wanted, KeyHolds),
    keys_hold_values_t(Keys, Values, Profile, RestHold),
    truth_and(KeyHolds, RestHold, Truth).

occurrence_holds_t(none, _, _, _, false).
occurrence_holds_t(many, _, _, _, false).
occurrence_holds_t(one, Profile, Key, Wanted, Truth) :-
    single_value(Profile, Key, Value),
    identical_t(Value, Wanted, Truth).

add_contradiction(true, Keys, Problems, [contradictory_inputs(Keys)|Problems]).
add_contradiction(false, _, Problems, Problems).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, value(Value)) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

judgement_pairs(Profile, ReadKeys, Pairs) :-
    contract_keys(Keys),
    pairs_in_order(Keys, Profile, ReadKeys, Pairs).

pairs_in_order([], _, _, []).
pairs_in_order([Key|Keys], Profile, ReadKeys, Pairs) :-
    key_type(Key, Type),
    identical_member_t(Key, ReadKeys, IsRead),
    judgement_type_t(Type, IsJudgement),
    truth_and(IsRead, IsJudgement, Wanted),
    key_state(Profile, Key, State),
    pairs_in_order(Keys, Profile, ReadKeys, LaterPairs),
    add_pair(Wanted, State, Key, LaterPairs, Pairs).

judgement_type_t(judgement, true).
judgement_type_t(boolean, false).
judgement_type_t(enum(_), false).

add_pair(false, _, _, Pairs, Pairs).
add_pair(true, absent, _, Pairs, Pairs).
add_pair(true, value(Value), Key, Pairs, [Key - Value|Pairs]).

referral_context(Pairs, [inputs_relied_on(Pairs)]).

timing_context(HoursElapsed, Pairs, [inputs_relied_on([hours_elapsed - HoursElapsed|Pairs])]).

test(an_empty_profile_has_no_problem) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([], Problems),
    Problems == [].
test(a_non_list_is_not_a_profile) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_a_profile) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_wrong_value_is_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, unsure)], Problems),
    Problems == [wrong_type(party_role)].
test(a_repeated_key_is_duplicate_only) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, controller), attribute(party_role, wrong)], Problems),
    Problems == [duplicate_key(party_role)].
test(an_unbound_key_is_unknown_as_given) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(Key, anything)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(a_compound_key_with_a_variable_is_not_a_profile) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(key(_), anything)], Problems),
    Problems == [wrong_type(profile)].
test(the_risk_pair_is_contradictory) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], Problems),
    Problems == [contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])].
test(the_risk_pair_with_false_is_not_contradictory) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, false)], Problems),
    Problems == [].
test(the_reasons_pair_is_contradictory) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(notification_accompanied_by_reasons_for_delay, false), attribute(delay_justified_by_reasons, true)], Problems),
    Problems == [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])].
test(referral_context_wraps_pairs) :-
    referral_context([breach_unlikely_to_result_in_risk - unsure], Context),
    Context == [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])].
test(timing_context_puts_hours_first) :-
    timing_context(80, [delay_justified_by_reasons - false], Context),
    Context == [inputs_relied_on([hours_elapsed - 80, delay_justified_by_reasons - false])].
