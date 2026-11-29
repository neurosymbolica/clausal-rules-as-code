% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_gpai_models_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_ai_act_gpai_models_gpai_models, [decide_gpai_models/2, gpai_models_status/2, systemic_risk_classification_status/4, systemic_risk_notification_status/5, provider_obligation_status/5, documentation_elements/3]).
:- use_module(m__eu_ai_act_gpai_models_fixtures, [gpai_models_profile_for/2]).

read_status(Subject, Status) :-
    gpai_models_profile_for(Subject, Request),
    findall(Found, gpai_models_status(Request, Found), [Status]).

obligation_atoms([technical_documentation, information_for_downstream_providers, copyright_policy, training_content_summary, cooperation_with_authorities, authorised_representative, model_evaluation, systemic_risk_assessment_and_mitigation, serious_incident_reporting, cybersecurity_protection]).

obligation_answer(Profile, AssessmentDate, Obligation - Result) :-
    obligation_atoms(Obligations),
    member(Obligation, Obligations),
    provider_obligation_status(Profile, Obligation, AssessmentDate, Result, _).

profile_of(Research, Designated, Licence, ThirdCountry, Placed, [attribute(general_purpose_ai_model, true), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, Research), attribute(cumulative_training_computation_in_floating_point_operations, 0), attribute(high_impact_capabilities, false), attribute(designated_by_a_commission_decision_as_a_model_with_systemic_risk, Designated), attribute(commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, false), attribute(released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, Licence), attribute(parameters_weights_architecture_and_usage_information_made_publicly_available, true), attribute(provider_established_in_a_third_country, ThirdCountry), attribute(placed_on_the_market_before_2_august_2025, Placed)]).

test(classification_reads_out_with_its_citations) :-
    gpai_models_profile_for(classification_above_the_computation_threshold, classification(Profile, AssessmentDate)),
    systemic_risk_classification_status(Profile, AssessmentDate, Result, Citations),
    Result == general_purpose_ai_model_with_systemic_risk,
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2024_1689_art_51_1), cite(eu_reg_2024_1689_art_51_1_a), cite(eu_reg_2024_1689_art_51_1_b), cite(eu_reg_2024_1689_art_51_2), cite(eu_reg_2024_1689_art_52_3), cite(eu_reg_2024_1689_art_52_4)], Sorted).
test(classification_without_reads_out_with_its_citations) :-
    gpai_models_profile_for(classification_with_accepted_arguments, classification(Profile, AssessmentDate)),
    systemic_risk_classification_status(Profile, AssessmentDate, Result, Citations),
    Result == general_purpose_ai_model_without_systemic_risk,
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2024_1689_art_51_1), cite(eu_reg_2024_1689_art_51_1_a), cite(eu_reg_2024_1689_art_51_1_b), cite(eu_reg_2024_1689_art_51_2), cite(eu_reg_2024_1689_art_52_2)], Sorted).
test(notification_reads_out_with_its_citations) :-
    gpai_models_profile_for(notification_on_the_two_week_day, notification(Profile, TriggerDate, NotificationDate)),
    systemic_risk_notification_status(Profile, TriggerDate, NotificationDate, Result, Citations),
    Result == notification_within_the_time_limit,
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2024_1689_art_52_1), cite(eu_reg_2024_1689_art_111_3), cite(eu_reg_2024_1689_art_113_b)], Sorted).
test(no_notification_duty_reads_out_with_its_citations) :-
    gpai_models_profile_for(notification_at_the_computation_threshold, notification(Profile, TriggerDate, NotificationDate)),
    systemic_risk_notification_status(Profile, TriggerDate, NotificationDate, Result, Citations),
    Result == no_notification_duty,
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2024_1689_art_51_1_a), cite(eu_reg_2024_1689_art_51_2), cite(eu_reg_2024_1689_art_52_1)], Sorted).
test(compliance_required_reads_out_with_its_citations) :-
    gpai_models_profile_for(obligation_copyright_policy_on_1_august_2027, obligation(Profile, Obligation, AssessmentDate)),
    provider_obligation_status(Profile, Obligation, AssessmentDate, Result, Citations),
    Result == compliance_required_by_2_august_2027,
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2024_1689_art_111_3), cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_c)], Sorted).
test(model_evaluation_not_applying_reads_out_with_its_citations) :-
    gpai_models_profile_for(obligation_model_evaluation_without_systemic_risk, obligation(Profile, Obligation, AssessmentDate)),
    provider_obligation_status(Profile, Obligation, AssessmentDate, Result, Citations),
    Result == obligation_does_not_apply,
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_reg_2024_1689_art_55_1), cite(eu_reg_2024_1689_art_55_1_a), cite(eu_reg_2024_1689_art_51_1)], Sorted).
test(a_missing_key_reads_out_with_no_citation) :-
    gpai_models_profile_for(obligation_definition_missing, obligation(Profile, Obligation, AssessmentDate)),
    provider_obligation_status(Profile, Obligation, AssessmentDate, Result, Citations),
    Result == indeterminate([general_purpose_ai_model]),
    Citations == [].
test(a_referral_reads_out_with_its_row_and_pairs) :-
    gpai_models_profile_for(obligation_representative_licence_unsure, obligation(Profile, Obligation, AssessmentDate)),
    provider_obligation_status(Profile, Obligation, AssessmentDate, Result, Citations),
    Result == needs_legal_review(open_textured(released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, cite(eu_reg_2024_1689_art_53_2)), [inputs_relied_on([general_purpose_ai_model - true, high_impact_capabilities - false, released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution - unsure])]),
    Citations == [].
test(documentation_reads_out_the_technical_list) :-
    documentation_elements(technical_documentation, Elements, Citations),
    Elements == [intended_tasks_and_type_and_nature_of_ai_systems_for_integration, acceptable_use_policies, date_of_release_and_methods_of_distribution, architecture_and_number_of_parameters, modality_and_format_of_inputs_and_outputs, licence, technical_means_required_for_integration, design_specifications_of_the_model_and_training_process, detailed_information_on_training_testing_and_validation_data, computational_resources_used_for_training, known_or_estimated_energy_consumption],
    length(Citations, 15).
test(documentation_reads_out_the_downstream_list) :-
    documentation_elements(information_for_downstream_providers, Elements, Citations),
    Elements == [intended_tasks_and_type_and_nature_of_ai_systems_for_integration, acceptable_use_policies, date_of_release_and_methods_of_distribution, interaction_with_hardware_or_software_outside_the_model, versions_of_relevant_software, architecture_and_number_of_parameters, modality_and_format_of_inputs_and_outputs, licence, technical_means_required_for_integration, modality_format_and_maximum_size_of_inputs_and_outputs, information_on_training_testing_and_validation_data],
    length(Citations, 14).
test(an_unbound_obligation_reads_out_as_a_wrong_type) :-
    provider_obligation_status([], _, date(2026, 1, 15), Result, Citations),
    Result == input_problems([wrong_type(obligation)]),
    Citations == [].
test(boundary_chapter_five_classification) :-
    read_status(classification_before_chapter_five_applies, not_applicable_on_date),
    read_status(classification_on_the_day_chapter_five_applies, general_purpose_ai_model_with_systemic_risk).
test(boundary_computation_threshold) :-
    read_status(classification_at_the_computation_threshold, general_purpose_ai_model_without_systemic_risk),
    read_status(classification_above_the_computation_threshold, general_purpose_ai_model_with_systemic_risk).
test(boundary_notification_threshold) :-
    read_status(notification_at_the_computation_threshold, no_notification_duty),
    read_status(notification_above_the_computation_threshold, notification_within_the_time_limit).
test(boundary_two_week_day) :-
    read_status(notification_on_the_two_week_day, notification_within_the_time_limit),
    read_status(notification_the_day_after_the_two_week_day, notification_after_the_time_limit).
test(boundary_early_trigger) :-
    read_status(notification_early_trigger_on_16_august_2025, notification_within_the_time_limit),
    read_status(notification_early_trigger_on_17_august_2025, notification_after_the_time_limit).
test(boundary_market_model_notification) :-
    read_status(notification_market_model_on_2_august_2027, notification_within_the_time_limit),
    read_status(notification_market_model_on_3_august_2027, notification_after_the_time_limit).
test(boundary_transitional_obligation) :-
    read_status(obligation_copyright_policy_on_1_august_2027, compliance_required_by_2_august_2027),
    read_status(obligation_copyright_policy_on_2_august_2027, obligation_applies).
test(boundary_chapter_five_obligation) :-
    read_status(obligation_copyright_policy_before_chapter_five, not_applicable_on_date),
    read_status(obligation_copyright_policy_on_the_day_chapter_five_applies, obligation_applies).
test(boundary_leap_day_is_a_day) :-
    read_status(classification_leap_day, general_purpose_ai_model_without_systemic_risk).
test(every_obligation_applies_to_a_model_with_systemic_risk) :-
    profile_of(false, true, false, true, false, Profile),
    findall(Answer, obligation_answer(Profile, date(2026, 1, 15), Answer), Answers),
    length(Answers, 10),
    findall(Result, member(_ - Result, Answers), Results),
    sort(Results, Distinct),
    Distinct == [obligation_applies].
test(open_source_union_model_without_systemic_risk_keeps_three_duties) :-
    profile_of(false, false, true, false, false, Profile),
    findall(Obligation, obligation_answer(Profile, date(2026, 1, 15), Obligation - obligation_applies), Applying),
    Applying == [copyright_policy, training_content_summary, cooperation_with_authorities].
test(the_verdict_carries_a_citation) :-
    gpai_models_profile_for(classification_general_purpose_model, Request),
    decide_gpai_models(Request, gpai_models_verdict(_Status, [_FirstCitation|_OtherCitations])).

cp_test_names([classification_reads_out_with_its_citations, classification_without_reads_out_with_its_citations, notification_reads_out_with_its_citations, no_notification_duty_reads_out_with_its_citations, compliance_required_reads_out_with_its_citations, model_evaluation_not_applying_reads_out_with_its_citations, a_missing_key_reads_out_with_no_citation, a_referral_reads_out_with_its_row_and_pairs, documentation_reads_out_the_technical_list, documentation_reads_out_the_downstream_list, an_unbound_obligation_reads_out_as_a_wrong_type, boundary_chapter_five_classification, boundary_computation_threshold, boundary_notification_threshold, boundary_two_week_day, boundary_early_trigger, boundary_market_model_notification, boundary_transitional_obligation, boundary_chapter_five_obligation, boundary_leap_day_is_a_day, every_obligation_applies_to_a_model_with_systemic_risk, open_source_union_model_without_systemic_risk_keeps_three_duties, the_verdict_carries_a_citation]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
