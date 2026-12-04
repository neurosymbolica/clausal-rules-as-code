% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_adgm_dpr_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_adgm_dpr_breach_notification_adgm_dpr_breach_notification, [adgm_dpr_breach_notification_status/2, adgm_dpr_breach_notification_status_values/1, adgm_breach_notifications_due/3, adgm_breach_commissioner_timing/3, adgm_breach_notice_content/3, adgm_breach_commissioner_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__ae_adgm_dpr_breach_notification_fixtures, [adgm_dpr_breach_notification_profile_for/2]).

expected_status(processor_in_scope, notification_duties_due).
expected_status(processor_breach_unsure, referred_to_lawyer).
expected_status(no_breach_in_scope, no_duty).
expected_status(no_breach_scope_unsure, referred_to_lawyer).
expected_status(outside_material_scope, outside_regulations).
expected_status(outside_personal_household, outside_regulations).
expected_status(outside_establishment, outside_regulations).
expected_status(establishment_key_absent, information_missing).
expected_status(controller_risk_unlikely, notification_duties_due).
expected_status(controller_risk_absent, information_missing).
expected_status(controller_risk_unsure, referred_to_lawyer).
expected_status(controller_no_high_risk, notification_duties_due).
expected_status(controller_high_risk_communicates, notification_duties_due).
expected_status(controller_high_risk_public_communication, notification_duties_due).
expected_status(controller_high_risk_encrypted, notification_duties_due).
expected_status(controller_high_risk_effort_unsure, referred_to_lawyer).
expected_status(timing_within_72_hours, notification_duties_due).
expected_status(timing_73_hours_no_reasons, notification_duties_due).
expected_status(timing_73_hours_with_reasons, notification_duties_due).
expected_status(timing_73_hours_although_feasible, notification_duties_due).
expected_status(content_missing_item_d, notification_duties_due).
expected_status(hours_at_added_maximum, notification_duties_due).
expected_status(hours_above_added_maximum, malformed_profile).
expected_status(unknown_key_profile, malformed_profile).

subject_holds(Subject) :-
    expected_status(Subject, Status),
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    adgm_dpr_breach_notification_status(Profile, Status).

subject_holds_other(Subject) :-
    expected_status(Subject, Status),
    adgm_dpr_breach_notification_profile_for(Subject, Profile),
    adgm_dpr_breach_notification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, Status),
    adgm_dpr_breach_notification_status(Profile, Other).

test(every_subject_holds_with_its_status_bound) :-
    findall(Subject, expected_status(Subject, _), ExpectedSubjects),
    findall(Subject, subject_holds(Subject), HeldSubjects),
    HeldSubjects == ExpectedSubjects.
test(processor_duty_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(processor_in_scope, Profile),
    adgm_breach_notifications_due(Profile, duties_due([processor_notifies_controller]), [cite(adgm_dpr_2021_s_32_2)]).
test(documentation_only_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(controller_risk_unlikely, Profile),
    adgm_breach_notifications_due(Profile, duties_due([controller_documents_breach]), [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5)]).
test(two_duties_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(controller_no_high_risk, Profile),
    adgm_breach_notifications_due(Profile, duties_due([controller_notifies_commissioner, controller_documents_breach]), [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5)]).
test(encryption_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_encrypted, Profile),
    adgm_breach_notifications_due(Profile, duties_due([controller_notifies_commissioner, controller_documents_breach]), [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5)]).
test(communication_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_communicates, Profile),
    adgm_breach_notifications_due(Profile, duties_due([controller_notifies_commissioner, controller_documents_breach, controller_communicates_to_data_subject]), [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5), cite(adgm_dpr_2021_s_33_1)]).
test(public_communication_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_public_communication, Profile),
    adgm_breach_notifications_due(Profile, duties_due([controller_notifies_commissioner, controller_documents_breach, public_communication_instead]), [cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_5), cite(adgm_dpr_2021_s_33_1), cite(adgm_dpr_2021_s_33_3), cite(adgm_dpr_2021_s_33_3_c)]).
test(none_required_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(no_breach_in_scope, Profile),
    adgm_breach_notifications_due(Profile, none_required, [cite(adgm_dpr_2021_s_62_1_def_personaldatabreach), cite(adgm_dpr_2021_s_32_1), cite(adgm_dpr_2021_s_32_2), cite(adgm_dpr_2021_s_33_1)]).
test(household_exclusion_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(outside_personal_household, Profile),
    adgm_breach_notifications_due(Profile, needs_legal_review(not_governed_here([cite(adgm_dpr_2021_s_2_2), cite(adgm_dpr_2021_s_2_2_a), cite(adgm_dpr_2021_s_2_2_b)]), [inputs_relied_on([processing_for_personal_household_or_criminal_law_purposes - true])]), []).
test(material_scope_exclusion_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(outside_material_scope, Profile),
    adgm_breach_notifications_due(Profile, needs_legal_review(not_governed_here([cite(adgm_dpr_2021_s_2_1)]), [inputs_relied_on([processing_within_material_scope - false])]), []).
test(risk_referral_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(controller_risk_unsure, Profile),
    adgm_breach_notifications_due(Profile, needs_legal_review(open_textured(breach_unlikely_to_result_in_risk, cite(adgm_dpr_2021_s_32_1)), [inputs_relied_on([breach_unlikely_to_result_in_risk - unsure])]), []).
test(effort_referral_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(controller_high_risk_effort_unsure, Profile),
    adgm_breach_notifications_due(Profile, needs_legal_review(open_textured(communication_involves_disproportionate_effort, cite(adgm_dpr_2021_s_33_3_c)), [inputs_relied_on([communication_involves_disproportionate_effort - unsure])]), []).
test(scope_referral_before_no_breach_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(no_breach_scope_unsure, Profile),
    adgm_breach_notifications_due(Profile, needs_legal_review(open_textured(processing_within_material_scope, cite(adgm_dpr_2021_s_2_1)), [inputs_relied_on([processing_within_material_scope - unsure])]), []).
test(missing_establishment_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(establishment_key_absent, Profile),
    adgm_breach_notifications_due(Profile, indeterminate([processing_in_context_of_adgm_establishment]), []).
test(within_72_hours_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(timing_within_72_hours, Profile),
    adgm_breach_commissioner_timing(Profile, timing_met(within_72_hours), [cite(adgm_dpr_2021_s_32_1)]).
test(no_reasons_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(timing_73_hours_no_reasons, Profile),
    adgm_breach_commissioner_timing(Profile, timing_not_met([no_reasons_for_delay]), [cite(adgm_dpr_2021_s_32_1)]).
test(late_with_reasons_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(timing_73_hours_with_reasons, Profile),
    adgm_breach_commissioner_timing(Profile, timing_met(later_than_72_hours_with_reasons), [cite(adgm_dpr_2021_s_32_1)]).
test(late_although_feasible_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(timing_73_hours_although_feasible, Profile),
    adgm_breach_commissioner_timing(Profile, timing_not_met([later_than_72_hours_although_feasible]), [cite(adgm_dpr_2021_s_32_1)]).
test(complete_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(timing_within_72_hours, Profile),
    adgm_breach_notice_content(Profile, complete, [cite(adgm_dpr_2021_s_32_3), cite(adgm_dpr_2021_s_32_3_a), cite(adgm_dpr_2021_s_32_3_b), cite(adgm_dpr_2021_s_32_3_c), cite(adgm_dpr_2021_s_32_3_d), cite(adgm_dpr_2021_s_32_4)]).
test(missing_item_d_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(content_missing_item_d, Profile),
    adgm_breach_notice_content(Profile, missing_item(item_d_measures_taken_or_proposed), [cite(adgm_dpr_2021_s_32_3), cite(adgm_dpr_2021_s_32_3_d)]).
test(hours_above_maximum_is_an_input_problem_for_every_query) :-
    adgm_dpr_breach_notification_profile_for(hours_above_added_maximum, Profile),
    adgm_breach_notifications_due(Profile, input_problems([wrong_type(hours_from_awareness_to_notification)]), []),
    adgm_breach_commissioner_timing(Profile, input_problems([wrong_type(hours_from_awareness_to_notification)]), []),
    adgm_breach_notice_content(Profile, input_problems([wrong_type(hours_from_awareness_to_notification)]), []).
test(unknown_key_with_result_bound) :-
    adgm_dpr_breach_notification_profile_for(unknown_key_profile, Profile),
    adgm_breach_notifications_due(Profile, input_problems([unknown_key(favourite_colour)]), []).
test(period_end_with_result_bound) :-
    adgm_breach_commissioner_period_end(date(2026, 12, 30), 5, period_end(date(2027, 1, 2), 6)).
test(other_reading_with_both_outputs_bound) :-
    notification_period_end_other_reading(date(2026, 12, 30), 5, drafters_reading(start_of_hour), period_end(date(2027, 1, 2), 5)).

test(no_subject_holds_with_another_status_bound, fail) :-
    subject_holds_other(_).

cp_test_names([every_subject_holds_with_its_status_bound, processor_duty_with_result_bound, documentation_only_with_result_bound, two_duties_with_result_bound, encryption_with_result_bound, communication_with_result_bound, public_communication_with_result_bound, none_required_with_result_bound, household_exclusion_with_result_bound, material_scope_exclusion_with_result_bound, risk_referral_with_result_bound, effort_referral_with_result_bound, scope_referral_before_no_breach_with_result_bound, missing_establishment_with_result_bound, within_72_hours_with_result_bound, no_reasons_with_result_bound, late_with_reasons_with_result_bound, late_although_feasible_with_result_bound, complete_with_result_bound, missing_item_d_with_result_bound, hours_above_maximum_is_an_input_problem_for_every_query, unknown_key_with_result_bound, period_end_with_result_bound, other_reading_with_both_outputs_bound]).
cp_test_fail_names([no_subject_holds_with_another_status_bound]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
