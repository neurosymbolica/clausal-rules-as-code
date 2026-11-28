% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_subject/1, dora_rts_incident_policy_and_detection_profile_for/2, dora_rts_incident_policy_and_detection_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [decide_dora_rts_incident_policy_and_detection/2]).

dora_rts_incident_policy_and_detection_subject(all_duties_performed).
dora_rts_incident_policy_and_detection_subject(one_duty_not_performed).
dora_rts_incident_policy_and_detection_subject(article_16_1_entity).
dora_rts_incident_policy_and_detection_subject(gate_absent).
dora_rts_incident_policy_and_detection_subject(one_duty_unsure).
dora_rts_incident_policy_and_detection_subject(one_duty_absent).
dora_rts_incident_policy_and_detection_subject(one_duty_not_performed_others_absent).
dora_rts_incident_policy_and_detection_subject(lead_and_secure_retention_not_performed).
dora_rts_incident_policy_and_detection_subject(gate_given_unsure).
dora_rts_incident_policy_and_detection_subject(duplicate_and_unknown_keys).
dora_rts_incident_policy_and_detection_subject(not_an_attribute_list).

performed_duty_attributes([attribute(ict_related_incident_policy_developed_documented_and_implemented, true), attribute(ict_related_incident_management_process_documented, true), attribute(list_of_relevant_internal_and_external_contacts_established, true), attribute(technical_organisational_and_operational_incident_management_mechanisms_operated, true), attribute(incident_evidence_retained_for_a_period_no_longer_than_necessary, true), attribute(mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented, true), attribute(incident_evidence_retained_in_a_secure_manner, true), attribute(clear_roles_and_responsibilities_for_detection_and_response_set, true), attribute(factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed, true), attribute(anomalous_activities_identified_and_alerting_tools_implemented, true), attribute(alerts_prioritised_within_expected_resolution_time, true), attribute(information_on_anomalous_activities_recorded_analysed_and_evaluated, true), attribute(alerting_tools_include_automated_alerts_on_data_source_and_log_integrity, true), attribute(records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access, true), attribute(information_on_each_detected_anomalous_activity_logged, true), attribute(criteria_triggering_incident_detection_and_response_considered, true), attribute(criticality_of_affected_services_considered, true)]).

value_replaced([], _, _, []).
value_replaced([attribute(Key, _)|Attributes], Key, Value, [attribute(Key, Value)|Replaced]) :-
    value_replaced(Attributes, Key, Value, Replaced).
value_replaced([attribute(OtherKey, OtherValue)|Attributes], Key, Value, [attribute(OtherKey, OtherValue)|Replaced]) :-
    dif(OtherKey, Key),
    value_replaced(Attributes, Key, Value, Replaced).

key_removed([], _, []).
key_removed([attribute(Key, _)|Attributes], Key, Remaining) :-
    key_removed(Attributes, Key, Remaining).
key_removed([attribute(OtherKey, OtherValue)|Attributes], Key, [attribute(OtherKey, OtherValue)|Remaining]) :-
    dif(OtherKey, Key),
    key_removed(Attributes, Key, Remaining).

dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, [attribute(financial_entity_is_article_16_1_entity, false)|Attributes]) :-
    performed_duty_attributes(Attributes).
dora_rts_incident_policy_and_detection_profile_for(one_duty_not_performed, [attribute(financial_entity_is_article_16_1_entity, false)|Attributes]) :-
    performed_duty_attributes(Performed),
    value_replaced(Performed, criticality_of_affected_services_considered, false, Attributes).
dora_rts_incident_policy_and_detection_profile_for(article_16_1_entity, [attribute(financial_entity_is_article_16_1_entity, true)|Attributes]) :-
    performed_duty_attributes(Attributes).
dora_rts_incident_policy_and_detection_profile_for(gate_absent, Attributes) :-
    performed_duty_attributes(Attributes).
dora_rts_incident_policy_and_detection_profile_for(one_duty_unsure, [attribute(financial_entity_is_article_16_1_entity, false)|Attributes]) :-
    performed_duty_attributes(Performed),
    value_replaced(Performed, alerts_prioritised_within_expected_resolution_time, unsure, Attributes).
dora_rts_incident_policy_and_detection_profile_for(one_duty_absent, [attribute(financial_entity_is_article_16_1_entity, false)|Attributes]) :-
    performed_duty_attributes(Performed),
    key_removed(Performed, alerts_prioritised_within_expected_resolution_time, Attributes).
dora_rts_incident_policy_and_detection_profile_for(one_duty_not_performed_others_absent, [attribute(financial_entity_is_article_16_1_entity, false), attribute(incident_evidence_retained_in_a_secure_manner, false)]).
dora_rts_incident_policy_and_detection_profile_for(lead_and_secure_retention_not_performed, [attribute(financial_entity_is_article_16_1_entity, false)|Attributes]) :-
    performed_duty_attributes(Performed),
    value_replaced(Performed, ict_related_incident_policy_developed_documented_and_implemented, false, FirstReplaced),
    value_replaced(FirstReplaced, incident_evidence_retained_in_a_secure_manner, false, Attributes).
dora_rts_incident_policy_and_detection_profile_for(gate_given_unsure, [attribute(financial_entity_is_article_16_1_entity, unsure)|Attributes]) :-
    performed_duty_attributes(Attributes).
dora_rts_incident_policy_and_detection_profile_for(duplicate_and_unknown_keys, [attribute(financial_entity_is_article_16_1_entity, false), attribute(entity_size, small), attribute(financial_entity_is_article_16_1_entity, false)]).
dora_rts_incident_policy_and_detection_profile_for(not_an_attribute_list, not_an_attribute_list).

dora_rts_incident_policy_and_detection_assess(Subject, Result) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    decide_dora_rts_incident_policy_and_detection(Profile, Result).
