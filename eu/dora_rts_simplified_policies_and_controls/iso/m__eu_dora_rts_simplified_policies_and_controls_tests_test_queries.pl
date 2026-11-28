% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_policies_and_controls_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_queries, [dora_rts_simplified_policies_and_controls_profile_keys/1, dora_rts_simplified_policies_and_controls_what_if/4, dora_rts_simplified_policies_and_controls_compliance_check/3]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_kernel, [dora_rts_simplified_policies_and_controls_input_problems/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_dora_rts_simplified_policies_and_controls, [decide_dora_rts_simplified_policies_and_controls/2, dora_rts_simplified_policies_and_controls_checklist/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_fixtures, [dora_rts_simplified_policies_and_controls_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_simplified_policies_and_controls_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, simplified_internal_governance_and_control_framework_in_place, management_body_bears_overall_responsibility_for_simplified_framework, management_body_set_ict_roles_and_responsibilities, management_body_set_information_security_objectives_and_ict_requirements, management_body_approves_and_reviews_classification_risks_and_impact_analysis, management_body_approves_and_reviews_continuity_plans_and_recovery_measures, management_body_allocates_and_reviews_resilience_budget_yearly, management_body_specifies_and_implements_title_iii_policies_and_measures, management_body_identifies_and_implements_asset_protection_procedures, management_body_keeps_staff_ict_risk_knowledge_up_to_date, management_body_established_reporting_arrangements, control_and_internal_audit_functions_segregated_and_independent, simplified_framework_subject_to_internal_audit, critical_ict_audit_findings_verified_and_remediated, information_security_policy_developed_documented_and_implemented, ict_security_measures_established_and_implemented, critical_functions_and_supporting_assets_identified_classified_and_documented, critical_functions_supported_by_third_party_providers_identified, framework_determines_ict_risk_tolerance_levels, framework_identifies_and_assesses_ict_risks, framework_specifies_mitigation_strategies, framework_monitors_mitigation_effectiveness, framework_assesses_risks_from_changes_tests_and_incidents, ict_risk_assessment_carried_out_and_documented_periodically, threats_and_vulnerabilities_monitored_and_risk_scenarios_reviewed, incident_response_alert_thresholds_and_criteria_set, physical_security_measures_identified_and_implemented, premises_and_data_centres_protected, access_control_procedures_developed_enforced_and_reviewed, access_rights_managed_on_need_to_know_and_least_privilege, user_accountability_ensured, account_management_procedures_in_place, authentication_methods_commensurate_and_strong_where_required, access_rights_reviewed_and_withdrawn_when_not_required, ict_asset_lifecycle_monitored_and_managed, third_party_support_of_ict_assets_monitored, ict_capacity_requirements_and_availability_measures_identified, vulnerability_scanning_performed_and_patches_deployed, legacy_and_unsupported_ict_asset_risks_managed, access_operations_and_change_events_logged, anomalous_activities_monitored_and_analysed, cyber_threat_information_monitored, leakages_malicious_code_and_vulnerabilities_identified, network_and_data_security_safeguards_developed_and_implemented, data_in_use_in_transit_and_at_rest_protected, software_storage_media_and_endpoint_security_measures_implemented, unauthorised_connections_prevented_and_network_traffic_secured, data_secured_during_network_transmissions, secure_data_deletion_process_in_place, secure_storage_device_disposal_process_in_place, teleworking_and_private_device_measures_implemented].
test(the_reexported_input_check_answers_once) :-
    findall(Problems, dora_rts_simplified_policies_and_controls_input_problems([attribute(dora_entity_type, credit_institution)], Problems), Answers),
    Answers == [[unknown_key(dora_entity_type)]].
test(eligibility_verdict_is_complete_once) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    findall(Verdict, decide_dora_rts_simplified_policies_and_controls(Profile, Verdict), Verdicts),
    Verdicts = [dora_rts_simplified_policies_and_controls_verdict(complete, [_|_])].
test(justification_checklist_cites_every_item) :-
    dora_rts_simplified_policies_and_controls_profile_for(two_duties_not_performed, Profile),
    dora_rts_simplified_policies_and_controls_checklist(Profile, Items),
    length(Items, 52),
    maplist(cited_item, Items),
    member(item(protection_of_premises_and_data_centres, unmet(not_performed), cite(eu_reg_2024_1774_art_32_2)), Items).
test(what_if_a_duty_turns_false_gives_incomplete) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    findall(Status, dora_rts_simplified_policies_and_controls_what_if(Profile, teleworking_and_private_device_measures_implemented, false, Status), Statuses),
    Statuses == [incomplete].
test(what_if_the_failing_duty_is_performed_gives_complete) :-
    dora_rts_simplified_policies_and_controls_profile_for(one_duty_not_performed, Profile),
    findall(Status, dora_rts_simplified_policies_and_controls_what_if(Profile, teleworking_and_private_device_measures_implemented, true, Status), Statuses),
    Statuses == [complete].
test(what_if_the_gate_is_false_gives_not_article_16_1_entity) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    dora_rts_simplified_policies_and_controls_what_if(Profile, financial_entity_is_article_16_1_entity, false, not_article_16_1_entity).
test(what_if_repairs_a_duplicated_gate) :-
    dora_rts_simplified_policies_and_controls_profile_for(gate_given_twice, Profile),
    dora_rts_simplified_policies_and_controls_what_if(Profile, financial_entity_is_article_16_1_entity, true, complete).
test(what_if_unsure_refers) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    dora_rts_simplified_policies_and_controls_what_if(Profile, user_accountability_ensured, unsure, needs_legal_review(open_textured(user_accountability_ensured, cite(eu_reg_2024_1774_art_33)), _)).
test(compliance_omitting_a_duty_is_forbidden_for_an_entity) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    findall(Verdict, dora_rts_simplified_policies_and_controls_compliance_check(Profile, omit(protection_of_premises_and_data_centres), Verdict), Verdicts),
    Verdicts == [compliance(forbidden, [cite(eu_reg_2024_1774_art_32_2)])].
test(compliance_performing_a_duty_is_permitted_for_an_entity) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    findall(Verdict, dora_rts_simplified_policies_and_controls_compliance_check(Profile, perform(event_logging), Verdict), Verdicts),
    Verdicts == [compliance(permitted, [cite(eu_reg_2024_1774_art_34)])].
test(compliance_omission_is_permitted_outside_article_16_1) :-
    dora_rts_simplified_policies_and_controls_profile_for(article_16_1_entity_false, Profile),
    findall(Verdict, dora_rts_simplified_policies_and_controls_compliance_check(Profile, omit(event_logging), Verdict), Verdicts),
    Verdicts == [compliance(permitted, [cite(eu_reg_2022_2554_art_16_1)])].
test(compliance_asks_an_absent_gate) :-
    findall(Verdict, dora_rts_simplified_policies_and_controls_compliance_check([], omit(event_logging), Verdict), Verdicts),
    Verdicts == [indeterminate([financial_entity_is_article_16_1_entity])].
test(compliance_refuses_input_problems) :-
    dora_rts_simplified_policies_and_controls_profile_for(microenterprise_key_given, Profile),
    findall(Verdict, dora_rts_simplified_policies_and_controls_compliance_check(Profile, omit(event_logging), Verdict), Verdicts),
    Verdicts == [input_problems([unknown_key(financial_entity_is_microenterprise)])].

cited_item(item(_, _, cite(_))).

test(compliance_omission_is_not_forbidden_outside_article_16_1, fail) :-
    dora_rts_simplified_policies_and_controls_profile_for(article_16_1_entity_false, Profile),
    dora_rts_simplified_policies_and_controls_compliance_check(Profile, omit(event_logging), compliance(forbidden, _)).
test(compliance_knows_no_other_duty, fail) :-
    dora_rts_simplified_policies_and_controls_compliance_check([attribute(financial_entity_is_article_16_1_entity, true)], omit(microenterprise_exemption), _).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_answers_once, eligibility_verdict_is_complete_once, justification_checklist_cites_every_item, what_if_a_duty_turns_false_gives_incomplete, what_if_the_failing_duty_is_performed_gives_complete, what_if_the_gate_is_false_gives_not_article_16_1_entity, what_if_repairs_a_duplicated_gate, what_if_unsure_refers, compliance_omitting_a_duty_is_forbidden_for_an_entity, compliance_performing_a_duty_is_permitted_for_an_entity, compliance_omission_is_permitted_outside_article_16_1, compliance_asks_an_absent_gate, compliance_refuses_input_problems]).
cp_test_fail_names([compliance_omission_is_not_forbidden_outside_article_16_1, compliance_knows_no_other_duty]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
