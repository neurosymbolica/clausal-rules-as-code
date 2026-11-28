% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_kernel, [dora_rts_change_management_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_rts_change_management_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [financial_entity_is_article_16_1_entity, dora_entity_type, significant_changes_made_to_ict_systems, change_procedures_verify_whether_ict_security_requirements_met, change_procedures_ensure_independence_of_approving_functions, change_roles_described_for_specifying_and_planning, change_roles_described_for_designing_adequate_transition, change_roles_described_for_controlled_testing_and_finalisation, change_roles_described_for_effective_quality_assurance, change_purpose_and_scope_documented_and_communicated, change_implementation_timeline_documented_and_communicated, change_expected_outcomes_documented_and_communicated, change_fall_back_procedures_and_responsibilities_identified, emergency_change_procedures_protocols_and_tools_provide_adequate_safeguards, emergency_changes_documented_reevaluated_assessed_and_approved_after_implementation, change_impact_on_ict_security_measures_identified_and_assessed, ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, clearing_members_clients_and_other_parties_involved_in_testing, users_service_providers_and_other_parties_involved_in_testing],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(financial_entity_is_article_16_1_entity, fact).
key_type(dora_entity_type, entity_type).
key_type(significant_changes_made_to_ict_systems, fact).
key_type(change_procedures_verify_whether_ict_security_requirements_met, judgement).
key_type(change_procedures_ensure_independence_of_approving_functions, judgement).
key_type(change_roles_described_for_specifying_and_planning, judgement).
key_type(change_roles_described_for_designing_adequate_transition, judgement).
key_type(change_roles_described_for_controlled_testing_and_finalisation, judgement).
key_type(change_roles_described_for_effective_quality_assurance, judgement).
key_type(change_purpose_and_scope_documented_and_communicated, judgement).
key_type(change_implementation_timeline_documented_and_communicated, judgement).
key_type(change_expected_outcomes_documented_and_communicated, judgement).
key_type(change_fall_back_procedures_and_responsibilities_identified, judgement).
key_type(emergency_change_procedures_protocols_and_tools_provide_adequate_safeguards, judgement).
key_type(emergency_changes_documented_reevaluated_assessed_and_approved_after_implementation, judgement).
key_type(change_impact_on_ict_security_measures_identified_and_assessed, judgement).
key_type(ict_systems_submitted_to_stringent_testing_simulating_stressed_conditions, judgement).
key_type(clearing_members_clients_and_other_parties_involved_in_testing, judgement).
key_type(users_service_providers_and_other_parties_involved_in_testing, judgement).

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

in_type_t(fact, Value, T) :-
    in_type_t(boolean, Value, T).
in_type_t(entity_type, Value, T) :-
    in_type_t(enum([credit_institution, institution_exempted_pursuant_to_directive_2013_36, payment_institution, exempted_payment_institution, account_information_service_provider, electronic_money_institution, exempted_electronic_money_institution, investment_firm, crypto_asset_service_provider, issuer_of_asset_referenced_tokens, central_securities_depository, central_counterparty, trading_venue, trade_repository, manager_of_alternative_investment_funds, management_company, data_reporting_service_provider, insurance_undertaking, reinsurance_undertaking, insurance_intermediary, reinsurance_intermediary, ancillary_insurance_intermediary, institution_for_occupational_retirement_provision, credit_rating_agency, administrator_of_critical_benchmarks, crowdfunding_service_provider, securitisation_repository, ict_third_party_service_provider, none_of_the_listed_types]), Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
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
    dora_rts_change_management_input_problems([], []).
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_change_management_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, central_counterparty), attribute(significant_changes_made_to_ict_systems, true), attribute(change_procedures_verify_whether_ict_security_requirements_met, unsure)], []).
test(unsure_is_wrong_type_for_the_gate) :-
    dora_rts_change_management_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], [wrong_type(financial_entity_is_article_16_1_entity)]).
test(duplicates_before_unknown_keys) :-
    dora_rts_change_management_input_problems([attribute(some_other_key, 7), attribute(dora_entity_type, central_counterparty), attribute(dora_entity_type, not_a_type)], [duplicate_key(dora_entity_type), unknown_key(some_other_key)]).
test(a_number_is_wrong_type_for_a_judgement) :-
    dora_rts_change_management_input_problems([attribute(change_roles_described_for_effective_quality_assurance, 1)], [wrong_type(change_roles_described_for_effective_quality_assurance)]).
test(an_unbound_key_is_named_as_given) :-
    dora_rts_change_management_input_problems([attribute(Key, true)], [unknown_key(Named)]),
    Named == Key.
test(an_atom_is_not_an_attribute_list) :-
    dora_rts_change_management_input_problems(not_a_profile, [wrong_type(profile)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_rts_change_management_input_problems(_, [wrong_type(profile)]).
test(the_check_has_exactly_one_answer) :-
    findall(Problems, dora_rts_change_management_input_problems([attribute(dora_entity_type, central_securities_depository)], Problems), Answers),
    Answers == [[]].

test(unsure_is_not_a_problem_for_the_gate, fail) :-
    dora_rts_change_management_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], []).
