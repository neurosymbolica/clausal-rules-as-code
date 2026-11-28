% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_policy_components_queries, [dora_rts_continuity_policy_components_profile_keys/1, dora_rts_continuity_policy_components_what_if/4, dora_rts_continuity_policy_components_compliance_check/3, dora_rts_continuity_policy_components_eligibility/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [dora_rts_continuity_policy_components_checklist/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_continuity_policy_components_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, dora_entity_type, continuity_policy_describes_objectives, continuity_policy_describes_scope_including_limitations_and_exclusions, continuity_policy_describes_timeframe, continuity_policy_describes_activation_and_deactivation_criteria, continuity_policy_provides_for_governance_and_organisation, continuity_policy_provides_for_alignment_on_failure_scenarios, continuity_policy_provides_for_alignment_on_recovery_objectives, continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation, continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans, continuity_policy_provides_for_review_of_effectiveness, continuity_policy_aligned_to_communication_policy, continuity_policy_aligned_to_communication_and_crisis_communication_actions, central_counterparty_maximum_recovery_time_not_longer_than_two_hours, central_counterparty_policy_takes_into_account_external_links_and_interdependencies, central_counterparty_continuity_arrangements_based_on_disaster_scenarios, central_counterparty_identical_secondary_processing_site, central_counterparty_secondary_business_site, central_counterparty_need_for_additional_processing_sites_considered, central_counterparty_end_of_day_procedures_and_payments_completed, central_securities_depository_policy_takes_into_account_links_and_interdependencies, central_securities_depository_recovery_time_objective_not_longer_than_two_hours, trading_venue_trading_resumable_within_or_close_to_two_hours, trading_venue_data_loss_close_to_zero, crisis_communication_plans_in_place, communication_policies_for_internal_staff_and_external_stakeholders, staff_communication_policies_differentiate_between_staff, person_tasked_with_communication_strategy_and_public_and_media_function].
test(what_if_a_duty_turns_false_is_incomplete) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_complete, Profile),
    findall(Status, dora_rts_continuity_policy_components_what_if(Profile, crisis_communication_plans_in_place, false, Status), Statuses),
    Statuses == [incomplete].
test(what_if_the_gate_turns_true_is_simplified_framework) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_missing, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).
test(what_if_the_missing_duty_is_performed_is_complete) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_missing, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, crisis_communication_plans_in_place, true, complete).
test(what_if_keeps_input_problems) :-
    dora_rts_continuity_policy_components_profile_for(malformed_profile_subject, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, continuity_policy_describes_objectives, true, input_problems([_|_])).
test(omitting_an_applying_duty_is_forbidden) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_complete, Profile),
    findall(Verdict, dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(crisis_communication_plans), Verdict), Verdicts),
    Verdicts == [forbidden([cite(eu_reg_2022_2554_art_14_1)])].
test(omitting_a_duty_of_another_type_is_permitted) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_complete, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(trading_venue_data_loss), permitted([cite(eu_reg_2024_1774_art_24_4)])).
test(an_article_16_1_entity_may_omit_any_duty) :-
    dora_rts_continuity_policy_components_profile_for(simplified_framework_subject, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(communication_policies), permitted([cite(eu_reg_2022_2554_art_16_1)])).
test(the_gate_absent_leaves_omission_indeterminate) :-
    dora_rts_continuity_policy_components_profile_for(gate_absent_subject, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(communication_policies), indeterminate([financial_entity_is_article_16_1_entity])).
test(type_absent_always_duty_is_forbidden) :-
    dora_rts_continuity_policy_components_profile_for(type_absent_objectives_absent, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(description_of_continuity_policy_objectives), forbidden([cite(eu_reg_2024_1774_art_24_1_a_i), cite(eu_reg_2024_1774_art_24_1)])).
test(type_absent_type_duty_asks_the_type) :-
    dora_rts_continuity_policy_components_profile_for(type_absent_objectives_absent, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(central_counterparty_secondary_processing_site), indeterminate([dora_entity_type])).
test(eligibility_complete) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_complete, Profile),
    dora_rts_continuity_policy_components_eligibility(Profile, complete).
test(eligibility_incomplete) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_end_of_day_not_performed, Profile),
    dora_rts_continuity_policy_components_eligibility(Profile, incomplete).
test(eligibility_referral_is_indeterminate) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_data_loss_unsure, Profile),
    dora_rts_continuity_policy_components_eligibility(Profile, indeterminate).
test(every_checklist_item_carries_a_citation) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_complete, Profile),
    dora_rts_continuity_policy_components_checklist(Profile, Items),
    length(Items, 27),
    findall(DutyName, member(item(DutyName, _, [cite(_)|_]), Items), CitedDuties),
    length(CitedDuties, 27).

test(omitting_a_duty_of_another_type_is_not_forbidden, fail) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_complete, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, omit_duty(trading_venue_data_loss), forbidden(_)).
test(eligibility_referral_is_not_complete, fail) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_data_loss_unsure, Profile),
    dora_rts_continuity_policy_components_eligibility(Profile, complete).

cp_test_names([profile_keys_are_the_contract_keys, what_if_a_duty_turns_false_is_incomplete, what_if_the_gate_turns_true_is_simplified_framework, what_if_the_missing_duty_is_performed_is_complete, what_if_keeps_input_problems, omitting_an_applying_duty_is_forbidden, omitting_a_duty_of_another_type_is_permitted, an_article_16_1_entity_may_omit_any_duty, the_gate_absent_leaves_omission_indeterminate, type_absent_always_duty_is_forbidden, type_absent_type_duty_asks_the_type, eligibility_complete, eligibility_incomplete, eligibility_referral_is_indeterminate, every_checklist_item_carries_a_citation]).
cp_test_fail_names([omitting_a_duty_of_another_type_is_not_forbidden, eligibility_referral_is_not_complete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
