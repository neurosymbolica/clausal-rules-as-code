% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [decide_gg_data_protection_law_2017_s_42_breach_notification/2, gg_data_protection_law_2017_s_42_breach_notification_status/2, gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_profile_for/2]).

notifications_answers(Subject, Answers) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, gg_breach_notifications_due(Profile, Result, Citations), Answers).

notice_answers(Subject, Answers) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, gg_breach_authority_notice_time_and_form(Profile, Result, Citations), Answers).

content_answers(Subject, Answers) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, gg_breach_authority_notice_content(Profile, Result, Citations), Answers).

test(the_processor_duty_is_the_one_answer) :-
    notifications_answers(processor_aware_of_breach, Answers),
    Answers == [duties_due([processor_notifies_controller]) - [cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_1_a), cite(gg_dp_law_2017_s_42_p_1_b)]].
test(no_breach_is_the_one_answer) :-
    notifications_answers(processor_no_breach, Answers),
    Answers == [none_required - [cite(gg_dp_law_2017_s_111_p_1_def_personaldatabreach), cite(gg_dp_law_2017_s_42_p_1), cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_1)]].
test(the_record_only_is_the_one_answer) :-
    notifications_answers(controller_unlikely_any_risk, Answers),
    Answers == [duties_due([controller_keeps_written_record]) - [cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_42_p_5)]].
test(the_authority_notice_and_record_are_the_one_answer) :-
    notifications_answers(controller_some_risk_no_high_risk, Answers),
    Answers == [duties_due([controller_notifies_authority, controller_keeps_written_record]) - [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6)]].
test(the_published_notice_is_the_one_answer) :-
    notifications_answers(controller_high_risk_disproportionate_effort, Answers),
    Answers == [duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step]) - [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_6), cite(gg_dp_law_2017_s_43_p_3), cite(gg_dp_law_2017_s_43_p_3_c), cite(gg_dp_law_2017_s_43_p_5)]].
test(the_missing_risk_fact_is_the_one_answer) :-
    notifications_answers(controller_risk_not_stated, Answers),
    Answers == [indeterminate([breach_unlikely_to_result_in_any_risk_to_significant_interests]) - []].
test(the_shared_key_unsure_names_the_missing_fact) :-
    notifications_answers(shared_key_unsure_fact_missing, Answers),
    Answers == [indeterminate([breach_unlikely_to_result_in_any_risk_to_significant_interests]) - []].
test(the_unknown_key_is_the_one_answer) :-
    notifications_answers(profile_with_unknown_key, Answers),
    Answers == [input_problems([unknown_key(breach_severity)]) - []].
test(a_late_practicable_notice_names_its_failure) :-
    notice_answers(notice_at_73_hours_practicable, Answers),
    Answers == [notice_requirements_not_met([later_than_72_hours_although_practicable]) - [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]].
test(a_late_notice_not_practicable_meets_the_requirements) :-
    notice_answers(notice_at_73_hours_not_practicable, Answers),
    Answers == [notice_requirements_met(later_than_72_hours_not_practicable) - [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]].
test(the_upper_bound_of_the_hours_is_judged) :-
    notice_answers(notice_hours_at_upper_bound, Answers),
    Answers == [notice_requirements_met(later_than_72_hours_not_practicable) - [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]].
test(hours_above_the_upper_bound_are_refused) :-
    notice_answers(notice_hours_above_upper_bound, Answers),
    Answers == [input_problems([wrong_type(hours_from_awareness_to_notification)]) - []].
test(every_failure_is_named_in_order) :-
    findall(Result - Citations, gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, false), attribute(notification_made_as_soon_as_practicable, false), attribute(hours_from_awareness_to_notification, 90), attribute(notification_within_72_hours_practicable, true)], Result, Citations), Answers),
    Answers == [notice_requirements_not_met([not_in_writing, not_as_soon_as_practicable, later_than_72_hours_although_practicable]) - [cite(gg_dp_law_2017_s_42_p_2), cite(gg_dp_law_2017_s_42_p_2_a), cite(gg_dp_law_2017_s_42_p_2_b)]].
test(a_notice_at_72_hours_is_complete) :-
    content_answers(notice_at_72_hours, Answers),
    Answers == [complete - [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_a), cite(gg_dp_law_2017_s_42_p_3_b), cite(gg_dp_law_2017_s_42_p_3_c), cite(gg_dp_law_2017_s_42_p_3_d), cite(gg_dp_law_2017_s_42_p_3_e), cite(gg_dp_law_2017_s_42_p_4)]].
test(a_late_notice_misses_its_reasons) :-
    content_answers(notice_at_73_hours_practicable, Answers),
    Answers == [missing_item(item_e_reasons_for_delay) - [cite(gg_dp_law_2017_s_42_p_3), cite(gg_dp_law_2017_s_42_p_3_e)]].
test(the_baseline_profile_yields_exactly_one_status) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    findall(Status, gg_data_protection_law_2017_s_42_breach_notification_status(Profile, Status), Statuses),
    Statuses == [notification_duties_arise].
test(the_verdict_carries_a_citation) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, gg_data_protection_law_2017_s_42_breach_notification_verdict(_Result, [_FirstCitation|_OtherCitations])).
test(the_own_end_is_the_one_answer) :-
    findall(PeriodEnd, gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, PeriodEnd), Answers),
    Answers = [period_end(date(2026, 12, 4), 11)].
test(the_other_end_is_the_one_answer) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2026, 12, 1), 10, Reading, PeriodEnd), Answers),
    Answers = [drafters_reading(start_of_hour) - period_end(date(2026, 12, 4), 10)].
test(the_other_end_of_hour_zero_crosses_a_leap_day) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2028, 2, 27), 0, Reading, PeriodEnd), Answers),
    Answers = [drafters_reading(start_of_hour) - period_end(date(2028, 2, 29), 24)].
test(the_own_end_of_hour_zero_crosses_a_leap_day) :-
    findall(PeriodEnd, gg_breach_authority_notice_period_end(date(2028, 2, 27), 0, PeriodEnd), Answers),
    Answers = [period_end(date(2028, 3, 1), 1)].
test(the_refused_last_days_still_carry_the_label) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(9999, 12, 31), 1, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - input_problems([wrong_type(awareness_date)])].
test(both_bad_arguments_are_the_one_answer) :-
    findall(PeriodEnd, gg_breach_authority_notice_period_end(date(2026, 2, 29), 24, PeriodEnd), Answers),
    Answers == [input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])].

cp_test_names([the_processor_duty_is_the_one_answer, no_breach_is_the_one_answer, the_record_only_is_the_one_answer, the_authority_notice_and_record_are_the_one_answer, the_published_notice_is_the_one_answer, the_missing_risk_fact_is_the_one_answer, the_shared_key_unsure_names_the_missing_fact, the_unknown_key_is_the_one_answer, a_late_practicable_notice_names_its_failure, a_late_notice_not_practicable_meets_the_requirements, the_upper_bound_of_the_hours_is_judged, hours_above_the_upper_bound_are_refused, every_failure_is_named_in_order, a_notice_at_72_hours_is_complete, a_late_notice_misses_its_reasons, the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_own_end_is_the_one_answer, the_other_end_is_the_one_answer, the_other_end_of_hour_zero_crosses_a_leap_day, the_own_end_of_hour_zero_crosses_a_leap_day, the_refused_last_days_still_carry_the_label, both_bad_arguments_are_the_one_answer]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
