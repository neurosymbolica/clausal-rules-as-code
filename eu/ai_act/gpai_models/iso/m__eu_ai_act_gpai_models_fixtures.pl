% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_gpai_models_fixtures, [gpai_models_subject/1, gpai_models_profile_for/2, gpai_models_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_gpai_models_gpai_models, [decide_gpai_models/2]).

classification_profile(Generality, Research, Computation, Designated, Accepted, [attribute(general_purpose_ai_model, Generality), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, Research), attribute(cumulative_training_computation_in_floating_point_operations, Computation), attribute(high_impact_capabilities, false), attribute(designated_by_a_commission_decision_as_a_model_with_systemic_risk, Designated), attribute(commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, Accepted)]).

notification_profile(Generality, Computation, HighImpact, Placed, [attribute(general_purpose_ai_model, Generality), attribute(cumulative_training_computation_in_floating_point_operations, Computation), attribute(high_impact_capabilities, HighImpact), attribute(placed_on_the_market_before_2_august_2025, Placed)]).

obligation_profile(Research, Designated, Licence, ThirdCountry, Placed, [attribute(general_purpose_ai_model, true), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, Research), attribute(cumulative_training_computation_in_floating_point_operations, 0), attribute(high_impact_capabilities, false), attribute(designated_by_a_commission_decision_as_a_model_with_systemic_risk, Designated), attribute(commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, false), attribute(released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, Licence), attribute(parameters_weights_architecture_and_usage_information_made_publicly_available, true), attribute(provider_established_in_a_third_country, ThirdCountry), attribute(placed_on_the_market_before_2_august_2025, Placed)]).

gpai_models_subject(classification_before_chapter_five_applies).
gpai_models_subject(classification_on_the_day_chapter_five_applies).
gpai_models_subject(classification_above_the_computation_threshold).
gpai_models_subject(classification_at_the_computation_threshold).
gpai_models_subject(classification_with_accepted_arguments).
gpai_models_subject(classification_designated_by_the_commission).
gpai_models_subject(classification_research_model).
gpai_models_subject(classification_not_general_purpose).
gpai_models_subject(classification_general_purpose_model).
gpai_models_subject(classification_research_key_missing).
gpai_models_subject(classification_definition_unsure).
gpai_models_subject(classification_unknown_key).
gpai_models_subject(classification_duplicate_key).
gpai_models_subject(classification_impossible_date).
gpai_models_subject(classification_leap_day).
gpai_models_subject(notification_on_the_two_week_day).
gpai_models_subject(notification_the_day_after_the_two_week_day).
gpai_models_subject(notification_early_trigger_on_16_august_2025).
gpai_models_subject(notification_early_trigger_on_17_august_2025).
gpai_models_subject(notification_market_model_on_2_august_2027).
gpai_models_subject(notification_market_model_on_3_august_2027).
gpai_models_subject(notification_at_the_computation_threshold).
gpai_models_subject(notification_above_the_computation_threshold).
gpai_models_subject(notification_not_general_purpose).
gpai_models_subject(notification_before_the_trigger).
gpai_models_subject(notification_on_the_trigger_day).
gpai_models_subject(obligation_copyright_policy_on_1_august_2027).
gpai_models_subject(obligation_copyright_policy_on_2_august_2027).
gpai_models_subject(obligation_copyright_policy_before_chapter_five).
gpai_models_subject(obligation_copyright_policy_on_the_day_chapter_five_applies).
gpai_models_subject(obligation_representative_union_provider).
gpai_models_subject(obligation_representative_third_country_provider).
gpai_models_subject(obligation_representative_open_source).
gpai_models_subject(obligation_technical_documentation_open_source).
gpai_models_subject(obligation_technical_documentation_closed_licence).
gpai_models_subject(obligation_technical_documentation_open_source_with_systemic_risk).
gpai_models_subject(obligation_model_evaluation_without_systemic_risk).
gpai_models_subject(obligation_model_evaluation_with_systemic_risk).
gpai_models_subject(obligation_cooperation_research_model).
gpai_models_subject(obligation_unknown_obligation).
gpai_models_subject(obligation_definition_missing).
gpai_models_subject(obligation_technical_documentation_licence_unsure).
gpai_models_subject(obligation_representative_licence_unsure).
gpai_models_subject(documentation_technical).
gpai_models_subject(documentation_additional_for_systemic_risk).
gpai_models_subject(documentation_downstream_providers).
gpai_models_subject(documentation_brochure).

gpai_models_profile_for(classification_before_chapter_five_applies, classification(Profile, date(2025, 8, 1))) :-
    classification_profile(true, false, 10000000000000000000000001, false, false, Profile).
gpai_models_profile_for(classification_on_the_day_chapter_five_applies, classification(Profile, date(2025, 8, 2))) :-
    classification_profile(true, false, 10000000000000000000000001, false, false, Profile).
gpai_models_profile_for(classification_above_the_computation_threshold, classification(Profile, date(2026, 1, 1))) :-
    classification_profile(true, false, 10000000000000000000000001, false, false, Profile).
gpai_models_profile_for(classification_at_the_computation_threshold, classification(Profile, date(2026, 1, 1))) :-
    classification_profile(true, false, 10000000000000000000000000, false, false, Profile).
gpai_models_profile_for(classification_with_accepted_arguments, classification(Profile, date(2026, 1, 1))) :-
    classification_profile(true, false, 10000000000000000000000001, false, true, Profile).
gpai_models_profile_for(classification_designated_by_the_commission, classification(Profile, date(2026, 1, 1))) :-
    classification_profile(true, false, 0, true, true, Profile).
gpai_models_profile_for(classification_research_model, classification(Profile, date(2026, 1, 1))) :-
    classification_profile(true, true, 0, false, false, Profile).
gpai_models_profile_for(classification_not_general_purpose, classification(Profile, date(2026, 1, 1))) :-
    classification_profile(false, false, 0, false, false, Profile).
gpai_models_profile_for(classification_general_purpose_model, classification(Profile, date(2026, 1, 1))) :-
    classification_profile(true, false, 0, false, false, Profile).
gpai_models_profile_for(classification_research_key_missing, classification([attribute(general_purpose_ai_model, true)], date(2026, 1, 1))).
gpai_models_profile_for(classification_definition_unsure, classification(Profile, date(2026, 1, 1))) :-
    classification_profile(unsure, false, 0, false, false, Profile).
gpai_models_profile_for(classification_unknown_key, classification([attribute(colour, blue)], date(2026, 1, 1))).
gpai_models_profile_for(classification_duplicate_key, classification([attribute(general_purpose_ai_model, true), attribute(general_purpose_ai_model, false)], date(2026, 1, 1))).
gpai_models_profile_for(classification_impossible_date, classification([], date(2026, 2, 30))).
gpai_models_profile_for(classification_leap_day, classification(Profile, date(2028, 2, 29))) :-
    classification_profile(true, false, 0, false, false, Profile).
gpai_models_profile_for(notification_on_the_two_week_day, notification(Profile, date(2026, 3, 1), date(2026, 3, 15))) :-
    notification_profile(true, 0, true, false, Profile).
gpai_models_profile_for(notification_the_day_after_the_two_week_day, notification(Profile, date(2026, 3, 1), date(2026, 3, 16))) :-
    notification_profile(true, 0, true, false, Profile).
gpai_models_profile_for(notification_early_trigger_on_16_august_2025, notification(Profile, date(2025, 7, 1), date(2025, 8, 16))) :-
    notification_profile(true, 0, true, false, Profile).
gpai_models_profile_for(notification_early_trigger_on_17_august_2025, notification(Profile, date(2025, 7, 1), date(2025, 8, 17))) :-
    notification_profile(true, 0, true, false, Profile).
gpai_models_profile_for(notification_market_model_on_2_august_2027, notification(Profile, date(2025, 7, 1), date(2027, 8, 2))) :-
    notification_profile(true, 0, true, true, Profile).
gpai_models_profile_for(notification_market_model_on_3_august_2027, notification(Profile, date(2025, 7, 1), date(2027, 8, 3))) :-
    notification_profile(true, 0, true, true, Profile).
gpai_models_profile_for(notification_at_the_computation_threshold, notification(Profile, date(2026, 3, 1), date(2026, 3, 2))) :-
    notification_profile(true, 10000000000000000000000000, false, false, Profile).
gpai_models_profile_for(notification_above_the_computation_threshold, notification(Profile, date(2026, 3, 1), date(2026, 3, 2))) :-
    notification_profile(true, 10000000000000000000000001, false, false, Profile).
gpai_models_profile_for(notification_not_general_purpose, notification(Profile, date(2026, 3, 1), date(2026, 3, 2))) :-
    notification_profile(false, 10000000000000000000000001, true, false, Profile).
gpai_models_profile_for(notification_before_the_trigger, notification(Profile, date(2026, 3, 1), date(2026, 2, 28))) :-
    notification_profile(true, 0, true, false, Profile).
gpai_models_profile_for(notification_on_the_trigger_day, notification(Profile, date(2026, 3, 1), date(2026, 3, 1))) :-
    notification_profile(true, 0, true, false, Profile).
gpai_models_profile_for(obligation_copyright_policy_on_1_august_2027, obligation(Profile, copyright_policy, date(2027, 8, 1))) :-
    obligation_profile(false, false, false, true, true, Profile).
gpai_models_profile_for(obligation_copyright_policy_on_2_august_2027, obligation(Profile, copyright_policy, date(2027, 8, 2))) :-
    obligation_profile(false, false, false, true, true, Profile).
gpai_models_profile_for(obligation_copyright_policy_before_chapter_five, obligation(Profile, copyright_policy, date(2025, 8, 1))) :-
    obligation_profile(false, false, false, true, false, Profile).
gpai_models_profile_for(obligation_copyright_policy_on_the_day_chapter_five_applies, obligation(Profile, copyright_policy, date(2025, 8, 2))) :-
    obligation_profile(false, false, false, true, false, Profile).
gpai_models_profile_for(obligation_representative_union_provider, obligation(Profile, authorised_representative, date(2026, 1, 15))) :-
    obligation_profile(false, false, false, false, false, Profile).
gpai_models_profile_for(obligation_representative_third_country_provider, obligation(Profile, authorised_representative, date(2026, 1, 15))) :-
    obligation_profile(false, false, false, true, false, Profile).
gpai_models_profile_for(obligation_representative_open_source, obligation(Profile, authorised_representative, date(2026, 1, 15))) :-
    obligation_profile(false, false, true, true, false, Profile).
gpai_models_profile_for(obligation_technical_documentation_open_source, obligation(Profile, technical_documentation, date(2026, 1, 15))) :-
    obligation_profile(false, false, true, true, false, Profile).
gpai_models_profile_for(obligation_technical_documentation_closed_licence, obligation(Profile, technical_documentation, date(2026, 1, 15))) :-
    obligation_profile(false, false, false, true, false, Profile).
gpai_models_profile_for(obligation_technical_documentation_open_source_with_systemic_risk, obligation(Profile, technical_documentation, date(2026, 1, 15))) :-
    obligation_profile(false, true, true, true, false, Profile).
gpai_models_profile_for(obligation_model_evaluation_without_systemic_risk, obligation(Profile, model_evaluation, date(2026, 1, 15))) :-
    obligation_profile(false, false, false, true, false, Profile).
gpai_models_profile_for(obligation_model_evaluation_with_systemic_risk, obligation(Profile, model_evaluation, date(2026, 1, 15))) :-
    obligation_profile(false, true, false, true, false, Profile).
gpai_models_profile_for(obligation_cooperation_research_model, obligation(Profile, cooperation_with_authorities, date(2026, 1, 15))) :-
    obligation_profile(true, false, false, true, false, Profile).
gpai_models_profile_for(obligation_unknown_obligation, obligation([], swimming, date(2026, 1, 15))).
gpai_models_profile_for(obligation_definition_missing, obligation([], copyright_policy, date(2026, 1, 15))).
gpai_models_profile_for(obligation_technical_documentation_licence_unsure, obligation(Profile, technical_documentation, date(2026, 1, 15))) :-
    obligation_profile(false, false, unsure, true, false, Profile).
gpai_models_profile_for(obligation_representative_licence_unsure, obligation(Profile, authorised_representative, date(2026, 1, 15))) :-
    obligation_profile(false, false, unsure, true, false, Profile).
gpai_models_profile_for(documentation_technical, documentation(technical_documentation)).
gpai_models_profile_for(documentation_additional_for_systemic_risk, documentation(additional_technical_documentation_for_models_with_systemic_risk)).
gpai_models_profile_for(documentation_downstream_providers, documentation(information_for_downstream_providers)).
gpai_models_profile_for(documentation_brochure, documentation(brochure)).

gpai_models_assess(Subject, Result) :-
    gpai_models_profile_for(Subject, Request),
    decide_gpai_models(Request, Result).
