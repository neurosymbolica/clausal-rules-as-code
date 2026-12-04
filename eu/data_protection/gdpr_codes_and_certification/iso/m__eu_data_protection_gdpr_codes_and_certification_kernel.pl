% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_codes_and_certification_kernel, [gdpr_codes_and_certification_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

gdpr_codes_and_certification_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [certification_issuer, certification_body_accredited, certification_criteria_approved, supervisory_authority_informed_before_issue_or_renewal, certification_withdrawn, certification_requirements_not_met, certification_holder_not_subject_to_regulation, certification_holder_binding_commitments_made, processing_by_public_authority_or_body, code_prepared_by_body_representing_controllers_or_processors, code_approved_by_competent_supervisory_authority, code_contains_monitoring_mechanisms, monitoring_body_accredited, code_adhered_to_by_party_not_subject_to_regulation, code_has_general_validity, code_adherent_binding_commitments_made, monitoring_body_accreditation_revoked, monitoring_body_independence_and_expertise_demonstrated, monitoring_body_eligibility_monitoring_and_review_procedures_established, monitoring_body_complaint_procedures_and_structures_established, monitoring_body_no_conflict_of_interests_demonstrated, monitoring_body_actions_infringe_regulation, certification_body_accreditation_revoked, certification_body_accrediting_entity, certification_body_independence_and_expertise_demonstrated, certification_body_undertook_to_respect_approved_criteria, certification_body_issuing_review_and_withdrawal_procedures_established, certification_body_complaint_procedures_and_structures_established, certification_body_no_conflict_of_interests_demonstrated, certification_body_actions_infringe_regulation],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(certification_issuer, issuer).
key_type(certification_body_accredited, boolean).
key_type(certification_criteria_approved, boolean).
key_type(supervisory_authority_informed_before_issue_or_renewal, boolean).
key_type(certification_withdrawn, boolean).
key_type(certification_requirements_not_met, judgement).
key_type(certification_holder_not_subject_to_regulation, boolean).
key_type(certification_holder_binding_commitments_made, boolean).
key_type(processing_by_public_authority_or_body, boolean).
key_type(code_prepared_by_body_representing_controllers_or_processors, judgement).
key_type(code_approved_by_competent_supervisory_authority, boolean).
key_type(code_contains_monitoring_mechanisms, boolean).
key_type(monitoring_body_accredited, boolean).
key_type(code_adhered_to_by_party_not_subject_to_regulation, boolean).
key_type(code_has_general_validity, boolean).
key_type(code_adherent_binding_commitments_made, boolean).
key_type(monitoring_body_accreditation_revoked, boolean).
key_type(monitoring_body_independence_and_expertise_demonstrated, judgement).
key_type(monitoring_body_eligibility_monitoring_and_review_procedures_established, boolean).
key_type(monitoring_body_complaint_procedures_and_structures_established, boolean).
key_type(monitoring_body_no_conflict_of_interests_demonstrated, judgement).
key_type(monitoring_body_actions_infringe_regulation, judgement).
key_type(certification_body_accreditation_revoked, boolean).
key_type(certification_body_accrediting_entity, accrediting_entity).
key_type(certification_body_independence_and_expertise_demonstrated, judgement).
key_type(certification_body_undertook_to_respect_approved_criteria, boolean).
key_type(certification_body_issuing_review_and_withdrawal_procedures_established, boolean).
key_type(certification_body_complaint_procedures_and_structures_established, boolean).
key_type(certification_body_no_conflict_of_interests_demonstrated, judgement).
key_type(certification_body_actions_infringe_regulation, judgement).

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
    key_variables_t(Variables, T).

key_variables_t([], true).
key_variables_t([_|_], false).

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

in_type_t(issuer, Value, T) :-
    in_type_t(enum([certification_body, competent_supervisory_authority, other_issuer]), Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(accrediting_entity, Value, T) :-
    in_type_t(enum([competent_supervisory_authority, national_accreditation_body, both_named_entities, other_entity]), Value, T).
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
    gdpr_codes_and_certification_input_problems([], []).
test(a_well_typed_profile_has_no_problem) :-
    gdpr_codes_and_certification_input_problems([attribute(certification_issuer, certification_body), attribute(certification_requirements_not_met, unsure), attribute(certification_withdrawn, false)], []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    gdpr_codes_and_certification_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    gdpr_codes_and_certification_input_problems([attribute(certification_withdrawn, true)|_], [wrong_type(profile)]).
test(a_foreign_item_is_not_an_attribute_list) :-
    gdpr_codes_and_certification_input_problems([certification_withdrawn - true], [wrong_type(profile)]).
test(a_compound_key_with_a_variable_is_not_an_attribute_list) :-
    gdpr_codes_and_certification_input_problems([attribute(key(_), true)], [wrong_type(profile)]).
test(an_attested_value_is_wrong_type) :-
    gdpr_codes_and_certification_input_problems([attribute(certification_withdrawn, attested(true))], [wrong_type(certification_withdrawn)]).
test(unsure_is_wrong_type_for_a_crisp_key) :-
    gdpr_codes_and_certification_input_problems([attribute(certification_withdrawn, unsure)], [wrong_type(certification_withdrawn)]).
test(an_unbound_contract_value_is_wrong_type) :-
    gdpr_codes_and_certification_input_problems([attribute(certification_issuer, _)], [wrong_type(certification_issuer)]).
test(a_duplicate_key_is_named_once_and_not_typed) :-
    gdpr_codes_and_certification_input_problems([attribute(certification_withdrawn, true), attribute(certification_withdrawn, bad)], [duplicate_key(certification_withdrawn)]).
test(two_unbound_keys_are_two_unknown_keys) :-
    gdpr_codes_and_certification_input_problems([attribute(First, _), attribute(Second, x), attribute(First, y)], Problems),
    Problems = [unknown_key(NamedFirst), unknown_key(NamedSecond)],
    NamedFirst == First,
    NamedSecond == Second.
test(contract_problems_come_before_unknown_keys) :-
    gdpr_codes_and_certification_input_problems([attribute(stray, _), attribute(certification_issuer, nobody)], [wrong_type(certification_issuer), unknown_key(stray)]).

test(a_good_profile_is_not_refused, fail) :-
    gdpr_codes_and_certification_input_problems([attribute(certification_issuer, other_issuer)], [_|_]).
