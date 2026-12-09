% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_subcontracting_rts_queries, [dora_ict_subcontracting_rts_profile_keys/1, dora_ict_subcontracting_rts_what_if/4]).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [decide_dora_ict_subcontracting_rts/2, dora_ict_subcontracting_rts_status/2, dora_ict_subcontracting_rts_checklist/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_profile_for/2]).

item_inapplicable(item(_, inapplicable, _)).

test(profile_keys_are_the_contract_keys) :-
    dora_ict_subcontracting_rts_profile_keys(ProfileKeys),
    ProfileKeys == [supports_critical_or_important_function, financial_entity_is_responsible_parent_undertaking, subcontracting_of_critical_or_important_function_services_permitted, provider_subcontracts_critical_or_important_function_services, contract_changes_needed_to_comply_with_subcontracting_standards, financial_entity_considers_material_changes_exceed_risk_tolerance, financial_entity_takes_into_account_size_risk_profile_and_complexity, parent_ensures_subcontracting_conditions_implemented_consistently_across_group, permission_to_subcontract_decided_before_entering_into_arrangement, assessed_provider_due_diligence_selects_and_assesses_subcontractors, assessed_provider_identifies_and_informs_on_all_subcontractors, assessed_provider_subcontracts_enable_entity_compliance, assessed_subcontractor_grants_same_access_and_inspection_rights, assessed_provider_able_to_monitor_ict_risks_of_subcontractors, assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service, assessed_impact_of_possible_subcontractor_failure, assessed_risks_of_location_of_potential_subcontractors, assessed_ict_concentration_risks_at_entity_level, assessed_obstacles_to_audit_inspection_and_access_rights, risk_assessment_of_points_f_to_j_periodically_carried_out, contract_identifies_services_eligible_for_subcontracting_and_conditions, contract_specifies_provider_responsible_for_subcontracted_services, contract_specifies_provider_monitors_all_subcontracted_services, contract_specifies_provider_monitoring_and_reporting_obligations, contract_specifies_provider_assesses_subcontractor_location_risks, contract_specifies_location_of_data_processed_or_stored_by_subcontractor, contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations, contract_specifies_provider_ensures_continuity_throughout_chain, contract_specifies_subcontracts_contain_contingency_plans_and_service_levels, contract_specifies_subcontracts_specify_ict_security_standards, contract_specifies_subcontractor_grants_access_inspection_and_audit_rights, contract_specifies_provider_notifies_material_subcontracting_changes, contract_specifies_financial_entity_right_to_terminate, contract_changes_implemented_in_timely_manner, planned_implementation_timeline_documented, contract_provides_information_on_intended_material_changes_well_in_time, contract_contains_reasonable_notice_period_to_approve_or_object, provider_informed_that_changes_exceed_risk_tolerance, changes_objected_to_and_modifications_requested, recorded_changes_are_material_changes_to_subcontracting_arrangements, provider_implemented_recorded_changes, financial_entity_objected_to_recorded_changes, financial_entity_requested_modifications_to_subcontracting_arrangements, recorded_changes_implemented_before_end_of_notice_period, financial_entity_approved_recorded_changes, provider_subcontracts_critical_or_important_function_service_not_explicitly_permitted].
test(what_if_performing_the_failed_duty_makes_it_complete) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_size_not_taken_into_account, Profile),
    findall(Status, dora_ict_subcontracting_rts_what_if(Profile, financial_entity_takes_into_account_size_risk_profile_and_complexity, true, Status), Statuses),
    Statuses == [complete].
test(what_if_leaving_the_duty_failed_stays_incomplete) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_size_not_taken_into_account, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, financial_entity_takes_into_account_size_risk_profile_and_complexity, false, incomplete).
test(what_if_the_scope_were_false) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_size_not_taken_into_account, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, supports_critical_or_important_function, false, no_critical_or_important_function_supported).
test(what_if_a_trigger_were_unsure_is_refused) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, subcontracting_of_critical_or_important_function_services_permitted, unsure, Status),
    Status == input_problems([wrong_type(subcontracting_of_critical_or_important_function_services_permitted)]).
test(what_if_replaces_a_repeated_key) :-
    dora_ict_subcontracting_rts_profile_for(trigger_given_twice, Profile),
    findall(Status, dora_ict_subcontracting_rts_what_if(Profile, subcontracting_of_critical_or_important_function_services_permitted, false, Status), Statuses),
    Statuses == [complete].
test(what_if_a_trigger_turned_true_asks_for_its_duties) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, financial_entity_is_responsible_parent_undertaking, true, Status),
    Status == indeterminate([parent_ensures_subcontracting_conditions_implemented_consistently_across_group]).
test(the_verdict_is_the_complete_answer) :-
    dora_ict_subcontracting_rts_profile_for(full_arrangement_objection_not_made, Profile),
    decide_dora_ict_subcontracting_rts(Profile, dora_ict_subcontracting_rts_verdict(incomplete, [_|_])),
    dora_ict_subcontracting_rts_status(Profile, incomplete).
test(the_checklist_has_one_cited_item_per_duty) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_size_not_taken_into_account, Profile),
    dora_ict_subcontracting_rts_checklist(Profile, Items),
    length(Items, 33),
    member(item(size_risk_profile_and_complexity_taken_into_account, unmet(financial_entity_takes_into_account_size_risk_profile_and_complexity), [cite(eu_reg_2025_532_art_1)]), Items),
    member(item(decision_on_permission_to_subcontract, met, [cite(eu_reg_2025_532_art_3_1)]), Items),
    member(item(group_consistency_of_subcontracting_conditions, inapplicable, [cite(eu_reg_2025_532_art_2)]), Items).
test(the_checklist_marks_every_duty_inapplicable_out_of_scope) :-
    dora_ict_subcontracting_rts_profile_for(arrangement_supports_no_critical_function, Profile),
    dora_ict_subcontracting_rts_checklist(Profile, Items),
    length(Items, 33),
    maplist(item_inapplicable, Items).

test(what_if_leaving_the_duty_failed_is_not_complete, fail) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_size_not_taken_into_account, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, financial_entity_takes_into_account_size_risk_profile_and_complexity, false, complete).
test(the_checklist_marks_nothing_unmet_when_performed, fail) :-
    dora_ict_subcontracting_rts_profile_for(minimal_arrangement_all_duties_performed, Profile),
    dora_ict_subcontracting_rts_checklist(Profile, Items),
    member(item(_, unmet(_), _), Items).

cp_test_names([profile_keys_are_the_contract_keys, what_if_performing_the_failed_duty_makes_it_complete, what_if_leaving_the_duty_failed_stays_incomplete, what_if_the_scope_were_false, what_if_a_trigger_were_unsure_is_refused, what_if_replaces_a_repeated_key, what_if_a_trigger_turned_true_asks_for_its_duties, the_verdict_is_the_complete_answer, the_checklist_has_one_cited_item_per_duty, the_checklist_marks_every_duty_inapplicable_out_of_scope]).
cp_test_fail_names([what_if_leaving_the_duty_failed_is_not_complete, the_checklist_marks_nothing_unmet_when_performed]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
