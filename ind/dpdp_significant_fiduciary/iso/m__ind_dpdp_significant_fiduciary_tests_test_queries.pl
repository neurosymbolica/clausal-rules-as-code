% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_significant_fiduciary_queries, [dpdp_significant_fiduciary_profile_keys/1, dpdp_significant_fiduciary_what_if/4, unsure/0, reference_date/0, data_protection_officer/0, based_in_india/0]).
:- use_module(m__ind_dpdp_significant_fiduciary_kernel, [dpdp_significant_fiduciary_input_problems/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_dpdp_significant_fiduciary, [dpdp_significant_fiduciary_status/2, dpdp_significant_fiduciary_checklist/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_fixtures, [dpdp_significant_fiduciary_profile_for/2, dpdp_significant_fiduciary_assess/2]).

test(profile_keys_are_the_contract_keys) :-
    dpdp_significant_fiduciary_profile_keys(ProfileKeys),
    ProfileKeys == [section_10_in_force_on_reference_date, is_significant_data_fiduciary, reference_date, processes_specified_personal_data].
test(root_atoms_are_served) :-
    unsure,
    reference_date,
    data_protection_officer,
    based_in_india.
test(input_problems_is_re_exported) :-
    dpdp_significant_fiduciary_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(status_query_designation_missing) :-
    dpdp_significant_fiduciary_profile_for(designation_missing, Profile),
    findall(Status, dpdp_significant_fiduciary_status(Profile, Status), Statuses),
    Statuses == [indeterminate([is_significant_data_fiduciary])].
test(assess_wrapper) :-
    findall(Verdict, dpdp_significant_fiduciary_assess(not_designated, Verdict), Verdicts),
    Verdicts = [dpdp_significant_fiduciary_verdict(not_subject_to_additional_obligations, _)].
test(checklist_for_a_designated_fiduciary) :-
    dpdp_significant_fiduciary_profile_for(designated_after_rule_13, Profile),
    findall(Items, dpdp_significant_fiduciary_checklist(Profile, Items), Answers),
    Answers == [[item(data_protection_officer, required, cite(in_dpdp_act_2023_s_10_2_a)), item(independent_data_auditor, required, cite(in_dpdp_act_2023_s_10_2_b)), item(periodic_impact_assessment, required_once_every_twelve_months, cite(in_dpdp_act_2023_s_10_2_c_i)), item(periodic_audit, required_once_every_twelve_months, cite(in_dpdp_act_2023_s_10_2_c_ii)), item(report_to_board, required, cite(in_dpdp_rules_2025_r_13_2)), item(algorithmic_due_diligence, required, cite(in_dpdp_rules_2025_r_13_3)), item(specified_data_kept_in_india, required, cite(in_dpdp_rules_2025_r_13_4))]].
test(checklist_before_rule_13) :-
    dpdp_significant_fiduciary_profile_for(designated_day_before_rule_13, Profile),
    dpdp_significant_fiduciary_checklist(Profile, Items),
    member(item(periodic_audit, required_period_not_prescribed, cite(in_dpdp_act_2023_s_10_2_c_ii)), Items),
    member(item(report_to_board, not_in_force, cite(in_dpdp_rules_2025_r_13_2)), Items).
test(what_if_settles_the_unsure_fixture) :-
    dpdp_significant_fiduciary_profile_for(designation_unsure, Profile),
    findall(Status, dpdp_significant_fiduciary_what_if(Profile, is_significant_data_fiduciary, true, Status), Statuses),
    Statuses == [subject_to_additional_obligations].
test(what_if_fills_a_missing_key) :-
    dpdp_significant_fiduciary_profile_for(section_10_missing, Profile),
    findall(Status, dpdp_significant_fiduciary_what_if(Profile, section_10_in_force_on_reference_date, true, Status), Statuses),
    Statuses == [subject_to_additional_obligations].
test(what_if_switches_section_10_off) :-
    dpdp_significant_fiduciary_profile_for(designated_after_rule_13, Profile),
    dpdp_significant_fiduciary_what_if(Profile, section_10_in_force_on_reference_date, false, not_subject_to_additional_obligations).
test(what_if_with_a_bad_value_reports_it) :-
    dpdp_significant_fiduciary_profile_for(designated_after_rule_13, Profile),
    findall(Status, dpdp_significant_fiduciary_what_if(Profile, is_significant_data_fiduciary, maybe, Status), Statuses),
    Statuses == [input_problems([wrong_type(is_significant_data_fiduciary)])].
test(what_if_keeps_an_unknown_key) :-
    dpdp_significant_fiduciary_profile_for(duplicate_and_unknown, Profile),
    findall(Status, dpdp_significant_fiduciary_what_if(Profile, section_10_in_force_on_reference_date, true, Status), Statuses),
    Statuses == [input_problems([unknown_key(turnover_inr_paise)])].

cp_test_names([profile_keys_are_the_contract_keys, root_atoms_are_served, input_problems_is_re_exported, status_query_designation_missing, assess_wrapper, checklist_for_a_designated_fiduciary, checklist_before_rule_13, what_if_settles_the_unsure_fixture, what_if_fills_a_missing_key, what_if_switches_section_10_off, what_if_with_a_bad_value_reports_it, what_if_keeps_an_unknown_key]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
