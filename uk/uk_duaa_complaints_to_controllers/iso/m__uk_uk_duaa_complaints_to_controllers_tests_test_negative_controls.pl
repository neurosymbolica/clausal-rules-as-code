% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_uk_duaa_complaints_to_controllers, [acknowledgement_status/6, uk_duaa_complaints_to_controllers_status/2, uk_duaa_complaints_to_controllers_status_values/1]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_fixtures, [uk_duaa_complaints_to_controllers_profile_for/2]).

status_of(Subject, Status) :-
    uk_duaa_complaints_to_controllers_profile_for(Subject, Question),
    uk_duaa_complaints_to_controllers_status(Question, Status).

final_atom(Status) :-
    uk_duaa_complaints_to_controllers_status_values(StatusValues),
    member(Status, StatusValues).

test(the_near_miss_atoms_are_verdict_atoms) :-
    maplist(final_atom, [not_a_controller, duty_met, duty_not_met, complaint_received_before_19_june_2026, not_a_complaint_under_section_164a, acknowledged_within_period, acknowledged_after_period, acknowledgement_period_running, acknowledgement_period_expired]).
test(a1_not_a_controller_positive) :-
    status_of(facilitation_person_not_a_controller, not_a_controller).
test(a1_near_miss_gets_duty_met) :-
    status_of(facilitation_controller_taking_steps, duty_met).
test(a2_unstated_controller_is_asked_for) :-
    status_of(facilitation_controller_unstated, indeterminate([is_a_controller])).
test(a4_no_steps_is_not_met) :-
    status_of(facilitation_controller_not_taking_steps, duty_not_met).
test(a5_unsure_steps_are_referred) :-
    status_of(facilitation_steps_unsure, needs_legal_review(open_textured(steps_taken_to_facilitate_complaints, cite(uk_dpa_2018_s_164a_2)), _)).
test(input_duplicate_key_is_refused) :-
    status_of(facilitation_duplicate_controller_key, input_problems([duplicate_key(is_a_controller)])).
test(b1_day_before_commencement_is_outside_the_duty) :-
    status_of(acknowledgement_received_day_before_commencement, complaint_received_before_19_june_2026).
test(b1_near_miss_asks_for_the_complaint_fact) :-
    status_of(acknowledgement_received_on_commencement_day_complaint_unstated, indeterminate([complaint_received_under_section_164a])).
test(b2_not_a_complaint_positive) :-
    status_of(acknowledgement_not_a_complaint, not_a_complaint_under_section_164a).
test(b2_near_miss_period_running) :-
    acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2026, 7, 1), not_acknowledged, date(2026, 7, 2), acknowledgement_period_running, _).
test(b4_on_the_last_day_is_within) :-
    status_of(acknowledgement_on_last_day, acknowledged_within_period).
test(b5_the_day_after_is_late) :-
    status_of(acknowledgement_day_after_last_day, acknowledged_after_period).
test(b4_year_end_last_day) :-
    status_of(acknowledgement_year_end_on_last_day, acknowledged_within_period).
test(b5_year_end_day_after) :-
    status_of(acknowledgement_year_end_day_after_last_day, acknowledged_after_period).
test(b4_leap_february_last_day) :-
    status_of(acknowledgement_leap_february_on_last_day, acknowledged_within_period).
test(b5_leap_february_eleventh_march_is_late) :-
    status_of(acknowledgement_leap_february_day_after_last_day, acknowledged_after_period).
test(b4_common_february_eleventh_march_is_within) :-
    status_of(acknowledgement_common_february_on_last_day, acknowledged_within_period).
test(b5_common_february_day_after) :-
    status_of(acknowledgement_common_february_day_after_last_day, acknowledged_after_period).
test(b6_pending_on_the_last_day_is_running) :-
    status_of(acknowledgement_pending_on_last_day, acknowledgement_period_running).
test(b7_pending_the_day_after_has_expired) :-
    status_of(acknowledgement_pending_day_after_last_day, acknowledgement_period_expired).
test(dates_acknowledgement_before_receipt_is_refused) :-
    status_of(acknowledgement_earlier_than_receipt, input_problems([wrong_type(acknowledgement)])).
test(dates_acknowledgement_on_receipt_day_is_accepted) :-
    status_of(acknowledgement_same_day_as_receipt, acknowledged_within_period).
test(dates_assessment_before_receipt_is_refused) :-
    status_of(assessment_earlier_than_receipt, input_problems([wrong_type(assessment_date)])).
test(dates_assessment_on_receipt_day_is_accepted) :-
    status_of(assessment_same_day_as_receipt, acknowledgement_period_running).
test(dates_acknowledgement_after_assessment_is_refused) :-
    status_of(acknowledgement_later_than_assessment, input_problems([wrong_type(acknowledgement)])).
test(dates_acknowledgement_on_assessment_day_is_accepted) :-
    status_of(acknowledgement_same_day_as_assessment, acknowledged_within_period).
test(dates_a_missing_leap_day_is_refused) :-
    status_of(receipt_on_a_missing_leap_day, input_problems([wrong_type(receipt_date)])).
test(dates_a_real_leap_day_is_accepted) :-
    status_of(receipt_on_a_real_leap_day, acknowledgement_period_running).
test(c1_day_before_commencement_is_outside_the_duty) :-
    status_of(response_received_day_before_commencement, complaint_received_before_19_june_2026).
test(c2_not_a_complaint_positive) :-
    status_of(response_not_a_complaint, not_a_complaint_under_section_164a).
test(c3_unstated_complaint_is_asked_for) :-
    status_of(response_complaint_unstated, indeterminate([complaint_received_under_section_164a])).
test(c4_progress_not_given_is_not_met) :-
    status_of(response_progress_not_given, duty_not_met).
test(c4_every_part_failed_is_not_met) :-
    status_of(response_every_part_failed, duty_not_met).
test(c5_absent_behind_unsure_is_asked_for) :-
    status_of(response_progress_unstated_behind_unsure, indeterminate([complainant_informed_about_progress])).
test(c6_first_unsure_is_referred) :-
    status_of(response_progress_unsure, needs_legal_review(open_textured(complainant_informed_about_progress, cite(uk_dpa_2018_s_164a_5_b)), _)).
test(c7_all_parts_met_is_met) :-
    status_of(response_all_parts_met, duty_met).
test(d1_day_before_commencement_beats_an_absent_key) :-
    status_of(outcome_received_day_before_commencement, complaint_received_before_19_june_2026).
test(d2_not_a_complaint_positive) :-
    status_of(outcome_not_a_complaint, not_a_complaint_under_section_164a).
test(d4_unstated_outcome_is_asked_for) :-
    status_of(outcome_unstated, indeterminate([complainant_informed_of_outcome_without_undue_delay])).
test(d5_not_informed_is_not_met) :-
    status_of(outcome_not_informed, duty_not_met).
test(d6_unsure_outcome_is_referred) :-
    status_of(outcome_unsure, needs_legal_review(open_textured(complainant_informed_of_outcome_without_undue_delay, cite(uk_dpa_2018_s_164a_4_b)), _)).
test(d7_informed_is_met) :-
    status_of(outcome_informed, duty_met).

test(a1_a_controller_is_not_not_a_controller, fail) :-
    status_of(facilitation_controller_taking_steps, not_a_controller).
test(a2_a_stated_controller_is_not_asked_for, fail) :-
    status_of(facilitation_controller_taking_steps, indeterminate(_)).
test(a4_no_steps_is_not_met_only, fail) :-
    status_of(facilitation_controller_not_taking_steps, duty_met).
test(a6_steps_taken_is_not_not_met, fail) :-
    status_of(facilitation_controller_taking_steps, duty_not_met).
test(a5_unsure_steps_are_not_met, fail) :-
    status_of(facilitation_steps_unsure, duty_met).
test(input_duplicate_key_gets_no_final_answer, fail) :-
    status_of(facilitation_duplicate_controller_key, duty_met).
test(b1_commencement_day_is_inside_the_duty, fail) :-
    status_of(acknowledgement_received_on_commencement_day_complaint_unstated, complaint_received_before_19_june_2026).
test(b2_a_complaint_is_not_not_a_complaint, fail) :-
    acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2026, 7, 1), not_acknowledged, date(2026, 7, 2), not_a_complaint_under_section_164a, _).
test(b4_the_day_after_is_not_within, fail) :-
    status_of(acknowledgement_day_after_last_day, acknowledged_within_period).
test(b5_on_the_last_day_is_not_late, fail) :-
    status_of(acknowledgement_on_last_day, acknowledged_after_period).
test(b6_pending_the_day_after_is_not_running, fail) :-
    status_of(acknowledgement_pending_day_after_last_day, acknowledgement_period_running).
test(b7_pending_on_the_last_day_has_not_expired, fail) :-
    status_of(acknowledgement_pending_on_last_day, acknowledgement_period_expired).
test(dates_acknowledgement_on_receipt_day_is_not_refused, fail) :-
    status_of(acknowledgement_same_day_as_receipt, input_problems(_)).
test(c1_commencement_day_is_inside_the_duty, fail) :-
    status_of(response_all_parts_met, complaint_received_before_19_june_2026).
test(c2_near_miss_complaint_true_is_not_not_a_complaint, fail) :-
    status_of(response_all_parts_met, not_a_complaint_under_section_164a).
test(c4_progress_not_given_is_not_met_only, fail) :-
    status_of(response_progress_not_given, duty_met).
test(c5_absent_behind_unsure_is_not_referred, fail) :-
    status_of(response_progress_unstated_behind_unsure, needs_legal_review(_, _)).
test(c6_the_second_unsure_is_not_the_one_referred, fail) :-
    status_of(response_progress_unsure, needs_legal_review(open_textured(appropriate_response_steps_taken_without_undue_delay, _), _)).
test(c7_all_parts_met_is_not_not_met, fail) :-
    status_of(response_all_parts_met, duty_not_met).
test(d1_commencement_day_is_inside_the_duty, fail) :-
    status_of(outcome_informed, complaint_received_before_19_june_2026).
test(d2_near_miss_is_not_not_a_complaint, fail) :-
    status_of(outcome_informed, not_a_complaint_under_section_164a).
test(d5_not_informed_is_not_met_only, fail) :-
    status_of(outcome_not_informed, duty_met).
test(d6_unsure_outcome_is_not_met, fail) :-
    status_of(outcome_unsure, duty_met).
test(d7_informed_is_not_not_met, fail) :-
    status_of(outcome_informed, duty_not_met).

cp_test_names([the_near_miss_atoms_are_verdict_atoms, a1_not_a_controller_positive, a1_near_miss_gets_duty_met, a2_unstated_controller_is_asked_for, a4_no_steps_is_not_met, a5_unsure_steps_are_referred, input_duplicate_key_is_refused, b1_day_before_commencement_is_outside_the_duty, b1_near_miss_asks_for_the_complaint_fact, b2_not_a_complaint_positive, b2_near_miss_period_running, b4_on_the_last_day_is_within, b5_the_day_after_is_late, b4_year_end_last_day, b5_year_end_day_after, b4_leap_february_last_day, b5_leap_february_eleventh_march_is_late, b4_common_february_eleventh_march_is_within, b5_common_february_day_after, b6_pending_on_the_last_day_is_running, b7_pending_the_day_after_has_expired, dates_acknowledgement_before_receipt_is_refused, dates_acknowledgement_on_receipt_day_is_accepted, dates_assessment_before_receipt_is_refused, dates_assessment_on_receipt_day_is_accepted, dates_acknowledgement_after_assessment_is_refused, dates_acknowledgement_on_assessment_day_is_accepted, dates_a_missing_leap_day_is_refused, dates_a_real_leap_day_is_accepted, c1_day_before_commencement_is_outside_the_duty, c2_not_a_complaint_positive, c3_unstated_complaint_is_asked_for, c4_progress_not_given_is_not_met, c4_every_part_failed_is_not_met, c5_absent_behind_unsure_is_asked_for, c6_first_unsure_is_referred, c7_all_parts_met_is_met, d1_day_before_commencement_beats_an_absent_key, d2_not_a_complaint_positive, d4_unstated_outcome_is_asked_for, d5_not_informed_is_not_met, d6_unsure_outcome_is_referred, d7_informed_is_met]).
cp_test_fail_names([a1_a_controller_is_not_not_a_controller, a2_a_stated_controller_is_not_asked_for, a4_no_steps_is_not_met_only, a6_steps_taken_is_not_not_met, a5_unsure_steps_are_not_met, input_duplicate_key_gets_no_final_answer, b1_commencement_day_is_inside_the_duty, b2_a_complaint_is_not_not_a_complaint, b4_the_day_after_is_not_within, b5_on_the_last_day_is_not_late, b6_pending_the_day_after_is_not_running, b7_pending_on_the_last_day_has_not_expired, dates_acknowledgement_on_receipt_day_is_not_refused, c1_commencement_day_is_inside_the_duty, c2_near_miss_complaint_true_is_not_not_a_complaint, c4_progress_not_given_is_not_met_only, c5_absent_behind_unsure_is_not_referred, c6_the_second_unsure_is_not_the_one_referred, c7_all_parts_met_is_not_not_met, d1_commencement_day_is_inside_the_duty, d2_near_miss_is_not_not_a_complaint, d5_not_informed_is_not_met_only, d6_unsure_outcome_is_not_met, d7_informed_is_not_not_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
