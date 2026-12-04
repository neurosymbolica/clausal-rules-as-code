% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [decide_adgm_dpr_breach_notification/2, adgm_breach_notifications_due/3, adgm_breach_commissioner_timing/3, adgm_breach_notice_content/3, adgm_breach_commissioner_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__ae_adgm_dpr_breach_notification_fixtures, [adgm_dpr_breach_notification_subject/1, adgm_dpr_breach_notification_profile_for/2]).

subject_classifies(Subject) :-
    adgm_dpr_breach_notification_subject(Subject),
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    decide_adgm_dpr_breach_notification(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, adgm_dpr_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_yields_one_answer_per_subject) :-
    findall(Subject, adgm_dpr_breach_notification_subject(Subject), Subjects),
    findall(Subject, deterministic_subject(Subject), DeterministicSubjects),
    DeterministicSubjects == Subjects.
test(a_status_answer_never_carries_citations) :-
    findall(Subject, subject_status_answer(Subject, _), StatusSubjects),
    findall(Subject, subject_status_answer(Subject, []), EmptySubjects),
    StatusSubjects = [_|_],
    EmptySubjects == StatusSubjects.
test(every_duty_list_is_one_of_the_five) :-
    findall(Subject, subject_with_duties(Subject), DutySubjects),
    findall(Subject, subject_with_allowed_duties(Subject), AllowedSubjects),
    DutySubjects = [_|_],
    AllowedSubjects == DutySubjects.
test(the_two_ends_are_always_one_hour_apart) :-
    findall(Aware - AwarenessHour, sample_argument(Aware, AwarenessHour), Arguments),
    findall(Aware - AwarenessHour, argument_apart(Aware, AwarenessHour), ApartArguments),
    ApartArguments == Arguments.
test(determinism_of_the_period_end_queries) :-
    findall(Aware - AwarenessHour, sample_argument(Aware, AwarenessHour), Arguments),
    findall(Aware - AwarenessHour, period_deterministic(Aware, AwarenessHour), DeterministicArguments),
    DeterministicArguments == Arguments.
test(an_unbound_date_gives_one_refusal) :-
    findall(PeriodEnd, adgm_breach_commissioner_period_end(_, 3, PeriodEnd), PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_date)])].

deterministic_subject(Subject) :-
    adgm_dpr_breach_notification_subject(Subject),
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    findall(Verdict, decide_adgm_dpr_breach_notification(Profile, Verdict), [_]),
    findall(DutyAnswer, adgm_breach_notifications_due(Profile, DutyAnswer, _), [_]),
    findall(TimingAnswer, adgm_breach_commissioner_timing(Profile, TimingAnswer, _), [_]),
    findall(ContentAnswer, adgm_breach_notice_content(Profile, ContentAnswer, _), [_]).

status_result(indeterminate(_)).
status_result(needs_legal_review(_, _)).
status_result(input_problems(_)).

subject_status_answer(Subject, Citations) :-
    adgm_dpr_breach_notification_subject(Subject),
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    adgm_breach_notifications_due(Profile, Result, Citations),
    status_result(Result).

allowed_duty_list([processor_notifies_controller]).
allowed_duty_list([controller_documents_breach]).
allowed_duty_list([controller_notifies_commissioner, controller_documents_breach]).
allowed_duty_list([controller_notifies_commissioner, controller_documents_breach, controller_communicates_to_data_subject]).
allowed_duty_list([controller_notifies_commissioner, controller_documents_breach, public_communication_instead]).

subject_with_duties(Subject) :-
    adgm_dpr_breach_notification_subject(Subject),
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    adgm_breach_notifications_due(Profile, duties_due(_), _).

subject_with_allowed_duties(Subject) :-
    adgm_dpr_breach_notification_subject(Subject),
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    adgm_breach_notifications_due(Profile, duties_due(Duties), _),
    allowed_duty_list(Duties).

sample_argument(date(2026, 12, 1), 0).
sample_argument(date(2026, 12, 1), 1).
sample_argument(date(2026, 12, 1), 12).
sample_argument(date(2026, 12, 1), 23).
sample_argument(date(2026, 12, 30), 0).
sample_argument(date(2024, 2, 27), 23).
sample_argument(date(2023, 2, 28), 0).
sample_argument(date(9999, 12, 28), 0).
sample_argument(date(9999, 12, 28), 23).

one_hour_apart(period_end(EndDay, OwnHour), period_end(EndDay, OtherHour)) :-
    OwnHour =:= OtherHour + 1.
one_hour_apart(period_end(OwnDay, 1), period_end(OtherDay, 24)) :-
    dif(OwnDay, OtherDay).

argument_apart(Aware, AwarenessHour) :-
    sample_argument(Aware, AwarenessHour),
    adgm_breach_commissioner_period_end(Aware, AwarenessHour, OwnEnd),
    notification_period_end_other_reading(Aware, AwarenessHour, drafters_reading(start_of_hour), OtherEnd),
    one_hour_apart(OwnEnd, OtherEnd).

period_deterministic(Aware, AwarenessHour) :-
    sample_argument(Aware, AwarenessHour),
    findall(OwnEnd, adgm_breach_commissioner_period_end(Aware, AwarenessHour, OwnEnd), [_]),
    findall(OtherEnd, notification_period_end_other_reading(Aware, AwarenessHour, _, OtherEnd), [_]).

cp_test_names([totality_every_subject_classifies, determinism_every_query_yields_one_answer_per_subject, a_status_answer_never_carries_citations, every_duty_list_is_one_of_the_five, the_two_ends_are_always_one_hour_apart, determinism_of_the_period_end_queries, an_unbound_date_gives_one_refusal]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
