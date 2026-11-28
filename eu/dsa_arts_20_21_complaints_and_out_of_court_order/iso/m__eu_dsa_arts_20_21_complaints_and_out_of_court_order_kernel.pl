% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_kernel, [dsa_arts_20_21_complaints_and_out_of_court_order_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [person_concerned_is_recipient_or_notice_submitter, decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, complaint_lodged_within_six_months_after_person_informed, complaint_can_be_lodged_electronically_and_free_of_charge, complaint_system_effective, complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints, complaint_submitted_through_system, complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary, complaint_contains_sufficient_grounds_for_reversal, decision_reversed_without_undue_delay, complainant_informed_of_reasoned_decision_without_undue_delay, complainant_informed_of_out_of_court_settlement_and_other_redress, complaint_decision_supervised_by_appropriately_qualified_staff, complaint_decision_not_solely_automated, out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, out_of_court_body_selected_by_person_concerned, same_dispute_already_resolved, provider_engaged_in_good_faith_with_out_of_court_body, out_of_court_decision_outcome, out_of_court_body_found_recipient_manifestly_acted_in_bad_faith, provider_qualifies_as_micro_or_small_enterprise, provider_within_12_months_after_losing_micro_or_small_status, selected_out_of_court_body_certified, designated_as_very_large_online_platform],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(person_concerned_is_recipient_or_notice_submitter, boolean).
key_type(decision_is_notice_decision_or_listed_decision_on_illegality_or_terms_grounds, boolean).
key_type(complaint_lodged_within_six_months_after_person_informed, boolean).
key_type(complaint_can_be_lodged_electronically_and_free_of_charge, boolean).
key_type(complaint_system_effective, judgement).
key_type(complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints, judgement).
key_type(complaint_submitted_through_system, boolean).
key_type(complaint_handled_timely_non_discriminatory_diligent_and_non_arbitrary, judgement).
key_type(complaint_contains_sufficient_grounds_for_reversal, judgement).
key_type(decision_reversed_without_undue_delay, judgement).
key_type(complainant_informed_of_reasoned_decision_without_undue_delay, judgement).
key_type(complainant_informed_of_out_of_court_settlement_and_other_redress, boolean).
key_type(complaint_decision_supervised_by_appropriately_qualified_staff, judgement).
key_type(complaint_decision_not_solely_automated, boolean).
key_type(out_of_court_settlement_information_easily_accessible_clear_and_user_friendly, judgement).
key_type(out_of_court_body_selected_by_person_concerned, boolean).
key_type(same_dispute_already_resolved, boolean).
key_type(provider_engaged_in_good_faith_with_out_of_court_body, judgement).
key_type(out_of_court_decision_outcome, out_of_court_outcome).
key_type(out_of_court_body_found_recipient_manifestly_acted_in_bad_faith, boolean).
key_type(provider_qualifies_as_micro_or_small_enterprise, boolean).
key_type(provider_within_12_months_after_losing_micro_or_small_status, boolean).
key_type(selected_out_of_court_body_certified, outside_fact).
key_type(designated_as_very_large_online_platform, outside_fact).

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
in_type_t(out_of_court_outcome, Value, T) :-
    in_type_t(enum([decided_in_favour_of_recipient, decided_in_favour_of_provider, not_decided_in_favour_of_either]), Value, T).
in_type_t(outside_fact, Value, T) :-
    in_type_t(attested(boolean), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).
in_type_t(attested(Type), Value, T) :-
    attested_t(Value, Type, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).

attested_t(attested(AttestedValue, Attestation), Type, T) :-
    attestation_t(Attestation, IsAttestation),
    attested_value_t(IsAttestation, Type, AttestedValue, T).
attested_t(Value, _, false) :-
    Value \= attested(_, _).

attestation_t(attestation(_, _, _, _), true).
attestation_t(Value, false) :-
    Value \= attestation(_, _, _, _).

attested_value_t(false, _, _, false).
attested_value_t(true, Type, AttestedValue, T) :-
    in_type_t(Type, AttestedValue, T).
