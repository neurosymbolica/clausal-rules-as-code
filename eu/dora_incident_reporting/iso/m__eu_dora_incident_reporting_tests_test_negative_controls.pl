% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_reporting_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_reporting_dora_incident_reporting, [dora_incident_reporting_status/2, dora_incident_reporting_status_values/1, major_ict_incident_status/3, dora_reporting_steps/2, client_information_status/3, initial_notification_timeliness/5, intermediate_report_timeliness/3]).
:- use_module(m__eu_dora_incident_reporting_fixtures, [dora_incident_reporting_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    dora_incident_reporting_status_values(StatusValues),
    StatusValues = [_FirstStatus, _SecondStatus|_OtherStatuses].
test(major_and_not_major_are_table_atoms) :-
    dora_incident_reporting_status_values(StatusValues),
    member(major, StatusValues),
    member(not_major, StatusValues).
test(the_baseline_profile_yields_exactly_one_status) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    findall(Status, dora_incident_reporting_status(Profile, Status), Statuses),
    length(Statuses, 1).
test(malicious_access_positive) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    major_ict_incident_status(Profile, major, [cite(eu_reg_2024_1772_art_8_1)]).
test(critical_services_false_near_miss) :-
    dora_incident_reporting_profile_for(not_major_no_critical_services, Profile),
    major_ict_incident_status(Profile, not_major, [cite(eu_reg_2024_1772_art_8_1)]).
test(two_thresholds_positive) :-
    dora_incident_reporting_profile_for(major_by_two_thresholds, Profile),
    major_ict_incident_status(Profile, major, [cite(eu_reg_2024_1772_art_8_1)]).
test(one_threshold_near_miss) :-
    dora_incident_reporting_profile_for(malicious_access_not_met_one_other_threshold, Profile),
    major_ict_incident_status(Profile, not_major, [cite(eu_reg_2024_1772_art_8_1)]).
test(recorded_major_positive) :-
    dora_incident_reporting_profile_for(major_by_recorded_classification_with_contrary_critical_services, Profile),
    major_ict_incident_status(Profile, major, [cite(eu_reg_2024_1772_art_8_1), cite(eu_reg_2022_2554_art_18_1)]).
test(recorded_not_major_near_miss) :-
    dora_incident_reporting_profile_for(recorded_not_major_with_contrary_critical_services, Profile),
    major_ict_incident_status(Profile, not_major, [cite(eu_reg_2024_1772_art_8_1)]).
test(missing_key_positive) :-
    dora_incident_reporting_profile_for(indeterminate_names_data_losses_malicious_access, Profile),
    major_ict_incident_status(Profile, indeterminate([data_losses_malicious_access_threshold_met]), []).
test(given_key_near_miss_refers) :-
    dora_incident_reporting_profile_for(referral_on_critical_services, Profile),
    major_ict_incident_status(Profile, needs_legal_review(open_textured(critical_services_affected, cite(eu_reg_2024_1772_art_6)), _Context), []).
test(decided_judgement_near_miss) :-
    major_ict_incident_status([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, true)], major, [cite(eu_reg_2024_1772_art_8_1)]).
test(bad_profile_positive) :-
    dora_incident_reporting_profile_for(bad_profile_duplicate_and_unknown, Profile),
    major_ict_incident_status(Profile, input_problems([duplicate_key(critical_services_affected), unknown_key(colour)]), []).
test(cleaned_profile_near_miss) :-
    major_ict_incident_status([attribute(critical_services_affected, true)], indeterminate([data_losses_malicious_access_threshold_met]), []).
test(steps_positive) :-
    dora_incident_reporting_profile_for(major_by_two_thresholds, Profile),
    dora_reporting_steps(Profile, Steps),
    length(Steps, 4).
test(no_steps_near_miss) :-
    dora_incident_reporting_profile_for(malicious_access_not_met_one_other_threshold, Profile),
    dora_reporting_steps(Profile, []).
test(inform_clients_positive) :-
    dora_incident_reporting_profile_for(clients_inform, Profile),
    client_information_status(Profile, inform_clients, [cite(eu_reg_2022_2554_art_19_3)]).
test(no_impact_near_miss) :-
    dora_incident_reporting_profile_for(clients_no_impact, Profile),
    client_information_status(Profile, no_client_information_duty, [cite(eu_reg_2022_2554_art_19_3)]).
test(not_major_client_positive) :-
    client_information_status([attribute(critical_services_affected, false), attribute(impact_on_financial_interests_of_clients, true)], no_client_information_duty, [cite(eu_reg_2022_2554_art_19_3)]).
test(major_client_near_miss) :-
    client_information_status([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, true), attribute(impact_on_financial_interests_of_clients, true)], inform_clients, [cite(eu_reg_2022_2554_art_19_3)]).
test(client_impact_named_positive) :-
    client_information_status([], indeterminate([impact_on_financial_interests_of_clients]), []).
test(client_impact_given_near_miss) :-
    client_information_status([attribute(impact_on_financial_interests_of_clients, true)], indeterminate([critical_services_affected]), []).
test(unsure_client_impact_positive) :-
    client_information_status([attribute(incident_classified_as_major, true), attribute(impact_on_financial_interests_of_clients, unsure)], needs_legal_review(open_textured(impact_on_financial_interests_of_clients, cite(eu_reg_2022_2554_art_19_3)), [inputs_relied_on([impact_on_financial_interests_of_clients - unsure])]), []).
test(four_hours_positive) :-
    initial_notification_timeliness([], 0, 4, 4, on_time).
test(five_hours_near_miss) :-
    initial_notification_timeliness([], 0, 5, 5, indeterminate([initial_notification_weekend_extension])).
test(late_classification_positive) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    initial_notification_timeliness(Profile, 25, 4, 29, on_time).
test(classification_at_hour_twenty_four_near_miss) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    initial_notification_timeliness(Profile, 24, 4, 28, late(hour_limit)).
test(initial_weekend_saved_positive) :-
    initial_notification_timeliness([attribute(initial_notification_weekend_extension, true)], 0, 5, 5, on_time).
test(initial_weekend_refused_near_miss) :-
    initial_notification_timeliness([attribute(initial_notification_weekend_extension, false)], 0, 5, 5, late(hour_limit)).
test(seventy_two_hours_positive) :-
    intermediate_report_timeliness([], 72, on_time).
test(seventy_three_hours_near_miss) :-
    intermediate_report_timeliness([], 73, indeterminate([intermediate_report_weekend_extension])).
test(intermediate_weekend_saved_positive) :-
    intermediate_report_timeliness([attribute(intermediate_report_weekend_extension, true)], 73, on_time).
test(intermediate_weekend_refused_near_miss) :-
    intermediate_report_timeliness([attribute(intermediate_report_weekend_extension, false)], 73, late(hour_limit)).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    dora_incident_reporting_profile_for(major_by_malicious_access, Profile),
    findall(Status, dora_incident_reporting_status(Profile, Status), [BaselineStatus]),
    dora_incident_reporting_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    dora_incident_reporting_status(Profile, Other).
test(critical_services_false_is_not_major, fail) :-
    dora_incident_reporting_profile_for(not_major_no_critical_services, Profile),
    major_ict_incident_status(Profile, major, _Citations).
test(one_threshold_is_not_major, fail) :-
    dora_incident_reporting_profile_for(malicious_access_not_met_one_other_threshold, Profile),
    major_ict_incident_status(Profile, major, _Citations).
test(recorded_not_major_is_not_major_by_record, fail) :-
    dora_incident_reporting_profile_for(recorded_not_major_with_contrary_critical_services, Profile),
    major_ict_incident_status(Profile, major, _Citations).
test(given_key_names_no_missing_key, fail) :-
    dora_incident_reporting_profile_for(referral_on_critical_services, Profile),
    major_ict_incident_status(Profile, indeterminate(_MissingKeys), _Citations).
test(decided_judgement_does_not_refer, fail) :-
    major_ict_incident_status([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, true)], needs_legal_review(_Reason, _Context), _Citations).
test(cleaned_profile_has_no_input_problems, fail) :-
    major_ict_incident_status([attribute(critical_services_affected, true)], input_problems(_Problems), _Citations).
test(not_major_has_no_step, fail) :-
    dora_incident_reporting_profile_for(malicious_access_not_met_one_other_threshold, Profile),
    dora_reporting_steps(Profile, [_FirstStep|_OtherSteps]).
test(no_impact_does_not_inform, fail) :-
    dora_incident_reporting_profile_for(clients_no_impact, Profile),
    client_information_status(Profile, inform_clients, _Citations).
test(impact_does_not_end_the_duty, fail) :-
    dora_incident_reporting_profile_for(clients_inform, Profile),
    client_information_status(Profile, no_client_information_duty, _Citations).
test(major_client_has_a_duty, fail) :-
    client_information_status([attribute(critical_services_affected, true), attribute(data_losses_malicious_access_threshold_met, true), attribute(impact_on_financial_interests_of_clients, true)], no_client_information_duty, _Citations).
test(given_client_impact_is_not_named, fail) :-
    client_information_status([attribute(impact_on_financial_interests_of_clients, true)], indeterminate([impact_on_financial_interests_of_clients]), _Citations).
test(unsure_client_impact_is_not_inform, fail) :-
    client_information_status([attribute(incident_classified_as_major, true), attribute(impact_on_financial_interests_of_clients, unsure)], inform_clients, _Citations).
test(five_hours_is_not_on_time, fail) :-
    initial_notification_timeliness([], 0, 5, 5, on_time).
test(classification_at_hour_twenty_four_is_not_on_time, fail) :-
    dora_incident_reporting_profile_for(weekend_extension_refused, Profile),
    initial_notification_timeliness(Profile, 24, 4, 28, on_time).
test(initial_weekend_refused_is_not_on_time, fail) :-
    initial_notification_timeliness([attribute(initial_notification_weekend_extension, false)], 0, 5, 5, on_time).
test(seventy_three_hours_is_not_on_time, fail) :-
    intermediate_report_timeliness([], 73, on_time).
test(intermediate_weekend_refused_is_not_on_time, fail) :-
    intermediate_report_timeliness([attribute(intermediate_report_weekend_extension, false)], 73, on_time).

cp_test_names([the_status_table_has_a_near_miss_atom, major_and_not_major_are_table_atoms, the_baseline_profile_yields_exactly_one_status, malicious_access_positive, critical_services_false_near_miss, two_thresholds_positive, one_threshold_near_miss, recorded_major_positive, recorded_not_major_near_miss, missing_key_positive, given_key_near_miss_refers, decided_judgement_near_miss, bad_profile_positive, cleaned_profile_near_miss, steps_positive, no_steps_near_miss, inform_clients_positive, no_impact_near_miss, not_major_client_positive, major_client_near_miss, client_impact_named_positive, client_impact_given_near_miss, unsure_client_impact_positive, four_hours_positive, five_hours_near_miss, late_classification_positive, classification_at_hour_twenty_four_near_miss, initial_weekend_saved_positive, initial_weekend_refused_near_miss, seventy_two_hours_positive, seventy_three_hours_near_miss, intermediate_weekend_saved_positive, intermediate_weekend_refused_near_miss]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, critical_services_false_is_not_major, one_threshold_is_not_major, recorded_not_major_is_not_major_by_record, given_key_names_no_missing_key, decided_judgement_does_not_refer, cleaned_profile_has_no_input_problems, not_major_has_no_step, no_impact_does_not_inform, impact_does_not_end_the_duty, major_client_has_a_duty, given_client_impact_is_not_named, unsure_client_impact_is_not_inform, five_hours_is_not_on_time, classification_at_hour_twenty_four_is_not_on_time, initial_weekend_refused_is_not_on_time, seventy_three_hours_is_not_on_time, intermediate_weekend_refused_is_not_on_time]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
