% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_cra_art14_manufacturer_reporting_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_cra_art14_manufacturer_reporting_cra_art14_manufacturer_reporting, [decide_cra_art14_manufacturer_reporting/2, cra_art14_manufacturer_reporting_status/2, severe_incident_status/3, manufacturer_reporting_steps/4, manufacturer_reporting_step_timeliness/5]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_fixtures, [cra_art14_manufacturer_reporting_profile_for/2]).

vulnerability_steps([step_due(early_warning, hours_after_awareness(24), cite(eu_reg_2024_2847_art_14_2_a)), step_due(notification, hours_after_awareness(72), cite(eu_reg_2024_2847_art_14_2_b)), step_due(final_report, days_after_measure_available(14), cite(eu_reg_2024_2847_art_14_2_c)), step_due(intermediate_report, on_request_of_coordinator_csirt, cite(eu_reg_2024_2847_art_14_6))]).

incident_steps([step_due(early_warning, hours_after_awareness(24), cite(eu_reg_2024_2847_art_14_4_a)), step_due(notification, hours_after_awareness(72), cite(eu_reg_2024_2847_art_14_4_b)), step_due(final_report, months_after_notification(1), cite(eu_reg_2024_2847_art_14_4_c)), step_due(intermediate_report, on_request_of_coordinator_csirt, cite(eu_reg_2024_2847_art_14_6))]).

status_answers(Subject, Answers) :-
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    findall(Status - Citations, severe_incident_status(Profile, Status, Citations), Answers).

steps_answers(Subject, Event, AwarenessDate, Answers) :-
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    findall(Steps, manufacturer_reporting_steps(Profile, Event, AwarenessDate, Steps), Answers).

timeliness_answers(Subject, Event, StepName, HoursElapsed, Answers) :-
    cra_art14_manufacturer_reporting_profile_for(Subject, Profile),
    findall(Result, manufacturer_reporting_step_timeliness(Profile, Event, StepName, HoursElapsed, Result), Answers).

test(the_severe_profile_yields_exactly_one_status) :-
    cra_art14_manufacturer_reporting_profile_for(severe_by_limb_a, Profile),
    findall(Status, cra_art14_manufacturer_reporting_status(Profile, Status), Statuses),
    Statuses == [severe].
test(the_verdict_carries_a_citation) :-
    cra_art14_manufacturer_reporting_profile_for(severe_by_limb_a, Profile),
    decide_cra_art14_manufacturer_reporting(Profile, cra_art14_manufacturer_reporting_verdict(severe, [_FirstCitation|_OtherCitations])).
test(limb_a_true_reads_out_severe) :-
    status_answers(severe_by_limb_a, Answers),
    Answers == [severe - [cite(eu_reg_2024_2847_art_14_5)]].
test(limb_b_true_reads_out_severe) :-
    status_answers(severe_by_limb_b, Answers),
    Answers == [severe - [cite(eu_reg_2024_2847_art_14_5)]].
test(both_limbs_false_read_out_not_severe) :-
    status_answers(not_severe_both_limbs, Answers),
    Answers == [not_severe - [cite(eu_reg_2024_2847_art_14_5_a), cite(eu_reg_2024_2847_art_14_5_b)]].
test(unsure_limb_a_and_absent_limb_b_read_out_limb_b) :-
    status_answers(severity_limb_b_missing, Answers),
    Answers == [indeterminate([leads_to_malicious_code_in_product_or_user_systems]) - []].
test(unsure_limb_a_and_false_limb_b_read_out_a_referral) :-
    status_answers(severity_limb_a_unsure, Answers),
    Answers == [needs_legal_review(open_textured(affects_protection_of_sensitive_or_important_data_or_functions, cite(eu_reg_2024_2847_art_14_5_a)), [inputs_relied_on([affects_protection_of_sensitive_or_important_data_or_functions - unsure, leads_to_malicious_code_in_product_or_user_systems - false])]) - []].
test(an_empty_profile_reads_out_limb_a) :-
    status_answers(manufacturer_role_absent, Answers),
    Answers == [indeterminate([affects_protection_of_sensitive_or_important_data_or_functions]) - []].
test(a_malformed_profile_reads_out_its_problems) :-
    status_answers(malformed_profile, Answers),
    Answers == [input_problems([duplicate_key(early_warning_without_undue_delay), unknown_key(colour)]) - []].
test(absent_role_on_the_application_date_reads_out_the_vulnerability_steps) :-
    vulnerability_steps(Expected),
    steps_answers(manufacturer_role_absent, actively_exploited_vulnerability, date(2026, 9, 11), Answers),
    Answers == [Expected].
test(the_day_before_application_reads_out_no_step) :-
    steps_answers(manufacturer_role_absent, actively_exploited_vulnerability, date(2026, 9, 10), Answers),
    Answers == [[]].
test(stated_manufacturer_reads_out_the_vulnerability_steps) :-
    vulnerability_steps(Expected),
    steps_answers(manufacturer_role_stated, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [Expected].
test(severe_incident_reads_out_the_incident_steps) :-
    incident_steps(Expected),
    steps_answers(severe_by_limb_a, incident_impacting_product_security, date(2027, 1, 5), Answers),
    Answers == [Expected].
test(not_severe_incident_reads_out_no_step) :-
    steps_answers(not_severe_both_limbs, incident_impacting_product_security, date(2027, 1, 5), Answers),
    Answers == [[]].
test(open_severity_is_passed_on_unchanged) :-
    steps_answers(severity_limb_a_unsure, incident_impacting_product_security, date(2027, 1, 5), Answers),
    Answers == [needs_legal_review(open_textured(affects_protection_of_sensitive_or_important_data_or_functions, cite(eu_reg_2024_2847_art_14_5_a)), [inputs_relied_on([affects_protection_of_sensitive_or_important_data_or_functions - unsure, leads_to_malicious_code_in_product_or_user_systems - false])])].
test(importer_not_bound_reads_out_its_citations) :-
    steps_answers(importer_not_bound, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_16), cite(eu_reg_2024_2847_art_19), cite(eu_reg_2024_2847_art_21)])].
test(distributor_not_bound_reads_out_its_citations) :-
    steps_answers(distributor_not_bound, incident_impacting_product_security, date(2027, 1, 5), Answers),
    Answers == [not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_17), cite(eu_reg_2024_2847_art_20), cite(eu_reg_2024_2847_art_21)])].
test(other_person_not_bound_reads_out_its_citations) :-
    steps_answers(other_person_not_bound, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_13), cite(eu_reg_2024_2847_art_22_1)])].
test(importer_under_own_trademark_reads_out_the_steps) :-
    vulnerability_steps(Expected),
    steps_answers(importer_own_trademark, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [Expected].
test(distributor_modifier_reads_out_the_steps) :-
    vulnerability_steps(Expected),
    steps_answers(distributor_modifier, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [Expected].
test(other_person_modifier_reads_out_the_steps) :-
    vulnerability_steps(Expected),
    steps_answers(other_person_modifier, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [Expected].
test(unsure_role_modifier_reads_out_the_steps) :-
    vulnerability_steps(Expected),
    steps_answers(role_unsure_modifier, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [Expected].
test(unsure_role_reads_out_a_role_referral) :-
    steps_answers(role_unsure_referral, actively_exploited_vulnerability, date(2027, 1, 5), Answers),
    Answers == [needs_legal_review(open_textured(economic_operator_role, cite(eu_reg_2024_2847_art_3_13)), [inputs_relied_on([economic_operator_role - unsure, operator_carried_out_substantial_modification - false, operator_places_product_under_own_name_or_trademark - false])])].
test(unsure_role_for_an_incident_first_names_the_severity_key) :-
    steps_answers(role_unsure_referral, incident_impacting_product_security, date(2027, 1, 5), Answers),
    Answers == [indeterminate([affects_protection_of_sensitive_or_important_data_or_functions])].
test(early_warning_at_the_limit_reads_out_on_time) :-
    timeliness_answers(early_warning_without_delay, actively_exploited_vulnerability, early_warning, 24, Answers),
    Answers == [on_time].
test(early_warning_past_the_limit_reads_out_late_hour_limit) :-
    timeliness_answers(early_warning_without_delay, actively_exploited_vulnerability, early_warning, 25, Answers),
    Answers == [late(hour_limit)].
test(early_warning_with_delay_reads_out_late_without_undue_delay) :-
    timeliness_answers(early_warning_with_delay, incident_impacting_product_security, early_warning, 0, Answers),
    Answers == [late(without_undue_delay)].
test(notification_at_the_limit_reads_out_on_time) :-
    timeliness_answers(notification_without_delay, incident_impacting_product_security, notification, 72, Answers),
    Answers == [on_time].
test(notification_past_the_limit_reads_out_late_hour_limit) :-
    timeliness_answers(notification_without_delay, incident_impacting_product_security, notification, 73, Answers),
    Answers == [late(hour_limit)].
test(unsure_vulnerability_notification_reads_out_article_14_2_b) :-
    timeliness_answers(notification_unsure, actively_exploited_vulnerability, notification, 40, Answers),
    Answers == [needs_legal_review(open_textured(notification_without_undue_delay, cite(eu_reg_2024_2847_art_14_2_b)), [inputs_relied_on([notification_without_undue_delay - unsure])])].
test(unsure_incident_notification_reads_out_article_14_4_b) :-
    timeliness_answers(notification_unsure, incident_impacting_product_security, notification, 40, Answers),
    Answers == [needs_legal_review(open_textured(notification_without_undue_delay, cite(eu_reg_2024_2847_art_14_4_b)), [inputs_relied_on([notification_without_undue_delay - unsure])])].
test(the_other_steps_judgement_is_not_read) :-
    timeliness_answers(early_warning_without_delay, actively_exploited_vulnerability, notification, 10, Answers),
    Answers == [indeterminate([notification_without_undue_delay])].

cp_test_names([the_severe_profile_yields_exactly_one_status, the_verdict_carries_a_citation, limb_a_true_reads_out_severe, limb_b_true_reads_out_severe, both_limbs_false_read_out_not_severe, unsure_limb_a_and_absent_limb_b_read_out_limb_b, unsure_limb_a_and_false_limb_b_read_out_a_referral, an_empty_profile_reads_out_limb_a, a_malformed_profile_reads_out_its_problems, absent_role_on_the_application_date_reads_out_the_vulnerability_steps, the_day_before_application_reads_out_no_step, stated_manufacturer_reads_out_the_vulnerability_steps, severe_incident_reads_out_the_incident_steps, not_severe_incident_reads_out_no_step, open_severity_is_passed_on_unchanged, importer_not_bound_reads_out_its_citations, distributor_not_bound_reads_out_its_citations, other_person_not_bound_reads_out_its_citations, importer_under_own_trademark_reads_out_the_steps, distributor_modifier_reads_out_the_steps, other_person_modifier_reads_out_the_steps, unsure_role_modifier_reads_out_the_steps, unsure_role_reads_out_a_role_referral, unsure_role_for_an_incident_first_names_the_severity_key, early_warning_at_the_limit_reads_out_on_time, early_warning_past_the_limit_reads_out_late_hour_limit, early_warning_with_delay_reads_out_late_without_undue_delay, notification_at_the_limit_reads_out_on_time, notification_past_the_limit_reads_out_late_hour_limit, unsure_vulnerability_notification_reads_out_article_14_2_b, unsure_incident_notification_reads_out_article_14_4_b, the_other_steps_judgement_is_not_read]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
