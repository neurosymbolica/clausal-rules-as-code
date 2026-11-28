% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3, decide_dora_rts_incident_policy_and_detection/2, dora_rts_incident_policy_and_detection_status/2, dora_rts_incident_policy_and_detection_checklist/2, dora_rts_incident_policy_and_detection_decision_resolvable/1, dora_rts_incident_policy_and_detection_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2, dora_rts_incident_policy_and_detection_inputs_relied_on/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_citations, [implements/1]).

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

fixed_citations([cite(eu_reg_2024_1774_art_22), cite(eu_reg_2024_1774_art_23_1), cite(eu_reg_2024_1774_art_23_2), cite(eu_reg_2024_1774_art_23_3), cite(eu_reg_2024_1774_art_23_4), cite(eu_reg_2024_1774_art_23_5), cite(eu_reg_2024_1774_art_23_6)]).

gate_citations([cite(eu_reg_2022_2554_art_16_1)]).

dora_rts_incident_policy_and_detection_status_values([complete, incomplete, simplified_framework_entity]).

key_state(Profile, ProfileKey, absent) :-
    profile_lacks(Profile, ProfileKey).
key_state(Profile, ProfileKey, given(Value)) :-
    profile_get(Profile, ProfileKey, Value).

duty_states(Profile, States) :-
    findall(state(DutyAtom, ProfileKey, CitationTerm, KeyState), (duty(DutyAtom, ProfileKey, CitationTerm), key_state(Profile, ProfileKey, KeyState)), States).

failing_duties(States, FailingDuties) :-
    implements(eu_reg_2024_1774_art_22),
    findall(DutyAtom, member(state(DutyAtom, _, _, given(false)), States), FailingDuties).

failing_citations(States, Citations) :-
    implements(eu_reg_2024_1774_art_22),
    findall(CitationTerm, member(state(_, _, CitationTerm, given(false)), States), CollectedCitations),
    sort(CollectedCitations, Citations).

absent_duty_keys(States, AbsentKeys) :-
    findall(ProfileKey, member(state(_, ProfileKey, _, absent), States), AbsentKeys).

unsure_duty_keys(States, UnsureKeys) :-
    findall(ProfileKey - CitationTerm, member(state(_, ProfileKey, CitationTerm, given(unsure)), States), UnsureKeys).

all_duties(Duties) :-
    implements(eu_reg_2024_1774_art_22),
    findall(DutyAtom, duty(DutyAtom, _, _), Duties).

referral(Profile, UnsureKey, CitationTerm, needs_legal_review(open_textured(UnsureKey, CitationTerm), [inputs_relied_on(Pairs)])) :-
    dora_rts_incident_policy_and_detection_inputs_relied_on(Profile, Pairs).

rts_incident_policy_and_detection_duties_required(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, [Problem|Problems]).
rts_incident_policy_and_detection_duties_required(Profile, Result, Citations) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, []),
    key_state(Profile, financial_entity_is_article_16_1_entity, GateState),
    required_after_gate(GateState, Result, Citations).

required_after_gate(given(true), simplified_framework_entity, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    gate_citations(Citations).
required_after_gate(absent, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
required_after_gate(given(false), required(Duties), Citations) :-
    implements(eu_reg_2024_1774_art_22),
    all_duties(Duties),
    fixed_citations(Citations).

rts_incident_policy_and_detection_duties_complete(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, [Problem|Problems]).
rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, []),
    key_state(Profile, financial_entity_is_article_16_1_entity, GateState),
    complete_after_gate(GateState, Profile, Result, Citations).

complete_after_gate(given(true), _, simplified_framework_entity, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    gate_citations(Citations).
complete_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
complete_after_gate(given(false), Profile, Result, Citations) :-
    implements(eu_reg_2024_1774_art_22),
    duty_states(Profile, States),
    failing_duties(States, FailingDuties),
    absent_duty_keys(States, AbsentKeys),
    unsure_duty_keys(States, UnsureKeys),
    complete_answer(FailingDuties, AbsentKeys, UnsureKeys, Profile, Result, Citations).

complete_answer([_|_], _, _, _, incomplete, Citations) :-
    implements(eu_reg_2024_1774_art_22),
    fixed_citations(Citations).
complete_answer([], [AbsentKey|_], _, _, indeterminate([AbsentKey]), []) :-
    implements(eu_reg_2024_1774_art_22).
complete_answer([], [], [UnsureKey - CitationTerm|_], Profile, Referral, []) :-
    referral(Profile, UnsureKey, CitationTerm, Referral).
complete_answer([], [], [], _, complete, Citations) :-
    implements(eu_reg_2024_1774_art_22),
    fixed_citations(Citations).

rts_incident_policy_and_detection_duties_outstanding(Profile, input_problems([Problem|Problems]), []) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, [Problem|Problems]).
rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, []),
    key_state(Profile, financial_entity_is_article_16_1_entity, GateState),
    outstanding_after_gate(GateState, Profile, Result, Citations).

outstanding_after_gate(given(true), _, simplified_framework_entity, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    gate_citations(Citations).
outstanding_after_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []) :-
    implements(eu_reg_2022_2554_art_16_1).
outstanding_after_gate(given(false), Profile, Result, Citations) :-
    implements(eu_reg_2024_1774_art_22),
    duty_states(Profile, States),
    failing_duties(States, FailingDuties),
    absent_duty_keys(States, AbsentKeys),
    unsure_duty_keys(States, UnsureKeys),
    outstanding_answer(AbsentKeys, UnsureKeys, FailingDuties, Profile, States, Result, Citations).

outstanding_answer([AbsentKey|_], _, _, _, _, indeterminate([AbsentKey]), []) :-
    implements(eu_reg_2024_1774_art_22).
outstanding_answer([], [UnsureKey - CitationTerm|_], _, Profile, _, Referral, []) :-
    referral(Profile, UnsureKey, CitationTerm, Referral).
outstanding_answer([], [], [], _, _, none_outstanding, Citations) :-
    implements(eu_reg_2024_1774_art_22),
    fixed_citations(Citations).
outstanding_answer([], [], [FirstFailing|LaterFailing], _, States, outstanding([FirstFailing|LaterFailing]), Citations) :-
    implements(eu_reg_2024_1774_art_22),
    failing_citations(States, Citations).

decide_dora_rts_incident_policy_and_detection(Profile, dora_rts_incident_policy_and_detection_verdict(Status, Citations)) :-
    rts_incident_policy_and_detection_duties_complete(Profile, Status, Citations).

dora_rts_incident_policy_and_detection_status(Profile, Status) :-
    decide_dora_rts_incident_policy_and_detection(Profile, dora_rts_incident_policy_and_detection_verdict(Status, _Citations)).

dora_rts_incident_policy_and_detection_checklist(Profile, [GateItem|DutyItems]) :-
    dora_rts_incident_policy_and_detection_input_problems(Profile, []),
    key_state(Profile, financial_entity_is_article_16_1_entity, GateState),
    gate_item(GateState, GateItem),
    duty_states(Profile, States),
    maplist(duty_item, States, DutyItems).

gate_item(given(false), item(articles_22_and_23_apply, met, cite(eu_reg_2022_2554_art_16_1))) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_item(given(true), item(articles_22_and_23_apply, unmet(simplified_framework_entity), cite(eu_reg_2022_2554_art_16_1))) :-
    implements(eu_reg_2022_2554_art_16_1).
gate_item(absent, item(articles_22_and_23_apply, unknown([financial_entity_is_article_16_1_entity]), cite(eu_reg_2022_2554_art_16_1))) :-
    implements(eu_reg_2022_2554_art_16_1).

duty_item(state(DutyAtom, _, CitationTerm, given(true)), item(DutyAtom, met, CitationTerm)).
duty_item(state(DutyAtom, _, CitationTerm, given(false)), item(DutyAtom, unmet(not_performed), CitationTerm)).
duty_item(state(DutyAtom, ProfileKey, CitationTerm, given(unsure)), item(DutyAtom, unknown([ProfileKey]), CitationTerm)).
duty_item(state(DutyAtom, ProfileKey, CitationTerm, absent), item(DutyAtom, unknown([ProfileKey]), CitationTerm)).

dora_rts_incident_policy_and_detection_decision_resolvable(Profile) :-
    decide_dora_rts_incident_policy_and_detection(Profile, _Verdict).

duty_attributes(Value, Attributes) :-
    findall(attribute(ProfileKey, Value), duty(_, ProfileKey, _), Attributes).

profile_with_duties(Value, [attribute(financial_entity_is_article_16_1_entity, false)|Attributes]) :-
    duty_attributes(Value, Attributes).

attribute_value_replaced([], _, _, []).
attribute_value_replaced([attribute(Key, _)|Attributes], Key, Value, [attribute(Key, Value)|Replaced]) :-
    attribute_value_replaced(Attributes, Key, Value, Replaced).
attribute_value_replaced([attribute(OtherKey, OtherValue)|Attributes], Key, Value, [attribute(OtherKey, OtherValue)|Replaced]) :-
    dif(OtherKey, Key),
    attribute_value_replaced(Attributes, Key, Value, Replaced).

test(seventeen_duties_are_tabled) :-
    findall(DutyAtom, duty(DutyAtom, _, _), Duties),
    length(Duties, 17).
test(required_lists_every_duty_in_order) :-
    findall(Result - Citations, rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], Result, Citations), Answers),
    Answers = [required(Duties) - Citations],
    length(Duties, 17),
    Duties = [ict_related_incident_policy, documentation_of_incident_management_process|_],
    last(Duties, consideration_of_criticality_of_affected_services),
    fixed_citations(Citations).
test(required_gate_true_is_simplified_framework_entity) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], Result, Citations),
    Result == simplified_framework_entity,
    Citations == [cite(eu_reg_2022_2554_art_16_1)].
test(required_gate_absent_names_the_gate) :-
    rts_incident_policy_and_detection_duties_required([], Result, Citations),
    Result == indeterminate([financial_entity_is_article_16_1_entity]),
    Citations == [].
test(required_checks_present_duty_keys) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(criticality_of_affected_services_considered, maybe)], Result, Citations),
    Result == input_problems([wrong_type(criticality_of_affected_services_considered)]),
    Citations == [].
test(all_true_is_complete_once) :-
    profile_with_duties(true, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations), Answers),
    fixed_citations(Fixed),
    Answers == [complete - Fixed].
test(one_false_with_others_absent_is_incomplete) :-
    rts_incident_policy_and_detection_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(criticality_of_affected_services_considered, false)], Result, _Citations),
    Result == incomplete.
test(complete_names_the_first_absent_duty_key) :-
    rts_incident_policy_and_detection_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(ict_related_incident_policy_developed_documented_and_implemented, unsure)], Result, Citations),
    Result == indeterminate([ict_related_incident_management_process_documented]),
    Citations == [].
test(complete_refers_the_first_unsure_key) :-
    duty_attributes(true, TrueAttributes),
    attribute_value_replaced(TrueAttributes, alerts_prioritised_within_expected_resolution_time, unsure, Attributes),
    Profile = [attribute(financial_entity_is_article_16_1_entity, false)|Attributes],
    rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations),
    Result = needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(Pairs)]),
    length(Pairs, 18),
    Pairs = [financial_entity_is_article_16_1_entity - false|_],
    Citations == [].
test(complete_gate_true_is_simplified_framework_entity) :-
    rts_incident_policy_and_detection_duties_complete([attribute(financial_entity_is_article_16_1_entity, true), attribute(criticality_of_affected_services_considered, false)], Result, _Citations),
    Result == simplified_framework_entity.
test(outstanding_lists_failing_duties_with_their_citations) :-
    duty_attributes(true, TrueAttributes),
    attribute_value_replaced(TrueAttributes, ict_related_incident_policy_developed_documented_and_implemented, false, FirstAttributes),
    attribute_value_replaced(FirstAttributes, incident_evidence_retained_in_a_secure_manner, false, SecondAttributes),
    attribute_value_replaced(SecondAttributes, criticality_of_affected_services_considered, false, Attributes),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, false)|Attributes], Result, Citations), Answers),
    Answers = [outstanding(Duties) - Citations],
    Duties == [ict_related_incident_policy, secure_retention_of_incident_evidence, consideration_of_criticality_of_affected_services],
    sort(Citations, SortedCitations),
    SortedCitations == [cite(eu_reg_2024_1774_art_22), cite(eu_reg_2024_1774_art_23_6)].
test(outstanding_all_true_is_none_outstanding) :-
    profile_with_duties(true, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, Result, _Citations),
    Result == none_outstanding.
test(outstanding_false_does_not_end_the_query) :-
    rts_incident_policy_and_detection_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, false), attribute(ict_related_incident_policy_developed_documented_and_implemented, false)], Result, _Citations),
    Result == indeterminate([ict_related_incident_management_process_documented]).
test(outstanding_gate_absent_names_the_gate) :-
    profile_with_duties(false, [_|Attributes]),
    rts_incident_policy_and_detection_duties_outstanding(Attributes, Result, _Citations),
    Result == indeterminate([financial_entity_is_article_16_1_entity]).
test(input_problems_come_first) :-
    rts_incident_policy_and_detection_duties_outstanding(not_a_profile, Result, Citations),
    Result == input_problems([wrong_type(profile)]),
    Citations == [].
test(checklist_has_a_cited_row_per_duty_and_the_gate) :-
    profile_with_duties(true, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, Items),
    length(Items, 18),
    Items = [item(articles_22_and_23_apply, met, cite(eu_reg_2022_2554_art_16_1))|_].
test(facade_verdict_follows_the_complete_query) :-
    profile_with_duties(false, Profile),
    decide_dora_rts_incident_policy_and_detection(Profile, dora_rts_incident_policy_and_detection_verdict(incomplete, _Citations)),
    dora_rts_incident_policy_and_detection_status(Profile, incomplete).

test(one_false_is_not_complete, fail) :-
    rts_incident_policy_and_detection_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(criticality_of_affected_services_considered, false)], complete, _Citations).
