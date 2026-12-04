% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_reporting_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_reporting_kernel, [dora_incident_reporting_input_problems/2]).
:- use_module(m__eu_dora_incident_reporting_dora_incident_reporting, [dora_incident_reporting_status/2, dora_incident_reporting_status_values/1, major_ict_incident_status/3, dora_reporting_steps/2, client_information_status/3, initial_notification_timeliness/5, intermediate_report_timeliness/3]).
:- use_module(m__eu_dora_incident_reporting_fixtures, [dora_incident_reporting_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    dora_incident_reporting_status(Profile, major).
test(not_major_holds_bound) :-
    dora_incident_reporting_profile_for(not_major_no_critical_services, Profile),
    major_ict_incident_status(Profile, not_major, [cite(eu_reg_2024_1772_art_8_1)]).
test(two_thresholds_hold_bound) :-
    dora_incident_reporting_profile_for(major_by_two_thresholds, Profile),
    major_ict_incident_status(Profile, major, [cite(eu_reg_2024_1772_art_8_1)]).
test(recorded_classification_holds_bound) :-
    dora_incident_reporting_profile_for(major_by_recorded_classification_with_contrary_critical_services, Profile),
    major_ict_incident_status(Profile, major, [cite(eu_reg_2024_1772_art_8_1), cite(eu_reg_2022_2554_art_18_1)]).
test(indeterminate_holds_bound) :-
    dora_incident_reporting_profile_for(indeterminate_names_data_losses_malicious_access, Profile),
    major_ict_incident_status(Profile, indeterminate([data_losses_malicious_access_threshold_met]), []).
test(referral_holds_bound) :-
    dora_incident_reporting_profile_for(referral_on_critical_services, Profile),
    major_ict_incident_status(Profile, needs_legal_review(open_textured(critical_services_affected, cite(eu_reg_2024_1772_art_6)), [inputs_relied_on([critical_services_affected - unsure, data_losses_malicious_access_threshold_met - true])]), []).
test(input_problems_hold_bound) :-
    dora_incident_reporting_profile_for(bad_profile_duplicate_and_unknown, Profile),
    major_ict_incident_status(Profile, input_problems([duplicate_key(critical_services_affected), unknown_key(colour)]), []).
test(steps_hold_bound) :-
    dora_incident_reporting_profile_for(major_by_two_thresholds, Profile),
    dora_reporting_steps(Profile, [step_due(initial_notification, hours_after_classification_and_awareness(4, 24), cite(eu_reg_2025_301_art_5_1_a)), step_due(intermediate_report, hours_after_initial_notification(72), cite(eu_reg_2025_301_art_5_1_b)), step_due(updated_intermediate_report, when_regular_activities_recovered, cite(eu_reg_2025_301_art_5_1_b)), step_due(final_report, months_after_latest_intermediate_report(1), cite(eu_reg_2025_301_art_5_1_c))]).
test(no_steps_hold_bound) :-
    dora_incident_reporting_profile_for(malicious_access_not_met_one_other_threshold, Profile),
    dora_reporting_steps(Profile, []).
test(client_information_holds_bound) :-
    dora_incident_reporting_profile_for(clients_inform, Profile),
    client_information_status(Profile, inform_clients, [cite(eu_reg_2022_2554_art_19_3)]).
test(no_client_duty_holds_bound) :-
    dora_incident_reporting_profile_for(clients_no_impact, Profile),
    client_information_status(Profile, no_client_information_duty, [cite(eu_reg_2022_2554_art_19_3)]).
test(client_impact_named_bound) :-
    dora_incident_reporting_profile_for(clients_impact_absent_named_first, Profile),
    client_information_status(Profile, indeterminate([impact_on_financial_interests_of_clients]), []).
test(initial_timeliness_holds_bound) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    initial_notification_timeliness(Profile, 2, 5, 7, late(hour_limit)).
test(intermediate_timeliness_holds_bound) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    intermediate_report_timeliness(Profile, 73, late(hour_limit)).
test(an_empty_profile_has_no_problem) :-
    dora_incident_reporting_input_problems([], Problems),
    Problems == [].
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_incident_reporting_input_problems(_UnboundProfile, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    dora_incident_reporting_input_problems([attribute(critical_services_affected, true)|_RemainingElements], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_element_is_not_an_attribute_list) :-
    dora_incident_reporting_input_problems([_UnboundElement], Problems),
    Problems == [wrong_type(profile)].
test(a_foreign_element_is_not_an_attribute_list) :-
    dora_incident_reporting_input_problems([attribute(critical_services_affected, true), incident], Problems),
    Problems == [wrong_type(profile)].
test(an_atom_is_not_an_attribute_list) :-
    dora_incident_reporting_input_problems(incident, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_value_is_wrong_type) :-
    dora_incident_reporting_input_problems([attribute(critical_services_affected, _UnboundValue)], Problems),
    Problems == [wrong_type(critical_services_affected)].
test(an_unbound_key_is_an_unknown_key_as_given) :-
    dora_incident_reporting_input_problems([attribute(UnboundKey, true)], Problems),
    Problems == [unknown_key(UnboundKey)].
test(a_number_key_is_an_unknown_key) :-
    dora_incident_reporting_input_problems([attribute(7, true)], Problems),
    Problems == [unknown_key(7)].
test(a_repeated_contract_key_is_one_duplicate) :-
    dora_incident_reporting_input_problems([attribute(critical_services_affected, true), attribute(critical_services_affected, true)], Problems),
    Problems == [duplicate_key(critical_services_affected)].
test(a_duplicate_is_never_also_wrong_type) :-
    dora_incident_reporting_input_problems([attribute(incident_classified_as_major, unsure), attribute(incident_classified_as_major, maybe)], Problems),
    Problems == [duplicate_key(incident_classified_as_major)].
test(a_repeated_unknown_key_is_named_once) :-
    dora_incident_reporting_input_problems([attribute(colour, red), attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour)].
test(contract_problems_come_before_unknown_keys) :-
    dora_incident_reporting_input_problems([attribute(colour, red), attribute(incident_classified_as_major, unsure)], Problems),
    Problems == [wrong_type(incident_classified_as_major), unknown_key(colour)].
test(unsure_is_a_judgement_value) :-
    dora_incident_reporting_input_problems([attribute(critical_services_affected, unsure)], Problems),
    Problems == [].
test(unsure_is_wrong_type_for_a_fact_key) :-
    dora_incident_reporting_input_problems([attribute(intermediate_report_weekend_extension, unsure)], Problems),
    Problems == [wrong_type(intermediate_report_weekend_extension)].
test(a_key_no_query_reads_is_still_checked) :-
    major_ict_incident_status([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, true), attribute(initial_notification_weekend_extension, yes)], input_problems([wrong_type(initial_notification_weekend_extension)]), []).
test(a_fractional_count_is_wrong_type) :-
    intermediate_report_timeliness([], 72.5, Result),
    Result == input_problems([wrong_type(hours_after_initial_notification)]).
test(a_negative_count_is_wrong_type) :-
    intermediate_report_timeliness([], -1, Result),
    Result == input_problems([wrong_type(hours_after_initial_notification)]).
test(an_unbound_count_is_wrong_type) :-
    initial_notification_timeliness([], 2, _UnboundHours, 7, Result),
    Result == input_problems([wrong_type(hours_to_submission)]).
test(profile_problems_come_before_count_problems) :-
    intermediate_report_timeliness([attribute(colour, red)], -1, Result),
    Result == input_problems([unknown_key(colour), wrong_type(hours_after_initial_notification)]).
test(zero_hours_is_a_count) :-
    initial_notification_timeliness([], 0, 0, 0, on_time).

test(every_other_bound_status_is_rejected, fail) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    dora_incident_reporting_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, major),
    dora_incident_reporting_status(Profile, Other).
test(not_major_profile_rejects_major, fail) :-
    dora_incident_reporting_profile_for(not_major_no_critical_services, Profile),
    dora_incident_reporting_status(Profile, major).

cp_test_names([status_holds_with_the_verdict_bound, not_major_holds_bound, two_thresholds_hold_bound, recorded_classification_holds_bound, indeterminate_holds_bound, referral_holds_bound, input_problems_hold_bound, steps_hold_bound, no_steps_hold_bound, client_information_holds_bound, no_client_duty_holds_bound, client_impact_named_bound, initial_timeliness_holds_bound, intermediate_timeliness_holds_bound, an_empty_profile_has_no_problem, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_unbound_element_is_not_an_attribute_list, a_foreign_element_is_not_an_attribute_list, an_atom_is_not_an_attribute_list, an_unbound_value_is_wrong_type, an_unbound_key_is_an_unknown_key_as_given, a_number_key_is_an_unknown_key, a_repeated_contract_key_is_one_duplicate, a_duplicate_is_never_also_wrong_type, a_repeated_unknown_key_is_named_once, contract_problems_come_before_unknown_keys, unsure_is_a_judgement_value, unsure_is_wrong_type_for_a_fact_key, a_key_no_query_reads_is_still_checked, a_fractional_count_is_wrong_type, a_negative_count_is_wrong_type, an_unbound_count_is_wrong_type, profile_problems_come_before_count_problems, zero_hours_is_a_count]).
cp_test_fail_names([every_other_bound_status_is_rejected, not_major_profile_rejects_major]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
