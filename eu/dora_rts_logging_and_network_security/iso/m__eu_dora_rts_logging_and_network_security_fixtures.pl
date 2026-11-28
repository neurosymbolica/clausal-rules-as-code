% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_logging_and_network_security_fixtures, [dora_rts_logging_and_network_security_subject/1, dora_rts_logging_and_network_security_profile_for/2, dora_rts_logging_and_network_security_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_logging_and_network_security_dora_rts_logging_and_network_security, [decide_dora_rts_logging_and_network_security/2]).

dora_rts_logging_and_network_security_subject(Subject) :-
    subject_overrides(Subject, _).

subject_overrides(all_performed_large, []).
subject_overrides(one_duty_unperformed_large, [network_connections_encrypted - false]).
subject_overrides(all_performed_microenterprise, [financial_entity_is_microenterprise - true, network_architecture_and_security_design_reviewed_once_a_year - false]).
subject_overrides(microenterprise_periodic_review_unperformed, [financial_entity_is_microenterprise - true, network_architecture_and_security_design_reviewed_once_a_year - false, network_architecture_and_security_design_reviewed_periodically - false]).
subject_overrides(article_16_1_entity_with_duties_unperformed, [financial_entity_is_article_16_1_entity - true, logging_procedures_protocols_and_tools_developed_documented_and_implemented - false]).
subject_overrides(non_article_16_1_entity_with_duties_unperformed, [logging_procedures_protocols_and_tools_developed_documented_and_implemented - false]).
subject_overrides(gate_absent, [financial_entity_is_article_16_1_entity - absent]).
subject_overrides(both_reviews_unperformed_size_unknown, [financial_entity_is_microenterprise - absent, network_architecture_and_security_design_reviewed_once_a_year - false, network_architecture_and_security_design_reviewed_periodically - false]).
subject_overrides(one_review_unperformed_size_unknown, [financial_entity_is_microenterprise - absent, network_architecture_and_security_design_reviewed_once_a_year - false]).
subject_overrides(always_duty_absent_size_unknown, [financial_entity_is_microenterprise - absent, network_architecture_and_security_design_reviewed_periodically - absent, logging_procedures_protocols_and_tools_developed_documented_and_implemented - absent]).
subject_overrides(always_duty_absent_size_decides, [financial_entity_is_microenterprise - absent, network_architecture_and_security_design_reviewed_once_a_year - false, network_architecture_and_security_design_reviewed_periodically - absent, logging_procedures_protocols_and_tools_developed_documented_and_implemented - absent]).
subject_overrides(unsure_encryption, [network_connections_encrypted - unsure]).
subject_overrides(unsure_encryption_with_logging_unperformed, [network_connections_encrypted - unsure, logging_procedures_protocols_and_tools_developed_documented_and_implemented - false]).
subject_overrides(critical_systems_verification_unperformed, [firewall_rules_and_connection_filters_for_critical_or_important_systems_verified_at_least_every_6_months - false]).
subject_overrides(no_critical_systems_verification_unperformed, [financial_entity_has_ict_systems_supporting_critical_or_important_functions - false, firewall_rules_and_connection_filters_for_critical_or_important_systems_verified_at_least_every_6_months - false]).
subject_overrides(malformed_encryption_value, [network_connections_encrypted - maybe]).

dora_rts_logging_and_network_security_profile_for(Subject, Profile) :-
    subject_overrides(Subject, Overrides),
    baseline_profile(Baseline),
    apply_overrides(Overrides, Baseline, Profile).

baseline_profile([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(financial_entity_has_ict_systems_supporting_critical_or_important_functions, true), attribute(logging_procedures_protocols_and_tools_developed_documented_and_implemented, true), attribute(logging_procedures_identify_logged_events_retention_and_log_data_security, true), attribute(logging_detail_aligned_with_purpose_and_usage, true), attribute(logging_covers_access_control_and_identity_management_events, true), attribute(logging_covers_capacity_management_events, true), attribute(logging_covers_change_management_events, true), attribute(logging_covers_ict_operations_events, true), attribute(logging_covers_network_traffic_events, true), attribute(logging_systems_and_log_information_protected, true), attribute(logging_system_failure_detection_measures_in_place, true), attribute(ict_system_clocks_synchronised_to_reliable_reference_time_source, true), attribute(log_retention_period_established_taking_into_account_required_considerations, true), attribute(network_security_management_policies_procedures_protocols_and_tools_developed_documented_and_implemented, true), attribute(network_segregation_and_segmentation_considering_criticality_classification_and_risk_profile, true), attribute(network_connections_and_data_flows_documented, true), attribute(separate_dedicated_administration_network_used, true), attribute(network_access_controls_identified_and_implemented, true), attribute(network_connections_encrypted, true), attribute(networks_designed_in_line_with_ict_security_requirements, true), attribute(traffic_to_internet_and_external_connections_secured, true), attribute(firewall_rules_roles_responsibilities_and_steps_identified, true), attribute(network_architecture_and_security_design_reviewed_once_a_year, true), attribute(network_architecture_and_security_design_reviewed_periodically, true), attribute(subnetworks_and_network_components_isolation_measures_in_place, true), attribute(secure_network_configuration_baseline_and_hardening_implemented, true), attribute(inactive_system_and_remote_sessions_limited_locked_and_terminated, true), attribute(network_services_security_measures_and_service_levels_specified, true), attribute(network_services_provider_type_identified, true), attribute(firewall_rules_and_connection_filters_reviewed_on_a_regular_basis, true), attribute(firewall_rules_and_connection_filters_for_critical_or_important_systems_verified_at_least_every_6_months, true), attribute(information_in_transit_policies_procedures_protocols_and_tools_developed_documented_and_implemented, true), attribute(data_protected_during_network_transmission_with_compliance_assessment, true), attribute(data_leakage_prevented_and_detected_and_external_transfer_secured, true), attribute(confidentiality_and_non_disclosure_requirements_implemented_documented_and_reviewed, true), attribute(information_in_transit_policies_designed_on_classification_and_risk_assessment, true)]).

apply_overrides([], Profile, Profile).
apply_overrides([Key - Value|Overrides], ProfileIn, ProfileOut) :-
    set_attribute(ProfileIn, Key, Value, ProfileNext),
    apply_overrides(Overrides, ProfileNext, ProfileOut).

set_attribute([], _, absent, []).
set_attribute([], Key, Value, [attribute(Key, Value)]) :-
    dif(Value, absent).
set_attribute([attribute(ElementKey, _)|Elements], Key, Value, Profile) :-
    ElementKey == Key,
    replace_attribute(Value, Key, Elements, Profile).
set_attribute([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|Profile]) :-
    ElementKey \== Key,
    set_attribute(Elements, Key, Value, Profile).

replace_attribute(absent, _, Elements, Elements).
replace_attribute(Value, Key, Elements, [attribute(Key, Value)|Elements]) :-
    dif(Value, absent).

dora_rts_logging_and_network_security_assess(Subject, Result) :-
    dora_rts_logging_and_network_security_profile_for(Subject, Profile),
    decide_dora_rts_logging_and_network_security(Profile, Result).
