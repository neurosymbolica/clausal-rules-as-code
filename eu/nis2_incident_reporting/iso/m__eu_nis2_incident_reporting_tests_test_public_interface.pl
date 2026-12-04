% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_reporting_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_reporting_nis2_incident_reporting, [decide_nis2_incident_reporting/2, nis2_incident_reporting_status/2, nis2_incident_reporting_checklist/2, nis2_incident_reporting_decision_resolvable/1, nis2_incident_reporting_status_values/1, incident_significance/3, incident_reporting_steps/2, incident_reporting_steps_settled/3, reporting_step_timeliness/4]).
:- use_module(m__eu_nis2_incident_reporting_fixtures, [nis2_incident_reporting_subject/1, nis2_incident_reporting_profile_for/2, nis2_incident_reporting_assess/2]).
:- use_module(m__eu_nis2_incident_reporting_queries, [nis2_incident_reporting_what_if/4]).
:- use_module(m__eu_nis2_incident_reporting_kernel, [nis2_incident_reporting_input_problems/2]).

ordinary_entity_steps([step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(incident_notification, hours_after_awareness(72), cite(eu_dir_2022_2555_art_23_4_b)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d))]).

trust_service_ongoing_steps([step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(incident_notification, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d)), step_due(progress_report, at_final_report_due, cite(eu_dir_2022_2555_art_23_4_e)), step_due(final_report_after_handling, months_after_handling(1), cite(eu_dir_2022_2555_art_23_4_e))]).

steps_waiting_on_trust_service([step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d))]).

steps_waiting_on_ongoing([step_due(early_warning, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4_a)), step_due(incident_notification, hours_after_awareness(24), cite(eu_dir_2022_2555_art_23_4)), step_due(intermediate_report, on_request_of_csirt_or_competent_authority, cite(eu_dir_2022_2555_art_23_4_c)), step_due(final_report, months_after_notification(1), cite(eu_dir_2022_2555_art_23_4_d))]).

test(ordinary_entity_limb_a_true_is_significant_citing_point_a) :-
    nis2_incident_reporting_assess(ordinary_entity_limb_a_true, nis2_incident_reporting_verdict(significant, [cite(eu_dir_2022_2555_art_23_3_a)])).
test(control_both_limbs_false_is_not_significant) :-
    nis2_incident_reporting_assess(ordinary_entity_both_limbs_false, nis2_incident_reporting_verdict(not_significant, [cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)])).
test(trust_service_limb_b_true_is_significant_citing_point_b) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    incident_significance(Profile, significant, [cite(eu_dir_2022_2555_art_23_3_b)]).
test(control_limb_b_false_with_limb_a_unsure_refers) :-
    nis2_incident_reporting_profile_for(limb_b_false_limb_a_unsure, Profile),
    incident_significance(Profile, needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(eu_dir_2022_2555_art_23_3_a)), [inputs_relied_on([severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false])]), []).
test(recorded_significant_settles_significance) :-
    nis2_incident_reporting_profile_for(recorded_significant_both_limbs_false, Profile),
    incident_significance(Profile, significant, [cite(eu_dir_2022_2555_art_23_3), cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)]).
test(control_recorded_not_significant_changes_nothing) :-
    nis2_incident_reporting_profile_for(recorded_not_significant_both_limbs_false, Profile),
    incident_significance(Profile, not_significant, [cite(eu_dir_2022_2555_art_23_3_a), cite(eu_dir_2022_2555_art_23_3_b)]).
test(recorded_false_beside_limb_b_true_is_significant_citing_point_b) :-
    nis2_incident_reporting_profile_for(recorded_not_significant_beside_limb_b_true, Profile),
    incident_significance(Profile, significant, [cite(eu_dir_2022_2555_art_23_3_b)]).
test(absent_limb_a_is_named_before_an_unsure_limb_b) :-
    nis2_incident_reporting_profile_for(limb_a_absent_limb_b_unsure, Profile),
    incident_significance(Profile, indeterminate([severe_operational_disruption_or_financial_loss]), []).
test(duplicate_and_unknown_key_are_input_problems) :-
    nis2_incident_reporting_profile_for(duplicate_and_unknown_key, Profile),
    incident_significance(Profile, input_problems([duplicate_key(severe_operational_disruption_or_financial_loss), unknown_key(entity_size)]), []).
test(crisp_key_given_unsure_is_a_wrong_type) :-
    nis2_incident_reporting_profile_for(crisp_key_given_unsure, Profile),
    nis2_incident_reporting_input_problems(Profile, [wrong_type(trust_service_provider_incident_affects_trust_services)]).
test(crisp_key_given_unsure_gives_input_problems_even_beside_limb_a_true) :-
    nis2_incident_reporting_profile_for(crisp_key_given_unsure, Profile),
    incident_significance(Profile, input_problems([wrong_type(trust_service_provider_incident_affects_trust_services)]), []).
test(a_well_formed_fixture_has_no_input_problem) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    nis2_incident_reporting_input_problems(Profile, []).
test(profile_not_a_list_is_a_wrong_type) :-
    nis2_incident_reporting_profile_for(profile_not_a_list, Profile),
    nis2_incident_reporting_input_problems(Profile, [wrong_type(profile)]).
test(profile_not_a_list_gives_input_problems_in_the_verdict) :-
    nis2_incident_reporting_assess(profile_not_a_list, nis2_incident_reporting_verdict(input_problems([wrong_type(profile)]), [])).
test(the_status_vocabulary) :-
    nis2_incident_reporting_status_values([significant, not_significant]).
test(a_provenance_element_may_follow_the_relied_on_inputs) :-
    nis2_incident_reporting_profile_for(limb_b_false_limb_a_unsure, Profile),
    incident_significance(Profile, needs_legal_review(Reason, [inputs_relied_on(Pairs)]), []),
    Context = [inputs_relied_on(Pairs), provenance(significance_route, [cite(eu_dir_2022_2555_art_23_3_a)])],
    Context = [inputs_relied_on(ScoredPairs), provenance(Clause, Citations)],
    ScoredPairs == [severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false],
    Clause == significance_route,
    Citations == [cite(eu_dir_2022_2555_art_23_3_a)],
    Reason == open_textured(severe_operational_disruption_or_financial_loss, cite(eu_dir_2022_2555_art_23_3_a)).
test(ordinary_entity_checklist_cites_each_ground) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    nis2_incident_reporting_checklist(Profile, [item(operational_or_financial_limb, met, cite(eu_dir_2022_2555_art_23_3_a)), item(damage_to_other_persons_limb, unmet(limb_not_met), cite(eu_dir_2022_2555_art_23_3_b)), item(recorded_classification, unmet(not_recorded), cite(eu_dir_2022_2555_art_23_3))]).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, nis2_incident_reporting_subject(Subject), Subjects),
    findall(Subject, (nis2_incident_reporting_subject(Subject), nis2_incident_reporting_profile_for(Subject, Profile), nis2_incident_reporting_checklist(Profile, [_|_])), WithChecklist),
    WithChecklist == Subjects.
test(every_subject_is_resolvable) :-
    findall(Subject, nis2_incident_reporting_subject(Subject), Subjects),
    findall(Subject, (nis2_incident_reporting_subject(Subject), nis2_incident_reporting_profile_for(Subject, Profile), nis2_incident_reporting_decision_resolvable(Profile)), Resolvable),
    Resolvable == Subjects.
test(what_if_limb_a_true_flips_the_control_to_significant) :-
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    nis2_incident_reporting_what_if(Profile, severe_operational_disruption_or_financial_loss, true, significant).
test(what_if_limb_a_false_keeps_the_control_not_significant) :-
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    nis2_incident_reporting_what_if(Profile, severe_operational_disruption_or_financial_loss, false, not_significant).
test(ordinary_entity_steps_have_a_seventy_two_hour_notification) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    ordinary_entity_steps(Expected),
    incident_reporting_steps(Profile, Expected).
test(control_not_significant_has_no_step) :-
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    incident_reporting_steps(Profile, []).
test(trust_service_ongoing_steps_have_a_twenty_four_hour_notification_and_point_e) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    trust_service_ongoing_steps(Expected),
    incident_reporting_steps(Profile, Expected).
test(control_unsure_limb_steps_refer_once_both_step_keys_are_given) :-
    nis2_incident_reporting_profile_for(limb_b_false_limb_a_unsure, Profile),
    incident_reporting_steps(Profile, needs_legal_review(open_textured(severe_operational_disruption_or_financial_loss, cite(eu_dir_2022_2555_art_23_3_a)), [inputs_relied_on([severe_operational_disruption_or_financial_loss - unsure, considerable_damage_to_other_persons - false])])).
test(recorded_significant_has_the_ordinary_steps) :-
    nis2_incident_reporting_profile_for(recorded_significant_both_limbs_false, Profile),
    ordinary_entity_steps(Expected),
    incident_reporting_steps(Profile, Expected).
test(control_recorded_not_significant_has_no_step) :-
    nis2_incident_reporting_profile_for(recorded_not_significant_both_limbs_false, Profile),
    incident_reporting_steps(Profile, []).
test(significant_with_trust_service_absent_names_it) :-
    nis2_incident_reporting_profile_for(significant_trust_service_absent, Profile),
    incident_reporting_steps(Profile, indeterminate([trust_service_provider_incident_affects_trust_services])).
test(control_significant_with_ongoing_absent_names_ongoing) :-
    nis2_incident_reporting_profile_for(significant_ongoing_absent, Profile),
    incident_reporting_steps(Profile, indeterminate([incident_ongoing_at_final_report_due])).
test(unsure_limb_names_the_trust_service_key_before_referral) :-
    nis2_incident_reporting_profile_for(limb_a_unsure_trust_service_absent, Profile),
    incident_reporting_steps(Profile, indeterminate([trust_service_provider_incident_affects_trust_services])).
test(absent_limb_a_is_named_by_the_steps) :-
    nis2_incident_reporting_profile_for(limb_a_absent_limb_b_unsure, Profile),
    incident_reporting_steps(Profile, indeterminate([severe_operational_disruption_or_financial_loss])).
test(steps_report_input_problems) :-
    nis2_incident_reporting_profile_for(profile_not_a_list, Profile),
    incident_reporting_steps(Profile, input_problems([wrong_type(profile)])).
test(settled_steps_wait_on_the_trust_service_key) :-
    nis2_incident_reporting_profile_for(significant_trust_service_absent, Profile),
    steps_waiting_on_trust_service(Expected),
    incident_reporting_steps_settled(Profile, Expected, [trust_service_provider_incident_affects_trust_services]).
test(control_settled_steps_wait_on_the_ongoing_key_only) :-
    nis2_incident_reporting_profile_for(significant_ongoing_absent, Profile),
    steps_waiting_on_ongoing(Expected),
    incident_reporting_steps_settled(Profile, Expected, [incident_ongoing_at_final_report_due]).
test(settled_steps_beside_a_recorded_false_and_limb_b_true) :-
    nis2_incident_reporting_profile_for(recorded_not_significant_beside_limb_b_true, Profile),
    steps_waiting_on_trust_service(Expected),
    incident_reporting_steps_settled(Profile, Expected, [trust_service_provider_incident_affects_trust_services]).
test(settled_steps_equal_the_steps_when_nothing_waits) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    trust_service_ongoing_steps(Expected),
    incident_reporting_steps_settled(Profile, Expected, []).
test(settled_steps_keep_the_significance_question) :-
    nis2_incident_reporting_profile_for(limb_a_unsure_trust_service_absent, Profile),
    incident_reporting_steps_settled(Profile, indeterminate([trust_service_provider_incident_affects_trust_services]), []).
test(settled_steps_for_an_incident_that_is_not_significant) :-
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    incident_reporting_steps_settled(Profile, [], []).
test(settled_steps_report_input_problems) :-
    nis2_incident_reporting_profile_for(duplicate_and_unknown_key, Profile),
    incident_reporting_steps_settled(Profile, input_problems([duplicate_key(severe_operational_disruption_or_financial_loss), unknown_key(entity_size)]), []).
test(early_warning_at_twenty_four_hours_is_on_time) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, early_warning, 24, on_time).
test(early_warning_at_twenty_five_hours_is_late) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, early_warning, 25, late(hour_limit)).
test(ordinary_notification_at_seventy_two_hours_is_on_time) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, on_time).
test(ordinary_notification_at_seventy_three_hours_is_late) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, late(hour_limit)).
test(trust_service_notification_at_twenty_four_hours_is_on_time) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    reporting_step_timeliness(Profile, incident_notification, 24, on_time).
test(trust_service_notification_at_twenty_five_hours_is_late) :-
    nis2_incident_reporting_profile_for(trust_service_limb_b_true_ongoing, Profile),
    reporting_step_timeliness(Profile, incident_notification, 25, late(hour_limit)).
test(notification_at_twenty_four_hours_does_not_read_the_absent_trust_service_key) :-
    nis2_incident_reporting_profile_for(significant_trust_service_absent, Profile),
    reporting_step_timeliness(Profile, incident_notification, 24, indeterminate([incident_notification_without_undue_delay])).
test(notification_at_twenty_five_hours_needs_the_trust_service_key) :-
    nis2_incident_reporting_profile_for(significant_trust_service_absent, Profile),
    reporting_step_timeliness(Profile, incident_notification, 25, indeterminate([trust_service_provider_incident_affects_trust_services])).
test(notification_at_seventy_two_hours_needs_the_trust_service_key) :-
    nis2_incident_reporting_profile_for(significant_trust_service_absent, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, indeterminate([trust_service_provider_incident_affects_trust_services])).
test(notification_at_seventy_three_hours_is_late_whatever_the_trust_service_key) :-
    nis2_incident_reporting_profile_for(significant_trust_service_absent, Profile),
    reporting_step_timeliness(Profile, incident_notification, 73, late(hour_limit)).
test(early_warning_names_its_absent_judgement) :-
    nis2_incident_reporting_profile_for(significant_trust_service_absent, Profile),
    reporting_step_timeliness(Profile, early_warning, 24, indeterminate([early_warning_without_undue_delay])).
test(unsure_early_warning_at_twenty_four_hours_refers) :-
    nis2_incident_reporting_profile_for(early_warning_unsure, Profile),
    reporting_step_timeliness(Profile, early_warning, 24, needs_legal_review(open_textured(early_warning_without_undue_delay, cite(eu_dir_2022_2555_art_23_4_a)), [inputs_relied_on([early_warning_without_undue_delay - unsure])])).
test(unsure_early_warning_at_twenty_five_hours_is_late_without_referral) :-
    nis2_incident_reporting_profile_for(early_warning_unsure, Profile),
    reporting_step_timeliness(Profile, early_warning, 25, late(hour_limit)).
test(notification_with_undue_delay_is_late_inside_the_limit) :-
    nis2_incident_reporting_profile_for(early_warning_unsure, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, late(without_undue_delay)).
test(an_unknown_step_is_a_wrong_type) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, final_report, 3, input_problems([wrong_type(step)])).
test(a_negative_hour_count_is_a_wrong_type) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, early_warning, -1, input_problems([wrong_type(hours_elapsed)])).
test(profile_problems_come_before_argument_problems) :-
    nis2_incident_reporting_profile_for(profile_not_a_list, Profile),
    reporting_step_timeliness(Profile, final_report, -1, input_problems([wrong_type(profile), wrong_type(step), wrong_type(hours_elapsed)])).
test(significance_yields_one_solution_per_subject) :-
    findall(Count, (nis2_incident_reporting_subject(Subject), nis2_incident_reporting_profile_for(Subject, Profile), findall(Status - Citations, incident_significance(Profile, Status, Citations), Answers), length(Answers, Count)), Counts),
    sort(Counts, [1]).
test(steps_yield_one_solution_per_subject) :-
    findall(Count, (nis2_incident_reporting_subject(Subject), nis2_incident_reporting_profile_for(Subject, Profile), findall(Steps, incident_reporting_steps(Profile, Steps), Answers), length(Answers, Count)), Counts),
    sort(Counts, [1]).
test(settled_steps_yield_one_solution_per_subject) :-
    findall(Count, (nis2_incident_reporting_subject(Subject), nis2_incident_reporting_profile_for(Subject, Profile), findall(Steps - WaitingKeys, incident_reporting_steps_settled(Profile, Steps, WaitingKeys), Answers), length(Answers, Count)), Counts),
    sort(Counts, [1]).
test(timeliness_yields_one_solution_per_subject_and_boundary) :-
    findall(Count, (nis2_incident_reporting_subject(Subject), nis2_incident_reporting_profile_for(Subject, Profile), member(Step, [early_warning, incident_notification]), member(HoursElapsed, [24, 25, 72, 73]), findall(Result, reporting_step_timeliness(Profile, Step, HoursElapsed, Result), Answers), length(Answers, Count)), Counts),
    sort(Counts, [1]).
test(every_subject_has_one_profile) :-
    findall(Count, (nis2_incident_reporting_subject(Subject), findall(Profile, nis2_incident_reporting_profile_for(Subject, Profile), Profiles), length(Profiles, Count)), Counts),
    sort(Counts, [1]).

test(ordinary_entity_limb_a_true_is_not_not_significant, fail) :-
    nis2_incident_reporting_assess(ordinary_entity_limb_a_true, nis2_incident_reporting_verdict(not_significant, _)).
test(control_both_limbs_false_is_not_significant_status, fail) :-
    nis2_incident_reporting_status(_, _),
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    nis2_incident_reporting_status(Profile, significant).
test(control_limb_b_false_with_limb_a_unsure_is_not_significant_yet, fail) :-
    nis2_incident_reporting_profile_for(limb_b_false_limb_a_unsure, Profile),
    incident_significance(Profile, significant, _).
test(control_recorded_not_significant_is_not_significant, fail) :-
    nis2_incident_reporting_profile_for(recorded_not_significant_both_limbs_false, Profile),
    incident_significance(Profile, significant, _).
test(absent_limb_a_does_not_refer, fail) :-
    nis2_incident_reporting_profile_for(limb_a_absent_limb_b_unsure, Profile),
    incident_significance(Profile, needs_legal_review(_, _), _).
test(duplicate_and_unknown_key_is_not_significant_either_way, fail) :-
    nis2_incident_reporting_profile_for(duplicate_and_unknown_key, Profile),
    incident_significance(Profile, significant, _).
test(this_order_emits_no_provenance_element, fail) :-
    nis2_incident_reporting_profile_for(limb_b_false_limb_a_unsure, Profile),
    incident_significance(Profile, needs_legal_review(_, [_, provenance(_, _)]), _).
test(control_not_significant_has_not_the_ordinary_steps, fail) :-
    nis2_incident_reporting_profile_for(ordinary_entity_both_limbs_false, Profile),
    ordinary_entity_steps(Expected),
    incident_reporting_steps(Profile, Expected).
test(control_significant_with_ongoing_absent_does_not_name_trust_service, fail) :-
    nis2_incident_reporting_profile_for(significant_ongoing_absent, Profile),
    incident_reporting_steps(Profile, indeterminate([trust_service_provider_incident_affects_trust_services])).
test(control_settled_steps_do_not_wait_on_the_given_trust_service_key, fail) :-
    nis2_incident_reporting_profile_for(significant_ongoing_absent, Profile),
    incident_reporting_steps_settled(Profile, _, [trust_service_provider_incident_affects_trust_services]).
test(early_warning_at_twenty_five_hours_is_not_on_time, fail) :-
    nis2_incident_reporting_profile_for(ordinary_entity_limb_a_true, Profile),
    reporting_step_timeliness(Profile, early_warning, 25, on_time).
test(notification_with_undue_delay_is_not_on_time, fail) :-
    nis2_incident_reporting_profile_for(early_warning_unsure, Profile),
    reporting_step_timeliness(Profile, incident_notification, 72, on_time).

cp_test_names([ordinary_entity_limb_a_true_is_significant_citing_point_a, control_both_limbs_false_is_not_significant, trust_service_limb_b_true_is_significant_citing_point_b, control_limb_b_false_with_limb_a_unsure_refers, recorded_significant_settles_significance, control_recorded_not_significant_changes_nothing, recorded_false_beside_limb_b_true_is_significant_citing_point_b, absent_limb_a_is_named_before_an_unsure_limb_b, duplicate_and_unknown_key_are_input_problems, crisp_key_given_unsure_is_a_wrong_type, crisp_key_given_unsure_gives_input_problems_even_beside_limb_a_true, a_well_formed_fixture_has_no_input_problem, profile_not_a_list_is_a_wrong_type, profile_not_a_list_gives_input_problems_in_the_verdict, the_status_vocabulary, a_provenance_element_may_follow_the_relied_on_inputs, ordinary_entity_checklist_cites_each_ground, every_subject_has_a_non_empty_checklist, every_subject_is_resolvable, what_if_limb_a_true_flips_the_control_to_significant, what_if_limb_a_false_keeps_the_control_not_significant, ordinary_entity_steps_have_a_seventy_two_hour_notification, control_not_significant_has_no_step, trust_service_ongoing_steps_have_a_twenty_four_hour_notification_and_point_e, control_unsure_limb_steps_refer_once_both_step_keys_are_given, recorded_significant_has_the_ordinary_steps, control_recorded_not_significant_has_no_step, significant_with_trust_service_absent_names_it, control_significant_with_ongoing_absent_names_ongoing, unsure_limb_names_the_trust_service_key_before_referral, absent_limb_a_is_named_by_the_steps, steps_report_input_problems, settled_steps_wait_on_the_trust_service_key, control_settled_steps_wait_on_the_ongoing_key_only, settled_steps_beside_a_recorded_false_and_limb_b_true, settled_steps_equal_the_steps_when_nothing_waits, settled_steps_keep_the_significance_question, settled_steps_for_an_incident_that_is_not_significant, settled_steps_report_input_problems, early_warning_at_twenty_four_hours_is_on_time, early_warning_at_twenty_five_hours_is_late, ordinary_notification_at_seventy_two_hours_is_on_time, ordinary_notification_at_seventy_three_hours_is_late, trust_service_notification_at_twenty_four_hours_is_on_time, trust_service_notification_at_twenty_five_hours_is_late, notification_at_twenty_four_hours_does_not_read_the_absent_trust_service_key, notification_at_twenty_five_hours_needs_the_trust_service_key, notification_at_seventy_two_hours_needs_the_trust_service_key, notification_at_seventy_three_hours_is_late_whatever_the_trust_service_key, early_warning_names_its_absent_judgement, unsure_early_warning_at_twenty_four_hours_refers, unsure_early_warning_at_twenty_five_hours_is_late_without_referral, notification_with_undue_delay_is_late_inside_the_limit, an_unknown_step_is_a_wrong_type, a_negative_hour_count_is_a_wrong_type, profile_problems_come_before_argument_problems, significance_yields_one_solution_per_subject, steps_yield_one_solution_per_subject, settled_steps_yield_one_solution_per_subject, timeliness_yields_one_solution_per_subject_and_boundary, every_subject_has_one_profile]).
cp_test_fail_names([ordinary_entity_limb_a_true_is_not_not_significant, control_both_limbs_false_is_not_significant_status, control_limb_b_false_with_limb_a_unsure_is_not_significant_yet, control_recorded_not_significant_is_not_significant, absent_limb_a_does_not_refer, duplicate_and_unknown_key_is_not_significant_either_way, this_order_emits_no_provenance_element, control_not_significant_has_not_the_ordinary_steps, control_significant_with_ongoing_absent_does_not_name_trust_service, control_settled_steps_do_not_wait_on_the_given_trust_service_key, early_warning_at_twenty_five_hours_is_not_on_time, notification_with_undue_delay_is_not_on_time]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
