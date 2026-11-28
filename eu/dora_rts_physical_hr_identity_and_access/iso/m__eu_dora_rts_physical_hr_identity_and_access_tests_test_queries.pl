% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_queries, [dora_rts_physical_hr_identity_and_access_profile_keys/1, dora_rts_physical_hr_identity_and_access_what_if/4, complete/0, incomplete/0, none_outstanding/0, simplified_framework_entity/0, required/1, indeterminate/1, open_textured/2, input_problems/1]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_complete/3, decide_dora_rts_physical_hr_identity_and_access/2, dora_rts_physical_hr_identity_and_access_status/2, dora_rts_physical_hr_identity_and_access_checklist/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_physical_hr_identity_and_access_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, physical_and_environmental_security_policy_specified_documented_and_implemented, physical_security_policy_designed_in_light_of_threat_landscape_classification_and_risk_profile, physical_security_policy_refers_to_section_on_physical_access_controls, physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, physical_security_policy_contains_measures_securing_ict_assets_within_and_outside_premises, physical_security_policy_contains_measures_of_appropriate_maintenance, physical_security_policy_contains_clear_desk_policy_for_papers, physical_security_policy_contains_clear_screen_policy_for_information_processing_facilities, physical_security_policy_contains_measures_protecting_unattended_ict_assets, human_resource_policy_identifies_and_assigns_ict_security_responsibilities, human_resource_policy_requires_staff_to_be_informed_of_and_adhere_to_ict_security_policies, human_resource_policy_requires_staff_to_be_aware_of_reporting_channels, human_resource_policy_requires_staff_to_return_assets_upon_termination_of_employment, identity_management_policies_and_procedures_developed_documented_and_implemented, identity_management_assigns_unique_identity_corresponding_to_unique_user_account, identity_management_contains_lifecycle_management_process_for_identities_and_accounts, records_of_all_identity_assignments_maintained_and_kept, automated_solutions_for_lifecycle_identity_management_deployed_where_feasible_and_appropriate, access_control_policy_developed_documented_and_implemented, access_control_policy_assigns_access_rights_on_need_to_know_need_to_use_and_least_privilege, access_control_policy_contains_segregation_of_duties, access_control_policy_contains_provision_on_user_accountability, access_control_policy_contains_provision_on_restrictions_of_access_to_ict_assets, account_management_procedures_assign_roles_for_granting_reviewing_and_revoking_access_rights, account_management_procedures_assign_privileged_emergency_and_administrator_access_on_need_to_use_or_ad_hoc_basis, account_management_procedures_withdraw_access_rights_without_undue_delay, account_management_procedures_update_access_rights_where_necessary_and_at_the_required_intervals, access_control_policy_uses_authentication_methods_commensurate_to_classification_and_risk_profile, access_control_policy_uses_strong_authentication_methods_where_required, physical_access_controls_identify_and_log_persons_authorised_to_access_premises, physical_access_rights_to_critical_ict_assets_granted_to_authorised_persons_only, physical_access_to_premises_data_centres_and_sensitive_areas_monitored, physical_access_rights_reviewed_and_unnecessary_rights_promptly_revoked, retention_period_for_the_purposes_of_point_e_i_established, dedicated_accounts_used_for_administrative_tasks_where_possible, automated_solutions_for_privileged_access_management_deployed_where_feasible_and_appropriate].
test(input_check_is_reexported) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []).
test(input_check_reports_through_the_query_layer) :-
    dora_rts_physical_hr_identity_and_access_profile_for(unknown_key_given, Profile),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, [unknown_key(turnover_band)]).
test(eligibility_status_complete) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, complete).
test(eligibility_status_for_the_gate) :-
    dora_rts_physical_hr_identity_and_access_profile_for(article_16_1_entity, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, simplified_framework_entity).
test(compliance_check_incomplete_with_the_fixed_citations) :-
    dora_rts_physical_hr_identity_and_access_profile_for(article_21_closing_duties_failed, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, incomplete, Citations),
    length(Citations, 6).
test(compliance_check_facade_matches_the_query) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, Result, Citations),
    decide_dora_rts_physical_hr_identity_and_access(Profile, dora_rts_physical_hr_identity_and_access_verdict(Result, Citations)).
test(justification_has_one_cited_item_per_duty) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, Items),
    length(Items, 36),
    member(item(clear_screen_policy, met, cite(eu_reg_2024_1774_art_18_2_e_ii)), Items).
test(justification_marks_the_failed_duty) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, Items),
    member(item(protection_of_premises_data_centres_and_sensitive_areas, unmet(_), cite(eu_reg_2024_1774_art_18_2_b)), Items).
test(what_if_the_gate_is_true) :-
    dora_rts_physical_hr_identity_and_access_profile_for(gate_absent, Profile),
    dora_rts_physical_hr_identity_and_access_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_the_gate_is_false) :-
    dora_rts_physical_hr_identity_and_access_profile_for(gate_absent, Profile),
    dora_rts_physical_hr_identity_and_access_what_if(Profile, financial_entity_is_article_16_1_entity, false, complete).
test(without_the_override_the_gate_is_asked) :-
    dora_rts_physical_hr_identity_and_access_profile_for(gate_absent, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, indeterminate([financial_entity_is_article_16_1_entity])).
test(result_atoms_are_served) :-
    complete,
    incomplete,
    none_outstanding,
    simplified_framework_entity.
test(constructors_accept_their_shapes) :-
    required([access_control_policy]),
    indeterminate([financial_entity_is_article_16_1_entity]),
    open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)),
    input_problems([unknown_key(turnover_band)]).

test(justification_refuses_a_malformed_profile, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(not_an_attribute_list, Profile),
    dora_rts_physical_hr_identity_and_access_checklist(Profile, _).
test(input_problems_is_never_empty, fail) :-
    input_problems([]).

cp_test_names([profile_keys_are_the_contract_keys, input_check_is_reexported, input_check_reports_through_the_query_layer, eligibility_status_complete, eligibility_status_for_the_gate, compliance_check_incomplete_with_the_fixed_citations, compliance_check_facade_matches_the_query, justification_has_one_cited_item_per_duty, justification_marks_the_failed_duty, what_if_the_gate_is_true, what_if_the_gate_is_false, without_the_override_the_gate_is_asked, result_atoms_are_served, constructors_accept_their_shapes]).
cp_test_fail_names([justification_refuses_a_malformed_profile, input_problems_is_never_empty]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
