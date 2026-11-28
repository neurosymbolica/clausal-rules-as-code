% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_fixtures, [dora_ict_third_party_contract_policy_subject/1, dora_ict_third_party_contract_policy_profile_for/2, dora_ict_third_party_contract_policy_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_third_party_contract_policy_dora_ict_third_party_contract_policy, [decide_dora_ict_third_party_contract_policy/2]).

dora_ict_third_party_contract_policy_subject(all_duties_performed_not_parent).
dora_ict_third_party_contract_policy_subject(one_duty_not_performed).
dora_ict_third_party_contract_policy_subject(all_duties_performed_parent_undertaking).
dora_ict_third_party_contract_policy_subject(group_duty_not_performed_parent_undertaking).
dora_ict_third_party_contract_policy_subject(group_duty_not_performed_not_parent).
dora_ict_third_party_contract_policy_subject(exempt_microenterprise).
dora_ict_third_party_contract_policy_subject(exempt_article_16_1_entity).
dora_ict_third_party_contract_policy_subject(nothing_stated).
dora_ict_third_party_contract_policy_subject(microenterprise_not_stated).
dora_ict_third_party_contract_policy_subject(one_duty_not_stated).
dora_ict_third_party_contract_policy_subject(parent_status_not_stated_group_duty_not_performed).
dora_ict_third_party_contract_policy_subject(parent_status_not_stated_group_duty_performed).
dora_ict_third_party_contract_policy_subject(one_duty_unsure).
dora_ict_third_party_contract_policy_subject(unknown_key_given).
dora_ict_third_party_contract_policy_subject(fact_key_given_unsure).
dora_ict_third_party_contract_policy_subject(duty_key_given_twice).

dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile) :-
    performed_profile(false, Profile).
dora_ict_third_party_contract_policy_profile_for(one_duty_not_performed, Profile) :-
    performed_profile(false, BaseProfile),
    with_value(BaseProfile, policy_sets_out_reporting_frequency, false, Profile).
dora_ict_third_party_contract_policy_profile_for(all_duties_performed_parent_undertaking, Profile) :-
    performed_profile(true, Profile).
dora_ict_third_party_contract_policy_profile_for(group_duty_not_performed_parent_undertaking, Profile) :-
    performed_profile(true, BaseProfile),
    with_value(BaseProfile, policy_implemented_consistently_and_adequate_across_group, false, Profile).
dora_ict_third_party_contract_policy_profile_for(group_duty_not_performed_not_parent, Profile) :-
    performed_profile(false, BaseProfile),
    with_value(BaseProfile, policy_implemented_consistently_and_adequate_across_group, false, Profile).
dora_ict_third_party_contract_policy_profile_for(exempt_microenterprise, Profile) :-
    performed_profile(false, BaseProfile),
    with_value(BaseProfile, financial_entity_is_microenterprise, true, Profile).
dora_ict_third_party_contract_policy_profile_for(exempt_article_16_1_entity, Profile) :-
    performed_profile(false, BaseProfile),
    with_value(BaseProfile, financial_entity_is_article_16_1_entity, true, Profile).
dora_ict_third_party_contract_policy_profile_for(nothing_stated, []).
dora_ict_third_party_contract_policy_profile_for(microenterprise_not_stated, [attribute(financial_entity_is_article_16_1_entity, false)]).
dora_ict_third_party_contract_policy_profile_for(one_duty_not_stated, Profile) :-
    performed_profile(false, BaseProfile),
    without_key(BaseProfile, policy_sets_out_reporting_frequency, Profile).
dora_ict_third_party_contract_policy_profile_for(parent_status_not_stated_group_duty_not_performed, Profile) :-
    performed_profile(false, BaseProfile),
    without_key(BaseProfile, financial_entity_is_responsible_parent_undertaking, NoTriggerProfile),
    with_value(NoTriggerProfile, policy_implemented_consistently_and_adequate_across_group, false, Profile).
dora_ict_third_party_contract_policy_profile_for(parent_status_not_stated_group_duty_performed, Profile) :-
    performed_profile(false, BaseProfile),
    without_key(BaseProfile, financial_entity_is_responsible_parent_undertaking, Profile).
dora_ict_third_party_contract_policy_profile_for(one_duty_unsure, Profile) :-
    performed_profile(false, BaseProfile),
    with_value(BaseProfile, policy_requires_assessment_of_provider_sufficient_resources, unsure, Profile).
dora_ict_third_party_contract_policy_profile_for(unknown_key_given, Profile) :-
    performed_profile(false, BaseProfile),
    append(BaseProfile, [attribute(dora_entity_type, bank)], Profile).
dora_ict_third_party_contract_policy_profile_for(fact_key_given_unsure, Profile) :-
    performed_profile(false, BaseProfile),
    with_value(BaseProfile, financial_entity_is_microenterprise, unsure, Profile).
dora_ict_third_party_contract_policy_profile_for(duty_key_given_twice, Profile) :-
    performed_profile(false, BaseProfile),
    append(BaseProfile, [attribute(policy_sets_out_reporting_frequency, false)], Profile).

performed_profile(TriggerValue, Profile) :-
    Profile = [attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false), attribute(financial_entity_is_responsible_parent_undertaking, TriggerValue), attribute(strategy_on_ict_third_party_risk_adopted_and_regularly_reviewed, true), attribute(strategy_includes_policy_on_ict_services_supporting_critical_or_important_functions, true), attribute(strategy_applies_on_individual_and_where_relevant_consolidated_basis, true), attribute(management_body_regularly_reviews_risks_of_contractual_arrangements, true), attribute(policy_takes_into_account_size_risk_profile_and_complexity, true), attribute(policy_implemented_consistently_and_adequate_across_group, true), attribute(management_body_reviews_policy_at_least_yearly_and_updates_it, true), attribute(policy_changes_implemented_in_timely_manner, true), attribute(planned_implementation_timeline_documented, true), attribute(policy_establishes_or_refers_to_methodology_for_services_supporting_critical_or_important_functions, true), attribute(policy_specifies_when_assessment_is_conducted_and_reviewed, true), attribute(policy_assigns_internal_responsibilities_for_contractual_arrangements, true), attribute(policy_ensures_skills_experience_and_knowledge_to_oversee_arrangements, true), attribute(policy_requires_assessment_of_provider_sufficient_resources, true), attribute(policy_identifies_senior_management_role_responsible_for_monitoring, true), attribute(policy_specifies_cooperation_with_control_functions, true), attribute(policy_sets_out_reporting_lines_to_management_body, true), attribute(policy_sets_out_reporting_frequency, true), attribute(policy_ensures_arrangements_consistent_with_ict_risk_management_framework, true), attribute(policy_ensures_arrangements_consistent_with_information_security_policy, true), attribute(policy_ensures_arrangements_consistent_with_ict_business_continuity_policy, true), attribute(policy_ensures_arrangements_consistent_with_incident_reporting_requirements, true), attribute(policy_requires_independent_review_and_inclusion_in_audit_plan, true), attribute(policy_specifies_arrangements_do_not_relieve_obligations_and_responsibilities, true), attribute(policy_specifies_arrangements_do_not_prevent_supervision_or_contravene_restrictions, true), attribute(policy_specifies_arrangements_require_provider_cooperation_with_competent_authorities, true), attribute(policy_specifies_arrangements_require_effective_access_to_data_and_premises, true), attribute(policy_specifies_lifecycle_requirements_on_management_body_responsibilities, true), attribute(policy_specifies_lifecycle_requirements_on_planning_of_contractual_arrangements, true), attribute(policy_specifies_lifecycle_requirements_on_involvement_of_business_units_and_internal_controls, true), attribute(policy_specifies_lifecycle_requirements_on_implementation_monitoring_and_management, true), attribute(policy_specifies_lifecycle_requirements_on_documentation_and_record_keeping, true), attribute(policy_specifies_lifecycle_requirements_on_exit_strategies_and_termination_processes, true)].

with_value(Profile, ProfileKey, NewValue, NewProfile) :-
    maplist(replace_value(ProfileKey, NewValue), Profile, NewProfile).

replace_value(ProfileKey, NewValue, attribute(ProfileKey, _), attribute(ProfileKey, NewValue)).
replace_value(ProfileKey, _, attribute(OtherKey, OldValue), attribute(OtherKey, OldValue)) :-
    dif(ProfileKey, OtherKey).

without_key(Profile, ProfileKey, NewProfile) :-
    findall(attribute(OtherKey, OtherValue), (member(attribute(OtherKey, OtherValue), Profile), dif(OtherKey, ProfileKey)), NewProfile).

dora_ict_third_party_contract_policy_assess(Subject, Result) :-
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile),
    decide_dora_ict_third_party_contract_policy(Profile, Result).
