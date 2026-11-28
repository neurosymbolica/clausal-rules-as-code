% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_queries, [dora_rts_incident_policy_and_detection_profile_keys/1, dora_rts_incident_policy_and_detection_what_if/4, dora_rts_incident_policy_and_detection_compliance_check/3, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0, unsure/0, financial_entity_is_article_16_1_entity/0, ict_related_incident_policy_developed_documented_and_implemented/0, ict_related_incident_management_process_documented/0, list_of_relevant_internal_and_external_contacts_established/0, technical_organisational_and_operational_incident_management_mechanisms_operated/0, incident_evidence_retained_for_a_period_no_longer_than_necessary/0, mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented/0, incident_evidence_retained_in_a_secure_manner/0, clear_roles_and_responsibilities_for_detection_and_response_set/0, factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed/0, anomalous_activities_identified_and_alerting_tools_implemented/0, alerts_prioritised_within_expected_resolution_time/0, information_on_anomalous_activities_recorded_analysed_and_evaluated/0, alerting_tools_include_automated_alerts_on_data_source_and_log_integrity/0, records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access/0, information_on_each_detected_anomalous_activity_logged/0, criteria_triggering_incident_detection_and_response_considered/0, criticality_of_affected_services_considered/0, ict_related_incident_policy/0, documentation_of_incident_management_process/0, list_of_relevant_contacts/0, incident_management_mechanisms/0, retention_of_incident_evidence/0, analysis_of_significant_or_recurring_incidents/0, secure_retention_of_incident_evidence/0, detection_and_response_roles_and_responsibilities/0, collection_monitoring_and_analysis/0, identification_of_anomalies_and_alerting_tools/0, prioritisation_of_alerts/0, recording_and_evaluation_of_anomalous_activities/0, automated_alerts_on_data_source_and_log_integrity/0, protection_of_records_of_anomalous_activities/0, logging_of_detected_anomalous_activities/0, consideration_of_incident_detection_criteria/0, consideration_of_criticality_of_affected_services/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys_values/3]).
:- use_module(library(reif), [(=)/3]).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(library(reif), [if_/3, memberd_t/3]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_citations, [implements/1]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [dora_rts_incident_policy_and_detection_status/2, rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_outstanding/3]).

dora_rts_incident_policy_and_detection_profile_keys([financial_entity_is_article_16_1_entity, ict_related_incident_policy_developed_documented_and_implemented, ict_related_incident_management_process_documented, list_of_relevant_internal_and_external_contacts_established, technical_organisational_and_operational_incident_management_mechanisms_operated, incident_evidence_retained_for_a_period_no_longer_than_necessary, mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented, incident_evidence_retained_in_a_secure_manner, clear_roles_and_responsibilities_for_detection_and_response_set, factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed, anomalous_activities_identified_and_alerting_tools_implemented, alerts_prioritised_within_expected_resolution_time, information_on_anomalous_activities_recorded_analysed_and_evaluated, alerting_tools_include_automated_alerts_on_data_source_and_log_integrity, records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access, information_on_each_detected_anomalous_activity_logged, criteria_triggering_incident_detection_and_response_considered, criticality_of_affected_services_considered]).

complete.

incomplete.

none_outstanding.

simplified_framework_entity.

unsure.

financial_entity_is_article_16_1_entity.

ict_related_incident_policy_developed_documented_and_implemented.

ict_related_incident_management_process_documented.

list_of_relevant_internal_and_external_contacts_established.

technical_organisational_and_operational_incident_management_mechanisms_operated.

incident_evidence_retained_for_a_period_no_longer_than_necessary.

mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented.

incident_evidence_retained_in_a_secure_manner.

clear_roles_and_responsibilities_for_detection_and_response_set.

factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed.

anomalous_activities_identified_and_alerting_tools_implemented.

alerts_prioritised_within_expected_resolution_time.

information_on_anomalous_activities_recorded_analysed_and_evaluated.

alerting_tools_include_automated_alerts_on_data_source_and_log_integrity.

records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access.

information_on_each_detected_anomalous_activity_logged.

criteria_triggering_incident_detection_and_response_considered.

criticality_of_affected_services_considered.

ict_related_incident_policy.

documentation_of_incident_management_process.

list_of_relevant_contacts.

incident_management_mechanisms.

retention_of_incident_evidence.

analysis_of_significant_or_recurring_incidents.

secure_retention_of_incident_evidence.

detection_and_response_roles_and_responsibilities.

collection_monitoring_and_analysis.

identification_of_anomalies_and_alerting_tools.

prioritisation_of_alerts.

recording_and_evaluation_of_anomalous_activities.

automated_alerts_on_data_source_and_log_integrity.

protection_of_records_of_anomalous_activities.

logging_of_detected_anomalous_activities.

consideration_of_incident_detection_criteria.

consideration_of_criticality_of_affected_services.

dora_rts_incident_policy_and_detection_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, Problems),
    what_if_after_check(Problems, Profile, OverriddenKey, NewValue, NewStatus).

what_if_after_check([Problem|Problems], _, _, _, input_problems([Problem|Problems])).
what_if_after_check([], Profile, OverriddenKey, NewValue, NewStatus) :-
    exclude(attribute_has_key(OverriddenKey), Profile, Remaining),
    append(Remaining, [attribute(OverriddenKey, NewValue)], Hypothesis),
    dora_rts_incident_policy_and_detection_status(Hypothesis, NewStatus).

attribute_has_key(Key, attribute(AttributeKey, _)) :-
    AttributeKey == Key.

dora_rts_incident_policy_and_detection_compliance_check(Profile, Action, Verdict) :-
    rts_incident_policy_and_detection_duties_required(Profile, Result, _Citations),
    compliance_after_gate(Result, Action, Verdict).

compliance_after_gate(input_problems(Problems), _, input_problems(Problems)).
compliance_after_gate(indeterminate(MissingKeys), _, indeterminate(MissingKeys)).
compliance_after_gate(simplified_framework_entity, Action, compliance(Action, permitted, [cite(eu_reg_2022_2554_art_16_1)])) :-
    implements(eu_reg_2022_2554_art_16_1),
    action_duty(Action, _).
compliance_after_gate(required(Duties), Action, Verdict) :-
    action_duty(Action, Duty),
    memberd_t(Duty, Duties, Known),
    compliance_for_duty(Known, Action, Duty, Verdict).

action_duty(perform(Duty), Duty).
action_duty(omit(Duty), Duty).

compliance_for_duty(false, Action, _, unknown_duty(Action)).
compliance_for_duty(true, perform(Duty), Duty, compliance(perform(Duty), obligatory, [Citation])) :-
    implements(eu_reg_2024_1774_art_22),
    duty_citation(Duty, Citation).
compliance_for_duty(true, omit(Duty), Duty, compliance(omit(Duty), forbidden, [Citation])) :-
    implements(eu_reg_2024_1774_art_22),
    duty_citation(Duty, Citation).

duty_citation(Duty, Citation) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], required(Duties), _),
    dora_rts_incident_policy_and_detection_profile_keys([_|DutyKeys]),
    pairs_keys_values(DutyKeyPairs, Duties, DutyKeys),
    member(Duty - FailingKey, DutyKeyPairs),
    findall(attribute(Key, Value), (member(Key, DutyKeys), failing_value(FailingKey, Key, Value)), Attributes),
    rts_incident_policy_and_detection_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, false)|Attributes], outstanding([Duty]), [Citation]).

failing_value(FailingKey, Key, Value) :-
    if_(Key = FailingKey, Value = false, Value = true).

test(profile_keys_are_eighteen_gate_first) :-
    dora_rts_incident_policy_and_detection_profile_keys(Keys),
    length(Keys, 18),
    Keys = [financial_entity_is_article_16_1_entity|_].
test(omitting_a_duty_is_forbidden_when_the_gate_is_false) :-
    findall(Verdict, dora_rts_incident_policy_and_detection_compliance_check([attribute(financial_entity_is_article_16_1_entity, false)], omit(prioritisation_of_alerts), Verdict), Verdicts),
    Verdicts == [compliance(omit(prioritisation_of_alerts), forbidden, [cite(eu_reg_2024_1774_art_23_2_c)])].
test(performing_a_duty_is_obligatory_when_the_gate_is_false) :-
    dora_rts_incident_policy_and_detection_compliance_check([attribute(financial_entity_is_article_16_1_entity, false)], perform(secure_retention_of_incident_evidence), compliance(perform(secure_retention_of_incident_evidence), obligatory, [cite(eu_reg_2024_1774_art_22)])).
test(omitting_a_duty_is_permitted_when_the_gate_is_true) :-
    dora_rts_incident_policy_and_detection_compliance_check([attribute(financial_entity_is_article_16_1_entity, true)], omit(prioritisation_of_alerts), compliance(omit(prioritisation_of_alerts), permitted, [cite(eu_reg_2022_2554_art_16_1)])).
test(compliance_asks_for_an_absent_gate) :-
    dora_rts_incident_policy_and_detection_compliance_check([], omit(prioritisation_of_alerts), indeterminate([financial_entity_is_article_16_1_entity])).
test(compliance_names_an_unknown_duty) :-
    dora_rts_incident_policy_and_detection_compliance_check([attribute(financial_entity_is_article_16_1_entity, false)], omit(painting_the_office), unknown_duty(omit(painting_the_office))).
test(compliance_refuses_an_ill_formed_profile) :-
    dora_rts_incident_policy_and_detection_compliance_check([attribute(colour, blue)], omit(prioritisation_of_alerts), input_problems([unknown_key(colour)])).
test(what_if_flips_a_failed_duty_to_complete) :-
    dora_rts_incident_policy_and_detection_profile_keys([_|DutyKeys]),
    findall(attribute(Key, Value), (member(Key, DutyKeys), failing_value(criticality_of_affected_services_considered, Key, Value)), Attributes),
    Profile = [attribute(financial_entity_is_article_16_1_entity, false)|Attributes],
    dora_rts_incident_policy_and_detection_status(Profile, incomplete),
    dora_rts_incident_policy_and_detection_what_if(Profile, criticality_of_affected_services_considered, true, complete).
test(what_if_adds_an_absent_gate) :-
    dora_rts_incident_policy_and_detection_what_if([], financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_keeps_input_problems) :-
    dora_rts_incident_policy_and_detection_what_if([colour], financial_entity_is_article_16_1_entity, true, input_problems([wrong_type(profile)])).
test(root_atoms_are_defined) :-
    complete,
    incomplete,
    none_outstanding,
    simplified_framework_entity,
    unsure.
test(result_constructors_build_and_destructure) :-
    Result = required([ict_related_incident_policy]),
    Result = required(Duties),
    Duties == [ict_related_incident_policy].

test(omitting_a_duty_is_not_permitted_when_the_gate_is_false, fail) :-
    dora_rts_incident_policy_and_detection_compliance_check([attribute(financial_entity_is_article_16_1_entity, false)], omit(prioritisation_of_alerts), compliance(_, permitted, _)).
