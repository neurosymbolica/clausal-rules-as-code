% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_subject/1, dora_ict_subcontracting_rts_profile_for/2, dora_ict_subcontracting_rts_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [decide_dora_ict_subcontracting_rts/2]).

dora_ict_subcontracting_rts_subject(full_all_performed).
dora_ict_subcontracting_rts_subject(termination_term_missing).
dora_ict_subcontracting_rts_subject(minimal_all_performed).
dora_ict_subcontracting_rts_subject(minimal_size_not_taken_into_account).
dora_ict_subcontracting_rts_subject(scope_false).
dora_ict_subcontracting_rts_subject(scope_absent).
dora_ict_subcontracting_rts_subject(always_duty_absent).
dora_ict_subcontracting_rts_subject(trigger_named_when_governed_key_false).
dora_ict_subcontracting_rts_subject(trigger_not_named_when_governed_key_true).
dora_ict_subcontracting_rts_subject(scope_unsure_otherwise_complete).
dora_ict_subcontracting_rts_subject(duty_unsure).
dora_ict_subcontracting_rts_subject(permitted_false_due_diligence_false).
dora_ict_subcontracting_rts_subject(permitted_true_due_diligence_false).
dora_ict_subcontracting_rts_subject(bad_input).
dora_ict_subcontracting_rts_subject(unknown_key_only).

contract_keys([supports_critical_or_important_function, financial_entity_is_responsible_parent_undertaking, subcontracting_of_critical_or_important_function_services_permitted, provider_subcontracts_critical_or_important_function_services, contract_changes_needed_to_comply_with_subcontracting_standards, financial_entity_considers_material_changes_exceed_risk_tolerance, financial_entity_takes_into_account_size_risk_profile_and_complexity, parent_ensures_subcontracting_conditions_implemented_consistently_across_group, permission_to_subcontract_decided_before_entering_into_arrangement, assessed_provider_due_diligence_selects_and_assesses_subcontractors, assessed_provider_identifies_and_informs_on_all_subcontractors, assessed_provider_subcontracts_enable_entity_compliance, assessed_subcontractor_grants_same_access_and_inspection_rights, assessed_provider_able_to_monitor_ict_risks_of_subcontractors, assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service, assessed_impact_of_possible_subcontractor_failure, assessed_risks_of_location_of_potential_subcontractors, assessed_ict_concentration_risks_at_entity_level, assessed_obstacles_to_audit_inspection_and_access_rights, risk_assessment_of_points_f_to_j_periodically_carried_out, contract_identifies_services_eligible_for_subcontracting_and_conditions, contract_specifies_provider_responsible_for_subcontracted_services, contract_specifies_provider_monitors_all_subcontracted_services, contract_specifies_provider_monitoring_and_reporting_obligations, contract_specifies_provider_assesses_subcontractor_location_risks, contract_specifies_location_of_data_processed_or_stored_by_subcontractor, contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations, contract_specifies_provider_ensures_continuity_throughout_chain, contract_specifies_subcontracts_contain_contingency_plans_and_service_levels, contract_specifies_subcontracts_specify_ict_security_standards, contract_specifies_subcontractor_grants_access_inspection_and_audit_rights, contract_specifies_provider_notifies_material_subcontracting_changes, contract_specifies_financial_entity_right_to_terminate, contract_changes_implemented_in_timely_manner, planned_implementation_timeline_documented, contract_provides_information_on_intended_material_changes_well_in_time, contract_contains_reasonable_notice_period_to_approve_or_object, provider_informed_that_changes_exceed_risk_tolerance, changes_objected_to_and_modifications_requested]).

true_attribute(Key, attribute(Key, true)).

full_profile(Profile) :-
    contract_keys(Keys),
    maplist(true_attribute, Keys, Profile).

minimal_profile([attribute(supports_critical_or_important_function, true), attribute(financial_entity_is_responsible_parent_undertaking, false), attribute(subcontracting_of_critical_or_important_function_services_permitted, false), attribute(provider_subcontracts_critical_or_important_function_services, false), attribute(contract_changes_needed_to_comply_with_subcontracting_standards, false), attribute(financial_entity_considers_material_changes_exceed_risk_tolerance, false), attribute(financial_entity_takes_into_account_size_risk_profile_and_complexity, true), attribute(permission_to_subcontract_decided_before_entering_into_arrangement, true), attribute(contract_identifies_services_eligible_for_subcontracting_and_conditions, true)]).

with_value(Profile, Key, Value, Edited) :-
    maplist(set_attribute(Key, Value), Profile, Edited).

set_attribute(Key, Value, attribute(Key, _), attribute(Key, Value)).
set_attribute(Key, _, attribute(Other, Old), attribute(Other, Old)) :-
    dif(Other, Key).

dora_ict_subcontracting_rts_profile_for(full_all_performed, Profile) :-
    full_profile(Profile).
dora_ict_subcontracting_rts_profile_for(termination_term_missing, Profile) :-
    full_profile(Full),
    with_value(Full, contract_specifies_financial_entity_right_to_terminate, false, Profile).
dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile) :-
    minimal_profile(Profile).
dora_ict_subcontracting_rts_profile_for(minimal_size_not_taken_into_account, Profile) :-
    minimal_profile(Minimal),
    with_value(Minimal, financial_entity_takes_into_account_size_risk_profile_and_complexity, false, Profile).
dora_ict_subcontracting_rts_profile_for(scope_false, Profile) :-
    minimal_profile(Minimal),
    with_value(Minimal, supports_critical_or_important_function, false, Profile).
dora_ict_subcontracting_rts_profile_for(scope_absent, [attribute(financial_entity_is_responsible_parent_undertaking, false), attribute(subcontracting_of_critical_or_important_function_services_permitted, false), attribute(provider_subcontracts_critical_or_important_function_services, false), attribute(contract_changes_needed_to_comply_with_subcontracting_standards, false), attribute(financial_entity_considers_material_changes_exceed_risk_tolerance, false), attribute(financial_entity_takes_into_account_size_risk_profile_and_complexity, true), attribute(permission_to_subcontract_decided_before_entering_into_arrangement, true), attribute(contract_identifies_services_eligible_for_subcontracting_and_conditions, true)]).
dora_ict_subcontracting_rts_profile_for(always_duty_absent, [attribute(supports_critical_or_important_function, true)]).
dora_ict_subcontracting_rts_profile_for(trigger_named_when_governed_key_false, [attribute(supports_critical_or_important_function, true), attribute(permission_to_subcontract_decided_before_entering_into_arrangement, true), attribute(contract_identifies_services_eligible_for_subcontracting_and_conditions, true), attribute(contract_specifies_financial_entity_right_to_terminate, false)]).
dora_ict_subcontracting_rts_profile_for(trigger_not_named_when_governed_key_true, [attribute(supports_critical_or_important_function, true), attribute(permission_to_subcontract_decided_before_entering_into_arrangement, true), attribute(contract_identifies_services_eligible_for_subcontracting_and_conditions, true), attribute(contract_specifies_financial_entity_right_to_terminate, true)]).
dora_ict_subcontracting_rts_profile_for(scope_unsure_otherwise_complete, Profile) :-
    minimal_profile(Minimal),
    with_value(Minimal, supports_critical_or_important_function, unsure, Profile).
dora_ict_subcontracting_rts_profile_for(duty_unsure, Profile) :-
    minimal_profile(Minimal),
    with_value(Minimal, permission_to_subcontract_decided_before_entering_into_arrangement, unsure, Profile).
dora_ict_subcontracting_rts_profile_for(permitted_false_due_diligence_false, Profile) :-
    full_profile(Full),
    with_value(Full, subcontracting_of_critical_or_important_function_services_permitted, false, Permitted),
    with_value(Permitted, assessed_provider_due_diligence_selects_and_assesses_subcontractors, false, Profile).
dora_ict_subcontracting_rts_profile_for(permitted_true_due_diligence_false, Profile) :-
    full_profile(Full),
    with_value(Full, assessed_provider_due_diligence_selects_and_assesses_subcontractors, false, Profile).
dora_ict_subcontracting_rts_profile_for(bad_input, [attribute(supports_critical_or_important_function, true), attribute(subcontracting_of_critical_or_important_function_services_permitted, true), attribute(subcontracting_of_critical_or_important_function_services_permitted, false), attribute(provider_subcontracts_critical_or_important_function_services, unsure), attribute(dora_entity_type, bank)]).
dora_ict_subcontracting_rts_profile_for(unknown_key_only, Profile) :-
    minimal_profile(Minimal),
    append(Minimal, [attribute(dora_entity_type, bank)], Profile).

dora_ict_subcontracting_rts_assess(Subject, Result) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    decide_dora_ict_subcontracting_rts(Profile, Result).

has_one_profile(Subject) :-
    findall(Profile, dora_ict_subcontracting_rts_profile_for(Subject, Profile), Profiles),
    length(Profiles, 1).

test(every_subject_has_exactly_one_profile) :-
    findall(Subject, dora_ict_subcontracting_rts_subject(Subject), Subjects),
    maplist(has_one_profile, Subjects).
test(the_full_profile_has_all_thirty_nine_keys) :-
    full_profile(Profile),
    length(Profile, 39).
