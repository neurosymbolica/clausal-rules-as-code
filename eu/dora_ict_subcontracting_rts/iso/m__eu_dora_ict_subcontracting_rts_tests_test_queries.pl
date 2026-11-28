% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_subcontracting_rts_queries, [dora_ict_subcontracting_rts_profile_keys/1, dora_ict_subcontracting_rts_what_if/4, dora_ict_subcontracting_rts_eligibility/3, dora_ict_subcontracting_rts_compliance_check/3, complete/0, unsure/0]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_profile_for/2]).

eligibility_of(Subject, Verdict, Checklist) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    dora_ict_subcontracting_rts_eligibility(Profile, Verdict, Checklist).

item_is_cited(item(_, _, [cite(_)|_])).

test(profile_keys_are_the_contract_keys) :-
    dora_ict_subcontracting_rts_profile_keys(ProfileKeys),
    ProfileKeys == [supports_critical_or_important_function, financial_entity_is_responsible_parent_undertaking, subcontracting_of_critical_or_important_function_services_permitted, provider_subcontracts_critical_or_important_function_services, contract_changes_needed_to_comply_with_subcontracting_standards, financial_entity_considers_material_changes_exceed_risk_tolerance, financial_entity_takes_into_account_size_risk_profile_and_complexity, parent_ensures_subcontracting_conditions_implemented_consistently_across_group, permission_to_subcontract_decided_before_entering_into_arrangement, assessed_provider_due_diligence_selects_and_assesses_subcontractors, assessed_provider_identifies_and_informs_on_all_subcontractors, assessed_provider_subcontracts_enable_entity_compliance, assessed_subcontractor_grants_same_access_and_inspection_rights, assessed_provider_able_to_monitor_ict_risks_of_subcontractors, assessed_entity_able_to_monitor_ict_risks_of_subcontracted_service, assessed_impact_of_possible_subcontractor_failure, assessed_risks_of_location_of_potential_subcontractors, assessed_ict_concentration_risks_at_entity_level, assessed_obstacles_to_audit_inspection_and_access_rights, risk_assessment_of_points_f_to_j_periodically_carried_out, contract_identifies_services_eligible_for_subcontracting_and_conditions, contract_specifies_provider_responsible_for_subcontracted_services, contract_specifies_provider_monitors_all_subcontracted_services, contract_specifies_provider_monitoring_and_reporting_obligations, contract_specifies_provider_assesses_subcontractor_location_risks, contract_specifies_location_of_data_processed_or_stored_by_subcontractor, contract_specifies_provider_sets_subcontractor_monitoring_and_reporting_obligations, contract_specifies_provider_ensures_continuity_throughout_chain, contract_specifies_subcontracts_contain_contingency_plans_and_service_levels, contract_specifies_subcontracts_specify_ict_security_standards, contract_specifies_subcontractor_grants_access_inspection_and_audit_rights, contract_specifies_provider_notifies_material_subcontracting_changes, contract_specifies_financial_entity_right_to_terminate, contract_changes_implemented_in_timely_manner, planned_implementation_timeline_documented, contract_provides_information_on_intended_material_changes_well_in_time, contract_contains_reasonable_notice_period_to_approve_or_object, provider_informed_that_changes_exceed_risk_tolerance, changes_objected_to_and_modifications_requested].
test(the_root_atoms_are_served) :-
    complete,
    unsure.
test(the_result_constructors_build_as_data) :-
    Result = required([periodic_risk_assessment]),
    Result = required(Duties),
    Duties == [periodic_risk_assessment],
    Missing = indeterminate([supports_critical_or_important_function]),
    Missing = indeterminate([Key]),
    Key == supports_critical_or_important_function.
test(full_profile_is_eligible_with_eleven_cited_items) :-
    eligibility_of(full_all_performed, eligible, Checklist),
    length(Checklist, 11),
    maplist(item_is_cited, Checklist).
test(minimal_profile_is_eligible_with_the_ten_conditions_inapplicable) :-
    eligibility_of(minimal_all_performed, eligible, Checklist),
    member(item(decision_on_permission_to_subcontract, met, [cite(eu_reg_2025_532_art_3_1)]), Checklist),
    member(item(ict_concentration_risks, inapplicable, [cite(eu_reg_2025_532_art_3_1_i), cite(eu_reg_2025_532_art_3_1)]), Checklist).
test(an_unmet_condition_is_ineligible_and_cited) :-
    eligibility_of(permitted_true_due_diligence_false, ineligible, Checklist),
    member(item(provider_due_diligence_on_subcontractors, unmet(not_performed), [cite(eu_reg_2025_532_art_3_1_a), cite(eu_reg_2025_532_art_3_1)]), Checklist).
test(an_out_of_scope_arrangement_is_eligible) :-
    eligibility_of(scope_false, eligible, [item(critical_or_important_function_scope, inapplicable, [cite(eu_reg_2022_2554_art_30_5)])]).
test(an_absent_scope_is_indeterminate) :-
    eligibility_of(scope_absent, indeterminate, _).
test(an_unsure_decision_is_indeterminate) :-
    eligibility_of(duty_unsure, indeterminate, Checklist),
    member(item(decision_on_permission_to_subcontract, unknown([permission_to_subcontract_decided_before_entering_into_arrangement]), _), Checklist).
test(a_badly_formed_profile_is_indeterminate_with_its_problems) :-
    eligibility_of(bad_input, indeterminate, [item(profile, unmet(input_problems([_|_])), [])]).
test(eligibility_answers_once) :-
    dora_ict_subcontracting_rts_profile_for(trigger_named_when_governed_key_false, Profile),
    findall(Verdict, dora_ict_subcontracting_rts_eligibility(Profile, Verdict, _), Verdicts),
    Verdicts == [indeterminate].
test(entering_is_permitted_when_every_condition_is_assessed) :-
    dora_ict_subcontracting_rts_profile_for(full_all_performed, Profile),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, permitted).
test(entering_is_prohibited_when_a_condition_is_not_assessed) :-
    dora_ict_subcontracting_rts_profile_for(permitted_true_due_diligence_false, Profile),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, prohibited).
test(entering_is_undetermined_while_the_scope_is_absent) :-
    dora_ict_subcontracting_rts_profile_for(scope_absent, Profile),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, undetermined).
test(a_badly_formed_profile_is_refused_by_the_compliance_check) :-
    dora_ict_subcontracting_rts_profile_for(unknown_key_only, Profile),
    dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, input_problems([unknown_key(dora_entity_type)])).
test(the_compliance_check_answers_once) :-
    dora_ict_subcontracting_rts_profile_for(full_all_performed, Profile),
    findall(Verdict, dora_ict_subcontracting_rts_compliance_check(Profile, enter_into_contractual_arrangement, Verdict), Verdicts),
    Verdicts == [permitted].
test(what_if_a_duty_is_not_performed) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, financial_entity_takes_into_account_size_risk_profile_and_complexity, false, incomplete).
test(what_if_the_scope_is_brought_into_play) :-
    dora_ict_subcontracting_rts_profile_for(scope_false, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, supports_critical_or_important_function, true, complete).
test(what_if_an_absent_key_is_added) :-
    dora_ict_subcontracting_rts_profile_for(always_duty_absent, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, financial_entity_takes_into_account_size_risk_profile_and_complexity, true, indeterminate([permission_to_subcontract_decided_before_entering_into_arrangement])).
test(what_if_the_permission_trigger_turns_true) :-
    dora_ict_subcontracting_rts_profile_for(permitted_false_due_diligence_false, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, subcontracting_of_critical_or_important_function_services_permitted, true, incomplete).
test(what_if_on_a_badly_formed_profile_reports_its_problems) :-
    dora_ict_subcontracting_rts_profile_for(unknown_key_only, Profile),
    dora_ict_subcontracting_rts_what_if(Profile, supports_critical_or_important_function, true, input_problems([unknown_key(dora_entity_type)])).
test(what_if_answers_once) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, Profile),
    findall(Status, dora_ict_subcontracting_rts_what_if(Profile, supports_critical_or_important_function, false, Status), Statuses),
    Statuses == [no_critical_or_important_function_supported].

test(an_unsure_decision_is_not_eligible, fail) :-
    eligibility_of(duty_unsure, eligible, _).

cp_test_names([profile_keys_are_the_contract_keys, the_root_atoms_are_served, the_result_constructors_build_as_data, full_profile_is_eligible_with_eleven_cited_items, minimal_profile_is_eligible_with_the_ten_conditions_inapplicable, an_unmet_condition_is_ineligible_and_cited, an_out_of_scope_arrangement_is_eligible, an_absent_scope_is_indeterminate, an_unsure_decision_is_indeterminate, a_badly_formed_profile_is_indeterminate_with_its_problems, eligibility_answers_once, entering_is_permitted_when_every_condition_is_assessed, entering_is_prohibited_when_a_condition_is_not_assessed, entering_is_undetermined_while_the_scope_is_absent, a_badly_formed_profile_is_refused_by_the_compliance_check, the_compliance_check_answers_once, what_if_a_duty_is_not_performed, what_if_the_scope_is_brought_into_play, what_if_an_absent_key_is_added, what_if_the_permission_trigger_turns_true, what_if_on_a_badly_formed_profile_reports_its_problems, what_if_answers_once]).
cp_test_fail_names([an_unsure_decision_is_not_eligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
