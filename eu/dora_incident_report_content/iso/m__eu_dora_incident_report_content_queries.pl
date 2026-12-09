% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_queries, [dora_incident_report_content_profile_keys/1, dora_incident_report_content_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_kernel, [dora_incident_report_content_input_problems/2]).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [dora_incident_report_content_status/2]).

dora_incident_report_content_profile_keys([accurate_data_available, previously_provided_information_changed, competent_authority_requested_individual_report, time_limits_met, regular_activities_recovered, root_cause_analysis_completed, providing_information_on_non_major_recurring_incidents, recurring_incidents_cumulatively_meet_major_conditions, able_to_use_secure_electronic_channel, competent_authority_requires_resubmission, now_able_to_use_secure_electronic_channel, incident_previously_reported_as_major, entity_concluded_criteria_never_fulfilled, reporting_obligation_outsourced, outsourcing_ended, provider_reporting_obligations_outsourced, incident_originates_from_third_party_ict_service_provider, provider_serves_more_than_one_entity_or_group, classified_major_by_each_covered_entity, affected_entities_in_single_member_state, covered_entities_supervised_by_same_authority, authorities_explicitly_permitted_aggregation, covered_entities_include_excluded_type, notifying_significant_cyber_threat, affected_entity_differs_from_submitting_entity, financial_entity_belongs_to_group, geographical_spread_threshold_met, incident_originates_from_third_party_provider_or_other_financial_entity, other_information_not_covered_by_template, competent_authority_reference_code_provided, incident_caused_service_downtime, relevant_clients_or_financial_counterparts_threshold_met, transactions_affected, reputational_impact_threshold_met, duration_and_service_downtime_threshold_met, data_losses_threshold_met, other_incident_type_selected, cybersecurity_related_incident_type_selected, other_threat_technique_selected, infrastructure_components_affected, other_authorities_informed, temporary_actions_taken_or_planned, other_root_cause_type_selected, risk_to_critical_functions_for_resolution, resolvability_affected, major_incident_comprises_recurring_incidents, report_not_provided_by_affected_entity_directly, notifying_entity_differs_from_submitting_entity, second_contact_name_available, second_contact_email_available, second_contact_telephone_available, other_stakeholders_informed_of_threat, indicators_of_compromise_available, other_threat_information_available]).

dora_incident_report_content_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_incident_report_content_status(Hypothesis, NewStatus).

override_attribute([], Key, Value, [attribute(Key, Value)]).
override_attribute([attribute(ElementKey, _OldValue)|Elements], Key, Value, Hypothesis) :-
    ElementKey == Key,
    override_attribute(Elements, Key, Value, Hypothesis).
override_attribute([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|Hypothesis]) :-
    ElementKey \== Key,
    override_attribute(Elements, Key, Value, Hypothesis).

test(what_if_an_unsure_fact_rejects_the_profile) :-
    dora_incident_report_content_what_if([], time_limits_met, unsure, profile_rejected).
test(what_if_replaces_a_bad_value) :-
    dora_incident_report_content_what_if([attribute(time_limits_met, unsure)], time_limits_met, true, facts_missing).
test(what_if_drops_a_duplicate) :-
    dora_incident_report_content_what_if([attribute(time_limits_met, true), attribute(time_limits_met, false)], time_limits_met, false, facts_missing).
test(the_schema_has_fifty_four_keys) :-
    dora_incident_report_content_profile_keys(Keys),
    length(Keys, 54).

test(what_if_replacement_is_not_still_rejected, fail) :-
    dora_incident_report_content_what_if([attribute(time_limits_met, unsure)], time_limits_met, true, profile_rejected).
