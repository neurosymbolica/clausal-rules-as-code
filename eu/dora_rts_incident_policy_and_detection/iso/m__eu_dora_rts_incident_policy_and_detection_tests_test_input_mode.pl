% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [dora_rts_incident_policy_and_detection_status/2, dora_rts_incident_policy_and_detection_status_values/1, rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_profile_for/2]).

test(complete_holds_with_the_verdict_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, complete).
test(incomplete_holds_with_the_verdict_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_failed_case, Profile),
    dora_rts_incident_policy_and_detection_status(Profile, incomplete).
test(simplified_framework_entity_holds_with_the_verdict_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(simplified_framework_entity_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(an_absent_gate_holds_with_the_status_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(gate_absent_case, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(a_referral_holds_with_the_reason_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(unsure_referral_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, needs_legal_review(open_textured(alerts_prioritised_within_expected_resolution_time, cite(eu_reg_2024_1774_art_23_2_c)), [inputs_relied_on(_Pairs)]), []).
test(required_holds_with_the_full_list_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    rts_incident_policy_and_detection_duties_required(Profile, required([ict_related_incident_policy, documentation_of_incident_management_process, list_of_relevant_contacts, incident_management_mechanisms, retention_of_incident_evidence, analysis_of_significant_or_recurring_incidents, secure_retention_of_incident_evidence, detection_and_response_roles_and_responsibilities, collection_monitoring_and_analysis, identification_of_anomalies_and_alerting_tools, prioritisation_of_alerts, recording_and_evaluation_of_anomalous_activities, automated_alerts_on_data_source_and_log_integrity, protection_of_records_of_anomalous_activities, logging_of_detected_anomalous_activities, consideration_of_incident_detection_criteria, consideration_of_criticality_of_affected_services]), _Citations).
test(outstanding_holds_with_the_list_and_citation_bound) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_failed_case, Profile),
    rts_incident_policy_and_detection_duties_outstanding(Profile, outstanding([consideration_of_criticality_of_affected_services]), [cite(eu_reg_2024_1774_art_23_6)]).
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    dora_rts_incident_policy_and_detection_input_problems(Profile, []).
test(the_gate_true_with_duty_keys_present_is_not_a_problem) :-
    dora_rts_incident_policy_and_detection_profile_for(simplified_framework_entity_case, Profile),
    dora_rts_incident_policy_and_detection_input_problems(Profile, []).
test(the_empty_profile_has_no_problem) :-
    dora_rts_incident_policy_and_detection_input_problems([], []).
test(problems_come_in_contract_order_then_unknown_keys) :-
    dora_rts_incident_policy_and_detection_profile_for(ill_formed_case, Profile),
    dora_rts_incident_policy_and_detection_input_problems(Profile, Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity), duplicate_key(ict_related_incident_policy_developed_documented_and_implemented), unknown_key(microenterprise)].
test(contract_order_not_profile_order) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(colour, blue), attribute(criticality_of_affected_services_considered, maybe), attribute(financial_entity_is_article_16_1_entity, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity), wrong_type(criticality_of_affected_services_considered), unknown_key(colour)].
test(a_duplicate_with_equal_values_is_duplicate_only) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(prioritisation_unused, true), attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, true)], Problems),
    Problems == [duplicate_key(financial_entity_is_article_16_1_entity), unknown_key(prioritisation_unused)].
test(a_duplicate_with_bad_values_is_never_wrong_type) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(criticality_of_affected_services_considered, 7), attribute(criticality_of_affected_services_considered, maybe)], [duplicate_key(criticality_of_affected_services_considered)]).
test(a_repeated_unknown_key_is_named_once) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(colour, blue), attribute(colour, red)], [unknown_key(colour)]).
test(an_unknown_key_with_an_unbound_value_is_unknown_only) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(colour, _Anything)], Problems),
    Problems == [unknown_key(colour)].
test(an_unbound_key_is_named_as_that_variable) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(Key, true), attribute(Key, false)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(an_integer_and_a_float_key_are_two_keys) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(7, true), attribute(7.0, true)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(a_compound_key_is_unknown_as_given) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(key(colour), true)], Problems),
    Problems == [unknown_key(key(colour))].
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(criticality_of_affected_services_considered, _Value)], [wrong_type(criticality_of_affected_services_considered)]).
test(a_number_value_is_wrong_type) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(criticality_of_affected_services_considered, 1.0)], [wrong_type(criticality_of_affected_services_considered)]).
test(unsure_is_a_judgement_value) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(criticality_of_affected_services_considered, unsure)], []).
test(unsure_is_not_a_gate_value) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], [wrong_type(financial_entity_is_article_16_1_entity)]).
test(a_list_with_a_bare_atom_is_not_an_attribute_list) :-
    dora_rts_incident_policy_and_detection_profile_for(not_attribute_list_case, Profile),
    dora_rts_incident_policy_and_detection_input_problems(Profile, [wrong_type(profile)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_rts_incident_policy_and_detection_input_problems(_Profile, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(colour, blue)|_Tail], [wrong_type(profile)]).
test(a_list_with_an_unbound_element_is_not_an_attribute_list) :-
    dora_rts_incident_policy_and_detection_input_problems([attribute(colour, blue), _Element], [wrong_type(profile)]).
test(the_input_check_yields_one_solution) :-
    findall(Problems, dora_rts_incident_policy_and_detection_input_problems([attribute(colour, blue), attribute(colour, red)], Problems), Solutions),
    length(Solutions, 1).

test(every_other_table_status_is_rejected_for_the_complete_case, fail) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Profile),
    dora_rts_incident_policy_and_detection_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_incident_policy_and_detection_status(Profile, Other).

cp_test_names([complete_holds_with_the_verdict_bound, incomplete_holds_with_the_verdict_bound, simplified_framework_entity_holds_with_the_verdict_bound, an_absent_gate_holds_with_the_status_bound, a_referral_holds_with_the_reason_bound, required_holds_with_the_full_list_bound, outstanding_holds_with_the_list_and_citation_bound, a_well_formed_profile_has_no_problem, the_gate_true_with_duty_keys_present_is_not_a_problem, the_empty_profile_has_no_problem, problems_come_in_contract_order_then_unknown_keys, contract_order_not_profile_order, a_duplicate_with_equal_values_is_duplicate_only, a_duplicate_with_bad_values_is_never_wrong_type, a_repeated_unknown_key_is_named_once, an_unknown_key_with_an_unbound_value_is_unknown_only, an_unbound_key_is_named_as_that_variable, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_integer_and_a_float_key_are_two_keys, a_compound_key_is_unknown_as_given, an_unbound_value_of_a_contract_key_is_wrong_type, a_number_value_is_wrong_type, unsure_is_a_judgement_value, unsure_is_not_a_gate_value, a_list_with_a_bare_atom_is_not_an_attribute_list, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_list_with_an_unbound_element_is_not_an_attribute_list, the_input_check_yields_one_solution]).
cp_test_fail_names([every_other_table_status_is_rejected_for_the_complete_case]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
