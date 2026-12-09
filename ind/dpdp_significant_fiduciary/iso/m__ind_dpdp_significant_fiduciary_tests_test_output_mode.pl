% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_significant_fiduciary_dpdp_significant_fiduciary, [decide_dpdp_significant_fiduciary/2, dpdp_significant_fiduciary_status/2, duty_status/4, assessment_period/3, duty_contents/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_fixtures, [dpdp_significant_fiduciary_profile_for/2]).

fixture_duty_answers(Subject, Duty, Answers) :-
    dpdp_significant_fiduciary_profile_for(Subject, Profile),
    findall(Result - Citations, duty_status(Duty, Profile, Result, Citations), Answers).

fixture_statuses(Subject, Statuses) :-
    dpdp_significant_fiduciary_profile_for(Subject, Profile),
    findall(Status, dpdp_significant_fiduciary_status(Profile, Status), Statuses).

test(the_baseline_profile_yields_exactly_one_status) :-
    fixture_statuses(designated_after_rule_13, Statuses),
    Statuses == [subject_to_additional_obligations].
test(the_verdict_carries_its_citations) :-
    dpdp_significant_fiduciary_profile_for(designated_after_rule_13, Profile),
    findall(Verdict, decide_dpdp_significant_fiduciary(Profile, Verdict), Verdicts),
    Verdicts == [dpdp_significant_fiduciary_verdict(subject_to_additional_obligations, [cite(in_dpdp_act_2023_s_10_2_a), cite(in_dpdp_act_2023_s_2_l)])].
test(not_designated_verdict) :-
    dpdp_significant_fiduciary_profile_for(not_designated, Profile),
    findall(Verdict, decide_dpdp_significant_fiduciary(Profile, Verdict), Verdicts),
    Verdicts == [dpdp_significant_fiduciary_verdict(not_subject_to_additional_obligations, [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z)])].
test(section_10_not_in_force_status) :-
    fixture_statuses(section_10_not_in_force, Statuses),
    Statuses == [not_subject_to_additional_obligations].
test(empty_profile_status) :-
    fixture_statuses(empty_profile, Statuses),
    Statuses == [indeterminate([section_10_in_force_on_reference_date])].
test(duplicate_and_unknown_status) :-
    fixture_statuses(duplicate_and_unknown, Statuses),
    Statuses == [input_problems([duplicate_key(section_10_in_force_on_reference_date), unknown_key(turnover_inr_paise)])].
test(periodic_on_the_first_day_of_rule_13) :-
    fixture_duty_answers(designated_on_rule_13_first_day, periodic_audit, Answers),
    Answers == [required_once_every_twelve_months - [cite(in_dpdp_act_2023_s_10_2_c_ii), cite(in_dpdp_rules_2025_r_13_1)]].
test(periodic_on_the_day_before_rule_13) :-
    fixture_duty_answers(designated_day_before_rule_13, periodic_impact_assessment, Answers),
    Answers == [required_period_not_prescribed - [cite(in_dpdp_act_2023_s_10_2_c_i), cite(in_dpdp_rules_2025_r_1_4)]].
test(report_on_the_first_day_of_rule_13) :-
    fixture_duty_answers(designated_on_rule_13_first_day, report_to_board, Answers),
    Answers == [required - [cite(in_dpdp_rules_2025_r_13_2)]].
test(report_on_the_day_before_rule_13) :-
    fixture_duty_answers(designated_day_before_rule_13, algorithmic_due_diligence, Answers),
    Answers == [not_in_force - [cite(in_dpdp_act_2023_s_10_2_c_iii), cite(in_dpdp_rules_2025_r_1_4)]].
test(localisation_required) :-
    fixture_duty_answers(designated_after_rule_13, specified_data_kept_in_india, Answers),
    Answers == [required - [cite(in_dpdp_rules_2025_r_13_4)]].
test(localisation_without_specified_data) :-
    fixture_duty_answers(no_specified_data, specified_data_kept_in_india, Answers),
    Answers == [not_required - [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z), cite(in_dpdp_rules_2025_r_13_4)]].
test(localisation_unsure_names_the_specification_first) :-
    fixture_duty_answers(designation_unsure_specification_missing, specified_data_kept_in_india, Answers),
    Answers == [indeterminate([processes_specified_personal_data]) - []].
test(report_unsure_goes_to_a_lawyer) :-
    fixture_duty_answers(designation_unsure, report_to_board, Answers),
    Answers == [needs_legal_review(open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)), [inputs_relied_on([is_significant_data_fiduciary - unsure])]) - []].
test(designation_missing_is_named) :-
    fixture_duty_answers(designation_missing, periodic_audit, Answers),
    Answers == [indeterminate([is_significant_data_fiduciary]) - []].
test(empty_profile_report_names_section_10) :-
    fixture_duty_answers(empty_profile, report_to_board, Answers),
    Answers == [indeterminate([section_10_in_force_on_reference_date]) - []].
test(bad_types_report_their_problems) :-
    fixture_duty_answers(bad_types, data_protection_officer, Answers),
    Answers == [input_problems([wrong_type(is_significant_data_fiduciary), wrong_type(reference_date)]) - []].
test(section_10_not_in_force_dpo) :-
    fixture_duty_answers(section_10_not_in_force, data_protection_officer, Answers),
    Answers == [not_in_force - [cite(in_dpdp_act_2023_s_10_2_a)]].
test(period_on_the_notification_day) :-
    findall(Period, assessment_period(date(2027, 6, 1), date(2027, 6, 1), Period), Periods),
    Periods == [twelve_month_period(date(2027, 6, 1), date(2028, 5, 31))].
test(period_on_a_clamped_anniversary) :-
    findall(Period, assessment_period(date(2028, 2, 29), date(2029, 2, 28), Period), Periods),
    Periods == [twelve_month_period(date(2029, 2, 28), date(2030, 2, 27))].
test(period_the_day_before_a_clamped_anniversary) :-
    findall(Period, assessment_period(date(2028, 2, 29), date(2029, 2, 27), Period), Periods),
    Periods == [twelve_month_period(date(2028, 2, 29), date(2029, 2, 27))].
test(period_before_notification) :-
    findall(Period, assessment_period(date(2028, 1, 10), date(2027, 12, 31), Period), Periods),
    Periods == [before_notification].
test(period_with_both_dates_wrong) :-
    findall(Period, assessment_period(date(2027, 13, 1), date(0, 1, 1), Period), Periods),
    Periods == [input_problems([wrong_type(notified_date), wrong_type(on_date)])].
test(duty_contents_of_the_data_protection_officer) :-
    findall(Items, duty_contents(data_protection_officer, Items), Answers),
    Answers == [[content_item(represents_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_2_a_i)), content_item(based_in_india, cite(in_dpdp_act_2023_s_10_2_a_ii)), content_item(individual_responsible_to_governing_body, cite(in_dpdp_act_2023_s_10_2_a_iii)), content_item(grievance_redressal_point_of_contact, cite(in_dpdp_act_2023_s_10_2_a_iv))]].
test(duty_contents_of_the_report) :-
    findall(Items, duty_contents(report_to_board, Items), Answers),
    Answers == [[content_item(significant_observations_of_assessment_and_audit, cite(in_dpdp_rules_2025_r_13_2))]].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_its_citations, not_designated_verdict, section_10_not_in_force_status, empty_profile_status, duplicate_and_unknown_status, periodic_on_the_first_day_of_rule_13, periodic_on_the_day_before_rule_13, report_on_the_first_day_of_rule_13, report_on_the_day_before_rule_13, localisation_required, localisation_without_specified_data, localisation_unsure_names_the_specification_first, report_unsure_goes_to_a_lawyer, designation_missing_is_named, empty_profile_report_names_section_10, bad_types_report_their_problems, section_10_not_in_force_dpo, period_on_the_notification_day, period_on_a_clamped_anniversary, period_the_day_before_a_clamped_anniversary, period_before_notification, period_with_both_dates_wrong, duty_contents_of_the_data_protection_officer, duty_contents_of_the_report]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
