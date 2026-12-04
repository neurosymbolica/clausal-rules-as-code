% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [decide_uk_pecr_breach_notification/2, uk_pecr_breach_notification_status_values/1, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_subject/1, uk_pecr_breach_notification_profile_for/2]).

subject_classifies(Subject) :-
    uk_pecr_breach_notification_subject(Subject),
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    decide_uk_pecr_breach_notification(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, uk_pecr_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_once_per_subject) :-
    findall(Query - Subject - Count, (profile_query(Query), uk_pecr_breach_notification_subject(Subject), answer_count(Query, Subject, Count)), CountRows),
    findall(Query - Subject - 1, (profile_query(Query), uk_pecr_breach_notification_subject(Subject)), ExpectedRows),
    CountRows == ExpectedRows.
test(citation_completeness_of_final_statuses) :-
    findall(Subject, final_subject(Subject), FinalSubjects),
    findall(Subject, cited_final_subject(Subject), CitedSubjects),
    FinalSubjects == CitedSubjects,
    FinalSubjects = [_|_].
test(determinism_of_the_period_queries) :-
    findall(Aware - AwarenessHour - Count, (awareness_day(Aware), between(0, 23, AwarenessHour), period_answer_count(Aware, AwarenessHour, Count)), CountRows),
    findall(Aware - AwarenessHour - 11, (awareness_day(Aware), between(0, 23, AwarenessHour)), ExpectedRows),
    CountRows == ExpectedRows.
test(other_reading_is_one_hour_before_the_own_end) :-
    findall(Aware - AwarenessHour, (awareness_day(Aware), between(1, 23, AwarenessHour), same_day_one_hour_apart(Aware, AwarenessHour)), HeldRows),
    findall(Aware - AwarenessHour, (awareness_day(Aware), between(1, 23, AwarenessHour)), ExpectedRows),
    HeldRows == ExpectedRows.
test(hour_zero_other_end_is_written_as_24) :-
    findall(Aware, (awareness_day(Aware), hour_zero_ends_at_24(Aware)), HeldDays),
    findall(Aware, awareness_day(Aware), ExpectedDays),
    HeldDays == ExpectedDays.

answer_count(status, Subject, Count) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    findall(Result, personal_data_breach_notification_status(Profile, Result, _), Results),
    length(Results, Count).
answer_count(verdict(HoursElapsed), Subject, Count) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    findall(Verdict, breach_notification_verdict(Profile, HoursElapsed, Verdict, _), Verdicts),
    length(Verdicts, Count).
answer_count(content, Subject, Count) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    findall(Result, authority_notification_content_check(Profile, Result, _), Results),
    length(Results, Count).
answer_count(subscriber, Subject, Count) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    findall(Result, subscriber_or_user_notification_check(Profile, Result, _), Results),
    length(Results, Count).
answer_count(facade, Subject, Count) :-
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    findall(Verdict, decide_uk_pecr_breach_notification(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

profile_query(status).
profile_query(verdict(0)).
profile_query(verdict(72)).
profile_query(verdict(73)).
profile_query(verdict(200)).
profile_query(content).
profile_query(subscriber).
profile_query(facade).

status_citation(cite(uk_si_2003_2426_reg_5a_2)).
status_citation(cite(uk_si_2003_2426_reg_5a_3)).

final_subject(Subject) :-
    uk_pecr_breach_notification_subject(Subject),
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    decide_uk_pecr_breach_notification(Profile, uk_pecr_breach_notification_verdict(Status, _)),
    uk_pecr_breach_notification_status_values(StatusValues),
    member(Status, StatusValues).

cited_final_subject(Subject) :-
    final_subject(Subject),
    uk_pecr_breach_notification_profile_for(Subject, Profile),
    decide_uk_pecr_breach_notification(Profile, uk_pecr_breach_notification_verdict(_, [FirstCitation|OtherCitations])),
    maplist(status_citation, [FirstCitation|OtherCitations]).

awareness_day(date(2026, 12, 1)).
awareness_day(date(2026, 12, 30)).
awareness_day(date(2027, 2, 28)).
awareness_day(date(2028, 2, 27)).
awareness_day(date(2000, 2, 28)).
awareness_day(date(1900, 2, 28)).
awareness_day(date(1, 1, 1)).
awareness_day(date(9999, 12, 28)).

period_answer_count(Aware, AwarenessHour, Count) :-
    findall(PeriodEnd, authority_notification_period_end(Aware, AwarenessHour, PeriodEnd), OwnEnds),
    findall(Reading - PeriodEnd, notification_period_end_other_reading(Aware, AwarenessHour, Reading, PeriodEnd), OtherEnds),
    length(OwnEnds, OwnCount),
    length(OtherEnds, OtherCount),
    Count #= OwnCount * 10 + OtherCount.

same_day_one_hour_apart(Aware, AwarenessHour) :-
    authority_notification_period_end(Aware, AwarenessHour, period_end(OwnDay, OwnHour)),
    notification_period_end_other_reading(Aware, AwarenessHour, drafters_reading(start_of_hour), period_end(OtherDay, OtherHour)),
    OwnDay == OtherDay,
    OwnHour #= OtherHour + 1,
    OwnHour #= AwarenessHour + 1.

hour_zero_ends_at_24(Aware) :-
    notification_period_end_other_reading(Aware, 0, drafters_reading(start_of_hour), period_end(_, 24)),
    authority_notification_period_end(Aware, 0, period_end(_, 1)).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_once_per_subject, citation_completeness_of_final_statuses, determinism_of_the_period_queries, other_reading_is_one_hour_before_the_own_end, hour_zero_other_end_is_written_as_24]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
