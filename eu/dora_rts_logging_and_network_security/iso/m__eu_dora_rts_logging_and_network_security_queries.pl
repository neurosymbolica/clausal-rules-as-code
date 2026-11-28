% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_logging_and_network_security_queries, [dora_rts_logging_and_network_security_profile_keys/1, dora_rts_logging_and_network_security_what_if/4, dora_rts_logging_and_network_security_compliance_check/3, dora_rts_logging_and_network_security_eligibility/3, dora_rts_logging_and_network_security_justification/4, required/1, outstanding/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, wrong_type/1, duplicate_key/1, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0, unsure/0, financial_entity_is_article_16_1_entity/0, financial_entity_is_microenterprise/0, financial_entity_has_ict_systems_supporting_critical_or_important_functions/0, logging_procedures_protocols_and_tools_developed_documented_and_implemented/0, logging_procedures_identify_logged_events_retention_and_log_data_security/0, logging_detail_aligned_with_purpose_and_usage/0, logging_covers_access_control_and_identity_management_events/0, logging_covers_capacity_management_events/0, logging_covers_change_management_events/0, logging_covers_ict_operations_events/0, logging_covers_network_traffic_events/0, logging_systems_and_log_information_protected/0, logging_system_failure_detection_measures_in_place/0, ict_system_clocks_synchronised_to_reliable_reference_time_source/0, log_retention_period_established_taking_into_account_required_considerations/0, network_security_management_policies_procedures_protocols_and_tools_developed_documented_and_implemented/0, network_segregation_and_segmentation_considering_criticality_classification_and_risk_profile/0, network_connections_and_data_flows_documented/0, separate_dedicated_administration_network_used/0, network_access_controls_identified_and_implemented/0, network_connections_encrypted/0, networks_designed_in_line_with_ict_security_requirements/0, traffic_to_internet_and_external_connections_secured/0, firewall_rules_roles_responsibilities_and_steps_identified/0, network_architecture_and_security_design_reviewed_once_a_year/0, network_architecture_and_security_design_reviewed_periodically/0, subnetworks_and_network_components_isolation_measures_in_place/0, secure_network_configuration_baseline_and_hardening_implemented/0, inactive_system_and_remote_sessions_limited_locked_and_terminated/0, network_services_security_measures_and_service_levels_specified/0, network_services_provider_type_identified/0, firewall_rules_and_connection_filters_reviewed_on_a_regular_basis/0, firewall_rules_and_connection_filters_for_critical_or_important_systems_verified_at_least_every_6_months/0, information_in_transit_policies_procedures_protocols_and_tools_developed_documented_and_implemented/0, data_protected_during_network_transmission_with_compliance_assessment/0, data_leakage_prevented_and_detected_and_external_transfer_secured/0, confidentiality_and_non_disclosure_requirements_implemented_documented_and_reviewed/0, information_in_transit_policies_designed_on_classification_and_risk_assessment/0, logging_procedures_protocols_and_tools/0, logged_events_retention_and_log_data_security/0, log_detail_aligned_with_purpose/0, logging_of_access_control_and_identity_management_events/0, logging_of_capacity_management_events/0, logging_of_change_management_events/0, logging_of_ict_operations_events/0, logging_of_network_traffic_events/0, protection_of_logging_systems_and_log_information/0, detection_of_logging_system_failure/0, clock_synchronisation/0, log_retention_period/0, network_security_management_policies_procedures_protocols_and_tools/0, network_segregation_and_segmentation/0, documentation_of_network_connections_and_data_flows/0, separate_administration_network/0, network_access_controls/0, encryption_of_network_connections/0, network_design/0, securing_of_external_network_traffic/0, firewall_rule_roles_responsibilities_and_steps/0, yearly_network_architecture_review/0, periodic_network_architecture_review/0, network_isolation_measures/0, secure_configuration_baseline_and_hardening/0, inactive_session_limitation/0, network_services_security_measures_and_service_levels/0, network_services_provider_identification/0, regular_firewall_rule_review/0, six_monthly_firewall_rule_verification/0, information_in_transit_policies_procedures_protocols_and_tools/0, data_security_during_network_transmission/0, data_leakage_prevention_and_secure_external_transfer/0, confidentiality_and_non_disclosure_requirements/0, information_in_transit_design_basis/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_dora_rts_logging_and_network_security_kernel, [dora_rts_logging_and_network_security_input_problems/2]).
:- use_module(m__eu_dora_rts_logging_and_network_security_dora_rts_logging_and_network_security, [dora_rts_logging_and_network_security_status/2, dora_rts_logging_and_network_security_checklist/2, rts_logging_and_network_security_duties_required/3, rts_logging_and_network_security_duties_complete/3]).

dora_rts_logging_and_network_security_profile_keys([financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, financial_entity_has_ict_systems_supporting_critical_or_important_functions, logging_procedures_protocols_and_tools_developed_documented_and_implemented, logging_procedures_identify_logged_events_retention_and_log_data_security, logging_detail_aligned_with_purpose_and_usage, logging_covers_access_control_and_identity_management_events, logging_covers_capacity_management_events, logging_covers_change_management_events, logging_covers_ict_operations_events, logging_covers_network_traffic_events, logging_systems_and_log_information_protected, logging_system_failure_detection_measures_in_place, ict_system_clocks_synchronised_to_reliable_reference_time_source, log_retention_period_established_taking_into_account_required_considerations, network_security_management_policies_procedures_protocols_and_tools_developed_documented_and_implemented, network_segregation_and_segmentation_considering_criticality_classification_and_risk_profile, network_connections_and_data_flows_documented, separate_dedicated_administration_network_used, network_access_controls_identified_and_implemented, network_connections_encrypted, networks_designed_in_line_with_ict_security_requirements, traffic_to_internet_and_external_connections_secured, firewall_rules_roles_responsibilities_and_steps_identified, network_architecture_and_security_design_reviewed_once_a_year, network_architecture_and_security_design_reviewed_periodically, subnetworks_and_network_components_isolation_measures_in_place, secure_network_configuration_baseline_and_hardening_implemented, inactive_system_and_remote_sessions_limited_locked_and_terminated, network_services_security_measures_and_service_levels_specified, network_services_provider_type_identified, firewall_rules_and_connection_filters_reviewed_on_a_regular_basis, firewall_rules_and_connection_filters_for_critical_or_important_systems_verified_at_least_every_6_months, information_in_transit_policies_procedures_protocols_and_tools_developed_documented_and_implemented, data_protected_during_network_transmission_with_compliance_assessment, data_leakage_prevented_and_detected_and_external_transfer_secured, confidentiality_and_non_disclosure_requirements_implemented_documented_and_reviewed, information_in_transit_policies_designed_on_classification_and_risk_assessment]).

dora_rts_logging_and_network_security_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_rts_logging_and_network_security_status(Hypothesis, NewStatus).

override_attribute([], _, absent, []).
override_attribute([], Key, Value, [attribute(Key, Value)]) :-
    dif(Value, absent).
override_attribute([attribute(ElementKey, _)|Elements], Key, Value, NewProfile) :-
    ElementKey == Key,
    drop_attribute(Elements, Key, Remaining),
    place_attribute(Value, Key, Remaining, NewProfile).
override_attribute([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|NewElements]) :-
    ElementKey \== Key,
    override_attribute(Elements, Key, Value, NewElements).

place_attribute(absent, _, Remaining, Remaining).
place_attribute(Value, Key, Remaining, [attribute(Key, Value)|Remaining]) :-
    dif(Value, absent).

drop_attribute([], _, []).
drop_attribute([attribute(ElementKey, _)|Elements], Key, Remaining) :-
    ElementKey == Key,
    drop_attribute(Elements, Key, Remaining).
drop_attribute([attribute(ElementKey, ElementValue)|Elements], Key, [attribute(ElementKey, ElementValue)|Remaining]) :-
    ElementKey \== Key,
    drop_attribute(Elements, Key, Remaining).

dora_rts_logging_and_network_security_compliance_check(Profile, omit(Duty), Verdict) :-
    rts_logging_and_network_security_duties_required(Profile, Result, _Citations),
    omission_verdict(Result, Duty, Verdict).

omission_verdict(input_problems(Problems), _, input_problems(Problems)).
omission_verdict(indeterminate(MissingKeys), _, indeterminate(MissingKeys)).
omission_verdict(simplified_framework_entity, _, permitted).
omission_verdict(required(Duties), Duty, Verdict) :-
    memberd_t(Duty, Duties, Obligatory),
    obligation_verdict(Obligatory, Verdict).

obligation_verdict(true, forbidden).
obligation_verdict(false, permitted).

dora_rts_logging_and_network_security_eligibility(Profile, Verdict, Checklist) :-
    rts_logging_and_network_security_duties_complete(Profile, Result, _Citations),
    eligibility_verdict(Result, Verdict),
    eligibility_checklist(Result, Profile, Checklist).

eligibility_verdict(complete, eligible).
eligibility_verdict(incomplete, ineligible).
eligibility_verdict(simplified_framework_entity, inapplicable).
eligibility_verdict(indeterminate(_), indeterminate).
eligibility_verdict(needs_legal_review(_, _), indeterminate).
eligibility_verdict(input_problems(_), indeterminate).

eligibility_checklist(input_problems(_), _, []).
eligibility_checklist(complete, Profile, Checklist) :-
    dora_rts_logging_and_network_security_checklist(Profile, Checklist).
eligibility_checklist(incomplete, Profile, Checklist) :-
    dora_rts_logging_and_network_security_checklist(Profile, Checklist).
eligibility_checklist(simplified_framework_entity, Profile, Checklist) :-
    dora_rts_logging_and_network_security_checklist(Profile, Checklist).
eligibility_checklist(indeterminate(_), Profile, Checklist) :-
    dora_rts_logging_and_network_security_checklist(Profile, Checklist).
eligibility_checklist(needs_legal_review(_, _), Profile, Checklist) :-
    dora_rts_logging_and_network_security_checklist(Profile, Checklist).

dora_rts_logging_and_network_security_justification(Profile, Duty, Status, Citation) :-
    dora_rts_logging_and_network_security_checklist(Profile, Items),
    member(item(Duty, Status, Citation), Items).

required([Duty|Duties]) :-
    clausal_is_list([Duty|Duties]).

outstanding([Duty|Duties]) :-
    clausal_is_list([Duty|Duties]).

indeterminate([Key]) :-
    atom(Key).

needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)|_]) :-
    atom(Key),
    atom(Citation),
    clausal_is_list(Pairs).

open_textured(Key, cite(Citation)) :-
    atom(Key),
    atom(Citation).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(Clause, Citations) :-
    nonvar(Clause),
    clausal_is_list(Citations).

input_problems([Problem|Problems]) :-
    clausal_is_list([Problem|Problems]).

wrong_type(Key) :-
    atom(Key).

duplicate_key(Key) :-
    atom(Key).

complete.

incomplete.

none_outstanding.

simplified_framework_entity.

unsure.

financial_entity_is_article_16_1_entity.

financial_entity_is_microenterprise.

financial_entity_has_ict_systems_supporting_critical_or_important_functions.

logging_procedures_protocols_and_tools_developed_documented_and_implemented.

logging_procedures_identify_logged_events_retention_and_log_data_security.

logging_detail_aligned_with_purpose_and_usage.

logging_covers_access_control_and_identity_management_events.

logging_covers_capacity_management_events.

logging_covers_change_management_events.

logging_covers_ict_operations_events.

logging_covers_network_traffic_events.

logging_systems_and_log_information_protected.

logging_system_failure_detection_measures_in_place.

ict_system_clocks_synchronised_to_reliable_reference_time_source.

log_retention_period_established_taking_into_account_required_considerations.

network_security_management_policies_procedures_protocols_and_tools_developed_documented_and_implemented.

network_segregation_and_segmentation_considering_criticality_classification_and_risk_profile.

network_connections_and_data_flows_documented.

separate_dedicated_administration_network_used.

network_access_controls_identified_and_implemented.

network_connections_encrypted.

networks_designed_in_line_with_ict_security_requirements.

traffic_to_internet_and_external_connections_secured.

firewall_rules_roles_responsibilities_and_steps_identified.

network_architecture_and_security_design_reviewed_once_a_year.

network_architecture_and_security_design_reviewed_periodically.

subnetworks_and_network_components_isolation_measures_in_place.

secure_network_configuration_baseline_and_hardening_implemented.

inactive_system_and_remote_sessions_limited_locked_and_terminated.

network_services_security_measures_and_service_levels_specified.

network_services_provider_type_identified.

firewall_rules_and_connection_filters_reviewed_on_a_regular_basis.

firewall_rules_and_connection_filters_for_critical_or_important_systems_verified_at_least_every_6_months.

information_in_transit_policies_procedures_protocols_and_tools_developed_documented_and_implemented.

data_protected_during_network_transmission_with_compliance_assessment.

data_leakage_prevented_and_detected_and_external_transfer_secured.

confidentiality_and_non_disclosure_requirements_implemented_documented_and_reviewed.

information_in_transit_policies_designed_on_classification_and_risk_assessment.

logging_procedures_protocols_and_tools.

logged_events_retention_and_log_data_security.

log_detail_aligned_with_purpose.

logging_of_access_control_and_identity_management_events.

logging_of_capacity_management_events.

logging_of_change_management_events.

logging_of_ict_operations_events.

logging_of_network_traffic_events.

protection_of_logging_systems_and_log_information.

detection_of_logging_system_failure.

clock_synchronisation.

log_retention_period.

network_security_management_policies_procedures_protocols_and_tools.

network_segregation_and_segmentation.

documentation_of_network_connections_and_data_flows.

separate_administration_network.

network_access_controls.

encryption_of_network_connections.

network_design.

securing_of_external_network_traffic.

firewall_rule_roles_responsibilities_and_steps.

yearly_network_architecture_review.

periodic_network_architecture_review.

network_isolation_measures.

secure_configuration_baseline_and_hardening.

inactive_session_limitation.

network_services_security_measures_and_service_levels.

network_services_provider_identification.

regular_firewall_rule_review.

six_monthly_firewall_rule_verification.

information_in_transit_policies_procedures_protocols_and_tools.

data_security_during_network_transmission.

data_leakage_prevention_and_secure_external_transfer.

confidentiality_and_non_disclosure_requirements.

information_in_transit_design_basis.
