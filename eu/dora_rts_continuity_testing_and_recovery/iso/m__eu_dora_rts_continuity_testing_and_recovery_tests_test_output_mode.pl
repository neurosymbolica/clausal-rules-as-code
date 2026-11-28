% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_testing_and_recovery_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_dora_rts_continuity_testing_and_recovery, [rts_continuity_testing_and_recovery_duties_required/3, rts_continuity_testing_and_recovery_duties_complete/3, rts_continuity_testing_and_recovery_duties_outstanding/3, decide_dora_rts_continuity_testing_and_recovery/2, dora_rts_continuity_testing_and_recovery_status/2]).
:- use_module(m__eu_dora_rts_continuity_testing_and_recovery_fixtures, [dora_rts_continuity_testing_and_recovery_profile_for/2]).

required_answers(Subject, Answers) :-
    dora_rts_continuity_testing_and_recovery_profile_for(Subject, Profile),
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_required(Profile, Result, Citations), Answers).

complete_answers(Subject, Answers) :-
    dora_rts_continuity_testing_and_recovery_profile_for(Subject, Profile),
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_complete(Profile, Result, Citations), Answers).

outstanding_answers(Subject, Answers) :-
    dora_rts_continuity_testing_and_recovery_profile_for(Subject, Profile),
    findall(Result - Citations, rts_continuity_testing_and_recovery_duties_outstanding(Profile, Result, Citations), Answers).

same_citation_set(Expected, Given) :-
    sort(Expected, ExpectedSet),
    sort(Given, GivenSet),
    ExpectedSet == GivenSet.

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_all_duties_performed, Profile),
    findall(Status, dora_rts_continuity_testing_and_recovery_status(Profile, Status), Statuses),
    Statuses == [complete].
test(the_verdict_carries_a_citation) :-
    dora_rts_continuity_testing_and_recovery_profile_for(credit_institution_all_duties_performed, Profile),
    decide_dora_rts_continuity_testing_and_recovery(Profile, dora_rts_continuity_testing_and_recovery_verdict(complete, [_FirstCitation|_OtherCitations])).
test(a_credit_institution_using_providers_has_twenty_one_duties) :-
    required_answers(credit_institution_all_duties_performed, [required(Duties) - Citations]),
    length(Duties, 21),
    same_citation_set([cite(eu_reg_2024_1774_art_25_1), cite(eu_reg_2024_1774_art_25_2), cite(eu_reg_2024_1774_art_25_5), cite(eu_reg_2024_1774_art_26_1), cite(eu_reg_2024_1774_art_26_2), cite(eu_reg_2024_1774_art_26_3), cite(eu_reg_2024_1774_art_26_4)], Citations).
test(a_microenterprise_without_providers_has_the_eighteen_always_duties_in_order) :-
    required_answers(microenterprise_without_providers, [required(Duties) - Citations]),
    Duties == [testing_informed_by_business_impact_analysis_and_ict_risk_assessment, assessment_of_continuity_of_critical_or_important_functions, testing_on_disruption_scenarios, testing_challenges_plan_assumptions, testing_verifies_ability_to_respond, documentation_of_test_results, handling_of_test_deficiencies, response_and_recovery_plans_informed_by_business_impact_analysis, activation_and_deactivation_conditions, actions_for_critical_or_important_ict_systems_and_services, design_to_meet_recovery_objectives, documentation_and_availability_of_plans, short_and_long_term_recovery_options, plan_objectives_and_success_conditions, identification_of_relevant_scenarios, scenarios_based_on_threats_and_lessons_learned, listed_disruption_scenarios, alternative_recovery_options],
    same_citation_set([cite(eu_reg_2024_1774_art_25_1), cite(eu_reg_2024_1774_art_25_2), cite(eu_reg_2024_1774_art_25_5), cite(eu_reg_2024_1774_art_26_1), cite(eu_reg_2024_1774_art_26_2), cite(eu_reg_2024_1774_art_26_3)], Citations).
test(the_switchover_duty_is_outstanding_with_its_point_and_paragraph) :-
    outstanding_answers(larger_entity_without_switchover, [outstanding(Duties) - Citations]),
    Duties == [testing_of_switchover_scenarios],
    same_citation_set([cite(eu_reg_2024_1774_art_25_2_c), cite(eu_reg_2024_1774_art_25_2)], Citations).
test(the_central_counterparty_duty_is_outstanding_with_its_points) :-
    outstanding_answers(central_counterparty_parties_not_involved, [outstanding(Duties) - Citations]),
    Duties == [involvement_of_central_counterparty_parties_in_testing],
    same_citation_set([cite(eu_reg_2024_1774_art_25_3), cite(eu_reg_2024_1774_art_25_3_a), cite(eu_reg_2024_1774_art_25_3_b), cite(eu_reg_2024_1774_art_25_3_c)], Citations).
test(gate_and_size_only_asks_for_the_type_in_required) :-
    required_answers(gate_and_size_only, Answers),
    Answers == [indeterminate([dora_entity_type]) - []].
test(gate_and_size_only_asks_for_the_first_duty_key_in_complete) :-
    complete_answers(gate_and_size_only, Answers),
    Answers == [indeterminate([continuity_testing_takes_into_account_business_impact_analysis_and_ict_risk_assessment]) - []].
test(the_trigger_decides_alone_in_every_query) :-
    complete_answers(provider_use_absent_continuity_measures_false, CompleteAnswers),
    CompleteAnswers == [indeterminate([financial_entity_uses_ict_services_of_ict_third_party_service_providers]) - []],
    outstanding_answers(provider_use_absent_continuity_measures_false, OutstandingAnswers),
    OutstandingAnswers == [indeterminate([financial_entity_uses_ict_services_of_ict_third_party_service_providers]) - []].
test(the_type_is_behind_an_applying_duty_key_in_complete_only) :-
    complete_answers(applying_duty_key_absent_entity_type_absent, CompleteAnswers),
    CompleteAnswers == [indeterminate([continuity_testing_takes_into_account_business_impact_analysis_and_ict_risk_assessment]) - []],
    outstanding_answers(applying_duty_key_absent_entity_type_absent, OutstandingAnswers),
    OutstandingAnswers == [indeterminate([dora_entity_type]) - []].
test(an_unsure_alternative_options_judgement_is_referred) :-
    complete_answers(alternative_options_unsure, [needs_legal_review(open_textured(JudgementKey, Citation), [inputs_relied_on(Pairs)]) - Citations]),
    JudgementKey == response_and_recovery_plans_consider_alternative_options_where_primary_recovery_measures_may_not_be_feasible,
    Citation == cite(eu_reg_2024_1774_art_26_3),
    Citations == [],
    length(Pairs, 27),
    Pairs = [FirstPair|_],
    FirstPair == financial_entity_is_article_16_1_entity - false.
test(outstanding_refers_before_listing_a_failing_duty) :-
    outstanding_answers(alternative_options_unsure_with_failing_duty, [needs_legal_review(open_textured(JudgementKey, _Citation), _Context) - []]),
    JudgementKey == response_and_recovery_plans_consider_alternative_options_where_primary_recovery_measures_may_not_be_feasible.

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, a_credit_institution_using_providers_has_twenty_one_duties, a_microenterprise_without_providers_has_the_eighteen_always_duties_in_order, the_switchover_duty_is_outstanding_with_its_point_and_paragraph, the_central_counterparty_duty_is_outstanding_with_its_points, gate_and_size_only_asks_for_the_type_in_required, gate_and_size_only_asks_for_the_first_duty_key_in_complete, the_trigger_decides_alone_in_every_query, the_type_is_behind_an_applying_duty_key_in_complete_only, an_unsure_alternative_options_judgement_is_referred, outstanding_refers_before_listing_a_failing_duty]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
