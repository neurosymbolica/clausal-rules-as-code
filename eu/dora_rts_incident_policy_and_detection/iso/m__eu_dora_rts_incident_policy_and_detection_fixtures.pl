% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_subject/1, dora_rts_incident_policy_and_detection_profile_for/2, dora_rts_incident_policy_and_detection_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [decide_dora_rts_incident_policy_and_detection/2]).

dora_rts_incident_policy_and_detection_subject(simplified_framework_entity_case).
dora_rts_incident_policy_and_detection_subject(gate_absent_case).
dora_rts_incident_policy_and_detection_subject(fully_performed_case).
dora_rts_incident_policy_and_detection_subject(one_duty_failed_case).
dora_rts_incident_policy_and_detection_subject(two_duties_failed_case).
dora_rts_incident_policy_and_detection_subject(policy_and_secure_retention_failed_case).
dora_rts_incident_policy_and_detection_subject(false_and_absent_case).
dora_rts_incident_policy_and_detection_subject(absent_duty_case).
dora_rts_incident_policy_and_detection_subject(absent_before_unsure_case).
dora_rts_incident_policy_and_detection_subject(unsure_referral_case).
dora_rts_incident_policy_and_detection_subject(ill_formed_case).
dora_rts_incident_policy_and_detection_subject(not_attribute_list_case).

case_profile(simplified_framework_entity_case, true, [ict_related_incident_policy_developed_documented_and_implemented - false, criticality_of_affected_services_considered - false]).
case_profile(gate_absent_case, absent, []).
case_profile(fully_performed_case, false, []).
case_profile(one_duty_failed_case, false, [criticality_of_affected_services_considered - false]).
case_profile(two_duties_failed_case, false, [incident_evidence_retained_for_a_period_no_longer_than_necessary - false, criteria_triggering_incident_detection_and_response_considered - false]).
case_profile(policy_and_secure_retention_failed_case, false, [ict_related_incident_policy_developed_documented_and_implemented - false, incident_evidence_retained_in_a_secure_manner - false]).
case_profile(false_and_absent_case, false, [list_of_relevant_internal_and_external_contacts_established - false, information_on_anomalous_activities_recorded_analysed_and_evaluated - absent]).
case_profile(absent_duty_case, false, [criticality_of_affected_services_considered - absent]).
case_profile(absent_before_unsure_case, false, [alerts_prioritised_within_expected_resolution_time - unsure, alerting_tools_include_automated_alerts_on_data_source_and_log_integrity - absent]).
case_profile(unsure_referral_case, false, [alerts_prioritised_within_expected_resolution_time - unsure]).

dora_rts_incident_policy_and_detection_profile_for(Subject, Profile) :-
    case_profile(Subject, GateValue, Changes),
    built_profile(GateValue, Changes, Profile).
dora_rts_incident_policy_and_detection_profile_for(ill_formed_case, [attribute(financial_entity_is_article_16_1_entity, unsure), attribute(ict_related_incident_policy_developed_documented_and_implemented, true), attribute(ict_related_incident_policy_developed_documented_and_implemented, true), attribute(microenterprise, true)]).
dora_rts_incident_policy_and_detection_profile_for(not_attribute_list_case, [attribute(financial_entity_is_article_16_1_entity, false), financial_entity]).

duty_keys([ict_related_incident_policy_developed_documented_and_implemented, ict_related_incident_management_process_documented, list_of_relevant_internal_and_external_contacts_established, technical_organisational_and_operational_incident_management_mechanisms_operated, incident_evidence_retained_for_a_period_no_longer_than_necessary, mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented, incident_evidence_retained_in_a_secure_manner, clear_roles_and_responsibilities_for_detection_and_response_set, factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed, anomalous_activities_identified_and_alerting_tools_implemented, alerts_prioritised_within_expected_resolution_time, information_on_anomalous_activities_recorded_analysed_and_evaluated, alerting_tools_include_automated_alerts_on_data_source_and_log_integrity, records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access, information_on_each_detected_anomalous_activity_logged, criteria_triggering_incident_detection_and_response_considered, criticality_of_affected_services_considered]).

built_profile(GateValue, Changes, Profile) :-
    duty_keys(DutyKeys),
    pairs_keys(Changes, ChangedKeys),
    findall(attribute(Key, Value), (member(Key, DutyKeys), changed_value(ChangedKeys, Changes, Key, Value)), DutyAttributes),
    gate_attributes(GateValue, GateAttributes),
    append(GateAttributes, DutyAttributes, Profile).

changed_value(ChangedKeys, Changes, Key, Value) :-
    memberd_t(Key, ChangedKeys, Changed),
    value_from(Changed, Changes, Key, Value).

value_from(false, _, _, true).
value_from(true, Changes, Key, Value) :-
    member(Key - Value, Changes),
    dif(Value, absent).

gate_attributes(absent, []).
gate_attributes(GateValue, [attribute(financial_entity_is_article_16_1_entity, GateValue)]) :-
    dif(GateValue, absent).

dora_rts_incident_policy_and_detection_assess(Subject, Result) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    decide_dora_rts_incident_policy_and_detection(Profile, Result).

test(every_subject_has_one_profile) :-
    findall(Subject, dora_rts_incident_policy_and_detection_subject(Subject), Subjects),
    findall(Subject, (member(Subject, Subjects), dora_rts_incident_policy_and_detection_profile_for(Subject, _)), Profiled),
    Profiled == Subjects.
test(the_fully_performed_profile_has_eighteen_keys) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    length(Profile, 18).
test(an_absent_change_drops_the_key) :-
    dora_rts_incident_policy_and_detection_profile_for(absent_duty_case, Profile),
    length(Profile, 17).
