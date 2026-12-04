% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [decide_adgm_dpr_breach_notification/2, adgm_dpr_breach_notification_status/2, adgm_dpr_breach_notification_checklist/2, adgm_breach_notifications_due/3, adgm_breach_commissioner_timing/3, adgm_breach_commissioner_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__ae_adgm_dpr_breach_notification_fixtures, [adgm_dpr_breach_notification_subject/1, adgm_dpr_breach_notification_profile_for/2]).

single_status_subject(Subject) :-
    adgm_dpr_breach_notification_subject(Subject),
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    findall(Status, adgm_dpr_breach_notification_status(Profile, Status), [_]).

test(every_subject_yields_exactly_one_status) :-
    findall(Subject, adgm_dpr_breach_notification_subject(Subject), Subjects),
    findall(Subject, single_status_subject(Subject), SingleSubjects),
    SingleSubjects == Subjects.
test(the_duty_verdict_carries_a_citation) :-
    adgm_dpr_breach_notification_profile_for(processor_in_scope, Profile),
    decide_adgm_dpr_breach_notification(Profile, adgm_dpr_breach_notification_verdict(notification_duties_due, [cite(adgm_dpr_2021_s_32_2)])).
test(the_referral_verdict_carries_the_row_citation) :-
    adgm_dpr_breach_notification_profile_for(processor_breach_unsure, Profile),
    decide_adgm_dpr_breach_notification(Profile, adgm_dpr_breach_notification_verdict(referred_to_lawyer, [cite(adgm_dpr_2021_s_62_1_def_personaldatabreach)])).
test(the_duties_are_read_out) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_public_communication, Profile),
    findall(Result - Citations, adgm_breach_notifications_due(Profile, Result, Citations), Answers),
    Answers == [duties_due([controller_notifies_commissioner, controller_documents_breach, public_communication_instead]) - [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5), cite(adgm_dpr_2021_s_33_1), cite(adgm_dpr_2021_s_33_3), cite(adgm_dpr_2021_s_33_3_c)]].
test(the_timing_is_read_out_at_72_hours) :-
    findall(Result, adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 72)], Result, _), Results),
    Results == [timing_met(within_72_hours)].
test(the_timing_is_read_out_at_73_hours) :-
    findall(Result, adgm_breach_commissioner_timing([attribute(notified_without_undue_delay, true), attribute(hours_from_awareness_to_notification, 73)], Result, _), Results),
    Results == [indeterminate([notification_within_72_hours_feasible])].
test(the_checklist_cites_every_item) :-
    adgm_dpr_breach_notification_profile_for(controller_no_high_risk, Profile),
    adgm_dpr_breach_notification_checklist(Profile, Items),
    findall(Citation, member(item(_, _, Citation), Items), Citations),
    length(Citations, 10).
test(the_mark_crosses_a_year_end) :-
    findall(PeriodEnd, adgm_breach_commissioner_period_end(date(2026, 12, 30), 5, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2027, 1, 2), 6)].
test(the_mark_crosses_a_leap_day) :-
    findall(PeriodEnd, adgm_breach_commissioner_period_end(date(2028, 2, 28), 23, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2028, 3, 2), 24)].
test(the_mark_in_a_century_year_without_leap_day) :-
    findall(PeriodEnd, adgm_breach_commissioner_period_end(date(2100, 2, 27), 0, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2100, 3, 2), 1)].
test(the_other_reading_at_midnight_in_a_century_year) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2100, 2, 27), 0, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2100, 3, 1), 24)].
test(the_mark_at_the_start_of_the_range) :-
    findall(PeriodEnd, adgm_breach_commissioner_period_end(date(1, 1, 1), 0, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(1, 1, 4), 1)].
test(a_day_that_does_not_exist_is_refused) :-
    findall(PeriodEnd, adgm_breach_commissioner_period_end(date(2100, 2, 29), 3, PeriodEnd), PeriodEnds),
    PeriodEnds == [input_problems([wrong_type(awareness_date)])].
test(year_zero_is_refused) :-
    adgm_breach_commissioner_period_end(date(0, 6, 1), 3, input_problems([wrong_type(awareness_date)])).
test(hour_twenty_four_is_refused) :-
    adgm_breach_commissioner_period_end(date(2026, 6, 1), 24, input_problems([wrong_type(awareness_hour)])).
test(a_float_hour_is_refused) :-
    adgm_breach_commissioner_period_end(date(2026, 6, 1), 10.0, input_problems([wrong_type(awareness_hour)])).
test(the_last_day_of_the_range_is_refused_with_the_label) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(9999, 12, 31), 5, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - input_problems([wrong_type(awareness_date)])].

cp_test_names([every_subject_yields_exactly_one_status, the_duty_verdict_carries_a_citation, the_referral_verdict_carries_the_row_citation, the_duties_are_read_out, the_timing_is_read_out_at_72_hours, the_timing_is_read_out_at_73_hours, the_checklist_cites_every_item, the_mark_crosses_a_year_end, the_mark_crosses_a_leap_day, the_mark_in_a_century_year_without_leap_day, the_other_reading_at_midnight_in_a_century_year, the_mark_at_the_start_of_the_range, a_day_that_does_not_exist_is_refused, year_zero_is_refused, hour_twenty_four_is_refused, a_float_hour_is_refused, the_last_day_of_the_range_is_refused_with_the_label]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
