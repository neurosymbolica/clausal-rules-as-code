% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_significant_fiduciary_dpdp_significant_fiduciary, [decide_dpdp_significant_fiduciary/2, dpdp_significant_fiduciary_status/2, dpdp_significant_fiduciary_checklist/2, dpdp_significant_fiduciary_decision_resolvable/1, dpdp_significant_fiduciary_status_values/1, duty_status/4, assessment_period/3, duty_contents/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_fixtures, [dpdp_significant_fiduciary_subject/1, dpdp_significant_fiduciary_profile_for/2, dpdp_significant_fiduciary_assess/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_kernel, [dpdp_significant_fiduciary_input_problems/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_queries, [dpdp_significant_fiduciary_what_if/4]).

expected_status(designated_after_rule_13, subject_to_additional_obligations).
expected_status(designated_on_rule_13_first_day, subject_to_additional_obligations).
expected_status(designated_day_before_rule_13, subject_to_additional_obligations).
expected_status(no_specified_data, subject_to_additional_obligations).
expected_status(not_designated, not_subject_to_additional_obligations).
expected_status(section_10_not_in_force, not_subject_to_additional_obligations).
expected_status(designation_unsure, needs_legal_review(open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)), [inputs_relied_on([is_significant_data_fiduciary - unsure])])).
expected_status(designation_unsure_specification_missing, needs_legal_review(open_textured(is_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_1)), [inputs_relied_on([is_significant_data_fiduciary - unsure])])).
expected_status(section_10_missing, indeterminate([section_10_in_force_on_reference_date])).
expected_status(designation_missing, indeterminate([is_significant_data_fiduciary])).
expected_status(empty_profile, indeterminate([section_10_in_force_on_reference_date])).
expected_status(bad_types, input_problems([wrong_type(is_significant_data_fiduciary), wrong_type(reference_date)])).
expected_status(duplicate_and_unknown, input_problems([duplicate_key(section_10_in_force_on_reference_date), unknown_key(turnover_inr_paise)])).

resolves_once_to_expected(Subject) :-
    expected_status(Subject, ExpectedStatus),
    findall(Status, dpdp_significant_fiduciary_assess(Subject, dpdp_significant_fiduciary_verdict(Status, _)), Answers),
    Answers == [ExpectedStatus].

subject_checklist(Subject, ChecklistItems) :-
    dpdp_significant_fiduciary_profile_for(Subject, Profile),
    dpdp_significant_fiduciary_checklist(Profile, ChecklistItems).

checklist_once(Subject) :-
    dpdp_significant_fiduciary_profile_for(Subject, Profile),
    findall(ChecklistItems, dpdp_significant_fiduciary_checklist(Profile, ChecklistItems), Answers),
    length(Answers, 1).

test(every_subject_resolves_to_its_expected_status_once) :-
    findall(Subject, dpdp_significant_fiduciary_subject(Subject), Subjects),
    length(Subjects, 13),
    maplist(resolves_once_to_expected, Subjects).
test(every_subject_has_one_checklist_of_seven_rows) :-
    findall(Subject, dpdp_significant_fiduciary_subject(Subject), Subjects),
    maplist(checklist_once, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, dpdp_significant_fiduciary_subject(Subject), Subjects),
    maplist(subject_resolvable, Subjects).
test(the_status_values_list_the_two_final_verdicts) :-
    dpdp_significant_fiduciary_status_values(StatusValues),
    StatusValues == [subject_to_additional_obligations, not_subject_to_additional_obligations].
test(designated_after_rule_13_is_subject_with_its_citations) :-
    findall(Status - Citations, dpdp_significant_fiduciary_assess(designated_after_rule_13, dpdp_significant_fiduciary_verdict(Status, Citations)), Answers),
    Answers == [subject_to_additional_obligations - [cite(in_dpdp_act_2023_s_10_2_a), cite(in_dpdp_act_2023_s_2_l)]].
test(not_designated_is_not_subject_with_its_citations) :-
    findall(Status - Citations, dpdp_significant_fiduciary_assess(not_designated, dpdp_significant_fiduciary_verdict(Status, Citations)), Answers),
    Answers == [not_subject_to_additional_obligations - [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z)]].
test(section_10_not_in_force_is_not_subject) :-
    findall(Status - Citations, dpdp_significant_fiduciary_assess(section_10_not_in_force, dpdp_significant_fiduciary_verdict(Status, Citations)), Answers),
    Answers == [not_subject_to_additional_obligations - [cite(in_dpdp_act_2023_s_10_2_a)]].
test(designation_unsure_goes_to_a_lawyer_with_no_citations) :-
    findall(Citations, dpdp_significant_fiduciary_assess(designation_unsure, dpdp_significant_fiduciary_verdict(needs_legal_review(_, _), Citations)), Answers),
    Answers == [[]].
test(section_10_missing_names_section_10) :-
    dpdp_significant_fiduciary_status([attribute(is_significant_data_fiduciary, true)], indeterminate([section_10_in_force_on_reference_date])).
test(a_non_profile_is_wrong_type) :-
    findall(Status, dpdp_significant_fiduciary_status(not_a_profile, Status), Answers),
    Answers == [input_problems([wrong_type(profile)])].
test(checklist_after_rule_13_every_duty_owed) :-
    subject_checklist(designated_after_rule_13, ChecklistItems),
    ChecklistItems == [item(data_protection_officer, required, cite(in_dpdp_act_2023_s_10_2_a)), item(independent_data_auditor, required, cite(in_dpdp_act_2023_s_10_2_b)), item(periodic_impact_assessment, required_once_every_twelve_months, cite(in_dpdp_act_2023_s_10_2_c_i)), item(periodic_audit, required_once_every_twelve_months, cite(in_dpdp_act_2023_s_10_2_c_ii)), item(report_to_board, required, cite(in_dpdp_rules_2025_r_13_2)), item(algorithmic_due_diligence, required, cite(in_dpdp_rules_2025_r_13_3)), item(specified_data_kept_in_india, required, cite(in_dpdp_rules_2025_r_13_4))].
test(checklist_on_rule_13_first_day_rule_13_in_force) :-
    subject_checklist(designated_on_rule_13_first_day, ChecklistItems),
    member(item(report_to_board, required, cite(in_dpdp_rules_2025_r_13_2)), ChecklistItems),
    member(item(periodic_audit, required_once_every_twelve_months, cite(in_dpdp_act_2023_s_10_2_c_ii)), ChecklistItems).
test(checklist_day_before_rule_13) :-
    subject_checklist(designated_day_before_rule_13, ChecklistItems),
    ChecklistItems == [item(data_protection_officer, required, cite(in_dpdp_act_2023_s_10_2_a)), item(independent_data_auditor, required, cite(in_dpdp_act_2023_s_10_2_b)), item(periodic_impact_assessment, required_period_not_prescribed, cite(in_dpdp_act_2023_s_10_2_c_i)), item(periodic_audit, required_period_not_prescribed, cite(in_dpdp_act_2023_s_10_2_c_ii)), item(report_to_board, not_in_force, cite(in_dpdp_rules_2025_r_13_2)), item(algorithmic_due_diligence, not_in_force, cite(in_dpdp_rules_2025_r_13_3)), item(specified_data_kept_in_india, not_in_force, cite(in_dpdp_rules_2025_r_13_4))].
test(checklist_not_designated_nothing_owed) :-
    subject_checklist(not_designated, ChecklistItems),
    findall(Result, member(item(_, Result, _), ChecklistItems), Results),
    sort(Results, DistinctResults),
    DistinctResults == [not_required].
test(checklist_section_10_not_in_force_nothing_in_force) :-
    subject_checklist(section_10_not_in_force, ChecklistItems),
    findall(Result, member(item(_, Result, _), ChecklistItems), Results),
    sort(Results, DistinctResults),
    DistinctResults == [not_in_force].
test(checklist_no_specified_data_localisation_not_required) :-
    subject_checklist(no_specified_data, ChecklistItems),
    member(item(specified_data_kept_in_india, not_required, cite(in_dpdp_rules_2025_r_13_4)), ChecklistItems),
    member(item(report_to_board, required, cite(in_dpdp_rules_2025_r_13_2)), ChecklistItems).
test(checklist_unsure_specification_missing_names_it) :-
    subject_checklist(designation_unsure_specification_missing, ChecklistItems),
    member(item(specified_data_kept_in_india, indeterminate([processes_specified_personal_data]), _), ChecklistItems),
    member(item(data_protection_officer, needs_legal_review(_, _), _), ChecklistItems).
test(localisation_not_required_has_three_citations) :-
    dpdp_significant_fiduciary_profile_for(no_specified_data, Profile),
    findall(Result - Citations, duty_status(specified_data_kept_in_india, Profile, Result, Citations), Answers),
    Answers == [not_required - [cite(in_dpdp_act_2023_s_10_1), cite(in_dpdp_act_2023_s_2_z), cite(in_dpdp_rules_2025_r_13_4)]].
test(periodic_day_before_rule_13_has_no_period) :-
    dpdp_significant_fiduciary_profile_for(designated_day_before_rule_13, Profile),
    findall(Result - Citations, duty_status(periodic_impact_assessment, Profile, Result, Citations), Answers),
    Answers == [required_period_not_prescribed - [cite(in_dpdp_act_2023_s_10_2_c_i), cite(in_dpdp_rules_2025_r_1_4)]].
test(rule_13_duty_before_commencement_cites_rule_1_4) :-
    dpdp_significant_fiduciary_profile_for(designated_day_before_rule_13, Profile),
    findall(Result - Citations, duty_status(algorithmic_due_diligence, Profile, Result, Citations), Answers),
    Answers == [not_in_force - [cite(in_dpdp_act_2023_s_10_2_c_iii), cite(in_dpdp_rules_2025_r_1_4)]].
test(input_problems_have_no_citations) :-
    dpdp_significant_fiduciary_profile_for(bad_types, Profile),
    findall(Result - Citations, duty_status(report_to_board, Profile, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(is_significant_data_fiduciary), wrong_type(reference_date)]) - []].
test(input_check_clean_profile) :-
    dpdp_significant_fiduciary_profile_for(designated_after_rule_13, Profile),
    findall(Problems, dpdp_significant_fiduciary_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(input_check_partial_list_is_wrong_type) :-
    findall(Problems, dpdp_significant_fiduciary_input_problems([attribute(reference_date, date(2027, 6, 1))|_], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(input_check_unbound_value_is_wrong_type) :-
    findall(Problems, dpdp_significant_fiduciary_input_problems([attribute(processes_specified_personal_data, _)], Problems), Answers),
    Answers == [[wrong_type(processes_specified_personal_data)]].
test(assessment_period_first_period) :-
    findall(Period, assessment_period(date(2027, 7, 1), date(2028, 6, 30), Period), Answers),
    Answers == [twelve_month_period(date(2027, 7, 1), date(2028, 6, 30))].
test(assessment_period_anniversary_starts_the_next_period) :-
    findall(Period, assessment_period(date(2027, 7, 1), date(2028, 7, 1), Period), Answers),
    Answers == [twelve_month_period(date(2028, 7, 1), date(2029, 6, 30))].
test(assessment_period_leap_day_in_a_common_year) :-
    findall(Period, assessment_period(date(2028, 2, 29), date(2029, 3, 1), Period), Answers),
    Answers == [twelve_month_period(date(2029, 2, 28), date(2030, 2, 27))].
test(assessment_period_leap_day_period_ends_on_28_february_before_a_leap_year) :-
    findall(Period, assessment_period(date(2028, 2, 29), date(2032, 2, 28), Period), Answers),
    Answers == [twelve_month_period(date(2031, 2, 28), date(2032, 2, 28))].
test(assessment_period_day_before_notification) :-
    findall(Period, assessment_period(date(2027, 7, 1), date(2027, 6, 30), Period), Answers),
    Answers == [before_notification].
test(assessment_period_both_dates_wrong) :-
    findall(Period, assessment_period(date(0, 1, 1), foo, Period), Answers),
    Answers == [input_problems([wrong_type(notified_date), wrong_type(on_date)])].
test(duty_contents_data_protection_officer) :-
    findall(ContentItems, duty_contents(data_protection_officer, ContentItems), Answers),
    Answers == [[content_item(represents_significant_data_fiduciary, cite(in_dpdp_act_2023_s_10_2_a_i)), content_item(based_in_india, cite(in_dpdp_act_2023_s_10_2_a_ii)), content_item(individual_responsible_to_governing_body, cite(in_dpdp_act_2023_s_10_2_a_iii)), content_item(grievance_redressal_point_of_contact, cite(in_dpdp_act_2023_s_10_2_a_iv))]].
test(duty_contents_impact_assessment) :-
    findall(ContentItems, duty_contents(periodic_impact_assessment, ContentItems), Answers),
    Answers == [[content_item(description_of_rights_and_purposes_of_processing, cite(in_dpdp_act_2023_s_10_2_c_i)), content_item(assessment_and_management_of_risk_to_rights, cite(in_dpdp_act_2023_s_10_2_c_i))]].
test(duty_contents_report_to_board) :-
    findall(ContentItems, duty_contents(report_to_board, ContentItems), Answers),
    Answers == [[content_item(significant_observations_of_assessment_and_audit, cite(in_dpdp_rules_2025_r_13_2))]].
test(provenance_constructor_builds_a_referral_context_item) :-
    Context = [inputs_relied_on([is_significant_data_fiduciary - unsure]), provenance(designation_referral, [cite(in_dpdp_act_2023_s_10_1)])],
    Context = [_, provenance(ReferralClause, ReferralCitations)],
    ReferralClause == designation_referral,
    ReferralCitations == [cite(in_dpdp_act_2023_s_10_1)].
test(what_if_unsure_to_true_flips_to_subject) :-
    dpdp_significant_fiduciary_profile_for(designation_unsure, Profile),
    findall(Status, dpdp_significant_fiduciary_what_if(Profile, is_significant_data_fiduciary, true, Status), Answers),
    Answers == [subject_to_additional_obligations].
test(what_if_not_designated_to_true_flips_to_subject) :-
    dpdp_significant_fiduciary_profile_for(not_designated, Profile),
    dpdp_significant_fiduciary_what_if(Profile, is_significant_data_fiduciary, true, subject_to_additional_obligations).
test(what_if_section_10_false_is_not_subject) :-
    dpdp_significant_fiduciary_profile_for(designated_after_rule_13, Profile),
    dpdp_significant_fiduciary_what_if(Profile, section_10_in_force_on_reference_date, false, not_subject_to_additional_obligations).

subject_resolvable(Subject) :-
    dpdp_significant_fiduciary_profile_for(Subject, Profile),
    dpdp_significant_fiduciary_decision_resolvable(Profile).

test(designated_after_rule_13_is_not_not_subject, fail) :-
    dpdp_significant_fiduciary_assess(designated_after_rule_13, dpdp_significant_fiduciary_verdict(not_subject_to_additional_obligations, _)).
test(not_designated_is_not_subject_to_obligations, fail) :-
    dpdp_significant_fiduciary_assess(not_designated, dpdp_significant_fiduciary_verdict(subject_to_additional_obligations, _)).
test(section_10_not_in_force_is_not_subject_to_obligations, fail) :-
    dpdp_significant_fiduciary_assess(section_10_not_in_force, dpdp_significant_fiduciary_verdict(subject_to_additional_obligations, _)).
test(designation_unsure_is_not_subject, fail) :-
    dpdp_significant_fiduciary_assess(designation_unsure, dpdp_significant_fiduciary_verdict(subject_to_additional_obligations, _)).
test(designation_missing_is_not_subject, fail) :-
    dpdp_significant_fiduciary_assess(designation_missing, dpdp_significant_fiduciary_verdict(subject_to_additional_obligations, _)).
test(bad_types_is_not_subject, fail) :-
    dpdp_significant_fiduciary_assess(bad_types, dpdp_significant_fiduciary_verdict(subject_to_additional_obligations, _)).
test(checklist_on_rule_13_first_day_report_is_not_not_in_force, fail) :-
    subject_checklist(designated_on_rule_13_first_day, ChecklistItems),
    member(item(report_to_board, not_in_force, _), ChecklistItems).
test(checklist_day_before_rule_13_report_is_not_required_now, fail) :-
    subject_checklist(designated_day_before_rule_13, ChecklistItems),
    member(item(report_to_board, required, _), ChecklistItems).
test(assessment_period_notification_day_is_not_before_notification, fail) :-
    assessment_period(date(2027, 7, 1), date(2027, 7, 1), before_notification).
test(what_if_section_10_false_is_not_subject_to_obligations, fail) :-
    dpdp_significant_fiduciary_profile_for(designated_after_rule_13, Profile),
    dpdp_significant_fiduciary_what_if(Profile, section_10_in_force_on_reference_date, false, subject_to_additional_obligations).

cp_test_names([every_subject_resolves_to_its_expected_status_once, every_subject_has_one_checklist_of_seven_rows, every_subject_is_resolvable, the_status_values_list_the_two_final_verdicts, designated_after_rule_13_is_subject_with_its_citations, not_designated_is_not_subject_with_its_citations, section_10_not_in_force_is_not_subject, designation_unsure_goes_to_a_lawyer_with_no_citations, section_10_missing_names_section_10, a_non_profile_is_wrong_type, checklist_after_rule_13_every_duty_owed, checklist_on_rule_13_first_day_rule_13_in_force, checklist_day_before_rule_13, checklist_not_designated_nothing_owed, checklist_section_10_not_in_force_nothing_in_force, checklist_no_specified_data_localisation_not_required, checklist_unsure_specification_missing_names_it, localisation_not_required_has_three_citations, periodic_day_before_rule_13_has_no_period, rule_13_duty_before_commencement_cites_rule_1_4, input_problems_have_no_citations, input_check_clean_profile, input_check_partial_list_is_wrong_type, input_check_unbound_value_is_wrong_type, assessment_period_first_period, assessment_period_anniversary_starts_the_next_period, assessment_period_leap_day_in_a_common_year, assessment_period_leap_day_period_ends_on_28_february_before_a_leap_year, assessment_period_day_before_notification, assessment_period_both_dates_wrong, duty_contents_data_protection_officer, duty_contents_impact_assessment, duty_contents_report_to_board, provenance_constructor_builds_a_referral_context_item, what_if_unsure_to_true_flips_to_subject, what_if_not_designated_to_true_flips_to_subject, what_if_section_10_false_is_not_subject]).
cp_test_fail_names([designated_after_rule_13_is_not_not_subject, not_designated_is_not_subject_to_obligations, section_10_not_in_force_is_not_subject_to_obligations, designation_unsure_is_not_subject, designation_missing_is_not_subject, bad_types_is_not_subject, checklist_on_rule_13_first_day_report_is_not_not_in_force, checklist_day_before_rule_13_report_is_not_required_now, assessment_period_notification_day_is_not_before_notification, what_if_section_10_false_is_not_subject_to_obligations]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
