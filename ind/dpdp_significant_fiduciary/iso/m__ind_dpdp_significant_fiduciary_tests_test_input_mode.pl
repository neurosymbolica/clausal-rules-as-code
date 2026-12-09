% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_significant_fiduciary_dpdp_significant_fiduciary, [dpdp_significant_fiduciary_status/2, duty_status/4, assessment_period/3, duty_contents/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_kernel, [dpdp_significant_fiduciary_input_problems/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_fixtures, [dpdp_significant_fiduciary_profile_for/2]).

test(status_subject_with_the_verdict_bound) :-
    dpdp_significant_fiduciary_profile_for(designated_after_rule_13, Profile),
    dpdp_significant_fiduciary_status(Profile, subject_to_additional_obligations).
test(status_not_subject_with_the_verdict_bound) :-
    dpdp_significant_fiduciary_profile_for(not_designated, Profile),
    dpdp_significant_fiduciary_status(Profile, not_subject_to_additional_obligations).
test(act_duty_bound_result_and_citations) :-
    dpdp_significant_fiduciary_profile_for(designated_after_rule_13, Profile),
    duty_status(independent_data_auditor, Profile, required, [cite(in_dpdp_act_2023_s_10_2_b)]).
test(periodic_duty_bound_before_rule_13) :-
    dpdp_significant_fiduciary_profile_for(designated_day_before_rule_13, Profile),
    duty_status(periodic_audit, Profile, required_period_not_prescribed, [cite(in_dpdp_act_2023_s_10_2_c_ii), cite(in_dpdp_rules_2025_r_1_4)]).
test(periodic_duty_bound_on_rule_13_day) :-
    dpdp_significant_fiduciary_profile_for(designated_on_rule_13_first_day, Profile),
    duty_status(periodic_impact_assessment, Profile, required_once_every_twelve_months, [cite(in_dpdp_act_2023_s_10_2_c_i), cite(in_dpdp_rules_2025_r_13_1)]).
test(rule_13_duty_bound_not_in_force) :-
    dpdp_significant_fiduciary_profile_for(designated_day_before_rule_13, Profile),
    duty_status(report_to_board, Profile, not_in_force, [cite(in_dpdp_act_2023_s_10_2_c_iii), cite(in_dpdp_rules_2025_r_1_4)]).
test(localisation_bound_not_required) :-
    dpdp_significant_fiduciary_profile_for(no_specified_data, Profile),
    duty_status(specified_data_kept_in_india, Profile, not_required, [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z), cite(in_dpdp_rules_2025_r_13_4)]).
test(referral_bound) :-
    dpdp_significant_fiduciary_profile_for(designation_unsure, Profile),
    duty_status(data_protection_officer, Profile, needs_legal_review(open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)), [inputs_relied_on([is_significant_data_fiduciary - unsure])]), []).
test(assessment_period_bound) :-
    assessment_period(date(2027, 6, 1), date(2028, 6, 1), twelve_month_period(date(2028, 6, 1), date(2029, 5, 31))).
test(duty_contents_bound) :-
    duty_contents(periodic_impact_assessment, [content_item(description_of_rights_and_purposes_of_processing, cite(in_dpdp_act_2023_s_10_2_c_i)), content_item(assessment_and_management_of_risk_to_rights, cite(in_dpdp_act_2023_s_10_2_c_i))]).
test(key_order_does_not_matter) :-
    findall(Result, duty_status(specified_data_kept_in_india, [attribute(processes_specified_personal_data, true), attribute(reference_date, date(2028, 1, 1)), attribute(is_significant_data_fiduciary, true), attribute(section_10_in_force_on_reference_date, true)], Result, _), Answers),
    Answers == [required].
test(a_number_key_is_unknown_as_given) :-
    dpdp_significant_fiduciary_input_problems([attribute(42, true)], Problems),
    Problems == [unknown_key(42)].
test(a_compound_key_is_unknown_as_given) :-
    dpdp_significant_fiduciary_input_problems([attribute(key(one), true)], Problems),
    Problems == [unknown_key(key(one))].
test(a_leap_day_in_a_common_year_is_wrong_type) :-
    dpdp_significant_fiduciary_input_problems([attribute(reference_date, date(2027, 2, 29))], Problems),
    Problems == [wrong_type(reference_date)].
test(a_partial_list_is_not_a_profile) :-
    findall(Problems, dpdp_significant_fiduciary_input_problems([attribute(reference_date, date(2027, 1, 1))|_], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_stray_element_is_not_a_profile) :-
    dpdp_significant_fiduciary_input_problems([attribute(reference_date, date(2027, 1, 1)), stray], Problems),
    Problems == [wrong_type(profile)].
test(a_float_year_is_wrong_type) :-
    dpdp_significant_fiduciary_input_problems([attribute(reference_date, date(2027.0, 5, 13))], Problems),
    Problems == [wrong_type(reference_date)].
test(unsure_is_not_a_crisp_value) :-
    dpdp_significant_fiduciary_input_problems([attribute(processes_specified_personal_data, unsure)], Problems),
    Problems == [wrong_type(processes_specified_personal_data)].
test(a_repeated_key_with_equal_values_is_duplicate) :-
    dpdp_significant_fiduciary_input_problems([attribute(is_significant_data_fiduciary, true), attribute(is_significant_data_fiduciary, true)], Problems),
    Problems == [duplicate_key(is_significant_data_fiduciary)].
test(an_unknown_key_repeated_is_named_once) :-
    dpdp_significant_fiduciary_input_problems([attribute(extra_key, 1), attribute(other_key, 2), attribute(extra_key, 3)], Problems),
    Problems == [unknown_key(extra_key), unknown_key(other_key)].
test(an_absent_key_is_no_problem) :-
    dpdp_significant_fiduciary_input_problems([], Problems),
    Problems == [].
test(assessment_period_with_a_string_like_date) :-
    findall(Period, assessment_period(notified, date(2027, 1, 1), Period), Answers),
    Answers == [input_problems([wrong_type(notified_date)])].

test(status_subject_rejects_not_subject, fail) :-
    dpdp_significant_fiduciary_profile_for(designated_after_rule_13, Profile),
    dpdp_significant_fiduciary_status(Profile, not_subject_to_additional_obligations).
test(status_not_subject_rejects_subject, fail) :-
    dpdp_significant_fiduciary_profile_for(not_designated, Profile),
    dpdp_significant_fiduciary_status(Profile, subject_to_additional_obligations).
test(referral_never_carries_citations, fail) :-
    dpdp_significant_fiduciary_profile_for(designation_unsure, Profile),
    duty_status(data_protection_officer, Profile, _, [_|_]).
test(assessment_period_rejects_a_wrong_end, fail) :-
    assessment_period(date(2027, 6, 1), date(2028, 6, 1), twelve_month_period(date(2028, 6, 1), date(2029, 6, 1))).

cp_test_names([status_subject_with_the_verdict_bound, status_not_subject_with_the_verdict_bound, act_duty_bound_result_and_citations, periodic_duty_bound_before_rule_13, periodic_duty_bound_on_rule_13_day, rule_13_duty_bound_not_in_force, localisation_bound_not_required, referral_bound, assessment_period_bound, duty_contents_bound, key_order_does_not_matter, a_number_key_is_unknown_as_given, a_compound_key_is_unknown_as_given, a_leap_day_in_a_common_year_is_wrong_type, a_partial_list_is_not_a_profile, a_stray_element_is_not_a_profile, a_float_year_is_wrong_type, unsure_is_not_a_crisp_value, a_repeated_key_with_equal_values_is_duplicate, an_unknown_key_repeated_is_named_once, an_absent_key_is_no_problem, assessment_period_with_a_string_like_date]).
cp_test_fail_names([status_subject_rejects_not_subject, status_not_subject_rejects_subject, referral_never_carries_citations, assessment_period_rejects_a_wrong_end]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
