% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [decide_dora_rts_incident_policy_and_detection/2, dora_rts_incident_policy_and_detection_status/2, dora_rts_incident_policy_and_detection_checklist/2, dora_rts_incident_policy_and_detection_decision_resolvable/1, dora_rts_incident_policy_and_detection_status_values/1, rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(library(reif), [(=)/3]).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(library(reif), [memberd_t/3, if_/3]).

dora_rts_incident_policy_and_detection_status_values([complete, incomplete, simplified_framework_entity]).

duty(ict_related_incident_policy, ict_related_incident_policy_developed_documented_and_implemented, cite(eu_reg_2024_1774_art_22)).
duty(documentation_of_incident_management_process, ict_related_incident_management_process_documented, cite(eu_reg_2024_1774_art_22_a)).
duty(list_of_relevant_contacts, list_of_relevant_internal_and_external_contacts_established, cite(eu_reg_2024_1774_art_22_b)).
duty(incident_management_mechanisms, technical_organisational_and_operational_incident_management_mechanisms_operated, cite(eu_reg_2024_1774_art_22_c)).
duty(retention_of_incident_evidence, incident_evidence_retained_for_a_period_no_longer_than_necessary, cite(eu_reg_2024_1774_art_22_d)).
duty(analysis_of_significant_or_recurring_incidents, mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented, cite(eu_reg_2024_1774_art_22_e)).
duty(secure_retention_of_incident_evidence, incident_evidence_retained_in_a_secure_manner, cite(eu_reg_2024_1774_art_22)).
duty(detection_and_response_roles_and_responsibilities, clear_roles_and_responsibilities_for_detection_and_response_set, cite(eu_reg_2024_1774_art_23_1)).
duty(collection_monitoring_and_analysis, factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed, cite(eu_reg_2024_1774_art_23_2_a)).
duty(identification_of_anomalies_and_alerting_tools, anomalous_activities_identified_and_alerting_tools_implemented, cite(eu_reg_2024_1774_art_23_2_b)).
duty(prioritisation_of_alerts, alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)).
duty(recording_and_evaluation_of_anomalous_activities, information_on_anomalous_activities_recorded_analysed_and_evaluated, cite(eu_reg_2024_1774_art_23_2_d)).
duty(automated_alerts_on_data_source_and_log_integrity, alerting_tools_include_automated_alerts_on_data_source_and_log_integrity, cite(eu_reg_2024_1774_art_23_2)).
duty(protection_of_records_of_anomalous_activities, records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access, cite(eu_reg_2024_1774_art_23_3)).
duty(logging_of_detected_anomalous_activities, information_on_each_detected_anomalous_activity_logged, cite(eu_reg_2024_1774_art_23_4)).
duty(consideration_of_incident_detection_criteria, criteria_triggering_incident_detection_and_response_considered, cite(eu_reg_2024_1774_art_23_5)).
duty(consideration_of_criticality_of_affected_services, criticality_of_affected_services_considered, cite(eu_reg_2024_1774_art_23_6)).

referral(ict_related_incident_policy_unclear, open_textured, ict_related_incident_policy_developed_documented_and_implemented, cite(eu_reg_2024_1774_art_22)).
referral(documentation_of_incident_management_process_unclear, open_textured, ict_related_incident_management_process_documented, cite(eu_reg_2024_1774_art_22_a)).
referral(list_of_relevant_contacts_unclear, open_textured, list_of_relevant_internal_and_external_contacts_established, cite(eu_reg_2024_1774_art_22_b)).
referral(incident_management_mechanisms_unclear, open_textured, technical_organisational_and_operational_incident_management_mechanisms_operated, cite(eu_reg_2024_1774_art_22_c)).
referral(retention_of_incident_evidence_unclear, open_textured, incident_evidence_retained_for_a_period_no_longer_than_necessary, cite(eu_reg_2024_1774_art_22_d)).
referral(analysis_of_significant_or_recurring_incidents_unclear, open_textured, mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented, cite(eu_reg_2024_1774_art_22_e)).
referral(secure_retention_of_incident_evidence_unclear, open_textured, incident_evidence_retained_in_a_secure_manner, cite(eu_reg_2024_1774_art_22)).
referral(detection_and_response_roles_and_responsibilities_unclear, open_textured, clear_roles_and_responsibilities_for_detection_and_response_set, cite(eu_reg_2024_1774_art_23_1)).
referral(collection_monitoring_and_analysis_unclear, open_textured, factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed, cite(eu_reg_2024_1774_art_23_2_a)).
referral(identification_of_anomalies_and_alerting_tools_unclear, open_textured, anomalous_activities_identified_and_alerting_tools_implemented, cite(eu_reg_2024_1774_art_23_2_b)).
referral(prioritisation_of_alerts_unclear, open_textured, alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)).
referral(recording_and_evaluation_of_anomalous_activities_unclear, open_textured, information_on_anomalous_activities_recorded_analysed_and_evaluated, cite(eu_reg_2024_1774_art_23_2_d)).
referral(automated_alerts_on_data_source_and_log_integrity_unclear, open_textured, alerting_tools_include_automated_alerts_on_data_source_and_log_integrity, cite(eu_reg_2024_1774_art_23_2)).
referral(protection_of_records_of_anomalous_activities_unclear, open_textured, records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access, cite(eu_reg_2024_1774_art_23_3)).
referral(logging_of_detected_anomalous_activities_unclear, open_textured, information_on_each_detected_anomalous_activity_logged, cite(eu_reg_2024_1774_art_23_4)).
referral(consideration_of_incident_detection_criteria_unclear, open_textured, criteria_triggering_incident_detection_and_response_considered, cite(eu_reg_2024_1774_art_23_5)).
referral(consideration_of_criticality_of_affected_services_unclear, open_textured, criticality_of_affected_services_considered, cite(eu_reg_2024_1774_art_23_6)).

fixed_citations([cite(eu_reg_2024_1774_art_22), cite(eu_reg_2024_1774_art_23_1), cite(eu_reg_2024_1774_art_23_2), cite(eu_reg_2024_1774_art_23_3), cite(eu_reg_2024_1774_art_23_4), cite(eu_reg_2024_1774_art_23_5), cite(eu_reg_2024_1774_art_23_6)]).

gate_citations([cite(eu_reg_2022_2554_art_16_1)]).

contract_keys([financial_entity_is_article_16_1_entity|DutyKeys]) :-
    findall(Key, duty(_, Key, _), DutyKeys).

key_state(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, Value) :-
    profile_get(Profile, Key, Value).

duty_states(Profile, States) :-
    findall(Key - State, (duty(_, Key, _), key_state(Profile, Key, State)), States).

first_with_state([Key - State|_], State, Key).
first_with_state([_ - Other|Pairs], State, Key) :-
    dif(Other, State),
    first_with_state(Pairs, State, Key).

present_pairs(Profile, Pairs) :-
    contract_keys(Keys),
    findall(Key - Value, (member(Key, Keys), profile_get(Profile, Key, Value)), Pairs).

referral_citation(Key, Citation) :-
    referral(_, open_textured, Key, Citation).

all_duties(Duties) :-
    findall(Duty, duty(Duty, _, _), Duties).

referral_answer(Profile, States, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)])) :-
    first_with_state(States, unsure, Key),
    referral_citation(Key, Citation),
    present_pairs(Profile, Pairs).

gate_state(Profile, State) :-
    key_state(Profile, financial_entity_is_article_16_1_entity, State).

rts_incident_policy_and_detection_duties_required(Profile, Result, Citations) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, Problems),
    required_after_check(Problems, Profile, Result, Citations).

required_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
required_after_check([], Profile, Result, Citations) :-
    gate_state(Profile, Gate),
    required_after_gate(Gate, Result, Citations).

required_after_gate(true, simplified_framework_entity, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    gate_citations(Citations).
required_after_gate(absent, indeterminate([financial_entity_is_article_16_1_entity]), []).
required_after_gate(false, required(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_22),
    all_duties(Duties),
    fixed_citations(Citations).

rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, Problems),
    complete_after_check(Problems, Profile, Result, Citations).

complete_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
complete_after_check([], Profile, Result, Citations) :-
    gate_state(Profile, Gate),
    complete_after_gate(Gate, Profile, Result, Citations).

complete_after_gate(true, _, simplified_framework_entity, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    gate_citations(Citations).
complete_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
complete_after_gate(false, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    duty_states(Profile, States),
    pairs_values(States, Values),
    memberd_t(false, Values, HasFailure),
    memberd_t(absent, Values, HasAbsent),
    memberd_t(unsure, Values, HasUnsure),
    complete_route(HasFailure, HasAbsent, HasUnsure, Profile, States, Result, Citations).

complete_route(true, _, _, _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_22),
    fixed_citations(Citations).
complete_route(false, true, _, _, States, indeterminate([Key]), []) :-
    first_with_state(States, absent, Key).
complete_route(false, false, true, Profile, States, Result, []) :-
    referral_answer(Profile, States, Result).
complete_route(false, false, false, _, _, complete, Citations) :-
    implements(eu_reg_2024_1774_art_22),
    fixed_citations(Citations).

rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, Problems),
    outstanding_after_check(Problems, Profile, Result, Citations).

outstanding_after_check([Problem|Problems], _, input_problems([Problem|Problems]), []).
outstanding_after_check([], Profile, Result, Citations) :-
    gate_state(Profile, Gate),
    outstanding_after_gate(Gate, Profile, Result, Citations).

outstanding_after_gate(true, _, simplified_framework_entity, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    gate_citations(Citations).
outstanding_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
outstanding_after_gate(false, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    duty_states(Profile, States),
    pairs_values(States, Values),
    memberd_t(absent, Values, HasAbsent),
    memberd_t(unsure, Values, HasUnsure),
    outstanding_route(HasAbsent, HasUnsure, Profile, States, Result, Citations).

outstanding_route(true, _, _, States, indeterminate([Key]), []) :-
    first_with_state(States, absent, Key).
outstanding_route(false, true, Profile, States, Result, []) :-
    referral_answer(Profile, States, Result).
outstanding_route(false, false, _, States, Result, Citations) :-
    implements(eu_reg_2024_1774_art_22),
    failing_duties(States, Failing),
    outstanding_final(Failing, Result, Citations).

failing_duties(States, Failing) :-
    findall(Duty, (duty(Duty, Key, _), member(Key - false, States)), Failing).

outstanding_final([], none_outstanding, Citations) :-
    implements(eu_reg_2024_1774_art_22),
    fixed_citations(Citations).
outstanding_final([Duty|Duties], outstanding([Duty|Duties]), Citations) :-
    implements(eu_reg_2024_1774_art_22),
    findall(Citation, (member(Failing, [Duty|Duties]), duty(Failing, _, Citation)), RawCitations),
    sort(RawCitations, Citations).

decide_dora_rts_incident_policy_and_detection(Profile, dora_rts_incident_policy_and_detection_verdict(Status, Citations)) :-
    rts_incident_policy_and_detection_duties_complete(Profile, Status, Citations).

dora_rts_incident_policy_and_detection_status(Profile, Status) :-
    decide_dora_rts_incident_policy_and_detection(Profile, dora_rts_incident_policy_and_detection_verdict(Status, _Citations)).

dora_rts_incident_policy_and_detection_checklist(Profile, Items) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, []),
    findall(item(Duty, Status, Citation), (duty(Duty, Key, Citation), key_state(Profile, Key, State), item_status(State, Key, Status)), Items).

item_status(true, _, met).
item_status(false, _, unmet(not_performed)).
item_status(absent, Key, unknown([Key])).
item_status(unsure, Key, unknown([Key])).

dora_rts_incident_policy_and_detection_decision_resolvable(Profile) :-
    decide_dora_rts_incident_policy_and_detection(Profile, _Verdict).

profile_all(GateValue, DutyValue, [attribute(financial_entity_is_article_16_1_entity, GateValue)|Attributes]) :-
    findall(attribute(Key, DutyValue), duty(_, Key, _), Attributes).

replace_attribute(Key, NewValue, attribute(AttributeKey, OldValue), attribute(AttributeKey, Value)) :-
    if_(AttributeKey = Key, Value = NewValue, Value = OldValue).

set_key(Profile, Key, Value, NewProfile) :-
    maplist(replace_attribute(Key, Value), Profile, NewProfile).

attribute_has_key(Key, attribute(AttributeKey, _)) :-
    AttributeKey == Key.

drop_key(Profile, Key, NewProfile) :-
    exclude(attribute_has_key(Key), Profile, NewProfile).

test(required_lists_all_seventeen_duties) :-
    profile_all(false, true, Profile),
    rts_incident_policy_and_detection_duties_required(Profile, required(Duties), Citations),
    length(Duties, 17),
    Duties = [ict_related_incident_policy|_],
    last(Duties, consideration_of_criticality_of_affected_services),
    fixed_citations(Fixed),
    Citations == Fixed.
test(required_reads_no_duty_key) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], required(Duties), _),
    length(Duties, 17).
test(required_gate_true_is_simplified_framework_entity) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(required_gate_absent_is_indeterminate) :-
    rts_incident_policy_and_detection_duties_required([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(complete_when_every_duty_true) :-
    profile_all(false, true, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations), Answers),
    fixed_citations(Fixed),
    Answers == [complete - Fixed].
test(gate_true_complete_is_simplified_framework_entity) :-
    profile_all(true, false, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_named_before_duty_keys) :-
    profile_all(false, true, Full),
    drop_key(Full, financial_entity_is_article_16_1_entity, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(false_decides_before_absent_in_complete) :-
    profile_all(false, true, Full),
    drop_key(Full, ict_related_incident_policy_developed_documented_and_implemented, Dropped),
    set_key(Dropped, criticality_of_affected_services_considered, false, Profile),
    findall(Result, rts_incident_policy_and_detection_duties_complete(Profile, Result, _), Results),
    Results == [incomplete].
test(first_absent_duty_key_is_named) :-
    profile_all(false, true, Full),
    drop_key(Full, prioritisation_marker_unused, Same),
    drop_key(Same, alerts_prioritised_within_expected_resolution_time, Dropped),
    drop_key(Dropped, criticality_of_affected_services_considered, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, indeterminate([alerts_prioritised_within_expected_resolution_time]), []).
test(unsure_judgement_is_referred) :-
    profile_all(false, true, Full),
    set_key(Full, clear_roles_and_responsibilities_for_detection_and_response_set, unsure, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, needs_legal_review(open_textured(clear_roles_and_responsibilities_for_detection_and_response_set, cite(eu_reg_2024_1774_art_23_1)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 18),
    Pairs = [financial_entity_is_article_16_1_entity - false|_].
test(absent_named_before_unsure) :-
    profile_all(false, true, Full),
    set_key(Full, ict_related_incident_policy_developed_documented_and_implemented, unsure, Unsure),
    drop_key(Unsure, criticality_of_affected_services_considered, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, indeterminate([criticality_of_affected_services_considered]), []).
test(outstanding_lists_failing_duties_in_order) :-
    profile_all(false, true, Full),
    set_key(Full, incident_evidence_retained_in_a_secure_manner, false, First),
    set_key(First, ict_related_incident_policy_developed_documented_and_implemented, false, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([ict_related_incident_policy, secure_retention_of_incident_evidence]) - [cite(eu_reg_2024_1774_art_22)]].
test(outstanding_names_absent_despite_false) :-
    profile_all(false, true, Full),
    set_key(Full, ict_related_incident_policy_developed_documented_and_implemented, false, Failed),
    drop_key(Failed, criticality_of_affected_services_considered, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, indeterminate([criticality_of_affected_services_considered]), []).
test(none_outstanding_when_every_duty_true) :-
    profile_all(false, true, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, none_outstanding, Citations),
    fixed_citations(Fixed),
    Citations == Fixed.
test(all_false_outstanding_cites_each_duty_once) :-
    profile_all(false, false, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, outstanding(Duties), Citations),
    length(Duties, 17),
    length(Citations, 16).
test(unknown_key_is_an_input_problem) :-
    rts_incident_policy_and_detection_duties_complete([attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(unsure_gate_is_wrong_type) :-
    rts_incident_policy_and_detection_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, unsure)], input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(facade_verdict_matches_complete_query) :-
    profile_all(false, true, Profile),
    decide_dora_rts_incident_policy_and_detection(Profile, dora_rts_incident_policy_and_detection_verdict(complete, _)),
    dora_rts_incident_policy_and_detection_status(Profile, complete).
test(checklist_carries_one_cited_row_per_duty) :-
    profile_all(false, true, Full),
    set_key(Full, prioritisation_unused_key, false, Same),
    set_key(Same, alerts_prioritised_within_expected_resolution_time, false, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, Items),
    length(Items, 17),
    member(item(prioritisation_of_alerts, unmet(not_performed), cite(eu_reg_2024_1774_art_23_2_c)), Items).

test(required_gate_true_is_not_required, fail) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], required(_), _).
test(false_with_absent_is_not_complete, fail) :-
    profile_all(false, true, Full),
    set_key(Full, criticality_of_affected_services_considered, false, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, complete, _).
test(unsure_gate_gets_no_final_answer, fail) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, unsure)], required(_), _).
