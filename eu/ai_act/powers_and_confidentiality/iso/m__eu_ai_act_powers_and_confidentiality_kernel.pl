% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_kernel, [powers_and_confidentiality_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

powers_and_confidentiality_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [union_institution_status, supervised_operator_is_the_provider_or_in_the_providers_undertaking, based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, part_of_a_designated_very_large_online_platform_or_search_engine, high_risk_classification, annex_iii_area, annex_i_product, provider_category, placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, in_direct_connection_with_the_provision_of_financial_services, member_state_designated_another_authority_under_article_74_3, member_state_identified_another_authority_under_article_74_7, access_necessary_to_fulfil_the_tasks, reasoned_request_for_source_code_made, source_code_access_necessary_to_assess_conformity, verification_on_data_and_documentation_exhausted_or_insufficient, body_supervises_or_enforces_union_law_protecting_fundamental_rights, information_created_or_maintained_under_this_regulation, access_necessary_for_the_mandate_within_the_jurisdiction, reasoned_request_for_testing_made, documentation_insufficient_to_ascertain_an_infringement, informed_of_a_serious_incident, grounds_that_the_testing_conditions_are_not_met, decision_indicates_the_grounds, decision_indicates_how_to_challenge_it, involved_in_the_application_of_this_regulation, obtained_in_carrying_out_its_tasks_and_activities, exchanged_on_a_confidential_basis_between_competent_authorities, used_by_law_enforcement_border_control_immigration_or_asylum_authorities, disclosure_would_jeopardise_public_and_national_security_interests],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(union_institution_status, union_institution_status).
key_type(supervised_operator_is_the_provider_or_in_the_providers_undertaking, boolean).
key_type(based_on_a_general_purpose_ai_model_of_the_same_provider_or_undertaking, boolean).
key_type(part_of_a_designated_very_large_online_platform_or_search_engine, outside_fact).
key_type(high_risk_classification, high_risk_classification).
key_type(annex_iii_area, annex_iii_area).
key_type(annex_i_product, annex_i_product).
key_type(provider_category, provider_category).
key_type(placed_on_the_market_put_into_service_or_used_by_a_regulated_financial_institution, boolean).
key_type(in_direct_connection_with_the_provision_of_financial_services, judgement).
key_type(member_state_designated_another_authority_under_article_74_3, outside_fact).
key_type(member_state_identified_another_authority_under_article_74_7, outside_fact).
key_type(access_necessary_to_fulfil_the_tasks, judgement).
key_type(reasoned_request_for_source_code_made, boolean).
key_type(source_code_access_necessary_to_assess_conformity, judgement).
key_type(verification_on_data_and_documentation_exhausted_or_insufficient, judgement).
key_type(body_supervises_or_enforces_union_law_protecting_fundamental_rights, boolean).
key_type(information_created_or_maintained_under_this_regulation, boolean).
key_type(access_necessary_for_the_mandate_within_the_jurisdiction, judgement).
key_type(reasoned_request_for_testing_made, boolean).
key_type(documentation_insufficient_to_ascertain_an_infringement, judgement).
key_type(informed_of_a_serious_incident, boolean).
key_type(grounds_that_the_testing_conditions_are_not_met, judgement).
key_type(decision_indicates_the_grounds, boolean).
key_type(decision_indicates_how_to_challenge_it, boolean).
key_type(involved_in_the_application_of_this_regulation, boolean).
key_type(obtained_in_carrying_out_its_tasks_and_activities, boolean).
key_type(exchanged_on_a_confidential_basis_between_competent_authorities, boolean).
key_type(used_by_law_enforcement_border_control_immigration_or_asylum_authorities, boolean).
key_type(disclosure_would_jeopardise_public_and_national_security_interests, judgement).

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

in_type_t(union_institution_status, Value, T) :-
    in_type_t(enum([not_a_union_institution_body_office_or_agency, union_institution_body_office_or_agency, court_of_justice_acting_in_its_judicial_capacity]), Value, T).
in_type_t(outside_fact, Value, T) :-
    in_type_t(attested(boolean), Value, T).
in_type_t(high_risk_classification, Value, T) :-
    in_type_t(enum([high_risk_under_annex_iii, high_risk_under_annex_i_only, not_high_risk]), Value, T).
in_type_t(annex_iii_area, Value, T) :-
    in_type_t(enum([annex_iii_point_1_used_for_law_enforcement_border_management_or_justice_and_democracy, annex_iii_point_1_other_use, annex_iii_point_2, annex_iii_point_3, annex_iii_point_4, annex_iii_point_5, annex_iii_point_6, annex_iii_point_7, annex_iii_point_8_administration_of_justice, annex_iii_point_8_other_part, not_referred_to_in_annex_iii]), Value, T).
in_type_t(annex_i_product, Value, T) :-
    in_type_t(enum([annex_i_section_a, annex_i_section_b, not_related_to_an_annex_i_product]), Value, T).
in_type_t(provider_category, Value, T) :-
    in_type_t(enum([law_enforcement_or_border_management_authority, regulated_financial_institution, other_provider]), Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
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
