% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_gpai_models_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_gpai_models_gpai_models, [gpai_models_status/2, gpai_models_status_values/1]).
:- use_module(m__eu_ai_act_gpai_models_fixtures, [gpai_models_profile_for/2]).

status_of(Subject, Status) :-
    gpai_models_profile_for(Subject, Request),
    gpai_models_status(Request, Status).

known_status(Status) :-
    gpai_models_status_values(StatusValues),
    member(Status, StatusValues).

test(the_near_miss_atoms_are_status_atoms) :-
    known_status(not_applicable_on_date),
    known_status(not_a_general_purpose_ai_model),
    known_status(general_purpose_ai_model_with_systemic_risk),
    known_status(general_purpose_ai_model_without_systemic_risk),
    known_status(no_notification_duty),
    known_status(notification_after_the_time_limit),
    known_status(notification_within_the_time_limit),
    known_status(obligation_does_not_apply),
    known_status(compliance_required_by_2_august_2027),
    known_status(obligation_applies).
test(chapter_five_applies_on_2_august_2025) :-
    status_of(obligation_copyright_policy_on_the_day_chapter_five_applies, obligation_applies).
test(classification_not_applicable_before_chapter_five) :-
    status_of(classification_before_chapter_five_applies, not_applicable_on_date).
test(a_research_model_is_not_a_general_purpose_model) :-
    status_of(classification_research_model, not_a_general_purpose_ai_model).
test(a_model_without_generality_is_not_a_general_purpose_model) :-
    status_of(classification_not_general_purpose, not_a_general_purpose_ai_model).
test(above_the_threshold_has_systemic_risk) :-
    status_of(classification_above_the_computation_threshold, general_purpose_ai_model_with_systemic_risk).
test(accepted_arguments_give_no_systemic_risk) :-
    status_of(classification_with_accepted_arguments, general_purpose_ai_model_without_systemic_risk).
test(a_designation_classifies) :-
    status_of(classification_designated_by_the_commission, general_purpose_ai_model_with_systemic_risk).
test(notification_of_a_model_without_generality) :-
    status_of(notification_not_general_purpose, not_a_general_purpose_ai_model).
test(no_duty_at_the_threshold) :-
    status_of(notification_at_the_computation_threshold, no_notification_duty).
test(within_on_the_two_week_day) :-
    status_of(notification_on_the_two_week_day, notification_within_the_time_limit).
test(early_trigger_within_on_16_august_2025) :-
    status_of(notification_early_trigger_on_16_august_2025, notification_within_the_time_limit).
test(market_model_within_on_2_august_2027) :-
    status_of(notification_market_model_on_2_august_2027, notification_within_the_time_limit).
test(compliance_required_on_1_august_2027) :-
    status_of(obligation_copyright_policy_on_1_august_2027, compliance_required_by_2_august_2027).
test(open_source_removes_technical_documentation) :-
    status_of(obligation_technical_documentation_open_source, obligation_does_not_apply).
test(systemic_risk_open_source_technical_documentation_applies) :-
    status_of(obligation_technical_documentation_open_source_with_systemic_risk, obligation_applies).
test(a_union_provider_needs_no_representative) :-
    status_of(obligation_representative_union_provider, obligation_does_not_apply).
test(an_open_source_third_country_provider_is_exempt) :-
    status_of(obligation_representative_open_source, obligation_does_not_apply).
test(model_evaluation_applies_with_systemic_risk) :-
    status_of(obligation_model_evaluation_with_systemic_risk, obligation_applies).
test(a_notification_before_the_trigger_is_refused) :-
    status_of(notification_before_the_trigger, input_problems([wrong_type(notification_date)])).
test(an_unsure_licence_is_referred) :-
    status_of(obligation_technical_documentation_licence_unsure, needs_legal_review(open_textured(released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, cite(eu_reg_2024_1689_art_53_2)), _)).
test(a_missing_definition_is_named) :-
    status_of(obligation_definition_missing, indeterminate([general_purpose_ai_model])).

test(chapter_five_does_not_apply_on_1_august_2025, fail) :-
    status_of(obligation_copyright_policy_before_chapter_five, obligation_applies).
test(classification_applicable_from_chapter_five, fail) :-
    status_of(classification_on_the_day_chapter_five_applies, not_applicable_on_date).
test(a_placed_model_is_a_general_purpose_model, fail) :-
    status_of(classification_general_purpose_model, not_a_general_purpose_ai_model).
test(at_the_threshold_has_no_systemic_risk, fail) :-
    status_of(classification_at_the_computation_threshold, general_purpose_ai_model_with_systemic_risk).
test(accepted_arguments_do_not_leave_systemic_risk, fail) :-
    status_of(classification_with_accepted_arguments, general_purpose_ai_model_with_systemic_risk).
test(a_designated_model_is_not_without_systemic_risk, fail) :-
    status_of(classification_designated_by_the_commission, general_purpose_ai_model_without_systemic_risk).
test(notification_of_a_general_model_is_not_out, fail) :-
    status_of(notification_above_the_computation_threshold, not_a_general_purpose_ai_model).
test(a_duty_above_the_threshold, fail) :-
    status_of(notification_above_the_computation_threshold, no_notification_duty).
test(not_within_the_day_after, fail) :-
    status_of(notification_the_day_after_the_two_week_day, notification_within_the_time_limit).
test(early_trigger_not_within_on_17_august_2025, fail) :-
    status_of(notification_early_trigger_on_17_august_2025, notification_within_the_time_limit).
test(market_model_not_within_on_3_august_2027, fail) :-
    status_of(notification_market_model_on_3_august_2027, notification_within_the_time_limit).
test(compliance_no_longer_deferred_on_2_august_2027, fail) :-
    status_of(obligation_copyright_policy_on_2_august_2027, compliance_required_by_2_august_2027).
test(a_closed_licence_keeps_technical_documentation, fail) :-
    status_of(obligation_technical_documentation_closed_licence, obligation_does_not_apply).
test(systemic_risk_keeps_technical_documentation, fail) :-
    status_of(obligation_technical_documentation_open_source_with_systemic_risk, obligation_does_not_apply).
test(a_third_country_provider_is_not_exempt, fail) :-
    status_of(obligation_representative_third_country_provider, obligation_does_not_apply).
test(model_evaluation_does_not_apply_without_systemic_risk, fail) :-
    status_of(obligation_model_evaluation_without_systemic_risk, obligation_applies).
test(a_notification_on_the_trigger_day_is_not_refused, fail) :-
    status_of(notification_on_the_trigger_day, input_problems(_)).
test(an_unsure_licence_is_not_a_missing_key, fail) :-
    status_of(obligation_technical_documentation_licence_unsure, indeterminate(_)).
test(a_missing_definition_is_not_referred, fail) :-
    status_of(obligation_definition_missing, needs_legal_review(_, _)).

cp_test_names([the_near_miss_atoms_are_status_atoms, chapter_five_applies_on_2_august_2025, classification_not_applicable_before_chapter_five, a_research_model_is_not_a_general_purpose_model, a_model_without_generality_is_not_a_general_purpose_model, above_the_threshold_has_systemic_risk, accepted_arguments_give_no_systemic_risk, a_designation_classifies, notification_of_a_model_without_generality, no_duty_at_the_threshold, within_on_the_two_week_day, early_trigger_within_on_16_august_2025, market_model_within_on_2_august_2027, compliance_required_on_1_august_2027, open_source_removes_technical_documentation, systemic_risk_open_source_technical_documentation_applies, a_union_provider_needs_no_representative, an_open_source_third_country_provider_is_exempt, model_evaluation_applies_with_systemic_risk, a_notification_before_the_trigger_is_refused, an_unsure_licence_is_referred, a_missing_definition_is_named]).
cp_test_fail_names([chapter_five_does_not_apply_on_1_august_2025, classification_applicable_from_chapter_five, a_placed_model_is_a_general_purpose_model, at_the_threshold_has_no_systemic_risk, accepted_arguments_do_not_leave_systemic_risk, a_designated_model_is_not_without_systemic_risk, notification_of_a_general_model_is_not_out, a_duty_above_the_threshold, not_within_the_day_after, early_trigger_not_within_on_17_august_2025, market_model_not_within_on_3_august_2027, compliance_no_longer_deferred_on_2_august_2027, a_closed_licence_keeps_technical_documentation, systemic_risk_keeps_technical_documentation, a_third_country_provider_is_not_exempt, model_evaluation_does_not_apply_without_systemic_risk, a_notification_on_the_trigger_day_is_not_refused, an_unsure_licence_is_not_a_missing_key, a_missing_definition_is_not_referred]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
