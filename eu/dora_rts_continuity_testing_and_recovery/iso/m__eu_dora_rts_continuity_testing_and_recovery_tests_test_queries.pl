% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_testing_and_recovery_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_queries, [dora_rts_continuity_testing_and_recovery_profile_keys/1, dora_rts_continuity_testing_and_recovery_what_if/4, dora_rts_continuity_testing_and_recovery_compliance_check/3, unsure/0, central_counterparty/0, central_securities_depository/0]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_kernel, [dora_rts_continuity_testing_and_recovery_input_problems/2]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_fixtures, [dora_rts_continuity_testing_and_recovery_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_continuity_testing_and_recovery_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, financial_entity_is_microenterprise, dora_entity_type, financial_entity_uses_ict_services_of_ict_third_party_service_providers, continuity_testing_takes_into_account_business_impact_analysis_and_ict_risk_assessment, continuity_testing_assesses_continuity_of_critical_or_important_functions, continuity_testing_based_on_scenarios_including_severe_but_plausible_scenarios, continuity_testing_contains_testing_of_ict_services_of_ict_third_party_service_providers, continuity_testing_contains_switchover_scenarios, continuity_testing_challenges_assumptions_of_business_continuity_plans, continuity_testing_contains_procedures_to_verify_ability_to_respond, continuity_testing_involves_clearing_members_external_providers_and_interdependent_institutions, continuity_testing_involves_users_utilities_market_infrastructures_and_interdependent_institutions, continuity_test_results_documented, continuity_test_deficiencies_analysed_addressed_and_reported_to_management_body, response_and_recovery_plans_take_into_account_business_impact_analysis, response_and_recovery_plans_specify_activation_and_deactivation_conditions_and_exceptions, response_and_recovery_plans_describe_actions_for_ict_systems_and_services_supporting_critical_or_important_functions, response_and_recovery_plans_designed_to_meet_recovery_objectives, response_and_recovery_plans_documented_available_and_accessible_with_roles_and_responsibilities, response_and_recovery_plans_provide_short_term_and_long_term_recovery_options, response_and_recovery_plans_lay_down_objectives_and_conditions_of_successful_execution, response_and_recovery_plans_identify_relevant_scenarios, response_and_recovery_plans_develop_scenarios_on_current_threat_information_and_lessons_learned, listed_disruption_scenarios_duly_taken_into_account, response_and_recovery_plans_consider_alternative_options_where_primary_recovery_measures_may_not_be_feasible, continuity_measures_for_ict_third_party_service_provider_failures_considered_and_implemented].
test(the_reexported_input_check_names_an_unbound_key_as_given) :-
    dora_rts_continuity_testing_and_recovery_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(Found)],
    Found == UnboundKey.
test(the_reexported_input_check_reports_an_unbound_value_as_wrong_type) :-
    dora_rts_continuity_testing_and_recovery_input_problems([attribute(dora_entity_type, _UnboundValue)], Problems),
    Problems == [wrong_type(dora_entity_type)].
test(the_root_atoms_are_served) :-
    unsure,
    central_counterparty,
    central_securities_depository.
test(what_if_the_result_is_documented_completes_the_duties) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_test_results_not_documented, Profile),
    dora_rts_continuity_testing_and_recovery_what_if(Profile, continuity_test_results_documented, true, Status),
    Status == complete.
test(what_if_the_gate_turns_true_is_simplified) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_all_duties_performed, Profile),
    dora_rts_continuity_testing_and_recovery_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_with_an_ill_typed_value_is_an_input_problem) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_all_duties_performed, Profile),
    dora_rts_continuity_testing_and_recovery_what_if(Profile, continuity_test_results_documented, maybe, Status),
    Status == input_problems([wrong_type(continuity_test_results_documented)]).
test(omitting_the_central_counterparty_duty_of_a_central_counterparty_is_forbidden) :-
    dora_rts_continuity_testing_and_recovery_profile_for(central_counterparty_parties_not_involved, Profile),
    findall(Verdict, dora_rts_continuity_testing_and_recovery_compliance_check(Profile, omit_duty(involvement_of_central_counterparty_parties_in_testing), Verdict), Verdicts),
    Verdicts == [forbidden].
test(omitting_the_central_counterparty_duty_of_a_credit_institution_is_permitted) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_central_counterparty_key_false, Profile),
    dora_rts_continuity_testing_and_recovery_compliance_check(Profile, omit_duty(involvement_of_central_counterparty_parties_in_testing), permitted).
test(omitting_continuity_measures_with_the_trigger_absent_is_indeterminate) :-
    dora_rts_continuity_testing_and_recovery_profile_for(provider_use_absent_continuity_measures_false, Profile),
    dora_rts_continuity_testing_and_recovery_compliance_check(Profile, omit_duty(continuity_measures_for_ict_third_party_service_provider_failures), Verdict),
    Verdict == indeterminate([financial_entity_uses_ict_services_of_ict_third_party_service_providers]).
test(a_compliance_check_on_a_bad_profile_reports_the_problems) :-
    dora_rts_continuity_testing_and_recovery_profile_for(not_an_attribute_list, Profile),
    dora_rts_continuity_testing_and_recovery_compliance_check(Profile, omit_duty(documentation_of_test_results), Verdict),
    Verdict == input_problems([wrong_type(profile)]).

test(what_if_the_result_is_documented_is_not_incomplete, fail) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_test_results_not_documented, Profile),
    dora_rts_continuity_testing_and_recovery_what_if(Profile, continuity_test_results_documented, true, incomplete).
test(omitting_the_central_counterparty_duty_of_a_credit_institution_is_not_forbidden, fail) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_central_counterparty_key_false, Profile),
    dora_rts_continuity_testing_and_recovery_compliance_check(Profile, omit_duty(involvement_of_central_counterparty_parties_in_testing), forbidden).
test(an_action_on_an_unknown_duty_has_no_verdict, fail) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_all_duties_performed, Profile),
    dora_rts_continuity_testing_and_recovery_compliance_check(Profile, omit_duty(not_a_duty_of_this_order), _Verdict).

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_names_an_unbound_key_as_given, the_reexported_input_check_reports_an_unbound_value_as_wrong_type, the_root_atoms_are_served, what_if_the_result_is_documented_completes_the_duties, what_if_the_gate_turns_true_is_simplified, what_if_with_an_ill_typed_value_is_an_input_problem, omitting_the_central_counterparty_duty_of_a_central_counterparty_is_forbidden, omitting_the_central_counterparty_duty_of_a_credit_institution_is_permitted, omitting_continuity_measures_with_the_trigger_absent_is_indeterminate, a_compliance_check_on_a_bad_profile_reports_the_problems]).
cp_test_fail_names([what_if_the_result_is_documented_is_not_incomplete, omitting_the_central_counterparty_duty_of_a_credit_institution_is_not_forbidden, an_action_on_an_unknown_duty_has_no_verdict]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
