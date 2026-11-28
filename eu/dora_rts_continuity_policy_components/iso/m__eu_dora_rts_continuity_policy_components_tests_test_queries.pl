% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_policy_components_queries, [dora_rts_continuity_policy_components_profile_keys/1, dora_rts_continuity_policy_components_what_if/4, dora_rts_continuity_policy_components_compliance_check/3, dora_rts_continuity_policy_components_eligibility/2, dora_rts_continuity_policy_components_justification/3]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_rts_continuity_policy_components_profile_keys(ProfileKeys),
    ProfileKeys == [financial_entity_is_article_16_1_entity, dora_entity_type, continuity_policy_describes_objectives, continuity_policy_describes_scope_including_limitations_and_exclusions, continuity_policy_describes_timeframe, continuity_policy_describes_activation_and_deactivation_criteria, continuity_policy_provides_for_governance_and_organisation, continuity_policy_provides_for_alignment_on_failure_scenarios, continuity_policy_provides_for_alignment_on_recovery_objectives, continuity_policy_provides_for_severe_disruption_plans_and_risk_based_prioritisation, continuity_policy_provides_for_development_testing_and_review_of_response_and_recovery_plans, continuity_policy_provides_for_review_of_effectiveness, continuity_policy_aligned_to_communication_policy, continuity_policy_aligned_to_communication_and_crisis_communication_actions, central_counterparty_maximum_recovery_time_not_longer_than_two_hours, central_counterparty_policy_takes_into_account_external_links_and_interdependencies, central_counterparty_continuity_arrangements_based_on_disaster_scenarios, central_counterparty_identical_secondary_processing_site, central_counterparty_secondary_business_site, central_counterparty_need_for_additional_processing_sites_considered, central_counterparty_end_of_day_procedures_and_payments_completed, central_securities_depository_policy_takes_into_account_links_and_interdependencies, central_securities_depository_recovery_time_objective_not_longer_than_two_hours, trading_venue_trading_resumable_within_or_close_to_two_hours, trading_venue_data_loss_close_to_zero, crisis_communication_plans_in_place, communication_policies_for_internal_staff_and_external_stakeholders, staff_communication_policies_differentiate_between_staff, person_tasked_with_communication_strategy_and_public_and_media_function].
test(what_if_a_duty_turns_false_the_duties_are_incomplete) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, crisis_communication_plans_in_place, false, incomplete).
test(what_if_a_false_duty_turns_true_the_duties_are_complete) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_not_in_place, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, crisis_communication_plans_in_place, true, complete).
test(what_if_answers_once) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    findall(Status, dora_rts_continuity_policy_components_what_if(Profile, dora_entity_type, trading_venue, Status), Statuses),
    Statuses == [indeterminate([trading_venue_trading_resumable_within_or_close_to_two_hours])].
test(compliance_omitting_a_central_counterparty_duty_is_forbidden_for_it) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, adopt_policy_omitting(central_counterparty_secondary_processing_site), compliance(forbidden, Citations)),
    member(cite(eu_reg_2024_1774_art_24_2), Citations).
test(compliance_omitting_a_central_counterparty_duty_is_permitted_for_a_depository) :-
    dora_rts_continuity_policy_components_profile_for(central_securities_depository_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, adopt_policy_omitting(central_counterparty_secondary_processing_site), compliance(permitted, _)).
test(compliance_with_an_input_problem_reports_it) :-
    dora_rts_continuity_policy_components_compliance_check([attribute(financial_entity_is_microenterprise, true)], adopt_policy_including_all_applying_duties, compliance(input_problems([unknown_key(financial_entity_is_microenterprise)]), [])).
test(compliance_for_a_gate_entity_is_simplified_framework_entity) :-
    dora_rts_continuity_policy_components_profile_for(article_16_1_entity, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, adopt_policy_including_all_applying_duties, compliance(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)])).
test(eligibility_of_an_incomplete_entity_carries_the_unmet_item) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_not_in_place, Profile),
    dora_rts_continuity_policy_components_eligibility(Profile, eligibility(incomplete, Checklist)),
    member(item(crisis_communication_plans, unmet(crisis_communication_plans_in_place), [cite(eu_reg_2022_2554_art_14_1)]), Checklist).
test(eligibility_of_a_complete_entity_has_every_applying_item_met) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_eligibility(Profile, eligibility(complete, Checklist)),
    member(item(trading_venue_data_loss, met, _), Checklist),
    member(item(central_counterparty_end_of_day_procedures_and_payments, inapplicable, _), Checklist).
test(eligibility_of_a_referred_entity_carries_the_unknown_item) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_objectives_unsure, Profile),
    dora_rts_continuity_policy_components_eligibility(Profile, eligibility(needs_legal_review(_, _), Checklist)),
    member(item(description_of_continuity_policy_objectives, unknown([continuity_policy_describes_objectives]), _), Checklist).
test(justification_of_the_end_of_day_duty_cites_its_paragraph) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_justification(Profile, central_counterparty_end_of_day_procedures_and_payments, [cite(eu_reg_2024_1774_art_24_2)]).
test(justification_of_a_point_cites_point_and_paragraph) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_justification(Profile, central_counterparty_secondary_processing_site, [cite(eu_reg_2024_1774_art_24_2_c_ii), cite(eu_reg_2024_1774_art_24_2)]).
test(justification_gives_one_answer_per_item) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    findall(Citations, dora_rts_continuity_policy_components_justification(Profile, crisis_communication_plans, Citations), Answers),
    Answers == [[cite(eu_reg_2022_2554_art_14_1)]].

test(compliance_omitting_a_central_counterparty_duty_is_not_forbidden_for_a_depository, fail) :-
    dora_rts_continuity_policy_components_profile_for(central_securities_depository_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_compliance_check(Profile, adopt_policy_omitting(central_counterparty_secondary_processing_site), compliance(forbidden, _)).
test(eligibility_of_a_complete_entity_is_not_incomplete, fail) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_eligibility(Profile, eligibility(incomplete, _)).
test(justification_of_an_unknown_item_has_no_answer, fail) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_all_duties_performed, Profile),
    dora_rts_continuity_policy_components_justification(Profile, no_such_duty, _).

cp_test_names([profile_keys_are_the_contract_keys, what_if_a_duty_turns_false_the_duties_are_incomplete, what_if_a_false_duty_turns_true_the_duties_are_complete, what_if_answers_once, compliance_omitting_a_central_counterparty_duty_is_forbidden_for_it, compliance_omitting_a_central_counterparty_duty_is_permitted_for_a_depository, compliance_with_an_input_problem_reports_it, compliance_for_a_gate_entity_is_simplified_framework_entity, eligibility_of_an_incomplete_entity_carries_the_unmet_item, eligibility_of_a_complete_entity_has_every_applying_item_met, eligibility_of_a_referred_entity_carries_the_unknown_item, justification_of_the_end_of_day_duty_cites_its_paragraph, justification_of_a_point_cites_point_and_paragraph, justification_gives_one_answer_per_item]).
cp_test_fail_names([compliance_omitting_a_central_counterparty_duty_is_not_forbidden_for_a_depository, eligibility_of_a_complete_entity_is_not_incomplete, justification_of_an_unknown_item_has_no_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
