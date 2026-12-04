% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_reporting_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_reporting_nis2_incident_reporting, [nis2_incident_reporting_status/2, nis2_incident_reporting_status_values/1, incident_significance/3, incident_reporting_steps/2, incident_reporting_steps_settled/3, reporting_step_timeliness/4]).
:- use_module(m__eu_nis2_incident_reporting_kernel, [nis2_incident_reporting_input_problems/2]).
:- use_module(m__eu_nis2_incident_reporting_fixtures, [nis2_incident_reporting_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    nis2_incident_reporting_status_values(StatusValues),
    StatusValues == [significant, not_significant].
test(limb_a_true_is_significant) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    nis2_incident_reporting_status(Profile, significant).
test(near_miss_limb_a_false_is_not_significant) :-
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    nis2_incident_reporting_status(Profile, not_significant).
test(limb_b_true_is_significant) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    incident_significance(Profile, significant, [cite(eu_dir_2022_2555_art_23_3_b)]).
test(near_miss_limb_b_false_refers_the_unsure_limb_a) :-
    nis2_incident_reporting_profile_for(limb_b_false_limb_a_unsure, Profile),
    incident_significance(Profile, needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(eu_dir_2022_2555_art_23_3_a)), [inputs_relied_on([severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false])]), []).
test(a_recorded_true_is_significant) :-
    nis2_incident_reporting_profile_for(recorded_significant_both_limbs_false, Profile),
    nis2_incident_reporting_status(Profile, significant).
test(near_miss_a_recorded_false_is_not_significant) :-
    nis2_incident_reporting_profile_for(recorded_not_significant_both_limbs_false, Profile),
    nis2_incident_reporting_status(Profile, not_significant).
test(a_recorded_false_beside_limb_b_true_is_significant) :-
    nis2_incident_reporting_profile_for(recorded_not_significant_beside_limb_b_true, Profile),
    incident_significance(Profile, significant, [cite(eu_dir_2022_2555_art_23_3_b)]).
test(near_miss_a_recorded_false_alone_asks_for_limb_a) :-
    incident_significance([attribute(incident_classified_as_significant, false)], indeterminate([severe_operational_disruption_or_financial_loss]), []).
test(an_absent_limb_a_is_named_beside_an_unsure_limb_b) :-
    nis2_incident_reporting_profile_for(limb_a_absent_limb_b_unsure, Profile),
    incident_significance(Profile, indeterminate([severe_operational_disruption_or_financial_loss]), []).
test(near_miss_limb_a_false_refers_the_unsure_limb_b) :-
    incident_significance([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, unsure)], needs_legal_review(open_textured(considerable_damage_to_other_persons, cite(eu_dir_2022_2555_art_23_3_b)), [inputs_relied_on([severe_operational_disruption_or_financial_loss - false, considerable_damage_to_other_persons - unsure])]), []).
test(a_trust_service_provider_notifies_within_twenty_four_hours) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    incident_reporting_steps(Profile, Steps),
    member(step_due(incident_notification, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4)), Steps).
test(near_miss_an_ordinary_entity_notifies_within_seventy_two_hours) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    incident_reporting_steps(Profile, Steps),
    member(step_due(incident_notification, hours_after_awareness(72), cite(eu_dir_2022_2555_art_23_4_b)), Steps).
test(an_ongoing_incident_adds_a_progress_report) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    incident_reporting_steps(Profile, Steps),
    member(step_due(progress_report, at_final_report_due, cite(eu_dir_2022_2555_art_23_4_e)), Steps).
test(near_miss_a_finished_incident_has_four_steps) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    incident_reporting_steps(Profile, Steps),
    length(Steps, 4).
test(an_unsure_limb_names_the_trust_service_key_first) :-
    nis2_incident_reporting_profile_for(limb_a_unsure_trust_service_absent, Profile),
    incident_reporting_steps(Profile, indeterminate([trust_service_provider_incident_affects_trust_services])).
test(near_miss_both_step_keys_given_refers) :-
    nis2_incident_reporting_profile_for(limb_b_false_limb_a_unsure, Profile),
    incident_reporting_steps(Profile, needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(eu_dir_2022_2555_art_23_3_a)), [inputs_relied_on([severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false])])).
test(settled_steps_wait_on_an_absent_trust_service_key) :-
    nis2_incident_reporting_profile_for(significant_trust_service_absent, Profile),
    incident_reporting_steps_settled(Profile, _, [trust_service_provider_incident_affects_trust_services]).
test(near_miss_a_given_trust_service_key_waits_on_the_ongoing_key) :-
    nis2_incident_reporting_profile_for(significant_ongoing_absent, Profile),
    incident_reporting_steps_settled(Profile, _, [incident_ongoing_at_final_report_due]).
test(an_early_warning_at_twenty_four_hours_is_on_time) :-
    reporting_step_timeliness([attribute(early_warning_without_undue_delay, true)], early_warning, 24, on_time).
test(near_miss_an_early_warning_at_twenty_five_hours_is_late) :-
    reporting_step_timeliness([attribute(early_warning_without_undue_delay, true)], early_warning, 25, late(hour_limit)).
test(a_trust_service_notification_at_twenty_four_hours_is_on_time) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    reporting_step_timeliness(Profile, incident_notification, 24, on_time).
test(near_miss_a_trust_service_notification_at_twenty_five_hours_is_late) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    reporting_step_timeliness(Profile, incident_notification, 25, late(hour_limit)).
test(an_ordinary_notification_at_seventy_two_hours_is_on_time) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, on_time).
test(near_miss_an_ordinary_notification_at_seventy_three_hours_is_late) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, late(hour_limit)).
test(an_early_warning_without_undue_delay_is_on_time) :-
    reporting_step_timeliness([attribute(early_warning_without_undue_delay, true)], early_warning, 10, on_time).
test(near_miss_an_early_warning_with_undue_delay_is_late) :-
    reporting_step_timeliness([attribute(early_warning_without_undue_delay, false)], early_warning, 10, late(without_undue_delay)).
test(a_crisp_key_given_unsure_is_an_input_problem) :-
    nis2_incident_reporting_profile_for(crisp_key_given_unsure, Profile),
    incident_significance(Profile, input_problems([wrong_type(trust_service_provider_incident_affects_trust_services)]), []).
test(near_miss_a_crisp_key_given_true_has_no_problem) :-
    nis2_incident_reporting_input_problems([attribute(severe_operational_disruption_or_financial_loss, true), attribute(trust_service_provider_incident_affects_trust_services, true)], []).

test(near_miss_limb_a_false_is_never_significant, fail) :-
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    nis2_incident_reporting_status(Profile, significant).
test(near_miss_limb_b_false_is_not_significant, fail) :-
    nis2_incident_reporting_profile_for(limb_b_false_limb_a_unsure, Profile),
    incident_significance(Profile, significant, _).
test(near_miss_a_recorded_false_never_switches_significance_on, fail) :-
    nis2_incident_reporting_profile_for(recorded_not_significant_both_limbs_false, Profile),
    nis2_incident_reporting_status(Profile, significant).
test(near_miss_a_recorded_false_alone_is_not_significant, fail) :-
    incident_significance([attribute(incident_classified_as_significant, false)], significant, _).
test(near_miss_limb_a_false_names_no_missing_key, fail) :-
    incident_significance([attribute(severe_operational_disruption_or_financial_loss, false), attribute(considerable_damage_to_other_persons, unsure)], indeterminate(_), _).
test(near_miss_an_ordinary_entity_has_no_twenty_four_hour_notification, fail) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    incident_reporting_steps(Profile, Steps),
    member(step_due(incident_notification, hours_after_awareness(24), _), Steps).
test(near_miss_a_finished_incident_has_no_progress_report, fail) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    incident_reporting_steps(Profile, Steps),
    member(step_due(progress_report, _, _), Steps).
test(near_miss_both_step_keys_given_names_no_missing_key, fail) :-
    nis2_incident_reporting_profile_for(limb_b_false_limb_a_unsure, Profile),
    incident_reporting_steps(Profile, indeterminate(_)).
test(near_miss_a_given_trust_service_key_does_not_wait, fail) :-
    nis2_incident_reporting_profile_for(significant_ongoing_absent, Profile),
    incident_reporting_steps_settled(Profile, _, [trust_service_provider_incident_affects_trust_services]).
test(near_miss_an_early_warning_at_twenty_five_hours_is_not_on_time, fail) :-
    reporting_step_timeliness([attribute(early_warning_without_undue_delay, true)], early_warning, 25, on_time).
test(near_miss_a_trust_service_notification_at_twenty_five_hours_is_not_on_time, fail) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    reporting_step_timeliness(Profile, incident_notification, 25, on_time).
test(near_miss_an_ordinary_notification_at_seventy_three_hours_is_not_on_time, fail) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, on_time).
test(near_miss_an_early_warning_with_undue_delay_is_not_on_time, fail) :-
    reporting_step_timeliness([attribute(early_warning_without_undue_delay, false)], early_warning, 10, on_time).
test(near_miss_a_crisp_key_given_true_is_not_an_input_problem, fail) :-
    incident_significance([attribute(severe_operational_disruption_or_financial_loss, true), attribute(trust_service_provider_incident_affects_trust_services, true)], input_problems(_), _).

cp_test_names([the_status_table_has_a_near_miss_atom, limb_a_true_is_significant, near_miss_limb_a_false_is_not_significant, limb_b_true_is_significant, near_miss_limb_b_false_refers_the_unsure_limb_a, a_recorded_true_is_significant, near_miss_a_recorded_false_is_not_significant, a_recorded_false_beside_limb_b_true_is_significant, near_miss_a_recorded_false_alone_asks_for_limb_a, an_absent_limb_a_is_named_beside_an_unsure_limb_b, near_miss_limb_a_false_refers_the_unsure_limb_b, a_trust_service_provider_notifies_within_twenty_four_hours, near_miss_an_ordinary_entity_notifies_within_seventy_two_hours, an_ongoing_incident_adds_a_progress_report, near_miss_a_finished_incident_has_four_steps, an_unsure_limb_names_the_trust_service_key_first, near_miss_both_step_keys_given_refers, settled_steps_wait_on_an_absent_trust_service_key, near_miss_a_given_trust_service_key_waits_on_the_ongoing_key, an_early_warning_at_twenty_four_hours_is_on_time, near_miss_an_early_warning_at_twenty_five_hours_is_late, a_trust_service_notification_at_twenty_four_hours_is_on_time, near_miss_a_trust_service_notification_at_twenty_five_hours_is_late, an_ordinary_notification_at_seventy_two_hours_is_on_time, near_miss_an_ordinary_notification_at_seventy_three_hours_is_late, an_early_warning_without_undue_delay_is_on_time, near_miss_an_early_warning_with_undue_delay_is_late, a_crisp_key_given_unsure_is_an_input_problem, near_miss_a_crisp_key_given_true_has_no_problem]).
cp_test_fail_names([near_miss_limb_a_false_is_never_significant, near_miss_limb_b_false_is_not_significant, near_miss_a_recorded_false_never_switches_significance_on, near_miss_a_recorded_false_alone_is_not_significant, near_miss_limb_a_false_names_no_missing_key, near_miss_an_ordinary_entity_has_no_twenty_four_hour_notification, near_miss_a_finished_incident_has_no_progress_report, near_miss_both_step_keys_given_names_no_missing_key, near_miss_a_given_trust_service_key_does_not_wait, near_miss_an_early_warning_at_twenty_five_hours_is_not_on_time, near_miss_a_trust_service_notification_at_twenty_five_hours_is_not_on_time, near_miss_an_ordinary_notification_at_seventy_three_hours_is_not_on_time, near_miss_an_early_warning_with_undue_delay_is_not_on_time, near_miss_a_crisp_key_given_true_is_not_an_input_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
