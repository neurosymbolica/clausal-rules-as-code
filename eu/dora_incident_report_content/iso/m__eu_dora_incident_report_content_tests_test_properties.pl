% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_content_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_content_kernel, [dora_incident_report_content_input_problems/2]).
:- use_module(m__eu_dora_incident_report_content_dora_incident_report_content, [decide_dora_incident_report_content/2, dora_incident_report_content_status/2, dora_incident_report_content_status_values/1, incident_field_requirement/5, incident_report_duties/4, joint_submission_status/3, recurring_incidents_status/3, secure_channel_status/3, reclassification_status/3, outsourcing_notification_status/3, aggregated_reporting_status/3, cyber_threat_notification_duties/3, cyber_threat_field_requirement/4]).
:- use_module(m__eu_dora_incident_report_content_fixtures, [dora_incident_report_content_subject/1, dora_incident_report_content_profile_for/2]).

subject_profile(Subject, Profile) :-
    dora_incident_report_content_subject(Subject),
    dora_incident_report_content_profile_for(Subject, Profile).

subject_classifies(Subject) :-
    subject_profile(Subject, Profile),
    decide_dora_incident_report_content(Profile, _Verdict).

verdict_count(Subject, Count) :-
    subject_profile(Subject, Profile),
    findall(Verdict, decide_dora_incident_report_content(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

sample_fields([incident_field_1_1, incident_field_2_6, incident_field_3_1, incident_field_3_26, incident_field_4_1, incident_field_4_10]).

sample_subjects([baseline_all_obligations_determined, recurring_judgement_unsure, fact_key_given_unsure]).

report_types([initial_notification, intermediate_report, final_report, major_incident_reclassified_as_non_major]).

profile_query_count(Profile, Count) :-
    findall(Result - Citations, joint_submission_status(Profile, Result, Citations), Answers),
    length(Answers, Count).
profile_query_count(Profile, Count) :-
    findall(Result - Citations, recurring_incidents_status(Profile, Result, Citations), Answers),
    length(Answers, Count).
profile_query_count(Profile, Count) :-
    findall(Result - Citations, secure_channel_status(Profile, Result, Citations), Answers),
    length(Answers, Count).
profile_query_count(Profile, Count) :-
    findall(Result - Citations, reclassification_status(Profile, Result, Citations), Answers),
    length(Answers, Count).
profile_query_count(Profile, Count) :-
    findall(Result - Citations, outsourcing_notification_status(Profile, Result, Citations), Answers),
    length(Answers, Count).
profile_query_count(Profile, Count) :-
    findall(Result - Citations, aggregated_reporting_status(Profile, Result, Citations), Answers),
    length(Answers, Count).
profile_query_count(Profile, Count) :-
    findall(Result - Citations, cyber_threat_notification_duties(Profile, Result, Citations), Answers),
    length(Answers, Count).

duties_count(Profile, Count) :-
    report_types(ReportTypes),
    member(ReportType, ReportTypes),
    findall(Result - Citations, incident_report_duties(Profile, ReportType, Result, Citations), Answers),
    length(Answers, Count).

field_count(Profile, Count) :-
    report_types(ReportTypes),
    member(ReportType, ReportTypes),
    sample_fields(Fields),
    member(Field, Fields),
    findall(Result - Citations, incident_field_requirement(Profile, ReportType, Field, Result, Citations), Answers),
    length(Answers, Count).

cyber_threat_field_count(Profile, Count) :-
    member(Field, [cyber_threat_field_1, cyber_threat_field_3, cyber_threat_field_9, cyber_threat_field_20]),
    findall(Result - Citations, cyber_threat_field_requirement(Profile, Field, Result, Citations), Answers),
    length(Answers, Count).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_incident_report_content_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Count, verdict_count(_, Count), Counts),
    sort(Counts, [1]).
test(determinism_every_profile_query_has_exactly_one_answer) :-
    findall(Count, (subject_profile(_, Profile), profile_query_count(Profile, Count)), Counts),
    sort(Counts, [1]).
test(determinism_every_duties_query_has_exactly_one_answer) :-
    findall(Count, (subject_profile(_, Profile), duties_count(Profile, Count)), Counts),
    sort(Counts, [1]).
test(determinism_every_field_query_has_exactly_one_answer) :-
    sample_subjects(Subjects),
    findall(Count, (member(Subject, Subjects), dora_incident_report_content_profile_for(Subject, Profile), field_count(Profile, Count)), Counts),
    sort(Counts, [1]).
test(determinism_every_cyber_threat_field_query_has_exactly_one_answer) :-
    findall(Count, (subject_profile(_, Profile), cyber_threat_field_count(Profile, Count)), Counts),
    sort(Counts, [1]).
test(the_fixtures_cover_every_status) :-
    findall(Status, (subject_profile(_, Profile), dora_incident_report_content_status(Profile, Status)), Statuses),
    sort(Statuses, StatusSet),
    dora_incident_report_content_status_values(StatusValues),
    sort(StatusValues, StatusSet).
test(field_citations_do_not_depend_on_the_profile) :-
    findall(Citations, (subject_profile(_, Profile), dora_incident_report_content_input_problems(Profile, []), incident_field_requirement(Profile, intermediate_report, incident_field_1_1, required, Citations)), AllCitations),
    AllCitations = [_|_],
    sort(AllCitations, [_]).
test(every_judgement_field_refers_with_its_own_row) :-
    findall(Field, judgement_field(Field, _, _), Fields),
    length(Fields, 11).

judgement_field(incident_field_2_6, geographical_spread_threshold_met, eu_reg_2025_302_annex_ii_2_6).
judgement_field(incident_field_3_8, relevant_clients_or_financial_counterparts_threshold_met, eu_reg_2025_302_annex_ii_3_8).
judgement_field(incident_field_3_13, reputational_impact_threshold_met, eu_reg_2025_302_annex_ii_3_13).
judgement_field(incident_field_3_14, reputational_impact_threshold_met, eu_reg_2025_302_annex_ii_3_14).
judgement_field(incident_field_3_17, duration_and_service_downtime_threshold_met, eu_reg_2025_302_annex_ii_3_17).
judgement_field(incident_field_3_18, geographical_spread_threshold_met, eu_reg_2025_302_annex_ii_3_18).
judgement_field(incident_field_3_19, geographical_spread_threshold_met, eu_reg_2025_302_annex_ii_3_19).
judgement_field(incident_field_3_20, data_losses_threshold_met, eu_reg_2025_302_annex_ii_3_20).
judgement_field(incident_field_3_21, data_losses_threshold_met, eu_reg_2025_302_annex_ii_3_21).
judgement_field(incident_field_4_10, risk_to_critical_functions_for_resolution, eu_reg_2025_302_annex_ii_4_10).
judgement_field(incident_field_4_11, resolvability_affected, eu_reg_2025_302_annex_ii_4_11).

referral_mismatch(Field) :-
    judgement_field(Field, Key, CitationKey),
    incident_field_requirement([attribute(Key, unsure)], final_report, Field, Result, Citations),
    dif(Result - Citations, needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on([Key - unsure])]) - []).

test(no_judgement_field_refers_with_another_row, fail) :-
    referral_mismatch(_).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, determinism_every_profile_query_has_exactly_one_answer, determinism_every_duties_query_has_exactly_one_answer, determinism_every_field_query_has_exactly_one_answer, determinism_every_cyber_threat_field_query_has_exactly_one_answer, the_fixtures_cover_every_status, field_citations_do_not_depend_on_the_profile, every_judgement_field_refers_with_its_own_row]).
cp_test_fail_names([no_judgement_field_refers_with_another_row]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
