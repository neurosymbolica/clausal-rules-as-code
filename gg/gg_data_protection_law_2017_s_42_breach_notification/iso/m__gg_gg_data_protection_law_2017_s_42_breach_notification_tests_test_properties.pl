% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [decide_gg_data_protection_law_2017_s_42_breach_notification/2, gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4, notification_position/3, reporting_obligation/3]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_subject/1, gg_data_protection_law_2017_s_42_breach_notification_profile_for/2]).

subject_classifies(Subject) :-
    gg_data_protection_law_2017_s_42_breach_notification_subject(Subject),
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_each_subject_once) :-
    findall(Subject, gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), Subjects),
    findall(Subject, subject_answers_once(Subject), OnceSubjects),
    OnceSubjects == Subjects.
test(citations_follow_the_general_rule) :-
    findall(Subject, gg_data_protection_law_2017_s_42_breach_notification_subject(Subject), Subjects),
    findall(Subject, subject_citations_fit(Subject), FittingSubjects),
    FittingSubjects == Subjects.
test(reporting_agrees_with_notifications_on_section_42) :-
    findall(Subject, notifications_lists_duties(Subject), Subjects),
    Subjects = [_|_],
    findall(Subject, reporting_agrees(Subject), AgreeingSubjects),
    AgreeingSubjects == Subjects.
test(a_true_shared_key_changes_no_answer) :-
    findall(Subject, subject_without_shared_key(Subject), Subjects),
    findall(Subject, shared_key_true_is_idle(Subject), IdleSubjects),
    IdleSubjects == Subjects.
test(a_false_shared_key_decides_every_profile_query) :-
    findall(Subject, subject_without_shared_key(Subject), Subjects),
    findall(Subject, shared_key_false_decides(Subject), DecidedSubjects),
    DecidedSubjects == Subjects.
test(position_agrees_with_the_hours_test) :-
    SampleHours = [0, 1, 71, 72, 73, 74, 100000],
    findall(HoursElapsed, (member(HoursElapsed, SampleHours), position_agrees(HoursElapsed)), AgreeingHours),
    AgreeingHours == SampleHours.
test(the_two_ends_are_one_hour_apart) :-
    SampleDates = [date(2026, 12, 1), date(2026, 12, 31), date(2028, 2, 28), date(2027, 2, 28)],
    findall(AwarenessDate - AwarenessHour, (member(AwarenessDate, SampleDates), between(1, 23, AwarenessHour), same_day_one_hour_apart(AwarenessDate, AwarenessHour)), Pairs),
    length(Pairs, 92).
test(hour_zero_ends_one_hour_apart_across_midnight) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 31), 0, period_end(date(2027, 1, 3), 1)),
    notification_period_end_other_reading(date(2026, 12, 31), 0, drafters_reading(start_of_hour), period_end(date(2027, 1, 2), 24)).

subject_answers_once(Subject) :-
    gg_data_protection_law_2017_s_42_breach_notification_subject(Subject),
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    findall(Verdict, decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, Verdict), [_]),
    findall(Result - Citations, gg_breach_notifications_due(Profile, Result, Citations), [_]),
    findall(Result - Citations, gg_breach_authority_notice_time_and_form(Profile, Result, Citations), [_]),
    findall(Result - Citations, gg_breach_authority_notice_content(Profile, Result, Citations), [_]),
    findall(Result - Citations, reporting_obligation(Profile, Result, Citations), [_]).

citations_fit(indeterminate(_), []).
citations_fit(needs_legal_review(_, _), []).
citations_fit(input_problems(_), []).
citations_fit(none_required, [_|_]).
citations_fit(not_a_personal_data_breach, [_|_]).
citations_fit(complete, [_|_]).
citations_fit(duties_due(_), [_|_]).
citations_fit(notice_requirements_met(_), [_|_]).
citations_fit(notice_requirements_not_met(_), [_|_]).
citations_fit(missing_item(_), [_|_]).

subject_citations_fit(Subject) :-
    gg_data_protection_law_2017_s_42_breach_notification_subject(Subject),
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_breach_notifications_due(Profile, NotificationsResult, NotificationsCitations),
    citations_fit(NotificationsResult, NotificationsCitations),
    gg_breach_authority_notice_time_and_form(Profile, TimeResult, TimeCitations),
    citations_fit(TimeResult, TimeCitations),
    gg_breach_authority_notice_content(Profile, ContentResult, ContentCitations),
    citations_fit(ContentResult, ContentCitations),
    reporting_obligation(Profile, Obligation, ReportingCitations),
    citations_fit(Obligation, ReportingCitations).

notifications_lists_duties(Subject) :-
    gg_data_protection_law_2017_s_42_breach_notification_subject(Subject),
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_breach_notifications_due(Profile, duties_due(_), _).

reporting_agrees(Subject) :-
    gg_data_protection_law_2017_s_42_breach_notification_subject(Subject),
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_breach_notifications_due(Profile, duties_due(Duties), _),
    subtract(Duties, [controller_notifies_data_subject, controller_publishes_notice_or_equivalent_step], ReportingDuties),
    reporting_obligation(Profile, duties_due(ReportingDuties), _).

subject_without_shared_key(processor_aware_of_breach).
subject_without_shared_key(processor_no_breach).
subject_without_shared_key(controller_unlikely_any_risk).
subject_without_shared_key(controller_high_risk_not_stated).
subject_without_shared_key(controller_high_risk_no_exception).
subject_without_shared_key(controller_breach_unsure).
subject_without_shared_key(notice_at_73_hours_practicable).

shared_key_true_is_idle(Subject) :-
    subject_without_shared_key(Subject),
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_breach_notifications_due(Profile, Result, Citations),
    gg_breach_notifications_due([attribute(personal_data_breach_occurred, true)|Profile], Result, Citations),
    reporting_obligation(Profile, Obligation, ReportingCitations),
    reporting_obligation([attribute(personal_data_breach_occurred, true)|Profile], Obligation, ReportingCitations).

shared_key_false_decides(Subject) :-
    subject_without_shared_key(Subject),
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    gg_breach_notifications_due([attribute(personal_data_breach_occurred, false)|Profile], not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]),
    gg_breach_authority_notice_time_and_form([attribute(personal_data_breach_occurred, false)|Profile], not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]),
    gg_breach_authority_notice_content([attribute(personal_data_breach_occurred, false)|Profile], not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]),
    reporting_obligation([attribute(personal_data_breach_occurred, false)|Profile], not_a_personal_data_breach, [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach)]).

position_agrees(HoursElapsed) :-
    notification_position(HoursElapsed, within_72_hours, _),
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, true), attribute(notification_made_as_soon_as_practicable, true), attribute(hours_from_awareness_to_notification, HoursElapsed), attribute(notification_within_72_hours_practicable, false)], notice_requirements_met(within_72_hours), _).
position_agrees(HoursElapsed) :-
    notification_position(HoursElapsed, after_72_hours, _),
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, true), attribute(notification_made_as_soon_as_practicable, true), attribute(hours_from_awareness_to_notification, HoursElapsed), attribute(notification_within_72_hours_practicable, false)], notice_requirements_met(later_than_72_hours_not_practicable), _).

same_day_one_hour_apart(AwarenessDate, AwarenessHour) :-
    gg_breach_authority_notice_period_end(AwarenessDate, AwarenessHour, period_end(EndDate, OwnHour)),
    notification_period_end_other_reading(AwarenessDate, AwarenessHour, drafters_reading(start_of_hour), period_end(EndDate, OtherHour)),
    OtherHour =:= OwnHour - 1.

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_each_subject_once, citations_follow_the_general_rule, reporting_agrees_with_notifications_on_section_42, a_true_shared_key_changes_no_answer, a_false_shared_key_decides_every_profile_query, position_agrees_with_the_hours_test, the_two_ends_are_one_hour_apart, hour_zero_ends_one_hour_apart_across_midnight]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
