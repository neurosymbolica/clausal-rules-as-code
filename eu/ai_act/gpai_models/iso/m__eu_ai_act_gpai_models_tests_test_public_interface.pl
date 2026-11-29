% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_gpai_models_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_gpai_models_gpai_models, [systemic_risk_classification_status/4, systemic_risk_notification_status/5, provider_obligation_status/5, documentation_elements/3, decide_gpai_models/2, gpai_models_status/2, gpai_models_checklist/2, gpai_models_decision_resolvable/1, gpai_models_status_values/1]).
:- use_module(m__eu_ai_act_gpai_models_fixtures, [gpai_models_subject/1, gpai_models_profile_for/2, gpai_models_assess/2]).
:- use_module(m__eu_ai_act_gpai_models_queries, [gpai_models_profile_keys/1, gpai_models_what_if/4]).
:- use_module(m__eu_ai_act_gpai_models_kernel, [gpai_models_input_problems/2]).

one_answer(Subject) :-
    findall(Verdict, gpai_models_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

non_empty_checklist(Subject) :-
    gpai_models_profile_for(Subject, Request),
    gpai_models_checklist(Request, [_FirstItem|_OtherItems]).

resolvable(Subject) :-
    gpai_models_profile_for(Subject, Request),
    gpai_models_decision_resolvable(Request).

same_citations(Subject, Expected) :-
    gpai_models_assess(Subject, gpai_models_verdict(_Status, Citations)),
    sort(Citations, SortedCitations),
    sort(Expected, SortedExpected),
    SortedCitations == SortedExpected.

direct_classification_profile(Generality, Research, Computation, Designated, Accepted, [attribute(general_purpose_ai_model, Generality), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, Research), attribute(cumulative_training_computation_in_floating_point_operations, Computation), attribute(high_impact_capabilities, false), attribute(designated_by_a_commission_decision_as_a_model_with_systemic_risk, Designated), attribute(commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, Accepted)]).

direct_notification_profile(Generality, HighImpact, Placed, [attribute(general_purpose_ai_model, Generality), attribute(cumulative_training_computation_in_floating_point_operations, 0), attribute(high_impact_capabilities, HighImpact), attribute(placed_on_the_market_before_2_august_2025, Placed)]).

direct_obligation_profile(Research, ThirdCountry, Placed, [attribute(general_purpose_ai_model, true), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, Research), attribute(cumulative_training_computation_in_floating_point_operations, 0), attribute(high_impact_capabilities, false), attribute(designated_by_a_commission_decision_as_a_model_with_systemic_risk, false), attribute(commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, false), attribute(released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, false), attribute(parameters_weights_architecture_and_usage_information_made_publicly_available, true), attribute(provider_established_in_a_third_country, ThirdCountry), attribute(placed_on_the_market_before_2_august_2025, Placed)]).

test(direct_classification_not_applicable_on_date) :-
    direct_classification_profile(true, false, 0, false, false, Profile),
    systemic_risk_classification_status(Profile, date(2025, 8, 1), not_applicable_on_date, [cite(eu_reg_2024_1689_art_113_b)]).
test(direct_classification_not_a_general_purpose_ai_model) :-
    direct_classification_profile(true, true, 0, false, false, Profile),
    systemic_risk_classification_status(Profile, date(2026, 1, 1), not_a_general_purpose_ai_model, [cite(eu_reg_2024_1689_art_3_63)]).
test(direct_classification_with_systemic_risk) :-
    direct_classification_profile(true, false, 10000000000000000000000001, false, false, Profile),
    systemic_risk_classification_status(Profile, date(2026, 1, 1), general_purpose_ai_model_with_systemic_risk, Citations),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2024_1689_art_51_1), cite(eu_reg_2024_1689_art_51_1_a), cite(eu_reg_2024_1689_art_51_1_b), cite(eu_reg_2024_1689_art_51_2), cite(eu_reg_2024_1689_art_52_3), cite(eu_reg_2024_1689_art_52_4)], Sorted).
test(direct_classification_without_systemic_risk) :-
    direct_classification_profile(true, false, 10000000000000000000000000, false, false, Profile),
    systemic_risk_classification_status(Profile, date(2026, 1, 1), general_purpose_ai_model_without_systemic_risk, Citations),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2024_1689_art_51_1), cite(eu_reg_2024_1689_art_51_1_a), cite(eu_reg_2024_1689_art_51_1_b), cite(eu_reg_2024_1689_art_51_2), cite(eu_reg_2024_1689_art_52_2)], Sorted).
test(direct_classification_indeterminate) :-
    systemic_risk_classification_status([], date(2026, 1, 1), indeterminate([general_purpose_ai_model]), []).
test(direct_classification_input_problems) :-
    systemic_risk_classification_status([], date(2026, 13, 1), input_problems([wrong_type(assessment_date)]), []).
test(direct_classification_has_one_solution) :-
    direct_classification_profile(true, false, 0, true, true, Profile),
    findall(Result - Citations, systemic_risk_classification_status(Profile, date(2026, 1, 1), Result, Citations), Solutions),
    length(Solutions, 1).
test(direct_notification_not_a_general_purpose_ai_model) :-
    direct_notification_profile(false, true, false, Profile),
    systemic_risk_notification_status(Profile, date(2026, 3, 1), date(2026, 3, 2), not_a_general_purpose_ai_model, [cite(eu_reg_2024_1689_art_3_63)]).
test(direct_notification_no_notification_duty) :-
    direct_notification_profile(true, false, false, Profile),
    systemic_risk_notification_status(Profile, date(2026, 3, 1), date(2026, 3, 2), no_notification_duty, _).
test(direct_notification_within_the_time_limit) :-
    direct_notification_profile(true, true, false, Profile),
    systemic_risk_notification_status(Profile, date(2026, 3, 1), date(2026, 3, 15), notification_within_the_time_limit, _).
test(direct_notification_after_the_time_limit) :-
    direct_notification_profile(true, true, false, Profile),
    systemic_risk_notification_status(Profile, date(2026, 3, 1), date(2026, 3, 16), notification_after_the_time_limit, _).
test(direct_notification_input_problems) :-
    direct_notification_profile(true, true, false, Profile),
    systemic_risk_notification_status(Profile, nonsense, date(2026, 3, 16), input_problems([wrong_type(trigger_date)]), []).
test(direct_notification_has_one_solution) :-
    direct_notification_profile(true, true, true, Profile),
    findall(Result - Citations, systemic_risk_notification_status(Profile, date(2025, 7, 1), date(2027, 8, 2), Result, Citations), Solutions),
    length(Solutions, 1).
test(direct_obligation_not_applicable_on_date) :-
    direct_obligation_profile(false, true, false, Profile),
    provider_obligation_status(Profile, copyright_policy, date(2025, 8, 1), not_applicable_on_date, [cite(eu_reg_2024_1689_art_113_b)]).
test(direct_obligation_not_a_general_purpose_ai_model) :-
    direct_obligation_profile(true, true, false, Profile),
    provider_obligation_status(Profile, copyright_policy, date(2026, 1, 15), not_a_general_purpose_ai_model, [cite(eu_reg_2024_1689_art_3_63)]).
test(direct_obligation_does_not_apply) :-
    direct_obligation_profile(false, false, false, Profile),
    provider_obligation_status(Profile, authorised_representative, date(2026, 1, 15), obligation_does_not_apply, [cite(eu_reg_2024_1689_art_54_1), cite(eu_reg_2024_1689_art_54_6)]).
test(direct_obligation_compliance_required_by_2_august_2027) :-
    direct_obligation_profile(false, true, true, Profile),
    provider_obligation_status(Profile, training_content_summary, date(2027, 8, 1), compliance_required_by_2_august_2027, Citations),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2024_1689_art_111_3), cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_d)], Sorted).
test(direct_obligation_applies) :-
    direct_obligation_profile(false, true, true, Profile),
    provider_obligation_status(Profile, training_content_summary, date(2027, 8, 2), obligation_applies, [cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_d)]).
test(direct_obligation_input_problems) :-
    provider_obligation_status([], gardening, date(2026, 2, 30), input_problems([wrong_type(obligation), wrong_type(assessment_date)]), []).
test(direct_obligation_has_one_solution) :-
    direct_obligation_profile(false, false, false, Profile),
    findall(Result - Citations, provider_obligation_status(Profile, cooperation_with_authorities, date(2026, 1, 15), Result, Citations), Solutions),
    length(Solutions, 1).
test(direct_documentation_technical) :-
    documentation_elements(technical_documentation, [intended_tasks_and_type_and_nature_of_ai_systems_for_integration, acceptable_use_policies, date_of_release_and_methods_of_distribution, architecture_and_number_of_parameters, modality_and_format_of_inputs_and_outputs, licence, technical_means_required_for_integration, design_specifications_of_the_model_and_training_process, detailed_information_on_training_testing_and_validation_data, computational_resources_used_for_training, known_or_estimated_energy_consumption], [_|_]).
test(direct_documentation_additional) :-
    documentation_elements(additional_technical_documentation_for_models_with_systemic_risk, [evaluation_strategies_and_results, adversarial_testing_and_model_adaptation_measures, system_architecture], [cite(eu_reg_2024_1689_annex_xi), cite(eu_reg_2024_1689_annex_xi_section_2), cite(eu_reg_2024_1689_annex_xi_section_2_1), cite(eu_reg_2024_1689_annex_xi_section_2_2), cite(eu_reg_2024_1689_annex_xi_section_2_3)]).
test(direct_documentation_downstream) :-
    documentation_elements(information_for_downstream_providers, [intended_tasks_and_type_and_nature_of_ai_systems_for_integration, acceptable_use_policies, date_of_release_and_methods_of_distribution, interaction_with_hardware_or_software_outside_the_model, versions_of_relevant_software, architecture_and_number_of_parameters, modality_and_format_of_inputs_and_outputs, licence, technical_means_required_for_integration, modality_format_and_maximum_size_of_inputs_and_outputs, information_on_training_testing_and_validation_data], [_|_]).
test(direct_documentation_input_problems) :-
    documentation_elements(leaflet, input_problems([wrong_type(document)]), []).
test(direct_documentation_has_one_solution) :-
    findall(Elements - Citations, documentation_elements(technical_documentation, Elements, Citations), Solutions),
    length(Solutions, 1).
test(the_date_constructor_destructures) :-
    Term = date(2026, 1, 15),
    Term = date(Year, Month, Day),
    Year == 2026,
    Month == 1,
    Day == 15.
test(the_provenance_constructor_destructures) :-
    Term = provenance(deciding_clause, [cite(eu_reg_2024_1689_art_51_2)]),
    Term = provenance(Clause, Citations),
    Clause == deciding_clause,
    Citations == [cite(eu_reg_2024_1689_art_51_2)].
test(every_subject_has_exactly_one_answer) :-
    findall(Subject, gpai_models_subject(Subject), Subjects),
    maplist(one_answer, Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, gpai_models_subject(Subject), Subjects),
    maplist(non_empty_checklist, Subjects).
test(every_subject_is_resolvable) :-
    findall(Subject, gpai_models_subject(Subject), Subjects),
    maplist(resolvable, Subjects).
test(final_atom_statuses_are_status_values) :-
    gpai_models_assess(classification_above_the_computation_threshold, gpai_models_verdict(Status, _)),
    gpai_models_status_values(StatusValues),
    member(Status, StatusValues).
test(the_status_projection_agrees_with_the_verdict) :-
    gpai_models_profile_for(obligation_representative_union_provider, Request),
    gpai_models_status(Request, obligation_does_not_apply).
test(the_checklist_carries_the_status_and_citations) :-
    gpai_models_profile_for(classification_above_the_computation_threshold, Request),
    gpai_models_checklist(Request, [item(overall, general_purpose_ai_model_with_systemic_risk, _)|Rows]),
    member(item(eu_reg_2024_1689_art_51_2, general_purpose_ai_model_with_systemic_risk, cite(eu_reg_2024_1689_art_51_2)), Rows).
test(the_profile_key_schema_has_ten_keys) :-
    gpai_models_profile_keys(Keys),
    length(Keys, 10).
test(classification_before_chapter_five_is_not_applicable) :-
    gpai_models_assess(classification_before_chapter_five_applies, gpai_models_verdict(not_applicable_on_date, [cite(eu_reg_2024_1689_art_113_b)])).
test(classification_on_the_day_chapter_five_applies_is_systemic) :-
    gpai_models_assess(classification_on_the_day_chapter_five_applies, gpai_models_verdict(general_purpose_ai_model_with_systemic_risk, _)).
test(classification_above_the_threshold_has_systemic_risk) :-
    gpai_models_assess(classification_above_the_computation_threshold, gpai_models_verdict(general_purpose_ai_model_with_systemic_risk, _)).
test(classification_above_the_threshold_cites_both_routes) :-
    same_citations(classification_above_the_computation_threshold, [cite(eu_reg_2024_1689_art_51_1), cite(eu_reg_2024_1689_art_51_1_a), cite(eu_reg_2024_1689_art_51_1_b), cite(eu_reg_2024_1689_art_51_2), cite(eu_reg_2024_1689_art_52_3), cite(eu_reg_2024_1689_art_52_4)]).
test(classification_at_the_threshold_has_no_systemic_risk) :-
    gpai_models_assess(classification_at_the_computation_threshold, gpai_models_verdict(general_purpose_ai_model_without_systemic_risk, _)).
test(classification_at_the_threshold_cites_the_arguments) :-
    same_citations(classification_at_the_computation_threshold, [cite(eu_reg_2024_1689_art_51_1), cite(eu_reg_2024_1689_art_51_1_a), cite(eu_reg_2024_1689_art_51_1_b), cite(eu_reg_2024_1689_art_51_2), cite(eu_reg_2024_1689_art_52_2)]).
test(classification_with_accepted_arguments_has_no_systemic_risk) :-
    gpai_models_assess(classification_with_accepted_arguments, gpai_models_verdict(general_purpose_ai_model_without_systemic_risk, _)).
test(classification_designated_has_systemic_risk_whatever_the_arguments) :-
    gpai_models_assess(classification_designated_by_the_commission, gpai_models_verdict(general_purpose_ai_model_with_systemic_risk, _)).
test(classification_research_model_is_not_general_purpose) :-
    gpai_models_assess(classification_research_model, gpai_models_verdict(not_a_general_purpose_ai_model, [cite(eu_reg_2024_1689_art_3_63)])).
test(classification_not_general_purpose) :-
    gpai_models_assess(classification_not_general_purpose, gpai_models_verdict(not_a_general_purpose_ai_model, _)).
test(classification_general_purpose_model_is_without_systemic_risk) :-
    gpai_models_assess(classification_general_purpose_model, gpai_models_verdict(general_purpose_ai_model_without_systemic_risk, _)).
test(classification_names_the_research_key) :-
    gpai_models_assess(classification_research_key_missing, gpai_models_verdict(indeterminate([used_for_research_development_or_prototyping_before_being_placed_on_the_market]), [])).
test(classification_refers_an_unsure_definition) :-
    gpai_models_assess(classification_definition_unsure, gpai_models_verdict(needs_legal_review(open_textured(general_purpose_ai_model, cite(eu_reg_2024_1689_art_3_63)), [inputs_relied_on([general_purpose_ai_model - unsure, high_impact_capabilities - false])]), [])).
test(classification_unknown_key_is_an_input_problem) :-
    gpai_models_assess(classification_unknown_key, gpai_models_verdict(input_problems([unknown_key(colour)]), [])).
test(classification_duplicate_key_is_an_input_problem) :-
    gpai_models_assess(classification_duplicate_key, gpai_models_verdict(input_problems([duplicate_key(general_purpose_ai_model)]), [])).
test(classification_impossible_date_is_an_input_problem) :-
    gpai_models_assess(classification_impossible_date, gpai_models_verdict(input_problems([wrong_type(assessment_date)]), [])).
test(classification_leap_day_is_a_real_day) :-
    gpai_models_assess(classification_leap_day, gpai_models_verdict(general_purpose_ai_model_without_systemic_risk, _)).
test(notification_on_the_two_week_day_is_within) :-
    gpai_models_assess(notification_on_the_two_week_day, gpai_models_verdict(notification_within_the_time_limit, _)).
test(notification_within_cites_its_provisions) :-
    same_citations(notification_on_the_two_week_day, [cite(eu_reg_2024_1689_art_52_1), cite(eu_reg_2024_1689_art_111_3), cite(eu_reg_2024_1689_art_113_b)]).
test(notification_the_day_after_is_late) :-
    gpai_models_assess(notification_the_day_after_the_two_week_day, gpai_models_verdict(notification_after_the_time_limit, _)).
test(notification_early_trigger_counts_from_2_august_2025) :-
    gpai_models_assess(notification_early_trigger_on_16_august_2025, gpai_models_verdict(notification_within_the_time_limit, _)).
test(notification_early_trigger_late_on_17_august_2025) :-
    gpai_models_assess(notification_early_trigger_on_17_august_2025, gpai_models_verdict(notification_after_the_time_limit, _)).
test(notification_market_model_in_time_on_2_august_2027) :-
    gpai_models_assess(notification_market_model_on_2_august_2027, gpai_models_verdict(notification_within_the_time_limit, _)).
test(notification_market_model_late_on_3_august_2027) :-
    gpai_models_assess(notification_market_model_on_3_august_2027, gpai_models_verdict(notification_after_the_time_limit, _)).
test(notification_at_the_threshold_has_no_duty) :-
    gpai_models_assess(notification_at_the_computation_threshold, gpai_models_verdict(no_notification_duty, _)).
test(notification_no_duty_cites_its_provisions) :-
    same_citations(notification_at_the_computation_threshold, [cite(eu_reg_2024_1689_art_51_1_a), cite(eu_reg_2024_1689_art_51_2), cite(eu_reg_2024_1689_art_52_1)]).
test(notification_above_the_threshold_has_a_duty) :-
    gpai_models_assess(notification_above_the_computation_threshold, gpai_models_verdict(notification_within_the_time_limit, _)).
test(notification_not_general_purpose) :-
    gpai_models_assess(notification_not_general_purpose, gpai_models_verdict(not_a_general_purpose_ai_model, [cite(eu_reg_2024_1689_art_3_63)])).
test(notification_before_the_trigger_is_an_input_problem) :-
    gpai_models_assess(notification_before_the_trigger, gpai_models_verdict(input_problems([wrong_type(notification_date)]), [])).
test(notification_on_the_trigger_day_is_within) :-
    gpai_models_assess(notification_on_the_trigger_day, gpai_models_verdict(notification_within_the_time_limit, _)).
test(copyright_policy_waits_on_1_august_2027) :-
    gpai_models_assess(obligation_copyright_policy_on_1_august_2027, gpai_models_verdict(compliance_required_by_2_august_2027, _)).
test(copyright_policy_waiting_cites_the_transition) :-
    same_citations(obligation_copyright_policy_on_1_august_2027, [cite(eu_reg_2024_1689_art_111_3), cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_c)]).
test(copyright_policy_applies_on_2_august_2027) :-
    gpai_models_assess(obligation_copyright_policy_on_2_august_2027, gpai_models_verdict(obligation_applies, [cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_c)])).
test(copyright_policy_before_chapter_five_is_not_applicable) :-
    gpai_models_assess(obligation_copyright_policy_before_chapter_five, gpai_models_verdict(not_applicable_on_date, [cite(eu_reg_2024_1689_art_113_b)])).
test(copyright_policy_applies_on_the_day_chapter_five_applies) :-
    gpai_models_assess(obligation_copyright_policy_on_the_day_chapter_five_applies, gpai_models_verdict(obligation_applies, _)).
test(a_union_provider_needs_no_representative) :-
    gpai_models_assess(obligation_representative_union_provider, gpai_models_verdict(obligation_does_not_apply, _)).
test(the_representative_exception_cites_both_paragraphs) :-
    same_citations(obligation_representative_union_provider, [cite(eu_reg_2024_1689_art_54_1), cite(eu_reg_2024_1689_art_54_6)]).
test(a_third_country_provider_needs_a_representative) :-
    gpai_models_assess(obligation_representative_third_country_provider, gpai_models_verdict(obligation_applies, _)).
test(an_open_source_model_needs_no_representative) :-
    gpai_models_assess(obligation_representative_open_source, gpai_models_verdict(obligation_does_not_apply, _)).
test(open_source_removes_technical_documentation) :-
    gpai_models_assess(obligation_technical_documentation_open_source, gpai_models_verdict(obligation_does_not_apply, _)).
test(a_closed_licence_keeps_technical_documentation) :-
    gpai_models_assess(obligation_technical_documentation_closed_licence, gpai_models_verdict(obligation_applies, _)).
test(systemic_risk_keeps_technical_documentation) :-
    gpai_models_assess(obligation_technical_documentation_open_source_with_systemic_risk, gpai_models_verdict(obligation_applies, _)).
test(model_evaluation_needs_systemic_risk) :-
    gpai_models_assess(obligation_model_evaluation_without_systemic_risk, gpai_models_verdict(obligation_does_not_apply, _)).
test(model_evaluation_applies_with_systemic_risk) :-
    gpai_models_assess(obligation_model_evaluation_with_systemic_risk, gpai_models_verdict(obligation_applies, _)).
test(a_research_model_has_no_cooperation_duty) :-
    gpai_models_assess(obligation_cooperation_research_model, gpai_models_verdict(not_a_general_purpose_ai_model, [cite(eu_reg_2024_1689_art_3_63)])).
test(an_unknown_obligation_is_an_input_problem) :-
    gpai_models_assess(obligation_unknown_obligation, gpai_models_verdict(input_problems([wrong_type(obligation)]), [])).
test(the_definition_is_named_first) :-
    gpai_models_assess(obligation_definition_missing, gpai_models_verdict(indeterminate([general_purpose_ai_model]), [])).
test(an_unsure_licence_is_referred) :-
    gpai_models_assess(obligation_technical_documentation_licence_unsure, gpai_models_verdict(needs_legal_review(open_textured(released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, cite(eu_reg_2024_1689_art_53_2)), [inputs_relied_on([general_purpose_ai_model - true, high_impact_capabilities - false, released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution - unsure])]), [])).
test(an_unsure_licence_for_the_representative_cites_article_53_2) :-
    gpai_models_assess(obligation_representative_licence_unsure, gpai_models_verdict(needs_legal_review(open_textured(released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, cite(eu_reg_2024_1689_art_53_2)), [inputs_relied_on(_)]), [])).
test(the_technical_documentation_list) :-
    gpai_models_assess(documentation_technical, gpai_models_verdict([intended_tasks_and_type_and_nature_of_ai_systems_for_integration, acceptable_use_policies, date_of_release_and_methods_of_distribution, architecture_and_number_of_parameters, modality_and_format_of_inputs_and_outputs, licence, technical_means_required_for_integration, design_specifications_of_the_model_and_training_process, detailed_information_on_training_testing_and_validation_data, computational_resources_used_for_training, known_or_estimated_energy_consumption], [_|_])).
test(the_additional_documentation_list) :-
    gpai_models_assess(documentation_additional_for_systemic_risk, gpai_models_verdict([evaluation_strategies_and_results, adversarial_testing_and_model_adaptation_measures, system_architecture], [cite(eu_reg_2024_1689_annex_xi), cite(eu_reg_2024_1689_annex_xi_section_2), cite(eu_reg_2024_1689_annex_xi_section_2_1), cite(eu_reg_2024_1689_annex_xi_section_2_2), cite(eu_reg_2024_1689_annex_xi_section_2_3)])).
test(the_downstream_information_list) :-
    gpai_models_assess(documentation_downstream_providers, gpai_models_verdict([intended_tasks_and_type_and_nature_of_ai_systems_for_integration, acceptable_use_policies, date_of_release_and_methods_of_distribution, interaction_with_hardware_or_software_outside_the_model, versions_of_relevant_software, architecture_and_number_of_parameters, modality_and_format_of_inputs_and_outputs, licence, technical_means_required_for_integration, modality_format_and_maximum_size_of_inputs_and_outputs, information_on_training_testing_and_validation_data], [_|_])).
test(an_unknown_document_is_an_input_problem) :-
    gpai_models_assess(documentation_brochure, gpai_models_verdict(input_problems([wrong_type(document)]), [])).
test(an_unbound_document_is_an_input_problem) :-
    decide_gpai_models(documentation(_), gpai_models_verdict(input_problems([wrong_type(document)]), [])).
test(what_if_the_computation_is_exactly_the_threshold) :-
    gpai_models_profile_for(classification_above_the_computation_threshold, Request),
    gpai_models_what_if(Request, cumulative_training_computation_in_floating_point_operations, 10000000000000000000000000, general_purpose_ai_model_without_systemic_risk).
test(what_if_the_model_has_no_high_impact_capabilities) :-
    gpai_models_profile_for(notification_on_the_two_week_day, Request),
    gpai_models_what_if(Request, high_impact_capabilities, false, no_notification_duty).
test(what_if_the_research_key_is_given_names_the_next_key) :-
    gpai_models_profile_for(classification_research_key_missing, Request),
    gpai_models_what_if(Request, used_for_research_development_or_prototyping_before_being_placed_on_the_market, false, indeterminate([designated_by_a_commission_decision_as_a_model_with_systemic_risk])).
test(what_if_the_provider_is_in_the_union) :-
    gpai_models_profile_for(obligation_representative_third_country_provider, Request),
    gpai_models_what_if(Request, provider_established_in_a_third_country, false, obligation_does_not_apply).
test(a_well_formed_profile_has_no_problem) :-
    gpai_models_input_problems([attribute(general_purpose_ai_model, unsure), attribute(cumulative_training_computation_in_floating_point_operations, 10000000000000000000000001)], Problems),
    Problems == [].
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    gpai_models_input_problems(notalist, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_a_profile) :-
    gpai_models_input_problems([attribute(general_purpose_ai_model, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_a_profile) :-
    gpai_models_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_value_is_a_wrong_type) :-
    gpai_models_input_problems([attribute(general_purpose_ai_model, _)], Problems),
    Problems == [wrong_type(general_purpose_ai_model)].
test(a_number_key_is_an_unknown_key) :-
    gpai_models_input_problems([attribute(7, true)], Problems),
    Problems == [unknown_key(7)].
test(a_negative_computation_is_a_wrong_type) :-
    gpai_models_input_problems([attribute(cumulative_training_computation_in_floating_point_operations, -1)], Problems),
    Problems == [wrong_type(cumulative_training_computation_in_floating_point_operations)].
test(problems_come_in_contract_order_then_unknown_keys) :-
    gpai_models_input_problems([attribute(colour, blue), attribute(provider_established_in_a_third_country, unsure), attribute(general_purpose_ai_model, maybe)], Problems),
    Problems == [wrong_type(general_purpose_ai_model), wrong_type(provider_established_in_a_third_country), unknown_key(colour)].

test(direct_classification_without_systemic_risk_is_not_with, fail) :-
    direct_classification_profile(true, false, 10000000000000000000000000, false, false, Profile),
    systemic_risk_classification_status(Profile, date(2026, 1, 1), general_purpose_ai_model_with_systemic_risk, _).
test(direct_notification_after_is_not_within, fail) :-
    direct_notification_profile(true, true, false, Profile),
    systemic_risk_notification_status(Profile, date(2026, 3, 1), date(2026, 3, 16), notification_within_the_time_limit, _).
test(direct_obligation_applies_is_not_waiting, fail) :-
    direct_obligation_profile(false, true, true, Profile),
    provider_obligation_status(Profile, training_content_summary, date(2027, 8, 2), compliance_required_by_2_august_2027, _).
test(classification_before_chapter_five_is_not_systemic, fail) :-
    gpai_models_assess(classification_before_chapter_five_applies, gpai_models_verdict(general_purpose_ai_model_with_systemic_risk, _)).
test(classification_on_the_day_chapter_five_applies_is_applicable, fail) :-
    gpai_models_assess(classification_on_the_day_chapter_five_applies, gpai_models_verdict(not_applicable_on_date, _)).
test(classification_at_the_threshold_is_not_systemic, fail) :-
    gpai_models_assess(classification_at_the_computation_threshold, gpai_models_verdict(general_purpose_ai_model_with_systemic_risk, _)).
test(classification_general_purpose_model_is_a_model, fail) :-
    gpai_models_assess(classification_general_purpose_model, gpai_models_verdict(not_a_general_purpose_ai_model, _)).
test(classification_leap_day_is_no_input_problem, fail) :-
    gpai_models_assess(classification_leap_day, gpai_models_verdict(input_problems(_), _)).
test(notification_on_the_two_week_day_is_not_late, fail) :-
    gpai_models_assess(notification_on_the_two_week_day, gpai_models_verdict(notification_after_the_time_limit, _)).
test(notification_the_day_after_is_not_within, fail) :-
    gpai_models_assess(notification_the_day_after_the_two_week_day, gpai_models_verdict(notification_within_the_time_limit, _)).
test(notification_above_the_threshold_is_not_free_of_duty, fail) :-
    gpai_models_assess(notification_above_the_computation_threshold, gpai_models_verdict(no_notification_duty, _)).
test(copyright_policy_does_not_yet_apply_on_1_august_2027, fail) :-
    gpai_models_assess(obligation_copyright_policy_on_1_august_2027, gpai_models_verdict(obligation_applies, _)).
test(a_third_country_provider_is_not_excepted, fail) :-
    gpai_models_assess(obligation_representative_third_country_provider, gpai_models_verdict(obligation_does_not_apply, _)).
test(systemic_risk_is_not_excepted, fail) :-
    gpai_models_assess(obligation_technical_documentation_open_source_with_systemic_risk, gpai_models_verdict(obligation_does_not_apply, _)).
test(what_if_the_computation_is_exactly_the_threshold_is_not_systemic, fail) :-
    gpai_models_profile_for(classification_above_the_computation_threshold, Request),
    gpai_models_what_if(Request, cumulative_training_computation_in_floating_point_operations, 10000000000000000000000000, general_purpose_ai_model_with_systemic_risk).

cp_test_names([direct_classification_not_applicable_on_date, direct_classification_not_a_general_purpose_ai_model, direct_classification_with_systemic_risk, direct_classification_without_systemic_risk, direct_classification_indeterminate, direct_classification_input_problems, direct_classification_has_one_solution, direct_notification_not_a_general_purpose_ai_model, direct_notification_no_notification_duty, direct_notification_within_the_time_limit, direct_notification_after_the_time_limit, direct_notification_input_problems, direct_notification_has_one_solution, direct_obligation_not_applicable_on_date, direct_obligation_not_a_general_purpose_ai_model, direct_obligation_does_not_apply, direct_obligation_compliance_required_by_2_august_2027, direct_obligation_applies, direct_obligation_input_problems, direct_obligation_has_one_solution, direct_documentation_technical, direct_documentation_additional, direct_documentation_downstream, direct_documentation_input_problems, direct_documentation_has_one_solution, the_date_constructor_destructures, the_provenance_constructor_destructures, every_subject_has_exactly_one_answer, every_subject_has_a_non_empty_checklist, every_subject_is_resolvable, final_atom_statuses_are_status_values, the_status_projection_agrees_with_the_verdict, the_checklist_carries_the_status_and_citations, the_profile_key_schema_has_ten_keys, classification_before_chapter_five_is_not_applicable, classification_on_the_day_chapter_five_applies_is_systemic, classification_above_the_threshold_has_systemic_risk, classification_above_the_threshold_cites_both_routes, classification_at_the_threshold_has_no_systemic_risk, classification_at_the_threshold_cites_the_arguments, classification_with_accepted_arguments_has_no_systemic_risk, classification_designated_has_systemic_risk_whatever_the_arguments, classification_research_model_is_not_general_purpose, classification_not_general_purpose, classification_general_purpose_model_is_without_systemic_risk, classification_names_the_research_key, classification_refers_an_unsure_definition, classification_unknown_key_is_an_input_problem, classification_duplicate_key_is_an_input_problem, classification_impossible_date_is_an_input_problem, classification_leap_day_is_a_real_day, notification_on_the_two_week_day_is_within, notification_within_cites_its_provisions, notification_the_day_after_is_late, notification_early_trigger_counts_from_2_august_2025, notification_early_trigger_late_on_17_august_2025, notification_market_model_in_time_on_2_august_2027, notification_market_model_late_on_3_august_2027, notification_at_the_threshold_has_no_duty, notification_no_duty_cites_its_provisions, notification_above_the_threshold_has_a_duty, notification_not_general_purpose, notification_before_the_trigger_is_an_input_problem, notification_on_the_trigger_day_is_within, copyright_policy_waits_on_1_august_2027, copyright_policy_waiting_cites_the_transition, copyright_policy_applies_on_2_august_2027, copyright_policy_before_chapter_five_is_not_applicable, copyright_policy_applies_on_the_day_chapter_five_applies, a_union_provider_needs_no_representative, the_representative_exception_cites_both_paragraphs, a_third_country_provider_needs_a_representative, an_open_source_model_needs_no_representative, open_source_removes_technical_documentation, a_closed_licence_keeps_technical_documentation, systemic_risk_keeps_technical_documentation, model_evaluation_needs_systemic_risk, model_evaluation_applies_with_systemic_risk, a_research_model_has_no_cooperation_duty, an_unknown_obligation_is_an_input_problem, the_definition_is_named_first, an_unsure_licence_is_referred, an_unsure_licence_for_the_representative_cites_article_53_2, the_technical_documentation_list, the_additional_documentation_list, the_downstream_information_list, an_unknown_document_is_an_input_problem, an_unbound_document_is_an_input_problem, what_if_the_computation_is_exactly_the_threshold, what_if_the_model_has_no_high_impact_capabilities, what_if_the_research_key_is_given_names_the_next_key, what_if_the_provider_is_in_the_union, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_not_a_profile, a_partial_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, an_unbound_value_is_a_wrong_type, a_number_key_is_an_unknown_key, a_negative_computation_is_a_wrong_type, problems_come_in_contract_order_then_unknown_keys]).
cp_test_fail_names([direct_classification_without_systemic_risk_is_not_with, direct_notification_after_is_not_within, direct_obligation_applies_is_not_waiting, classification_before_chapter_five_is_not_systemic, classification_on_the_day_chapter_five_applies_is_applicable, classification_at_the_threshold_is_not_systemic, classification_general_purpose_model_is_a_model, classification_leap_day_is_no_input_problem, notification_on_the_two_week_day_is_not_late, notification_the_day_after_is_not_within, notification_above_the_threshold_is_not_free_of_duty, copyright_policy_does_not_yet_apply_on_1_august_2027, a_third_country_provider_is_not_excepted, systemic_risk_is_not_excepted, what_if_the_computation_is_exactly_the_threshold_is_not_systemic]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
