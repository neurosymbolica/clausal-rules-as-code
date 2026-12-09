% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [decide_dora_ict_subcontracting_rts/2, dora_ict_subcontracting_rts_status/2, dora_ict_subcontracting_rts_checklist/2, dora_ict_subcontracting_rts_decision_resolvable/1, dora_ict_subcontracting_rts_status_values/1, ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3, ict_subcontracting_termination_grounds/3, ict_subcontracting_termination_cases_occurred/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [tfilter/3]).
:- use_module(m__eu_dora_ict_subcontracting_rts_kernel, [dora_ict_subcontracting_rts_input_problems/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, profile_lacks/2]).
:- use_module(library(reif), [memberd_t/3]).

dora_ict_subcontracting_rts_status_values([complete, incomplete, no_critical_or_important_function_supported]).

contract_keys([supports_critical_or_important_function, financial_entity_is_responsible_parent_undertaking, subcontracting_of_critical_or_important_function_services_permitted, provider_subcontracts_critical_or_important_function_services, contract_changes_needed_to_comply_with_subcontracting_standards, financial_entity_considers_material_changes_exceed_risk_tolerance, financial_entity_takes_into_account_size_risk_profile_and_complexity, parent_ensures_subcontracting_conditions_implemented_consistently_across_group, permission_to_subcontract_decided_before_entering_into_arrangement, assessed_provider_due_diligence_selects_and_assesses_subcontractors, assessed_provider_identifies_and_informs_on_all_subcontractors, assessed_provider_subcontracts_enable_entity_compliance, assessed_subcontractor_grants_same_access_and_inspection_rights, assessed_provider_able_to_monitor_ict_risks_of_subcontractors, assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service, assessed_impact_of_possible_subcontractor_failure, assessed_risks_of_location_of_potential_subcontractors, assessed_ict_concentration_risks_at_entity_level, assessed_obstacles_to_audit_inspection_and_access_rights, risk_assessment_of_points_f_to_j_periodically_carried_out, contract_identifies_services_eligible_for_subcontracting_and_conditions, contract_specifies_provider_responsible_for_subcontracted_services, contract_specifies_provider_monitors_all_subcontracted_services, contract_specifies_provider_monitoring_and_reporting_obligations, contract_specifies_provider_assesses_subcontractor_location_risks, contract_specifies_location_of_data_processed_or_stored_by_subcontractor, contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations, contract_specifies_provider_ensures_continuity_throughout_chain, contract_specifies_subcontracts_contain_contingency_plans_and_service_levels, contract_specifies_subcontracts_specify_ict_security_standards, contract_specifies_subcontractor_grants_access_inspection_and_audit_rights, contract_specifies_provider_notifies_material_subcontracting_changes, contract_specifies_financial_entity_right_to_terminate, contract_changes_implemented_in_timely_manner, planned_implementation_timeline_documented, contract_provides_information_on_intended_material_changes_well_in_time, contract_contains_reasonable_notice_period_to_approve_or_object, provider_informed_that_changes_exceed_risk_tolerance, changes_objected_to_and_modifications_requested, recorded_changes_are_material_changes_to_subcontracting_arrangements, provider_implemented_recorded_changes, financial_entity_objected_to_recorded_changes, financial_entity_requested_modifications_to_subcontracting_arrangements, recorded_changes_implemented_before_end_of_notice_period, financial_entity_approved_recorded_changes, provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted]).

trigger_keys([financial_entity_is_responsible_parent_undertaking, subcontracting_of_critical_or_important_function_services_permitted, provider_subcontracts_critical_or_important_function_services, contract_changes_needed_to_comply_with_subcontracting_standards, financial_entity_considers_material_changes_exceed_risk_tolerance]).

record_keys([recorded_changes_are_material_changes_to_subcontracting_arrangements, provider_implemented_recorded_changes, financial_entity_objected_to_recorded_changes, financial_entity_requested_modifications_to_subcontracting_arrangements, recorded_changes_implemented_before_end_of_notice_period, financial_entity_approved_recorded_changes, provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted]).

fixed_citations([cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_2), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_3_2), cite(eu_reg_2025_532_art_4_1), cite(eu_reg_2025_532_art_4_2), cite(eu_reg_2025_532_art_5_1), cite(eu_reg_2025_532_art_5_2), cite(eu_reg_2025_532_art_5_4)]).

article_6_citations([cite(eu_reg_2025_532_art_6), cite(eu_reg_2025_532_art_6_a), cite(eu_reg_2025_532_art_6_b), cite(eu_reg_2025_532_art_6_c)]).

duty(size_risk_profile_and_complexity_taken_into_account, financial_entity_takes_into_account_size_risk_profile_and_complexity, always, [cite(eu_reg_2025_532_art_1)], cite(eu_reg_2025_532_art_1)).
duty(group_consistency_of_subcontracting_conditions, parent_ensures_subcontracting_conditions_implemented_consistently_across_group, when(financial_entity_is_responsible_parent_undertaking), [cite(eu_reg_2025_532_art_2)], cite(eu_reg_2025_532_art_2)).
duty(decision_on_permission_to_subcontract, permission_to_subcontract_decided_before_entering_into_arrangement, always, [cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(provider_due_diligence_on_subcontractors, assessed_provider_due_diligence_selects_and_assesses_subcontractors, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_a), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(provider_identification_of_subcontractors, assessed_provider_identifies_and_informs_on_all_subcontractors, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_b), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(subcontracts_enabling_entity_compliance, assessed_provider_subcontracts_enable_entity_compliance, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_c), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(subcontractor_access_and_inspection_rights, assessed_subcontractor_grants_same_access_and_inspection_rights, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_d), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(provider_ability_to_monitor_subcontractor_risks, assessed_provider_able_to_monitor_ict_risks_of_subcontractors, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_e), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(entity_ability_to_monitor_subcontracted_service_risks, assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_f), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(impact_of_subcontractor_failure, assessed_impact_of_possible_subcontractor_failure, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_g), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(subcontractor_location_risks, assessed_risks_of_location_of_potential_subcontractors, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_h), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(ict_concentration_risks, assessed_ict_concentration_risks_at_entity_level, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_i), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(obstacles_to_audit_inspection_and_access, assessed_obstacles_to_audit_inspection_and_access_rights, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_3_1_j), cite(eu_reg_2025_532_art_3_1)], cite(eu_reg_2025_532_art_3_1)).
duty(periodic_risk_assessment, risk_assessment_of_points_f_to_j_periodically_carried_out, when(provider_subcontracts_critical_or_important_function_services), [cite(eu_reg_2025_532_art_3_2)], cite(eu_reg_2025_532_art_3_2)).
duty(eligible_services_and_conditions_identified, contract_identifies_services_eligible_for_subcontracting_and_conditions, always, [cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(provider_responsibility_for_subcontracted_services, contract_specifies_provider_responsible_for_subcontracted_services, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_a), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(provider_monitoring_of_subcontracted_services, contract_specifies_provider_monitors_all_subcontracted_services, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_b), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(provider_monitoring_and_reporting_obligations, contract_specifies_provider_monitoring_and_reporting_obligations, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_c), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(provider_assessment_of_subcontractor_location_risks, contract_specifies_provider_assesses_subcontractor_location_risks, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_d), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(location_of_subcontractor_data, contract_specifies_location_of_data_processed_or_stored_by_subcontractor, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_e), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(subcontractor_monitoring_and_reporting_obligations, contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_f), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(continuity_throughout_subcontracting_chain, contract_specifies_provider_ensures_continuity_throughout_chain, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_g), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(subcontractor_contingency_plans_and_service_levels, contract_specifies_subcontracts_contain_contingency_plans_and_service_levels, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_h), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(subcontractor_security_standards, contract_specifies_subcontracts_specify_ict_security_standards, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_i), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(subcontractor_access_inspection_and_audit_rights, contract_specifies_subcontractor_grants_access_inspection_and_audit_rights, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_j), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(notification_of_material_subcontracting_changes, contract_specifies_provider_notifies_material_subcontracting_changes, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_k), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(termination_right_of_financial_entity, contract_specifies_financial_entity_right_to_terminate, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_4_1_l), cite(eu_reg_2025_532_art_4_1)], cite(eu_reg_2025_532_art_4_1)).
duty(timely_implementation_of_contract_changes, contract_changes_implemented_in_timely_manner, when(contract_changes_needed_to_comply_with_subcontracting_standards), [cite(eu_reg_2025_532_art_4_2)], cite(eu_reg_2025_532_art_4_2)).
duty(documented_implementation_timeline, planned_implementation_timeline_documented, when(contract_changes_needed_to_comply_with_subcontracting_standards), [cite(eu_reg_2025_532_art_4_2)], cite(eu_reg_2025_532_art_4_2)).
duty(information_on_intended_material_changes, contract_provides_information_on_intended_material_changes_well_in_time, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_5_1)], cite(eu_reg_2025_532_art_5_1)).
duty(notice_period_for_material_changes, contract_contains_reasonable_notice_period_to_approve_or_object, when(subcontracting_of_critical_or_important_function_services_permitted), [cite(eu_reg_2025_532_art_5_2)], cite(eu_reg_2025_532_art_5_2)).
duty(provider_informed_of_excess_over_risk_tolerance, provider_informed_that_changes_exceed_risk_tolerance, when(financial_entity_considers_material_changes_exceed_risk_tolerance), [cite(eu_reg_2025_532_art_5_4_a), cite(eu_reg_2025_532_art_5_4)], cite(eu_reg_2025_532_art_5_4)).
duty(objection_and_request_for_modifications, changes_objected_to_and_modifications_requested, when(financial_entity_considers_material_changes_exceed_risk_tolerance), [cite(eu_reg_2025_532_art_5_4_b), cite(eu_reg_2025_532_art_5_4)], cite(eu_reg_2025_532_art_5_4)).

ground(material_changes_implemented_despite_objection, cite(eu_reg_2025_532_art_6_a), [need(recorded_changes_are_material_changes_to_subcontracting_arrangements, true), need(provider_implemented_recorded_changes, true), need(financial_entity_objected_to_recorded_changes, true), need(financial_entity_requested_modifications_to_subcontracting_arrangements, true)]).
ground(material_changes_implemented_before_end_of_notice_period_without_approval, cite(eu_reg_2025_532_art_6_b), [need(recorded_changes_are_material_changes_to_subcontracting_arrangements, true), need(provider_implemented_recorded_changes, true), need(recorded_changes_implemented_before_end_of_notice_period, true), need(financial_entity_approved_recorded_changes, false)]).
ground(subcontracting_of_service_not_explicitly_permitted, cite(eu_reg_2025_532_art_6_c), [need(provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted, true)]).

key_value(Profile, Key, absent) :-
    profile_lacks(Profile, Key).
key_value(Profile, Key, given(Value)) :-
    profile_get(Profile, Key, Value).

profile_pairs(Profile, Pairs) :-
    contract_keys(Keys),
    keys_pairs(Keys, Profile, Pairs).

keys_pairs([], _, []).
keys_pairs([Key|Keys], Profile, Pairs) :-
    key_value(Profile, Key, Value),
    keys_pairs(Keys, Profile, LaterPairs),
    add_pair(Value, Key, LaterPairs, Pairs).

add_pair(absent, _, Pairs, Pairs).
add_pair(given(Value), Key, Pairs, [Key - Value|Pairs]).

first_absent_key([], _, none).
first_absent_key([Key|Keys], Profile, FirstAbsent) :-
    key_value(Profile, Key, Value),
    first_absent_step(Value, Key, Keys, Profile, FirstAbsent).

first_absent_step(absent, Key, _, _, some(Key)).
first_absent_step(given(_), _, Keys, Profile, FirstAbsent) :-
    first_absent_key(Keys, Profile, FirstAbsent).

not_true_t(given(true), false).
not_true_t(given(false), true).
not_true_t(given(unsure), true).
not_true_t(absent, true).

unsure_t(given(unsure), true).
unsure_t(given(true), false).
unsure_t(given(false), false).
unsure_t(absent, false).

nonempty_t([], false).
nonempty_t([_|_], true).

scope_route(given(false), _, _, no_critical_or_important_function_supported, [cite(eu_reg_2022_2554_art_30_5)]) :-
    implements(eu_reg_2022_2554_art_30_5).
scope_route(absent, _, _, indeterminate([supports_critical_or_important_function]), []) :-
    implements(eu_reg_2022_2554_art_30_5).
scope_route(given(true), Profile, Steps, Result, Citations) :-
    implements(eu_reg_2022_2554_art_30_5),
    call(Steps, Profile, Result, Citations).
scope_route(given(unsure), Profile, Steps, Result, Citations) :-
    implements(eu_reg_2022_2554_art_30_5),
    call(Steps, Profile, StepResult, _StepCitations),
    unsure_scope(StepResult, Profile, Result, Citations).

unsure_scope(indeterminate(Keys), _, indeterminate(Keys), []).
unsure_scope(StepResult, Profile, Review, []) :-
    result_settles(StepResult),
    scope_review(Profile, Review).

scope_review(Profile, needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on(Pairs)])) :-
    profile_pairs(Profile, Pairs).

result_settles(required(_)).
result_settles(complete).
result_settles(incomplete).
result_settles(none_outstanding).
result_settles(outstanding(_)).
result_settles(permitted_termination_grounds(_)).
result_settles(cases_occurred(_)).
result_settles(no_case_occurred).
result_settles(needs_legal_review(_, _)).

condition_state(_, always, holds).
condition_state(Profile, when(Trigger), State) :-
    implements(eu_reg_2025_532_art_3_1),
    key_value(Profile, Trigger, Value),
    trigger_state(Value, State).

trigger_state(given(true), holds).
trigger_state(given(false), fails).
trigger_state(absent, open).

duty_records(Profile, Records) :-
    findall(duty_record(Duty, Key, Condition, State, Value, Citations), duty_record_of(Profile, Duty, Key, Condition, State, Value, Citations), Records).

duty_record_of(Profile, Duty, Key, Condition, State, Value, Citations) :-
    duty(Duty, Key, Condition, Citations, _),
    condition_state(Profile, Condition, State),
    key_value(Profile, Key, Value).

record_fails_t(duty_record(_, _, _, State, Value, _), Truth) :-
    implements(eu_reg_2025_532_art_3_1),
    fails_t(State, Value, Truth).

fails_t(holds, given(false), true).
fails_t(holds, given(true), false).
fails_t(holds, given(unsure), false).
fails_t(holds, absent, false).
fails_t(fails, _, false).
fails_t(open, _, false).

record_open_not_true_t(duty_record(_, _, _, State, Value, _), Truth) :-
    open_not_true_t(State, Value, Truth).

open_not_true_t(fails, _, false).
open_not_true_t(holds, Value, Truth) :-
    not_true_t(Value, Truth).
open_not_true_t(open, Value, Truth) :-
    not_true_t(Value, Truth).

record_open_unsure_t(duty_record(_, _, _, State, Value, _), Truth) :-
    open_unsure_t(State, Value, Truth).

open_unsure_t(fails, _, false).
open_unsure_t(holds, Value, Truth) :-
    unsure_t(Value, Truth).
open_unsure_t(open, Value, Truth) :-
    unsure_t(Value, Truth).

record_duty(duty_record(Duty, _, _, _, _, _), Duty).

record_citations(duty_record(_, _, _, _, _, Citations), Citations).

record_referral(duty_record(_, Key, _, _, _, [Referral|_]), Profile, needs_legal_review(open_textured(Key, Referral), [inputs_relied_on(Pairs)])) :-
    profile_pairs(Profile, Pairs).

first_record_referral([Record|_], Profile, Review) :-
    record_referral(Record, Profile, Review).

governed_values(Trigger, Records, Values) :-
    findall(Value, member(duty_record(_, _, when(Trigger), _, Value, _), Records), Values).

absent_candidates(Profile, Records, Candidates) :-
    trigger_keys(Triggers),
    trigger_candidates(Triggers, Profile, Records, TriggerCandidates),
    duty_key_candidates(Records, DutyCandidates),
    append(TriggerCandidates, DutyCandidates, Candidates).

trigger_candidates([], _, _, []).
trigger_candidates([Trigger|Triggers], Profile, Records, Candidates) :-
    key_value(Profile, Trigger, Value),
    governed_values(Trigger, Records, Values),
    trigger_candidate(Value, Trigger, Values, Candidate),
    trigger_candidates(Triggers, Profile, Records, LaterCandidates),
    add_candidate(Candidate, LaterCandidates, Candidates).

trigger_candidate(given(_), _, _, none).
trigger_candidate(absent, Trigger, Values, Candidate) :-
    implements(eu_reg_2025_532_art_3_1),
    tfilter(not_true_t, Values, NotTrueValues),
    nonempty_t(NotTrueValues, SomeNotTrue),
    memberd_t(given(false), Values, SomeFalse),
    trigger_candidate_of(SomeNotTrue, SomeFalse, Trigger, Candidate).

trigger_candidate_of(false, _, _, none).
trigger_candidate_of(true, true, Trigger, candidate(Trigger, alone)).
trigger_candidate_of(true, false, Trigger, candidate(Trigger, not_alone)).

duty_key_candidates([], []).
duty_key_candidates([duty_record(_, Key, _, State, Value, _)|Records], Candidates) :-
    duty_key_candidate(State, Value, Key, Candidate),
    duty_key_candidates(Records, LaterCandidates),
    add_candidate(Candidate, LaterCandidates, Candidates).

duty_key_candidate(holds, absent, Key, candidate(Key, alone)).
duty_key_candidate(open, absent, Key, candidate(Key, not_alone)).
duty_key_candidate(holds, given(_), _, none).
duty_key_candidate(open, given(_), _, none).
duty_key_candidate(fails, _, _, none).

add_candidate(none, Candidates, Candidates).
add_candidate(candidate(Key, Alone), Candidates, [candidate(Key, Alone)|Candidates]).

candidate_alone_t(candidate(_, alone), true).
candidate_alone_t(candidate(_, not_alone), false).

named_candidate(Candidates, Key) :-
    tfilter(candidate_alone_t, Candidates, AloneCandidates),
    named_from(AloneCandidates, Candidates, Key).

named_from([candidate(Key, _)|_], _, Key).
named_from([], [candidate(Key, _)|_], Key).

ict_subcontracting_duties_required(Profile, input_problems([Problem|Problems]), []) :-
    dora_ict_subcontracting_rts_input_problems(Profile, [Problem|Problems]).
ict_subcontracting_duties_required(Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_30_5),
    dora_ict_subcontracting_rts_input_problems(Profile, []),
    key_value(Profile, supports_critical_or_important_function, ScopeValue),
    scope_route(ScopeValue, Profile, required_steps, Result, Citations).

required_steps(Profile, Result, Citations) :-
    implements(eu_reg_2025_532_art_1),
    trigger_keys(Triggers),
    first_absent_key(Triggers, Profile, FirstAbsent),
    required_after_triggers(FirstAbsent, Profile, Result, Citations).

required_after_triggers(some(Key), _, indeterminate([Key]), []).
required_after_triggers(none, Profile, required(Duties), Citations) :-
    implements(eu_reg_2025_532_art_3_1),
    findall(Duty, duty_applies(Profile, Duty), Duties),
    findall(Paragraph, paragraph_applies(Profile, Paragraph), Paragraphs),
    sort(Paragraphs, Citations).

duty_applies(Profile, Duty) :-
    duty(Duty, _, Condition, _, _),
    condition_state(Profile, Condition, holds).

paragraph_applies(Profile, Paragraph) :-
    duty(_, _, Condition, _, Paragraph),
    condition_state(Profile, Condition, holds).

ict_subcontracting_duties_complete(Profile, input_problems([Problem|Problems]), []) :-
    dora_ict_subcontracting_rts_input_problems(Profile, [Problem|Problems]).
ict_subcontracting_duties_complete(Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_30_5),
    dora_ict_subcontracting_rts_input_problems(Profile, []),
    key_value(Profile, supports_critical_or_important_function, ScopeValue),
    scope_route(ScopeValue, Profile, complete_steps, Result, Citations).

complete_steps(Profile, Result, Citations) :-
    implements(eu_reg_2025_532_art_3_1),
    duty_records(Profile, Records),
    tfilter(record_fails_t, Records, Failing),
    complete_after_failures(Failing, Profile, Records, Result, Citations).

complete_after_failures([_|_], _, _, incomplete, Citations) :-
    fixed_citations(Citations).
complete_after_failures([], Profile, Records, Result, Citations) :-
    tfilter(record_open_not_true_t, Records, Pending),
    complete_after_pending(Pending, Profile, Records, Result, Citations).

complete_after_pending([], _, _, complete, Citations) :-
    fixed_citations(Citations).
complete_after_pending([_|_], Profile, Records, Result, Citations) :-
    absent_candidates(Profile, Records, Candidates),
    complete_after_candidates(Candidates, Profile, Records, Result, Citations).

complete_after_candidates([Candidate|Candidates], _, _, indeterminate([Key]), []) :-
    named_candidate([Candidate|Candidates], Key).
complete_after_candidates([], Profile, Records, Review, []) :-
    tfilter(record_open_unsure_t, Records, Unsure),
    first_record_referral(Unsure, Profile, Review).

ict_subcontracting_duties_outstanding(Profile, input_problems([Problem|Problems]), []) :-
    dora_ict_subcontracting_rts_input_problems(Profile, [Problem|Problems]).
ict_subcontracting_duties_outstanding(Profile, Result, Citations) :-
    implements(eu_reg_2022_2554_art_30_5),
    dora_ict_subcontracting_rts_input_problems(Profile, []),
    key_value(Profile, supports_critical_or_important_function, ScopeValue),
    scope_route(ScopeValue, Profile, outstanding_steps, Result, Citations).

outstanding_steps(Profile, Result, Citations) :-
    implements(eu_reg_2025_532_art_3_1),
    duty_records(Profile, Records),
    absent_candidates(Profile, Records, Candidates),
    outstanding_after_candidates(Candidates, Profile, Records, Result, Citations).

outstanding_after_candidates([candidate(Key, _)|_], _, _, indeterminate([Key]), []).
outstanding_after_candidates([], Profile, Records, Result, Citations) :-
    tfilter(record_open_unsure_t, Records, Unsure),
    outstanding_after_unsure(Unsure, Profile, Records, Result, Citations).

outstanding_after_unsure([Record|_], Profile, _, Review, []) :-
    record_referral(Record, Profile, Review).
outstanding_after_unsure([], _, Records, Result, Citations) :-
    tfilter(record_fails_t, Records, Failing),
    outstanding_final(Failing, Result, Citations).

outstanding_final([], none_outstanding, Citations) :-
    fixed_citations(Citations).
outstanding_final([Record|Records], outstanding(Duties), Citations) :-
    implements(eu_reg_2025_532_art_3_1),
    maplist(record_duty, [Record|Records], Duties),
    maplist(record_citations, [Record|Records], CitationLists),
    append(CitationLists, AllCitations),
    sort(AllCitations, Citations).

ict_subcontracting_termination_grounds(Profile, input_problems([Problem|Problems]), []) :-
    dora_ict_subcontracting_rts_input_problems(Profile, [Problem|Problems]).
ict_subcontracting_termination_grounds(Profile, Result, Citations) :-
    implements(eu_reg_2025_532_art_6),
    dora_ict_subcontracting_rts_input_problems(Profile, []),
    key_value(Profile, supports_critical_or_important_function, ScopeValue),
    scope_route(ScopeValue, Profile, grounds_steps, Result, Citations).

grounds_steps(_Profile, permitted_termination_grounds(Grounds), Citations) :-
    implements(eu_reg_2025_532_art_6),
    findall(Ground, ground(Ground, _, _), Grounds),
    article_6_citations(Citations).

ict_subcontracting_termination_cases_occurred(Profile, input_problems([Problem|Problems]), []) :-
    dora_ict_subcontracting_rts_input_problems(Profile, [Problem|Problems]).
ict_subcontracting_termination_cases_occurred(Profile, Result, Citations) :-
    implements(eu_reg_2025_532_art_6),
    dora_ict_subcontracting_rts_input_problems(Profile, []),
    key_value(Profile, supports_critical_or_important_function, ScopeValue),
    scope_route(ScopeValue, Profile, cases_steps, Result, Citations).

cases_steps(Profile, Result, Citations) :-
    implements(eu_reg_2025_532_art_6),
    findall(ground_record(Ground, Citation, Keys, State), ground_record_of(Profile, Ground, Citation, Keys, State), Records),
    tfilter(ground_open_t, Records, OpenRecords),
    cases_after_open(OpenRecords, Profile, Records, Result, Citations).

ground_record_of(Profile, Ground, Citation, Keys, State) :-
    ground(Ground, Citation, Needs),
    maplist(need_key, Needs, Keys),
    ground_state(Profile, Needs, State).

need_key(need(Key, _), Key).

ground_state(Profile, Needs, State) :-
    implements(eu_reg_2025_532_art_6),
    maplist(need_status(Profile), Needs, Statuses),
    memberd_t(contradicted, Statuses, SomeContradicted),
    memberd_t(pending, Statuses, SomePending),
    state_of(SomeContradicted, SomePending, State).

need_status(Profile, need(Key, Wanted), Status) :-
    key_value(Profile, Key, Value),
    value_status(Value, Wanted, Status).

value_status(absent, _, pending).
value_status(given(unsure), _, pending).
value_status(given(true), true, matched).
value_status(given(false), false, matched).
value_status(given(true), false, contradicted).
value_status(given(false), true, contradicted).

state_of(true, _, ruled_out).
state_of(false, true, open).
state_of(false, false, holds).

ground_open_t(ground_record(_, _, _, open), true).
ground_open_t(ground_record(_, _, _, holds), false).
ground_open_t(ground_record(_, _, _, ruled_out), false).

ground_holds_t(ground_record(_, _, _, holds), true).
ground_holds_t(ground_record(_, _, _, open), false).
ground_holds_t(ground_record(_, _, _, ruled_out), false).

ground_record_ground(ground_record(Ground, _, _, _), Ground).

ground_record_citation(ground_record(_, Citation, _, _), Citation).

ground_record_keys(ground_record(_, _, Keys, _), Keys).

cases_after_open([], _, Records, Result, Citations) :-
    tfilter(ground_holds_t, Records, Holding),
    cases_final(Holding, Result, Citations).
cases_after_open([OpenRecord|OpenRecords], Profile, _, Result, Citations) :-
    maplist(ground_record_keys, [OpenRecord|OpenRecords], KeyLists),
    append(KeyLists, OpenKeys),
    record_keys(RecordKeys),
    first_absent_open_key(RecordKeys, OpenKeys, Profile, FirstAbsent),
    cases_after_absent(FirstAbsent, Profile, Result, Citations).

first_absent_open_key([], _, _, none).
first_absent_open_key([Key|Keys], OpenKeys, Profile, FirstAbsent) :-
    memberd_t(Key, OpenKeys, IsOpenKey),
    key_value(Profile, Key, Value),
    first_absent_open_step(IsOpenKey, Value, Key, Keys, OpenKeys, Profile, FirstAbsent).

first_absent_open_step(true, absent, Key, _, _, _, some(Key)).
first_absent_open_step(true, given(_), _, Keys, OpenKeys, Profile, FirstAbsent) :-
    first_absent_open_key(Keys, OpenKeys, Profile, FirstAbsent).
first_absent_open_step(false, _, _, Keys, OpenKeys, Profile, FirstAbsent) :-
    first_absent_open_key(Keys, OpenKeys, Profile, FirstAbsent).

cases_after_absent(some(Key), _, indeterminate([Key]), []).
cases_after_absent(none, Profile, needs_legal_review(open_textured(recorded_changes_are_material_changes_to_subcontracting_arrangements, cite(eu_reg_2025_532_art_6)), [inputs_relied_on(Pairs)]), []) :-
    implements(eu_reg_2025_532_art_6),
    profile_pairs(Profile, Pairs).

cases_final([], no_case_occurred, Citations) :-
    article_6_citations(Citations).
cases_final([Record|Records], cases_occurred(Grounds), [cite(eu_reg_2025_532_art_6)|GroundCitations]) :-
    implements(eu_reg_2025_532_art_6),
    maplist(ground_record_ground, [Record|Records], Grounds),
    maplist(ground_record_citation, [Record|Records], GroundCitations).

decide_dora_ict_subcontracting_rts(Profile, dora_ict_subcontracting_rts_verdict(Status, Citations)) :-
    ict_subcontracting_duties_complete(Profile, Status, Citations).

dora_ict_subcontracting_rts_status(Profile, Status) :-
    decide_dora_ict_subcontracting_rts(Profile, dora_ict_subcontracting_rts_verdict(Status, _Citations)).

dora_ict_subcontracting_rts_checklist(Profile, Items) :-
    dora_ict_subcontracting_rts_input_problems(Profile, []),
    key_value(Profile, supports_critical_or_important_function, ScopeValue),
    checklist_for_scope(ScopeValue, Profile, Items).

checklist_for_scope(given(false), _, Items) :-
    implements(eu_reg_2022_2554_art_30_5),
    findall(item(Duty, inapplicable, Citations), duty(Duty, _, _, Citations, _), Items).
checklist_for_scope(given(true), Profile, Items) :-
    checklist_items(Profile, Items).
checklist_for_scope(given(unsure), Profile, Items) :-
    checklist_items(Profile, Items).
checklist_for_scope(absent, Profile, Items) :-
    checklist_items(Profile, Items).

checklist_items(Profile, Items) :-
    duty_records(Profile, Records),
    maplist(record_item, Records, Items).

record_item(duty_record(Duty, Key, Condition, State, Value, Citations), item(Duty, Status, Citations)) :-
    item_status(State, Value, Key, Condition, Status).

item_status(fails, _, _, _, inapplicable).
item_status(holds, given(true), _, _, met).
item_status(holds, given(false), Key, _, unmet(Key)).
item_status(holds, given(unsure), Key, _, unknown([Key])).
item_status(holds, absent, Key, _, unknown([Key])).
item_status(open, given(true), _, _, met).
item_status(open, given(false), _, when(Trigger), unknown([Trigger])).
item_status(open, given(unsure), _, when(Trigger), unknown([Trigger])).
item_status(open, absent, _, when(Trigger), unknown([Trigger])).

dora_ict_subcontracting_rts_decision_resolvable(Profile) :-
    decide_dora_ict_subcontracting_rts(Profile, _Verdict).

sample_profile_triggers_false([attribute(supports_critical_or_important_function, true), attribute(financial_entity_is_responsible_parent_undertaking, false), attribute(subcontracting_of_critical_or_important_function_services_permitted, false), attribute(provider_subcontracts_critical_or_important_function_services, false), attribute(contract_changes_needed_to_comply_with_subcontracting_standards, false), attribute(financial_entity_considers_material_changes_exceed_risk_tolerance, false)]).

test(scope_false_settles_required) :-
    ict_subcontracting_duties_required([attribute(supports_critical_or_important_function, false)], Result, Citations),
    Result == no_critical_or_important_function_supported,
    Citations == [cite(eu_reg_2022_2554_art_30_5)].
test(scope_absent_is_named_first) :-
    ict_subcontracting_duties_complete([], Result, Citations),
    Result == indeterminate([supports_critical_or_important_function]),
    Citations == [].
test(required_lists_the_three_unconditional_duties_once) :-
    sample_profile_triggers_false(Profile),
    findall(Result, ict_subcontracting_duties_required(Profile, Result, _), Results),
    Results == [required([size_risk_profile_and_complexity_taken_into_account, decision_on_permission_to_subcontract, eligible_services_and_conditions_identified])].
test(required_names_the_first_absent_trigger) :-
    ict_subcontracting_duties_required([attribute(supports_critical_or_important_function, true)], Result, _),
    Result == indeterminate([financial_entity_is_responsible_parent_undertaking]).
test(complete_when_the_unconditional_duties_are_performed) :-
    sample_profile_triggers_false(Base),
    append(Base, [attribute(financial_entity_takes_into_account_size_risk_profile_and_complexity, true), attribute(permission_to_subcontract_decided_before_entering_into_arrangement, true), attribute(contract_identifies_services_eligible_for_subcontracting_and_conditions, true)], Profile),
    findall(Result, ict_subcontracting_duties_complete(Profile, Result, _), Results),
    Results == [complete].
test(a_failing_duty_is_incomplete_before_an_absent_key) :-
    sample_profile_triggers_false(Base),
    append(Base, [attribute(financial_entity_takes_into_account_size_risk_profile_and_complexity, false)], Profile),
    ict_subcontracting_duties_complete(Profile, Result, _),
    Result == incomplete.
test(outstanding_lists_the_failing_duty) :-
    sample_profile_triggers_false(Base),
    append(Base, [attribute(financial_entity_takes_into_account_size_risk_profile_and_complexity, false), attribute(permission_to_subcontract_decided_before_entering_into_arrangement, true), attribute(contract_identifies_services_eligible_for_subcontracting_and_conditions, true)], Profile),
    ict_subcontracting_duties_outstanding(Profile, Result, Citations),
    Result == outstanding([size_risk_profile_and_complexity_taken_into_account]),
    Citations == [cite(eu_reg_2025_532_art_1)].
test(complete_puts_triggers_behind_an_applying_duty_key) :-
    ict_subcontracting_duties_complete([attribute(supports_critical_or_important_function, true)], Result, _),
    Result == indeterminate([financial_entity_takes_into_account_size_risk_profile_and_complexity]).
test(outstanding_names_the_first_trigger) :-
    ict_subcontracting_duties_outstanding([attribute(supports_critical_or_important_function, true)], Result, _),
    Result == indeterminate([financial_entity_is_responsible_parent_undertaking]).
test(an_unsure_duty_key_is_referred) :-
    sample_profile_triggers_false(Base),
    append(Base, [attribute(financial_entity_takes_into_account_size_risk_profile_and_complexity, unsure), attribute(permission_to_subcontract_decided_before_entering_into_arrangement, true), attribute(contract_identifies_services_eligible_for_subcontracting_and_conditions, true)], Profile),
    ict_subcontracting_duties_complete(Profile, Result, Citations),
    Result = needs_legal_review(open_textured(financial_entity_takes_into_account_size_risk_profile_and_complexity, cite(eu_reg_2025_532_art_1)), [inputs_relied_on(_)]),
    Citations == [].
test(an_unsure_scope_is_referred_once_nothing_is_missing) :-
    Profile = [attribute(supports_critical_or_important_function, unsure), attribute(financial_entity_is_responsible_parent_undertaking, false), attribute(subcontracting_of_critical_or_important_function_services_permitted, false), attribute(provider_subcontracts_critical_or_important_function_services, false), attribute(contract_changes_needed_to_comply_with_subcontracting_standards, false), attribute(financial_entity_considers_material_changes_exceed_risk_tolerance, false)],
    ict_subcontracting_duties_required(Profile, Result, _),
    Result = needs_legal_review(open_textured(supports_critical_or_important_function, cite(eu_reg_2022_2554_art_30_5)), [inputs_relied_on(_)]).
test(termination_grounds_lists_the_three_cases) :-
    ict_subcontracting_termination_grounds([attribute(supports_critical_or_important_function, true)], Result, _),
    Result == permitted_termination_grounds([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval, subcontracting_of_service_not_explicitly_permitted]).
test(point_a_occurred) :-
    Profile = [attribute(supports_critical_or_important_function, true), attribute(recorded_changes_are_material_changes_to_subcontracting_arrangements, true), attribute(provider_implemented_recorded_changes, true), attribute(financial_entity_objected_to_recorded_changes, true), attribute(financial_entity_requested_modifications_to_subcontracting_arrangements, true), attribute(recorded_changes_implemented_before_end_of_notice_period, false), attribute(provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted, false)],
    findall(Result, ict_subcontracting_termination_cases_occurred(Profile, Result, _), Results),
    Results == [cases_occurred([material_changes_implemented_despite_objection])].
test(no_case_when_nothing_was_implemented) :-
    Profile = [attribute(supports_critical_or_important_function, true), attribute(provider_implemented_recorded_changes, false), attribute(provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted, false)],
    ict_subcontracting_termination_cases_occurred(Profile, Result, _),
    Result == no_case_occurred.
test(cases_name_the_first_absent_key_of_an_open_ground) :-
    Profile = [attribute(supports_critical_or_important_function, true), attribute(recorded_changes_are_material_changes_to_subcontracting_arrangements, true), attribute(provider_implemented_recorded_changes, true)],
    ict_subcontracting_termination_cases_occurred(Profile, Result, _),
    Result == indeterminate([financial_entity_objected_to_recorded_changes]).
test(a_key_of_another_order_is_an_input_problem) :-
    ict_subcontracting_duties_required([attribute(dora_entity_type, bank)], Result, Citations),
    Result == input_problems([unknown_key(dora_entity_type)]),
    Citations == [].

test(scope_false_is_not_complete, fail) :-
    ict_subcontracting_duties_complete([attribute(supports_critical_or_important_function, false)], complete, _).
