% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_subject/1, dora_ict_subcontracting_rts_profile_for/2, dora_ict_subcontracting_rts_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [tfilter/3]).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [decide_dora_ict_subcontracting_rts/2]).

dora_ict_subcontracting_rts_subject(full_arrangement_all_duties_performed).
dora_ict_subcontracting_rts_subject(full_arrangement_objection_not_made).
dora_ict_subcontracting_rts_subject(minimal_arrangement_all_duties_performed).
dora_ict_subcontracting_rts_subject(minimal_arrangement_size_not_taken_into_account).
dora_ict_subcontracting_rts_subject(arrangement_supports_no_critical_function).
dora_ict_subcontracting_rts_subject(arrangement_scope_not_stated).
dora_ict_subcontracting_rts_subject(minimal_arrangement_size_judgement_unsure).
dora_ict_subcontracting_rts_subject(scope_unsure_all_else_settled).
dora_ict_subcontracting_rts_subject(scope_unsure_nothing_else_stated).
dora_ict_subcontracting_rts_subject(group_duty_failed_trigger_not_stated).
dora_ict_subcontracting_rts_subject(group_duty_failed_trigger_true).
dora_ict_subcontracting_rts_subject(key_of_another_order).
dora_ict_subcontracting_rts_subject(trigger_given_unsure).
dora_ict_subcontracting_rts_subject(trigger_given_twice).
dora_ict_subcontracting_rts_subject(record_points_a_and_b).
dora_ict_subcontracting_rts_subject(record_point_a_only).
dora_ict_subcontracting_rts_subject(record_nothing_implemented).
dora_ict_subcontracting_rts_subject(record_point_c_only).
dora_ict_subcontracting_rts_subject(record_materiality_unsure).
dora_ict_subcontracting_rts_subject(record_objection_not_stated).

full_arrangement([attribute(supports_critical_or_important_function, true), attribute(financial_entity_is_responsible_parent_undertaking, true), attribute(subcontracting_of_critical_or_important_function_services_permitted, true), attribute(provider_subcontracts_critical_or_important_function_services, true), attribute(contract_changes_needed_to_comply_with_subcontracting_standards, true), attribute(financial_entity_considers_material_changes_exceed_risk_tolerance, true), attribute(financial_entity_takes_into_account_size_risk_profile_and_complexity, true), attribute(parent_ensures_subcontracting_conditions_implemented_consistently_across_group, true), attribute(permission_to_subcontract_decided_before_entering_into_arrangement, true), attribute(assessed_provider_due_diligence_selects_and_assesses_subcontractors, true), attribute(assessed_provider_identifies_and_informs_on_all_subcontractors, true), attribute(assessed_provider_subcontracts_enable_entity_compliance, true), attribute(assessed_subcontractor_grants_same_access_and_inspection_rights, true), attribute(assessed_provider_able_to_monitor_ict_risks_of_subcontractors, true), attribute(assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service, true), attribute(assessed_impact_of_possible_subcontractor_failure, true), attribute(assessed_risks_of_location_of_potential_subcontractors, true), attribute(assessed_ict_concentration_risks_at_entity_level, true), attribute(assessed_obstacles_to_audit_inspection_and_access_rights, true), attribute(risk_assessment_of_points_f_to_j_periodically_carried_out, true), attribute(contract_identifies_services_eligible_for_subcontracting_and_conditions, true), attribute(contract_specifies_provider_responsible_for_subcontracted_services, true), attribute(contract_specifies_provider_monitors_all_subcontracted_services, true), attribute(contract_specifies_provider_monitoring_and_reporting_obligations, true), attribute(contract_specifies_provider_assesses_subcontractor_location_risks, true), attribute(contract_specifies_location_of_data_processed_or_stored_by_subcontractor, true), attribute(contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations, true), attribute(contract_specifies_provider_ensures_continuity_throughout_chain, true), attribute(contract_specifies_subcontracts_contain_contingency_plans_and_service_levels, true), attribute(contract_specifies_subcontracts_specify_ict_security_standards, true), attribute(contract_specifies_subcontractor_grants_access_inspection_and_audit_rights, true), attribute(contract_specifies_provider_notifies_material_subcontracting_changes, true), attribute(contract_specifies_financial_entity_right_to_terminate, true), attribute(contract_changes_implemented_in_timely_manner, true), attribute(planned_implementation_timeline_documented, true), attribute(contract_provides_information_on_intended_material_changes_well_in_time, true), attribute(contract_contains_reasonable_notice_period_to_approve_or_object, true), attribute(provider_informed_that_changes_exceed_risk_tolerance, true), attribute(changes_objected_to_and_modifications_requested, true)]).

minimal_arrangement([attribute(supports_critical_or_important_function, true), attribute(financial_entity_is_responsible_parent_undertaking, false), attribute(subcontracting_of_critical_or_important_function_services_permitted, false), attribute(provider_subcontracts_critical_or_important_function_services, false), attribute(contract_changes_needed_to_comply_with_subcontracting_standards, false), attribute(financial_entity_considers_material_changes_exceed_risk_tolerance, false), attribute(financial_entity_takes_into_account_size_risk_profile_and_complexity, true), attribute(permission_to_subcontract_decided_before_entering_into_arrangement, true), attribute(contract_identifies_services_eligible_for_subcontracting_and_conditions, true)]).

record_attributes(record_points_a_and_b, [attribute(recorded_changes_are_material_changes_to_subcontracting_arrangements, true), attribute(provider_implemented_recorded_changes, true), attribute(financial_entity_objected_to_recorded_changes, true), attribute(financial_entity_requested_modifications_to_subcontracting_arrangements, true), attribute(recorded_changes_implemented_before_end_of_notice_period, true), attribute(financial_entity_approved_recorded_changes, false), attribute(provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted, false)]).
record_attributes(record_point_a_only, [attribute(recorded_changes_are_material_changes_to_subcontracting_arrangements, true), attribute(provider_implemented_recorded_changes, true), attribute(financial_entity_objected_to_recorded_changes, true), attribute(financial_entity_requested_modifications_to_subcontracting_arrangements, true), attribute(recorded_changes_implemented_before_end_of_notice_period, true), attribute(financial_entity_approved_recorded_changes, true), attribute(provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted, false)]).
record_attributes(record_nothing_implemented, [attribute(provider_implemented_recorded_changes, false), attribute(provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted, false)]).
record_attributes(record_point_c_only, [attribute(provider_implemented_recorded_changes, false), attribute(provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted, true)]).
record_attributes(record_materiality_unsure, [attribute(recorded_changes_are_material_changes_to_subcontracting_arrangements, unsure), attribute(provider_implemented_recorded_changes, true), attribute(financial_entity_objected_to_recorded_changes, true), attribute(financial_entity_requested_modifications_to_subcontracting_arrangements, true), attribute(recorded_changes_implemented_before_end_of_notice_period, false), attribute(provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted, false)]).
record_attributes(record_objection_not_stated, [attribute(recorded_changes_are_material_changes_to_subcontracting_arrangements, true), attribute(provider_implemented_recorded_changes, true)]).

dora_ict_subcontracting_rts_profile_for(full_arrangement_all_duties_performed, Profile) :-
    full_arrangement(Profile).
dora_ict_subcontracting_rts_profile_for(full_arrangement_objection_not_made, Profile) :-
    full_arrangement(Base),
    with_attribute(Base, changes_objected_to_and_modifications_requested, false, Profile).
dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile) :-
    minimal_arrangement(Profile).
dora_ict_subcontracting_rts_profile_for(minimal_arrangement_size_not_taken_into_account, Profile) :-
    minimal_arrangement(Base),
    with_attribute(Base, financial_entity_takes_into_account_size_risk_profile_and_complexity, false, Profile).
dora_ict_subcontracting_rts_profile_for(arrangement_supports_no_critical_function, Profile) :-
    minimal_arrangement(Base),
    with_attribute(Base, supports_critical_or_important_function, false, Profile).
dora_ict_subcontracting_rts_profile_for(arrangement_scope_not_stated, Profile) :-
    minimal_arrangement(Base),
    without_attribute(Base, supports_critical_or_important_function, Profile).
dora_ict_subcontracting_rts_profile_for(minimal_arrangement_size_judgement_unsure, Profile) :-
    minimal_arrangement(Base),
    with_attribute(Base, financial_entity_takes_into_account_size_risk_profile_and_complexity, unsure, Profile).
dora_ict_subcontracting_rts_profile_for(scope_unsure_all_else_settled, Profile) :-
    minimal_arrangement(Base),
    with_attribute(Base, supports_critical_or_important_function, unsure, Profile).
dora_ict_subcontracting_rts_profile_for(scope_unsure_nothing_else_stated, Profile) :-
    Profile = [attribute(supports_critical_or_important_function, unsure)].
dora_ict_subcontracting_rts_profile_for(group_duty_failed_trigger_not_stated, Profile) :-
    Profile = [attribute(supports_critical_or_important_function, true), attribute(parent_ensures_subcontracting_conditions_implemented_consistently_across_group, false)].
dora_ict_subcontracting_rts_profile_for(group_duty_failed_trigger_true, Profile) :-
    Profile = [attribute(supports_critical_or_important_function, true), attribute(financial_entity_is_responsible_parent_undertaking, true), attribute(parent_ensures_subcontracting_conditions_implemented_consistently_across_group, false)].
dora_ict_subcontracting_rts_profile_for(key_of_another_order, Profile) :-
    minimal_arrangement(Base),
    append(Base, [attribute(dora_entity_type, bank)], Profile).
dora_ict_subcontracting_rts_profile_for(trigger_given_unsure, Profile) :-
    minimal_arrangement(Base),
    with_attribute(Base, subcontracting_of_critical_or_important_function_services_permitted, unsure, Profile).
dora_ict_subcontracting_rts_profile_for(trigger_given_twice, Profile) :-
    minimal_arrangement(Base),
    append(Base, [attribute(subcontracting_of_critical_or_important_function_services_permitted, false)], Profile).
dora_ict_subcontracting_rts_profile_for(record_points_a_and_b, Profile) :-
    record_profile(record_points_a_and_b, Profile).
dora_ict_subcontracting_rts_profile_for(record_point_a_only, Profile) :-
    record_profile(record_point_a_only, Profile).
dora_ict_subcontracting_rts_profile_for(record_nothing_implemented, Profile) :-
    record_profile(record_nothing_implemented, Profile).
dora_ict_subcontracting_rts_profile_for(record_point_c_only, Profile) :-
    record_profile(record_point_c_only, Profile).
dora_ict_subcontracting_rts_profile_for(record_materiality_unsure, Profile) :-
    record_profile(record_materiality_unsure, Profile).
dora_ict_subcontracting_rts_profile_for(record_objection_not_stated, Profile) :-
    record_profile(record_objection_not_stated, Profile).

record_profile(Subject, Profile) :-
    minimal_arrangement(Base),
    record_attributes(Subject, Record),
    append(Base, Record, Profile).

with_attribute(Base, AttributeKey, NewValue, Profile) :-
    without_attribute(Base, AttributeKey, Rest),
    append(Rest, [attribute(AttributeKey, NewValue)], Profile).

without_attribute(Base, AttributeKey, Rest) :-
    tfilter(other_attribute_t(AttributeKey), Base, Rest).

other_attribute_t(AttributeKey, attribute(ElementKey, _), false) :-
    ElementKey == AttributeKey.
other_attribute_t(AttributeKey, attribute(ElementKey, _), true) :-
    ElementKey \== AttributeKey.

dora_ict_subcontracting_rts_assess(Subject, Result) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    decide_dora_ict_subcontracting_rts(Profile, Result).
