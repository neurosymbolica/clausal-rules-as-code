% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__ind_dpdp_breach_intimation_dpdp_breach_intimation, [decide_dpdp_breach_intimation/2, dpdp_breach_intimation_status/2, data_principal_intimation/3, board_intimation/3, board_report_period_end/2, intimation_contents/2]).
:- use_module(m__ind_dpdp_breach_intimation_fixtures, [dpdp_breach_intimation_subject/1, dpdp_breach_intimation_profile_for/2]).

expected_status(rule_seven_first_day_seventy_two_hours, intimation_required).
expected_status(rule_seven_day_before_manner_not_prescribed, intimation_required_manner_not_prescribed).
expected_status(longer_period_allowed, intimation_required).
expected_status(longer_period_refused, intimation_required).
expected_status(section_8_6_not_in_force, intimation_not_in_force).
expected_status(not_data_fiduciary, intimation_not_required).
expected_status(not_personal_data_breach, intimation_not_required).
expected_status(section_8_6_key_missing, indeterminate([section_8_6_in_force_when_aware])).
expected_status(fiduciary_key_missing, indeterminate([acts_as_data_fiduciary])).
expected_status(breach_key_missing, indeterminate([is_personal_data_breach])).
expected_status(aware_date_key_missing, indeterminate([became_aware_date])).
expected_status(longer_period_key_missing_rule_seven_in_force, indeterminate([board_allowed_longer_period])).
expected_status(longer_period_key_missing_before_rule_seven, intimation_required_manner_not_prescribed).
expected_status(fiduciary_unsure, needs_legal_review(open_textured(acts_as_data_fiduciary, cite(in_dpdp_act_2023_s_2_i)), [inputs_relied_on([acts_as_data_fiduciary - unsure, is_personal_data_breach - true])])).
expected_status(breach_unsure, needs_legal_review(open_textured(is_personal_data_breach, cite(in_dpdp_act_2023_s_2_u)), [inputs_relied_on([acts_as_data_fiduciary - true, is_personal_data_breach - unsure])])).
expected_status(unknown_key_profile, input_problems([unknown_key(severity)])).
expected_status(crisp_key_given_unsure, input_problems([wrong_type(board_allowed_longer_period)])).
expected_status(duplicate_section_key, input_problems([duplicate_key(section_8_6_in_force_when_aware)])).

status_answers(Subject, Statuses) :-
    dpdp_breach_intimation_profile_for(Subject, Profile),
    findall(Status, dpdp_breach_intimation_status(Profile, Status), Statuses).

principal_answers(Subject, Answers) :-
    dpdp_breach_intimation_profile_for(Subject, Profile),
    findall(Result - SortedCitations, (data_principal_intimation(Profile, Result, Citations), clausal_msort(Citations, SortedCitations)), Answers).

board_answers(Subject, Answers) :-
    dpdp_breach_intimation_profile_for(Subject, Profile),
    findall(Result - SortedCitations, (board_intimation(Profile, Result, Citations), clausal_msort(Citations, SortedCitations)), Answers).

test(every_subject_has_an_expected_status) :-
    findall(Subject, dpdp_breach_intimation_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    Subjects == ExpectedSubjects.
test(every_subject_yields_its_expected_status_once) :-
    findall(Subject - [Expected], expected_status(Subject, Expected), ExpectedRows),
    findall(Subject - Statuses, (expected_status(Subject, _), status_answers(Subject, Statuses)), ActualRows),
    ActualRows == ExpectedRows.
test(the_verdict_carries_a_citation) :-
    dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile),
    decide_dpdp_breach_intimation(Profile, dpdp_breach_intimation_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_required_verdict_carries_the_union_of_citations) :-
    dpdp_breach_intimation_profile_for(longer_period_allowed, Profile),
    findall(Citations, decide_dpdp_breach_intimation(Profile, dpdp_breach_intimation_verdict(intimation_required, Citations)), [Citations]),
    clausal_msort(Citations, SortedCitations),
    SortedCitations == [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_1), cite(in_dpdp_rules_2025_r_7_2_a), cite(in_dpdp_rules_2025_r_7_2_b)].
test(a_status_verdict_carries_no_citation) :-
    dpdp_breach_intimation_profile_for(fiduciary_key_missing, Profile),
    decide_dpdp_breach_intimation(Profile, dpdp_breach_intimation_verdict(indeterminate([acts_as_data_fiduciary]), [])).
test(principal_on_the_first_day_of_rule_seven) :-
    principal_answers(rule_seven_first_day_seventy_two_hours, Answers),
    Answers == [required - [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_1)]].
test(principal_on_the_day_before_rule_seven) :-
    principal_answers(rule_seven_day_before_manner_not_prescribed, Answers),
    Answers == [required_manner_not_prescribed - [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_1_4)]].
test(principal_not_in_force) :-
    principal_answers(section_8_6_not_in_force, Answers),
    Answers == [not_in_force - [cite(in_dpdp_act_2023_s_8_6)]].
test(principal_not_data_fiduciary) :-
    principal_answers(not_data_fiduciary, Answers),
    Answers == [not_required - [cite(in_dpdp_act_2023_s_2_i), cite(in_dpdp_act_2023_s_8_6)]].
test(principal_not_personal_data_breach) :-
    principal_answers(not_personal_data_breach, Answers),
    Answers == [not_required - [cite(in_dpdp_act_2023_s_2_u), cite(in_dpdp_act_2023_s_8_6)]].
test(principal_never_reads_the_longer_period) :-
    principal_answers(longer_period_key_missing_rule_seven_in_force, Answers),
    Answers == [required - [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_1)]].
test(principal_missing_aware_date) :-
    principal_answers(aware_date_key_missing, Answers),
    Answers == [indeterminate([became_aware_date]) - []].
test(principal_refers_an_unsure_breach) :-
    principal_answers(breach_unsure, Answers),
    Answers == [needs_legal_review(open_textured(is_personal_data_breach, cite(in_dpdp_act_2023_s_2_u)), [inputs_relied_on([acts_as_data_fiduciary - true, is_personal_data_breach - unsure])]) - []].
test(board_seventy_two_hours_on_the_first_day) :-
    board_answers(rule_seven_first_day_seventy_two_hours, Answers),
    Answers == [required_report_within_seventy_two_hours - [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_2_a), cite(in_dpdp_rules_2025_r_7_2_b)]].
test(board_longer_period_allowed) :-
    board_answers(longer_period_allowed, Answers),
    Answers == [required_report_within_longer_period_allowed - [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_7_2_a), cite(in_dpdp_rules_2025_r_7_2_b)]].
test(board_names_the_longer_period_with_rule_seven_in_force) :-
    board_answers(longer_period_key_missing_rule_seven_in_force, Answers),
    Answers == [indeterminate([board_allowed_longer_period]) - []].
test(board_does_not_need_the_longer_period_before_rule_seven) :-
    board_answers(longer_period_key_missing_before_rule_seven, Answers),
    Answers == [required_manner_not_prescribed - [cite(in_dpdp_act_2023_s_8_6), cite(in_dpdp_rules_2025_r_1_4)]].
test(board_refers_an_unsure_fiduciary) :-
    board_answers(fiduciary_unsure, Answers),
    Answers == [needs_legal_review(open_textured(acts_as_data_fiduciary, cite(in_dpdp_act_2023_s_2_i)), [inputs_relied_on([acts_as_data_fiduciary - unsure, is_personal_data_breach - true])]) - []].
test(board_duplicate_key) :-
    board_answers(duplicate_section_key, Answers),
    Answers == [input_problems([duplicate_key(section_8_6_in_force_when_aware)]) - []].
test(period_end_on_the_first_day_of_rule_seven) :-
    findall(End, board_report_period_end(date(2027, 5, 13), End), Ends),
    Ends == [date(2027, 5, 16)].
test(period_end_carries_into_march_in_a_common_year) :-
    findall(End, board_report_period_end(date(2027, 2, 26), End), Ends),
    Ends == [date(2027, 3, 1)].
test(period_end_stops_on_the_leap_day) :-
    findall(End, board_report_period_end(date(2028, 2, 26), End), Ends),
    Ends == [date(2028, 2, 29)].
test(period_end_in_a_century_common_year) :-
    findall(End, board_report_period_end(date(2100, 2, 27), End), Ends),
    Ends == [date(2100, 3, 2)].
test(period_end_crosses_the_year) :-
    findall(End, board_report_period_end(date(2027, 12, 31), End), Ends),
    Ends == [date(2028, 1, 3)].
test(period_end_of_a_false_day) :-
    findall(End, board_report_period_end(date(2027, 4, 31), End), Ends),
    Ends == [input_problems([wrong_type(aware_date)])].
test(data_principal_contents) :-
    findall(Items, intimation_contents(data_principal, Items), Answers),
    Answers == [[content_item(breach_description_nature_extent_timing, cite(in_dpdp_rules_2025_r_7_1_a)), content_item(likely_consequences_for_data_principal, cite(in_dpdp_rules_2025_r_7_1_b)), content_item(mitigation_measures_implemented_or_being_implemented, cite(in_dpdp_rules_2025_r_7_1_c)), content_item(safety_measures_data_principal_may_take, cite(in_dpdp_rules_2025_r_7_1_d)), content_item(business_contact_for_queries, cite(in_dpdp_rules_2025_r_7_1_e))]].
test(board_initial_contents) :-
    findall(Items, intimation_contents(board_initial, Items), Answers),
    Answers == [[content_item(breach_description_nature_extent_timing_location_likely_impact, cite(in_dpdp_rules_2025_r_7_2_a))]].
test(board_report_contents) :-
    findall(Items, intimation_contents(board_report, Items), Answers),
    Answers == [[content_item(updated_detailed_description, cite(in_dpdp_rules_2025_r_7_2_b_i)), content_item(facts_events_circumstances_and_reasons, cite(in_dpdp_rules_2025_r_7_2_b_ii)), content_item(mitigation_measures_implemented_or_proposed, cite(in_dpdp_rules_2025_r_7_2_b_iii)), content_item(findings_on_person_who_caused_breach, cite(in_dpdp_rules_2025_r_7_2_b_iv)), content_item(remedial_measures_to_prevent_recurrence, cite(in_dpdp_rules_2025_r_7_2_b_v)), content_item(report_on_data_principal_intimations, cite(in_dpdp_rules_2025_r_7_2_b_vi))]].
test(topics_enumerate_in_order) :-
    findall(Topic, intimation_contents(Topic, _), Topics),
    Topics == [data_principal, board_initial, board_report].

cp_test_names([every_subject_has_an_expected_status, every_subject_yields_its_expected_status_once, the_verdict_carries_a_citation, the_required_verdict_carries_the_union_of_citations, a_status_verdict_carries_no_citation, principal_on_the_first_day_of_rule_seven, principal_on_the_day_before_rule_seven, principal_not_in_force, principal_not_data_fiduciary, principal_not_personal_data_breach, principal_never_reads_the_longer_period, principal_missing_aware_date, principal_refers_an_unsure_breach, board_seventy_two_hours_on_the_first_day, board_longer_period_allowed, board_names_the_longer_period_with_rule_seven_in_force, board_does_not_need_the_longer_period_before_rule_seven, board_refers_an_unsure_fiduciary, board_duplicate_key, period_end_on_the_first_day_of_rule_seven, period_end_carries_into_march_in_a_common_year, period_end_stops_on_the_leap_day, period_end_in_a_century_common_year, period_end_crosses_the_year, period_end_of_a_false_day, data_principal_contents, board_initial_contents, board_report_contents, topics_enumerate_in_order]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
