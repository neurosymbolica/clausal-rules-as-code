% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_period_end/4, final_report_deadline_met/7, notification_period_end_other_reading/10, notification_period_end_other_reading/7, initial_notification_delay_notice_period_end/9, initial_notification_delay_notice_deadline_met/12, intermediate_report_delay_notice_period_end/6, intermediate_report_delay_notice_deadline_met/9, final_report_delay_notice_period_end/4, final_report_delay_notice_deadline_met/7, delay_notice_duty_content/3]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_subject/1, dora_incident_report_deadlines_profile_for/2]).

subject_classifies(Subject) :-
    dora_incident_report_deadlines_subject(Subject),
    dora_incident_report_deadlines_profile_for(Subject, Profile),
    decide_dora_incident_report_deadlines(Profile, _Verdict).

subject_verdict_count(Subject, Count) :-
    dora_incident_report_deadlines_profile_for(Subject, Profile),
    findall(Verdict, decide_dora_incident_report_deadlines(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

every_query_answers_once(Profile) :-
    findall(Result, initial_notification_period_end(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, Result, _FirstCitations), FirstAnswers),
    FirstAnswers = [_],
    findall(Result, initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, date(2025, 12, 1), 16, 50, Result, _SecondCitations), SecondAnswers),
    SecondAnswers = [_],
    findall(Result, intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, Result, _ThirdCitations), ThirdAnswers),
    ThirdAnswers = [_],
    findall(Result, intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 8), 12, 30, Result, _FourthCitations), FourthAnswers),
    FourthAnswers = [_],
    findall(Result, final_report_period_end(Profile, date(2025, 10, 1), Result, _FifthCitations), FifthAnswers),
    FifthAnswers = [_],
    findall(Result, final_report_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 30, Result, _SixthCitations), SixthAnswers),
    SixthAnswers = [_],
    findall(Reading - Result, notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, Reading, Result, _SeventhCitations), SeventhAnswers),
    SeventhAnswers = [_],
    findall(Reading - Result, notification_period_end_other_reading(Profile, date(2025, 12, 3), 9, 15, Reading, Result, _EighthCitations), EighthAnswers),
    EighthAnswers = [_],
    findall(Result, initial_notification_delay_notice_period_end(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, Result, _NinthCitations), NinthAnswers),
    NinthAnswers = [_],
    findall(Result, initial_notification_delay_notice_deadline_met(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, date(2025, 12, 1), 16, 50, Result, _TenthCitations), TenthAnswers),
    TenthAnswers = [_],
    findall(Result, intermediate_report_delay_notice_period_end(Profile, date(2025, 12, 3), 9, 15, Result, _EleventhCitations), EleventhAnswers),
    EleventhAnswers = [_],
    findall(Result, intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 8), 12, 30, Result, _TwelfthCitations), TwelfthAnswers),
    TwelfthAnswers = [_],
    findall(Result, final_report_delay_notice_period_end(Profile, date(2025, 10, 1), Result, _ThirteenthCitations), ThirteenthAnswers),
    ThirteenthAnswers = [_],
    findall(Result, final_report_delay_notice_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 30, Result, _FourteenthCitations), FourteenthAnswers),
    FourteenthAnswers = [_],
    findall(Result, delay_notice_duty_content(Profile, Result, _FifteenthCitations), FifteenthAnswers),
    FifteenthAnswers = [_].

notice_end_agrees(Profile) :-
    initial_notification_period_end(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, InitialResult, _InitialCitations),
    initial_notification_delay_notice_period_end(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, InitialNoticeResult, _InitialNoticeCitations),
    InitialResult == InitialNoticeResult,
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, IntermediateResult, _IntermediateCitations),
    intermediate_report_delay_notice_period_end(Profile, date(2025, 12, 3), 9, 15, IntermediateNoticeResult, _IntermediateNoticeCitations),
    IntermediateResult == IntermediateNoticeResult,
    final_report_period_end(Profile, date(2025, 10, 1), FinalResult, _FinalCitations),
    final_report_delay_notice_period_end(Profile, date(2025, 10, 1), FinalNoticeResult, _FinalNoticeCitations),
    FinalResult == FinalNoticeResult.

result_citation_shape(ends(_PeriodEnd), [_FirstCitation|_OtherCitations]).
result_citation_shape(indeterminate([_MissingKey]), []).
result_citation_shape(input_problems([_FirstProblem|_OtherProblems]), []).

citations_have_their_shape(Profile) :-
    intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, IntermediateResult, IntermediateCitations),
    result_citation_shape(IntermediateResult, IntermediateCitations),
    final_report_period_end(Profile, date(2025, 10, 1), FinalResult, FinalCitations),
    result_citation_shape(FinalResult, FinalCitations).

rounded_down(period_end(EndDate, EndHour, _EndMinute), period_end(EndDate, EndHour, 0)) :-
    EndHour >= 1.

other_reading_rounds_down(Profile, moment(MomentDate, MomentHour, MomentMinute)) :-
    intermediate_report_period_end(Profile, MomentDate, MomentHour, MomentMinute, ends(OwnEnd), _OwnCitations),
    notification_period_end_other_reading(Profile, MomentDate, MomentHour, MomentMinute, drafters_reading(start_of_hour), ends(OtherEnd), _OtherCitations),
    rounded_down(OwnEnd, OtherEnd).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject - Count, (dora_incident_report_deadlines_subject(Subject), subject_verdict_count(Subject, Count)), Counts),
    findall(Subject - 1, dora_incident_report_deadlines_subject(Subject), Expected),
    Counts == Expected.
test(determinism_every_query_answers_each_subject_once) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    findall(Subject, (dora_incident_report_deadlines_subject(Subject), dora_incident_report_deadlines_profile_for(Subject, Profile), every_query_answers_once(Profile)), AnsweredSubjects),
    AnsweredSubjects == Subjects.
test(the_notice_end_is_the_report_end_for_every_subject) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    findall(Subject, (dora_incident_report_deadlines_subject(Subject), dora_incident_report_deadlines_profile_for(Subject, Profile), notice_end_agrees(Profile)), AgreeingSubjects),
    AgreeingSubjects == Subjects.
test(status_compounds_carry_no_citation_for_every_subject) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    findall(Subject, (dora_incident_report_deadlines_subject(Subject), dora_incident_report_deadlines_profile_for(Subject, Profile), citations_have_their_shape(Profile)), ShapedSubjects),
    ShapedSubjects == Subjects.
test(the_other_reading_is_the_own_end_rounded_down) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    Moments = [moment(date(2025, 12, 1), 10, 30), moment(date(2025, 12, 2), 23, 59), moment(date(2025, 12, 31), 13, 1)],
    findall(Moment, (member(Moment, Moments), other_reading_rounds_down(Profile, Moment)), RoundedMoments),
    RoundedMoments == Moments.
test(an_own_end_just_after_midnight_rounds_down_to_the_day_before) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 0, 30, ends(period_end(date(2025, 12, 6), 0, 30)), _OwnCitations),
    notification_period_end_other_reading(Profile, date(2025, 12, 3), 0, 30, drafters_reading(start_of_hour), ends(period_end(date(2025, 12, 5), 24, 0)), _OtherCitations).
test(the_other_initial_reading_is_the_own_end_rounded_down) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, ends(OwnEnd), _OwnCitations),
    notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, drafters_reading(start_of_hour), ends(OtherEnd), _OtherCitations),
    rounded_down(OwnEnd, OtherEnd).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, determinism_every_query_answers_each_subject_once, the_notice_end_is_the_report_end_for_every_subject, status_compounds_carry_no_citation_for_every_subject, the_other_reading_is_the_own_end_rounded_down, an_own_end_just_after_midnight_rounds_down_to_the_day_before, the_other_initial_reading_is_the_own_end_rounded_down]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
