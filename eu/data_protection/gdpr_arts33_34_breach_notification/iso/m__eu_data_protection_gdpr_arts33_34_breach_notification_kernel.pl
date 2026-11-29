% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

gdpr_arts33_34_breach_notification_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    contract_keys(Keys),
    key_problems(Keys, Profile, KeyProblems),
    unknown_keys(Profile, Keys, [], UnknownKeyProblems),
    contradictory_combinations(Combinations),
    combination_problems(Combinations, Profile, ContradictionProblems),
    append(KeyProblems, UnknownKeyProblems, FrontProblems),
    append(FrontProblems, ContradictionProblems, Problems).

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

contradictory_combinations([combination(breach_unlikely_to_result_in_risk - true, breach_likely_to_result_in_high_risk - true, cite(eu_reg_2016_679_art_34_1)), combination(delay_justified_by_reasons - true, notification_accompanied_by_reasons_for_delay - false, cite(eu_reg_2016_679_art_33_1))]).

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

key_problems([], _, []).
key_problems([Key|Keys], Profile, Problems) :-
    key_type(Key, Type),
    key_occurrences(Profile, Key, Occurrences),
    key_problems(Keys, Profile, LaterProblems),
    name_key_problem(Occurrences, Key, Type, Profile, LaterProblems, Problems).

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
name_key_problem(one, Key, Type, Profile, LaterProblems, Problems) :-
    key_value(Profile, Key, Value),
    value_in_type_t(Type, Value, InType),
    name_wrong_type(InType, Key, LaterProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

key_value([attribute(ElementKey, Value)|_], Key, Value) :-
    ElementKey == Key.
key_value([attribute(ElementKey, _)|Elements], Key, Value) :-
    ElementKey \== Key,
    key_value(Elements, Key, Value).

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

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, Truth) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, Truth).

truth_and(true, Truth, Truth).
truth_and(false, _, false).

truth_or(true, _, true).
truth_or(false, Truth, Truth).

unknown_keys([], _, _, []).
unknown_keys([attribute(Key, _)|Elements], ContractKeys, SeenKeys, Problems) :-
    identical_member_t(Key, ContractKeys, InContract),
    identical_member_t(Key, SeenKeys, AlreadySeen),
    unknown_key_step(InContract, AlreadySeen, Key, Elements, ContractKeys, SeenKeys, Problems).

unknown_key_step(true, _, _, Elements, ContractKeys, SeenKeys, Problems) :-
    unknown_keys(Elements, ContractKeys, SeenKeys, Problems).
unknown_key_step(false, true, _, Elements, ContractKeys, SeenKeys, Problems) :-
    unknown_keys(Elements, ContractKeys, SeenKeys, Problems).
unknown_key_step(false, false, Key, Elements, ContractKeys, SeenKeys, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, ContractKeys, [Key|SeenKeys], Problems).

identical_member_t(_, [], false).
identical_member_t(Term, [Candidate|_], true) :-
    Term == Candidate.
identical_member_t(Term, [Candidate|Candidates], Truth) :-
    Term \== Candidate,
    identical_member_t(Term, Candidates, Truth).

combination_problems([], _, []).
combination_problems([combination(FirstKey - FirstValue, SecondKey - SecondValue, _)|Combinations], Profile, Problems) :-
    sole_value_is_t(Profile, FirstKey, FirstValue, FirstHolds),
    sole_value_is_t(Profile, SecondKey, SecondValue, SecondHolds),
    truth_and(FirstHolds, SecondHolds, BothHold),
    combination_problems(Combinations, Profile, LaterProblems),
    name_contradiction(BothHold, FirstKey, SecondKey, LaterProblems, Problems).

name_contradiction(true, FirstKey, SecondKey, Problems, [contradictory_inputs([FirstKey, SecondKey])|Problems]).
name_contradiction(false, _, _, Problems, Problems).

sole_value_is_t(Profile, Key, Wanted, Truth) :-
    key_occurrences(Profile, Key, Occurrences),
    sole_value_occurrence_t(Occurrences, Profile, Key, Wanted, Truth).

sole_value_occurrence_t(none, _, _, _, false).
sole_value_occurrence_t(many, _, _, _, false).
sole_value_occurrence_t(one, Profile, Key, Wanted, Truth) :-
    key_value(Profile, Key, Value),
    value_identical_t(Value, Wanted, Truth).

value_identical_t(Value, Wanted, true) :-
    Value == Wanted.
value_identical_t(Value, Wanted, false) :-
    Value \== Wanted.

test(an_empty_profile_has_no_problem) :-
    gdpr_arts33_34_breach_notification_input_problems([], Problems),
    Problems == [].
test(a_well_typed_profile_has_no_problem) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, unsure), attribute(notification_gives_contact_point, false)], Problems),
    Problems == [].
test(a_repeated_key_is_a_duplicate_and_never_a_wrong_type) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller), attribute(party_role, banana)], Problems),
    Problems == [duplicate_key(party_role)].
test(a_crisp_key_does_not_take_unsure) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(notification_gives_contact_point, unsure)], Problems),
    Problems == [wrong_type(notification_gives_contact_point)].
test(an_unbound_value_is_a_wrong_type) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, _)], Problems),
    Problems = [wrong_type(party_role)].
test(a_present_value_outside_the_enumeration_is_a_wrong_type) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(supervisory_authority_decision_on_communication, unsure)], Problems),
    Problems == [wrong_type(supervisory_authority_decision_on_communication)].
test(an_unknown_key_value_is_not_checked) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(colour, _), attribute(colour, red)], Problems),
    Problems = [unknown_key(colour)].
test(an_unbound_key_is_named_as_itself) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Found)],
    Found == Key.
test(two_unbound_keys_are_two_keys) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(First, 1), attribute(Second, 2), attribute(First, 3)], Problems),
    Problems = [unknown_key(FoundFirst), unknown_key(FoundSecond)],
    FoundFirst == First,
    FoundSecond == Second.
test(a_compound_key_holding_a_variable_is_not_an_attribute_list) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller), attribute(wrapper(_), true)], Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller)|_], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_an_attribute_list) :-
    gdpr_arts33_34_breach_notification_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_stray_element_is_not_an_attribute_list) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, banana), stray], Problems),
    Problems == [wrong_type(profile)].
test(the_two_risk_judgements_together_are_contradictory) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], Problems),
    Problems == [contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])].
test(reasons_not_given_cannot_justify_a_delay) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(notification_accompanied_by_reasons_for_delay, false), attribute(delay_justified_by_reasons, true)], Problems),
    Problems == [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])].
test(an_unsure_judgement_is_not_contradictory) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, unsure)], Problems),
    Problems == [].
test(a_duplicated_key_makes_no_contradiction) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], Problems),
    Problems == [duplicate_key(breach_unlikely_to_result_in_risk)].
test(problems_come_in_contract_order_then_unknown_then_contradiction) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(extra, 1), attribute(breach_unlikely_to_result_in_risk, true), attribute(party_role, someone), attribute(breach_likely_to_result_in_high_risk, true)], Problems),
    Problems == [wrong_type(party_role), unknown_key(extra), contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])].
test(the_check_has_exactly_one_answer) :-
    findall(Problems, gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller), attribute(party_role, processor), attribute(other, 1)], Problems), Answers),
    length(Answers, 1).
