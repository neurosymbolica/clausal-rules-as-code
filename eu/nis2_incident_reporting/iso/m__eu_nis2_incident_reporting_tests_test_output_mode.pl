% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_reporting_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_reporting_nis2_incident_reporting, [decide_nis2_incident_reporting/2, nis2_incident_reporting_status/2, nis2_incident_reporting_checklist/2, incident_significance/3, incident_reporting_steps/2, incident_reporting_steps_settled/3, reporting_step_timeliness/4]).
:- use_module(m__eu_nis2_incident_reporting_fixtures, [nis2_incident_reporting_profile_for/2]).

fixture_significance(Subject, Answers) :-
    nis2_incident_reporting_profile_for(Subject, Profile),
    findall(Status - Citations, incident_significance(Profile, Status, Citations), Answers).

fixture_steps(Subject, Answers) :-
    nis2_incident_reporting_profile_for(Subject, Profile),
    findall(Steps, incident_reporting_steps(Profile, Steps), Answers).

fixture_settled(Subject, Answers) :-
    nis2_incident_reporting_profile_for(Subject, Profile),
    findall(Steps - WaitingKeys, incident_reporting_steps_settled(Profile, Steps, WaitingKeys), Answers).

fixture_timeliness(Subject, ReportingStep, HoursElapsed, Answers) :-
    nis2_incident_reporting_profile_for(Subject, Profile),
    findall(Result, reporting_step_timeliness(Profile, ReportingStep, HoursElapsed, Result), Answers).

test(the_baseline_profile_yields_exactly_one_status) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    findall(Status, nis2_incident_reporting_status(Profile, Status), Statuses),
    Statuses == [significant].
test(the_verdict_carries_a_citation) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    decide_nis2_incident_reporting(Profile, nis2_incident_reporting_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_checklist_is_read_out_once) :-
    nis2_incident_reporting_profile_for(recorded_significant_both_limbs_false, Profile),
    findall(Items, nis2_incident_reporting_checklist(Profile, Items), Checklists),
    Checklists == [[item(operational_or_financial_limb, unmet(limb_not_met), cite(eu_dir_2022_2555_art_23_3_a)), item(damage_to_other_persons_limb, unmet(limb_not_met), cite(eu_dir_2022_2555_art_23_3_b)), item(recorded_classification, met, cite(eu_dir_2022_2555_art_23_3))]].
test(significance_read_out_for_limb_a) :-
    fixture_significance(ordinary_entity_limb_a_true, Answers),
    Answers == [significant - [cite(eu_dir_2022_2555_art_23_3_a)]].
test(significance_read_out_for_limb_b_beside_an_unsure_limb_a) :-
    fixture_significance(trust_service_limb_b_true_ongoing, Answers),
    Answers == [significant - [cite(eu_dir_2022_2555_art_23_3_b)]].
test(significance_read_out_for_a_recorded_false_beside_limb_b_true) :-
    fixture_significance(recorded_not_significant_beside_limb_b_true, Answers),
    Answers == [significant - [cite(eu_dir_2022_2555_art_23_3_b)]].
test(significance_read_out_for_a_recorded_false_with_both_limbs_false) :-
    fixture_significance(recorded_not_significant_both_limbs_false, Answers),
    Answers == [not_significant - [cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)]].
test(significance_read_out_for_an_absent_limb_a) :-
    fixture_significance(limb_a_absent_limb_b_unsure, Answers),
    Answers == [indeterminate([severe_operational_disruption_or_financial_loss]) - []].
test(significance_read_out_for_input_problems) :-
    fixture_significance(duplicate_and_unknown_key, Answers),
    Answers == [input_problems([duplicate_key(severe_operational_disruption_or_financial_loss), unknown_key(entity_size)]) - []].
test(steps_read_out_for_a_trust_service_provider_with_an_ongoing_incident) :-
    fixture_steps(trust_service_limb_b_true_ongoing, Answers),
    Answers == [[step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(incident_notification, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d)), step_due(progress_report, at_final_report_due, cite(eu_dir_2022_2555_art_23_4_e)), step_due(final_report_after_handling, months_after_handling(1), cite(eu_dir_2022_2555_art_23_4_e))]].
test(steps_read_out_for_a_recorded_classification) :-
    fixture_steps(recorded_significant_both_limbs_false, Answers),
    Answers == [[step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(incident_notification, hours_after_awareness(72), cite(eu_dir_2022_2555_art_23_4_b)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d))]].
test(steps_read_out_name_the_ongoing_key) :-
    fixture_steps(significant_ongoing_absent, Answers),
    Answers == [indeterminate([incident_ongoing_at_final_report_due])].
test(steps_read_out_name_the_trust_service_key_before_the_referral) :-
    fixture_steps(limb_a_unsure_trust_service_absent, Answers),
    Answers == [indeterminate([trust_service_provider_incident_affects_trust_services])].
test(settled_steps_read_out_waiting_on_the_ongoing_key) :-
    fixture_settled(significant_ongoing_absent, Answers),
    Answers == [[step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(incident_notification, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d))] - [incident_ongoing_at_final_report_due]].
test(settled_steps_read_out_keep_a_significance_question) :-
    fixture_settled(limb_a_unsure_trust_service_absent, Answers),
    Answers == [indeterminate([trust_service_provider_incident_affects_trust_services]) - []].
test(settled_steps_read_out_for_input_problems) :-
    fixture_settled(profile_not_a_list, Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(early_warning_read_out_at_twenty_four_hours) :-
    fixture_timeliness(ordinary_entity_limb_a_true, early_warning, 24, Answers),
    Answers == [on_time].
test(early_warning_read_out_at_twenty_five_hours) :-
    fixture_timeliness(ordinary_entity_limb_a_true, early_warning, 25, Answers),
    Answers == [late(hour_limit)].
test(notification_read_out_at_seventy_two_hours) :-
    fixture_timeliness(ordinary_entity_limb_a_true, incident_notification, 72, Answers),
    Answers == [on_time].
test(notification_read_out_at_seventy_three_hours) :-
    fixture_timeliness(ordinary_entity_limb_a_true, incident_notification, 73, Answers),
    Answers == [late(hour_limit)].
test(trust_service_notification_read_out_at_twenty_four_hours) :-
    fixture_timeliness(trust_service_limb_b_true_ongoing, incident_notification, 24, Answers),
    Answers == [on_time].
test(trust_service_notification_read_out_at_twenty_five_hours) :-
    fixture_timeliness(trust_service_limb_b_true_ongoing, incident_notification, 25, Answers),
    Answers == [late(hour_limit)].
test(notification_with_undue_delay_read_out) :-
    fixture_timeliness(early_warning_unsure, incident_notification, 10, Answers),
    Answers == [late(without_undue_delay)].
test(timeliness_read_out_for_input_problems) :-
    fixture_timeliness(duplicate_and_unknown_key, early_warning, 24, Answers),
    Answers == [input_problems([duplicate_key(severe_operational_disruption_or_financial_loss), unknown_key(entity_size)])].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_checklist_is_read_out_once, significance_read_out_for_limb_a, significance_read_out_for_limb_b_beside_an_unsure_limb_a, significance_read_out_for_a_recorded_false_beside_limb_b_true, significance_read_out_for_a_recorded_false_with_both_limbs_false, significance_read_out_for_an_absent_limb_a, significance_read_out_for_input_problems, steps_read_out_for_a_trust_service_provider_with_an_ongoing_incident, steps_read_out_for_a_recorded_classification, steps_read_out_name_the_ongoing_key, steps_read_out_name_the_trust_service_key_before_the_referral, settled_steps_read_out_waiting_on_the_ongoing_key, settled_steps_read_out_keep_a_significance_question, settled_steps_read_out_for_input_problems, early_warning_read_out_at_twenty_four_hours, early_warning_read_out_at_twenty_five_hours, notification_read_out_at_seventy_two_hours, notification_read_out_at_seventy_three_hours, trust_service_notification_read_out_at_twenty_four_hours, trust_service_notification_read_out_at_twenty_five_hours, notification_with_undue_delay_read_out, timeliness_read_out_for_input_problems]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
