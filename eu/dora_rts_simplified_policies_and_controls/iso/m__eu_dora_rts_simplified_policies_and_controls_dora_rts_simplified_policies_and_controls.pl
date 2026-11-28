% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_policies_and_controls_dora_rts_simplified_policies_and_controls, [simplified_policies_and_controls_duties_required/3, simplified_policies_and_controls_duties_complete/3, simplified_policies_and_controls_duties_outstanding/3, decide_dora_rts_simplified_policies_and_controls/2, dora_rts_simplified_policies_and_controls_status/2, dora_rts_simplified_policies_and_controls_checklist/2, dora_rts_simplified_policies_and_controls_decision_resolvable/1, dora_rts_simplified_policies_and_controls_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys_values/3]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_kernel, [dora_rts_simplified_policies_and_controls_input_problems/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).

dora_rts_simplified_policies_and_controls_status_values([complete, incomplete, not_article_16_1_entity]).

fixed_citations([cite(eu_reg_2022_2554_art_16_1), cite(eu_reg_2024_1774_art_28_1), cite(eu_reg_2024_1774_art_28_2), cite(eu_reg_2024_1774_art_28_4), cite(eu_reg_2024_1774_art_28_5), cite(eu_reg_2024_1774_art_28_6), cite(eu_reg_2024_1774_art_29_1), cite(eu_reg_2024_1774_art_29_2), cite(eu_reg_2024_1774_art_30_1), cite(eu_reg_2024_1774_art_30_2), cite(eu_reg_2024_1774_art_31_1), cite(eu_reg_2024_1774_art_31_2), cite(eu_reg_2024_1774_art_31_3), cite(eu_reg_2024_1774_art_31_4), cite(eu_reg_2024_1774_art_32_1), cite(eu_reg_2024_1774_art_32_2), cite(eu_reg_2024_1774_art_32_3), cite(eu_reg_2024_1774_art_33), cite(eu_reg_2024_1774_art_34), cite(eu_reg_2024_1774_art_35)]).

gate_key(financial_entity_is_article_16_1_entity).

duty_row(internal_governance_and_control_framework, simplified_internal_governance_and_control_framework_in_place, [cite(eu_reg_2024_1774_art_28_1)]).
duty_row(management_body_overall_responsibility, management_body_bears_overall_responsibility_for_simplified_framework, [cite(eu_reg_2024_1774_art_28_2)]).
duty_row(ict_roles_and_responsibilities, management_body_set_ict_roles_and_responsibilities, [cite(eu_reg_2024_1774_art_28_2)]).
duty_row(information_security_objectives_and_ict_requirements, management_body_set_information_security_objectives_and_ict_requirements, [cite(eu_reg_2024_1774_art_28_2)]).
duty_row(approval_of_classification_risks_and_impact_analysis, management_body_approves_and_reviews_classification_risks_and_impact_analysis, [cite(eu_reg_2024_1774_art_28_2)]).
duty_row(approval_of_continuity_plans_and_recovery_measures, management_body_approves_and_reviews_continuity_plans_and_recovery_measures, [cite(eu_reg_2024_1774_art_28_2)]).
duty_row(yearly_digital_operational_resilience_budget, management_body_allocates_and_reviews_resilience_budget_yearly, [cite(eu_reg_2024_1774_art_28_2)]).
duty_row(policies_and_measures_of_title_iii, management_body_specifies_and_implements_title_iii_policies_and_measures, [cite(eu_reg_2024_1774_art_28_2)]).
duty_row(asset_protection_procedures_protocols_and_tools, management_body_identifies_and_implements_asset_protection_procedures, [cite(eu_reg_2024_1774_art_28_2)]).
duty_row(staff_ict_risk_knowledge_and_skills, management_body_keeps_staff_ict_risk_knowledge_up_to_date, [cite(eu_reg_2024_1774_art_28_2)]).
duty_row(reporting_arrangements_to_management_body, management_body_established_reporting_arrangements, [cite(eu_reg_2024_1774_art_28_2)]).
duty_row(segregation_and_independence_of_control_functions, control_and_internal_audit_functions_segregated_and_independent, [cite(eu_reg_2024_1774_art_28_4)]).
duty_row(internal_audit_of_simplified_framework, simplified_framework_subject_to_internal_audit, [cite(eu_reg_2024_1774_art_28_5)]).
duty_row(remediation_of_critical_audit_findings, critical_ict_audit_findings_verified_and_remediated, [cite(eu_reg_2024_1774_art_28_6)]).
duty_row(information_security_policy, information_security_policy_developed_documented_and_implemented, [cite(eu_reg_2024_1774_art_29_1)]).
duty_row(ict_security_measures, ict_security_measures_established_and_implemented, [cite(eu_reg_2024_1774_art_29_2)]).
duty_row(classification_of_functions_and_assets, critical_functions_and_supporting_assets_identified_classified_and_documented, [cite(eu_reg_2024_1774_art_30_1)]).
duty_row(functions_supported_by_third_party_providers, critical_functions_supported_by_third_party_providers_identified, [cite(eu_reg_2024_1774_art_30_2)]).
duty_row(risk_tolerance_levels, framework_determines_ict_risk_tolerance_levels, [cite(eu_reg_2024_1774_art_31_1)]).
duty_row(identification_and_assessment_of_ict_risks, framework_identifies_and_assesses_ict_risks, [cite(eu_reg_2024_1774_art_31_1)]).
duty_row(mitigation_strategies, framework_specifies_mitigation_strategies, [cite(eu_reg_2024_1774_art_31_1)]).
duty_row(monitoring_of_mitigation_effectiveness, framework_monitors_mitigation_effectiveness, [cite(eu_reg_2024_1774_art_31_1)]).
duty_row(assessment_of_change_test_and_incident_risks, framework_assesses_risks_from_changes_tests_and_incidents, [cite(eu_reg_2024_1774_art_31_1)]).
duty_row(periodic_ict_risk_assessment, ict_risk_assessment_carried_out_and_documented_periodically, [cite(eu_reg_2024_1774_art_31_2)]).
duty_row(threat_and_vulnerability_monitoring, threats_and_vulnerabilities_monitored_and_risk_scenarios_reviewed, [cite(eu_reg_2024_1774_art_31_3)]).
duty_row(incident_response_alert_thresholds, incident_response_alert_thresholds_and_criteria_set, [cite(eu_reg_2024_1774_art_31_4)]).
duty_row(physical_security_measures, physical_security_measures_identified_and_implemented, [cite(eu_reg_2024_1774_art_32_1)]).
duty_row(protection_of_premises_and_data_centres, premises_and_data_centres_protected, [cite(eu_reg_2024_1774_art_32_2), cite(eu_reg_2024_1774_art_32_3)]).
duty_row(access_control_procedures, access_control_procedures_developed_enforced_and_reviewed, [cite(eu_reg_2024_1774_art_33)]).
duty_row(need_to_know_access_rights, access_rights_managed_on_need_to_know_and_least_privilege, [cite(eu_reg_2024_1774_art_33)]).
duty_row(user_accountability, user_accountability_ensured, [cite(eu_reg_2024_1774_art_33)]).
duty_row(account_management_procedures, account_management_procedures_in_place, [cite(eu_reg_2024_1774_art_33)]).
duty_row(authentication_methods, authentication_methods_commensurate_and_strong_where_required, [cite(eu_reg_2024_1774_art_33)]).
duty_row(periodic_review_of_access_rights, access_rights_reviewed_and_withdrawn_when_not_required, [cite(eu_reg_2024_1774_art_33)]).
duty_row(lifecycle_of_ict_assets, ict_asset_lifecycle_monitored_and_managed, [cite(eu_reg_2024_1774_art_34)]).
duty_row(third_party_support_of_ict_assets, third_party_support_of_ict_assets_monitored, [cite(eu_reg_2024_1774_art_34)]).
duty_row(capacity_management, ict_capacity_requirements_and_availability_measures_identified, [cite(eu_reg_2024_1774_art_34)]).
duty_row(vulnerability_scanning_and_patching, vulnerability_scanning_performed_and_patches_deployed, [cite(eu_reg_2024_1774_art_34)]).
duty_row(legacy_ict_asset_risks, legacy_and_unsupported_ict_asset_risks_managed, [cite(eu_reg_2024_1774_art_34)]).
duty_row(event_logging, access_operations_and_change_events_logged, [cite(eu_reg_2024_1774_art_34)]).
duty_row(anomalous_activity_monitoring, anomalous_activities_monitored_and_analysed, [cite(eu_reg_2024_1774_art_34)]).
duty_row(cyber_threat_information_monitoring, cyber_threat_information_monitored, [cite(eu_reg_2024_1774_art_34)]).
duty_row(leakage_malicious_code_and_vulnerability_detection, leakages_malicious_code_and_vulnerabilities_identified, [cite(eu_reg_2024_1774_art_34)]).
duty_row(network_and_data_safeguards, network_and_data_security_safeguards_developed_and_implemented, [cite(eu_reg_2024_1774_art_35)]).
duty_row(protection_of_data_in_use_transit_and_rest, data_in_use_in_transit_and_at_rest_protected, [cite(eu_reg_2024_1774_art_35)]).
duty_row(security_of_software_media_systems_and_endpoints, software_storage_media_and_endpoint_security_measures_implemented, [cite(eu_reg_2024_1774_art_35)]).
duty_row(prevention_of_unauthorised_connections, unauthorised_connections_prevented_and_network_traffic_secured, [cite(eu_reg_2024_1774_art_35)]).
duty_row(security_of_network_transmissions, data_secured_during_network_transmissions, [cite(eu_reg_2024_1774_art_35)]).
duty_row(secure_data_deletion, secure_data_deletion_process_in_place, [cite(eu_reg_2024_1774_art_35)]).
duty_row(secure_disposal_of_storage_devices, secure_storage_device_disposal_process_in_place, [cite(eu_reg_2024_1774_art_35)]).
duty_row(teleworking_and_private_devices, teleworking_and_private_device_measures_implemented, [cite(eu_reg_2024_1774_art_35)]).

key_value(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_value(Profile, Key, Value) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

duty_order(Duties) :-
    findall(Duty, duty_row(Duty, _, _), Duties).

duty_states(Profile, States) :-
    findall(Duty - Key - Citations, duty_row(Duty, Key, Citations), Rows),
    maplist(row_state(Profile), Rows, States).

row_state(Profile, Duty - Key - Citations, state(Duty, Key, Value, Citations)) :-
    key_value(Profile, Key, Value).

partition_states([], [], [], []).
partition_states([state(_, _, true, _)|States], Failing, Absent, Unsure) :-
    partition_states(States, Failing, Absent, Unsure).
partition_states([state(Duty, _, false, Citations)|States], [Duty - Citations|Failing], Absent, Unsure) :-
    implements(eu_reg_2022_2554_art_16_1),
    partition_states(States, Failing, Absent, Unsure).
partition_states([state(_, Key, absent, _)|States], Failing, [Key|Absent], Unsure) :-
    partition_states(States, Failing, Absent, Unsure).
partition_states([state(_, Key, unsure, [Referral|_])|States], Failing, Absent, [Key - Referral|Unsure]) :-
    partition_states(States, Failing, Absent, Unsure).

duty_pairs([], []).
duty_pairs([state(_, _, absent, _)|States], Pairs) :-
    duty_pairs(States, Pairs).
duty_pairs([state(_, Key, Value, _)|States], [Key - Value|Pairs]) :-
    dif(Value, absent),
    duty_pairs(States, Pairs).

referral(Key, Referral, States, needs_legal_review(open_textured(Key, Referral), [inputs_relied_on([GateKey - true|DutyPairs])])) :-
    gate_key(GateKey),
    duty_pairs(States, DutyPairs).

simplified_policies_and_controls_duties_required(Profile, Result, Citations) :-
    dora_rts_simplified_policies_and_controls_input_problems(Profile, Problems),
    required_answer(Problems, Profile, Result, Citations).

required_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
required_answer([], Profile, Result, Citations) :-
    gate_key(GateKey),
    key_value(Profile, GateKey, GateValue),
    required_gate(GateValue, Result, Citations).

required_gate(false, not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
required_gate(absent, indeterminate([financial_entity_is_article_16_1_entity]), []).
required_gate(true, required(Duties), Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    duty_order(Duties),
    fixed_citations(Citations).

simplified_policies_and_controls_duties_complete(Profile, Result, Citations) :-
    dora_rts_simplified_policies_and_controls_input_problems(Profile, Problems),
    complete_answer(Problems, Profile, Result, Citations).

complete_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
complete_answer([], Profile, Result, Citations) :-
    gate_key(GateKey),
    key_value(Profile, GateKey, GateValue),
    complete_gate(GateValue, Profile, Result, Citations).

complete_gate(false, _, not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
complete_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
complete_gate(true, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    duty_states(Profile, States),
    partition_states(States, Failing, Absent, Unsure),
    complete_route(Failing, Absent, Unsure, States, Result, Citations).

complete_route([_|_], _, _, _, incomplete, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    fixed_citations(Citations).
complete_route([], [Key|_], _, _, indeterminate([Key]), []).
complete_route([], [], [Key - Referral|_], States, Result, []) :-
    referral(Key, Referral, States, Result).
complete_route([], [], [], _, complete, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    fixed_citations(Citations).

simplified_policies_and_controls_duties_outstanding(Profile, Result, Citations) :-
    dora_rts_simplified_policies_and_controls_input_problems(Profile, Problems),
    outstanding_answer(Problems, Profile, Result, Citations).

outstanding_answer([Problem|Problems], _, input_problems([Problem|Problems]), []).
outstanding_answer([], Profile, Result, Citations) :-
    gate_key(GateKey),
    key_value(Profile, GateKey, GateValue),
    outstanding_gate(GateValue, Profile, Result, Citations).

outstanding_gate(false, _, not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)]) :-
    implements(eu_reg_2022_2554_art_16_1).
outstanding_gate(absent, _, indeterminate([financial_entity_is_article_16_1_entity]), []).
outstanding_gate(true, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    duty_states(Profile, States),
    partition_states(States, Failing, Absent, Unsure),
    outstanding_route(Failing, Absent, Unsure, States, Result, Citations).

outstanding_route(_, [Key|_], _, _, indeterminate([Key]), []).
outstanding_route(_, [], [Key - Referral|_], States, Result, []) :-
    referral(Key, Referral, States, Result).
outstanding_route([], [], [], _, none_outstanding, Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    fixed_citations(Citations).
outstanding_route([Failure|Failures], [], [], _, outstanding(Duties), Citations) :-
    implements(eu_reg_2022_2554_art_16_1),
    pairs_keys_values([Failure|Failures], Duties, CitationLists),
    append(CitationLists, AllCitations),
    sort(AllCitations, Citations).

decide_dora_rts_simplified_policies_and_controls(Profile, dora_rts_simplified_policies_and_controls_verdict(Status, Citations)) :-
    simplified_policies_and_controls_duties_complete(Profile, Status, Citations).

dora_rts_simplified_policies_and_controls_status(Profile, Status) :-
    decide_dora_rts_simplified_policies_and_controls(Profile, dora_rts_simplified_policies_and_controls_verdict(Status, _Citations)).

dora_rts_simplified_policies_and_controls_checklist(Profile, Items) :-
    dora_rts_simplified_policies_and_controls_input_problems(Profile, Problems),
    checklist_answer(Problems, Profile, Items).

checklist_answer([Problem|Problems], _, [item(profile, unmet(input_problems([Problem|Problems])), cite(eu_reg_2022_2554_art_16_1))]).
checklist_answer([], Profile, Items) :-
    gate_key(GateKey),
    key_value(Profile, GateKey, GateValue),
    checklist_gate(GateValue, Profile, Items).

checklist_gate(false, _, [item(article_16_1_entity, unmet(not_article_16_1_entity), cite(eu_reg_2022_2554_art_16_1))]) :-
    implements(eu_reg_2022_2554_art_16_1).
checklist_gate(absent, _, [item(article_16_1_entity, unknown([financial_entity_is_article_16_1_entity]), cite(eu_reg_2022_2554_art_16_1))]).
checklist_gate(true, Profile, [item(article_16_1_entity, met, cite(eu_reg_2022_2554_art_16_1))|DutyItems]) :-
    implements(eu_reg_2022_2554_art_16_1),
    duty_states(Profile, States),
    maplist(state_item, States, DutyItems).

state_item(state(Duty, _, true, [Citation|_]), item(Duty, met, Citation)).
state_item(state(Duty, _, false, [Citation|_]), item(Duty, unmet(not_performed), Citation)).
state_item(state(Duty, Key, unsure, [Citation|_]), item(Duty, unknown([Key]), Citation)).
state_item(state(Duty, Key, absent, [Citation|_]), item(Duty, unknown([Key]), Citation)).

dora_rts_simplified_policies_and_controls_decision_resolvable(Profile) :-
    decide_dora_rts_simplified_policies_and_controls(Profile, _Verdict).

all_true_profile([attribute(financial_entity_is_article_16_1_entity, true)|DutyAttributes]) :-
    findall(attribute(Key, true), duty_row(_, Key, _), DutyAttributes).

replace_value([], _, _, []).
replace_value([attribute(Key, _)|Attributes], Key, Value, [attribute(Key, Value)|Replaced]) :-
    replace_value(Attributes, Key, Value, Replaced).
replace_value([attribute(OtherKey, OtherValue)|Attributes], Key, Value, [attribute(OtherKey, OtherValue)|Replaced]) :-
    dif(OtherKey, Key),
    replace_value(Attributes, Key, Value, Replaced).

drop_key([], _, []).
drop_key([attribute(Key, _)|Attributes], Key, Dropped) :-
    drop_key(Attributes, Key, Dropped).
drop_key([attribute(OtherKey, Value)|Attributes], Key, [attribute(OtherKey, Value)|Dropped]) :-
    dif(OtherKey, Key),
    drop_key(Attributes, Key, Dropped).

test(fifty_one_duties_in_the_table) :-
    duty_order(Duties),
    length(Duties, 51).
test(required_gives_every_duty_once) :-
    all_true_profile(Profile),
    findall(Result - Citations, simplified_policies_and_controls_duties_required(Profile, Result, Citations), Answers),
    duty_order(Duties),
    fixed_citations(Fixed),
    Answers == [required(Duties) - Fixed].
test(required_reads_the_gate_only) :-
    simplified_policies_and_controls_duties_required([attribute(financial_entity_is_article_16_1_entity, true)], required([internal_governance_and_control_framework|_]), _).
test(gate_false_is_not_article_16_1_entity) :-
    simplified_policies_and_controls_duties_complete([attribute(financial_entity_is_article_16_1_entity, false), attribute(user_accountability_ensured, false)], not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_is_named_before_a_false_duty) :-
    findall(Result, simplified_policies_and_controls_duties_complete([attribute(user_accountability_ensured, false)], Result, []), Results),
    Results == [indeterminate([financial_entity_is_article_16_1_entity])].
test(all_true_is_complete_once) :-
    all_true_profile(Profile),
    findall(Result, simplified_policies_and_controls_duties_complete(Profile, Result, _), Results),
    Results == [complete].
test(a_false_duty_decides_incomplete_before_absent_keys) :-
    simplified_policies_and_controls_duties_complete([attribute(financial_entity_is_article_16_1_entity, true), attribute(teleworking_and_private_device_measures_implemented, false)], incomplete, Citations),
    fixed_citations(Fixed),
    Citations == Fixed.
test(first_absent_duty_key_is_named) :-
    all_true_profile(Full),
    drop_key(Full, user_accountability_ensured, Partial),
    drop_key(Partial, secure_data_deletion_process_in_place, Profile),
    simplified_policies_and_controls_duties_complete(Profile, indeterminate([user_accountability_ensured]), []).
test(unsure_refers_with_every_pair) :-
    all_true_profile(Full),
    replace_value(Full, premises_and_data_centres_protected, unsure, Profile),
    simplified_policies_and_controls_duties_complete(Profile, needs_legal_review(open_textured(premises_and_data_centres_protected, cite(eu_reg_2024_1774_art_32_2)), [inputs_relied_on(Pairs)]), []),
    length(Pairs, 52),
    Pairs = [financial_entity_is_article_16_1_entity - true|_].
test(absent_key_is_named_before_unsure) :-
    all_true_profile(Full),
    replace_value(Full, user_accountability_ensured, unsure, Partial),
    drop_key(Partial, teleworking_and_private_device_measures_implemented, Profile),
    simplified_policies_and_controls_duties_complete(Profile, indeterminate([teleworking_and_private_device_measures_implemented]), []).
test(outstanding_lists_failing_duties_in_order) :-
    all_true_profile(Full),
    replace_value(Full, secure_data_deletion_process_in_place, false, Partial),
    replace_value(Partial, premises_and_data_centres_protected, false, Profile),
    findall(Result - Citations, simplified_policies_and_controls_duties_outstanding(Profile, Result, Citations), Answers),
    Answers = [outstanding([protection_of_premises_and_data_centres, secure_data_deletion]) - Citations],
    sort(Citations, Sorted),
    sort([cite(eu_reg_2024_1774_art_32_2), cite(eu_reg_2024_1774_art_32_3), cite(eu_reg_2024_1774_art_35)], Sorted).
test(outstanding_needs_every_key_before_listing) :-
    simplified_policies_and_controls_duties_outstanding([attribute(financial_entity_is_article_16_1_entity, true), attribute(simplified_internal_governance_and_control_framework_in_place, false)], indeterminate([management_body_bears_overall_responsibility_for_simplified_framework]), []).
test(none_outstanding_when_all_true) :-
    all_true_profile(Profile),
    simplified_policies_and_controls_duties_outstanding(Profile, none_outstanding, _).
test(unknown_key_is_an_input_problem) :-
    simplified_policies_and_controls_duties_required([attribute(financial_entity_is_microenterprise, true)], input_problems([unknown_key(financial_entity_is_microenterprise)]), []).
test(checklist_carries_a_citation_per_item) :-
    all_true_profile(Profile),
    dora_rts_simplified_policies_and_controls_checklist(Profile, Items),
    length(Items, 52),
    maplist(cited_item, Items).
test(verdict_projects_the_complete_query) :-
    all_true_profile(Profile),
    dora_rts_simplified_policies_and_controls_status(Profile, complete).

test(all_true_is_not_incomplete, fail) :-
    all_true_profile(Profile),
    simplified_policies_and_controls_duties_complete(Profile, incomplete, _).
test(unknown_key_is_not_required, fail) :-
    simplified_policies_and_controls_duties_required([attribute(financial_entity_is_microenterprise, true)], required(_), _).

cited_item(item(_, _, cite(_))).
