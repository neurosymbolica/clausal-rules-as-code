% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_subject/1, dora_rts_continuity_policy_components_profile_for/2, dora_rts_continuity_policy_components_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [decide_dora_rts_continuity_policy_components/2]).

dora_rts_continuity_policy_components_subject(simplified_framework_subject).
dora_rts_continuity_policy_components_subject(credit_institution_complete).
dora_rts_continuity_policy_components_subject(credit_institution_crisis_plans_missing).
dora_rts_continuity_policy_components_subject(credit_institution_counterparty_duty_false).
dora_rts_continuity_policy_components_subject(central_counterparty_complete).
dora_rts_continuity_policy_components_subject(central_counterparty_end_of_day_not_performed).
dora_rts_continuity_policy_components_subject(central_securities_depository_complete).
dora_rts_continuity_policy_components_subject(central_securities_depository_recovery_objective_not_performed).
dora_rts_continuity_policy_components_subject(trading_venue_complete).
dora_rts_continuity_policy_components_subject(trading_venue_data_loss_unsure).
dora_rts_continuity_policy_components_subject(gate_absent_subject).
dora_rts_continuity_policy_components_subject(type_absent_type_duty_false).
dora_rts_continuity_policy_components_subject(type_absent_objectives_absent).
dora_rts_continuity_policy_components_subject(malformed_profile_subject).

general_attributes(ObjectivesAttributes, CrisisValue, GeneralAttributes) :-
    append(ObjectivesAttributes, [attribute(continuity_policy_describes_scope_including_limitations_and_exclusions, true), attribute(continuity_policy_describes_timeframe, true), attribute(continuity_policy_describes_activation_and_deactivation_criteria, true), attribute(continuity_policy_provides_for_governance_and_organisation, true), attribute(continuity_policy_provides_for_alignment_on_failure_scenarios, true), attribute(continuity_policy_provides_for_alignment_on_recovery_objectives, true), attribute(continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation, true), attribute(continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans, true), attribute(continuity_policy_provides_for_review_of_effectiveness, true), attribute(continuity_policy_aligned_to_communication_policy, true), attribute(continuity_policy_aligned_to_communication_and_crisis_communication_actions, true), attribute(crisis_communication_plans_in_place, CrisisValue), attribute(communication_policies_for_internal_staff_and_external_stakeholders, true), attribute(staff_communication_policies_differentiate_between_staff, true), attribute(person_tasked_with_communication_strategy_and_public_and_media_function, true)], GeneralAttributes).

typed_profile(EntityType, CrisisValue, ExtraAttributes, Profile) :-
    general_attributes([attribute(continuity_policy_describes_objectives, true)], CrisisValue, GeneralAttributes),
    append([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, EntityType)|GeneralAttributes], ExtraAttributes, Profile).

counterparty_attributes(EndOfDayValue, [attribute(central_counterparty_maximum_recovery_time_not_longer_than_two_hours, true), attribute(central_counterparty_policy_takes_into_account_external_links_and_interdependencies, true), attribute(central_counterparty_continuity_arrangements_based_on_disaster_scenarios, true), attribute(central_counterparty_identical_secondary_processing_site, true), attribute(central_counterparty_secondary_business_site, true), attribute(central_counterparty_need_for_additional_processing_sites_considered, true), attribute(central_counterparty_end_of_day_procedures_and_payments_completed, EndOfDayValue)]).

depository_attributes(RecoveryValue, [attribute(central_securities_depository_policy_takes_into_account_links_and_interdependencies, true), attribute(central_securities_depository_recovery_time_objective_not_longer_than_two_hours, RecoveryValue)]).

trading_venue_attributes(DataLossValue, [attribute(trading_venue_trading_resumable_within_or_close_to_two_hours, true), attribute(trading_venue_data_loss_close_to_zero, DataLossValue)]).

dora_rts_continuity_policy_components_profile_for(simplified_framework_subject, [attribute(financial_entity_is_article_16_1_entity, true), attribute(dora_entity_type, investment_firm)]).
dora_rts_continuity_policy_components_profile_for(credit_institution_complete, Profile) :-
    typed_profile(credit_institution, true, [], Profile).
dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_missing, Profile) :-
    typed_profile(credit_institution, false, [], Profile).
dora_rts_continuity_policy_components_profile_for(credit_institution_counterparty_duty_false, Profile) :-
    typed_profile(credit_institution, true, [attribute(central_counterparty_end_of_day_procedures_and_payments_completed, false)], Profile).
dora_rts_continuity_policy_components_profile_for(central_counterparty_complete, Profile) :-
    counterparty_attributes(true, ExtraAttributes),
    typed_profile(central_counterparty, true, ExtraAttributes, Profile).
dora_rts_continuity_policy_components_profile_for(central_counterparty_end_of_day_not_performed, Profile) :-
    counterparty_attributes(false, ExtraAttributes),
    typed_profile(central_counterparty, true, ExtraAttributes, Profile).
dora_rts_continuity_policy_components_profile_for(central_securities_depository_complete, Profile) :-
    depository_attributes(true, ExtraAttributes),
    typed_profile(central_securities_depository, true, ExtraAttributes, Profile).
dora_rts_continuity_policy_components_profile_for(central_securities_depository_recovery_objective_not_performed, Profile) :-
    depository_attributes(false, ExtraAttributes),
    typed_profile(central_securities_depository, true, ExtraAttributes, Profile).
dora_rts_continuity_policy_components_profile_for(trading_venue_complete, Profile) :-
    trading_venue_attributes(true, ExtraAttributes),
    typed_profile(trading_venue, true, ExtraAttributes, Profile).
dora_rts_continuity_policy_components_profile_for(trading_venue_data_loss_unsure, Profile) :-
    trading_venue_attributes(unsure, ExtraAttributes),
    typed_profile(trading_venue, true, ExtraAttributes, Profile).
dora_rts_continuity_policy_components_profile_for(gate_absent_subject, [attribute(dora_entity_type, trading_venue)]).
dora_rts_continuity_policy_components_profile_for(type_absent_type_duty_false, Profile) :-
    general_attributes([attribute(continuity_policy_describes_objectives, true)], true, GeneralAttributes),
    append([attribute(financial_entity_is_article_16_1_entity, false)|GeneralAttributes], [attribute(central_counterparty_maximum_recovery_time_not_longer_than_two_hours, false)], Profile).
dora_rts_continuity_policy_components_profile_for(type_absent_objectives_absent, [attribute(financial_entity_is_article_16_1_entity, false)|GeneralAttributes]) :-
    general_attributes([], true, GeneralAttributes).
dora_rts_continuity_policy_components_profile_for(malformed_profile_subject, [attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, false), attribute(continuity_policy_describes_objectives, 7), attribute(financial_entity_is_microenterprise, true)]).

dora_rts_continuity_policy_components_assess(Subject, Result) :-
    dora_rts_continuity_policy_components_profile_for(Subject, Profile),
    decide_dora_rts_continuity_policy_components(Profile, Result).
