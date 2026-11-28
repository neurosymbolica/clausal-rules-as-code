% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [decide_dora_rts_incident_policy_and_detection/2, dora_rts_incident_policy_and_detection_status/2, dora_rts_incident_policy_and_detection_checklist/2, rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_profile_for/2]).

expected_fixed_citations([cite(eu_reg_2024_1774_art_22), cite(eu_reg_2024_1774_art_23_1), cite(eu_reg_2024_1774_art_23_2), cite(eu_reg_2024_1774_art_23_3), cite(eu_reg_2024_1774_art_23_4), cite(eu_reg_2024_1774_art_23_5), cite(eu_reg_2024_1774_art_23_6)]).

expected_duties([ict_related_incident_policy, documentation_of_incident_management_process, list_of_relevant_contacts, incident_management_mechanisms, retention_of_incident_evidence, analysis_of_significant_or_recurring_incidents, secure_retention_of_incident_evidence, detection_and_response_roles_and_responsibilities, collection_monitoring_and_analysis, identification_of_anomalies_and_alerting_tools, prioritisation_of_alerts, recording_and_evaluation_of_anomalous_activities, automated_alerts_on_data_source_and_log_integrity, protection_of_records_of_anomalous_activities, logging_of_detected_anomalous_activities, consideration_of_incident_detection_criteria, consideration_of_criticality_of_affected_services]).

same_set(Citations, Expected) :-
    clausal_msort(Citations, Sorted),
    clausal_msort(Expected, Sorted).

test(required_reads_out_all_seventeen_duties_in_order) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_failed_case, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_required(Profile, Result, Citations), [Result - Citations]),
    expected_duties(Duties),
    Result == required(Duties),
    expected_fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(complete_reads_out_once_with_the_fixed_citations) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations), [Result - Citations]),
    Result == complete,
    expected_fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(incomplete_reads_out_with_the_fixed_citations) :-
    dora_rts_incident_policy_and_detection_profile_for(two_duties_failed_case, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations), [Result - Citations]),
    Result == incomplete,
    expected_fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(none_outstanding_reads_out_with_the_fixed_citations) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations), [Result - Citations]),
    Result == none_outstanding,
    expected_fixed_citations(Fixed),
    same_set(Citations, Fixed).
test(outstanding_reads_out_the_failing_duties_in_duty_order) :-
    dora_rts_incident_policy_and_detection_profile_for(two_duties_failed_case, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations), [Result - Citations]),
    Result == outstanding([retention_of_incident_evidence, consideration_of_incident_detection_criteria]),
    same_set(Citations, [cite(eu_reg_2024_1774_art_22_d), cite(eu_reg_2024_1774_art_23_5)]).
test(outstanding_writes_a_shared_citation_once) :-
    dora_rts_incident_policy_and_detection_profile_for(policy_and_secure_retention_failed_case, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([ict_related_incident_policy, secure_retention_of_incident_evidence]) - [cite(eu_reg_2024_1774_art_22)]].
test(the_gate_true_reads_out_simplified_framework_entity_in_every_query) :-
    dora_rts_incident_policy_and_detection_profile_for(simplified_framework_entity_case, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_required(Profile, Result, Citations), Required),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations), Complete),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations), Outstanding),
    Required == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]],
    Complete == Required,
    Outstanding == Required.
test(an_absent_gate_is_named_before_a_failing_duty) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_failed_case, [_Gate|Profile]),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations), Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(an_absent_gate_is_named_by_required) :-
    dora_rts_incident_policy_and_detection_profile_for(gate_absent_case, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_required(Profile, Result, Citations), Answers),
    Answers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(false_decides_before_absent_in_complete_only) :-
    dora_rts_incident_policy_and_detection_profile_for(false_and_absent_case, Profile),
    findall(Result, rts_incident_policy_and_detection_duties_complete(Profile, Result, _), Complete),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations), Outstanding),
    Complete == [incomplete],
    Outstanding == [indeterminate([information_on_anomalous_activities_recorded_analysed_and_evaluated]) - []].
test(an_absent_key_is_named_before_an_unsure_one) :-
    dora_rts_incident_policy_and_detection_profile_for(absent_before_unsure_case, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations), Complete),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations), Outstanding),
    Complete == [indeterminate([alerting_tools_include_automated_alerts_on_data_source_and_log_integrity]) - []],
    Outstanding == Complete.
test(a_referral_carries_every_present_pair_in_key_order) :-
    dora_rts_incident_policy_and_detection_profile_for(unsure_referral_case, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations), [Result - Citations]),
    Citations == [],
    Result = needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(Pairs)]),
    length(Pairs, 18),
    Pairs = [financial_entity_is_article_16_1_entity - false|_],
    last(Pairs, criticality_of_affected_services_considered - true),
    member(alerts_prioritised_within_expected_resolution_time - unsure, Pairs).
test(input_problems_read_out_with_empty_citations) :-
    dora_rts_incident_policy_and_detection_profile_for(ill_formed_case, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_required(Profile, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(financial_entity_is_article_16_1_entity), duplicate_key(ict_related_incident_policy_developed_documented_and_implemented), unknown_key(microenterprise)]) - []].
test(the_facade_verdict_carries_the_fixed_citations) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    decide_dora_rts_incident_policy_and_detection(Profile, dora_rts_incident_policy_and_detection_verdict(complete, [_FirstCitation|_OtherCitations])),
    findall(Status, dora_rts_incident_policy_and_detection_status(Profile, Status), [complete]).
test(the_checklist_reads_out_one_cited_row_per_duty) :-
    dora_rts_incident_policy_and_detection_profile_for(absent_before_unsure_case, Profile),
    findall(Items, dora_rts_incident_policy_and_detection_checklist(Profile, Items), [Items]),
    length(Items, 17),
    member(item(prioritisation_of_alerts, unknown([alerts_prioritised_within_expected_resolution_time]), cite(eu_reg_2024_1774_art_23_2_c)), Items),
    member(item(automated_alerts_on_data_source_and_log_integrity, unknown([alerting_tools_include_automated_alerts_on_data_source_and_log_integrity]), cite(eu_reg_2024_1774_art_23_2)), Items),
    member(item(ict_related_incident_policy, met, cite(eu_reg_2024_1774_art_22)), Items).

cp_test_names([required_reads_out_all_seventeen_duties_in_order, complete_reads_out_once_with_the_fixed_citations, incomplete_reads_out_with_the_fixed_citations, none_outstanding_reads_out_with_the_fixed_citations, outstanding_reads_out_the_failing_duties_in_duty_order, outstanding_writes_a_shared_citation_once, the_gate_true_reads_out_simplified_framework_entity_in_every_query, an_absent_gate_is_named_before_a_failing_duty, an_absent_gate_is_named_by_required, false_decides_before_absent_in_complete_only, an_absent_key_is_named_before_an_unsure_one, a_referral_carries_every_present_pair_in_key_order, input_problems_read_out_with_empty_citations, the_facade_verdict_carries_the_fixed_citations, the_checklist_reads_out_one_cited_row_per_duty]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
