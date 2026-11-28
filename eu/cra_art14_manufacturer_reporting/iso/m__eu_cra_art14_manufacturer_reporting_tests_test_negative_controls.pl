% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_cra_art14_manufacturer_reporting_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_cra_art14_manufacturer_reporting_cra_art14_manufacturer_reporting, [cra_art14_manufacturer_reporting_status/2, cra_art14_manufacturer_reporting_status_values/1, severe_incident_status/3, manufacturer_reporting_steps/4, manufacturer_reporting_step_timeliness/5]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_fixtures, [cra_art14_manufacturer_reporting_profile_for/2]).

subject_status(Subject, Status) :-
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    cra_art14_manufacturer_reporting_status(Profile, Status).

subject_steps(Subject, Event, AwarenessDate, Steps) :-
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    manufacturer_reporting_steps(Profile, Event, AwarenessDate, Steps).

subject_timeliness(Subject, Event, StepName, HoursElapsed, Result) :-
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    manufacturer_reporting_step_timeliness(Profile, Event, StepName, HoursElapsed, Result).

test(the_status_table_holds_both_severity_atoms) :-
    cra_art14_manufacturer_reporting_status_values(StatusValues),
    StatusValues == [severe, not_severe].
test(limb_a_true_is_severe) :-
    subject_status(severe_by_limb_a, severe).
test(limb_a_false_is_not_severe) :-
    subject_status(not_severe_both_limbs, not_severe).
test(limb_b_true_is_severe) :-
    subject_status(severe_by_limb_b, severe).
test(absent_limb_b_beside_unsure_limb_a_is_named) :-
    subject_status(severity_limb_b_missing, indeterminate([leads_to_malicious_code_in_product_or_user_systems])).
test(given_limb_b_beside_unsure_limb_a_refers) :-
    subject_status(severity_limb_a_unsure, needs_legal_review(open_textured(affects_protection_of_sensitive_or_important_data_or_functions, cite(eu_reg_2024_2847_art_14_5_a)), _)).
test(on_the_application_date_steps_are_due) :-
    subject_steps(manufacturer_role_absent, actively_exploited_vulnerability, date(2026, 9, 11), [_, _, _, _]).
test(the_day_before_the_steps_are_empty) :-
    subject_steps(manufacturer_role_absent, actively_exploited_vulnerability, date(2026, 9, 10), []).
test(a_severe_incident_has_steps) :-
    subject_steps(severe_by_limb_a, incident_impacting_product_security, date(2027, 1, 5), [step_due(early_warning, hours_after_awareness(24), cite(eu_reg_2024_2847_art_14_4_a)), _, _, _]).
test(a_not_severe_incident_has_the_empty_list) :-
    subject_steps(not_severe_both_limbs, incident_impacting_product_security, date(2027, 1, 5), []).
test(importer_without_either_limb_is_not_bound) :-
    subject_steps(importer_not_bound, actively_exploited_vulnerability, date(2027, 1, 5), not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_16), cite(eu_reg_2024_2847_art_19), cite(eu_reg_2024_2847_art_21)])).
test(importer_under_own_trademark_has_the_steps) :-
    subject_steps(importer_own_trademark, actively_exploited_vulnerability, date(2027, 1, 5), [step_due(early_warning, _, _), _, _, _]).
test(distributor_without_either_limb_is_not_bound) :-
    subject_steps(distributor_not_bound, actively_exploited_vulnerability, date(2027, 1, 5), not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_17), cite(eu_reg_2024_2847_art_20), cite(eu_reg_2024_2847_art_21)])).
test(distributor_modifier_has_the_steps) :-
    subject_steps(distributor_modifier, actively_exploited_vulnerability, date(2027, 1, 5), [step_due(early_warning, _, _), _, _, _]).
test(other_person_without_modification_is_not_bound) :-
    subject_steps(other_person_not_bound, actively_exploited_vulnerability, date(2027, 1, 5), not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_13), cite(eu_reg_2024_2847_art_22_1)])).
test(other_person_modifier_has_the_steps) :-
    subject_steps(other_person_modifier, actively_exploited_vulnerability, date(2027, 1, 5), [step_due(early_warning, _, _), _, _, _]).
test(unsure_role_without_modification_refers_on_the_role) :-
    subject_steps(role_unsure_referral, actively_exploited_vulnerability, date(2027, 1, 5), needs_legal_review(open_textured(economic_operator_role, cite(eu_reg_2024_2847_art_3_13)), _)).
test(unsure_role_modifier_has_the_steps) :-
    subject_steps(role_unsure_modifier, actively_exploited_vulnerability, date(2027, 1, 5), [step_due(early_warning, _, _), _, _, _]).
test(stated_manufacturer_has_the_steps) :-
    subject_steps(manufacturer_role_stated, actively_exploited_vulnerability, date(2027, 1, 5), [step_due(early_warning, _, _), _, _, _]).
test(early_warning_at_twenty_four_hours_is_on_time) :-
    subject_timeliness(early_warning_without_delay, actively_exploited_vulnerability, early_warning, 24, on_time).
test(early_warning_at_twenty_five_hours_is_late_on_the_hour_limit) :-
    subject_timeliness(early_warning_without_delay, actively_exploited_vulnerability, early_warning, 25, late(hour_limit)).
test(notification_at_seventy_two_hours_is_on_time) :-
    subject_timeliness(notification_without_delay, incident_impacting_product_security, notification, 72, on_time).
test(notification_at_seventy_three_hours_is_late_on_the_hour_limit) :-
    subject_timeliness(notification_without_delay, incident_impacting_product_security, notification, 73, late(hour_limit)).
test(early_warning_with_undue_delay_is_late) :-
    subject_timeliness(early_warning_with_delay, actively_exploited_vulnerability, early_warning, 5, late(without_undue_delay)).
test(unsure_undue_delay_refers) :-
    subject_timeliness(notification_unsure, actively_exploited_vulnerability, notification, 5, needs_legal_review(open_textured(notification_without_undue_delay, cite(eu_reg_2024_2847_art_14_2_b)), _)).
test(a_malformed_profile_is_refused) :-
    cra_art14_manufacturer_reporting_profile_for(malformed_profile, Profile),
    severe_incident_status(Profile, input_problems([duplicate_key(early_warning_without_undue_delay), unknown_key(colour)]), []).
test(a_well_formed_profile_gets_its_answer) :-
    cra_art14_manufacturer_reporting_profile_for(early_warning_without_delay, Profile),
    severe_incident_status(Profile, indeterminate([affects_protection_of_sensitive_or_important_data_or_functions]), []).

test(limb_a_false_is_not_severe_near_miss, fail) :-
    subject_status(not_severe_both_limbs, severe).
test(limb_b_true_is_not_not_severe, fail) :-
    subject_status(severe_by_limb_b, not_severe).
test(given_limb_b_beside_unsure_limb_a_names_no_key, fail) :-
    subject_status(severity_limb_a_unsure, indeterminate(_)).
test(the_day_before_no_step_is_due_near_miss, fail) :-
    subject_steps(manufacturer_role_absent, actively_exploited_vulnerability, date(2026, 9, 10), [_|_]).
test(a_not_severe_incident_has_no_step_near_miss, fail) :-
    subject_steps(not_severe_both_limbs, incident_impacting_product_security, date(2027, 1, 5), [_|_]).
test(importer_under_own_trademark_is_bound_near_miss, fail) :-
    subject_steps(importer_own_trademark, actively_exploited_vulnerability, date(2027, 1, 5), not_a_reporting_manufacturer(_)).
test(distributor_modifier_is_bound_near_miss, fail) :-
    subject_steps(distributor_modifier, actively_exploited_vulnerability, date(2027, 1, 5), not_a_reporting_manufacturer(_)).
test(other_person_modifier_is_bound_near_miss, fail) :-
    subject_steps(other_person_modifier, actively_exploited_vulnerability, date(2027, 1, 5), not_a_reporting_manufacturer(_)).
test(unsure_role_modifier_does_not_refer_near_miss, fail) :-
    subject_steps(role_unsure_modifier, actively_exploited_vulnerability, date(2027, 1, 5), needs_legal_review(_, _)).
test(absent_role_is_never_a_missing_key, fail) :-
    subject_steps(manufacturer_role_absent, actively_exploited_vulnerability, date(2027, 1, 5), indeterminate([economic_operator_role])).
test(early_warning_at_twenty_five_hours_is_not_on_time_near_miss, fail) :-
    subject_timeliness(early_warning_without_delay, actively_exploited_vulnerability, early_warning, 25, on_time).
test(notification_at_seventy_three_hours_is_not_on_time_near_miss, fail) :-
    subject_timeliness(notification_without_delay, incident_impacting_product_security, notification, 73, on_time).
test(early_warning_without_undue_delay_is_not_late_near_miss, fail) :-
    subject_timeliness(early_warning_without_delay, actively_exploited_vulnerability, early_warning, 5, late(_)).
test(given_undue_delay_does_not_refer_near_miss, fail) :-
    subject_timeliness(notification_without_delay, actively_exploited_vulnerability, notification, 5, needs_legal_review(_, _)).
test(a_well_formed_profile_is_not_refused_near_miss, fail) :-
    cra_art14_manufacturer_reporting_profile_for(early_warning_without_delay, Profile),
    severe_incident_status(Profile, input_problems(_), _).

cp_test_names([the_status_table_holds_both_severity_atoms, limb_a_true_is_severe, limb_a_false_is_not_severe, limb_b_true_is_severe, absent_limb_b_beside_unsure_limb_a_is_named, given_limb_b_beside_unsure_limb_a_refers, on_the_application_date_steps_are_due, the_day_before_the_steps_are_empty, a_severe_incident_has_steps, a_not_severe_incident_has_the_empty_list, importer_without_either_limb_is_not_bound, importer_under_own_trademark_has_the_steps, distributor_without_either_limb_is_not_bound, distributor_modifier_has_the_steps, other_person_without_modification_is_not_bound, other_person_modifier_has_the_steps, unsure_role_without_modification_refers_on_the_role, unsure_role_modifier_has_the_steps, stated_manufacturer_has_the_steps, early_warning_at_twenty_four_hours_is_on_time, early_warning_at_twenty_five_hours_is_late_on_the_hour_limit, notification_at_seventy_two_hours_is_on_time, notification_at_seventy_three_hours_is_late_on_the_hour_limit, early_warning_with_undue_delay_is_late, unsure_undue_delay_refers, a_malformed_profile_is_refused, a_well_formed_profile_gets_its_answer]).
cp_test_fail_names([limb_a_false_is_not_severe_near_miss, limb_b_true_is_not_not_severe, given_limb_b_beside_unsure_limb_a_names_no_key, the_day_before_no_step_is_due_near_miss, a_not_severe_incident_has_no_step_near_miss, importer_under_own_trademark_is_bound_near_miss, distributor_modifier_is_bound_near_miss, other_person_modifier_is_bound_near_miss, unsure_role_modifier_does_not_refer_near_miss, absent_role_is_never_a_missing_key, early_warning_at_twenty_five_hours_is_not_on_time_near_miss, notification_at_seventy_three_hours_is_not_on_time_near_miss, early_warning_without_undue_delay_is_not_late_near_miss, given_undue_delay_does_not_refer_near_miss, a_well_formed_profile_is_not_refused_near_miss]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
