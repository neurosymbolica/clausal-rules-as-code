% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_projects_and_development_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_projects_and_development_queries, [dora_rts_projects_and_development_profile_keys/1, dora_rts_projects_and_development_what_if/4]).
:- use_module(m__eu_dora_rts_projects_and_development_dora_rts_projects_and_development, [dora_rts_projects_and_development_status/2, dora_rts_projects_and_development_checklist/2]).
:- use_module(m__eu_dora_rts_projects_and_development_fixtures, [dora_rts_projects_and_development_profile_for/2]).

subject_profile(Subject, Profile) :-
    dora_rts_projects_and_development_profile_for(Subject, Profile).

non_empty([_|_]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_projects_and_development_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, dora_entity_type, has_ict_systems_developed_or_managed_outside_ict_function, ict_project_management_policy_developed_documented_and_implemented, project_policy_specifies_elements_for_effective_management_of_ict_projects, project_policy_contains_ict_project_objectives, project_policy_contains_ict_project_governance_with_roles_and_responsibilities, project_policy_contains_ict_project_planning_timeframe_and_steps, project_policy_contains_ict_project_risk_assessment, project_policy_contains_relevant_milestones, project_policy_contains_change_management_requirements, project_policy_contains_testing_of_all_requirements_and_approval_process, project_policy_ensures_information_and_expertise_from_impacted_business_areas, project_policy_provides_reporting_of_projects_to_management_body, project_reporting_individual_or_aggregated_by_importance_and_size, project_reporting_periodic_and_event_driven_where_necessary, ict_systems_acquisition_development_and_maintenance_policy_developed_documented_and_implemented, acquisition_policy_identifies_security_practices_and_methodologies, acquisition_policy_requires_identification_of_technical_specifications, acquisition_policy_requires_identification_and_approval_of_ict_security_requirements, acquisition_policy_specifies_measures_against_alteration_and_manipulation, ict_systems_testing_and_approval_procedure_developed_documented_and_implemented, testing_commensurate_to_criticality_and_designed_to_verify_adequacy, central_counterparty_involves_listed_parties_in_testing, central_securities_depository_involves_listed_parties_in_testing, procedure_contains_static_and_dynamic_source_code_reviews, procedure_contains_security_testing_of_internet_exposed_systems, source_code_vulnerabilities_and_anomalies_identified_and_analysed, action_plan_adopted_for_source_code_vulnerabilities_and_anomalies, implementation_of_action_plan_monitored, procedure_contains_security_testing_of_software_packages_by_integration_phase, non_production_environments_store_only_anonymised_pseudonymised_or_randomised_data, integrity_and_confidentiality_of_non_production_data_protected, procedure_contains_controls_protecting_source_code_integrity, proprietary_and_third_party_source_code_analysed_and_tested_before_deployment, paragraphs_1_to_8_applied_to_systems_outside_ict_function].
test(eligibility_status_of_the_complete_baseline) :-
    subject_profile(complete_credit_institution, Profile),
    findall(Status, dora_rts_projects_and_development_status(Profile, Status), Statuses),
    Statuses == [complete].
test(eligibility_status_of_a_referral) :-
    subject_profile(milestones_unsure, Profile),
    dora_rts_projects_and_development_status(Profile, needs_legal_review).
test(eligibility_status_of_an_unstated_gate) :-
    subject_profile(gate_not_stated, Profile),
    dora_rts_projects_and_development_status(Profile, indeterminate).
test(eligibility_status_of_a_bad_profile) :-
    subject_profile(unknown_key_given, Profile),
    dora_rts_projects_and_development_status(Profile, input_problems).
test(justification_checklist_cites_every_item) :-
    subject_profile(complete_credit_institution, Profile),
    dora_rts_projects_and_development_checklist(Profile, Items),
    length(Items, 34),
    findall(Citations, member(item(_, _, Citations), Items), CitationLists),
    maplist(non_empty, CitationLists).
test(justification_checklist_marks_the_unmet_duty) :-
    subject_profile(credit_institution_action_plan_not_adopted, Profile),
    dora_rts_projects_and_development_checklist(Profile, Items),
    member(item(action_plan_for_vulnerabilities, unmet(not_performed), [cite(eu_reg_2024_1774_art_16_3_b)]), Items).
test(justification_checklist_marks_a_failed_condition_inapplicable) :-
    subject_profile(complete_credit_institution, Profile),
    dora_rts_projects_and_development_checklist(Profile, Items),
    member(item(central_counterparty_parties_in_testing, inapplicable, [cite(eu_reg_2024_1774_art_16_2)]), Items).
test(justification_checklist_meets_the_gate) :-
    subject_profile(complete_credit_institution, Profile),
    dora_rts_projects_and_development_checklist(Profile, [item(not_simplified_framework_entity, met, [cite(eu_reg_2022_2554_art_16_1)])|_]).
test(compliance_check_adopting_the_action_plan_completes_the_duties) :-
    subject_profile(credit_institution_action_plan_not_adopted, Profile),
    findall(Result, dora_rts_projects_and_development_what_if(Profile, action_plan_adopted_for_source_code_vulnerabilities_and_anomalies, true, Result), Results),
    Results == [complete].
test(compliance_check_dropping_source_code_controls_is_incomplete) :-
    subject_profile(complete_credit_institution, Profile),
    dora_rts_projects_and_development_what_if(Profile, procedure_contains_controls_protecting_source_code_integrity, false, incomplete).
test(what_if_becoming_a_central_counterparty_without_involvement_is_incomplete) :-
    subject_profile(credit_institution_counterparty_key_false, Profile),
    dora_rts_projects_and_development_what_if(Profile, dora_entity_type, central_counterparty, incomplete).
test(what_if_user_systems_appear_without_coverage_is_incomplete) :-
    subject_profile(no_user_systems_coverage_key_false, Profile),
    dora_rts_projects_and_development_what_if(Profile, has_ict_systems_developed_or_managed_outside_ict_function, true, incomplete).
test(what_if_the_gate_turns_true_is_simplified) :-
    subject_profile(credit_institution_action_plan_not_adopted, Profile),
    dora_rts_projects_and_development_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_repairs_a_duplicate_key) :-
    subject_profile(entity_type_given_twice, Profile),
    dora_rts_projects_and_development_what_if(Profile, dora_entity_type, credit_institution, complete).

test(compliance_check_dropping_source_code_controls_is_not_complete, fail) :-
    subject_profile(complete_credit_institution, Profile),
    dora_rts_projects_and_development_what_if(Profile, procedure_contains_controls_protecting_source_code_integrity, false, complete).

cp_test_names([profile_keys_are_the_contract_keys, eligibility_status_of_the_complete_baseline, eligibility_status_of_a_referral, eligibility_status_of_an_unstated_gate, eligibility_status_of_a_bad_profile, justification_checklist_cites_every_item, justification_checklist_marks_the_unmet_duty, justification_checklist_marks_a_failed_condition_inapplicable, justification_checklist_meets_the_gate, compliance_check_adopting_the_action_plan_completes_the_duties, compliance_check_dropping_source_code_controls_is_incomplete, what_if_becoming_a_central_counterparty_without_involvement_is_incomplete, what_if_user_systems_appear_without_coverage_is_incomplete, what_if_the_gate_turns_true_is_simplified, what_if_repairs_a_duplicate_key]).
cp_test_fail_names([compliance_check_dropping_source_code_controls_is_not_complete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
