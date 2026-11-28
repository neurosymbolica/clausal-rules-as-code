% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [decide_dora_rts_continuity_policy_components/2, dora_rts_continuity_policy_components_status/2, rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_profile_for/2]).

test(complete_profile_yields_exactly_one_status) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_complete, Profile),
    findall(Status, dora_rts_continuity_policy_components_status(Profile, Status), Statuses),
    Statuses == [complete].
test(the_verdict_carries_the_seven_fixed_citations) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_complete, Profile),
    decide_dora_rts_continuity_policy_components(Profile, dora_rts_continuity_policy_components_verdict(complete, Citations)),
    sort(Citations, SortedCitations),
    sort([cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2024_1774_art_24_2), cite(eu_reg_2024_1774_art_24_3), cite(eu_reg_2024_1774_art_24_4), cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3)], SortedCitations).
test(central_counterparty_duties_are_in_duty_order) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_complete, Profile),
    findall(Result, rts_continuity_policy_components_duties_required(Profile, Result, _), [required(Duties)]),
    Duties = [description_of_continuity_policy_objectives, description_of_continuity_scope, description_of_continuity_timeframe, description_of_activation_and_deactivation_criteria, provisions_on_governance_and_organisation, provisions_on_alignment_on_failure_scenarios, provisions_on_alignment_on_recovery_objectives, provisions_on_severe_disruption_plans_and_prioritisation, provisions_on_response_and_recovery_plans, provisions_on_review_of_effectiveness, alignment_to_communication_policy, alignment_to_communication_and_crisis_communication_actions, central_counterparty_maximum_recovery_time, central_counterparty_external_links_and_interdependencies, central_counterparty_disaster_scenario_arrangements, central_counterparty_secondary_processing_site, central_counterparty_access_to_secondary_business_site, central_counterparty_additional_processing_sites, central_counterparty_end_of_day_procedures_and_payments, crisis_communication_plans, communication_policies, differentiation_of_staff_in_communication_policies, communication_strategy_and_public_and_media_function].
test(central_counterparty_required_cites_its_paragraphs) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_complete, Profile),
    rts_continuity_policy_components_duties_required(Profile, required(_), Citations),
    sort(Citations, SortedCitations),
    sort([cite(eu_reg_2024_1774_art_24_1), cite(eu_reg_2024_1774_art_24_2), cite(eu_reg_2022_2554_art_14_1), cite(eu_reg_2022_2554_art_14_2), cite(eu_reg_2022_2554_art_14_3)], SortedCitations).
test(trading_venue_required_has_eighteen_duties) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_complete, Profile),
    rts_continuity_policy_components_duties_required(Profile, required(Duties), _),
    length(Duties, 18),
    nth1(13, Duties, trading_venue_resumption_of_trading),
    nth1(14, Duties, trading_venue_data_loss).
test(end_of_day_outstanding_cites_only_its_paragraph) :-
    dora_rts_continuity_policy_components_profile_for(central_counterparty_end_of_day_not_performed, Profile),
    findall(Result - Citations, rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([central_counterparty_end_of_day_procedures_and_payments]) - [cite(eu_reg_2024_1774_art_24_2)]].
test(crisis_plans_outstanding_cites_article_14_1) :-
    dora_rts_continuity_policy_components_profile_for(credit_institution_crisis_plans_missing, Profile),
    findall(Result - Citations, rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations), Answers),
    Answers == [outstanding([crisis_communication_plans]) - [cite(eu_reg_2022_2554_art_14_1)]].
test(depository_outstanding_cites_point_and_paragraph) :-
    dora_rts_continuity_policy_components_profile_for(central_securities_depository_recovery_objective_not_performed, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([central_securities_depository_recovery_time_objective]), Citations),
    sort(Citations, SortedCitations),
    sort([cite(eu_reg_2024_1774_art_24_3_b), cite(eu_reg_2024_1774_art_24_3)], SortedCitations).
test(referral_pairs_follow_the_key_order) :-
    dora_rts_continuity_policy_components_profile_for(trading_venue_data_loss_unsure, Profile),
    rts_continuity_policy_components_duties_complete(Profile, needs_legal_review(_, [inputs_relied_on(Pairs)]), []),
    length(Pairs, 20),
    Pairs = [financial_entity_is_article_16_1_entity - false, dora_entity_type - trading_venue|_],
    member(trading_venue_data_loss_close_to_zero - unsure, Pairs),
    last(Pairs, person_tasked_with_communication_strategy_and_public_and_media_function - true).
test(the_type_named_when_a_type_duty_is_false) :-
    dora_rts_continuity_policy_components_profile_for(type_absent_type_duty_false, Profile),
    findall(Result, rts_continuity_policy_components_duties_complete(Profile, Result, _), Results),
    Results == [indeterminate([dora_entity_type])].

cp_test_names([complete_profile_yields_exactly_one_status, the_verdict_carries_the_seven_fixed_citations, central_counterparty_duties_are_in_duty_order, central_counterparty_required_cites_its_paragraphs, trading_venue_required_has_eighteen_duties, end_of_day_outstanding_cites_only_its_paragraph, crisis_plans_outstanding_cites_article_14_1, depository_outstanding_cites_point_and_paragraph, referral_pairs_follow_the_key_order, the_type_named_when_a_type_duty_is_false]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
