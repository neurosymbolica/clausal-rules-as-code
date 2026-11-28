% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification, [pdpl_breach_notifications_due/3, pdpl_breach_notice_content/3, decide_uae_pdpl_breach_notification/2, uae_pdpl_breach_notification_status_values/1]).
:- use_module(m__ae_uae_pdpl_breach_notification_fixtures, [uae_pdpl_breach_notification_subject/1, uae_pdpl_breach_notification_profile_for/2]).

subject_set(SubjectSet) :-
    findall(Subject, uae_pdpl_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    uae_pdpl_breach_notification_subject(Subject),
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    decide_uae_pdpl_breach_notification(Profile, _Verdict).

subject_has_one_verdict(Subject) :-
    uae_pdpl_breach_notification_subject(Subject),
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    findall(Verdict, decide_uae_pdpl_breach_notification(Profile, Verdict), Verdicts),
    length(Verdicts, 1).

subject_has_one_notifications_answer(Subject) :-
    uae_pdpl_breach_notification_subject(Subject),
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, pdpl_breach_notifications_due(Profile, Result, Citations), Answers),
    length(Answers, 1).

subject_has_one_content_answer(Subject) :-
    uae_pdpl_breach_notification_subject(Subject),
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, pdpl_breach_notice_content(Profile, Result, Citations), Answers),
    length(Answers, 1).

citation_shape(notification_required, [_|_]).
citation_shape(no_notification_required, [_|_]).
citation_shape(indeterminate, []).
citation_shape(needs_legal_review, []).
citation_shape(input_problems, []).

subject_well_cited(Subject) :-
    uae_pdpl_breach_notification_subject(Subject),
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    decide_uae_pdpl_breach_notification(Profile, uae_pdpl_breach_notification_verdict(Status, Citations)),
    citation_shape(Status, Citations).

subject_status_in_table(Subject) :-
    uae_pdpl_breach_notification_subject(Subject),
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    decide_uae_pdpl_breach_notification(Profile, uae_pdpl_breach_notification_verdict(Status, _Citations)),
    uae_pdpl_breach_notification_status_values(StatusValues),
    member(Status, StatusValues).

test(totality_every_subject_classifies) :-
    subject_set(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_verdict) :-
    subject_set(SubjectSet),
    findall(Subject, subject_has_one_verdict(Subject), Subjects),
    sort(Subjects, SubjectSet).
test(determinism_notifications_query) :-
    subject_set(SubjectSet),
    findall(Subject, subject_has_one_notifications_answer(Subject), Subjects),
    sort(Subjects, SubjectSet).
test(determinism_content_query) :-
    subject_set(SubjectSet),
    findall(Subject, subject_has_one_content_answer(Subject), Subjects),
    sort(Subjects, SubjectSet).
test(every_status_is_in_the_status_table) :-
    subject_set(SubjectSet),
    findall(Subject, subject_status_in_table(Subject), Subjects),
    sort(Subjects, SubjectSet).
test(citation_discipline_on_every_subject) :-
    subject_set(SubjectSet),
    findall(Subject, subject_well_cited(Subject), Subjects),
    sort(Subjects, SubjectSet).
test(content_keys_do_not_change_the_notifications_answer) :-
    uae_pdpl_breach_notification_profile_for(controller_both_notices, BaseProfile),
    uae_pdpl_breach_notification_profile_for(notice_complete, FullProfile),
    findall(Result - Citations, pdpl_breach_notifications_due(BaseProfile, Result, Citations), BaseAnswers),
    findall(Result - Citations, pdpl_breach_notifications_due(FullProfile, Result, Citations), FullAnswers),
    BaseAnswers == FullAnswers.
test(prejudice_keys_do_not_change_a_processor_answer) :-
    uae_pdpl_breach_notification_profile_for(processor_breach, BaseProfile),
    append(BaseProfile, [attribute(breach_would_prejudice_privacy_confidentiality_and_security_of_data, false), attribute(breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, true)], WiderProfile),
    findall(Result - Citations, pdpl_breach_notifications_due(BaseProfile, Result, Citations), BaseAnswers),
    findall(Result - Citations, pdpl_breach_notifications_due(WiderProfile, Result, Citations), WiderAnswers),
    BaseAnswers == WiderAnswers.
test(unaware_settles_for_every_role) :-
    findall(Result, (member(Role, [controller, processor]), pdpl_breach_notifications_due([attribute(actor_aware_of_breach, false), attribute(breach_or_violation_of_personal_data, true), attribute(actor_role, Role)], Result, _Citations)), Results),
    Results == [none_required, none_required].

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_verdict, determinism_notifications_query, determinism_content_query, every_status_is_in_the_status_table, citation_discipline_on_every_subject, content_keys_do_not_change_the_notifications_answer, prejudice_keys_do_not_change_a_processor_answer, unaware_settles_for_every_role]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
