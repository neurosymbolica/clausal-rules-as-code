% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_cra_art14_manufacturer_reporting_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_cra_art14_manufacturer_reporting_cra_art14_manufacturer_reporting, [decide_cra_art14_manufacturer_reporting/2, cra_art14_manufacturer_reporting_status/2, cra_art14_manufacturer_reporting_checklist/2, cra_art14_manufacturer_reporting_decision_resolvable/1, cra_art14_manufacturer_reporting_status_values/1, severe_incident_status/3, manufacturer_reporting_steps/4, manufacturer_reporting_step_timeliness/5]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_fixtures, [cra_art14_manufacturer_reporting_subject/1, cra_art14_manufacturer_reporting_profile_for/2, cra_art14_manufacturer_reporting_assess/2]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_kernel, [cra_art14_manufacturer_reporting_input_problems/2]).

vulnerability_steps([step_due(early_warning, hours_after_awareness(24), cite(eu_reg_2024_2847_art_14_2_a)), step_due(notification, hours_after_awareness(72), cite(eu_reg_2024_2847_art_14_2_b)), step_due(final_report, days_after_measure_available(14), cite(eu_reg_2024_2847_art_14_2_c)), step_due(intermediate_report, on_request_of_coordinator_csirt, cite(eu_reg_2024_2847_art_14_6))]).

incident_steps([step_due(early_warning, hours_after_awareness(24), cite(eu_reg_2024_2847_art_14_4_a)), step_due(notification, hours_after_awareness(72), cite(eu_reg_2024_2847_art_14_4_b)), step_due(final_report, months_after_notification(1), cite(eu_reg_2024_2847_art_14_4_c)), step_due(intermediate_report, on_request_of_coordinator_csirt, cite(eu_reg_2024_2847_art_14_6))]).

subject_steps(Subject, Event, AwarenessDate, Answers) :-
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    findall(Steps, manufacturer_reporting_steps(Profile, Event, AwarenessDate, Steps), Answers).

subject_timeliness(Subject, Event, StepName, HoursElapsed, Answers) :-
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    findall(Result, manufacturer_reporting_step_timeliness(Profile, Event, StepName, HoursElapsed, Result), Answers).

subject_severity(Subject, Answers) :-
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    findall(Status - Citations, severe_incident_status(Profile, Status, Citations), Answers).

test(every_subject_has_exactly_one_facade_verdict) :-
    findall(Subject, cra_art14_manufacturer_reporting_subject(Subject), Subjects),
    Subjects = [_FirstSubject|_OtherSubjects],
    length(Subjects, SubjectCount),
    findall(Subject - Verdict, (member(Subject, Subjects), cra_art14_manufacturer_reporting_assess(Subject, Verdict)), Verdicts),
    length(Verdicts, SubjectCount).
test(status_values_are_the_two_final_atoms) :-
    cra_art14_manufacturer_reporting_status_values([severe, not_severe]).
test(limb_a_subject_is_severe) :-
    subject_severity(severe_by_limb_a, Answers),
    Answers == [severe - [cite(eu_reg_2024_2847_art_14_5)]].
test(both_limbs_false_control_is_not_severe) :-
    subject_severity(not_severe_both_limbs, Answers),
    Answers == [not_severe - [cite(eu_reg_2024_2847_art_14_5_a), cite(eu_reg_2024_2847_art_14_5_b)]].
test(limb_b_subject_is_severe) :-
    cra_art14_manufacturer_reporting_assess(severe_by_limb_b, cra_art14_manufacturer_reporting_verdict(severe, [cite(eu_reg_2024_2847_art_14_5)])).
test(missing_limb_b_is_named) :-
    subject_severity(severity_limb_b_missing, Answers),
    Answers == [indeterminate([leads_to_malicious_code_in_product_or_user_systems]) - []].
test(unsure_limb_a_with_limb_b_false_refers) :-
    subject_severity(severity_limb_a_unsure, Answers),
    Answers == [needs_legal_review(open_textured(affects_protection_of_sensitive_or_important_data_or_functions, cite(eu_reg_2024_2847_art_14_5_a)), [inputs_relied_on([affects_protection_of_sensitive_or_important_data_or_functions - unsure, leads_to_malicious_code_in_product_or_user_systems - false])]) - []].
test(referral_context_starts_with_inputs_relied_on_and_admits_provenance) :-
    subject_severity(severity_limb_a_unsure, [needs_legal_review(_Reason, [inputs_relied_on(Pairs)|_Rest]) - []]),
    Context = [inputs_relied_on(Pairs), provenance(severity_route, [cite(eu_reg_2024_2847_art_14_5_a)])],
    Context = [inputs_relied_on(_), provenance(_, [cite(_)])].
test(both_limbs_true_answer_once) :-
    findall(Status, severe_incident_status([attribute(affects_protection_of_sensitive_or_important_data_or_functions, true), attribute(leads_to_malicious_code_in_product_or_user_systems, true)], Status, _), Statuses),
    Statuses == [severe].
test(status_projection_matches_the_verdict) :-
    cra_art14_manufacturer_reporting_profile_for(severe_by_limb_a, Profile),
    cra_art14_manufacturer_reporting_status(Profile, severe).
test(checklist_is_non_empty_and_cited) :-
    cra_art14_manufacturer_reporting_profile_for(severe_by_limb_a, Profile),
    cra_art14_manufacturer_reporting_decision_resolvable(Profile),
    cra_art14_manufacturer_reporting_checklist(Profile, [item(_, met, cite(eu_reg_2024_2847_art_14_5_a)), item(_, unmet(_), cite(eu_reg_2024_2847_art_14_5_b))]).
test(checklist_of_a_malformed_profile_is_non_empty) :-
    cra_art14_manufacturer_reporting_profile_for(malformed_profile, Profile),
    cra_art14_manufacturer_reporting_checklist(Profile, [_FirstItem|_OtherItems]).
test(day_before_application_lists_no_step) :-
    subject_steps(manufacturer_role_absent, actively_exploited_vulnerability, date(2026, 9, 10), Answers),
    Answers == [[]].
test(application_day_lists_the_four_vulnerability_steps) :-
    vulnerability_steps(Expected),
    subject_steps(manufacturer_role_absent, actively_exploited_vulnerability, date(2026, 9, 11), Answers),
    Answers == [Expected].
test(day_before_application_ignores_the_role) :-
    subject_steps(importer_not_bound, actively_exploited_vulnerability, date(2026, 9, 10), Answers),
    Answers == [[]].
test(stated_manufacturer_answers_as_absent_role) :-
    vulnerability_steps(Expected),
    subject_steps(manufacturer_role_stated, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [Expected].
test(severe_incident_lists_the_four_incident_steps) :-
    incident_steps(Expected),
    subject_steps(severe_by_limb_a, incident_impacting_product_security, date(2027, 1, 5), Answers),
    Answers == [Expected].
test(not_severe_incident_lists_no_step) :-
    subject_steps(not_severe_both_limbs, incident_impacting_product_security, date(2027, 1, 5), Answers),
    Answers == [[]].
test(incident_without_severity_names_limb_a) :-
    subject_steps(manufacturer_role_absent, incident_impacting_product_security, date(2027, 1, 5), Answers),
    Answers == [indeterminate([affects_protection_of_sensitive_or_important_data_or_functions])].
test(importer_not_bound_is_not_a_reporting_manufacturer) :-
    subject_steps(importer_not_bound, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_16), cite(eu_reg_2024_2847_art_19), cite(eu_reg_2024_2847_art_21)])].
test(importer_own_trademark_control_lists_the_steps) :-
    vulnerability_steps(Expected),
    subject_steps(importer_own_trademark, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [Expected].
test(distributor_not_bound_is_not_a_reporting_manufacturer) :-
    subject_steps(distributor_not_bound, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_17), cite(eu_reg_2024_2847_art_20), cite(eu_reg_2024_2847_art_21)])].
test(distributor_modifier_control_lists_the_steps) :-
    vulnerability_steps(Expected),
    subject_steps(distributor_modifier, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [Expected].
test(other_person_not_bound_is_not_a_reporting_manufacturer) :-
    subject_steps(other_person_not_bound, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_13), cite(eu_reg_2024_2847_art_22_1)])].
test(other_person_modifier_control_lists_the_incident_steps) :-
    incident_steps(Expected),
    cra_art14_manufacturer_reporting_profile_for(other_person_modifier, RoleProfile),
    append(RoleProfile, [attribute(leads_to_malicious_code_in_product_or_user_systems, true)], Profile),
    findall(Steps, manufacturer_reporting_steps(Profile, incident_impacting_product_security, date(2027, 1, 5), Steps), Answers),
    Answers == [Expected].
test(role_unsure_without_modification_refers_on_the_role) :-
    subject_steps(role_unsure_referral, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [needs_legal_review(open_textured(economic_operator_role, cite(eu_reg_2024_2847_art_3_13)), [inputs_relied_on([economic_operator_role - unsure, operator_carried_out_substantial_modification - false, operator_places_product_under_own_name_or_trademark - false])])].
test(role_unsure_modifier_control_lists_the_steps) :-
    vulnerability_steps(Expected),
    subject_steps(role_unsure_modifier, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [Expected].
test(a_day_that_does_not_exist_is_a_wrong_date) :-
    subject_steps(manufacturer_role_absent, actively_exploited_vulnerability, date(2027, 2, 29), Answers),
    Answers == [input_problems([wrong_type(awareness_date)])].
test(a_leap_day_is_a_real_date) :-
    vulnerability_steps(Expected),
    subject_steps(manufacturer_role_absent, actively_exploited_vulnerability, date(2028, 2, 29), Answers),
    Answers == [Expected].
test(early_warning_at_twenty_four_hours_is_on_time) :-
    subject_timeliness(early_warning_without_delay, actively_exploited_vulnerability, early_warning, 24, Answers),
    Answers == [on_time].
test(early_warning_at_twenty_five_hours_is_late) :-
    subject_timeliness(early_warning_without_delay, actively_exploited_vulnerability, early_warning, 25, Answers),
    Answers == [late(hour_limit)].
test(early_warning_with_delay_inside_the_limit_is_late) :-
    subject_timeliness(early_warning_with_delay, incident_impacting_product_security, early_warning, 24, Answers),
    Answers == [late(without_undue_delay)].
test(notification_at_seventy_two_hours_is_on_time) :-
    subject_timeliness(notification_without_delay, actively_exploited_vulnerability, notification, 72, Answers),
    Answers == [on_time].
test(notification_at_seventy_three_hours_is_late) :-
    subject_timeliness(notification_without_delay, actively_exploited_vulnerability, notification, 73, Answers),
    Answers == [late(hour_limit)].
test(unsure_notification_refers_on_article_14_2_b) :-
    subject_timeliness(notification_unsure, actively_exploited_vulnerability, notification, 72, Answers),
    Answers == [needs_legal_review(open_textured(notification_without_undue_delay, cite(eu_reg_2024_2847_art_14_2_b)), [inputs_relied_on([notification_without_undue_delay - unsure])])].
test(early_warning_does_not_read_the_notification_key) :-
    subject_timeliness(notification_without_delay, actively_exploited_vulnerability, early_warning, 10, Answers),
    Answers == [indeterminate([early_warning_without_undue_delay])].
test(malformed_profile_names_the_duplicate_then_the_unknown_key) :-
    cra_art14_manufacturer_reporting_profile_for(malformed_profile, Profile),
    findall(Problems, cra_art14_manufacturer_reporting_input_problems(Profile, Problems), Answers),
    Answers == [[duplicate_key(early_warning_without_undue_delay), unknown_key(colour)]].
test(malformed_profile_is_refused_by_every_query) :-
    cra_art14_manufacturer_reporting_profile_for(malformed_profile, Profile),
    severe_incident_status(Profile, input_problems([duplicate_key(early_warning_without_undue_delay), unknown_key(colour)]), []),
    manufacturer_reporting_steps(Profile, actively_exploited_vulnerability, date(2027, 1, 5), input_problems([duplicate_key(early_warning_without_undue_delay), unknown_key(colour)])),
    manufacturer_reporting_step_timeliness(Profile, actively_exploited_vulnerability, early_warning, 1, input_problems([duplicate_key(early_warning_without_undue_delay), unknown_key(colour)])).
test(a_well_formed_fixture_has_no_problem) :-
    cra_art14_manufacturer_reporting_profile_for(importer_not_bound, Profile),
    cra_art14_manufacturer_reporting_input_problems(Profile, []).
test(a_non_list_profile_is_a_wrong_type) :-
    cra_art14_manufacturer_reporting_input_problems(nothing, [wrong_type(profile)]).
test(argument_problems_follow_the_profile_problems) :-
    findall(Result, manufacturer_reporting_step_timeliness([], unknown_event, final_report, -1, Result), Answers),
    Answers == [input_problems([wrong_type(event), wrong_type(step), wrong_type(hours_elapsed)])].

test(both_limbs_false_control_is_not_severe_only, fail) :-
    cra_art14_manufacturer_reporting_assess(not_severe_both_limbs, cra_art14_manufacturer_reporting_verdict(severe, _)).
test(limb_a_subject_is_not_not_severe, fail) :-
    cra_art14_manufacturer_reporting_assess(severe_by_limb_a, cra_art14_manufacturer_reporting_verdict(not_severe, _)).
test(importer_own_trademark_is_not_not_a_reporting_manufacturer, fail) :-
    subject_steps(importer_own_trademark, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers = [not_a_reporting_manufacturer(_)].
test(early_warning_with_delay_is_not_on_time, fail) :-
    cra_art14_manufacturer_reporting_profile_for(early_warning_with_delay, Profile),
    manufacturer_reporting_step_timeliness(Profile, incident_impacting_product_security, early_warning, 24, on_time).

cp_test_names([every_subject_has_exactly_one_facade_verdict, status_values_are_the_two_final_atoms, limb_a_subject_is_severe, both_limbs_false_control_is_not_severe, limb_b_subject_is_severe, missing_limb_b_is_named, unsure_limb_a_with_limb_b_false_refers, referral_context_starts_with_inputs_relied_on_and_admits_provenance, both_limbs_true_answer_once, status_projection_matches_the_verdict, checklist_is_non_empty_and_cited, checklist_of_a_malformed_profile_is_non_empty, day_before_application_lists_no_step, application_day_lists_the_four_vulnerability_steps, day_before_application_ignores_the_role, stated_manufacturer_answers_as_absent_role, severe_incident_lists_the_four_incident_steps, not_severe_incident_lists_no_step, incident_without_severity_names_limb_a, importer_not_bound_is_not_a_reporting_manufacturer, importer_own_trademark_control_lists_the_steps, distributor_not_bound_is_not_a_reporting_manufacturer, distributor_modifier_control_lists_the_steps, other_person_not_bound_is_not_a_reporting_manufacturer, other_person_modifier_control_lists_the_incident_steps, role_unsure_without_modification_refers_on_the_role, role_unsure_modifier_control_lists_the_steps, a_day_that_does_not_exist_is_a_wrong_date, a_leap_day_is_a_real_date, early_warning_at_twenty_four_hours_is_on_time, early_warning_at_twenty_five_hours_is_late, early_warning_with_delay_inside_the_limit_is_late, notification_at_seventy_two_hours_is_on_time, notification_at_seventy_three_hours_is_late, unsure_notification_refers_on_article_14_2_b, early_warning_does_not_read_the_notification_key, malformed_profile_names_the_duplicate_then_the_unknown_key, malformed_profile_is_refused_by_every_query, a_well_formed_fixture_has_no_problem, a_non_list_profile_is_a_wrong_type, argument_problems_follow_the_profile_problems]).
cp_test_fail_names([both_limbs_false_control_is_not_severe_only, limb_a_subject_is_not_not_severe, importer_own_trademark_is_not_not_a_reporting_manufacturer, early_warning_with_delay_is_not_on_time]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
