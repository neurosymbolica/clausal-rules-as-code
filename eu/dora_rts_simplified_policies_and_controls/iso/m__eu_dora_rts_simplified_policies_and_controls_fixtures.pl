% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_policies_and_controls_fixtures, [dora_rts_simplified_policies_and_controls_subject/1, dora_rts_simplified_policies_and_controls_profile_for/2, dora_rts_simplified_policies_and_controls_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_dora_rts_simplified_policies_and_controls, [decide_dora_rts_simplified_policies_and_controls/2]).

dora_rts_simplified_policies_and_controls_subject(all_duties_performed).
dora_rts_simplified_policies_and_controls_subject(one_duty_not_performed).
dora_rts_simplified_policies_and_controls_subject(article_16_1_entity_false).
dora_rts_simplified_policies_and_controls_subject(gate_not_stated).
dora_rts_simplified_policies_and_controls_subject(gate_not_stated_with_duty_not_performed).
dora_rts_simplified_policies_and_controls_subject(one_duty_not_stated).
dora_rts_simplified_policies_and_controls_subject(one_duty_unsure).
dora_rts_simplified_policies_and_controls_subject(unsure_with_later_duty_not_stated).
dora_rts_simplified_policies_and_controls_subject(duty_not_performed_and_duty_unsure).
dora_rts_simplified_policies_and_controls_subject(two_duties_not_performed).
dora_rts_simplified_policies_and_controls_subject(microenterprise_key_given).
dora_rts_simplified_policies_and_controls_subject(gate_given_twice).
dora_rts_simplified_policies_and_controls_subject(gate_unsure).
dora_rts_simplified_policies_and_controls_subject(not_an_attribute_list).

dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile) :-
    performed_profile(Profile).
dora_rts_simplified_policies_and_controls_profile_for(one_duty_not_performed, Profile) :-
    performed_profile(Base),
    with_value(Base, teleworking_and_private_device_measures_implemented, false, Profile).
dora_rts_simplified_policies_and_controls_profile_for(article_16_1_entity_false, Profile) :-
    performed_profile(Base),
    with_value(Base, financial_entity_is_article_16_1_entity, false, Profile).
dora_rts_simplified_policies_and_controls_profile_for(gate_not_stated, Profile) :-
    performed_profile(Base),
    without_key(Base, financial_entity_is_article_16_1_entity, Profile).
dora_rts_simplified_policies_and_controls_profile_for(gate_not_stated_with_duty_not_performed, Profile) :-
    performed_profile(Base),
    without_key(Base, financial_entity_is_article_16_1_entity, Partial),
    with_value(Partial, user_accountability_ensured, false, Profile).
dora_rts_simplified_policies_and_controls_profile_for(one_duty_not_stated, Profile) :-
    performed_profile(Base),
    without_key(Base, user_accountability_ensured, Profile).
dora_rts_simplified_policies_and_controls_profile_for(one_duty_unsure, Profile) :-
    performed_profile(Base),
    with_value(Base, premises_and_data_centres_protected, unsure, Profile).
dora_rts_simplified_policies_and_controls_profile_for(unsure_with_later_duty_not_stated, Profile) :-
    performed_profile(Base),
    with_value(Base, user_accountability_ensured, unsure, Partial),
    without_key(Partial, teleworking_and_private_device_measures_implemented, Profile).
dora_rts_simplified_policies_and_controls_profile_for(duty_not_performed_and_duty_unsure, Profile) :-
    performed_profile(Base),
    with_value(Base, user_accountability_ensured, unsure, Partial),
    with_value(Partial, secure_data_deletion_process_in_place, false, Profile).
dora_rts_simplified_policies_and_controls_profile_for(two_duties_not_performed, Profile) :-
    performed_profile(Base),
    with_value(Base, premises_and_data_centres_protected, false, Partial),
    with_value(Partial, secure_data_deletion_process_in_place, false, Profile).
dora_rts_simplified_policies_and_controls_profile_for(microenterprise_key_given, Profile) :-
    performed_profile(Base),
    append(Base, [attribute(financial_entity_is_microenterprise, true)], Profile).
dora_rts_simplified_policies_and_controls_profile_for(gate_given_twice, Profile) :-
    performed_profile(Base),
    append(Base, [attribute(financial_entity_is_article_16_1_entity, true)], Profile).
dora_rts_simplified_policies_and_controls_profile_for(gate_unsure, Profile) :-
    performed_profile(Base),
    with_value(Base, financial_entity_is_article_16_1_entity, unsure, Profile).
dora_rts_simplified_policies_and_controls_profile_for(not_an_attribute_list, entity_without_profile).

performed_profile([attribute(financial_entity_is_article_16_1_entity, true), attribute(simplified_internal_governance_and_control_framework_in_place, true), attribute(management_body_bears_overall_responsibility_for_simplified_framework, true), attribute(management_body_set_ict_roles_and_responsibilities, true), attribute(management_body_set_information_security_objectives_and_ict_requirements, true), attribute(management_body_approves_and_reviews_classification_risks_and_impact_analysis, true), attribute(management_body_approves_and_reviews_continuity_plans_and_recovery_measures, true), attribute(management_body_allocates_and_reviews_resilience_budget_yearly, true), attribute(management_body_specifies_and_implements_title_iii_policies_and_measures, true), attribute(management_body_identifies_and_implements_asset_protection_procedures, true), attribute(management_body_keeps_staff_ict_risk_knowledge_up_to_date, true), attribute(management_body_established_reporting_arrangements, true), attribute(control_and_internal_audit_functions_segregated_and_independent, true), attribute(simplified_framework_subject_to_internal_audit, true), attribute(critical_ict_audit_findings_verified_and_remediated, true), attribute(information_security_policy_developed_documented_and_implemented, true), attribute(ict_security_measures_established_and_implemented, true), attribute(critical_functions_and_supporting_assets_identified_classified_and_documented, true), attribute(critical_functions_supported_by_third_party_providers_identified, true), attribute(framework_determines_ict_risk_tolerance_levels, true), attribute(framework_identifies_and_assesses_ict_risks, true), attribute(framework_specifies_mitigation_strategies, true), attribute(framework_monitors_mitigation_effectiveness, true), attribute(framework_assesses_risks_from_changes_tests_and_incidents, true), attribute(ict_risk_assessment_carried_out_and_documented_periodically, true), attribute(threats_and_vulnerabilities_monitored_and_risk_scenarios_reviewed, true), attribute(incident_response_alert_thresholds_and_criteria_set, true), attribute(physical_security_measures_identified_and_implemented, true), attribute(premises_and_data_centres_protected, true), attribute(access_control_procedures_developed_enforced_and_reviewed, true), attribute(access_rights_managed_on_need_to_know_and_least_privilege, true), attribute(user_accountability_ensured, true), attribute(account_management_procedures_in_place, true), attribute(authentication_methods_commensurate_and_strong_where_required, true), attribute(access_rights_reviewed_and_withdrawn_when_not_required, true), attribute(ict_asset_lifecycle_monitored_and_managed, true), attribute(third_party_support_of_ict_assets_monitored, true), attribute(ict_capacity_requirements_and_availability_measures_identified, true), attribute(vulnerability_scanning_performed_and_patches_deployed, true), attribute(legacy_and_unsupported_ict_asset_risks_managed, true), attribute(access_operations_and_change_events_logged, true), attribute(anomalous_activities_monitored_and_analysed, true), attribute(cyber_threat_information_monitored, true), attribute(leakages_malicious_code_and_vulnerabilities_identified, true), attribute(network_and_data_security_safeguards_developed_and_implemented, true), attribute(data_in_use_in_transit_and_at_rest_protected, true), attribute(software_storage_media_and_endpoint_security_measures_implemented, true), attribute(unauthorised_connections_prevented_and_network_traffic_secured, true), attribute(data_secured_during_network_transmissions, true), attribute(secure_data_deletion_process_in_place, true), attribute(secure_storage_device_disposal_process_in_place, true), attribute(teleworking_and_private_device_measures_implemented, true)]).

with_value([], _, _, []).
with_value([attribute(ElementKey, _)|Elements], Key, Value, [attribute(ElementKey, Value)|Changed]) :-
    ElementKey == Key,
    with_value(Elements, Key, Value, Changed).
with_value([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|Changed]) :-
    ElementKey \== Key,
    with_value(Elements, Key, Value, Changed).

without_key([], _, []).
without_key([attribute(ElementKey, _)|Elements], Key, Kept) :-
    ElementKey == Key,
    without_key(Elements, Key, Kept).
without_key([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Kept]) :-
    ElementKey \== Key,
    without_key(Elements, Key, Kept).

dora_rts_simplified_policies_and_controls_assess(Subject, Result) :-
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    decide_dora_rts_simplified_policies_and_controls(Profile, Result).
