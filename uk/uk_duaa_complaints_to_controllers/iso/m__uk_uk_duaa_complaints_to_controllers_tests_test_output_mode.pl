% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_uk_duaa_complaints_to_controllers, [decide_uk_duaa_complaints_to_controllers/2, uk_duaa_complaints_to_controllers_status/2, acknowledgement_status/6, response_steps_status/4]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_fixtures, [uk_duaa_complaints_to_controllers_subject/1, uk_duaa_complaints_to_controllers_profile_for/2]).

citation_group(open_answer, []).
citation_group(facilitation, [cite(uk_dpa_2018_s_164a_2)]).
citation_group(commencement, [cite(uk_si_2026_82_reg_3), cite(uk_si_2026_82_reg_3_a), cite(uk_si_2026_82_reg_7)]).
citation_group(acknowledgement_period, [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)]).
citation_group(acknowledgement_not_a_complaint, [cite(uk_dpa_2018_s_164a_1), cite(uk_dpa_2018_s_164a_3)]).
citation_group(response, [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_a), cite(uk_dpa_2018_s_164a_5), cite(uk_dpa_2018_s_164a_5_a), cite(uk_dpa_2018_s_164a_5_b), cite(uk_si_2026_82_reg_7)]).
citation_group(not_a_complaint, [cite(uk_dpa_2018_s_164a_1), cite(uk_dpa_2018_s_164a_4)]).
citation_group(outcome, [cite(uk_dpa_2018_s_164a_4), cite(uk_dpa_2018_s_164a_4_b), cite(uk_si_2026_82_reg_7)]).

expected(facilitation_controller_taking_steps, duty_met, facilitation).
expected(facilitation_controller_not_taking_steps, duty_not_met, facilitation).
expected(facilitation_person_not_a_controller, not_a_controller, facilitation).
expected(facilitation_steps_unsure, needs_legal_review(open_textured(steps_taken_to_facilitate_complaints, cite(uk_dpa_2018_s_164a_2)), [inputs_relied_on([steps_taken_to_facilitate_complaints - unsure])]), open_answer).
expected(facilitation_controller_unstated, indeterminate([is_a_controller]), open_answer).
expected(facilitation_duplicate_controller_key, input_problems([duplicate_key(is_a_controller)]), open_answer).
expected(acknowledgement_on_last_day, acknowledged_within_period, acknowledgement_period).
expected(acknowledgement_day_after_last_day, acknowledged_after_period, acknowledgement_period).
expected(acknowledgement_pending_on_last_day, acknowledgement_period_running, acknowledgement_period).
expected(acknowledgement_pending_day_after_last_day, acknowledgement_period_expired, acknowledgement_period).
expected(acknowledgement_received_day_before_commencement, complaint_received_before_19_june_2026, commencement).
expected(acknowledgement_received_on_commencement_day_complaint_unstated, indeterminate([complaint_received_under_section_164a]), open_answer).
expected(acknowledgement_not_a_complaint, not_a_complaint_under_section_164a, acknowledgement_not_a_complaint).
expected(acknowledgement_year_end_on_last_day, acknowledged_within_period, acknowledgement_period).
expected(acknowledgement_year_end_day_after_last_day, acknowledged_after_period, acknowledgement_period).
expected(acknowledgement_leap_february_on_last_day, acknowledged_within_period, acknowledgement_period).
expected(acknowledgement_leap_february_day_after_last_day, acknowledged_after_period, acknowledgement_period).
expected(acknowledgement_common_february_on_last_day, acknowledged_within_period, acknowledgement_period).
expected(acknowledgement_common_february_day_after_last_day, acknowledged_after_period, acknowledgement_period).
expected(acknowledgement_last_year_of_range_pending, acknowledgement_period_running, acknowledgement_period).
expected(acknowledgement_earlier_than_receipt, input_problems([wrong_type(acknowledgement)]), open_answer).
expected(acknowledgement_same_day_as_receipt, acknowledged_within_period, acknowledgement_period).
expected(assessment_earlier_than_receipt, input_problems([wrong_type(assessment_date)]), open_answer).
expected(assessment_same_day_as_receipt, acknowledgement_period_running, acknowledgement_period).
expected(acknowledgement_later_than_assessment, input_problems([wrong_type(acknowledgement)]), open_answer).
expected(acknowledgement_same_day_as_assessment, acknowledged_within_period, acknowledgement_period).
expected(receipt_on_a_missing_leap_day, input_problems([wrong_type(receipt_date)]), open_answer).
expected(receipt_on_a_real_leap_day, acknowledgement_period_running, acknowledgement_period).
expected(response_all_parts_met, duty_met, response).
expected(response_progress_not_given, duty_not_met, response).
expected(response_every_part_failed, duty_not_met, response).
expected(response_received_day_before_commencement, complaint_received_before_19_june_2026, commencement).
expected(response_not_a_complaint, not_a_complaint_under_section_164a, not_a_complaint).
expected(response_complaint_unstated, indeterminate([complaint_received_under_section_164a]), open_answer).
expected(response_progress_unstated_behind_unsure, indeterminate([complainant_informed_about_progress]), open_answer).
expected(response_progress_unsure, needs_legal_review(open_textured(complainant_informed_about_progress, cite(uk_dpa_2018_s_164a_5_b)), [inputs_relied_on([enquiries_made_to_extent_appropriate - true, complainant_informed_about_progress - unsure, appropriate_response_steps_taken_without_undue_delay - unsure])]), open_answer).
expected(outcome_informed, duty_met, outcome).
expected(outcome_not_informed, duty_not_met, outcome).
expected(outcome_unsure, needs_legal_review(open_textured(complainant_informed_of_outcome_without_undue_delay, cite(uk_dpa_2018_s_164a_4_b)), [inputs_relied_on([complainant_informed_of_outcome_without_undue_delay - unsure])]), open_answer).
expected(outcome_unstated, indeterminate([complainant_informed_of_outcome_without_undue_delay]), open_answer).
expected(outcome_received_day_before_commencement, complaint_received_before_19_june_2026, commencement).
expected(outcome_not_a_complaint, not_a_complaint_under_section_164a, not_a_complaint).

subject_reads_out_its_answer(Subject) :-
    expected(Subject, ExpectedResult, Group),
    citation_group(Group, ExpectedCitations),
    uk_duaa_complaints_to_controllers_profile_for(Subject, Question),
    findall(answer(Result, Citations), decide_uk_duaa_complaints_to_controllers(Question, uk_duaa_complaints_to_controllers_verdict(Result, Citations)), Answers),
    Answers == [answer(ExpectedResult, ExpectedCitations)].

test(every_subject_has_an_expected_answer) :-
    findall(Subject, uk_duaa_complaints_to_controllers_subject(Subject), Subjects),
    findall(Subject, expected(Subject, _, _), ExpectedSubjects),
    clausal_msort(Subjects, SortedSubjects),
    clausal_msort(ExpectedSubjects, SortedSubjects).
test(every_subject_reads_out_exactly_its_answer) :-
    findall(Subject, expected(Subject, _, _), Subjects),
    maplist(subject_reads_out_its_answer, Subjects).
test(a_bare_profile_is_read_as_the_facilitation_question) :-
    findall(Verdict, decide_uk_duaa_complaints_to_controllers([attribute(is_a_controller, false)], Verdict), Verdicts),
    Verdicts == [uk_duaa_complaints_to_controllers_verdict(not_a_controller, [cite(uk_dpa_2018_s_164a_2)])].
test(the_status_projection_reads_out_one_status) :-
    findall(Status, uk_duaa_complaints_to_controllers_status(outcome_information([attribute(complaint_received_under_section_164a, true), attribute(complainant_informed_of_outcome_without_undue_delay, false)], date(2026, 6, 19)), Status), Statuses),
    Statuses == [duty_not_met].
test(the_acknowledgement_query_reads_out_one_answer) :-
    findall(Result - Citations, acknowledgement_status([attribute(complaint_received_under_section_164a, true)], date(2027, 2, 10), not_acknowledged, date(2027, 3, 12), Result, Citations), Answers),
    Answers == [acknowledgement_period_expired - [cite(uk_dpa_2018_s_164a_3), cite(uk_si_2026_82_reg_7)]].
test(a_false_judgement_decides_before_an_absent_one) :-
    findall(Result, response_steps_status([attribute(complaint_received_under_section_164a, true), attribute(appropriate_response_steps_taken_without_undue_delay, false)], date(2026, 9, 1), Result, _), Results),
    Results == [duty_not_met].

cp_test_names([every_subject_has_an_expected_answer, every_subject_reads_out_exactly_its_answer, a_bare_profile_is_read_as_the_facilitation_question, the_status_projection_reads_out_one_status, the_acknowledgement_query_reads_out_one_answer, a_false_judgement_decides_before_an_absent_one]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
