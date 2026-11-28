% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_queries, [dora_rts_incident_policy_and_detection_profile_keys/1, dora_rts_incident_policy_and_detection_what_if/4, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0, unsure/0, required/1, outstanding/1]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_incident_policy_and_detection_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, ict_related_incident_policy_developed_documented_and_implemented, ict_related_incident_management_process_documented, list_of_relevant_internal_and_external_contacts_established, technical_organisational_and_operational_incident_management_mechanisms_operated, incident_evidence_retained_for_a_period_no_longer_than_necessary, mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented, incident_evidence_retained_in_a_secure_manner, clear_roles_and_responsibilities_for_detection_and_response_set, factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed, anomalous_activities_identified_and_alerting_tools_implemented, alerts_prioritised_within_expected_resolution_time, information_on_anomalous_activities_recorded_analysed_and_evaluated, alerting_tools_include_automated_alerts_on_data_source_and_log_integrity, records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access, information_on_each_detected_anomalous_activity_logged, criteria_triggering_incident_detection_and_response_considered, criticality_of_affected_services_considered].
test(what_if_any_duty_false_makes_the_duties_incomplete) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    dora_rts_incident_policy_and_detection_profile_keys([_Gate|DutyKeys]),
    findall(Status, (member(DutyKey, DutyKeys), dora_rts_incident_policy_and_detection_what_if(Profile, DutyKey, false, Status)), Statuses),
    length(Statuses, 17),
    maplist(=(incomplete), Statuses).
test(what_if_the_gate_true_is_simplified_framework_entity) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, financial_entity_is_article_16_1_entity, true, Status),
    Status == simplified_framework_entity.
test(what_if_adds_the_absent_gate) :-
    dora_rts_incident_policy_and_detection_profile_for(gate_absent, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, financial_entity_is_article_16_1_entity, false, Status),
    Status == complete.
test(what_if_an_unsure_duty_is_referred) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, criticality_of_affected_services_considered, unsure, Status),
    Status = needs_legal_review(open_textured(criticality_of_affected_services_considered, cite(eu_reg_2024_1774_art_23_6)), [inputs_relied_on(_Pairs)]).
test(what_if_a_bad_value_is_reported) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, financial_entity_is_article_16_1_entity, unsure, Status),
    Status == input_problems([wrong_type(financial_entity_is_article_16_1_entity)]).
test(what_if_has_exactly_one_answer) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_not_performed, Profile),
    findall(Status, dora_rts_incident_policy_and_detection_what_if(Profile, criticality_of_affected_services_considered, true, Status), Statuses),
    Statuses == [complete].
test(what_if_does_not_repair_a_non_list) :-
    dora_rts_incident_policy_and_detection_what_if(not_a_profile, financial_entity_is_article_16_1_entity, false, Status),
    Status == input_problems([wrong_type(profile)]).
test(the_input_check_is_reexported) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(financial_entity_is_article_16_1_entity, false)], Problems),
    Problems == [].
test(the_root_vocabulary_is_declared) :-
    complete,
    incomplete,
    none_outstanding,
    simplified_framework_entity,
    unsure,
    required([ict_related_incident_policy]),
    outstanding([prioritisation_of_alerts]).

cp_test_names([profile_keys_are_the_contract_keys, what_if_any_duty_false_makes_the_duties_incomplete, what_if_the_gate_true_is_simplified_framework_entity, what_if_adds_the_absent_gate, what_if_an_unsure_duty_is_referred, what_if_a_bad_value_is_reported, what_if_has_exactly_one_answer, what_if_does_not_repair_a_non_list, the_input_check_is_reexported, the_root_vocabulary_is_declared]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
