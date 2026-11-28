% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_queries, [uk_duaa_complaints_to_controllers_profile_keys/1, uk_duaa_complaints_to_controllers_what_if/4, not_a_controller/0, duty_met/0, duty_not_met/0, complaint_received_before_19_june_2026/0, not_a_complaint_under_section_164a/0, acknowledged_within_period/0, acknowledged_after_period/0, acknowledgement_period_running/0, acknowledgement_period_expired/0, not_acknowledged/0, unsure/0]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_kernel, [uk_duaa_complaints_to_controllers_input_problems/2]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_uk_duaa_complaints_to_controllers, [uk_duaa_complaints_to_controllers_status/2, uk_duaa_complaints_to_controllers_checklist/2, acknowledgement_status/6]).

test(profile_keys_are_the_contract_keys) :-
    uk_duaa_complaints_to_controllers_profile_keys(ProfileKeys),
    ProfileKeys == [is_a_controller, steps_taken_to_facilitate_complaints, complaint_received_under_section_164a, enquiries_made_to_extent_appropriate, complainant_informed_about_progress, appropriate_response_steps_taken_without_undue_delay, complainant_informed_of_outcome_without_undue_delay].
test(the_reexported_input_check_names_problems_in_order) :-
    findall(Problems, uk_duaa_complaints_to_controllers_input_problems([attribute(colour, blue), attribute(enquiries_made_to_extent_appropriate, maybe), attribute(is_a_controller, true), attribute(is_a_controller, true)], Problems), Solutions),
    Solutions == [[duplicate_key(is_a_controller), wrong_type(enquiries_made_to_extent_appropriate), unknown_key(colour)]].
test(the_reexported_input_check_accepts_an_empty_profile) :-
    uk_duaa_complaints_to_controllers_input_problems([], []).
test(the_result_atoms_are_served) :-
    not_a_controller,
    duty_met,
    duty_not_met,
    complaint_received_before_19_june_2026,
    not_a_complaint_under_section_164a,
    acknowledged_within_period,
    acknowledged_after_period,
    acknowledgement_period_running,
    acknowledgement_period_expired,
    not_acknowledged,
    unsure.
test(the_result_constructors_build_as_data) :-
    Referral = needs_legal_review(open_textured(steps_taken_to_facilitate_complaints, cite(uk_dpa_2018_s_164a_2)), [inputs_relied_on([steps_taken_to_facilitate_complaints - unsure])]),
    functor(Referral, needs_legal_review, 2),
    Missing = indeterminate([is_a_controller]),
    functor(Missing, indeterminate, 1),
    Problems = input_problems([unknown_key(colour), wrong_type(receipt_date), duplicate_key(is_a_controller)]),
    Problems = input_problems([First|_]),
    First == unknown_key(colour).
test(status_of_a_facilitation_question) :-
    findall(Status, uk_duaa_complaints_to_controllers_status(facilitation([attribute(is_a_controller, false)]), Status), Statuses),
    Statuses == [not_a_controller].
test(status_of_a_response_question_before_commencement) :-
    uk_duaa_complaints_to_controllers_status(response_steps([], date(2026, 6, 18)), complaint_received_before_19_june_2026).
test(checklist_rows_carry_their_provisions) :-
    uk_duaa_complaints_to_controllers_checklist(facilitation([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, true)]), Items),
    Items == [item(is_a_controller, met, cite(uk_dpa_2018_s_164a_2)), item(steps_taken_to_facilitate_complaints, met, cite(uk_dpa_2018_s_164a_2))].
test(checklist_for_an_acknowledgement_in_time) :-
    uk_duaa_complaints_to_controllers_checklist(acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), date(2026, 7, 18), date(2026, 7, 20)), Items),
    Items == [item(received_on_or_after_commencement, met, cite(uk_si_2026_82_reg_7)), item(complaint_received_under_section_164a, met, cite(uk_dpa_2018_s_164a_1)), item(acknowledgement_of_receipt, met, cite(uk_dpa_2018_s_164a_3))].
test(checklist_names_the_failed_part) :-
    uk_duaa_complaints_to_controllers_checklist(response_steps([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, true), attribute(complainant_informed_about_progress, false), attribute(appropriate_response_steps_taken_without_undue_delay, true)], date(2026, 6, 19)), Items),
    member(item(complainant_informed_about_progress, unmet(complainant_informed_about_progress), cite(uk_dpa_2018_s_164a_5_b)), Items).
test(checklist_of_a_badly_formed_question_is_one_row) :-
    uk_duaa_complaints_to_controllers_checklist(facilitation([attribute(is_a_controller, true), attribute(is_a_controller, true)]), Items),
    Items == [item(well_formed_input, unmet(input_problems([duplicate_key(is_a_controller)])), [])].
test(deadline_the_last_day_is_receipt_plus_twenty_nine_days) :-
    acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), not_acknowledged, date(2026, 7, 18), acknowledgement_period_running, [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)]).
test(deadline_missed_the_day_after_the_last_day) :-
    acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), not_acknowledged, date(2026, 7, 19), acknowledgement_period_expired, [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)]).
test(deadline_may_end_in_2200) :-
    acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2199, 12, 31), date(2199, 12, 31), date(2199, 12, 31), acknowledged_within_period, _).
test(what_if_a_profile_key_turns_the_complaint_out) :-
    findall(Status, uk_duaa_complaints_to_controllers_what_if(acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2026, 7, 1), not_acknowledged, date(2026, 7, 2)), complaint_received_under_section_164a, false, Status), Statuses),
    Statuses == [not_a_complaint_under_section_164a].
test(what_if_the_assessment_day_passes_the_last_day) :-
    uk_duaa_complaints_to_controllers_what_if(acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), not_acknowledged, date(2026, 7, 18)), assessment_date, date(2026, 7, 19), acknowledgement_period_expired).
test(what_if_an_unsure_judgement_is_resolved) :-
    uk_duaa_complaints_to_controllers_what_if(facilitation([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, unsure)]), steps_taken_to_facilitate_complaints, false, duty_not_met).
test(what_if_a_bad_value_is_refused_by_the_input_check) :-
    uk_duaa_complaints_to_controllers_what_if(facilitation([attribute(is_a_controller, true)]), is_a_controller, unsure, input_problems([wrong_type(is_a_controller)])).

test(what_if_an_unknown_name_has_no_answer, fail) :-
    uk_duaa_complaints_to_controllers_what_if(response_steps([], date(2026, 7, 1)), colour, blue, _).
test(what_if_an_acknowledgement_on_a_response_question_has_no_answer, fail) :-
    uk_duaa_complaints_to_controllers_what_if(response_steps([], date(2026, 7, 1)), assessment_date, date(2026, 7, 2), _).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_names_problems_in_order, the_reexported_input_check_accepts_an_empty_profile, the_result_atoms_are_served, the_result_constructors_build_as_data, status_of_a_facilitation_question, status_of_a_response_question_before_commencement, checklist_rows_carry_their_provisions, checklist_for_an_acknowledgement_in_time, checklist_names_the_failed_part, checklist_of_a_badly_formed_question_is_one_row, deadline_the_last_day_is_receipt_plus_twenty_nine_days, deadline_missed_the_day_after_the_last_day, deadline_may_end_in_2200, what_if_a_profile_key_turns_the_complaint_out, what_if_the_assessment_day_passes_the_last_day, what_if_an_unsure_judgement_is_resolved, what_if_a_bad_value_is_refused_by_the_input_check]).
cp_test_fail_names([what_if_an_unknown_name_has_no_answer, what_if_an_acknowledgement_on_a_response_question_has_no_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
