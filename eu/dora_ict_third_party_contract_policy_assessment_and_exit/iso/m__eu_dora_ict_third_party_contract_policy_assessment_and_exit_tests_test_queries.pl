% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_queries, [dora_ict_third_party_contract_policy_assessment_and_exit_profile_keys/1, dora_ict_third_party_contract_policy_assessment_and_exit_what_if/4, dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check/3, dora_ict_third_party_contract_policy_assessment_and_exit_eligibility/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_dora_ict_third_party_contract_policy_assessment_and_exit, [dora_ict_third_party_contract_policy_assessment_and_exit_checklist/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_fixtures, [dora_ict_third_party_contract_policy_assessment_and_exit_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, ict_services_provided_by_intra_group_service_providers, policy_requires_business_needs_defined_before_arrangement, policy_requires_risk_assessment_before_arrangement, policy_sets_out_process_for_selecting_and_assessing_providers, policy_requires_assessment_of_provider_reputation_abilities_and_resources, policy_requires_assessment_of_provider_ability_to_monitor_technological_developments_and_security_practices, policy_requires_assessment_of_provider_use_of_ict_subcontractors, policy_requires_assessment_of_provider_third_country_location_and_its_risks, policy_requires_assessment_of_provider_consent_to_effective_audits, policy_requires_assessment_of_provider_ethical_and_socially_responsible_conduct, policy_specifies_required_level_of_assurance_on_provider_risk_management, policy_requires_due_diligence_to_assess_risk_mitigation_and_continuity_measures, policy_determines_due_diligence_process_and_assurance_elements, entity_ensures_appropriate_level_of_assurance_on_provider_performance, policy_specifies_measures_on_conflicts_of_interest_before_arrangements, policy_provides_for_ongoing_monitoring_of_conflicts_of_interest, policy_specifies_objective_decisions_on_intra_group_conditions, policy_specifies_written_form_and_article_30_elements, policy_includes_elements_on_article_1_1_a_requirements_and_other_law, policy_specifies_rights_to_access_inspect_audit_and_test, policy_requires_use_of_own_or_appointed_third_party_audit, policy_requires_use_of_pooled_audits_and_testing, policy_requires_use_of_third_party_certifications, policy_requires_use_of_provider_audit_reports, entity_does_not_rely_solely_on_certifications_or_audit_reports, policy_permits_certifications_and_audit_reports_only_under_conditions, policy_ensures_material_changes_in_dated_signed_written_document, policy_specifies_renewal_process, policy_requires_arrangements_to_specify_monitoring_measures_and_indicators, policy_specifies_measures_when_service_levels_not_met, policy_specifies_how_provider_performance_and_quality_are_assessed, policy_ensures_provider_reports, policy_ensures_performance_assessed_with_indicators_audits_and_reviews, policy_ensures_other_relevant_information_received, policy_ensures_notification_of_incidents, policy_ensures_independent_review_and_compliance_audits, policy_specifies_assessment_documented_and_used_to_update_risk_assessment, policy_establishes_measures_for_provider_shortcomings, policy_specifies_monitoring_of_measures_within_defined_timeframe, policy_requires_documented_exit_plan_for_each_arrangement, policy_requires_periodic_review_and_testing_of_exit_plan, exit_plan_takes_into_account_listed_circumstances, exit_plan_realistic_feasible_and_schedule_compatible].
test(what_if_a_duty_is_not_performed_gives_incomplete) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_without_intra_group, Profile),
    findall(Status, dora_ict_third_party_contract_policy_assessment_and_exit_what_if(Profile, policy_specifies_renewal_process, false, Status), Statuses),
    Statuses == [incomplete].
test(what_if_the_entity_is_a_microenterprise_gives_policy_not_required) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(renewal_process_not_performed, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_what_if(Profile, financial_entity_is_microenterprise, true, policy_not_required).
test(what_if_the_duty_is_performed_after_all_gives_complete) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(renewal_process_not_performed, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_what_if(Profile, policy_specifies_renewal_process, true, complete).
test(what_if_replaces_a_duplicated_key) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(malformed_profile, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_what_if(Profile, financial_entity_is_article_16_1_entity, true, input_problems([wrong_type(financial_entity_is_microenterprise), wrong_type(policy_specifies_renewal_process), unknown_key(dora_entity_type)])).
test(a_non_exempt_entity_must_adopt_the_policy) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_without_intra_group, Profile),
    findall(Verdict, dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, adopt_policy, Verdict), Verdicts),
    Verdicts == [required].
test(the_intra_group_duty_binds_under_the_trigger) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_with_intra_group, Profile),
    findall(Verdict, dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, objective_intra_group_conditions, Verdict), Verdicts),
    Verdicts == [required].
test(the_intra_group_duty_does_not_bind_without_the_trigger) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_without_intra_group, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, objective_intra_group_conditions, not_required).
test(an_absent_trigger_leaves_the_compliance_check_open) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(trigger_absent_all_performed, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, renewal_process, indeterminate([ict_services_provided_by_intra_group_service_providers])).
test(an_exempt_entity_is_bound_by_no_duty) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(exempt_article_16_1_entity, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, documented_exit_plan, not_required).
test(a_malformed_profile_gets_input_problems_from_the_compliance_check) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(no_profile_given, adopt_policy, input_problems([wrong_type(profile)])).
test(eligibility_complete) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_with_intra_group, Profile),
    findall(Decision, dora_ict_third_party_contract_policy_assessment_and_exit_eligibility(Profile, Decision), Decisions),
    Decisions == [complete].
test(eligibility_incomplete) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(renewal_process_not_performed, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_eligibility(Profile, incomplete).
test(eligibility_policy_not_required) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(exempt_microenterprise, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_eligibility(Profile, policy_not_required).
test(eligibility_undetermined_for_an_unsure_duty) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(unsure_exit_plan_circumstances, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_eligibility(Profile, undetermined).
test(eligibility_input_problems) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(microenterprise_unsure_is_wrong_type, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_eligibility(Profile, input_problems([wrong_type(financial_entity_is_microenterprise)])).
test(the_checklist_cites_every_item) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(several_outstanding, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_checklist(Profile, Items),
    length(Items, 42),
    maplist(cited_item, Items).
test(the_checklist_marks_the_failing_duties) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(several_outstanding, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_checklist(Profile, Items),
    member(item(provider_reports, unmet(duty_not_performed), cite(eu_reg_2024_1773_art_9_2_a)), Items),
    member(item(objective_intra_group_conditions, unmet(duty_not_performed), cite(eu_reg_2024_1773_art_7_2)), Items).
test(the_checklist_of_an_exempt_entity_is_inapplicable) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(exempt_microenterprise, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_checklist(Profile, Items),
    member(item(renewal_process, inapplicable, cite(eu_reg_2024_1773_art_8_4)), Items).

test(the_intra_group_duty_without_the_trigger_is_not_required, fail) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_without_intra_group, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_compliance_check(Profile, objective_intra_group_conditions, required).

cited_item(item(_, _, cite(_))).

cp_test_names([profile_keys_are_the_contract_keys, what_if_a_duty_is_not_performed_gives_incomplete, what_if_the_entity_is_a_microenterprise_gives_policy_not_required, what_if_the_duty_is_performed_after_all_gives_complete, what_if_replaces_a_duplicated_key, a_non_exempt_entity_must_adopt_the_policy, the_intra_group_duty_binds_under_the_trigger, the_intra_group_duty_does_not_bind_without_the_trigger, an_absent_trigger_leaves_the_compliance_check_open, an_exempt_entity_is_bound_by_no_duty, a_malformed_profile_gets_input_problems_from_the_compliance_check, eligibility_complete, eligibility_incomplete, eligibility_policy_not_required, eligibility_undetermined_for_an_unsure_duty, eligibility_input_problems, the_checklist_cites_every_item, the_checklist_marks_the_failing_duties, the_checklist_of_an_exempt_entity_is_inapplicable]).
cp_test_fail_names([the_intra_group_duty_without_the_trigger_is_not_required]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
