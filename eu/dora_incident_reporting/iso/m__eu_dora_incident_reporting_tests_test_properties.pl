% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_reporting_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_reporting_dora_incident_reporting, [decide_dora_incident_reporting/2, major_ict_incident_status/3, dora_reporting_steps/2, client_information_status/3, initial_notification_timeliness/5, intermediate_report_timeliness/3]).
:- use_module(m__eu_dora_incident_reporting_citations, [citation/2]).
:- use_module(m__eu_dora_incident_reporting_fixtures, [dora_incident_reporting_subject/1, dora_incident_reporting_profile_for/2]).

unclassified_subjects([major_by_malicious_access, not_major_no_critical_services, major_by_two_thresholds, malicious_access_not_met_one_other_threshold, indeterminate_names_data_losses_malicious_access, referral_on_critical_services, clients_impact_absent_named_first, weekend_extension_refused]).

all_subjects(Subjects) :-
    findall(Subject, dora_incident_reporting_subject(Subject), Subjects).

subject_classifies(Subject) :-
    dora_incident_reporting_subject(Subject),
    dora_incident_reporting_profile_for(Subject, Profile),
    decide_dora_incident_reporting(Profile, _Verdict).

one_answer_per_query(Subject) :-
    dora_incident_reporting_profile_for(Subject, Profile),
    findall(MajorStatus - MajorCitations, major_ict_incident_status(Profile, MajorStatus, MajorCitations), MajorAnswers),
    length(MajorAnswers, 1),
    findall(Steps, dora_reporting_steps(Profile, Steps), StepAnswers),
    length(StepAnswers, 1),
    findall(ClientStatus - ClientCitations, client_information_status(Profile, ClientStatus, ClientCitations), ClientAnswers),
    length(ClientAnswers, 1),
    findall(InitialResult, initial_notification_timeliness(Profile, 2, 5, 7, InitialResult), InitialAnswers),
    length(InitialAnswers, 1),
    findall(IntermediateResult, intermediate_report_timeliness(Profile, 73, IntermediateResult), IntermediateAnswers),
    length(IntermediateAnswers, 1).

citation_recorded(cite(CitationKey)) :-
    citation(CitationKey, _Record).

steps_citations([], []).
steps_citations([step_due(_ReportStep, _ReportLimit, Citation)|Steps], [Citation|Citations]) :-
    steps_citations(Steps, Citations).
steps_citations(indeterminate(_MissingKeys), []).
steps_citations(needs_legal_review(_Reason, _Context), []).
steps_citations(input_problems(_Problems), []).

answer_citations_recorded(Subject) :-
    dora_incident_reporting_profile_for(Subject, Profile),
    major_ict_incident_status(Profile, _MajorStatus, MajorCitations),
    client_information_status(Profile, _ClientStatus, ClientCitations),
    dora_reporting_steps(Profile, Steps),
    steps_citations(Steps, StepCitations),
    append(MajorCitations, ClientCitations, AnswerCitations),
    append(AnswerCitations, StepCitations, Citations),
    maplist(citation_recorded, Citations).

status_citation_shape(major, [_FirstCitation|_OtherCitations]).
status_citation_shape(not_major, [_FirstCitation|_OtherCitations]).
status_citation_shape(inform_clients, [_FirstCitation|_OtherCitations]).
status_citation_shape(no_client_information_duty, [_FirstCitation|_OtherCitations]).
status_citation_shape(indeterminate([_MissingKey]), []).
status_citation_shape(needs_legal_review(open_textured(_InputKey, cite(_CitationKey)), [inputs_relied_on(_Pairs)]), []).
status_citation_shape(input_problems([_FirstProblem|_OtherProblems]), []).

shapes_hold(Subject) :-
    dora_incident_reporting_profile_for(Subject, Profile),
    major_ict_incident_status(Profile, MajorStatus, MajorCitations),
    status_citation_shape(MajorStatus, MajorCitations),
    client_information_status(Profile, ClientStatus, ClientCitations),
    status_citation_shape(ClientStatus, ClientCitations).

status_steps_agree(major, Steps) :-
    length(Steps, 4).
status_steps_agree(not_major, []).
status_steps_agree(indeterminate(MissingKeys), indeterminate(MissingKeys)).
status_steps_agree(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
status_steps_agree(input_problems(Problems), input_problems(Problems)).

steps_agree(Subject) :-
    dora_incident_reporting_profile_for(Subject, Profile),
    major_ict_incident_status(Profile, Status, _Citations),
    dora_reporting_steps(Profile, Steps),
    status_steps_agree(Status, Steps).

recorded_false_changes_nothing(Subject) :-
    dora_incident_reporting_profile_for(Subject, Profile),
    RecordedProfile = [attribute(incident_classified_as_major, false)|Profile],
    findall(MajorStatus - MajorCitations, major_ict_incident_status(Profile, MajorStatus, MajorCitations), MajorAnswers),
    findall(RecordedStatus - RecordedCitations, major_ict_incident_status(RecordedProfile, RecordedStatus, RecordedCitations), RecordedMajorAnswers),
    RecordedMajorAnswers == MajorAnswers,
    findall(Steps, dora_reporting_steps(Profile, Steps), StepAnswers),
    findall(RecordedSteps, dora_reporting_steps(RecordedProfile, RecordedSteps), RecordedStepAnswers),
    RecordedStepAnswers == StepAnswers,
    findall(ClientStatus - ClientCitations, client_information_status(Profile, ClientStatus, ClientCitations), ClientAnswers),
    findall(RecordedClientStatus - RecordedClientCitations, client_information_status(RecordedProfile, RecordedClientStatus, RecordedClientCitations), RecordedClientAnswers),
    RecordedClientAnswers == ClientAnswers.

recorded_true_is_major(Subject) :-
    dora_incident_reporting_profile_for(Subject, Profile),
    findall(Status - Citations, major_ict_incident_status([attribute(incident_classified_as_major, true)|Profile], Status, Citations), Answers),
    Answers == [major - [cite(eu_reg_2024_1772_art_8_1), cite(eu_reg_2022_2554_art_18_1)]].

test(totality_every_subject_classifies) :-
    all_subjects(Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_one_solution) :-
    all_subjects(Subjects),
    maplist(one_answer_per_query, Subjects).
test(every_answer_citation_is_recorded) :-
    all_subjects(Subjects),
    maplist(answer_citations_recorded, Subjects).
test(non_final_statuses_carry_no_citation) :-
    all_subjects(Subjects),
    maplist(shapes_hold, Subjects).
test(steps_agree_with_the_major_status) :-
    all_subjects(Subjects),
    maplist(steps_agree, Subjects).
test(recorded_false_changes_no_answer) :-
    unclassified_subjects(Subjects),
    maplist(recorded_false_changes_nothing, Subjects).
test(recorded_true_is_always_major) :-
    unclassified_subjects(Subjects),
    maplist(recorded_true_is_major, Subjects).

cp_test_names([totality_every_subject_classifies, determinism_every_query_one_solution, every_answer_citation_is_recorded, non_final_statuses_carry_no_citation, steps_agree_with_the_major_status, recorded_false_changes_no_answer, recorded_true_is_always_major]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
