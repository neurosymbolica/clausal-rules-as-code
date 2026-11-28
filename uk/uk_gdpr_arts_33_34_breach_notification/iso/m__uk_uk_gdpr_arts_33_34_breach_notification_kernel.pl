% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_arts_33_34_breach_notification_kernel, [uk_gdpr_arts_33_34_breach_notification_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(library(reif), [memberd_t/3]).

uk_gdpr_arts_33_34_breach_notification_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    contract_keys(Keys),
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    contradiction_problems(Profile, ContradictionProblems),
    append(UnknownKeyProblems, ContradictionProblems, LaterProblems),
    key_problems(Keys, Profile, LaterProblems, Problems).

contract_keys([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, supervisory_authority_decision_on_communication, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures]).

key_type(breach_unlikely_to_result_in_risk, judgement).
key_type(breach_likely_to_result_in_high_risk, judgement).
key_type(delay_justified_by_reasons, judgement).
key_type(party_role, enum([controller, processor])).
key_type(notification_made_without_undue_delay, judgement).
key_type(notification_accompanied_by_reasons_for_delay, boolean).
key_type(supervisory_authority_decision_on_communication, enum([no_decision, required_communication, decided_point_a_condition_met, decided_point_b_condition_met, decided_point_c_condition_met])).
key_type(appropriate_protection_measures_applied_to_affected_data, judgement).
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
attribute_t(Element, Truth) :-
    nonvar(Element),
    Element = attribute(Key, _),
    key_shape_t(Key, Truth).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

key_shape_t(Key, true) :-
    var(Key).
key_shape_t(Key, Truth) :-
    nonvar(Key),
    term_variables(Key, Variables),
    no_variables_t(Variables, Truth).

no_variables_t([], true).
no_variables_t([_|_], false).

identical_member_t(_, [], false).
identical_member_t(Term, [Item|_], true) :-
    Term == Item.
identical_member_t(Term, [Item|Items], Truth) :-
    Term \== Item,
    identical_member_t(Term, Items, Truth).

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
values_in_type_t([attribute(ElementKey, Value)|Elements], Key, Type, Truth) :-
    ElementKey == Key,
    value_in_type_t(Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, Truth).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, Truth) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, Truth).

value_in_type_t(Type, Value, Truth) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, Truth).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, Truth) :-
    in_type_t(Type, Value, Truth).

in_type_t(judgement, Value, Truth) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, Truth).
in_type_t(boolean, Value, Truth) :-
    memberd_t(Value, [true, false], Truth).
in_type_t(enum(Values), Value, Truth) :-
    memberd_t(Value, Values, Truth).
in_type_t(one_of(Types), Value, Truth) :-
    in_some_type_t(Types, Value, Truth).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, Truth) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, Truth).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

contradiction_problems(Profile, Problems) :-
    combination_problem(Profile, [breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk], true, true, RiskProblems),
    combination_problem(Profile, [delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay], true, false, DelayProblems),
    append(RiskProblems, DelayProblems, Problems).

combination_problem(Profile, [FirstKey, SecondKey], FirstWanted, SecondWanted, Problems) :-
    single_typed_value(Profile, FirstKey, FirstResult),
    single_typed_value(Profile, SecondKey, SecondResult),
    result_matches_t(FirstResult, FirstWanted, FirstMatches),
    result_matches_t(SecondResult, SecondWanted, SecondMatches),
    truth_and(FirstMatches, SecondMatches, Contradictory),
    name_contradiction(Contradictory, [FirstKey, SecondKey], Problems).

name_contradiction(false, _, []).
name_contradiction(true, Keys, [contradictory_inputs(Keys)]).

single_typed_value(Profile, Key, Result) :-
    key_occurrences(Profile, Key, Occurrences),
    occurrence_value(Occurrences, Profile, Key, Result).

occurrence_value(none, _, _, none).
occurrence_value(many, _, _, none).
occurrence_value(one, Profile, Key, Result) :-
    key_type(Key, Type),
    values_in_type_t(Profile, Key, Type, InType),
    typed_value(InType, Profile, Key, Result).

typed_value(false, _, _, none).
typed_value(true, Profile, Key, value(Value)) :-
    key_value(Profile, Key, Value).

key_value([attribute(ElementKey, Value)|_], Key, Value) :-
    ElementKey == Key.
key_value([attribute(ElementKey, _)|Elements], Key, Value) :-
    ElementKey \== Key,
    key_value(Elements, Key, Value).

result_matches_t(none, _, false).
result_matches_t(value(Value), Wanted, Truth) :-
    =(Value, Wanted, Truth).

test(a_well_formed_profile_has_no_problem) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, false)], Problems),
    Problems == [].
test(an_empty_profile_has_no_problem) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([], Problems),
    Problems == [].
test(a_non_list_is_wrong_type_profile) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_wrong_type_profile) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(party_role, controller)|_], Problems),
    Problems == [wrong_type(profile)].
test(a_compound_key_with_a_variable_is_wrong_type_profile) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(key(_), true)], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_key_is_unknown_as_given) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(Key, true)], Problems),
    Problems == [unknown_key(Key)].
test(two_unbound_keys_are_two_unknown_keys) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(First, true), attribute(Second, true), attribute(First, false)], Problems),
    Problems == [unknown_key(First), unknown_key(Second)].
test(a_value_outside_its_enumeration_is_wrong_type) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(party_role, auditor)], Problems),
    Problems == [wrong_type(party_role)].
test(unsure_is_wrong_type_for_a_crisp_key) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(notification_accompanied_by_reasons_for_delay, unsure)], Problems),
    Problems == [wrong_type(notification_accompanied_by_reasons_for_delay)].
test(unsure_is_in_type_for_a_judgement_key) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(breach_likely_to_result_in_high_risk, unsure)], Problems),
    Problems == [].
test(a_repeated_key_is_a_duplicate_only) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_unlikely_to_result_in_risk, wrong), attribute(breach_likely_to_result_in_high_risk, true)], Problems),
    Problems == [duplicate_key(breach_unlikely_to_result_in_risk)].
test(the_risk_pair_is_contradictory) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(breach_likely_to_result_in_high_risk, true), attribute(breach_unlikely_to_result_in_risk, true)], Problems),
    Problems == [contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])].
test(the_reasons_pair_is_contradictory) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], Problems),
    Problems == [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])].
test(an_unsure_judgement_is_not_contradictory) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, unsure), attribute(breach_likely_to_result_in_high_risk, true)], Problems),
    Problems == [].
test(problems_come_in_the_stated_order) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(extra, 1), attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true), attribute(party_role, nobody)], Problems),
    Problems == [wrong_type(party_role), unknown_key(extra), contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])].
test(the_check_has_exactly_one_answer) :-
    findall(Problems, uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(party_role, processor)], Problems), Answers),
    Answers == [[]].
