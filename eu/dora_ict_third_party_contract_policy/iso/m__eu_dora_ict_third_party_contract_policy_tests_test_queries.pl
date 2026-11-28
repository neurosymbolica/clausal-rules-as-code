% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_third_party_contract_policy_queries, [dora_ict_third_party_contract_policy_profile_keys/1, dora_ict_third_party_contract_policy_what_if/4, dora_ict_third_party_contract_policy_eligibility/3, dora_ict_third_party_contract_policy_compliance_check/3, complete/0, incomplete/0, none_outstanding/0, policy_not_required/0, unsure/0, reporting_frequency/0, financial_entity_is_microenterprise/0]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_fixtures, [dora_ict_third_party_contract_policy_profile_for/2]).

cited_item(item(_Duty, _Status, cite(_CitationKey))).

test(profile_keys_are_the_contract_keys) :-
    dora_ict_third_party_contract_policy_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, financial_entity_is_responsible_parent_undertaking, strategy_on_ict_third_party_risk_adopted_and_regularly_reviewed, strategy_includes_policy_on_ict_services_supporting_critical_or_important_functions, strategy_applies_on_individual_and_where_relevant_consolidated_basis, management_body_regularly_reviews_risks_of_contractual_arrangements, policy_takes_into_account_size_risk_profile_and_complexity, policy_implemented_consistently_and_adequate_across_group, management_body_reviews_policy_at_least_yearly_and_updates_it, policy_changes_implemented_in_timely_manner, planned_implementation_timeline_documented, policy_establishes_or_refers_to_methodology_for_services_supporting_critical_or_important_functions, policy_specifies_when_assessment_is_conducted_and_reviewed, policy_assigns_internal_responsibilities_for_contractual_arrangements, policy_ensures_skills_experience_and_knowledge_to_oversee_arrangements, policy_requires_assessment_of_provider_sufficient_resources, policy_identifies_senior_management_role_responsible_for_monitoring, policy_specifies_cooperation_with_control_functions, policy_sets_out_reporting_lines_to_management_body, policy_sets_out_reporting_frequency, policy_ensures_arrangements_consistent_with_ict_risk_management_framework, policy_ensures_arrangements_consistent_with_information_security_policy, policy_ensures_arrangements_consistent_with_ict_business_continuity_policy, policy_ensures_arrangements_consistent_with_incident_reporting_requirements, policy_requires_independent_review_and_inclusion_in_audit_plan, policy_specifies_arrangements_do_not_relieve_obligations_and_responsibilities, policy_specifies_arrangements_do_not_prevent_supervision_or_contravene_restrictions, policy_specifies_arrangements_require_provider_cooperation_with_competent_authorities, policy_specifies_arrangements_require_effective_access_to_data_and_premises, policy_specifies_lifecycle_requirements_on_management_body_responsibilities, policy_specifies_lifecycle_requirements_on_planning_of_contractual_arrangements, policy_specifies_lifecycle_requirements_on_involvement_of_business_units_and_internal_controls, policy_specifies_lifecycle_requirements_on_implementation_monitoring_and_management, policy_specifies_lifecycle_requirements_on_documentation_and_record_keeping, policy_specifies_lifecycle_requirements_on_exit_strategies_and_termination_processes].
test(what_if_a_duty_false_is_incomplete) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    findall(Status, dora_ict_third_party_contract_policy_what_if(Profile, policy_sets_out_reporting_frequency, false, Status), [incomplete]).
test(what_if_the_duty_restored_is_complete) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_not_performed, Profile),
    dora_ict_third_party_contract_policy_what_if(Profile, policy_sets_out_reporting_frequency, true, complete).
test(what_if_microenterprise_is_policy_not_required) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_not_performed, Profile),
    dora_ict_third_party_contract_policy_what_if(Profile, financial_entity_is_microenterprise, true, policy_not_required).
test(what_if_parent_makes_group_duty_count) :-
    dora_ict_third_party_contract_policy_profile_for(group_duty_not_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_what_if(Profile, financial_entity_is_responsible_parent_undertaking, true, incomplete).
test(what_if_adds_an_absent_key) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_not_stated, Profile),
    dora_ict_third_party_contract_policy_what_if(Profile, policy_sets_out_reporting_frequency, true, complete).
test(what_if_unsure_is_referred) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_what_if(Profile, policy_sets_out_reporting_frequency, unsure, needs_legal_review).
test(what_if_keeps_input_problems) :-
    dora_ict_third_party_contract_policy_profile_for(unknown_key_given, Profile),
    dora_ict_third_party_contract_policy_what_if(Profile, dora_entity_type, bank, input_problems).
test(eligible_with_a_cited_row_per_duty) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    findall(Verdict, dora_ict_third_party_contract_policy_eligibility(Profile, Verdict, _), [eligible]),
    dora_ict_third_party_contract_policy_eligibility(Profile, eligible, Checklist),
    length(Checklist, 33),
    maplist(cited_item, Checklist).
test(justification_shows_the_failing_duty) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_not_performed, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, eligible, Checklist),
    member(item(reporting_frequency, unmet(not_performed), cite(eu_reg_2024_1773_art_3_5)), Checklist).
test(justification_marks_the_inapplicable_group_duty) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, eligible, Checklist),
    member(item(group_application_of_policy, inapplicable, cite(eu_reg_2024_1773_art_2)), Checklist).
test(exempt_is_ineligible_with_its_exemption_row) :-
    dora_ict_third_party_contract_policy_profile_for(exempt_microenterprise, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, ineligible, Checklist),
    Checklist == [item(exemption_of_article_28_2, met, cite(eu_reg_2022_2554_art_28_2))].
test(unstated_exemption_is_indeterminate) :-
    dora_ict_third_party_contract_policy_profile_for(nothing_stated, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, indeterminate, Checklist),
    Checklist == [item(exemption_of_article_28_2, unknown([financial_entity_is_article_16_1_entity]), cite(eu_reg_2022_2554_art_28_2))].
test(unstated_trigger_is_still_eligible) :-
    dora_ict_third_party_contract_policy_profile_for(parent_status_not_stated_group_duty_performed, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, eligible, _).
test(input_problems_are_indeterminate) :-
    dora_ict_third_party_contract_policy_profile_for(duty_key_given_twice, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, indeterminate, _).
test(unconditional_duty_is_obligatory_once) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    findall(Verdict, dora_ict_third_party_contract_policy_compliance_check(Profile, reporting_frequency, Verdict), [obligatory]).
test(exempt_entity_has_no_obligatory_duty) :-
    dora_ict_third_party_contract_policy_profile_for(exempt_article_16_1_entity, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, reporting_frequency, not_obligatory).
test(unstated_trigger_leaves_group_duty_undetermined) :-
    dora_ict_third_party_contract_policy_profile_for(parent_status_not_stated_group_duty_performed, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, group_application_of_policy, undetermined),
    dora_ict_third_party_contract_policy_compliance_check(Profile, reporting_frequency, obligatory).
test(unstated_exemption_leaves_every_duty_undetermined) :-
    dora_ict_third_party_contract_policy_profile_for(nothing_stated, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, strategy_on_ict_third_party_risk, undetermined).
test(compliance_enumerates_thirty_three_duties) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_parent_undertaking, Profile),
    findall(Duty, dora_ict_third_party_contract_policy_compliance_check(Profile, Duty, obligatory), Duties),
    length(Duties, 33).
test(result_atoms_are_served) :-
    complete,
    incomplete,
    none_outstanding,
    policy_not_required,
    unsure,
    reporting_frequency,
    financial_entity_is_microenterprise.

test(an_unknown_duty_is_not_checked, fail) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, register_of_information, _).

cp_test_names([profile_keys_are_the_contract_keys, what_if_a_duty_false_is_incomplete, what_if_the_duty_restored_is_complete, what_if_microenterprise_is_policy_not_required, what_if_parent_makes_group_duty_count, what_if_adds_an_absent_key, what_if_unsure_is_referred, what_if_keeps_input_problems, eligible_with_a_cited_row_per_duty, justification_shows_the_failing_duty, justification_marks_the_inapplicable_group_duty, exempt_is_ineligible_with_its_exemption_row, unstated_exemption_is_indeterminate, unstated_trigger_is_still_eligible, input_problems_are_indeterminate, unconditional_duty_is_obligatory_once, exempt_entity_has_no_obligatory_duty, unstated_trigger_leaves_group_duty_undetermined, unstated_exemption_leaves_every_duty_undetermined, compliance_enumerates_thirty_three_duties, result_atoms_are_served]).
cp_test_fail_names([an_unknown_duty_is_not_checked]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
