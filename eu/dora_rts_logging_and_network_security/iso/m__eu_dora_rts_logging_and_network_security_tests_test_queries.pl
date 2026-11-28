% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_logging_and_network_security_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_logging_and_network_security_queries, [dora_rts_logging_and_network_security_profile_keys/1, dora_rts_logging_and_network_security_what_if/4, dora_rts_logging_and_network_security_compliance_check/3, dora_rts_logging_and_network_security_eligibility/3, dora_rts_logging_and_network_security_justification/4, required/1, indeterminate/1, open_textured/2, wrong_type/1]).
:- use_module(m__eu_dora_rts_logging_and_network_security_fixtures, [dora_rts_logging_and_network_security_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_logging_and_network_security_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, financial_entity_has_ict_systems_supporting_critical_or_important_functions, logging_procedures_protocols_and_tools_developed_documented_and_implemented, logging_procedures_identify_logged_events_retention_and_log_data_security, logging_detail_aligned_with_purpose_and_usage, logging_covers_access_control_and_identity_management_events, logging_covers_capacity_management_events, logging_covers_change_management_events, logging_covers_ict_operations_events, logging_covers_network_traffic_events, logging_systems_and_log_information_protected, logging_system_failure_detection_measures_in_place, ict_system_clocks_synchronised_to_reliable_reference_time_source, log_retention_period_established_taking_into_account_required_considerations, network_security_management_policies_procedures_protocols_and_tools_developed_documented_and_implemented, network_segregation_and_segmentation_considering_criticality_classification_and_risk_profile, network_connections_and_data_flows_documented, separate_dedicated_administration_network_used, network_access_controls_identified_and_implemented, network_connections_encrypted, networks_designed_in_line_with_ict_security_requirements, traffic_to_internet_and_external_connections_secured, firewall_rules_roles_responsibilities_and_steps_identified, network_architecture_and_security_design_reviewed_once_a_year, network_architecture_and_security_design_reviewed_periodically, subnetworks_and_network_components_isolation_measures_in_place, secure_network_configuration_baseline_and_hardening_implemented, inactive_system_and_remote_sessions_limited_locked_and_terminated, network_services_security_measures_and_service_levels_specified, network_services_provider_type_identified, firewall_rules_and_connection_filters_reviewed_on_a_regular_basis, firewall_rules_and_connection_filters_for_critical_or_important_systems_verified_at_least_every_6_months, information_in_transit_policies_procedures_protocols_and_tools_developed_documented_and_implemented, data_protected_during_network_transmission_with_compliance_assessment, data_leakage_prevented_and_detected_and_external_transfer_secured, confidentiality_and_non_disclosure_requirements_implemented_documented_and_reviewed, information_in_transit_policies_designed_on_classification_and_risk_assessment].
test(what_if_a_duty_turns_false_is_incomplete) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Status, dora_rts_logging_and_network_security_what_if(Profile, network_connections_encrypted, false, Status), Statuses),
    Statuses == [incomplete].
test(what_if_the_gate_is_dropped_asks_for_it) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    dora_rts_logging_and_network_security_what_if(Profile, financial_entity_is_article_16_1_entity, absent, Status),
    Status == indeterminate([financial_entity_is_article_16_1_entity]).
test(what_if_the_gate_is_true_is_simplified_framework_entity) :-
    dora_rts_logging_and_network_security_profile_for(one_duty_unperformed_large, Profile),
    dora_rts_logging_and_network_security_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_the_failing_duty_is_performed_is_complete) :-
    dora_rts_logging_and_network_security_profile_for(one_duty_unperformed_large, Profile),
    dora_rts_logging_and_network_security_what_if(Profile, network_connections_encrypted, true, complete).
test(omitting_an_applying_duty_is_forbidden) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Verdict, dora_rts_logging_and_network_security_compliance_check(Profile, omit(yearly_network_architecture_review), Verdict), Verdicts),
    Verdicts == [forbidden].
test(omitting_a_duty_that_does_not_apply_is_permitted) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    dora_rts_logging_and_network_security_compliance_check(Profile, omit(periodic_network_architecture_review), permitted).
test(a_microenterprise_may_omit_the_yearly_review) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_microenterprise, Profile),
    dora_rts_logging_and_network_security_compliance_check(Profile, omit(yearly_network_architecture_review), permitted).
test(a_microenterprise_may_not_omit_the_periodic_review) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_microenterprise, Profile),
    dora_rts_logging_and_network_security_compliance_check(Profile, omit(periodic_network_architecture_review), forbidden).
test(an_article_16_1_entity_may_omit_any_duty) :-
    dora_rts_logging_and_network_security_profile_for(article_16_1_entity_with_duties_unperformed, Profile),
    dora_rts_logging_and_network_security_compliance_check(Profile, omit(network_access_controls), permitted).
test(an_absent_gate_leaves_the_omission_open) :-
    dora_rts_logging_and_network_security_profile_for(gate_absent, Profile),
    dora_rts_logging_and_network_security_compliance_check(Profile, omit(network_access_controls), Verdict),
    Verdict == indeterminate([financial_entity_is_article_16_1_entity]).
test(a_malformed_profile_gives_its_problems) :-
    dora_rts_logging_and_network_security_profile_for(malformed_encryption_value, Profile),
    dora_rts_logging_and_network_security_compliance_check(Profile, omit(network_access_controls), Verdict),
    Verdict == input_problems([wrong_type(network_connections_encrypted)]).
test(all_performed_is_eligible_with_its_checklist) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Verdict - Checklist, dora_rts_logging_and_network_security_eligibility(Profile, Verdict, Checklist), Answers),
    Answers = [eligible - Checklist],
    length(Checklist, 35).
test(an_unperformed_duty_is_ineligible) :-
    dora_rts_logging_and_network_security_profile_for(one_duty_unperformed_large, Profile),
    dora_rts_logging_and_network_security_eligibility(Profile, ineligible, Checklist),
    member(item(encryption_of_network_connections, unmet(duty_not_performed), cite(eu_reg_2024_1774_art_13_e)), Checklist).
test(an_article_16_1_entity_is_inapplicable) :-
    dora_rts_logging_and_network_security_profile_for(article_16_1_entity_with_duties_unperformed, Profile),
    dora_rts_logging_and_network_security_eligibility(Profile, inapplicable, _).
test(an_unsure_duty_is_indeterminate) :-
    dora_rts_logging_and_network_security_profile_for(unsure_encryption, Profile),
    dora_rts_logging_and_network_security_eligibility(Profile, indeterminate, Checklist),
    member(item(encryption_of_network_connections, unknown([network_connections_encrypted]), cite(eu_reg_2024_1774_art_13_e)), Checklist).
test(a_malformed_profile_is_indeterminate_without_a_checklist) :-
    dora_rts_logging_and_network_security_profile_for(malformed_encryption_value, Profile),
    dora_rts_logging_and_network_security_eligibility(Profile, indeterminate, Checklist),
    Checklist == [].
test(a_performed_duty_is_justified_with_its_citation) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Status - Citation, dora_rts_logging_and_network_security_justification(Profile, encryption_of_network_connections, Status, Citation), Answers),
    Answers == [met - cite(eu_reg_2024_1774_art_13_e)].
test(a_duty_that_does_not_apply_is_inapplicable) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    dora_rts_logging_and_network_security_justification(Profile, periodic_network_architecture_review, inapplicable, cite(eu_reg_2024_1774_art_13_i)).
test(every_checklist_item_carries_a_citation) :-
    dora_rts_logging_and_network_security_profile_for(all_performed_large, Profile),
    findall(Key, dora_rts_logging_and_network_security_justification(Profile, _, _, cite(Key)), Keys),
    length(Keys, 35).
test(result_constructors_accept_their_shapes) :-
    required([network_design]),
    indeterminate([financial_entity_is_article_16_1_entity]),
    open_textured(network_connections_encrypted, cite(eu_reg_2024_1774_art_13_e)),
    wrong_type(profile).

test(what_if_the_failing_duty_is_performed_is_not_incomplete, fail) :-
    dora_rts_logging_and_network_security_profile_for(one_duty_unperformed_large, Profile),
    dora_rts_logging_and_network_security_what_if(Profile, network_connections_encrypted, true, incomplete).
test(an_unperformed_duty_is_not_eligible, fail) :-
    dora_rts_logging_and_network_security_profile_for(one_duty_unperformed_large, Profile),
    dora_rts_logging_and_network_security_eligibility(Profile, eligible, _).
test(a_malformed_profile_has_no_justification, fail) :-
    dora_rts_logging_and_network_security_profile_for(malformed_encryption_value, Profile),
    dora_rts_logging_and_network_security_justification(Profile, _, _, _).
test(an_empty_required_list_is_not_a_result, fail) :-
    required([]).

cp_test_names([profile_keys_are_the_contract_keys, what_if_a_duty_turns_false_is_incomplete, what_if_the_gate_is_dropped_asks_for_it, what_if_the_gate_is_true_is_simplified_framework_entity, what_if_the_failing_duty_is_performed_is_complete, omitting_an_applying_duty_is_forbidden, omitting_a_duty_that_does_not_apply_is_permitted, a_microenterprise_may_omit_the_yearly_review, a_microenterprise_may_not_omit_the_periodic_review, an_article_16_1_entity_may_omit_any_duty, an_absent_gate_leaves_the_omission_open, a_malformed_profile_gives_its_problems, all_performed_is_eligible_with_its_checklist, an_unperformed_duty_is_ineligible, an_article_16_1_entity_is_inapplicable, an_unsure_duty_is_indeterminate, a_malformed_profile_is_indeterminate_without_a_checklist, a_performed_duty_is_justified_with_its_citation, a_duty_that_does_not_apply_is_inapplicable, every_checklist_item_carries_a_citation, result_constructors_accept_their_shapes]).
cp_test_fail_names([what_if_the_failing_duty_is_performed_is_not_incomplete, an_unperformed_duty_is_not_eligible, a_malformed_profile_has_no_justification, an_empty_required_list_is_not_a_result]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
