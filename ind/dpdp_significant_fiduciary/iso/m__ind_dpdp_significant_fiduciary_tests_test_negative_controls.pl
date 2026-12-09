% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_significant_fiduciary_dpdp_significant_fiduciary, [dpdp_significant_fiduciary_status/2, dpdp_significant_fiduciary_status_values/1, duty_status/4, assessment_period/3]).
:- use_module(m__ind_dpdp_significant_fiduciary_fixtures, [dpdp_significant_fiduciary_profile_for/2]).

result_of(Subject, Duty, Result) :-
    dpdp_significant_fiduciary_profile_for(Subject, Profile),
    duty_status(Duty, Profile, Result, _).

test(the_status_table_has_a_near_miss_atom) :-
    dpdp_significant_fiduciary_status_values(StatusValues),
    StatusValues = [_, _|_].
test(facade_designated_is_subject) :-
    dpdp_significant_fiduciary_profile_for(designated_after_rule_13, Profile),
    dpdp_significant_fiduciary_status(Profile, subject_to_additional_obligations).
test(facade_not_designated_is_not_subject) :-
    dpdp_significant_fiduciary_profile_for(not_designated, Profile),
    dpdp_significant_fiduciary_status(Profile, not_subject_to_additional_obligations).
test(act_required_when_designated) :-
    result_of(designated_after_rule_13, data_protection_officer, required).
test(act_not_required_when_not_designated) :-
    result_of(not_designated, data_protection_officer, not_required).
test(not_in_force_when_section_10_off) :-
    result_of(section_10_not_in_force, independent_data_auditor, not_in_force).
test(periodic_twelve_monthly_on_13_may_2027) :-
    result_of(designated_on_rule_13_first_day, periodic_audit, required_once_every_twelve_months).
test(periodic_no_period_on_12_may_2027) :-
    result_of(designated_day_before_rule_13, periodic_audit, required_period_not_prescribed).
test(report_required_on_13_may_2027) :-
    result_of(designated_on_rule_13_first_day, report_to_board, required).
test(report_not_in_force_on_12_may_2027) :-
    result_of(designated_day_before_rule_13, report_to_board, not_in_force).
test(localisation_required_with_specified_data) :-
    result_of(designated_after_rule_13, specified_data_kept_in_india, required).
test(localisation_not_required_without_specified_data) :-
    result_of(no_specified_data, specified_data_kept_in_india, not_required).
test(no_specified_data_still_owes_the_report) :-
    result_of(no_specified_data, report_to_board, required).
test(unsure_goes_to_a_lawyer) :-
    result_of(designation_unsure, data_protection_officer, needs_legal_review(_, _)).
test(unsure_with_specification_missing_names_it) :-
    result_of(designation_unsure_specification_missing, specified_data_kept_in_india, indeterminate([processes_specified_personal_data])).
test(unsure_with_specification_present_is_referred) :-
    result_of(designation_unsure, specified_data_kept_in_india, needs_legal_review(_, _)).
test(missing_section_10_is_named) :-
    result_of(section_10_missing, periodic_audit, indeterminate([section_10_in_force_on_reference_date])).
test(bad_types_give_input_problems) :-
    result_of(bad_types, report_to_board, input_problems(_)).
test(before_notification_the_day_before) :-
    assessment_period(date(2028, 1, 10), date(2028, 1, 9), before_notification).
test(on_the_notification_day_is_a_period) :-
    assessment_period(date(2028, 1, 10), date(2028, 1, 10), twelve_month_period(_, _)).

test(facade_not_designated_is_never_subject, fail) :-
    dpdp_significant_fiduciary_profile_for(not_designated, Profile),
    dpdp_significant_fiduciary_status(Profile, subject_to_additional_obligations).
test(act_not_designated_is_not_required_only, fail) :-
    result_of(not_designated, data_protection_officer, required).
test(in_force_section_10_is_not_not_in_force, fail) :-
    result_of(designated_after_rule_13, independent_data_auditor, not_in_force).
test(periodic_12_may_is_not_twelve_monthly, fail) :-
    result_of(designated_day_before_rule_13, periodic_audit, required_once_every_twelve_months).
test(periodic_13_may_has_a_period, fail) :-
    result_of(designated_on_rule_13_first_day, periodic_impact_assessment, required_period_not_prescribed).
test(report_12_may_is_not_required, fail) :-
    result_of(designated_day_before_rule_13, report_to_board, required).
test(due_diligence_13_may_is_in_force, fail) :-
    result_of(designated_on_rule_13_first_day, algorithmic_due_diligence, not_in_force).
test(localisation_without_specified_data_is_not_required_only, fail) :-
    result_of(no_specified_data, specified_data_kept_in_india, required).
test(designated_does_not_go_to_a_lawyer, fail) :-
    result_of(designated_after_rule_13, data_protection_officer, needs_legal_review(_, _)).
test(unsure_with_specification_missing_is_not_referred, fail) :-
    result_of(designation_unsure_specification_missing, specified_data_kept_in_india, needs_legal_review(_, _)).
test(present_section_10_is_not_indeterminate, fail) :-
    result_of(designated_after_rule_13, periodic_audit, indeterminate(_)).
test(well_formed_gives_no_input_problems, fail) :-
    result_of(designated_after_rule_13, report_to_board, input_problems(_)).
test(the_notification_day_is_not_before_notification, fail) :-
    assessment_period(date(2028, 1, 10), date(2028, 1, 10), before_notification).

cp_test_names([the_status_table_has_a_near_miss_atom, facade_designated_is_subject, facade_not_designated_is_not_subject, act_required_when_designated, act_not_required_when_not_designated, not_in_force_when_section_10_off, periodic_twelve_monthly_on_13_may_2027, periodic_no_period_on_12_may_2027, report_required_on_13_may_2027, report_not_in_force_on_12_may_2027, localisation_required_with_specified_data, localisation_not_required_without_specified_data, no_specified_data_still_owes_the_report, unsure_goes_to_a_lawyer, unsure_with_specification_missing_names_it, unsure_with_specification_present_is_referred, missing_section_10_is_named, bad_types_give_input_problems, before_notification_the_day_before, on_the_notification_day_is_a_period]).
cp_test_fail_names([facade_not_designated_is_never_subject, act_not_designated_is_not_required_only, in_force_section_10_is_not_not_in_force, periodic_12_may_is_not_twelve_monthly, periodic_13_may_has_a_period, report_12_may_is_not_required, due_diligence_13_may_is_in_force, localisation_without_specified_data_is_not_required_only, designated_does_not_go_to_a_lawyer, unsure_with_specification_missing_is_not_referred, present_section_10_is_not_indeterminate, well_formed_gives_no_input_problems, the_notification_day_is_not_before_notification]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
