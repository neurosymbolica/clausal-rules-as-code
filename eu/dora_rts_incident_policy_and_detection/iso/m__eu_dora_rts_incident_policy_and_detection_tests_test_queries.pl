% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_queries, [dora_rts_incident_policy_and_detection_profile_keys/1, dora_rts_incident_policy_and_detection_what_if/4, dora_rts_incident_policy_and_detection_compliance_check/3, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0, unsure/0, financial_entity_is_article_16_1_entity/0, criticality_of_affected_services_considered/0, ict_related_incident_policy/0, consideration_of_criticality_of_affected_services/0]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [dora_rts_incident_policy_and_detection_status/2, dora_rts_incident_policy_and_detection_checklist/2, rts_incident_policy_and_detection_duties_required/3]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_profile_for/2]).

obligatory_citation(Profile, Duty, Citations) :-
    dora_rts_incident_policy_and_detection_compliance_check(Profile, perform(Duty), compliance(perform(Duty), obligatory, Citations)).

cited_item(item(_, _, cite(_))).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_incident_policy_and_detection_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, ict_related_incident_policy_developed_documented_and_implemented, ict_related_incident_management_process_documented, list_of_relevant_internal_and_external_contacts_established, technical_organisational_and_operational_incident_management_mechanisms_operated, incident_evidence_retained_for_a_period_no_longer_than_necessary, mechanisms_to_analyse_significant_or_recurring_incidents_and_patterns_implemented, incident_evidence_retained_in_a_secure_manner, clear_roles_and_responsibilities_for_detection_and_response_set, factors_threats_and_provider_incident_notifications_collected_monitored_and_analysed, anomalous_activities_identified_and_alerting_tools_implemented, alerts_prioritised_within_expected_resolution_time, information_on_anomalous_activities_recorded_analysed_and_evaluated, alerting_tools_include_automated_alerts_on_data_source_and_log_integrity, records_of_anomalous_activities_protected_against_tampering_and_unauthorised_access, information_on_each_detected_anomalous_activity_logged, criteria_triggering_incident_detection_and_response_considered, criticality_of_affected_services_considered].
test(the_reexported_input_check_answers) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(colour, blue)], [unknown_key(colour)]).
test(root_atoms_are_served) :-
    complete,
    incomplete,
    none_outstanding,
    simplified_framework_entity,
    unsure,
    financial_entity_is_article_16_1_entity,
    criticality_of_affected_services_considered,
    ict_related_incident_policy,
    consideration_of_criticality_of_affected_services.
test(result_constructor_terms_build_and_destructure) :-
    Result = needs_legal_review(open_textured(criticality_of_affected_services_considered, cite(eu_reg_2024_1774_art_23_6)), [inputs_relied_on([])]),
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == criticality_of_affected_services_considered,
    Citation == cite(eu_reg_2024_1774_art_23_6),
    Pairs == [].
test(status_answers_once_per_fixture) :-
    dora_rts_incident_policy_and_detection_profile_for(two_duties_failed_case, Profile),
    findall(Status, dora_rts_incident_policy_and_detection_status(Profile, Status), [incomplete]).
test(checklist_rows_each_carry_a_cite) :-
    dora_rts_incident_policy_and_detection_profile_for(two_duties_failed_case, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, Items),
    length(Items, 17),
    maplist(cited_item, Items),
    member(item(retention_of_incident_evidence, unmet(not_performed), cite(eu_reg_2024_1774_art_22_d)), Items).
test(every_duty_is_obligatory_once_with_one_citation) :-
    rts_incident_policy_and_detection_duties_required([attribute(financial_entity_is_article_16_1_entity, false)], required(Duties), _),
    findall(Duty - Citations, (member(Duty, Duties), obligatory_citation([attribute(financial_entity_is_article_16_1_entity, false)], Duty, Citations)), Rows),
    length(Rows, 17),
    member(consideration_of_criticality_of_affected_services - [cite(eu_reg_2024_1774_art_23_6)], Rows),
    member(automated_alerts_on_data_source_and_log_integrity - [cite(eu_reg_2024_1774_art_23_2)], Rows).
test(omitting_a_duty_is_forbidden_once) :-
    findall(Verdict, dora_rts_incident_policy_and_detection_compliance_check([attribute(financial_entity_is_article_16_1_entity, false)], omit(retention_of_incident_evidence), Verdict), Verdicts),
    Verdicts == [compliance(omit(retention_of_incident_evidence), forbidden, [cite(eu_reg_2024_1774_art_22_d)])].
test(omitting_a_duty_is_permitted_for_a_simplified_framework_entity) :-
    dora_rts_incident_policy_and_detection_profile_for(simplified_framework_entity_case, Profile),
    dora_rts_incident_policy_and_detection_compliance_check(Profile, omit(retention_of_incident_evidence), compliance(omit(retention_of_incident_evidence), permitted, [cite(eu_reg_2022_2554_art_16_1)])).
test(compliance_asks_for_the_gate) :-
    dora_rts_incident_policy_and_detection_profile_for(gate_absent_case, Profile),
    dora_rts_incident_policy_and_detection_compliance_check(Profile, perform(prioritisation_of_alerts), indeterminate([financial_entity_is_article_16_1_entity])).
test(compliance_names_an_unknown_duty) :-
    dora_rts_incident_policy_and_detection_compliance_check([attribute(financial_entity_is_article_16_1_entity, false)], perform(painting_the_office), unknown_duty(perform(painting_the_office))).
test(compliance_keeps_input_problems) :-
    dora_rts_incident_policy_and_detection_profile_for(not_attribute_list_case, Profile),
    dora_rts_incident_policy_and_detection_compliance_check(Profile, perform(prioritisation_of_alerts), input_problems([wrong_type(profile)])).
test(what_if_flips_complete_to_incomplete) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, criticality_of_affected_services_considered, false, incomplete).
test(what_if_answering_an_absent_duty_settles_it) :-
    dora_rts_incident_policy_and_detection_profile_for(absent_duty_case, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, indeterminate([criticality_of_affected_services_considered])),
    dora_rts_incident_policy_and_detection_what_if(Profile, criticality_of_affected_services_considered, true, complete).
test(what_if_an_unsure_judgement_is_referred) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, criticality_of_affected_services_considered, unsure, needs_legal_review(open_textured(criticality_of_affected_services_considered, cite(eu_reg_2024_1774_art_23_6)), _)).
test(what_if_setting_the_gate_true_is_simplified) :-
    dora_rts_incident_policy_and_detection_profile_for(two_duties_failed_case, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_yields_one_answer) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    findall(Status, dora_rts_incident_policy_and_detection_what_if(Profile, criticality_of_affected_services_considered, false, Status), [incomplete]).
test(what_if_keeps_input_problems) :-
    dora_rts_incident_policy_and_detection_profile_for(ill_formed_case, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, financial_entity_is_article_16_1_entity, false, input_problems([_|_])).

test(checklist_refuses_an_ill_formed_profile, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(ill_formed_case, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, _).
test(omitting_a_duty_is_not_forbidden_for_a_simplified_framework_entity, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(simplified_framework_entity_case, Profile),
    dora_rts_incident_policy_and_detection_compliance_check(Profile, omit(retention_of_incident_evidence), compliance(_, forbidden, _)).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_answers, root_atoms_are_served, result_constructor_terms_build_and_destructure, status_answers_once_per_fixture, checklist_rows_each_carry_a_cite, every_duty_is_obligatory_once_with_one_citation, omitting_a_duty_is_forbidden_once, omitting_a_duty_is_permitted_for_a_simplified_framework_entity, compliance_asks_for_the_gate, compliance_names_an_unknown_duty, compliance_keeps_input_problems, what_if_flips_complete_to_incomplete, what_if_answering_an_absent_duty_settles_it, what_if_an_unsure_judgement_is_referred, what_if_setting_the_gate_true_is_simplified, what_if_yields_one_answer, what_if_keeps_input_problems]).
cp_test_fail_names([checklist_refuses_an_ill_formed_profile, omitting_a_duty_is_not_forbidden_for_a_simplified_framework_entity]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
