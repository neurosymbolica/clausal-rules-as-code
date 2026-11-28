% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_subject/1, uk_pecr_breach_notification_profile_for/2]).

subject_classifies(Subject) :-
    uk_pecr_breach_notification_subject(Subject),
    uk_pecr_breach_notification_profile_for(Subject, CaseTerm),
    decide_uk_pecr_breach_notification(CaseTerm, _Verdict).

subject_answers(Subject, answers(DueResult - DueCitations, Verdict - Cites, AuthorityResult - AuthorityCitations, SubscriberResult - SubscriberCitations)) :-
    uk_pecr_breach_notification_profile_for(Subject, case(Profile, HoursElapsed)),
    personal_data_breach_notification_status(Profile, DueResult, DueCitations),
    breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites),
    authority_notification_content_check(Profile, AuthorityResult, AuthorityCitations),
    subscriber_or_user_notification_check(Profile, SubscriberResult, SubscriberCitations).

single_answer_subject(Subject) :-
    uk_pecr_breach_notification_subject(Subject),
    findall(Answers, subject_answers(Subject, Answers), [_]).

answer_kind(eligible, final).
answer_kind(ineligible, final).
answer_kind(notification_requirement_not_met(_), final).
answer_kind(authority_and_individual_notification_due, final).
answer_kind(authority_notification_due, final).
answer_kind(not_applicable, final).
answer_kind(all_requirements_met, final).
answer_kind(requirements_not_met([_|_]), final).
answer_kind(indeterminate([_]), pending).
answer_kind(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)|_]), pending).
answer_kind(input_problems([_|_]), pending).

citations_shape(final, [_|_]).
citations_shape(pending, []).

consistent_answer(Result - Citations) :-
    answer_kind(Result, AnswerKind),
    citations_shape(AnswerKind, Citations).

consistent_subject(Subject) :-
    uk_pecr_breach_notification_subject(Subject),
    subject_answers(Subject, answers(Due, Verdict, Authority, Subscriber)),
    consistent_answer(Due),
    consistent_answer(Verdict),
    consistent_answer(Authority),
    consistent_answer(Subscriber).

facade_agrees(Subject) :-
    uk_pecr_breach_notification_subject(Subject),
    uk_pecr_breach_notification_profile_for(Subject, case(Profile, HoursElapsed)),
    decide_uk_pecr_breach_notification(case(Profile, HoursElapsed), uk_pecr_breach_notification_verdict(FacadeVerdict, FacadeCites)),
    breach_notification_verdict(Profile, HoursElapsed, QueryVerdict, QueryCites),
    FacadeVerdict == QueryVerdict,
    FacadeCites == QueryCites.

all_subjects(SubjectSet) :-
    findall(Subject, uk_pecr_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

test(totality_every_subject_classifies) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_answers_once) :-
    all_subjects(SubjectSet),
    findall(Subject, single_answer_subject(Subject), SingleSubjects),
    sort(SingleSubjects, SubjectSet).
test(citation_shape_holds_for_every_subject) :-
    all_subjects(SubjectSet),
    findall(Subject, consistent_subject(Subject), ConsistentSubjects),
    sort(ConsistentSubjects, SubjectSet).
test(the_facade_agrees_with_the_verdict_query) :-
    all_subjects(SubjectSet),
    findall(Subject, facade_agrees(Subject), AgreeingSubjects),
    sort(AgreeingSubjects, SubjectSet).
test(every_hour_up_to_72_is_in_time) :-
    findall(Verdict, verdict_in_hours(0, 72, Verdict), Verdicts),
    length(Verdicts, 73),
    sort(Verdicts, DistinctVerdicts),
    DistinctVerdicts == [eligible].
test(every_hour_from_73_needs_reasons) :-
    findall(Verdict, verdict_in_hours(73, 150, Verdict), Verdicts),
    length(Verdicts, 78),
    sort(Verdicts, DistinctVerdicts),
    DistinctVerdicts == [notification_requirement_not_met(reasons_for_delay)].
test(the_content_check_ignores_the_hours) :-
    findall(Result, (uk_pecr_breach_notification_profile_for(Subject, case(Profile, _)), member(Subject, [in_time_at_72_hours, late_at_73_hours_without_reasons]), authority_notification_content_check(Profile, Result, _)), Results),
    Results == [all_requirements_met, all_requirements_met].

in_time_profile([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false)]).

verdict_in_hours(Lowest, Highest, Verdict) :-
    in_time_profile(Profile),
    between(Lowest, Highest, HoursElapsed),
    breach_notification_verdict(Profile, HoursElapsed, Verdict, _).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_answers_once, citation_shape_holds_for_every_subject, the_facade_agrees_with_the_verdict_query, every_hour_up_to_72_is_in_time, every_hour_from_73_needs_reasons, the_content_check_ignores_the_hours]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
