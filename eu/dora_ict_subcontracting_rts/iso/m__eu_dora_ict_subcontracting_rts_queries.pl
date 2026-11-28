% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_queries, [dora_ict_subcontracting_rts_profile_keys/1, dora_ict_subcontracting_rts_what_if/4, dora_ict_subcontracting_rts_eligibility/3, dora_ict_subcontracting_rts_compliance_check/3, complete/0, incomplete/0, none_outstanding/0, no_critical_or_important_function_supported/0, unsure/0, supports_critical_or_important_function/0, financial_entity_is_responsible_parent_undertaking/0, subcontracting_of_critical_or_important_function_services_permitted/0, provider_subcontracts_critical_or_important_function_services/0, contract_changes_needed_to_comply_with_subcontracting_standards/0, financial_entity_considers_material_changes_exceed_risk_tolerance/0, financial_entity_takes_into_account_size_risk_profile_and_complexity/0, parent_ensures_subcontracting_conditions_implemented_consistently_across_group/0, permission_to_subcontract_decided_before_entering_into_arrangement/0, assessed_provider_due_diligence_selects_and_assesses_subcontractors/0, assessed_provider_identifies_and_informs_on_all_subcontractors/0, assessed_provider_subcontracts_enable_entity_compliance/0, assessed_subcontractor_grants_same_access_and_inspection_rights/0, assessed_provider_able_to_monitor_ict_risks_of_subcontractors/0, assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service/0, assessed_impact_of_possible_subcontractor_failure/0, assessed_risks_of_location_of_potential_subcontractors/0, assessed_ict_concentration_risks_at_entity_level/0, assessed_obstacles_to_audit_inspection_and_access_rights/0, risk_assessment_of_points_f_to_j_periodically_carried_out/0, contract_identifies_services_eligible_for_subcontracting_and_conditions/0, contract_specifies_provider_responsible_for_subcontracted_services/0, contract_specifies_provider_monitors_all_subcontracted_services/0, contract_specifies_provider_monitoring_and_reporting_obligations/0, contract_specifies_provider_assesses_subcontractor_location_risks/0, contract_specifies_location_of_data_processed_or_stored_by_subcontractor/0, contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations/0, contract_specifies_provider_ensures_continuity_throughout_chain/0, contract_specifies_subcontracts_contain_contingency_plans_and_service_levels/0, contract_specifies_subcontracts_specify_ict_security_standards/0, contract_specifies_subcontractor_grants_access_inspection_and_audit_rights/0, contract_specifies_provider_notifies_material_subcontracting_changes/0, contract_specifies_financial_entity_right_to_terminate/0, contract_changes_implemented_in_timely_manner/0, planned_implementation_timeline_documented/0, contract_provides_information_on_intended_material_changes_well_in_time/0, contract_contains_reasonable_notice_period_to_approve_or_object/0, provider_informed_that_changes_exceed_risk_tolerance/0, changes_objected_to_and_modifications_requested/0, size_risk_profile_and_complexity_taken_into_account/0, group_consistency_of_subcontracting_conditions/0, decision_on_permission_to_subcontract/0, provider_due_diligence_on_subcontractors/0, provider_identification_of_subcontractors/0, subcontracts_enabling_entity_compliance/0, subcontractor_access_and_inspection_rights/0, provider_ability_to_monitor_subcontractor_risks/0, entity_ability_to_monitor_subcontracted_service_risks/0, impact_of_subcontractor_failure/0, subcontractor_location_risks/0, ict_concentration_risks/0, obstacles_to_audit_inspection_and_access/0, periodic_risk_assessment/0, eligible_services_and_conditions_identified/0, provider_responsibility_for_subcontracted_services/0, provider_monitoring_of_subcontracted_services/0, provider_monitoring_and_reporting_obligations/0, provider_assessment_of_subcontractor_location_risks/0, location_of_subcontractor_data/0, subcontractor_monitoring_and_reporting_obligations/0, continuity_throughout_subcontracting_chain/0, subcontractor_contingency_plans_and_service_levels/0, subcontractor_security_standards/0, subcontractor_access_inspection_and_audit_rights/0, notification_of_material_subcontracting_changes/0, termination_right_of_financial_entity/0, timely_implementation_of_contract_changes/0, documented_implementation_timeline/0, information_on_intended_material_changes/0, notice_period_for_material_changes/0, provider_informed_of_excess_over_risk_tolerance/0, objection_and_request_for_modifications/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_kernel, [dora_ict_subcontracting_rts_input_problems/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_citations, [implements/1]).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [dora_ict_subcontracting_rts_status/2, dora_ict_subcontracting_rts_checklist/2]).

dora_ict_subcontracting_rts_profile_keys([supports_critical_or_important_function, financial_entity_is_responsible_parent_undertaking, subcontracting_of_critical_or_important_function_services_permitted, provider_subcontracts_critical_or_important_function_services, contract_changes_needed_to_comply_with_subcontracting_standards, financial_entity_considers_material_changes_exceed_risk_tolerance, financial_entity_takes_into_account_size_risk_profile_and_complexity, parent_ensures_subcontracting_conditions_implemented_consistently_across_group, permission_to_subcontract_decided_before_entering_into_arrangement, assessed_provider_due_diligence_selects_and_assesses_subcontractors, assessed_provider_identifies_and_informs_on_all_subcontractors, assessed_provider_subcontracts_enable_entity_compliance, assessed_subcontractor_grants_same_access_and_inspection_rights, assessed_provider_able_to_monitor_ict_risks_of_subcontractors, assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service, assessed_impact_of_possible_subcontractor_failure, assessed_risks_of_location_of_potential_subcontractors, assessed_ict_concentration_risks_at_entity_level, assessed_obstacles_to_audit_inspection_and_access_rights, risk_assessment_of_points_f_to_j_periodically_carried_out, contract_identifies_services_eligible_for_subcontracting_and_conditions, contract_specifies_provider_responsible_for_subcontracted_services, contract_specifies_provider_monitors_all_subcontracted_services, contract_specifies_provider_monitoring_and_reporting_obligations, contract_specifies_provider_assesses_subcontractor_location_risks, contract_specifies_location_of_data_processed_or_stored_by_subcontractor, contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations, contract_specifies_provider_ensures_continuity_throughout_chain, contract_specifies_subcontracts_contain_contingency_plans_and_service_levels, contract_specifies_subcontracts_specify_ict_security_standards, contract_specifies_subcontractor_grants_access_inspection_and_audit_rights, contract_specifies_provider_notifies_material_subcontracting_changes, contract_specifies_financial_entity_right_to_terminate, contract_changes_implemented_in_timely_manner, planned_implementation_timeline_documented, contract_provides_information_on_intended_material_changes_well_in_time, contract_contains_reasonable_notice_period_to_approve_or_object, provider_informed_that_changes_exceed_risk_tolerance, changes_objected_to_and_modifications_requested]).

complete.

incomplete.

none_outstanding.

no_critical_or_important_function_supported.

unsure.

supports_critical_or_important_function.

financial_entity_is_responsible_parent_undertaking.

subcontracting_of_critical_or_important_function_services_permitted.

provider_subcontracts_critical_or_important_function_services.

contract_changes_needed_to_comply_with_subcontracting_standards.

financial_entity_considers_material_changes_exceed_risk_tolerance.

financial_entity_takes_into_account_size_risk_profile_and_complexity.

parent_ensures_subcontracting_conditions_implemented_consistently_across_group.

permission_to_subcontract_decided_before_entering_into_arrangement.

assessed_provider_due_diligence_selects_and_assesses_subcontractors.

assessed_provider_identifies_and_informs_on_all_subcontractors.

assessed_provider_subcontracts_enable_entity_compliance.

assessed_subcontractor_grants_same_access_and_inspection_rights.

assessed_provider_able_to_monitor_ict_risks_of_subcontractors.

assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service.

assessed_impact_of_possible_subcontractor_failure.

assessed_risks_of_location_of_potential_subcontractors.

assessed_ict_concentration_risks_at_entity_level.

assessed_obstacles_to_audit_inspection_and_access_rights.

risk_assessment_of_points_f_to_j_periodically_carried_out.

contract_identifies_services_eligible_for_subcontracting_and_conditions.

contract_specifies_provider_responsible_for_subcontracted_services.

contract_specifies_provider_monitors_all_subcontracted_services.

contract_specifies_provider_monitoring_and_reporting_obligations.

contract_specifies_provider_assesses_subcontractor_location_risks.

contract_specifies_location_of_data_processed_or_stored_by_subcontractor.

contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations.

contract_specifies_provider_ensures_continuity_throughout_chain.

contract_specifies_subcontracts_contain_contingency_plans_and_service_levels.

contract_specifies_subcontracts_specify_ict_security_standards.

contract_specifies_subcontractor_grants_access_inspection_and_audit_rights.

contract_specifies_provider_notifies_material_subcontracting_changes.

contract_specifies_financial_entity_right_to_terminate.

contract_changes_implemented_in_timely_manner.

planned_implementation_timeline_documented.

contract_provides_information_on_intended_material_changes_well_in_time.

contract_contains_reasonable_notice_period_to_approve_or_object.

provider_informed_that_changes_exceed_risk_tolerance.

changes_objected_to_and_modifications_requested.

size_risk_profile_and_complexity_taken_into_account.

group_consistency_of_subcontracting_conditions.

decision_on_permission_to_subcontract.

provider_due_diligence_on_subcontractors.

provider_identification_of_subcontractors.

subcontracts_enabling_entity_compliance.

subcontractor_access_and_inspection_rights.

provider_ability_to_monitor_subcontractor_risks.

entity_ability_to_monitor_subcontracted_service_risks.

impact_of_subcontractor_failure.

subcontractor_location_risks.

ict_concentration_risks.

obstacles_to_audit_inspection_and_access.

periodic_risk_assessment.

eligible_services_and_conditions_identified.

provider_responsibility_for_subcontracted_services.

provider_monitoring_of_subcontracted_services.

provider_monitoring_and_reporting_obligations.

provider_assessment_of_subcontractor_location_risks.

location_of_subcontractor_data.

subcontractor_monitoring_and_reporting_obligations.

continuity_throughout_subcontracting_chain.

subcontractor_contingency_plans_and_service_levels.

subcontractor_security_standards.

subcontractor_access_inspection_and_audit_rights.

notification_of_material_subcontracting_changes.

termination_right_of_financial_entity.

timely_implementation_of_contract_changes.

documented_implementation_timeline.

information_on_intended_material_changes.

notice_period_for_material_changes.

provider_informed_of_excess_over_risk_tolerance.

objection_and_request_for_modifications.

dora_ict_subcontracting_rts_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    dora_ict_subcontracting_rts_input_problems(Profile, Problems),
    what_if_checked(Problems, Profile, OverriddenKey, NewValue, NewStatus).

what_if_checked([Problem|Problems], _, _, _, input_problems([Problem|Problems])).
what_if_checked([], Profile, OverriddenKey, NewValue, NewStatus) :-
    without_key(Profile, OverriddenKey, Remaining),
    append(Remaining, [attribute(OverriddenKey, NewValue)], Hypothesis),
    dora_ict_subcontracting_rts_status(Hypothesis, NewStatus).

without_key([], _, []).
without_key([attribute(ElementKey, _)|Elements], OverriddenKey, Remaining) :-
    ElementKey == OverriddenKey,
    without_key(Elements, OverriddenKey, Remaining).
without_key([attribute(ElementKey, Value)|Elements], OverriddenKey, [attribute(ElementKey, Value)|Remaining]) :-
    ElementKey \== OverriddenKey,
    without_key(Elements, OverriddenKey, Remaining).

assessment_duties([decision_on_permission_to_subcontract, provider_due_diligence_on_subcontractors, provider_identification_of_subcontractors, subcontracts_enabling_entity_compliance, subcontractor_access_and_inspection_rights, provider_ability_to_monitor_subcontractor_risks, entity_ability_to_monitor_subcontracted_service_risks, impact_of_subcontractor_failure, subcontractor_location_risks, ict_concentration_risks, obstacles_to_audit_inspection_and_access]).

dora_ict_subcontracting_rts_eligibility(Profile, Verdict, Checklist) :-
    dora_ict_subcontracting_rts_input_problems(Profile, Problems),
    checked_eligibility(Problems, Profile, Verdict, Checklist).

checked_eligibility([Problem|Problems], _, indeterminate, [item(profile, unmet(input_problems([Problem|Problems])), [])]).
checked_eligibility([], Profile, Verdict, Checklist) :-
    scope_value(Profile, Scope),
    scoped_eligibility(Scope, Profile, Verdict, Checklist).

scope_value(Profile, Value) :-
    profile_get(Profile, supports_critical_or_important_function, Value).
scope_value(Profile, absent) :-
    profile_lacks(Profile, supports_critical_or_important_function).

scoped_eligibility(false, _, eligible, [item(critical_or_important_function_scope, inapplicable, [cite(eu_reg_2022_2554_art_30_5)])]) :-
    implements(eu_reg_2022_2554_art_30_5).
scoped_eligibility(absent, _, indeterminate, [item(critical_or_important_function_scope, unknown([supports_critical_or_important_function]), [cite(eu_reg_2022_2554_art_30_5)])]) :-
    implements(eu_reg_2022_2554_art_30_5).
scoped_eligibility(unsure, Profile, indeterminate, [item(critical_or_important_function_scope, unknown([supports_critical_or_important_function]), [cite(eu_reg_2022_2554_art_30_5)])|Items]) :-
    implements(eu_reg_2022_2554_art_30_5),
    assessment_items(Profile, Items).
scoped_eligibility(true, Profile, Verdict, Items) :-
    implements(eu_reg_2022_2554_art_30_5),
    assessment_items(Profile, Items),
    assessment_verdict(Items, Verdict).

assessment_items(Profile, Items) :-
    implements(eu_reg_2025_532_art_3_1),
    dora_ict_subcontracting_rts_checklist(Profile, AllItems),
    assessment_duties(Duties),
    findall(item(Duty, Status, Citations), (member(Duty, Duties), member(item(Duty, Status, Citations), AllItems)), Items).

assessment_verdict(Items, Verdict) :-
    implements(eu_reg_2025_532_art_3_1),
    maplist(item_class, Items, Classes),
    memberd_t(unmet, Classes, HasUnmet),
    memberd_t(unknown, Classes, HasUnknown),
    verdict_for(HasUnmet, HasUnknown, Verdict).

verdict_for(true, _, ineligible) :-
    implements(eu_reg_2025_532_art_3_1).
verdict_for(false, true, indeterminate) :-
    implements(eu_reg_2025_532_art_3_1).
verdict_for(false, false, eligible) :-
    implements(eu_reg_2025_532_art_3_1).

item_class(item(_, met, _), settled).
item_class(item(_, inapplicable, _), settled).
item_class(item(_, unmet(_), _), unmet).
item_class(item(_, unknown(_), _), unknown).

dora_ict_subcontracting_rts_compliance_check(Profile, Action, Verdict) :-
    Action == enter_into_contractual_arrangement,
    dora_ict_subcontracting_rts_input_problems(Profile, Problems),
    checked_compliance(Problems, Profile, Verdict).
dora_ict_subcontracting_rts_compliance_check(_, Action, input_problems([unknown_key(Action)])) :-
    Action \== enter_into_contractual_arrangement.

checked_compliance([Problem|Problems], _, input_problems([Problem|Problems])).
checked_compliance([], Profile, Verdict) :-
    dora_ict_subcontracting_rts_eligibility(Profile, Eligibility, _),
    eligibility_permission(Eligibility, Verdict).

eligibility_permission(eligible, permitted) :-
    implements(eu_reg_2025_532_art_3_1).
eligibility_permission(ineligible, prohibited) :-
    implements(eu_reg_2025_532_art_3_1).
eligibility_permission(indeterminate, undetermined) :-
    implements(eu_reg_2025_532_art_3_1).

minimal_test_profile([attribute(supports_critical_or_important_function, true), attribute(financial_entity_is_responsible_parent_undertaking, false), attribute(subcontracting_of_critical_or_important_function_services_permitted, false), attribute(provider_subcontracts_critical_or_important_function_services, false), attribute(contract_changes_needed_to_comply_with_subcontracting_standards, false), attribute(financial_entity_considers_material_changes_exceed_risk_tolerance, false), attribute(financial_entity_takes_into_account_size_risk_profile_and_complexity, true), attribute(permission_to_subcontract_decided_before_entering_into_arrangement, true), attribute(contract_identifies_services_eligible_for_subcontracting_and_conditions, true)]).

test(the_minimal_profile_is_eligible) :-
    minimal_test_profile(Profile),
    dora_ict_subcontracting_rts_eligibility(Profile, eligible, [_|_]).
test(what_if_a_false_duty_makes_it_incomplete) :-
    minimal_test_profile(Profile),
    dora_ict_subcontracting_rts_what_if(Profile, financial_entity_takes_into_account_size_risk_profile_and_complexity, false, incomplete).
test(what_if_keeping_the_duty_true_stays_complete) :-
    minimal_test_profile(Profile),
    dora_ict_subcontracting_rts_what_if(Profile, financial_entity_takes_into_account_size_risk_profile_and_complexity, true, complete).
test(another_action_is_outside_the_order) :-
    minimal_test_profile(Profile),
    dora_ict_subcontracting_rts_compliance_check(Profile, terminate_contract, input_problems([unknown_key(terminate_contract)])).
test(the_minimal_profile_may_enter_into_the_arrangement) :-
    minimal_test_profile(Profile),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, permitted).
test(the_root_atoms_are_exported_facts) :-
    complete,
    unsure,
    decision_on_permission_to_subcontract.

test(the_minimal_profile_is_not_ineligible, fail) :-
    minimal_test_profile(Profile),
    dora_ict_subcontracting_rts_eligibility(Profile, ineligible, _).
