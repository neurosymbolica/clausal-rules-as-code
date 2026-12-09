% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(library(clpz)).
:- use_module(clausal_datetime, [timedelta/3, date_sub/3]).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3, uk_pecr_breach_notification_status_values/1]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_subject/1, uk_pecr_breach_notification_profile_for/2]).

subject_set(SubjectSet) :-
    findall(Subject, uk_pecr_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    uk_pecr_breach_notification_subject(Subject),
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    decide_uk_pecr_breach_notification(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    subject_set(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_decides_once) :-
    subject_set(SubjectSet),
    findall(Subject, subject_decides_once(Subject), DeterministicSubjects),
    clausal_msort(DeterministicSubjects, SubjectSet).
test(determinism_every_query_answers_once_per_subject) :-
    subject_set(SubjectSet),
    findall(Subject, subject_answers_each_query_once(Subject), DeterministicSubjects),
    clausal_msort(DeterministicSubjects, SubjectSet).
test(status_citations_fit_every_subject) :-
    subject_set(SubjectSet),
    findall(Subject, subject_citations_fit(Subject), FittingSubjects),
    clausal_msort(FittingSubjects, SubjectSet).
test(status_citations_come_from_the_vocabulary) :-
    findall(CitationKey, status_citation_key(CitationKey), CitationKeys),
    sort(CitationKeys, CitationKeySet),
    CitationKeySet == [uk_si_2003_2426_reg_5a_2, uk_si_2003_2426_reg_5a_3].
test(the_other_reading_ends_one_hour_before_the_own_end) :-
    findall(PeriodCase, period_case(PeriodCase), PeriodCases),
    length(PeriodCases, CaseCount),
    findall(PeriodCase, ends_one_hour_apart(PeriodCase), ApartCases),
    length(ApartCases, CaseCount).
test(the_own_end_has_one_answer_per_sampled_case) :-
    findall(PeriodCase, period_case(PeriodCase), PeriodCases),
    length(PeriodCases, CaseCount),
    findall(PeriodEnd, own_end_of_case(PeriodEnd), PeriodEnds),
    length(PeriodEnds, CaseCount).
test(the_position_is_monotone_in_the_hours) :-
    findall(Hours, position_matches(Hours), MatchingHours),
    length(MatchingHours, 301).

subject_decides_once(Subject) :-
    uk_pecr_breach_notification_subject(Subject),
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    findall(Verdict, decide_uk_pecr_breach_notification(Profile, Verdict), Verdicts),
    length(Verdicts, 1).

profile_query_answer(Profile, status(Result, Citations)) :-
    personal_data_breach_notification_status(Profile, Result, Citations).
profile_query_answer(Profile, verdict(Hours, Verdict, Cites)) :-
    member(Hours, [0, 72, 73, 500]),
    breach_notification_verdict(Profile, Hours, Verdict, Cites).
profile_query_answer(Profile, authority_content(Result, Citations)) :-
    authority_notification_content_check(Profile, Result, Citations).
profile_query_answer(Profile, subscriber_content(Result, Citations)) :-
    subscriber_or_user_notification_check(Profile, Result, Citations).

subject_answers_each_query_once(Subject) :-
    uk_pecr_breach_notification_subject(Subject),
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    findall(Answer, profile_query_answer(Profile, Answer), Answers),
    length(Answers, 7).

citations_fit(indeterminate(_MissingKeys), []).
citations_fit(needs_legal_review(_Reason, _Context), []).
citations_fit(input_problems(_Problems), []).
citations_fit(Result, [_FirstCitation|_OtherCitations]) :-
    uk_pecr_breach_notification_status_values(StatusValues),
    member(Result, StatusValues).

subject_citations_fit(Subject) :-
    uk_pecr_breach_notification_subject(Subject),
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    personal_data_breach_notification_status(Profile, Result, Citations),
    citations_fit(Result, Citations).

status_citation_key(CitationKey) :-
    uk_pecr_breach_notification_subject(Subject),
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    personal_data_breach_notification_status(Profile, _Result, Citations),
    member(cite(CitationKey), Citations).

sample_awareness_date(date(1, 1, 1)).
sample_awareness_date(date(2026, 9, 30)).
sample_awareness_date(date(2026, 12, 31)).
sample_awareness_date(date(2028, 2, 28)).
sample_awareness_date(date(2100, 2, 28)).
sample_awareness_date(date(9999, 12, 28)).

period_case(Aware - AwarenessHour) :-
    sample_awareness_date(Aware),
    between(0, 23, AwarenessHour).

one_hour_before(period_end(EndDay, OwnHour), period_end(EndDay, OtherHour)) :-
    OwnHour #>= 2,
    OtherHour #= OwnHour - 1.
one_hour_before(period_end(OwnDay, 1), period_end(OtherDay, 24)) :-
    timedelta(1, 0, OneDay),
    date_sub(OwnDay, OneDay, OtherDay).

ends_one_hour_apart(Aware - AwarenessHour) :-
    period_case(Aware - AwarenessHour),
    authority_notification_period_end(Aware, AwarenessHour, OwnEnd),
    notification_period_end_other_reading(Aware, AwarenessHour, drafters_reading(start_of_hour), OtherEnd),
    one_hour_before(OwnEnd, OtherEnd).

own_end_of_case(PeriodEnd) :-
    period_case(Aware - AwarenessHour),
    authority_notification_period_end(Aware, AwarenessHour, PeriodEnd).

position_case(Hours, within_72_hours) :-
    between(0, 72, Hours).
position_case(Hours, after_72_hours) :-
    between(73, 300, Hours).

position_matches(Hours) :-
    position_case(Hours, Expected),
    notification_position(Hours, Expected, _Citations).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_decides_once, determinism_every_query_answers_once_per_subject, status_citations_fit_every_subject, status_citations_come_from_the_vocabulary, the_other_reading_ends_one_hour_before_the_own_end, the_own_end_has_one_answer_per_sampled_case, the_position_is_monotone_in_the_hours]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
