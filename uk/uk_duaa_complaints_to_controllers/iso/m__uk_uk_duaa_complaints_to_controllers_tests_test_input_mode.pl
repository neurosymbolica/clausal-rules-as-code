% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_uk_duaa_complaints_to_controllers, [facilitation_duty_status/3, acknowledgement_status/6, response_steps_status/4, outcome_information_status/4, uk_duaa_complaints_to_controllers_status/2, uk_duaa_complaints_to_controllers_status_values/1]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_fixtures, [uk_duaa_complaints_to_controllers_profile_for/2]).

route_subject(facilitation_person_not_a_controller, not_a_controller).
route_subject(facilitation_controller_not_taking_steps, duty_not_met).
route_subject(facilitation_controller_taking_steps, duty_met).
route_subject(acknowledgement_received_day_before_commencement, complaint_received_before_19_june_2026).
route_subject(acknowledgement_not_a_complaint, not_a_complaint_under_section_164a).
route_subject(acknowledgement_on_last_day, acknowledged_within_period).
route_subject(acknowledgement_day_after_last_day, acknowledged_after_period).
route_subject(acknowledgement_pending_on_last_day, acknowledgement_period_running).
route_subject(acknowledgement_pending_day_after_last_day, acknowledgement_period_expired).
route_subject(response_received_day_before_commencement, complaint_received_before_19_june_2026).
route_subject(response_not_a_complaint, not_a_complaint_under_section_164a).
route_subject(response_progress_not_given, duty_not_met).
route_subject(response_all_parts_met, duty_met).
route_subject(outcome_received_day_before_commencement, complaint_received_before_19_june_2026).
route_subject(outcome_not_a_complaint, not_a_complaint_under_section_164a).
route_subject(outcome_not_informed, duty_not_met).
route_subject(outcome_informed, duty_met).

route_holds_bound(Subject - Status) :-
    uk_duaa_complaints_to_controllers_profile_for(Subject, Question),
    uk_duaa_complaints_to_controllers_status(Question, Status).

test(every_final_route_holds_with_the_verdict_bound) :-
    findall(Subject - Status, route_subject(Subject, Status), Routes),
    length(Routes, 17),
    maplist(route_holds_bound, Routes).
test(facilitation_bound_result_and_citations) :-
    facilitation_duty_status([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, false)], duty_not_met, [cite(uk_dpa_2018_s_164a_2)]).
test(acknowledgement_bound_result_across_the_year_end) :-
    acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2026, 12, 15), date(2027, 1, 13), date(2027, 1, 13), acknowledged_within_period, [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)]).
test(acknowledgement_bound_result_before_commencement_beats_a_false_key) :-
    acknowledgement_status([attribute(complaint_received_under_section_164a, false)], date(2026, 6, 18), not_acknowledged, date(2026, 7, 1), complaint_received_before_19_june_2026, [cite(uk_si_2026_82_reg_3), cite(uk_si_2026_82_reg_3_a), cite(uk_si_2026_82_reg_7)]).
test(response_bound_referral_on_the_first_unsure_judgement) :-
    response_steps_status([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, unsure), attribute(complainant_informed_about_progress, true), attribute(appropriate_response_steps_taken_without_undue_delay, true)], date(2026, 9, 1), needs_legal_review(open_textured(enquiries_made_to_extent_appropriate, cite(uk_dpa_2018_s_164a_5_a)), [inputs_relied_on([enquiries_made_to_extent_appropriate - unsure, complainant_informed_about_progress - true, appropriate_response_steps_taken_without_undue_delay - true])]), []).
test(outcome_bound_missing_key) :-
    outcome_information_status([attribute(complaint_received_under_section_164a, true)], date(2026, 9, 1), indeterminate([complainant_informed_of_outcome_without_undue_delay]), []).
test(a_crisp_key_given_unsure_is_refused) :-
    facilitation_duty_status([attribute(is_a_controller, unsure)], input_problems([wrong_type(is_a_controller)]), []).
test(a_judgement_key_given_another_atom_is_refused) :-
    facilitation_duty_status([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, yes)], input_problems([wrong_type(steps_taken_to_facilitate_complaints)]), []).
test(an_unknown_key_is_named) :-
    outcome_information_status([attribute(colour, blue)], date(2026, 9, 1), input_problems([unknown_key(colour)]), []).
test(a_profile_that_is_not_a_list_is_refused) :-
    facilitation_duty_status(profile, input_problems([wrong_type(profile)]), []).
test(a_key_the_query_does_not_read_changes_nothing) :-
    outcome_information_status([attribute(complaint_received_under_section_164a, true), attribute(complainant_informed_of_outcome_without_undue_delay, true), attribute(is_a_controller, false), attribute(steps_taken_to_facilitate_complaints, unsure)], date(2026, 9, 1), duty_met, [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_b), cite(uk_si_2026_82_reg_7)]).
test(a_day_the_month_lacks_is_refused) :-
    response_steps_status([], date(2026, 6, 31), input_problems([wrong_type(receipt_date)]), []).
test(a_year_before_the_range_is_refused) :-
    response_steps_status([], date(1899, 12, 31), input_problems([wrong_type(receipt_date)]), []).
test(a_year_after_the_range_is_refused_as_an_assessment_date) :-
    acknowledgement_status([], date(2199, 12, 31), not_acknowledged, date(2200, 1, 1), input_problems([wrong_type(assessment_date)]), []).
test(a_month_outside_the_year_is_refused) :-
    outcome_information_status([], date(2026, 13, 1), input_problems([wrong_type(receipt_date)]), []).
test(not_acknowledged_is_not_a_receipt_date) :-
    outcome_information_status([], not_acknowledged, input_problems([wrong_type(receipt_date)]), []).
test(another_atom_is_not_an_acknowledgement) :-
    acknowledgement_status([], date(2026, 7, 1), acknowledged, date(2026, 7, 2), input_problems([wrong_type(acknowledgement)]), []).
test(an_unbound_assessment_date_is_refused) :-
    acknowledgement_status([], date(2026, 7, 1), not_acknowledged, _, input_problems([wrong_type(assessment_date)]), []).
test(profile_problems_come_before_date_problems) :-
    acknowledgement_status([attribute(is_a_controller, maybe)], bad, bad, bad, input_problems([wrong_type(is_a_controller), wrong_type(receipt_date), wrong_type(acknowledgement), wrong_type(assessment_date)]), []).
test(an_invalid_receipt_is_refused_even_when_the_profile_alone_decides) :-
    outcome_information_status([attribute(complaint_received_under_section_164a, false)], date(2026, 2, 30), input_problems([wrong_type(receipt_date)]), []).
test(an_invalid_receipt_is_refused_before_commencement_would_decide) :-
    response_steps_status([], date(2026, 6, 31), input_problems([wrong_type(receipt_date)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    route_subject(Subject, Status),
    uk_duaa_complaints_to_controllers_profile_for(Subject, Question),
    uk_duaa_complaints_to_controllers_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, Status),
    uk_duaa_complaints_to_controllers_status(Question, Other).

cp_test_names([every_final_route_holds_with_the_verdict_bound, facilitation_bound_result_and_citations, acknowledgement_bound_result_across_the_year_end, acknowledgement_bound_result_before_commencement_beats_a_false_key, response_bound_referral_on_the_first_unsure_judgement, outcome_bound_missing_key, a_crisp_key_given_unsure_is_refused, a_judgement_key_given_another_atom_is_refused, an_unknown_key_is_named, a_profile_that_is_not_a_list_is_refused, a_key_the_query_does_not_read_changes_nothing, a_day_the_month_lacks_is_refused, a_year_before_the_range_is_refused, a_year_after_the_range_is_refused_as_an_assessment_date, a_month_outside_the_year_is_refused, not_acknowledged_is_not_a_receipt_date, another_atom_is_not_an_acknowledgement, an_unbound_assessment_date_is_refused, profile_problems_come_before_date_problems, an_invalid_receipt_is_refused_even_when_the_profile_alone_decides, an_invalid_receipt_is_refused_before_commencement_would_decide]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
