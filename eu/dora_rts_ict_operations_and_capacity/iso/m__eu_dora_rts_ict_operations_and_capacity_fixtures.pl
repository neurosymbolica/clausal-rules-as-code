% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_ict_operations_and_capacity_fixtures, [dora_rts_ict_operations_and_capacity_subject/1, dora_rts_ict_operations_and_capacity_profile_for/2, dora_rts_ict_operations_and_capacity_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_keys/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_dora_rts_ict_operations_and_capacity, [decide_dora_rts_ict_operations_and_capacity/2]).

dora_rts_ict_operations_and_capacity_subject(article_16_1_entity).
dora_rts_ict_operations_and_capacity_subject(gate_absent).
dora_rts_ict_operations_and_capacity_subject(all_performed_no_production_testing).
dora_rts_ict_operations_and_capacity_subject(all_performed_with_production_testing).
dora_rts_ict_operations_and_capacity_subject(backup_not_performed).
dora_rts_ict_operations_and_capacity_subject(production_security_not_performed_with_production).
dora_rts_ict_operations_and_capacity_subject(production_security_not_performed_without_production).
dora_rts_ict_operations_and_capacity_subject(production_security_not_performed_trigger_absent).
dora_rts_ict_operations_and_capacity_subject(production_security_performed_trigger_absent).
dora_rts_ict_operations_and_capacity_subject(always_duty_absent_trigger_absent).
dora_rts_ict_operations_and_capacity_subject(legacy_systems_unsure).
dora_rts_ict_operations_and_capacity_subject(legacy_systems_unsure_resource_optimisation_absent).
dora_rts_ict_operations_and_capacity_subject(gate_judged_unsure).
dora_rts_ict_operations_and_capacity_subject(duplicate_and_unknown_keys).

dora_rts_ict_operations_and_capacity_profile_for(article_16_1_entity, Profile) :-
    build_profile(true, false, [], Profile).
dora_rts_ict_operations_and_capacity_profile_for(gate_absent, Profile) :-
    build_profile(absent, false, [], Profile).
dora_rts_ict_operations_and_capacity_profile_for(all_performed_no_production_testing, Profile) :-
    build_profile(false, false, [], Profile).
dora_rts_ict_operations_and_capacity_profile_for(all_performed_with_production_testing, Profile) :-
    build_profile(false, true, [], Profile).
dora_rts_ict_operations_and_capacity_profile_for(backup_not_performed, Profile) :-
    build_profile(false, false, [ict_operations_policies_cover_backup_and_restore_requirements - false], Profile).
dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_with_production, Profile) :-
    build_profile(false, true, [security_of_ict_systems_and_production_data_ensured_during_production_testing - false], Profile).
dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_without_production, Profile) :-
    build_profile(false, false, [security_of_ict_systems_and_production_data_ensured_during_production_testing - false], Profile).
dora_rts_ict_operations_and_capacity_profile_for(production_security_not_performed_trigger_absent, Profile) :-
    build_profile(false, absent, [security_of_ict_systems_and_production_data_ensured_during_production_testing - false], Profile).
dora_rts_ict_operations_and_capacity_profile_for(production_security_performed_trigger_absent, Profile) :-
    build_profile(false, absent, [], Profile).
dora_rts_ict_operations_and_capacity_profile_for(always_duty_absent_trigger_absent, Profile) :-
    build_profile(false, absent, [security_of_ict_systems_and_production_data_ensured_during_production_testing - absent, capacity_procedures_apply_resource_optimisation - absent], Profile).
dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure, Profile) :-
    build_profile(false, false, [ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems - unsure], Profile).
dora_rts_ict_operations_and_capacity_profile_for(legacy_systems_unsure_resource_optimisation_absent, Profile) :-
    build_profile(false, false, [ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems - unsure, capacity_procedures_apply_resource_optimisation - absent], Profile).
dora_rts_ict_operations_and_capacity_profile_for(gate_judged_unsure, Profile) :-
    build_profile(unsure, false, [], Profile).
dora_rts_ict_operations_and_capacity_profile_for(duplicate_and_unknown_keys, Profile) :-
    build_profile(false, false, [], WellFormed),
    append(WellFormed, [attribute(capacity_procedures_apply_resource_optimisation, false), attribute(undeclared_key, 1)], Profile).

duty_keys([ict_operations_policies_and_procedures_developed_documented_and_implemented, ict_operations_policies_specify_operation_monitoring_control_and_restoration_of_ict_assets, ict_operations_policies_cover_secure_installation_to_deinstallation_of_ict_systems, ict_operations_policies_cover_management_of_information_assets_used_by_ict_assets, ict_operations_policies_cover_identification_and_control_of_legacy_ict_systems, ict_operations_policies_cover_backup_and_restore_requirements, ict_operations_policies_cover_scheduling_requirements_considering_interdependencies, ict_operations_policies_cover_audit_trail_and_system_log_protocols, ict_operations_policies_cover_internal_audit_and_testing_minimising_disruption, ict_operations_policies_cover_separation_of_production_from_non_production_environments, ict_operations_policies_cover_development_and_testing_in_separated_environments, ict_operations_policies_cover_development_and_testing_in_production_environments, ict_operations_policies_cover_error_handling_procedures_and_protocols, ict_operations_policies_cover_support_and_escalation_contacts, ict_operations_policies_cover_restart_rollback_and_recovery_procedures, environment_separation_considers_all_components_of_the_environment, production_testing_instances_identified_reasoned_time_limited_and_approved, security_of_ict_systems_and_production_data_ensured_during_production_testing, capacity_and_performance_management_procedures_developed_documented_and_implemented, capacity_procedures_identify_capacity_requirements_of_ict_systems, capacity_procedures_apply_resource_optimisation, capacity_monitoring_maintains_and_improves_availability_of_data_and_ict_systems, capacity_monitoring_maintains_and_improves_efficiency_of_ict_systems, capacity_monitoring_maintains_and_improves_prevention_of_ict_capacity_shortages, capacity_procedures_ensure_measures_for_long_procurement_or_resource_intensive_systems]).

build_profile(GateValue, TriggerValue, Overrides, Profile) :-
    optional_attribute(financial_entity_is_article_16_1_entity, GateValue, GateAttributes),
    optional_attribute(development_or_testing_performed_in_production_environment, TriggerValue, TriggerAttributes),
    duty_keys(DutyKeys),
    duty_attributes(DutyKeys, Overrides, DutyAttributes),
    append([GateAttributes, TriggerAttributes, DutyAttributes], Profile).

optional_attribute(_, absent, []).
optional_attribute(ProfileKey, KeyValue, [attribute(ProfileKey, KeyValue)]) :-
    dif(KeyValue, absent).

duty_attributes([], _, []).
duty_attributes([DutyKey|DutyKeys], Overrides, Attributes) :-
    override_value(Overrides, DutyKey, KeyValue),
    optional_attribute(DutyKey, KeyValue, OwnAttributes),
    duty_attributes(DutyKeys, Overrides, LaterAttributes),
    append(OwnAttributes, LaterAttributes, Attributes).

override_value(Overrides, DutyKey, KeyValue) :-
    pairs_keys(Overrides, OverrideKeys),
    memberd_t(DutyKey, OverrideKeys, Found),
    override_found(Found, Overrides, DutyKey, KeyValue).

override_found(true, Overrides, DutyKey, KeyValue) :-
    member(DutyKey - KeyValue, Overrides).
override_found(false, _, _, true).

dora_rts_ict_operations_and_capacity_assess(Subject, Result) :-
    dora_rts_ict_operations_and_capacity_profile_for(Subject, Profile),
    decide_dora_rts_ict_operations_and_capacity(Profile, Result).

test(every_subject_has_one_profile) :-
    findall(Subject, dora_rts_ict_operations_and_capacity_subject(Subject), Subjects),
    findall(Subject - Profile, dora_rts_ict_operations_and_capacity_profile_for(Subject, Profile), Profiles),
    same_length(Subjects, Profiles).
test(the_all_performed_profile_has_twenty_seven_keys) :-
    dora_rts_ict_operations_and_capacity_profile_for(all_performed_with_production_testing, Profile),
    length(Profile, 27).
test(an_absent_override_drops_the_key) :-
    dora_rts_ict_operations_and_capacity_profile_for(always_duty_absent_trigger_absent, Profile),
    length(Profile, 24).
