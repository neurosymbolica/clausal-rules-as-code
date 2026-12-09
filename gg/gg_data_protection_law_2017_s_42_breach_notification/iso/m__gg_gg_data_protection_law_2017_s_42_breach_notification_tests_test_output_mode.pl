% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [decide_gg_data_protection_law_2017_s_42_breach_notification/2, gg_data_protection_law_2017_s_42_breach_notification_status/2, gg_data_protection_law_2017_s_42_breach_notification_checklist/2, gg_breach_notifications_due/3, gg_breach_authority_notice_time_and_form/3, gg_breach_authority_notice_content/3, gg_breach_authority_notice_period_end/3, notification_period_end_other_reading/4, notification_position/3, reporting_obligation/3]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_profile_for/2]).

expected_status(processor_aware_of_breach, required).
expected_status(processor_no_breach, not_required).
expected_status(shared_key_confirms_breach, required).
expected_status(shared_key_denies_breach, not_a_personal_data_breach).
expected_status(shared_key_unsure_breach, needs_legal_review).
expected_status(controller_unlikely_any_risk, required).
expected_status(controller_role_typed_unsure, input_problems).
expected_status(controller_some_risk_not_high, required).
expected_status(controller_high_risk_not_stated, indeterminate).
expected_status(controller_high_risk_no_exception, required).
expected_status(controller_high_risk_encrypted, required).
expected_status(controller_high_risk_disproportionate_effort, required).
expected_status(controller_breach_unsure, needs_legal_review).
expected_status(notice_at_72_hours, required).
expected_status(notice_at_73_hours_practicable, required).
expected_status(notice_at_73_hours_not_practicable, required).
expected_status(notice_without_contact_point, required).

status_matches(Subject) :-
    expected_status(Subject, Expected),
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(Subject, Profile),
    findall(Status, gg_data_protection_law_2017_s_42_breach_notification_status(Profile, Status), Statuses),
    Statuses == [Expected].

test(every_fixture_reads_out_its_one_status) :-
    findall(Subject, expected_status(Subject, _), Subjects),
    findall(Subject, status_matches(Subject), MatchedSubjects),
    MatchedSubjects == Subjects.
test(the_verdict_carries_a_citation) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    decide_gg_data_protection_law_2017_s_42_breach_notification(Profile, gg_data_protection_law_2017_s_42_breach_notification_verdict(required, [_FirstCitation|_OtherCitations])).
test(published_notice_is_read_out) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_disproportionate_effort, Profile),
    findall(Result, gg_breach_notifications_due(Profile, Result, _), Results),
    Results == [duties_due([controller_notifies_authority, controller_keeps_written_record, controller_publishes_notice_or_equivalent_step])].
test(missing_high_risk_is_read_out) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_not_stated, Profile),
    findall(Result - Citations, gg_breach_notifications_due(Profile, Result, Citations), Answers),
    Answers == [indeterminate([breach_likely_to_pose_high_risk_to_significant_interests]) - []].
test(reporting_settles_where_notifications_asks) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_not_stated, Profile),
    findall(Obligation, reporting_obligation(Profile, Obligation, _), Obligations),
    Obligations == [duties_due([controller_notifies_authority, controller_keeps_written_record])].
test(late_practicable_notice_failures_are_read_out) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_practicable, Profile),
    findall(Result, gg_breach_authority_notice_time_and_form(Profile, Result, _), Results),
    Results == [notice_requirements_not_met([later_than_72_hours_although_practicable])].
test(late_notice_without_reasons_misses_item_e) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_practicable, Profile),
    findall(Result, gg_breach_authority_notice_content(Profile, Result, _), Results),
    Results == [missing_item(item_e_reasons_for_delay)].
test(late_notice_with_reasons_is_complete) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_73_hours_not_practicable, Profile),
    findall(Result, gg_breach_authority_notice_content(Profile, Result, _), Results),
    Results == [complete].
test(boundary_72_is_within_and_73_is_after) :-
    findall(Position, notification_position(72, Position, _), AtLimit),
    findall(Position, notification_position(73, Position, _), OverLimit),
    AtLimit == [within_72_hours],
    OverLimit == [after_72_hours].
test(own_end_is_read_out) :-
    findall(PeriodEnd, gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2026, 12, 4), 11)].
test(own_end_crosses_a_leap_day) :-
    gg_breach_authority_notice_period_end(date(2028, 2, 27), 10, period_end(date(2028, 3, 1), 11)).
test(own_end_crosses_a_common_february) :-
    gg_breach_authority_notice_period_end(date(2026, 2, 27), 10, period_end(date(2026, 3, 2), 11)).
test(own_end_hour_zero_is_one_on_the_third_day) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 0, period_end(date(2026, 12, 4), 1)).
test(other_reading_is_read_out) :-
    findall(Reading - PeriodEnd, notification_period_end_other_reading(date(2026, 12, 1), 10, Reading, PeriodEnd), Answers),
    Answers == [drafters_reading(start_of_hour) - period_end(date(2026, 12, 4), 10)].
test(twenty_four_hours_of_awareness_give_twenty_four_ends) :-
    findall(PeriodEnd, (between(0, 23, AwarenessHour), gg_breach_authority_notice_period_end(date(2026, 12, 1), AwarenessHour, PeriodEnd)), PeriodEnds),
    length(PeriodEnds, 24),
    sort(PeriodEnds, DistinctEnds),
    length(DistinctEnds, 24).
test(checklist_lists_every_duty_with_its_citation) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_no_exception, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Items),
    Items == [item(processor_notifies_controller, unmet(not_due), cite(gg_dp_law_2017_s_42_p_1)), item(controller_notifies_authority, met, cite(gg_dp_law_2017_s_42_p_2)), item(controller_keeps_written_record, met, cite(gg_dp_law_2017_s_42_p_6)), item(controller_notifies_data_subject, met, cite(gg_dp_law_2017_s_43_p_1)), item(controller_publishes_notice_or_equivalent_step, unmet(not_due), cite(gg_dp_law_2017_s_43_p_5))].

cp_test_names([every_fixture_reads_out_its_one_status, the_verdict_carries_a_citation, published_notice_is_read_out, missing_high_risk_is_read_out, reporting_settles_where_notifications_asks, late_practicable_notice_failures_are_read_out, late_notice_without_reasons_misses_item_e, late_notice_with_reasons_is_complete, boundary_72_is_within_and_73_is_after, own_end_is_read_out, own_end_crosses_a_leap_day, own_end_crosses_a_common_february, own_end_hour_zero_is_one_on_the_third_day, other_reading_is_read_out, twenty_four_hours_of_awareness_give_twenty_four_ends, checklist_lists_every_duty_with_its_citation]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
