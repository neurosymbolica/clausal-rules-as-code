% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_reporting_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_reporting_dora_incident_reporting, [decide_dora_incident_reporting/2, dora_incident_reporting_status/2, major_ict_incident_status/3, dora_reporting_steps/2, client_information_status/3, initial_notification_timeliness/5, intermediate_report_timeliness/3]).
:- use_module(m__eu_dora_incident_reporting_fixtures, [dora_incident_reporting_profile_for/2]).

four_steps([step_due(initial_notification, hours_after_classification_and_awareness(4, 24), cite(eu_reg_2025_301_art_5_1_a)), step_due(intermediate_report, hours_after_initial_notification(72), cite(eu_reg_2025_301_art_5_1_b)), step_due(updated_intermediate_report, when_regular_activities_recovered, cite(eu_reg_2025_301_art_5_1_b)), step_due(final_report, months_after_latest_intermediate_report(1), cite(eu_reg_2025_301_art_5_1_c))]).

major_answers(Profile, Answers) :-
    findall(Status - Citations, major_ict_incident_status(Profile, Status, Citations), Answers).

client_answers(Profile, Answers) :-
    findall(Status - Citations, client_information_status(Profile, Status, Citations), Answers).

subject_major_answers(Subject, Answers) :-
    dora_incident_reporting_profile_for(Subject, Profile),
    major_answers(Profile, Answers).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    findall(Status, dora_incident_reporting_status(Profile, Status), Statuses),
    Statuses == [major].
test(the_verdict_carries_a_citation) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    decide_dora_incident_reporting(Profile, dora_incident_reporting_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_verdict_term_is_read_out) :-
    dora_incident_reporting_profile_for(not_major_no_critical_services, Profile),
    findall(Verdict, decide_dora_incident_reporting(Profile, Verdict), Verdicts),
    Verdicts == [dora_incident_reporting_verdict(not_major, [cite(eu_reg_2024_1772_art_8_1)])].
test(m2_malicious_access) :-
    subject_major_answers(major_by_malicious_access, Answers),
    Answers == [major - [cite(eu_reg_2024_1772_art_8_1)]].
test(m2_two_other_thresholds) :-
    subject_major_answers(major_by_two_thresholds, Answers),
    Answers == [major - [cite(eu_reg_2024_1772_art_8_1)]].
test(m1_critical_services_false) :-
    subject_major_answers(not_major_no_critical_services, Answers),
    Answers == [not_major - [cite(eu_reg_2024_1772_art_8_1)]].
test(m1_threshold_part_fails) :-
    subject_major_answers(malicious_access_not_met_one_other_threshold, Answers),
    Answers == [not_major - [cite(eu_reg_2024_1772_art_8_1)]].
test(mk_recorded_major_whatever_the_keys) :-
    subject_major_answers(major_by_recorded_classification_with_contrary_critical_services, Answers),
    Answers == [major - [cite(eu_reg_2024_1772_art_8_1), cite(eu_reg_2022_2554_art_18_1)]].
test(mk_recorded_major_names_no_key) :-
    major_answers([attribute(critical_services_affected, unsure), attribute(incident_classified_as_major, true)], Answers),
    Answers == [major - [cite(eu_reg_2024_1772_art_8_1), cite(eu_reg_2022_2554_art_18_1)]].
test(recorded_not_major_reads_the_keys) :-
    subject_major_answers(recorded_not_major_with_contrary_critical_services, Answers),
    Answers == [not_major - [cite(eu_reg_2024_1772_art_8_1)]].
test(m3_unsure_critical_services_names_absent_malicious_access) :-
    subject_major_answers(indeterminate_names_data_losses_malicious_access, Answers),
    Answers == [indeterminate([data_losses_malicious_access_threshold_met]) - []].
test(m3_empty_profile_names_critical_services) :-
    subject_major_answers(clients_impact_absent_named_first, Answers),
    Answers == [indeterminate([critical_services_affected]) - []].
test(m3_threshold_part_met_names_critical_services) :-
    major_answers([attribute(data_losses_malicious_access_threshold_met, true)], Answers),
    Answers == [indeterminate([critical_services_affected]) - []].
test(m4_referral_on_critical_services) :-
    subject_major_answers(referral_on_critical_services, Answers),
    Answers == [needs_legal_review(open_textured(critical_services_affected, cite(eu_reg_2024_1772_art_6)), [inputs_relied_on([critical_services_affected - unsure, data_losses_malicious_access_threshold_met - true])]) - []].
test(m4_one_other_threshold_left_refers_on_malicious_access) :-
    major_answers([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, unsure), attribute(reputational_impact_threshold_met, false), attribute(duration_and_service_downtime_threshold_met, false), attribute(geographical_spread_threshold_met, false), attribute(data_losses_impact_threshold_met, false), attribute(economic_impact_threshold_met, false)], Answers),
    Answers == [needs_legal_review(open_textured(data_losses_malicious_access_threshold_met, cite(eu_reg_2024_1772_art_9_5_b)), [inputs_relied_on([critical_services_affected - true, data_losses_malicious_access_threshold_met - unsure, reputational_impact_threshold_met - false, duration_and_service_downtime_threshold_met - false, geographical_spread_threshold_met - false, data_losses_impact_threshold_met - false, economic_impact_threshold_met - false])]) - []].
test(m0_input_problems) :-
    subject_major_answers(bad_profile_duplicate_and_unknown, Answers),
    Answers == [input_problems([duplicate_key(critical_services_affected), unknown_key(colour)]) - []].
test(steps_for_a_major_incident) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    findall(Steps, dora_reporting_steps(Profile, Steps), Answers),
    four_steps(FourSteps),
    Answers == [FourSteps].
test(steps_for_a_recorded_major_incident) :-
    dora_incident_reporting_profile_for(major_by_recorded_classification_with_contrary_critical_services, Profile),
    findall(Steps, dora_reporting_steps(Profile, Steps), Answers),
    four_steps(FourSteps),
    Answers == [FourSteps].
test(no_steps_when_not_major) :-
    dora_incident_reporting_profile_for(malicious_access_not_met_one_other_threshold, Profile),
    findall(Steps, dora_reporting_steps(Profile, Steps), Answers),
    Answers == [[]].
test(steps_pass_an_indeterminate_status_on) :-
    dora_incident_reporting_profile_for(indeterminate_names_data_losses_malicious_access, Profile),
    findall(Steps, dora_reporting_steps(Profile, Steps), Answers),
    Answers == [indeterminate([data_losses_malicious_access_threshold_met])].
test(steps_pass_a_referral_on) :-
    dora_incident_reporting_profile_for(referral_on_critical_services, Profile),
    findall(Steps, dora_reporting_steps(Profile, Steps), Answers),
    Answers == [needs_legal_review(open_textured(critical_services_affected, cite(eu_reg_2024_1772_art_6)), [inputs_relied_on([critical_services_affected - unsure, data_losses_malicious_access_threshold_met - true])])].
test(steps_refuse_a_bad_profile) :-
    dora_incident_reporting_profile_for(bad_profile_duplicate_and_unknown, Profile),
    findall(Steps, dora_reporting_steps(Profile, Steps), Answers),
    Answers == [input_problems([duplicate_key(critical_services_affected), unknown_key(colour)])].
test(c1_no_impact_on_clients) :-
    dora_incident_reporting_profile_for(clients_no_impact, Profile),
    client_answers(Profile, Answers),
    Answers == [no_client_information_duty - [cite(eu_reg_2022_2554_art_19_3)]].
test(c2_not_major) :-
    client_answers([attribute(critical_services_affected, false), attribute(impact_on_financial_interests_of_clients, true)], Answers),
    Answers == [no_client_information_duty - [cite(eu_reg_2022_2554_art_19_3)]].
test(c3_client_impact_named_before_any_major_key) :-
    dora_incident_reporting_profile_for(clients_impact_absent_named_first, Profile),
    client_answers(Profile, Answers),
    Answers == [indeterminate([impact_on_financial_interests_of_clients]) - []].
test(c3_client_impact_named_for_a_major_incident) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    client_answers(Profile, Answers),
    Answers == [indeterminate([impact_on_financial_interests_of_clients]) - []].
test(c4_missing_major_key) :-
    client_answers([attribute(impact_on_financial_interests_of_clients, true)], Answers),
    Answers == [indeterminate([critical_services_affected]) - []].
test(c5_referral_on_a_major_key) :-
    client_answers([attribute(critical_services_affected, unsure), attribute(data_losses_malicious_access_threshold_met, true), attribute(impact_on_financial_interests_of_clients, true)], Answers),
    Answers == [needs_legal_review(open_textured(critical_services_affected, cite(eu_reg_2024_1772_art_6)), [inputs_relied_on([critical_services_affected - unsure, data_losses_malicious_access_threshold_met - true, impact_on_financial_interests_of_clients - true])]) - []].
test(c6_referral_on_client_impact) :-
    client_answers([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, true), attribute(impact_on_financial_interests_of_clients, unsure)], Answers),
    Answers == [needs_legal_review(open_textured(impact_on_financial_interests_of_clients, cite(eu_reg_2022_2554_art_19_3)), [inputs_relied_on([critical_services_affected - true, data_losses_malicious_access_threshold_met - true, impact_on_financial_interests_of_clients - unsure])]) - []].
test(c7_inform_clients) :-
    dora_incident_reporting_profile_for(clients_inform, Profile),
    client_answers(Profile, Answers),
    Answers == [inform_clients - [cite(eu_reg_2022_2554_art_19_3)]].
test(c0_input_problems) :-
    dora_incident_reporting_profile_for(bad_profile_duplicate_and_unknown, Profile),
    client_answers(Profile, Answers),
    Answers == [input_problems([duplicate_key(critical_services_affected), unknown_key(colour)]) - []].
test(initial_at_exactly_four_hours_is_on_time) :-
    findall(Result, initial_notification_timeliness([], 0, 4, 4, Result), Results),
    Results == [on_time].
test(initial_at_five_hours_reads_the_weekend_rule) :-
    findall(Result, initial_notification_timeliness([], 0, 5, 5, Result), Results),
    Results == [indeterminate([initial_notification_weekend_extension])].
test(initial_at_exactly_twenty_four_hours_from_awareness_is_on_time) :-
    findall(Result, initial_notification_timeliness([], 20, 4, 24, Result), Results),
    Results == [on_time].
test(initial_past_twenty_four_hours_from_awareness_reads_the_weekend_rule) :-
    findall(Result, initial_notification_timeliness([], 21, 4, 25, Result), Results),
    Results == [indeterminate([initial_notification_weekend_extension])].
test(initial_classified_at_hour_twenty_four_keeps_the_awareness_limit) :-
    findall(Result, initial_notification_timeliness([], 24, 4, 28, Result), Results),
    Results == [indeterminate([initial_notification_weekend_extension])].
test(initial_classified_after_hour_twenty_four_drops_the_awareness_limit) :-
    findall(Result, initial_notification_timeliness([], 25, 4, 29, Result), Results),
    Results == [on_time].
test(initial_late) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    findall(Result, initial_notification_timeliness(Profile, 2, 5, 7, Result), Results),
    Results == [late(hour_limit)].
test(initial_saved_by_the_weekend_rule) :-
    findall(Result, initial_notification_timeliness([attribute(initial_notification_weekend_extension, true)], 2, 5, 7, Result), Results),
    Results == [on_time].
test(initial_reads_only_its_own_weekend_key) :-
    findall(Result, initial_notification_timeliness([attribute(intermediate_report_weekend_extension, true)], 2, 5, 7, Result), Results),
    Results == [indeterminate([initial_notification_weekend_extension])].
test(intermediate_at_exactly_seventy_two_hours_is_on_time) :-
    findall(Result, intermediate_report_timeliness([], 72, Result), Results),
    Results == [on_time].
test(intermediate_at_seventy_three_hours_reads_the_weekend_rule) :-
    findall(Result, intermediate_report_timeliness([], 73, Result), Results),
    Results == [indeterminate([intermediate_report_weekend_extension])].
test(intermediate_late) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    findall(Result, intermediate_report_timeliness(Profile, 73, Result), Results),
    Results == [late(hour_limit)].
test(intermediate_saved_by_the_weekend_rule) :-
    findall(Result, intermediate_report_timeliness([attribute(intermediate_report_weekend_extension, true)], 73, Result), Results),
    Results == [on_time].
test(intermediate_reads_only_its_own_weekend_key) :-
    findall(Result, intermediate_report_timeliness([attribute(initial_notification_weekend_extension, true)], 73, Result), Results),
    Results == [indeterminate([intermediate_report_weekend_extension])].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_verdict_term_is_read_out, m2_malicious_access, m2_two_other_thresholds, m1_critical_services_false, m1_threshold_part_fails, mk_recorded_major_whatever_the_keys, mk_recorded_major_names_no_key, recorded_not_major_reads_the_keys, m3_unsure_critical_services_names_absent_malicious_access, m3_empty_profile_names_critical_services, m3_threshold_part_met_names_critical_services, m4_referral_on_critical_services, m4_one_other_threshold_left_refers_on_malicious_access, m0_input_problems, steps_for_a_major_incident, steps_for_a_recorded_major_incident, no_steps_when_not_major, steps_pass_an_indeterminate_status_on, steps_pass_a_referral_on, steps_refuse_a_bad_profile, c1_no_impact_on_clients, c2_not_major, c3_client_impact_named_before_any_major_key, c3_client_impact_named_for_a_major_incident, c4_missing_major_key, c5_referral_on_a_major_key, c6_referral_on_client_impact, c7_inform_clients, c0_input_problems, initial_at_exactly_four_hours_is_on_time, initial_at_five_hours_reads_the_weekend_rule, initial_at_exactly_twenty_four_hours_from_awareness_is_on_time, initial_past_twenty_four_hours_from_awareness_reads_the_weekend_rule, initial_classified_at_hour_twenty_four_keeps_the_awareness_limit, initial_classified_after_hour_twenty_four_drops_the_awareness_limit, initial_late, initial_saved_by_the_weekend_rule, initial_reads_only_its_own_weekend_key, intermediate_at_exactly_seventy_two_hours_is_on_time, intermediate_at_seventy_three_hours_reads_the_weekend_rule, intermediate_late, intermediate_saved_by_the_weekend_rule, intermediate_reads_only_its_own_weekend_key]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
