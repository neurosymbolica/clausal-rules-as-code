% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_market_surveillance_procedures_kernel, [market_surveillance_procedures_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

market_surveillance_procedures_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [authority_has_sufficient_reason_to_consider_a_risk, authority_found_non_compliance, corrective_action_under_article_79_adequate_and_in_time, classified_by_the_provider_as_non_high_risk_under_article_6_3, authority_has_sufficient_reason_to_consider_the_system_high_risk, authority_found_the_system_high_risk, corrective_action_under_article_80_adequate_and_in_time, brought_into_compliance_within_the_article_80_period, authority_established_misclassification_to_circumvent, high_risk_classification, authority_found_that_the_compliant_system_presents_a_risk, ce_marking_state, eu_declaration_of_conformity_state, registration_in_the_eu_database_carried_out, authorised_representative_required, authorised_representative_appointed, technical_documentation_available, non_compliance_persists_after_the_period, objection_raised_within_the_period, non_compliance_with_the_article_5_prohibition],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(authority_has_sufficient_reason_to_consider_a_risk, outside_fact).
key_type(authority_found_non_compliance, outside_fact).
key_type(corrective_action_under_article_79_adequate_and_in_time, judgement).
key_type(classified_by_the_provider_as_non_high_risk_under_article_6_3, boolean).
key_type(authority_has_sufficient_reason_to_consider_the_system_high_risk, outside_fact).
key_type(authority_found_the_system_high_risk, outside_fact).
key_type(corrective_action_under_article_80_adequate_and_in_time, judgement).
key_type(brought_into_compliance_within_the_article_80_period, judgement).
key_type(authority_established_misclassification_to_circumvent, outside_fact).
key_type(high_risk_classification, high_risk_classification).
key_type(authority_found_that_the_compliant_system_presents_a_risk, outside_fact).
key_type(ce_marking_state, ce_marking_state).
key_type(eu_declaration_of_conformity_state, eu_declaration_of_conformity_state).
key_type(registration_in_the_eu_database_carried_out, boolean).
key_type(authorised_representative_required, boolean).
key_type(authorised_representative_appointed, boolean).
key_type(technical_documentation_available, boolean).
key_type(non_compliance_persists_after_the_period, boolean).
key_type(objection_raised_within_the_period, outside_fact).
key_type(non_compliance_with_the_article_5_prohibition, boolean).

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

in_type_t(outside_fact, Value, T) :-
    in_type_t(attested(boolean), Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(high_risk_classification, Value, T) :-
    in_type_t(enum([classified_under_annex_iii, classified_under_annex_i_only]), Value, T).
in_type_t(ce_marking_state, Value, T) :-
    in_type_t(enum([affixed_in_accordance_with_article_48, affixed_in_violation_of_article_48, not_affixed]), Value, T).
in_type_t(eu_declaration_of_conformity_state, Value, T) :-
    in_type_t(enum([drawn_up_correctly, drawn_up_incorrectly, not_drawn_up]), Value, T).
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
