% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_kernel, [dora_rts_continuity_policy_components_input_problems/2, dora_rts_continuity_policy_components_key_order/1, dora_rts_continuity_policy_components_key_type/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

dora_rts_continuity_policy_components_key_order([financial_entity_is_article_16_1_entity, dora_entity_type, continuity_policy_describes_objectives, continuity_policy_describes_scope_including_limitations_and_exclusions, continuity_policy_describes_timeframe, continuity_policy_describes_activation_and_deactivation_criteria, continuity_policy_provides_for_governance_and_organisation, continuity_policy_provides_for_alignment_on_failure_scenarios, continuity_policy_provides_for_alignment_on_recovery_objectives, continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation, continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans, continuity_policy_provides_for_review_of_effectiveness, continuity_policy_aligned_to_communication_policy, continuity_policy_aligned_to_communication_and_crisis_communication_actions, central_counterparty_maximum_recovery_time_not_longer_than_two_hours, central_counterparty_policy_takes_into_account_external_links_and_interdependencies, central_counterparty_continuity_arrangements_based_on_disaster_scenarios, central_counterparty_identical_secondary_processing_site, central_counterparty_secondary_business_site, central_counterparty_need_for_additional_processing_sites_considered, central_counterparty_end_of_day_procedures_and_payments_completed, central_securities_depository_policy_takes_into_account_links_and_interdependencies, central_securities_depository_recovery_time_objective_not_longer_than_two_hours, trading_venue_trading_resumable_within_or_close_to_two_hours, trading_venue_data_loss_close_to_zero, crisis_communication_plans_in_place, communication_policies_for_internal_staff_and_external_stakeholders, staff_communication_policies_differentiate_between_staff, person_tasked_with_communication_strategy_and_public_and_media_function]).

dora_rts_continuity_policy_components_key_type(Key, Type) :-
    key_type(Key, Type).

dora_rts_continuity_policy_components_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [financial_entity_is_article_16_1_entity, dora_entity_type, continuity_policy_describes_objectives, continuity_policy_describes_scope_including_limitations_and_exclusions, continuity_policy_describes_timeframe, continuity_policy_describes_activation_and_deactivation_criteria, continuity_policy_provides_for_governance_and_organisation, continuity_policy_provides_for_alignment_on_failure_scenarios, continuity_policy_provides_for_alignment_on_recovery_objectives, continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation, continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans, continuity_policy_provides_for_review_of_effectiveness, continuity_policy_aligned_to_communication_policy, continuity_policy_aligned_to_communication_and_crisis_communication_actions, central_counterparty_maximum_recovery_time_not_longer_than_two_hours, central_counterparty_policy_takes_into_account_external_links_and_interdependencies, central_counterparty_continuity_arrangements_based_on_disaster_scenarios, central_counterparty_identical_secondary_processing_site, central_counterparty_secondary_business_site, central_counterparty_need_for_additional_processing_sites_considered, central_counterparty_end_of_day_procedures_and_payments_completed, central_securities_depository_policy_takes_into_account_links_and_interdependencies, central_securities_depository_recovery_time_objective_not_longer_than_two_hours, trading_venue_trading_resumable_within_or_close_to_two_hours, trading_venue_data_loss_close_to_zero, crisis_communication_plans_in_place, communication_policies_for_internal_staff_and_external_stakeholders, staff_communication_policies_differentiate_between_staff, person_tasked_with_communication_strategy_and_public_and_media_function],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(financial_entity_is_article_16_1_entity, fact).
key_type(dora_entity_type, entity_type).
key_type(continuity_policy_describes_objectives, judgement).
key_type(continuity_policy_describes_scope_including_limitations_and_exclusions, judgement).
key_type(continuity_policy_describes_timeframe, judgement).
key_type(continuity_policy_describes_activation_and_deactivation_criteria, judgement).
key_type(continuity_policy_provides_for_governance_and_organisation, judgement).
key_type(continuity_policy_provides_for_alignment_on_failure_scenarios, judgement).
key_type(continuity_policy_provides_for_alignment_on_recovery_objectives, judgement).
key_type(continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation, judgement).
key_type(continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans, judgement).
key_type(continuity_policy_provides_for_review_of_effectiveness, judgement).
key_type(continuity_policy_aligned_to_communication_policy, judgement).
key_type(continuity_policy_aligned_to_communication_and_crisis_communication_actions, judgement).
key_type(central_counterparty_maximum_recovery_time_not_longer_than_two_hours, judgement).
key_type(central_counterparty_policy_takes_into_account_external_links_and_interdependencies, judgement).
key_type(central_counterparty_continuity_arrangements_based_on_disaster_scenarios, judgement).
key_type(central_counterparty_identical_secondary_processing_site, judgement).
key_type(central_counterparty_secondary_business_site, judgement).
key_type(central_counterparty_need_for_additional_processing_sites_considered, judgement).
key_type(central_counterparty_end_of_day_procedures_and_payments_completed, judgement).
key_type(central_securities_depository_policy_takes_into_account_links_and_interdependencies, judgement).
key_type(central_securities_depository_recovery_time_objective_not_longer_than_two_hours, judgement).
key_type(trading_venue_trading_resumable_within_or_close_to_two_hours, judgement).
key_type(trading_venue_data_loss_close_to_zero, judgement).
key_type(crisis_communication_plans_in_place, judgement).
key_type(communication_policies_for_internal_staff_and_external_stakeholders, judgement).
key_type(staff_communication_policies_differentiate_between_staff, judgement).
key_type(person_tasked_with_communication_strategy_and_public_and_media_function, judgement).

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

test(key_order_has_twenty_nine_keys) :-
    dora_rts_continuity_policy_components_key_order(Keys),
    length(Keys, 29).
test(key_order_starts_with_the_gate_then_the_type) :-
    dora_rts_continuity_policy_components_key_order([financial_entity_is_article_16_1_entity, dora_entity_type|_]).
test(every_ordered_key_has_a_type) :-
    dora_rts_continuity_policy_components_key_order(Keys),
    findall(Key, (member(Key, Keys), dora_rts_continuity_policy_components_key_type(Key, _)), Typed),
    Typed == Keys.
test(an_empty_profile_has_no_problem) :-
    dora_rts_continuity_policy_components_input_problems([], []).
test(an_unsure_gate_is_wrong_type) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], [wrong_type(financial_entity_is_article_16_1_entity)]).
test(a_true_gate_is_well_formed) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_article_16_1_entity, true)], []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_rts_continuity_policy_components_input_problems(_, [wrong_type(profile)]).

test(an_unsure_gate_is_not_well_formed, fail) :-
    dora_rts_continuity_policy_components_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], []).
