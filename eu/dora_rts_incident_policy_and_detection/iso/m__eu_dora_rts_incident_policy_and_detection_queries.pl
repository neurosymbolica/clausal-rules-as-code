% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_queries, [dora_rts_incident_policy_and_detection_profile_keys/1, dora_rts_incident_policy_and_detection_what_if/4, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0, required/1, outstanding/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, unsure/0, financial_entity_is_article_16_1_entity/0, ict_related_incident_policy_developed_documented_and_implemented/0, ict_related_incident_management_process_documented/0, list_of_relevant_internal_and_external_contacts_established/0, technical_organisational_and_operational_incident_management_mechanisms_operated/0, incident_evidence_retained_for_a_period_no_longer_than_necessary/0, mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented/0, incident_evidence_retained_in_a_secure_manner/0, clear_roles_and_responsibilities_for_detection_and_response_set/0, factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed/0, anomalous_activities_identified_and_alerting_tools_implemented/0, alerts_prioritised_within_expected_resolution_time/0, information_on_anomalous_activities_recorded_analysed_and_evaluated/0, alerting_tools_include_automated_alerts_on_data_source_and_log_integrity/0, records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access/0, information_on_each_detected_anomalous_activity_logged/0, criteria_triggering_incident_detection_and_response_considered/0, criticality_of_affected_services_considered/0, ict_related_incident_policy/0, documentation_of_incident_management_process/0, list_of_relevant_contacts/0, incident_management_mechanisms/0, retention_of_incident_evidence/0, analysis_of_significant_or_recurring_incidents/0, secure_retention_of_incident_evidence/0, detection_and_response_roles_and_responsibilities/0, collection_monitoring_and_analysis/0, identification_of_anomalies_and_alerting_tools/0, prioritisation_of_alerts/0, recording_and_evaluation_of_anomalous_activities/0, automated_alerts_on_data_source_and_log_integrity/0, protection_of_records_of_anomalous_activities/0, logging_of_detected_anomalous_activities/0, consideration_of_incident_detection_criteria/0, consideration_of_criticality_of_affected_services/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [dora_rts_incident_policy_and_detection_status/2]).

dora_rts_incident_policy_and_detection_profile_keys([financial_entity_is_article_16_1_entity, ict_related_incident_policy_developed_documented_and_implemented, ict_related_incident_management_process_documented, list_of_relevant_internal_and_external_contacts_established, technical_organisational_and_operational_incident_management_mechanisms_operated, incident_evidence_retained_for_a_period_no_longer_than_necessary, mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented, incident_evidence_retained_in_a_secure_manner, clear_roles_and_responsibilities_for_detection_and_response_set, factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed, anomalous_activities_identified_and_alerting_tools_implemented, alerts_prioritised_within_expected_resolution_time, information_on_anomalous_activities_recorded_analysed_and_evaluated, alerting_tools_include_automated_alerts_on_data_source_and_log_integrity, records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access, information_on_each_detected_anomalous_activity_logged, criteria_triggering_incident_detection_and_response_considered, criticality_of_affected_services_considered]).

dora_rts_incident_policy_and_detection_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    attribute_overridden(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_rts_incident_policy_and_detection_status(Hypothesis, NewStatus).

attribute_overridden(Profile, Key, Value, Hypothesis) :-
    values_overridden(Profile, Key, Value, Overridden, false, Found),
    override_added(Found, Key, Value, Overridden, Hypothesis).

override_added(true, _, _, Overridden, Overridden).
override_added(false, Key, Value, Overridden, [attribute(Key, Value)|Overridden]).

values_overridden(Term, _, _, Term, Found, Found) :-
    var(Term).
values_overridden(Term, _, _, Term, Found, Found) :-
    Term == [].
values_overridden(Term, Key, Value, [NewElement|NewElements], FoundIn, FoundOut) :-
    nonvar(Term),
    Term = [Element|Elements],
    element_overridden(Element, Key, Value, NewElement, FoundIn, FoundMiddle),
    values_overridden(Elements, Key, Value, NewElements, FoundMiddle, FoundOut).
values_overridden(Term, _, _, Term, Found, Found) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

element_overridden(Element, _, _, Element, Found, Found) :-
    var(Element).
element_overridden(Element, Key, Value, attribute(ElementKey, Value), _, true) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == Key.
element_overridden(Element, Key, _, Element, Found, Found) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== Key.
element_overridden(Element, _, _, Element, Found, Found) :-
    nonvar(Element),
    Element \= attribute(_, _).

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

required(Duties) :-
    clausal_is_list(Duties).

outstanding(Duties) :-
    clausal_is_list(Duties).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

needs_legal_review(Reason, Context) :-
    compound(Reason),
    clausal_is_list(Context).

open_textured(JudgementKey, Citation) :-
    atom(JudgementKey),
    compound(Citation).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Clause, Citations) :-
    nonvar(Clause),
    clausal_is_list(Citations).

input_problems(Problems) :-
    clausal_is_list(Problems).

test(the_schema_has_eighteen_keys) :-
    dora_rts_incident_policy_and_detection_profile_keys(Keys),
    length(Keys, 18).
test(the_schema_starts_with_the_gate) :-
    dora_rts_incident_policy_and_detection_profile_keys([financial_entity_is_article_16_1_entity|_]).
test(an_override_replaces_a_present_value) :-
    findall(Hypothesis, attribute_overridden([attribute(financial_entity_is_article_16_1_entity, false)], financial_entity_is_article_16_1_entity, true, Hypothesis), Hypotheses),
    Hypotheses == [[attribute(financial_entity_is_article_16_1_entity, true)]].
test(an_override_adds_an_absent_key) :-
    attribute_overridden([], financial_entity_is_article_16_1_entity, true, Hypothesis),
    Hypothesis == [attribute(financial_entity_is_article_16_1_entity, true)].
test(the_result_atoms_are_declared) :-
    complete,
    incomplete,
    none_outstanding,
    simplified_framework_entity,
    unsure.
test(the_constructors_hold_for_their_shapes) :-
    required([ict_related_incident_policy]),
    indeterminate([financial_entity_is_article_16_1_entity]),
    open_textured(criticality_of_affected_services_considered, cite(eu_reg_2024_1774_art_23_6)).
