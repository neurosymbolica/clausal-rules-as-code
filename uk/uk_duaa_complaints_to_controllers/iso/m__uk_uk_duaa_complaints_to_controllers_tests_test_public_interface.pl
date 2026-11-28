% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_uk_duaa_complaints_to_controllers, [facilitation_duty_status/3, acknowledgement_status/6, response_steps_status/4, outcome_information_status/4, decide_uk_duaa_complaints_to_controllers/2, uk_duaa_complaints_to_controllers_status/2, uk_duaa_complaints_to_controllers_checklist/2, uk_duaa_complaints_to_controllers_decision_resolvable/1, uk_duaa_complaints_to_controllers_status_values/1]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_kernel, [uk_duaa_complaints_to_controllers_input_problems/2]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_queries, [uk_duaa_complaints_to_controllers_what_if/4]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_fixtures, [uk_duaa_complaints_to_controllers_subject/1, uk_duaa_complaints_to_controllers_profile_for/2, uk_duaa_complaints_to_controllers_assess/2]).

expected_result(facilitation_controller_taking_steps, duty_met).
expected_result(facilitation_controller_not_taking_steps, duty_not_met).
expected_result(facilitation_person_not_a_controller, not_a_controller).
expected_result(facilitation_steps_unsure, needs_legal_review(open_textured(steps_taken_to_facilitate_complaints, cite(uk_dpa_2018_s_164a_2)), [inputs_relied_on([steps_taken_to_facilitate_complaints - unsure])])).
expected_result(facilitation_controller_unstated, indeterminate([is_a_controller])).
expected_result(facilitation_duplicate_controller_key, input_problems([duplicate_key(is_a_controller)])).
expected_result(acknowledgement_on_last_day, acknowledged_within_period).
expected_result(acknowledgement_day_after_last_day, acknowledged_after_period).
expected_result(acknowledgement_pending_on_last_day, acknowledgement_period_running).
expected_result(acknowledgement_pending_day_after_last_day, acknowledgement_period_expired).
expected_result(acknowledgement_received_day_before_commencement, complaint_received_before_19_june_2026).
expected_result(acknowledgement_received_on_commencement_day_complaint_unstated, indeterminate([complaint_received_under_section_164a])).
expected_result(acknowledgement_not_a_complaint, not_a_complaint_under_section_164a).
expected_result(acknowledgement_year_end_on_last_day, acknowledged_within_period).
expected_result(acknowledgement_year_end_day_after_last_day, acknowledged_after_period).
expected_result(acknowledgement_leap_february_on_last_day, acknowledged_within_period).
expected_result(acknowledgement_leap_february_day_after_last_day, acknowledged_after_period).
expected_result(acknowledgement_common_february_on_last_day, acknowledged_within_period).
expected_result(acknowledgement_common_february_day_after_last_day, acknowledged_after_period).
expected_result(acknowledgement_last_year_of_range_pending, acknowledgement_period_running).
expected_result(acknowledgement_earlier_than_receipt, input_problems([wrong_type(acknowledgement)])).
expected_result(acknowledgement_same_day_as_receipt, acknowledged_within_period).
expected_result(assessment_earlier_than_receipt, input_problems([wrong_type(assessment_date)])).
expected_result(assessment_same_day_as_receipt, acknowledgement_period_running).
expected_result(acknowledgement_later_than_assessment, input_problems([wrong_type(acknowledgement)])).
expected_result(acknowledgement_same_day_as_assessment, acknowledged_within_period).
expected_result(receipt_on_a_missing_leap_day, input_problems([wrong_type(receipt_date)])).
expected_result(receipt_on_a_real_leap_day, acknowledgement_period_running).
expected_result(response_all_parts_met, duty_met).
expected_result(response_progress_not_given, duty_not_met).
expected_result(response_every_part_failed, duty_not_met).
expected_result(response_received_day_before_commencement, complaint_received_before_19_june_2026).
expected_result(response_not_a_complaint, not_a_complaint_under_section_164a).
expected_result(response_complaint_unstated, indeterminate([complaint_received_under_section_164a])).
expected_result(response_progress_unstated_behind_unsure, indeterminate([complainant_informed_about_progress])).
expected_result(response_progress_unsure, needs_legal_review(open_textured(complainant_informed_about_progress, cite(uk_dpa_2018_s_164a_5_b)), [inputs_relied_on([enquiries_made_to_extent_appropriate - true, complainant_informed_about_progress - unsure, appropriate_response_steps_taken_without_undue_delay - unsure])])).
expected_result(outcome_informed, duty_met).
expected_result(outcome_not_informed, duty_not_met).
expected_result(outcome_unsure, needs_legal_review(open_textured(complainant_informed_of_outcome_without_undue_delay, cite(uk_dpa_2018_s_164a_4_b)), [inputs_relied_on([complainant_informed_of_outcome_without_undue_delay - unsure])])).
expected_result(outcome_unstated, indeterminate([complainant_informed_of_outcome_without_undue_delay])).
expected_result(outcome_received_day_before_commencement, complaint_received_before_19_june_2026).
expected_result(outcome_not_a_complaint, not_a_complaint_under_section_164a).

near_miss(facilitation_controller_taking_steps, facilitation_controller_not_taking_steps).
near_miss(facilitation_controller_taking_steps, facilitation_person_not_a_controller).
near_miss(facilitation_controller_taking_steps, facilitation_steps_unsure).
near_miss(facilitation_controller_taking_steps, facilitation_controller_unstated).
near_miss(acknowledgement_on_last_day, acknowledgement_day_after_last_day).
near_miss(acknowledgement_pending_on_last_day, acknowledgement_pending_day_after_last_day).
near_miss(acknowledgement_received_on_commencement_day_complaint_unstated, acknowledgement_received_day_before_commencement).
near_miss(acknowledgement_year_end_on_last_day, acknowledgement_year_end_day_after_last_day).
near_miss(acknowledgement_leap_february_on_last_day, acknowledgement_leap_february_day_after_last_day).
near_miss(acknowledgement_common_february_on_last_day, acknowledgement_common_february_day_after_last_day).
near_miss(acknowledgement_same_day_as_receipt, acknowledgement_earlier_than_receipt).
near_miss(assessment_same_day_as_receipt, assessment_earlier_than_receipt).
near_miss(acknowledgement_same_day_as_assessment, acknowledgement_later_than_assessment).
near_miss(receipt_on_a_real_leap_day, receipt_on_a_missing_leap_day).
near_miss(response_all_parts_met, response_progress_not_given).
near_miss(response_all_parts_met, response_received_day_before_commencement).
near_miss(response_all_parts_met, response_not_a_complaint).
near_miss(response_all_parts_met, response_complaint_unstated).
near_miss(outcome_informed, outcome_not_informed).
near_miss(outcome_informed, outcome_unsure).
near_miss(outcome_informed, outcome_unstated).

resolves_once_to_expected(Subject) :-
    expected_result(Subject, Expected),
    findall(Result, uk_duaa_complaints_to_controllers_assess(Subject, uk_duaa_complaints_to_controllers_verdict(Result, _)), Results),
    Results == [Expected].

subject_result(Subject, Result) :-
    uk_duaa_complaints_to_controllers_assess(Subject, uk_duaa_complaints_to_controllers_verdict(Result, _)).

control_differs(Positive - Control) :-
    subject_result(Positive, PositiveResult),
    subject_result(Control, ControlResult),
    dif(PositiveResult, ControlResult).

has_checklist(Subject) :-
    uk_duaa_complaints_to_controllers_profile_for(Subject, Question),
    uk_duaa_complaints_to_controllers_checklist(Question, [_|_]).

cited_item(item(_, _, cite(_))).

met_cited_item(item(_, met, cite(_))).

test(every_subject_has_one_expected_result) :-
    findall(Subject, uk_duaa_complaints_to_controllers_subject(Subject), Subjects),
    findall(Subject, expected_result(Subject, _), ExpectedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ExpectedSubjects, SortedExpected),
    SortedSubjects == SortedExpected.
test(every_subject_resolves_to_exactly_its_expected_result) :-
    findall(Subject, uk_duaa_complaints_to_controllers_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(resolves_once_to_expected, Subjects).
test(every_near_miss_control_gets_a_different_verdict) :-
    findall(Positive - Control, near_miss(Positive, Control), Pairs),
    Pairs = [_|_],
    maplist(control_differs, Pairs).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, uk_duaa_complaints_to_controllers_subject(Subject), Subjects),
    maplist(has_checklist, Subjects).
test(every_subject_is_resolvable) :-
    findall(Question, uk_duaa_complaints_to_controllers_profile_for(_, Question), Questions),
    maplist(uk_duaa_complaints_to_controllers_decision_resolvable, Questions).
test(facilitation_met_cites_section_164a_2) :-
    uk_duaa_complaints_to_controllers_assess(facilitation_controller_taking_steps, uk_duaa_complaints_to_controllers_verdict(duty_met, [cite(uk_dpa_2018_s_164a_2)])).
test(not_a_controller_cites_section_164a_2) :-
    uk_duaa_complaints_to_controllers_assess(facilitation_person_not_a_controller, uk_duaa_complaints_to_controllers_verdict(not_a_controller, [cite(uk_dpa_2018_s_164a_2)])).
test(acknowledgement_on_the_last_day_cites_the_period_and_reg_7) :-
    uk_duaa_complaints_to_controllers_assess(acknowledgement_on_last_day, uk_duaa_complaints_to_controllers_verdict(acknowledged_within_period, [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)])).
test(acknowledgement_the_day_after_is_late) :-
    uk_duaa_complaints_to_controllers_status(acknowledgement([attribute(complaint_received_under_section_164a, true)], date(2026, 6, 19), date(2026, 7, 19), date(2026, 7, 20)), acknowledged_after_period).
test(received_before_commencement_cites_reg_3_and_reg_7) :-
    uk_duaa_complaints_to_controllers_assess(acknowledgement_received_day_before_commencement, uk_duaa_complaints_to_controllers_verdict(complaint_received_before_19_june_2026, [cite(uk_si_2026_82_reg_3), cite(uk_si_2026_82_reg_3_a), cite(uk_si_2026_82_reg_7)])).
test(not_a_complaint_for_acknowledgement_cites_section_164a_1_and_3) :-
    uk_duaa_complaints_to_controllers_assess(acknowledgement_not_a_complaint, uk_duaa_complaints_to_controllers_verdict(not_a_complaint_under_section_164a, [cite(uk_dpa_2018_s_164a_1), cite(uk_dpa_2018_s_164a_3)])).
test(response_met_cites_section_164a_4_and_5) :-
    uk_duaa_complaints_to_controllers_assess(response_all_parts_met, uk_duaa_complaints_to_controllers_verdict(duty_met, [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_a), cite(uk_dpa_2018_s_164a_5), cite(uk_dpa_2018_s_164a_5_a), cite(uk_dpa_2018_s_164a_5_b), cite(uk_si_2026_82_reg_7)])).
test(response_with_every_part_failed_answers_once) :-
    findall(Verdict, uk_duaa_complaints_to_controllers_assess(response_every_part_failed, Verdict), Verdicts),
    length(Verdicts, 1).
test(not_a_complaint_for_response_cites_section_164a_1_and_4) :-
    uk_duaa_complaints_to_controllers_assess(response_not_a_complaint, uk_duaa_complaints_to_controllers_verdict(not_a_complaint_under_section_164a, [cite(uk_dpa_2018_s_164a_1), cite(uk_dpa_2018_s_164a_4)])).
test(outcome_not_informed_cites_section_164a_4_b) :-
    uk_duaa_complaints_to_controllers_assess(outcome_not_informed, uk_duaa_complaints_to_controllers_verdict(duty_not_met, [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_b), cite(uk_si_2026_82_reg_7)])).
test(a_not_final_answer_has_no_citations) :-
    uk_duaa_complaints_to_controllers_assess(outcome_unsure, uk_duaa_complaints_to_controllers_verdict(_, [])).
test(every_final_atom_is_in_the_status_vocabulary) :-
    uk_duaa_complaints_to_controllers_status_values(StatusValues),
    uk_duaa_complaints_to_controllers_assess(acknowledgement_pending_day_after_last_day, uk_duaa_complaints_to_controllers_verdict(Status, _)),
    member(Status, StatusValues).
test(facilitation_query_has_exactly_one_solution) :-
    findall(Result - Citations, facilitation_duty_status([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, false)], Result, Citations), Solutions),
    Solutions == [duty_not_met - [cite(uk_dpa_2018_s_164a_2)]].
test(acknowledgement_query_for_the_last_year_of_range) :-
    findall(Result, acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2199, 12, 31), not_acknowledged, date(2199, 12, 31), Result, _), Solutions),
    Solutions == [acknowledgement_period_running].
test(acknowledgement_query_a_year_outside_the_range_is_wrong_type) :-
    acknowledgement_status([], date(2200, 1, 1), not_acknowledged, date(2200, 1, 2), input_problems([wrong_type(receipt_date), wrong_type(assessment_date)]), []).
test(response_query_first_unsure_is_referred) :-
    response_steps_status([attribute(complaint_received_under_section_164a, true), attribute(enquiries_made_to_extent_appropriate, unsure), attribute(complainant_informed_about_progress, true), attribute(appropriate_response_steps_taken_without_undue_delay, true)], date(2026, 7, 1), needs_legal_review(open_textured(enquiries_made_to_extent_appropriate, cite(uk_dpa_2018_s_164a_5_a)), [inputs_relied_on([enquiries_made_to_extent_appropriate - unsure, complainant_informed_about_progress - true, appropriate_response_steps_taken_without_undue_delay - true])]), []).
test(outcome_query_has_exactly_one_solution) :-
    findall(Result, outcome_information_status([attribute(complaint_received_under_section_164a, true), attribute(complainant_informed_of_outcome_without_undue_delay, true)], date(2026, 6, 19), Result, _), Solutions),
    Solutions == [duty_met].
test(outcome_query_a_wrong_receipt_follows_the_profile_problems) :-
    outcome_information_status([attribute(is_a_controller, maybe)], date(2027, 2, 29), input_problems([wrong_type(is_a_controller), wrong_type(receipt_date)]), []).
test(facilitation_ignores_complaint_keys) :-
    facilitation_duty_status([attribute(is_a_controller, true), attribute(steps_taken_to_facilitate_complaints, true), attribute(complainant_informed_of_outcome_without_undue_delay, false), attribute(complaint_received_under_section_164a, false)], duty_met, _).
test(outcome_ignores_the_controller_key) :-
    outcome_information_status([attribute(is_a_controller, false), attribute(complaint_received_under_section_164a, true), attribute(complainant_informed_of_outcome_without_undue_delay, true), attribute(enquiries_made_to_extent_appropriate, false)], date(2026, 6, 19), duty_met, _).
test(acknowledgement_ignores_the_judgement_keys) :-
    acknowledgement_status([attribute(complaint_received_under_section_164a, true), attribute(appropriate_response_steps_taken_without_undue_delay, false)], date(2026, 6, 19), date(2026, 7, 18), date(2026, 7, 20), acknowledged_within_period, _).
test(input_check_well_formed_profile) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(is_a_controller, true), attribute(complainant_informed_about_progress, unsure)], []).
test(input_check_names_duplicates_and_unknown_keys) :-
    findall(Problems, uk_duaa_complaints_to_controllers_input_problems([attribute(is_a_controller, true), attribute(is_a_controller, false), attribute(colour, red)], Problems), Solutions),
    Solutions == [[duplicate_key(is_a_controller), unknown_key(colour)]].
test(input_check_a_string_profile_is_wrong_type) :-
    uk_duaa_complaints_to_controllers_input_problems("profile", [wrong_type(profile)]).
test(checklist_items_of_a_met_response_are_met_and_cited) :-
    uk_duaa_complaints_to_controllers_profile_for(response_all_parts_met, Question),
    uk_duaa_complaints_to_controllers_checklist(Question, Items),
    Items = [_|_],
    maplist(met_cited_item, Items).
test(checklist_items_of_an_acknowledgement_are_cited) :-
    uk_duaa_complaints_to_controllers_profile_for(acknowledgement_day_after_last_day, Question),
    uk_duaa_complaints_to_controllers_checklist(Question, Items),
    maplist(cited_item, Items),
    member(item(acknowledgement_of_receipt, unmet(acknowledged_after_period), cite(uk_dpa_2018_s_164a_3)), Items).
test(what_if_informing_the_complainant_meets_the_outcome_duty) :-
    uk_duaa_complaints_to_controllers_profile_for(outcome_not_informed, Question),
    uk_duaa_complaints_to_controllers_what_if(Question, complainant_informed_of_outcome_without_undue_delay, true, duty_met).
test(what_if_assessing_one_day_later_expires_the_period) :-
    uk_duaa_complaints_to_controllers_profile_for(acknowledgement_pending_on_last_day, Question),
    uk_duaa_complaints_to_controllers_what_if(Question, assessment_date, date(2026, 7, 19), acknowledgement_period_expired).
test(decide_reads_a_question_term_once) :-
    findall(Verdict, decide_uk_duaa_complaints_to_controllers(outcome_information([], date(2026, 6, 18)), Verdict), Verdicts),
    Verdicts == [uk_duaa_complaints_to_controllers_verdict(complaint_received_before_19_june_2026, [cite(uk_si_2026_82_reg_3), cite(uk_si_2026_82_reg_3_a), cite(uk_si_2026_82_reg_7)])].

test(facilitation_met_is_not_duty_not_met, fail) :-
    uk_duaa_complaints_to_controllers_assess(facilitation_controller_taking_steps, uk_duaa_complaints_to_controllers_verdict(duty_not_met, _)).
test(acknowledgement_on_the_last_day_is_not_late, fail) :-
    uk_duaa_complaints_to_controllers_assess(acknowledgement_on_last_day, uk_duaa_complaints_to_controllers_verdict(acknowledged_after_period, _)).
test(input_check_well_formed_is_not_a_problem, fail) :-
    uk_duaa_complaints_to_controllers_input_problems([attribute(is_a_controller, true)], [_|_]).

cp_test_names([every_subject_has_one_expected_result, every_subject_resolves_to_exactly_its_expected_result, every_near_miss_control_gets_a_different_verdict, every_subject_has_a_non_empty_checklist, every_subject_is_resolvable, facilitation_met_cites_section_164a_2, not_a_controller_cites_section_164a_2, acknowledgement_on_the_last_day_cites_the_period_and_reg_7, acknowledgement_the_day_after_is_late, received_before_commencement_cites_reg_3_and_reg_7, not_a_complaint_for_acknowledgement_cites_section_164a_1_and_3, response_met_cites_section_164a_4_and_5, response_with_every_part_failed_answers_once, not_a_complaint_for_response_cites_section_164a_1_and_4, outcome_not_informed_cites_section_164a_4_b, a_not_final_answer_has_no_citations, every_final_atom_is_in_the_status_vocabulary, facilitation_query_has_exactly_one_solution, acknowledgement_query_for_the_last_year_of_range, acknowledgement_query_a_year_outside_the_range_is_wrong_type, response_query_first_unsure_is_referred, outcome_query_has_exactly_one_solution, outcome_query_a_wrong_receipt_follows_the_profile_problems, facilitation_ignores_complaint_keys, outcome_ignores_the_controller_key, acknowledgement_ignores_the_judgement_keys, input_check_well_formed_profile, input_check_names_duplicates_and_unknown_keys, input_check_a_string_profile_is_wrong_type, checklist_items_of_a_met_response_are_met_and_cited, checklist_items_of_an_acknowledgement_are_cited, what_if_informing_the_complainant_meets_the_outcome_duty, what_if_assessing_one_day_later_expires_the_period, decide_reads_a_question_term_once]).
cp_test_fail_names([facilitation_met_is_not_duty_not_met, acknowledgement_on_the_last_day_is_not_late, input_check_well_formed_is_not_a_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
