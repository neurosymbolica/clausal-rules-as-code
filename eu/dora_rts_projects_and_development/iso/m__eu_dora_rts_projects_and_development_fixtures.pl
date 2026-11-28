% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_projects_and_development_fixtures, [dora_rts_projects_and_development_subject/1, dora_rts_projects_and_development_profile_for/2, dora_rts_projects_and_development_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_projects_and_development_dora_rts_projects_and_development, [decide_dora_rts_projects_and_development/2]).

subject_changes(complete_credit_institution, []).
subject_changes(credit_institution_action_plan_not_adopted, [set(action_plan_adopted_for_source_code_vulnerabilities_and_anomalies, false)]).
subject_changes(simplified_framework_investment_firm, [set(financial_entity_is_article_16_1_entity, true), set(dora_entity_type, investment_firm)]).
subject_changes(gate_not_stated, [drop(financial_entity_is_article_16_1_entity)]).
subject_changes(central_counterparty_parties_not_involved, [set(dora_entity_type, central_counterparty), set(central_counterparty_involves_listed_parties_in_testing, false)]).
subject_changes(credit_institution_counterparty_key_false, [set(central_counterparty_involves_listed_parties_in_testing, false)]).
subject_changes(central_securities_depository_parties_not_involved, [set(dora_entity_type, central_securities_depository), set(central_securities_depository_involves_listed_parties_in_testing, false)]).
subject_changes(central_counterparty_depository_key_false, [set(dora_entity_type, central_counterparty), set(central_securities_depository_involves_listed_parties_in_testing, false)]).
subject_changes(user_systems_not_covered, [set(has_ict_systems_developed_or_managed_outside_ict_function, true), set(paragraphs_1_to_8_applied_to_systems_outside_ict_function, false)]).
subject_changes(no_user_systems_coverage_key_false, [set(paragraphs_1_to_8_applied_to_systems_outside_ict_function, false)]).
subject_changes(user_systems_trigger_not_stated, [drop(has_ict_systems_developed_or_managed_outside_ict_function), drop(paragraphs_1_to_8_applied_to_systems_outside_ict_function)]).
subject_changes(user_systems_trigger_not_stated_coverage_performed, [drop(has_ict_systems_developed_or_managed_outside_ict_function)]).
subject_changes(milestones_unsure, [set(project_policy_contains_relevant_milestones, unsure)]).
subject_changes(unknown_key_given, [add(colour, blue)]).
subject_changes(gate_given_unsure, [set(financial_entity_is_article_16_1_entity, unsure)]).
subject_changes(entity_type_given_twice, [add(dora_entity_type, central_counterparty)]).

dora_rts_projects_and_development_subject(Subject) :-
    subject_changes(Subject, _).

dora_rts_projects_and_development_profile_for(Subject, Profile) :-
    subject_changes(Subject, Changes),
    baseline_profile(Baseline),
    apply_changes(Changes, Baseline, Profile).

baseline_profile([attribute(financial_entity_is_article_16_1_entity, false), attribute(dora_entity_type, credit_institution), attribute(has_ict_systems_developed_or_managed_outside_ict_function, false), attribute(ict_project_management_policy_developed_documented_and_implemented, true), attribute(project_policy_specifies_elements_for_effective_management_of_ict_projects, true), attribute(project_policy_contains_ict_project_objectives, true), attribute(project_policy_contains_ict_project_governance_with_roles_and_responsibilities, true), attribute(project_policy_contains_ict_project_planning_timeframe_and_steps, true), attribute(project_policy_contains_ict_project_risk_assessment, true), attribute(project_policy_contains_relevant_milestones, true), attribute(project_policy_contains_change_management_requirements, true), attribute(project_policy_contains_testing_of_all_requirements_and_approval_process, true), attribute(project_policy_ensures_information_and_expertise_from_impacted_business_areas, true), attribute(project_policy_provides_reporting_of_projects_to_management_body, true), attribute(project_reporting_individual_or_aggregated_by_importance_and_size, true), attribute(project_reporting_periodic_and_event_driven_where_necessary, true), attribute(ict_systems_acquisition_development_and_maintenance_policy_developed_documented_and_implemented, true), attribute(acquisition_policy_identifies_security_practices_and_methodologies, true), attribute(acquisition_policy_requires_identification_of_technical_specifications, true), attribute(acquisition_policy_requires_identification_and_approval_of_ict_security_requirements, true), attribute(acquisition_policy_specifies_measures_against_alteration_and_manipulation, true), attribute(ict_systems_testing_and_approval_procedure_developed_documented_and_implemented, true), attribute(testing_commensurate_to_criticality_and_designed_to_verify_adequacy, true), attribute(central_counterparty_involves_listed_parties_in_testing, true), attribute(central_securities_depository_involves_listed_parties_in_testing, true), attribute(procedure_contains_static_and_dynamic_source_code_reviews, true), attribute(procedure_contains_security_testing_of_internet_exposed_systems, true), attribute(source_code_vulnerabilities_and_anomalies_identified_and_analysed, true), attribute(action_plan_adopted_for_source_code_vulnerabilities_and_anomalies, true), attribute(implementation_of_action_plan_monitored, true), attribute(procedure_contains_security_testing_of_software_packages_by_integration_phase, true), attribute(non_production_environments_store_only_anonymised_pseudonymised_or_randomised_data, true), attribute(integrity_and_confidentiality_of_non_production_data_protected, true), attribute(procedure_contains_controls_protecting_source_code_integrity, true), attribute(proprietary_and_third_party_source_code_analysed_and_tested_before_deployment, true), attribute(paragraphs_1_to_8_applied_to_systems_outside_ict_function, true)]).

apply_changes([], Profile, Profile).
apply_changes([Change|Changes], Profile, Result) :-
    apply_change(Change, Profile, Next),
    apply_changes(Changes, Next, Result).

apply_change(set(Key, NewValue), Profile, Next) :-
    maplist(set_attribute(Key, NewValue), Profile, Next).
apply_change(drop(Key), Profile, Next) :-
    drop_key(Profile, Key, Next).
apply_change(add(Key, NewValue), Profile, Next) :-
    append(Profile, [attribute(Key, NewValue)], Next).

set_attribute(Key, NewValue, attribute(CurrentKey, _), attribute(CurrentKey, NewValue)) :-
    CurrentKey == Key.
set_attribute(Key, _, attribute(CurrentKey, OldValue), attribute(CurrentKey, OldValue)) :-
    CurrentKey \== Key.

drop_key([], _, []).
drop_key([attribute(CurrentKey, _)|Attributes], Key, KeptAttributes) :-
    CurrentKey == Key,
    drop_key(Attributes, Key, KeptAttributes).
drop_key([attribute(CurrentKey, Value)|Attributes], Key, [attribute(CurrentKey, Value)|KeptAttributes]) :-
    CurrentKey \== Key,
    drop_key(Attributes, Key, KeptAttributes).

dora_rts_projects_and_development_assess(Subject, Result) :-
    dora_rts_projects_and_development_profile_for(Subject, Profile),
    decide_dora_rts_projects_and_development(Profile, Result).
