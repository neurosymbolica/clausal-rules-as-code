% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_gpai_models_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_gpai_models_queries, [gpai_models_profile_keys/1, gpai_models_what_if/4, general_purpose_ai_model/0, placed_on_the_market_before_2_august_2025/0, technical_documentation/0, cybersecurity_protection/0, additional_technical_documentation_for_models_with_systemic_risk/0, unsure/0]).
:- use_module(m__eu_ai_act_gpai_models_kernel, [gpai_models_input_problems/2]).
:- use_module(m__eu_ai_act_gpai_models_gpai_models, [gpai_models_status/2, gpai_models_checklist/2, systemic_risk_classification_status/4, systemic_risk_notification_status/5, provider_obligation_status/5, documentation_elements/3]).
:- use_module(m__eu_ai_act_gpai_models_fixtures, [gpai_models_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gpai_models_profile_keys(ProfileKeys),
    ProfileKeys == [general_purpose_ai_model, used_for_research_development_or_prototyping_before_being_placed_on_the_market, cumulative_training_computation_in_floating_point_operations, high_impact_capabilities, designated_by_a_commission_decision_as_a_model_with_systemic_risk, commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, parameters_weights_architecture_and_usage_information_made_publicly_available, provider_established_in_a_third_country, placed_on_the_market_before_2_august_2025].
test(the_root_atoms_are_exported) :-
    general_purpose_ai_model,
    placed_on_the_market_before_2_august_2025,
    technical_documentation,
    cybersecurity_protection,
    additional_technical_documentation_for_models_with_systemic_risk,
    unsure.
test(the_input_check_is_re_exported) :-
    gpai_models_input_problems([attribute(colour, blue)], [unknown_key(colour)]).
test(status_determination_classifies) :-
    gpai_models_profile_for(classification_designated_by_the_commission, classification(Profile, AssessmentDate)),
    findall(Result, systemic_risk_classification_status(Profile, AssessmentDate, Result, _), Results),
    Results == [general_purpose_ai_model_with_systemic_risk].
test(obligation_surfacing_answers_once) :-
    gpai_models_profile_for(obligation_model_evaluation_with_systemic_risk, obligation(Profile, Obligation, AssessmentDate)),
    findall(Result, provider_obligation_status(Profile, Obligation, AssessmentDate, Result, _), Results),
    Results == [obligation_applies].
test(deadline_answers_once) :-
    gpai_models_profile_for(notification_the_day_after_the_two_week_day, notification(Profile, TriggerDate, NotificationDate)),
    findall(Result, systemic_risk_notification_status(Profile, TriggerDate, NotificationDate, Result, _), Results),
    Results == [notification_after_the_time_limit].
test(factual_lookup_answers_once) :-
    findall(Elements, documentation_elements(additional_technical_documentation_for_models_with_systemic_risk, Elements, _), Answers),
    Answers == [[evaluation_strategies_and_results, adversarial_testing_and_model_adaptation_measures, system_architecture]].
test(justification_checklist_carries_citations) :-
    gpai_models_profile_for(obligation_representative_union_provider, Request),
    gpai_models_checklist(Request, Checklist),
    Checklist == [item(overall, obligation_does_not_apply, [cite(eu_reg_2024_1689_art_54_1), cite(eu_reg_2024_1689_art_54_6)]), item(eu_reg_2024_1689_art_54_1, obligation_does_not_apply, cite(eu_reg_2024_1689_art_54_1)), item(eu_reg_2024_1689_art_54_6, obligation_does_not_apply, cite(eu_reg_2024_1689_art_54_6))].
test(justification_of_a_not_final_answer_has_no_rows) :-
    gpai_models_profile_for(obligation_definition_missing, Request),
    gpai_models_checklist(Request, [item(overall, indeterminate([general_purpose_ai_model]), [])]).
test(what_if_more_computation_gives_systemic_risk) :-
    gpai_models_profile_for(classification_at_the_computation_threshold, Request),
    gpai_models_what_if(Request, cumulative_training_computation_in_floating_point_operations, 10000000000000000000000001, general_purpose_ai_model_with_systemic_risk).
test(what_if_leaves_the_original_request_unchanged) :-
    gpai_models_profile_for(classification_at_the_computation_threshold, Request),
    gpai_models_what_if(Request, cumulative_training_computation_in_floating_point_operations, 10000000000000000000000001, _),
    gpai_models_status(Request, general_purpose_ai_model_without_systemic_risk).
test(what_if_a_third_country_provider_needs_a_representative) :-
    gpai_models_profile_for(obligation_representative_union_provider, Request),
    gpai_models_what_if(Request, provider_established_in_a_third_country, true, obligation_applies).
test(what_if_a_market_model_has_until_2_august_2027) :-
    gpai_models_profile_for(notification_the_day_after_the_two_week_day, Request),
    gpai_models_what_if(Request, placed_on_the_market_before_2_august_2025, true, notification_within_the_time_limit).
test(what_if_replaces_a_duplicated_key) :-
    gpai_models_profile_for(classification_duplicate_key, Request),
    gpai_models_what_if(Request, general_purpose_ai_model, true, indeterminate([used_for_research_development_or_prototyping_before_being_placed_on_the_market])).
test(what_if_a_settled_licence_resolves_the_referral) :-
    gpai_models_profile_for(obligation_technical_documentation_licence_unsure, Request),
    gpai_models_what_if(Request, released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, true, obligation_does_not_apply).
test(what_if_a_wrong_value_is_an_input_problem) :-
    gpai_models_profile_for(classification_general_purpose_model, Request),
    gpai_models_what_if(Request, high_impact_capabilities, maybe, input_problems([wrong_type(high_impact_capabilities)])).
test(what_if_yields_one_answer) :-
    gpai_models_profile_for(obligation_representative_union_provider, Request),
    findall(Status, gpai_models_what_if(Request, provider_established_in_a_third_country, true, Status), Statuses),
    Statuses == [obligation_applies].

test(documentation_has_no_what_if, fail) :-
    gpai_models_what_if(documentation(technical_documentation), general_purpose_ai_model, true, _).

cp_test_names([profile_keys_are_the_contract_keys, the_root_atoms_are_exported, the_input_check_is_re_exported, status_determination_classifies, obligation_surfacing_answers_once, deadline_answers_once, factual_lookup_answers_once, justification_checklist_carries_citations, justification_of_a_not_final_answer_has_no_rows, what_if_more_computation_gives_systemic_risk, what_if_leaves_the_original_request_unchanged, what_if_a_third_country_provider_needs_a_representative, what_if_a_market_model_has_until_2_august_2027, what_if_replaces_a_duplicated_key, what_if_a_settled_licence_resolves_the_referral, what_if_a_wrong_value_is_an_input_problem, what_if_yields_one_answer]).
cp_test_fail_names([documentation_has_no_what_if]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
