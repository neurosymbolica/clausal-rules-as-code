% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3, decide_dora_rts_incident_policy_and_detection/2, dora_rts_incident_policy_and_detection_status/2, dora_rts_incident_policy_and_detection_checklist/2, dora_rts_incident_policy_and_detection_decision_resolvable/1, dora_rts_incident_policy_and_detection_status_values/1]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_queries, [dora_rts_incident_policy_and_detection_what_if/4]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_subject/1, dora_rts_incident_policy_and_detection_profile_for/2, dora_rts_incident_policy_and_detection_assess/2]).

fixed_citations_sorted(Sorted) :-
    sort([cite(eu_reg_2024_1774_art_22), cite(eu_reg_2024_1774_art_23_1), cite(eu_reg_2024_1774_art_23_2), cite(eu_reg_2024_1774_art_23_3), cite(eu_reg_2024_1774_art_23_4), cite(eu_reg_2024_1774_art_23_5), cite(eu_reg_2024_1774_art_23_6)], Sorted).

complete_answers(Subject, Answers) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_complete(Profile, Result, Citations), Answers).

outstanding_answers(Subject, Answers) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_outstanding(Profile, Result, Citations), Answers).

required_answers(Subject, Answers) :-
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    findall(Result - Citations, rts_incident_policy_and_detection_duties_required(Profile, Result, Citations), Answers).

status_of(Subject, Status) :-
    dora_rts_incident_policy_and_detection_assess(Subject, dora_rts_incident_policy_and_detection_verdict(Status, _Citations)).

referral_context_shape([inputs_relied_on(_Pairs)]).
referral_context_shape([inputs_relied_on(_Pairs), provenance(_Clause, _Citations)]).

all_duties_in_order([ict_related_incident_policy, documentation_of_incident_management_process, list_of_relevant_contacts, incident_management_mechanisms, retention_of_incident_evidence, analysis_of_significant_or_recurring_incidents, secure_retention_of_incident_evidence, detection_and_response_roles_and_responsibilities, collection_monitoring_and_analysis, identification_of_anomalies_and_alerting_tools, prioritisation_of_alerts, recording_and_evaluation_of_anomalous_activities, automated_alerts_on_data_source_and_log_integrity, protection_of_records_of_anomalous_activities, logging_of_detected_anomalous_activities, consideration_of_incident_detection_criteria, consideration_of_criticality_of_affected_services]).

test(every_subject_has_exactly_one_verdict) :-
    findall(Subject, dora_rts_incident_policy_and_detection_subject(Subject), Subjects),
    length(Subjects, 11),
    findall(Subject - Count, (member(Subject, Subjects), findall(Verdict, dora_rts_incident_policy_and_detection_assess(Subject, Verdict), Verdicts), length(Verdicts, Count)), Counts),
    findall(Subject, member(Subject - 1, Counts), OnceSubjects),
    OnceSubjects == Subjects.
test(all_duties_performed_is_complete) :-
    complete_answers(all_duties_performed, Answers),
    Answers = [Result - Citations],
    Result == complete,
    sort(Citations, Sorted),
    fixed_citations_sorted(Sorted).
test(one_duty_not_performed_is_incomplete) :-
    complete_answers(one_duty_not_performed, Answers),
    Answers = [Result - Citations],
    Result == incomplete,
    sort(Citations, Sorted),
    fixed_citations_sorted(Sorted).
test(facade_status_matches_complete_query) :-
    status_of(all_duties_performed, complete),
    status_of(one_duty_not_performed, incomplete),
    dora_rts_incident_policy_and_detection_profile_for(one_duty_not_performed, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, Status),
    Status == incomplete.
test(article_16_1_entity_is_simplified_framework_entity_in_every_query) :-
    complete_answers(article_16_1_entity, CompleteAnswers),
    CompleteAnswers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]],
    outstanding_answers(article_16_1_entity, OutstandingAnswers),
    OutstandingAnswers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]],
    required_answers(article_16_1_entity, RequiredAnswers),
    RequiredAnswers == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]].
test(gate_false_requires_every_duty_in_order) :-
    required_answers(all_duties_performed, Answers),
    Answers = [required(Duties) - Citations],
    all_duties_in_order(Expected),
    Duties == Expected,
    sort(Citations, Sorted),
    fixed_citations_sorted(Sorted).
test(gate_absent_names_the_gate_in_every_query) :-
    complete_answers(gate_absent, CompleteAnswers),
    CompleteAnswers == [indeterminate([financial_entity_is_article_16_1_entity]) - []],
    outstanding_answers(gate_absent, OutstandingAnswers),
    OutstandingAnswers == [indeterminate([financial_entity_is_article_16_1_entity]) - []],
    required_answers(gate_absent, RequiredAnswers),
    RequiredAnswers == [indeterminate([financial_entity_is_article_16_1_entity]) - []].
test(one_duty_unsure_is_referred_with_all_pairs) :-
    complete_answers(one_duty_unsure, Answers),
    Answers = [Result - Citations],
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == alerts_prioritised_within_expected_resolution_time,
    Citation == cite(eu_reg_2024_1774_art_23_2_c),
    length(Pairs, 18),
    Pairs = [financial_entity_is_article_16_1_entity - false|_],
    member(alerts_prioritised_within_expected_resolution_time - unsure, Pairs),
    Citations == [].
test(one_duty_unsure_is_referred_in_outstanding_too) :-
    outstanding_answers(one_duty_unsure, Answers),
    Answers = [needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(_Pairs)]) - []].
test(referral_context_is_inputs_relied_on_with_optional_provenance) :-
    complete_answers(one_duty_unsure, [needs_legal_review(_Reason, Context) - []]),
    referral_context_shape(Context),
    findall(Shape, referral_context_shape(Shape), Shapes),
    length(Shapes, 2),
    member([inputs_relied_on(_), provenance(_, _)], Shapes).
test(one_duty_absent_names_that_key) :-
    complete_answers(one_duty_absent, CompleteAnswers),
    CompleteAnswers == [indeterminate([alerts_prioritised_within_expected_resolution_time]) - []],
    outstanding_answers(one_duty_absent, OutstandingAnswers),
    OutstandingAnswers == [indeterminate([alerts_prioritised_within_expected_resolution_time]) - []].
test(false_beats_absent_in_complete) :-
    complete_answers(one_duty_not_performed_others_absent, Answers),
    Answers = [Result - _Citations],
    Result == incomplete.
test(false_does_not_end_outstanding) :-
    outstanding_answers(one_duty_not_performed_others_absent, Answers),
    Answers == [indeterminate([ict_related_incident_policy_developed_documented_and_implemented]) - []].
test(all_duties_performed_has_none_outstanding) :-
    outstanding_answers(all_duties_performed, Answers),
    Answers = [Result - Citations],
    Result == none_outstanding,
    sort(Citations, Sorted),
    fixed_citations_sorted(Sorted).
test(one_duty_not_performed_is_outstanding_with_its_own_citation) :-
    outstanding_answers(one_duty_not_performed, Answers),
    Answers == [outstanding([consideration_of_criticality_of_affected_services]) - [cite(eu_reg_2024_1774_art_23_6)]].
test(two_duties_of_article_22_cite_it_once) :-
    outstanding_answers(lead_and_secure_retention_not_performed, Answers),
    Answers = [outstanding(Duties) - Citations],
    Duties == [ict_related_incident_policy, secure_retention_of_incident_evidence],
    Citations == [cite(eu_reg_2024_1774_art_22)].
test(gate_given_unsure_is_wrong_type) :-
    dora_rts_incident_policy_and_detection_profile_for(gate_given_unsure, Profile),
    dora_rts_incident_policy_and_detection_input_problems(Profile, Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity)],
    complete_answers(gate_given_unsure, Answers),
    Answers == [input_problems([wrong_type(financial_entity_is_article_16_1_entity)]) - []].
test(gate_given_true_control_has_no_problem) :-
    dora_rts_incident_policy_and_detection_profile_for(article_16_1_entity, Profile),
    dora_rts_incident_policy_and_detection_input_problems(Profile, Problems),
    Problems == [].
test(duplicate_then_unknown_keys) :-
    outstanding_answers(duplicate_and_unknown_keys, Answers),
    Answers == [input_problems([duplicate_key(financial_entity_is_article_16_1_entity), unknown_key(entity_size)]) - []].
test(not_an_attribute_list_is_refused_in_every_query) :-
    complete_answers(not_an_attribute_list, CompleteAnswers),
    CompleteAnswers == [input_problems([wrong_type(profile)]) - []],
    required_answers(not_an_attribute_list, RequiredAnswers),
    RequiredAnswers == [input_problems([wrong_type(profile)]) - []],
    outstanding_answers(not_an_attribute_list, OutstandingAnswers),
    OutstandingAnswers == [input_problems([wrong_type(profile)]) - []].
test(checklist_has_a_cited_item_per_duty_and_the_gate) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, Items),
    length(Items, 18),
    findall(Id, member(item(Id, _, cite(_)), Items), CitedIds),
    length(CitedIds, 18),
    findall(Id, member(item(Id, met, _), Items), MetIds),
    length(MetIds, 18).
test(checklist_marks_the_not_performed_duty) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_not_performed, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, Items),
    member(item(consideration_of_criticality_of_affected_services, unmet(not_performed), cite(eu_reg_2024_1774_art_23_6)), Items).
test(checklist_marks_the_gate_for_an_article_16_1_entity) :-
    dora_rts_incident_policy_and_detection_profile_for(article_16_1_entity, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, [GateItem|_]),
    GateItem == item(articles_22_and_23_apply, unmet(simplified_framework_entity), cite(eu_reg_2022_2554_art_16_1)).
test(decision_resolvable_and_final_status_in_vocabulary) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    dora_rts_incident_policy_and_detection_decision_resolvable(Profile),
    decide_dora_rts_incident_policy_and_detection(Profile, dora_rts_incident_policy_and_detection_verdict(Status, _Citations)),
    dora_rts_incident_policy_and_detection_status_values(StatusValues),
    member(Status, StatusValues).
test(what_if_resolving_the_unsure_judgement) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_unsure, Profile),
    dora_rts_incident_policy_and_detection_what_if(Profile, alerts_prioritised_within_expected_resolution_time, true, PerformedStatus),
    PerformedStatus == complete,
    dora_rts_incident_policy_and_detection_what_if(Profile, alerts_prioritised_within_expected_resolution_time, false, NotPerformedStatus),
    NotPerformedStatus == incomplete.
test(what_if_the_entity_is_an_article_16_1_entity) :-
    dora_rts_incident_policy_and_detection_profile_for(all_duties_performed, Profile),
    findall(Status, dora_rts_incident_policy_and_detection_what_if(Profile, financial_entity_is_article_16_1_entity, true, Status), Statuses),
    Statuses == [simplified_framework_entity].
test(what_if_stating_an_absent_gate) :-
    dora_rts_incident_policy_and_detection_profile_for(gate_absent, Profile),
    findall(Status, dora_rts_incident_policy_and_detection_what_if(Profile, financial_entity_is_article_16_1_entity, false, Status), Statuses),
    Statuses == [complete].

test(all_duties_performed_is_not_incomplete, fail) :-
    status_of(all_duties_performed, incomplete).
test(one_duty_not_performed_is_not_complete, fail) :-
    status_of(one_duty_not_performed, complete).
test(gate_false_control_is_not_simplified_framework_entity, fail) :-
    status_of(all_duties_performed, simplified_framework_entity).
test(referral_context_carries_no_provenance_here, fail) :-
    complete_answers(one_duty_unsure, [needs_legal_review(_Reason, Context) - []]),
    member(provenance(_Clause, _Citations), Context).
test(one_duty_unsure_is_not_complete, fail) :-
    status_of(one_duty_unsure, complete).
test(one_duty_absent_is_not_complete, fail) :-
    status_of(one_duty_absent, complete).
test(two_failing_duties_are_not_none_outstanding, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(lead_and_secure_retention_not_performed, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, none_outstanding, _Citations).
test(not_an_attribute_list_has_no_checklist, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(not_an_attribute_list, Profile),
    dora_rts_incident_policy_and_detection_checklist(Profile, _Items).

cp_test_names([every_subject_has_exactly_one_verdict, all_duties_performed_is_complete, one_duty_not_performed_is_incomplete, facade_status_matches_complete_query, article_16_1_entity_is_simplified_framework_entity_in_every_query, gate_false_requires_every_duty_in_order, gate_absent_names_the_gate_in_every_query, one_duty_unsure_is_referred_with_all_pairs, one_duty_unsure_is_referred_in_outstanding_too, referral_context_is_inputs_relied_on_with_optional_provenance, one_duty_absent_names_that_key, false_beats_absent_in_complete, false_does_not_end_outstanding, all_duties_performed_has_none_outstanding, one_duty_not_performed_is_outstanding_with_its_own_citation, two_duties_of_article_22_cite_it_once, gate_given_unsure_is_wrong_type, gate_given_true_control_has_no_problem, duplicate_then_unknown_keys, not_an_attribute_list_is_refused_in_every_query, checklist_has_a_cited_item_per_duty_and_the_gate, checklist_marks_the_not_performed_duty, checklist_marks_the_gate_for_an_article_16_1_entity, decision_resolvable_and_final_status_in_vocabulary, what_if_resolving_the_unsure_judgement, what_if_the_entity_is_an_article_16_1_entity, what_if_stating_an_absent_gate]).
cp_test_fail_names([all_duties_performed_is_not_incomplete, one_duty_not_performed_is_not_complete, gate_false_control_is_not_simplified_framework_entity, referral_context_carries_no_provenance_here, one_duty_unsure_is_not_complete, one_duty_absent_is_not_complete, two_failing_duties_are_not_none_outstanding, not_an_attribute_list_has_no_checklist]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
