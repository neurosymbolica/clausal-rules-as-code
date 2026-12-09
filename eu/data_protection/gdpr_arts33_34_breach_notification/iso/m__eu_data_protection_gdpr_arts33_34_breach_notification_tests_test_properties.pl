% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [notification_obligation/2, reporting_obligation/2, authority_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_fixtures, [gdpr_arts33_34_breach_notification_subject/1, gdpr_arts33_34_breach_notification_profile_for/2, gdpr_arts33_34_breach_notification_assess/2]).

all_subjects(SubjectSet) :-
    findall(Subject, gdpr_arts33_34_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    gdpr_arts33_34_breach_notification_subject(Subject),
    gdpr_arts33_34_breach_notification_assess(Subject, _Result).

subject_classifies_once(Subject) :-
    gdpr_arts33_34_breach_notification_subject(Subject),
    findall(Result, gdpr_arts33_34_breach_notification_assess(Subject, Result), [_]).

verdict_cites_consistent(eligible, [cite(eu_reg_2016_679_art_33_1)]).
verdict_cites_consistent(ineligible, [cite(eu_reg_2016_679_art_33_1)]).
verdict_cites_consistent(notification_requirement_not_met(_), [cite(eu_reg_2016_679_art_33_1)]).
verdict_cites_consistent(not_a_personal_data_breach, [cite(eu_reg_2016_679_art_4_12)]).
verdict_cites_consistent(indeterminate([_|_]), []).
verdict_cites_consistent(needs_legal_review(open_textured(_, cite(_)), [_|_]), []).
verdict_cites_consistent(input_problems([_|_]), []).

subject_cites_consistent(Subject) :-
    gdpr_arts33_34_breach_notification_subject(Subject),
    gdpr_arts33_34_breach_notification_assess(Subject, breach_notification_verdict_verdict(Verdict, Cites)),
    verdict_cites_consistent(Verdict, Cites).

reporting_consistent(input_problems(Problems), input_problems(Problems)).
reporting_consistent(not_a_personal_data_breach, not_a_personal_data_breach).
reporting_consistent([notify_controller(Citation)], [notify_controller(Citation)]).
reporting_consistent([Article33Term, Documentation, _|_], [Article33Term, Documentation]).
reporting_consistent(indeterminate(Keys), indeterminate(Keys)).
reporting_consistent(needs_legal_review(open_textured(Key, Citation), _), needs_legal_review(open_textured(Key, Citation), _)).
reporting_consistent(indeterminate([Key]), [_, _]) :-
    article_34_key(Key).
reporting_consistent(needs_legal_review(open_textured(Key, _), _), [_, _]) :-
    article_34_key(Key).

article_34_key(breach_likely_to_result_in_high_risk).
article_34_key(appropriate_protection_measures_applied_to_affected_data).
article_34_key(subsequent_measures_ensure_high_risk_no_longer_likely).
article_34_key(communication_would_involve_disproportionate_effort).

subject_reporting_consistent(Subject) :-
    gdpr_arts33_34_breach_notification_subject(Subject),
    gdpr_arts33_34_breach_notification_profile_for(Subject, Profile),
    notification_obligation(Profile, NotificationAnswer),
    reporting_obligation(Profile, ReportingAnswer),
    reporting_consistent(NotificationAnswer, ReportingAnswer).

ends_one_hour_apart(Hour) :-
    authority_notification_period_end(date(2026, 3, 27), Hour, period_end(BookDay, BookHour)),
    notification_period_end_other_reading(date(2026, 3, 27), Hour, drafters_reading(start_of_hour), period_end(OtherDay, OtherHour)),
    BookDay = date(2026, 3, 30),
    OtherDay = date(2026, 3, 30),
    OtherHour #= BookHour - 1.

test(totality_every_subject_classifies) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_classifies_exactly_once) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_classifies_once(Subject), OnceSubjects),
    sort(OnceSubjects, SubjectSet).
test(citation_completeness_on_every_subject) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_cites_consistent(Subject), ConsistentSubjects),
    sort(ConsistentSubjects, SubjectSet).
test(the_consistency_law_on_every_fixture_profile) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_reporting_consistent(Subject), ConsistentSubjects),
    sort(ConsistentSubjects, SubjectSet).
test(every_hour_gives_exactly_one_book_end) :-
    findall(PeriodEnd, (between(0, 23, Hour), authority_notification_period_end(date(2026, 3, 27), Hour, PeriodEnd)), Ends),
    length(Ends, 24).
test(every_hour_gives_exactly_one_other_end) :-
    findall(PeriodEnd, (between(0, 23, Hour), notification_period_end_other_reading(date(2026, 3, 27), Hour, _Reading, PeriodEnd)), Ends),
    length(Ends, 24).
test(the_other_end_is_one_hour_earlier_for_hours_1_to_23) :-
    findall(Hour, (between(1, 23, Hour), ends_one_hour_apart(Hour)), Hours),
    length(Hours, 23).
test(the_other_end_for_hour_zero_is_the_end_of_the_day_before) :-
    authority_notification_period_end(date(2026, 3, 27), 0, BookEnd),
    BookEnd = period_end(date(2026, 3, 30), 1),
    notification_period_end_other_reading(date(2026, 3, 27), 0, drafters_reading(start_of_hour), OtherEnd),
    OtherEnd = period_end(date(2026, 3, 29), 24).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_classifies_exactly_once, citation_completeness_on_every_subject, the_consistency_law_on_every_fixture_profile, every_hour_gives_exactly_one_book_end, every_hour_gives_exactly_one_other_end, the_other_end_is_one_hour_earlier_for_hours_1_to_23, the_other_end_for_hour_zero_is_the_end_of_the_day_before]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
