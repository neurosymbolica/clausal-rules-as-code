% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3, decide_dora_ict_subcontracting_rts/2, dora_ict_subcontracting_rts_status/2, dora_ict_subcontracting_rts_checklist/2, dora_ict_subcontracting_rts_decision_resolvable/1, dora_ict_subcontracting_rts_status_values/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_kernel, [dora_ict_subcontracting_rts_input_problems/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_citations, [implements/1]).

dora_ict_subcontracting_rts_status_values([complete, incomplete, no_critical_or_important_function_supported]).

profile_key_order([supports_critical_or_important_function, financial_entity_is_responsible_parent_undertaking, subcontracting_of_critical_or_important_function_services_permitted, provider_subcontracts_critical_or_important_function_services, contract_changes_needed_to_comply_with_subcontracting_standards, financial_entity_considers_material_changes_exceed_risk_tolerance, financial_entity_takes_into_account_size_risk_profile_and_complexity, parent_ensures_subcontracting_conditions_implemented_consistently_across_group, permission_to_subcontract_decided_before_entering_into_arrangement, assessed_provider_due_diligence_selects_and_assesses_subcontractors, assessed_provider_identifies_and_informs_on_all_subcontractors, assessed_provider_subcontracts_enable_entity_compliance, assessed_subcontractor_grants_same_access_and_inspection_rights, assessed_provider_able_to_monitor_ict_risks_of_subcontractors, assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service, assessed_impact_of_possible_subcontractor_failure, assessed_risks_of_location_of_potential_subcontractors, assessed_ict_concentration_risks_at_entity_level, assessed_obstacles_to_audit_inspection_and_access_rights, risk_assessment_of_points_f_to_j_periodically_carried_out, contract_identifies_services_eligible_for_subcontracting_and_conditions, contract_specifies_provider_responsible_for_subcontracted_services, contract_specifies_provider_monitors_all_subcontracted_services, contract_specifies_provider_monitoring_and_reporting_obligations, contract_specifies_provider_assesses_subcontractor_location_risks, contract_specifies_location_of_data_processed_or_stored_by_subcontractor, contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations, contract_specifies_provider_ensures_continuity_throughout_chain, contract_specifies_subcontracts_contain_contingency_plans_and_service_levels, contract_specifies_subcontracts_specify_ict_security_standards, contract_specifies_subcontractor_grants_access_inspection_and_audit_rights, contract_specifies_provider_notifies_material_subcontracting_changes, contract_specifies_financial_entity_right_to_terminate, contract_changes_implemented_in_timely_manner, planned_implementation_timeline_documented, contract_provides_information_on_intended_material_changes_well_in_time, contract_contains_reasonable_notice_period_to_approve_or_object, provider_informed_that_changes_exceed_risk_tolerance, changes_objected_to_and_modifications_requested]).

trigger_keys([financial_entity_is_responsible_parent_undertaking, subcontracting_of_critical_or_important_function_services_permitted, provider_subcontracts_critical_or_important_function_services, contract_changes_needed_to_comply_with_subcontracting_standards, financial_entity_considers_material_changes_exceed_risk_tolerance]).

trigger_key(financial_entity_is_responsible_parent_undertaking).
trigger_key(subcontracting_of_critical_or_important_function_services_permitted).
trigger_key(provider_subcontracts_critical_or_important_function_services).
trigger_key(contract_changes_needed_to_comply_with_subcontracting_standards).
trigger_key(financial_entity_considers_material_changes_exceed_risk_tolerance).

fixed_citations([cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_2), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_3_2), cite(eu_reg_2025_532_art_4_1), cite(eu_reg_2025_532_art_4_2), cite(eu_reg_2025_532_art_5_1), cite(eu_reg_2025_532_art_5_2), cite(eu_reg_2025_532_art_5_4)]).

duty_order([size_risk_profile_and_complexity_taken_into_account, group_consistency_of_subcontracting_conditions, decision_on_permission_to_subcontract, provider_due_diligence_on_subcontractors, provider_identification_of_subcontractors, subcontracts_enabling_entity_compliance, subcontractor_access_and_inspection_rights, provider_ability_to_monitor_subcontractor_risks, entity_ability_to_monitor_subcontracted_service_risks, impact_of_subcontractor_failure, subcontractor_location_risks, ict_concentration_risks, obstacles_to_audit_inspection_and_access, periodic_risk_assessment, eligible_services_and_conditions_identified, provider_responsibility_for_subcontracted_services, provider_monitoring_of_subcontracted_services, provider_monitoring_and_reporting_obligations, provider_assessment_of_subcontractor_location_risks, location_of_subcontractor_data, subcontractor_monitoring_and_reporting_obligations, continuity_throughout_subcontracting_chain, subcontractor_contingency_plans_and_service_levels, subcontractor_security_standards, subcontractor_access_inspection_and_audit_rights, notification_of_material_subcontracting_changes, termination_right_of_financial_entity, timely_implementation_of_contract_changes, documented_implementation_timeline, information_on_intended_material_changes, notice_period_for_material_changes, provider_informed_of_excess_over_risk_tolerance, objection_and_request_for_modifications]).

duty(size_risk_profile_and_complexity_taken_into_account, financial_entity_takes_into_account_size_risk_profile_and_complexity, always, [cite(eu_reg_2025_532_art_1)], cite(eu_reg_2025_532_art_1)).
duty(group_consistency_of_subcontracting_conditions, parent_ensures_subcontracting_conditions_implemented_consistently_across_group, trigger(financial_entity_is_responsible_parent_undertaking), [cite(eu_reg_2025_532_art_2)], cite(eu_reg_2025_532_art_2)).
duty(decision_on_permission_to_subcontract, permission_to_subcontract_decided_before_entering_into_arrangement, always, [cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(provider_due_diligence_on_subcontractors, assessed_provider_due_diligence_selects_and_assesses_subcontractors, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_a), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1_a)).
duty(provider_identification_of_subcontractors, assessed_provider_identifies_and_informs_on_all_subcontractors, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_b), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1_b)).
duty(subcontracts_enabling_entity_compliance, assessed_provider_subcontracts_enable_entity_compliance, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_c), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1_c)).
duty(subcontractor_access_and_inspection_rights, assessed_subcontractor_grants_same_access_and_inspection_rights, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_d), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1_d)).
duty(provider_ability_to_monitor_subcontractor_risks, assessed_provider_able_to_monitor_ict_risks_of_subcontractors, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_e), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1_e)).
duty(entity_ability_to_monitor_subcontracted_service_risks, assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_f), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1_f)).
duty(impact_of_subcontractor_failure, assessed_impact_of_possible_subcontractor_failure, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_g), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1_g)).
duty(subcontractor_location_risks, assessed_risks_of_location_of_potential_subcontractors, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_h), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1_h)).
duty(ict_concentration_risks, assessed_ict_concentration_risks_at_entity_level, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_i), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1_i)).
duty(obstacles_to_audit_inspection_and_access, assessed_obstacles_to_audit_inspection_and_access_rights, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_j), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1_j)).
duty(periodic_risk_assessment, risk_assessment_of_points_f_to_j_periodically_carried_out, trigger(provider_subcontracts_critical_or_important_function_services), [cite(eu_reg_2025_532_art_3_2)], cite(eu_reg_2025_532_art_3_2)).
duty(eligible_services_and_conditions_identified, contract_identifies_services_eligible_for_subcontracting_and_conditions, always, [cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(provider_responsibility_for_subcontracted_services, contract_specifies_provider_responsible_for_subcontracted_services, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_a), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_a)).
duty(provider_monitoring_of_subcontracted_services, contract_specifies_provider_monitors_all_subcontracted_services, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_b), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_b)).
duty(provider_monitoring_and_reporting_obligations, contract_specifies_provider_monitoring_and_reporting_obligations, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_c), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_c)).
duty(provider_assessment_of_subcontractor_location_risks, contract_specifies_provider_assesses_subcontractor_location_risks, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_d), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_d)).
duty(location_of_subcontractor_data, contract_specifies_location_of_data_processed_or_stored_by_subcontractor, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_e), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_e)).
duty(subcontractor_monitoring_and_reporting_obligations, contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_f), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_f)).
duty(continuity_throughout_subcontracting_chain, contract_specifies_provider_ensures_continuity_throughout_chain, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_g), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_g)).
duty(subcontractor_contingency_plans_and_service_levels, contract_specifies_subcontracts_contain_contingency_plans_and_service_levels, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_h), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_h)).
duty(subcontractor_security_standards, contract_specifies_subcontracts_specify_ict_security_standards, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_i), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_i)).
duty(subcontractor_access_inspection_and_audit_rights, contract_specifies_subcontractor_grants_access_inspection_and_audit_rights, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_j), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_j)).
duty(notification_of_material_subcontracting_changes, contract_specifies_provider_notifies_material_subcontracting_changes, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_k), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_k)).
duty(termination_right_of_financial_entity, contract_specifies_financial_entity_right_to_terminate, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_l), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1_l)).
duty(timely_implementation_of_contract_changes, contract_changes_implemented_in_timely_manner, trigger(contract_changes_needed_to_comply_with_subcontracting_standards), [cite(eu_reg_2025_532_art_4_2)], cite(eu_reg_2025_532_art_4_2)).
duty(documented_implementation_timeline, planned_implementation_timeline_documented, trigger(contract_changes_needed_to_comply_with_subcontracting_standards), [cite(eu_reg_2025_532_art_4_2)], cite(eu_reg_2025_532_art_4_2)).
duty(information_on_intended_material_changes, contract_provides_information_on_intended_material_changes_well_in_time, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_5_1)], cite(eu_reg_2025_532_art_5_1)).
duty(notice_period_for_material_changes, contract_contains_reasonable_notice_period_to_approve_or_object, trigger(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_5_2)], cite(eu_reg_2025_532_art_5_2)).
duty(provider_informed_of_excess_over_risk_tolerance, provider_informed_that_changes_exceed_risk_tolerance, trigger(financial_entity_considers_material_changes_exceed_risk_tolerance), [cite(eu_reg_2025_532_art_5_4_a), cite(eu_reg_2025_532_art_5_4)], cite(eu_reg_2025_532_art_5_4_a)).
duty(objection_and_request_for_modifications, changes_objected_to_and_modifications_requested, trigger(financial_entity_considers_material_changes_exceed_risk_tolerance), [cite(eu_reg_2025_532_art_5_4_b), cite(eu_reg_2025_532_art_5_4)], cite(eu_reg_2025_532_art_5_4_b)).

key_value(Profile, Key, Value) :-
    profile_get(Profile, Key, Value).
key_value(Profile, Key, absent) :-
    profile_lacks(Profile, Key).

relied_pairs(Profile, Pairs) :-
    profile_key_order(Keys),
    findall(Key - Value, (member(Key, Keys), profile_get(Profile, Key, Value)), Pairs).

ict_subcontracting_duties_required(Profile, Result, Citations) :-
    query_answer(required, Profile, Result, Citations).

ict_subcontracting_duties_complete(Profile, Result, Citations) :-
    query_answer(complete, Profile, Result, Citations).

ict_subcontracting_duties_outstanding(Profile, Result, Citations) :-
    query_answer(outstanding, Profile, Result, Citations).

query_answer(Query, Profile, Result, Citations) :-
    dora_ict_subcontracting_rts_input_problems(Profile, Problems),
    checked_answer(Problems, Query, Profile, Result, Citations).

checked_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
checked_answer([], Query, Profile, Result, Citations) :-
    key_value(Profile, supports_critical_or_important_function, Scope),
    scoped_answer(Scope, Query, Profile, Result, Citations).

scoped_answer(false, _, _, no_critical_or_important_function_supported, [cite(eu_reg_2022_2554_art_30_5)]) :-
    implements(eu_reg_2022_2554_art_30_5).
scoped_answer(absent, _, _, indeterminate([supports_critical_or_important_function]), []) :-
    implements(eu_reg_2022_2554_art_30_5).
scoped_answer(true, Query, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_30_5),
    core_answer(Query, Profile, Outcome),
    outcome_answer(Outcome, Profile, Result, Citations).
scoped_answer(unsure, Query, Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_30_5),
    core_answer(Query, Profile, Outcome),
    scope_unsure_answer(Outcome, Profile, Result, Citations).

outcome_answer(missing(Key), _, indeterminate([Key]), []).
outcome_answer(refer(Key, Citation), Profile, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    relied_pairs(Profile, Pairs).
outcome_answer(final(Result, Citations), _, Result, Citations).

scope_unsure_answer(missing(Key), _, indeterminate([Key]), []).
scope_unsure_answer(refer(_, _), Profile, Review, []) :-
    scope_review(Profile, Review).
scope_unsure_answer(final(_, _), Profile, Review, []) :-
    scope_review(Profile, Review).

scope_review(Profile, needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on(Pairs)])) :-
    implements(eu_reg_2022_2554_art_30_5),
    relied_pairs(Profile, Pairs).

condition_status(_, always, holds).
condition_status(Profile, trigger(Trigger), Status) :-
    trigger_condition_status(Profile, Trigger, Status).

trigger_condition_status(Profile, financial_entity_is_responsible_parent_undertaking, Status) :-
    implements(eu_reg_2025_532_art_2),
    key_value(Profile, financial_entity_is_responsible_parent_undertaking, Value),
    trigger_value_condition(Value, Status).
trigger_condition_status(Profile, subcontracting_of_critical_or_important_function_services_permitted, Status) :-
    implements(eu_reg_2025_532_art_3_1),
    key_value(Profile, subcontracting_of_critical_or_important_function_services_permitted, Value),
    trigger_value_condition(Value, Status).
trigger_condition_status(Profile, provider_subcontracts_critical_or_important_function_services, Status) :-
    implements(eu_reg_2025_532_art_3_2),
    key_value(Profile, provider_subcontracts_critical_or_important_function_services, Value),
    trigger_value_condition(Value, Status).
trigger_condition_status(Profile, contract_changes_needed_to_comply_with_subcontracting_standards, Status) :-
    implements(eu_reg_2025_532_art_4_2),
    key_value(Profile, contract_changes_needed_to_comply_with_subcontracting_standards, Value),
    trigger_value_condition(Value, Status).
trigger_condition_status(Profile, financial_entity_considers_material_changes_exceed_risk_tolerance, Status) :-
    implements(eu_reg_2025_532_art_5_4),
    key_value(Profile, financial_entity_considers_material_changes_exceed_risk_tolerance, Value),
    trigger_value_condition(Value, Status).

trigger_value_condition(true, holds).
trigger_value_condition(false, fails).
trigger_value_condition(absent, open).

open_condition(holds).
open_condition(open).

duty_rows(Profile, Rows) :-
    duty_order(Duties),
    maplist(duty_row(Profile), Duties, Rows).

duty_row(Profile, Duty, row(Duty, Key, Condition, ConditionStatus, Value, Citations, Referral)) :-
    duty(Duty, Key, Condition, Citations, Referral),
    condition_status(Profile, Condition, ConditionStatus),
    key_value(Profile, Key, Value).

duty_applies(row(Duty, _, _, holds, _, Citations, _), Duty, Paragraph) :-
    last(Citations, Paragraph).

duty_fails(row(Duty, _, _, holds, false, _, _), Duty).

duty_unsettled(row(_, Key, _, Status, Value, _, _), Key) :-
    open_condition(Status),
    dif(Value, true).

duty_unsure(row(_, Key, _, Status, unsure, _, Referral), Key - Referral) :-
    open_condition(Status).

row_citation(row(_, _, _, _, _, Citations, _), Citation) :-
    member(Citation, Citations).

failing_duties(Rows, Failing) :-
    findall(Duty, (member(Row, Rows), duty_fails(Row, Duty)), Failing).

unsure_open_referrals(Rows, Unsure) :-
    findall(Referral, (member(Row, Rows), duty_unsure(Row, Referral)), Unsure).

core_answer(required, Profile, Outcome) :-
    trigger_keys(Triggers),
    first_absent(Profile, Triggers, Found),
    required_outcome(Found, Profile, Outcome).
core_answer(complete, Profile, Outcome) :-
    duty_rows(Profile, Rows),
    failing_duties(Rows, Failing),
    complete_outcome(Failing, Rows, Profile, Outcome).
core_answer(outstanding, Profile, Outcome) :-
    duty_rows(Profile, Rows),
    change_candidates(Rows, Profile, _, Candidates),
    outstanding_missing(Candidates, Rows, Outcome).

first_absent(_, [], none).
first_absent(Profile, [Key|_], found(Key)) :-
    profile_lacks(Profile, Key).
first_absent(Profile, [Key|Keys], Found) :-
    profile_get(Profile, Key, _),
    first_absent(Profile, Keys, Found).

required_outcome(found(Key), _, missing(Key)).
required_outcome(none, Profile, final(required(Duties), Citations)) :-
    duty_rows(Profile, Rows),
    findall(Duty, (member(Row, Rows), duty_applies(Row, Duty, _)), Duties),
    findall(Paragraph, (member(Row, Rows), duty_applies(Row, _, Paragraph)), Paragraphs),
    sort(Paragraphs, Citations).

complete_outcome([_|_], _, _, final(incomplete, Citations)) :-
    fixed_citations(Citations).
complete_outcome([], Rows, Profile, Outcome) :-
    findall(Key, (member(Row, Rows), duty_unsettled(Row, Key)), Unsettled),
    complete_unfailed(Unsettled, Rows, Profile, Outcome).

complete_unfailed([], _, _, final(complete, Citations)) :-
    fixed_citations(Citations).
complete_unfailed([_|_], Rows, Profile, Outcome) :-
    change_candidates(Rows, Profile, Alone, Candidates),
    complete_missing(Alone, Candidates, Rows, Outcome).

complete_missing([Key|_], _, _, missing(Key)).
complete_missing([], [Key|_], _, missing(Key)).
complete_missing([], [], Rows, Outcome) :-
    unsure_open_referrals(Rows, Unsure),
    first_referral(Unsure, Outcome).

first_referral([Key - Referral|_], refer(Key, Referral)).

outstanding_missing([Key|_], _, missing(Key)).
outstanding_missing([], Rows, Outcome) :-
    unsure_open_referrals(Rows, Unsure),
    outstanding_unsure(Unsure, Rows, Outcome).

outstanding_unsure([Key - Referral|_], _, refer(Key, Referral)).
outstanding_unsure([], Rows, Outcome) :-
    failing_duties(Rows, Failing),
    outstanding_final(Failing, Rows, Outcome).

outstanding_final([], _, final(none_outstanding, Citations)) :-
    fixed_citations(Citations).
outstanding_final([Duty|Duties], Rows, final(outstanding([Duty|Duties]), Citations)) :-
    findall(Citation, (member(Row, Rows), duty_fails(Row, _), row_citation(Row, Citation)), AllCitations),
    sort(AllCitations, Citations).

change_candidates(Rows, Profile, Alone, Candidates) :-
    profile_key_order(Keys),
    findall(Key - Class, (member(Key, Keys), change_class(Rows, Profile, Key, Class)), Classes),
    findall(Key, member(Key - decides_alone, Classes), Alone),
    findall(Key, (member(Key - Class, Classes), changing_class(Class)), Candidates).

changing_class(decides_alone).
changing_class(can_change).

change_class(_, _, supports_critical_or_important_function, settled).
change_class(Rows, Profile, Key, Class) :-
    trigger_key(Key),
    key_value(Profile, Key, Value),
    trigger_change_class(Value, Key, Rows, Class).
change_class(Rows, _, Key, Class) :-
    member(row(_, Key, _, ConditionStatus, Value, _, _), Rows),
    duty_key_class(Value, ConditionStatus, Class).

trigger_change_class(true, _, _, settled).
trigger_change_class(false, _, _, settled).
trigger_change_class(absent, Key, Rows, Class) :-
    findall(Value, (member(row(_, _, trigger(Key), _, Value, _, _), Rows), dif(Value, true)), NotTrue),
    memberd_t(false, NotTrue, HasFalse),
    governed_class(HasFalse, NotTrue, Class).

governed_class(true, _, decides_alone).
governed_class(false, [], settled).
governed_class(false, [_|_], can_change).

duty_key_class(true, _, settled).
duty_key_class(false, _, settled).
duty_key_class(unsure, _, settled).
duty_key_class(absent, holds, decides_alone).
duty_key_class(absent, open, can_change).
duty_key_class(absent, fails, settled).

decide_dora_ict_subcontracting_rts(Profile, dora_ict_subcontracting_rts_verdict(Status, Citations)) :-
    ict_subcontracting_duties_complete(Profile, Status, Citations).

dora_ict_subcontracting_rts_status(Profile, Status) :-
    decide_dora_ict_subcontracting_rts(Profile, dora_ict_subcontracting_rts_verdict(Status, _Citations)).

dora_ict_subcontracting_rts_checklist(Profile, Items) :-
    dora_ict_subcontracting_rts_input_problems(Profile, Problems),
    checked_checklist(Problems, Profile, Items).

checked_checklist([Problem|Problems], _, [item(profile, unmet(input_problems([Problem|Problems])), [])]).
checked_checklist([], Profile, Items) :-
    key_value(Profile, supports_critical_or_important_function, Scope),
    scoped_checklist(Scope, Profile, Items).

scoped_checklist(false, Profile, Items) :-
    implements(eu_reg_2022_2554_art_30_5),
    duty_rows(Profile, Rows),
    maplist(out_of_scope_item, Rows, Items).
scoped_checklist(Scope, Profile, Items) :-
    in_scope_value(Scope),
    duty_rows(Profile, Rows),
    maplist(row_item, Rows, Items).

in_scope_value(true).
in_scope_value(unsure).
in_scope_value(absent).

out_of_scope_item(row(Duty, _, _, _, _, _, _), item(Duty, inapplicable, [cite(eu_reg_2022_2554_art_30_5)])).

row_item(row(Duty, _, _, fails, _, Citations, _), item(Duty, inapplicable, Citations)).
row_item(row(Duty, _, _, Status, true, Citations, _), item(Duty, met, Citations)) :-
    open_condition(Status).
row_item(row(Duty, _, _, holds, false, Citations, _), item(Duty, unmet(not_performed), Citations)).
row_item(row(Duty, _, trigger(Trigger), open, false, Citations, _), item(Duty, unknown([Trigger]), Citations)).
row_item(row(Duty, Key, _, Status, unsure, Citations, _), item(Duty, unknown([Key]), Citations)) :-
    open_condition(Status).
row_item(row(Duty, Key, _, Status, absent, Citations, _), item(Duty, unknown([Key]), Citations)) :-
    open_condition(Status).

dora_ict_subcontracting_rts_decision_resolvable(Profile) :-
    decide_dora_ict_subcontracting_rts(Profile, _Verdict).

pair_attribute(Key - Value, attribute(Key, Value)).

test_profile(Pairs, Profile) :-
    maplist(pair_attribute, Pairs, Profile).

key_true_pair(Key, Key - true).

all_true_pairs(Pairs) :-
    profile_key_order(Keys),
    maplist(key_true_pair, Keys, Pairs).

with_value([], _, _, []).
with_value([Key - _|Pairs], Key, Value, [Key - Value|Rest]) :-
    with_value(Pairs, Key, Value, Rest).
with_value([Other - Old|Pairs], Key, Value, [Other - Old|Rest]) :-
    dif(Other, Key),
    with_value(Pairs, Key, Value, Rest).

minimal_pairs([supports_critical_or_important_function - true, financial_entity_is_responsible_parent_undertaking - false, subcontracting_of_critical_or_important_function_services_permitted - false, provider_subcontracts_critical_or_important_function_services - false, contract_changes_needed_to_comply_with_subcontracting_standards - false, financial_entity_considers_material_changes_exceed_risk_tolerance - false, financial_entity_takes_into_account_size_risk_profile_and_complexity - true, permission_to_subcontract_decided_before_entering_into_arrangement - true, contract_identifies_services_eligible_for_subcontracting_and_conditions - true]).

test(every_duty_performed_is_complete_once) :-
    all_true_pairs(Pairs),
    test_profile(Pairs, Profile),
    findall(Result - Citations, ict_subcontracting_duties_complete(Profile, Result, Citations), Answers),
    length(Answers, 1),
    Answers = [complete - Citations],
    fixed_citations(Fixed),
    sort(Fixed, Sorted),
    sort(Citations, Sorted).
test(every_trigger_true_requires_all_thirty_three_duties) :-
    all_true_pairs(Pairs),
    test_profile(Pairs, Profile),
    ict_subcontracting_duties_required(Profile, required(Duties), Citations),
    duty_order(Expected),
    Duties == Expected,
    length(Citations, 9).
test(every_duty_performed_has_none_outstanding) :-
    all_true_pairs(Pairs),
    test_profile(Pairs, Profile),
    ict_subcontracting_duties_outstanding(Profile, none_outstanding, Citations),
    length(Citations, 9).
test(no_trigger_requires_the_three_unconditional_duties) :-
    minimal_pairs(Pairs),
    test_profile(Pairs, Profile),
    ict_subcontracting_duties_required(Profile, required(Duties), Citations),
    Duties == [size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified],
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_4_1)], Sorted).
test(no_trigger_and_three_duties_performed_is_complete) :-
    minimal_pairs(Pairs),
    test_profile(Pairs, Profile),
    ict_subcontracting_duties_complete(Profile, complete, _).
test(out_of_scope_arrangement) :-
    test_profile([supports_critical_or_important_function - false], Profile),
    ict_subcontracting_duties_complete(Profile, no_critical_or_important_function_supported, Citations),
    Citations == [cite(eu_reg_2022_2554_art_30_5)],
    ict_subcontracting_duties_required(Profile, no_critical_or_important_function_supported, _).
test(absent_scope_is_named_first) :-
    ict_subcontracting_duties_outstanding([], indeterminate([supports_critical_or_important_function]), Citations),
    Citations == [].
test(an_absent_unconditional_duty_key_is_named_before_the_triggers) :-
    test_profile([supports_critical_or_important_function - true], Profile),
    ict_subcontracting_duties_complete(Profile, indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity]), []).
test(required_names_the_first_absent_trigger) :-
    test_profile([supports_critical_or_important_function - true], Profile),
    ict_subcontracting_duties_required(Profile, indeterminate([financial_entity_is_responsible_parent_undertaking]), []),
    ict_subcontracting_duties_outstanding(Profile, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
test(a_trigger_whose_duty_is_false_decides_alone) :-
    test_profile([supports_critical_or_important_function - true, parent_ensures_subcontracting_conditions_implemented_consistently_across_group - false], Profile),
    ict_subcontracting_duties_complete(Profile, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
test(a_failing_duty_decides_before_absent_keys) :-
    test_profile([supports_critical_or_important_function - true, financial_entity_takes_into_account_size_risk_profile_and_complexity - false], Profile),
    ict_subcontracting_duties_complete(Profile, incomplete, Citations),
    length(Citations, 9).
test(a_false_duty_whose_trigger_is_false_does_not_fail) :-
    all_true_pairs(Pairs),
    with_value(Pairs, subcontracting_of_critical_or_important_function_services_permitted, false, PairsOne),
    with_value(PairsOne, assessed_provider_due_diligence_selects_and_assesses_subcontractors, false, PairsTwo),
    test_profile(PairsTwo, Profile),
    ict_subcontracting_duties_complete(Profile, complete, _).
test(an_unsure_duty_is_referred) :-
    all_true_pairs(Pairs),
    with_value(Pairs, assessed_ict_concentration_risks_at_entity_level, unsure, UnsurePairs),
    test_profile(UnsurePairs, Profile),
    ict_subcontracting_duties_complete(Profile, needs_legal_review(open_textured(assessed_ict_concentration_risks_at_entity_level, cite(eu_reg_2025_532_art_3_1_i)), [inputs_relied_on(Relied)]), []),
    Relied == UnsurePairs.
test(an_unsure_scope_with_every_key_given_is_referred) :-
    all_true_pairs(Pairs),
    with_value(Pairs, supports_critical_or_important_function, unsure, UnsurePairs),
    test_profile(UnsurePairs, Profile),
    ict_subcontracting_duties_required(Profile, needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on(_)]), []).
test(an_unsure_scope_still_names_a_missing_trigger) :-
    test_profile([supports_critical_or_important_function - unsure], Profile),
    ict_subcontracting_duties_required(Profile, indeterminate([financial_entity_is_responsible_parent_undertaking]), []).
test(outstanding_lists_failing_duties_in_duty_order) :-
    all_true_pairs(Pairs),
    with_value(Pairs, changes_objected_to_and_modifications_requested, false, PairsOne),
    with_value(PairsOne, financial_entity_takes_into_account_size_risk_profile_and_complexity, false, PairsTwo),
    test_profile(PairsTwo, Profile),
    ict_subcontracting_duties_outstanding(Profile, outstanding(Duties), Citations),
    Duties == [size_risk_profile_and_complexity_taken_into_account, objection_and_request_for_modifications],
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_5_4_b), cite(eu_reg_2025_532_art_5_4)], Sorted).
test(an_unknown_key_is_an_input_problem) :-
    findall(Result - Citations, ict_subcontracting_duties_complete([attribute(dora_entity_type, bank)], Result, Citations), Answers),
    Answers == [input_problems([unknown_key(dora_entity_type)]) - []].
test(the_checklist_cites_every_duty) :-
    all_true_pairs(Pairs),
    test_profile(Pairs, Profile),
    dora_ict_subcontracting_rts_checklist(Profile, Items),
    length(Items, 33),
    member(item(ict_concentration_risks, met, [cite(eu_reg_2025_532_art_3_1_i), cite(eu_reg_2025_532_art_3_1)]), Items).
test(the_facade_verdict_follows_complete) :-
    minimal_pairs(Pairs),
    test_profile(Pairs, Profile),
    dora_ict_subcontracting_rts_status(Profile, complete).

test(a_failing_duty_is_not_complete, fail) :-
    test_profile([supports_critical_or_important_function - true, financial_entity_takes_into_account_size_risk_profile_and_complexity - false], Profile),
    ict_subcontracting_duties_complete(Profile, complete, _).
test(an_unsure_duty_is_not_complete, fail) :-
    all_true_pairs(Pairs),
    with_value(Pairs, assessed_ict_concentration_risks_at_entity_level, unsure, UnsurePairs),
    test_profile(UnsurePairs, Profile),
    ict_subcontracting_duties_complete(Profile, complete, _).
