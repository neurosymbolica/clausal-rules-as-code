% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3, decide_dora_rts_incident_policy_and_detection/2, dora_rts_incident_policy_and_detection_status/2, dora_rts_incident_policy_and_detection_checklist/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_profile_for/2]).

fixed_citation_set([cite(eu_reg_2024_1774_art_22), cite(eu_reg_2024_1774_art_23_1), cite(eu_reg_2024_1774_art_23_2), cite(eu_reg_2024_1774_art_23_3), cite(eu_reg_2024_1774_art_23_4), cite(eu_reg_2024_1774_art_23_5), cite(eu_reg_2024_1774_art_23_6)]).

same_set(First, Second) :-
    sort(First, FirstSorted),
    sort(Second, SecondSorted),
    FirstSorted == SecondSorted.

complete_answers(Subject, Answers) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations), Answers).

outstanding_answers(Subject, Answers) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations), Answers).

required_answers(Subject, Answers) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_required(Profile, Result, Citations), Answers).

test(all_duties_performed_is_complete_once) :-
    complete_answers(all_duties_performed, [Result - Citations]),
    Result == complete,
    fixed_citation_set(Fixed),
    same_set(Citations, Fixed).
test(one_duty_not_performed_is_incomplete_once) :-
    complete_answers(one_duty_not_performed, [Result - Citations]),
    Result == incomplete,
    fixed_citation_set(Fixed),
    same_set(Citations, Fixed).
test(a_false_duty_decides_before_absent_keys) :-
    complete_answers(one_duty_not_performed_others_absent, [Result - _Citations]),
    Result == incomplete.
test(the_gate_true_is_simplified_framework_entity) :-
    complete_answers(article_16_1_entity, Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(the_gate_absent_is_named) :-
    complete_answers(gate_absent, Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(the_absent_duty_key_is_named) :-
    complete_answers(one_duty_absent, Answers),
    Answers == [indeterminate([alerts_prioritised_within_expected_resolution_time]) - []].
test(the_unsure_duty_is_referred_with_all_pairs) :-
    complete_answers(one_duty_unsure, [Result - Citations]),
    Result = needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(Pairs)]),
    length(Pairs, 18),
    Pairs = [financial_entity_is_article_16_1_entity - false, ict_related_incident_policy_developed_documented_and_implemented - true|_],
    member(alerts_prioritised_within_expected_resolution_time - unsure, Pairs),
    Citations == [].
test(input_problems_are_reported_in_order) :-
    complete_answers(duplicate_and_unknown_keys, Answers),
    Answers == [input_problems([duplicate_key(financial_entity_is_article_16_1_entity), unknown_key(entity_size)]) - []].
test(the_gate_given_unsure_is_wrong_type) :-
    complete_answers(gate_given_unsure, Answers),
    Answers == [input_problems([wrong_type(financial_entity_is_article_16_1_entity)]) - []].
test(not_an_attribute_list_is_wrong_type_profile) :-
    complete_answers(not_an_attribute_list, Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(outstanding_lists_the_one_failing_duty) :-
    outstanding_answers(one_duty_not_performed, Answers),
    Answers == [outstanding([consideration_of_criticality_of_affected_services]) - [cite(eu_reg_2024_1774_art_23_6)]].
test(outstanding_writes_a_shared_citation_once) :-
    outstanding_answers(lead_and_secure_retention_not_performed, Answers),
    Answers == [outstanding([ict_related_incident_policy, secure_retention_of_incident_evidence]) - [cite(eu_reg_2024_1774_art_22)]].
test(outstanding_names_the_first_absent_key_despite_a_false_one) :-
    outstanding_answers(one_duty_not_performed_others_absent, Answers),
    Answers == [indeterminate([ict_related_incident_policy_developed_documented_and_implemented]) - []].
test(outstanding_none_when_all_performed) :-
    outstanding_answers(all_duties_performed, [Result - Citations]),
    Result == none_outstanding,
    fixed_citation_set(Fixed),
    same_set(Citations, Fixed).
test(outstanding_refers_the_unsure_duty) :-
    outstanding_answers(one_duty_unsure, [Result - Citations]),
    Result = needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(_Pairs)]),
    Citations == [].
test(outstanding_gate_true_is_simplified_framework_entity) :-
    outstanding_answers(article_16_1_entity, Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(required_lists_all_seventeen_duties_in_order) :-
    required_answers(one_duty_not_performed, [Result - Citations]),
    Result == required([ict_related_incident_policy, documentation_of_incident_management_process, list_of_relevant_contacts, incident_management_mechanisms, retention_of_incident_evidence, analysis_of_significant_or_recurring_incidents, secure_retention_of_incident_evidence, detection_and_response_roles_and_responsibilities, collection_monitoring_and_analysis, identification_of_anomalies_and_alerting_tools, prioritisation_of_alerts, recording_and_evaluation_of_anomalous_activities, automated_alerts_on_data_source_and_log_integrity, protection_of_records_of_anomalous_activities, logging_of_detected_anomalous_activities, consideration_of_incident_detection_criteria, consideration_of_criticality_of_affected_services]),
    fixed_citation_set(Fixed),
    same_set(Citations, Fixed).
test(required_gate_true_is_simplified_framework_entity) :-
    required_answers(article_16_1_entity, Answers),
    Answers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(required_never_refers) :-
    required_answers(one_duty_unsure, [Result - _Citations]),
    Result = required(_Duties).
test(the_verdict_carries_a_citation) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    decide_dora_rts_incident_policy_and_detection(Profile, dora_rts_incident_policy_and_detection_verdict(complete, [_FirstCitation|_OtherCitations])).
test(the_status_projection_yields_one_status) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_absent, Profile),
    findall(Status, dora_rts_incident_policy_and_detection_status(Profile, Status), Statuses),
    Statuses == [indeterminate([alerts_prioritised_within_expected_resolution_time])].
test(the_checklist_marks_the_failing_duty_unmet) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_not_performed, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, Items),
    length(Items, 18),
    last(Items, LastItem),
    LastItem == item(consideration_of_criticality_of_affected_services, unmet(not_performed), cite(eu_reg_2024_1774_art_23_6)).
test(the_checklist_marks_the_unsure_duty_unknown) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_unsure, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, Items),
    member(item(prioritisation_of_alerts, Status, Citation), Items),
    Status == unknown([alerts_prioritised_within_expected_resolution_time]),
    Citation == cite(eu_reg_2024_1774_art_23_2_c).

test(a_refused_profile_has_no_checklist, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(not_an_attribute_list, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, _Items).

cp_test_names([all_duties_performed_is_complete_once, one_duty_not_performed_is_incomplete_once, a_false_duty_decides_before_absent_keys, the_gate_true_is_simplified_framework_entity, the_gate_absent_is_named, the_absent_duty_key_is_named, the_unsure_duty_is_referred_with_all_pairs, input_problems_are_reported_in_order, the_gate_given_unsure_is_wrong_type, not_an_attribute_list_is_wrong_type_profile, outstanding_lists_the_one_failing_duty, outstanding_writes_a_shared_citation_once, outstanding_names_the_first_absent_key_despite_a_false_one, outstanding_none_when_all_performed, outstanding_refers_the_unsure_duty, outstanding_gate_true_is_simplified_framework_entity, required_lists_all_seventeen_duties_in_order, required_gate_true_is_simplified_framework_entity, required_never_refers, the_verdict_carries_a_citation, the_status_projection_yields_one_status, the_checklist_marks_the_failing_duty_unmet, the_checklist_marks_the_unsure_duty_unknown]).
cp_test_fail_names([a_refused_profile_has_no_checklist]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
