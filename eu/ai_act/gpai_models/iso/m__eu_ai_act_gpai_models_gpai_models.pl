% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_gpai_models_gpai_models, [systemic_risk_classification_status/4, systemic_risk_notification_status/5, provider_obligation_status/5, documentation_elements/3, decide_gpai_models/2, gpai_models_status/2, gpai_models_checklist/2, gpai_models_decision_resolvable/1, gpai_models_status_values/1, not_applicable_on_date/0, not_a_general_purpose_ai_model/0, general_purpose_ai_model_with_systemic_risk/0, general_purpose_ai_model_without_systemic_risk/0, no_notification_duty/0, notification_after_the_time_limit/0, notification_within_the_time_limit/0, obligation_does_not_apply/0, compliance_required_by_2_august_2027/0, obligation_applies/0, intended_tasks_and_type_and_nature_of_ai_systems_for_integration/0, acceptable_use_policies/0, date_of_release_and_methods_of_distribution/0, architecture_and_number_of_parameters/0, modality_and_format_of_inputs_and_outputs/0, licence/0, technical_means_required_for_integration/0, design_specifications_of_the_model_and_training_process/0, detailed_information_on_training_testing_and_validation_data/0, computational_resources_used_for_training/0, known_or_estimated_energy_consumption/0, evaluation_strategies_and_results/0, adversarial_testing_and_model_adaptation_measures/0, system_architecture/0, interaction_with_hardware_or_software_outside_the_model/0, versions_of_relevant_software/0, modality_format_and_maximum_size_of_inputs_and_outputs/0, information_on_training_testing_and_validation_data/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(clausal_dates, [days_between/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__eu_ai_act_gpai_models_kernel, [gpai_models_input_problems/2]).
:- use_module(m__eu_ai_act_gpai_models_citations, [implements/1]).

statutory_date(chapter_five_application, date(2025, 8, 2), cite(eu_reg_2024_1689_art_113_b)).
statutory_date(transitional_compliance, date(2027, 8, 2), cite(eu_reg_2024_1689_art_111_3)).

obligation_row(technical_documentation, open_source_points_a_b, [cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_a)], [cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_a), cite(eu_reg_2024_1689_art_53_2)]).
obligation_row(information_for_downstream_providers, open_source_points_a_b, [cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_b), cite(eu_reg_2024_1689_art_53_1_b_i), cite(eu_reg_2024_1689_art_53_1_b_ii)], [cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_b), cite(eu_reg_2024_1689_art_53_2)]).
obligation_row(copyright_policy, no_exception, [cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_c)], []).
obligation_row(training_content_summary, no_exception, [cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_d)], []).
obligation_row(cooperation_with_authorities, no_exception, [cite(eu_reg_2024_1689_art_53_3)], []).
obligation_row(authorised_representative, authorised_representative_exception, [cite(eu_reg_2024_1689_art_54_1), cite(eu_reg_2024_1689_art_54_2)], [cite(eu_reg_2024_1689_art_54_1), cite(eu_reg_2024_1689_art_54_6)]).
obligation_row(model_evaluation, systemic_risk_only, [cite(eu_reg_2024_1689_art_55_1), cite(eu_reg_2024_1689_art_55_1_a)], [cite(eu_reg_2024_1689_art_55_1), cite(eu_reg_2024_1689_art_55_1_a), cite(eu_reg_2024_1689_art_51_1)]).
obligation_row(systemic_risk_assessment_and_mitigation, systemic_risk_only, [cite(eu_reg_2024_1689_art_55_1), cite(eu_reg_2024_1689_art_55_1_b)], [cite(eu_reg_2024_1689_art_55_1), cite(eu_reg_2024_1689_art_55_1_b), cite(eu_reg_2024_1689_art_51_1)]).
obligation_row(serious_incident_reporting, systemic_risk_only, [cite(eu_reg_2024_1689_art_55_1), cite(eu_reg_2024_1689_art_55_1_c)], [cite(eu_reg_2024_1689_art_55_1), cite(eu_reg_2024_1689_art_55_1_c), cite(eu_reg_2024_1689_art_51_1)]).
obligation_row(cybersecurity_protection, systemic_risk_only, [cite(eu_reg_2024_1689_art_55_1), cite(eu_reg_2024_1689_art_55_1_d)], [cite(eu_reg_2024_1689_art_55_1), cite(eu_reg_2024_1689_art_55_1_d), cite(eu_reg_2024_1689_art_51_1)]).

element_list(technical_documentation, [intended_tasks_and_type_and_nature_of_ai_systems_for_integration, acceptable_use_policies, date_of_release_and_methods_of_distribution, architecture_and_number_of_parameters, modality_and_format_of_inputs_and_outputs, licence, technical_means_required_for_integration, design_specifications_of_the_model_and_training_process, detailed_information_on_training_testing_and_validation_data, computational_resources_used_for_training, known_or_estimated_energy_consumption], [cite(eu_reg_2024_1689_annex_xi), cite(eu_reg_2024_1689_annex_xi_section_1), cite(eu_reg_2024_1689_annex_xi_section_1_1), cite(eu_reg_2024_1689_annex_xi_section_1_1_a), cite(eu_reg_2024_1689_annex_xi_section_1_1_b), cite(eu_reg_2024_1689_annex_xi_section_1_1_c), cite(eu_reg_2024_1689_annex_xi_section_1_1_d), cite(eu_reg_2024_1689_annex_xi_section_1_1_e), cite(eu_reg_2024_1689_annex_xi_section_1_1_f), cite(eu_reg_2024_1689_annex_xi_section_1_2), cite(eu_reg_2024_1689_annex_xi_section_1_2_a), cite(eu_reg_2024_1689_annex_xi_section_1_2_b), cite(eu_reg_2024_1689_annex_xi_section_1_2_c), cite(eu_reg_2024_1689_annex_xi_section_1_2_d), cite(eu_reg_2024_1689_annex_xi_section_1_2_e)]).
element_list(additional_technical_documentation_for_models_with_systemic_risk, [evaluation_strategies_and_results, adversarial_testing_and_model_adaptation_measures, system_architecture], [cite(eu_reg_2024_1689_annex_xi), cite(eu_reg_2024_1689_annex_xi_section_2), cite(eu_reg_2024_1689_annex_xi_section_2_1), cite(eu_reg_2024_1689_annex_xi_section_2_2), cite(eu_reg_2024_1689_annex_xi_section_2_3)]).
element_list(information_for_downstream_providers, [intended_tasks_and_type_and_nature_of_ai_systems_for_integration, acceptable_use_policies, date_of_release_and_methods_of_distribution, interaction_with_hardware_or_software_outside_the_model, versions_of_relevant_software, architecture_and_number_of_parameters, modality_and_format_of_inputs_and_outputs, licence, technical_means_required_for_integration, modality_format_and_maximum_size_of_inputs_and_outputs, information_on_training_testing_and_validation_data], [cite(eu_reg_2024_1689_annex_xii), cite(eu_reg_2024_1689_annex_xii_1), cite(eu_reg_2024_1689_annex_xii_1_a), cite(eu_reg_2024_1689_annex_xii_1_b), cite(eu_reg_2024_1689_annex_xii_1_c), cite(eu_reg_2024_1689_annex_xii_1_d), cite(eu_reg_2024_1689_annex_xii_1_e), cite(eu_reg_2024_1689_annex_xii_1_f), cite(eu_reg_2024_1689_annex_xii_1_g), cite(eu_reg_2024_1689_annex_xii_1_h), cite(eu_reg_2024_1689_annex_xii_2), cite(eu_reg_2024_1689_annex_xii_2_a), cite(eu_reg_2024_1689_annex_xii_2_b), cite(eu_reg_2024_1689_annex_xii_2_c)]).

query_keys(classification, [general_purpose_ai_model, used_for_research_development_or_prototyping_before_being_placed_on_the_market, cumulative_training_computation_in_floating_point_operations, high_impact_capabilities, designated_by_a_commission_decision_as_a_model_with_systemic_risk, commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks]).
query_keys(notification, [general_purpose_ai_model, cumulative_training_computation_in_floating_point_operations, high_impact_capabilities, placed_on_the_market_before_2_august_2025]).
query_keys(obligation, [general_purpose_ai_model, used_for_research_development_or_prototyping_before_being_placed_on_the_market, cumulative_training_computation_in_floating_point_operations, high_impact_capabilities, designated_by_a_commission_decision_as_a_model_with_systemic_risk, commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, parameters_weights_architecture_and_usage_information_made_publicly_available, provider_established_in_a_third_country, placed_on_the_market_before_2_august_2025]).

kind_read_keys(open_source_points_a_b, [general_purpose_ai_model, used_for_research_development_or_prototyping_before_being_placed_on_the_market, cumulative_training_computation_in_floating_point_operations, high_impact_capabilities, designated_by_a_commission_decision_as_a_model_with_systemic_risk, commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, parameters_weights_architecture_and_usage_information_made_publicly_available, placed_on_the_market_before_2_august_2025]).
kind_read_keys(authorised_representative_exception, [general_purpose_ai_model, used_for_research_development_or_prototyping_before_being_placed_on_the_market, cumulative_training_computation_in_floating_point_operations, high_impact_capabilities, designated_by_a_commission_decision_as_a_model_with_systemic_risk, commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, parameters_weights_architecture_and_usage_information_made_publicly_available, provider_established_in_a_third_country, placed_on_the_market_before_2_august_2025]).
kind_read_keys(systemic_risk_only, [general_purpose_ai_model, used_for_research_development_or_prototyping_before_being_placed_on_the_market, cumulative_training_computation_in_floating_point_operations, high_impact_capabilities, designated_by_a_commission_decision_as_a_model_with_systemic_risk, commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, placed_on_the_market_before_2_august_2025]).
kind_read_keys(no_exception, [general_purpose_ai_model, used_for_research_development_or_prototyping_before_being_placed_on_the_market, placed_on_the_market_before_2_august_2025]).

judgement_key(general_purpose_ai_model).
judgement_key(high_impact_capabilities).
judgement_key(released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution).

referral_row(classification, general_purpose_ai_model, cite(eu_reg_2024_1689_art_3_63)).
referral_row(classification, high_impact_capabilities, cite(eu_reg_2024_1689_art_51_1_a)).
referral_row(notification, general_purpose_ai_model, cite(eu_reg_2024_1689_art_3_63)).
referral_row(notification, high_impact_capabilities, cite(eu_reg_2024_1689_art_51_1_a)).
referral_row(obligation, general_purpose_ai_model, cite(eu_reg_2024_1689_art_3_63)).
referral_row(obligation, high_impact_capabilities, cite(eu_reg_2024_1689_art_51_1_a)).
referral_row(obligation, released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, cite(eu_reg_2024_1689_art_53_2)).

not_applicable_on_date.

not_a_general_purpose_ai_model.

general_purpose_ai_model_with_systemic_risk.

general_purpose_ai_model_without_systemic_risk.

no_notification_duty.

notification_after_the_time_limit.

notification_within_the_time_limit.

obligation_does_not_apply.

compliance_required_by_2_august_2027.

obligation_applies.

intended_tasks_and_type_and_nature_of_ai_systems_for_integration.

acceptable_use_policies.

date_of_release_and_methods_of_distribution.

architecture_and_number_of_parameters.

modality_and_format_of_inputs_and_outputs.

licence.

technical_means_required_for_integration.

design_specifications_of_the_model_and_training_process.

detailed_information_on_training_testing_and_validation_data.

computational_resources_used_for_training.

known_or_estimated_energy_consumption.

evaluation_strategies_and_results.

adversarial_testing_and_model_adaptation_measures.

system_architecture.

interaction_with_hardware_or_software_outside_the_model.

versions_of_relevant_software.

modality_format_and_maximum_size_of_inputs_and_outputs.

information_on_training_testing_and_validation_data.

calendar_date_t(Term, Truth) :-
    findall(Term, calendar_day(Term), Found),
    found_truth(Found, Truth).

calendar_day(Term) :-
    nonvar(Term),
    Term = date(Year, Month, Day),
    integer(Year),
    integer(Month),
    integer(Day),
    Year #>= 1,
    Year #< 10000,
    Month #>= 1,
    Month #< 13,
    month_length(Year, Month, LastDay),
    Day #>= 1,
    Day #=< LastDay.

found_truth([], false).
found_truth([_|_], true).

month_length(_, 1, 31).
month_length(Year, 2, 29) :-
    leap_year(Year).
month_length(Year, 2, 28) :-
    common_year(Year).
month_length(_, 3, 31).
month_length(_, 4, 30).
month_length(_, 5, 31).
month_length(_, 6, 30).
month_length(_, 7, 31).
month_length(_, 8, 31).
month_length(_, 9, 30).
month_length(_, 10, 31).
month_length(_, 11, 30).
month_length(_, 12, 31).

leap_year(Year) :-
    0 #= Year mod 400.
leap_year(Year) :-
    0 #= Year mod 4,
    Remainder #= Year mod 100,
    Remainder #> 0.

common_year(Year) :-
    Remainder #= Year mod 4,
    Remainder #> 0.
common_year(Year) :-
    0 #= Year mod 100,
    Remainder #= Year mod 400,
    Remainder #> 0.

argument_problems(true, _, []).
argument_problems(false, Problem, [Problem]).

obligation_atom_t(Obligation, false) :-
    var(Obligation).
obligation_atom_t(Obligation, Truth) :-
    nonvar(Obligation),
    findall(Name, obligation_row(Name, _, _, _), Names),
    memberd_t(Obligation, Names, Truth).

document_atom_t(Document, false) :-
    var(Document).
document_atom_t(Document, Truth) :-
    nonvar(Document),
    findall(Name, element_list(Name, _, _), Names),
    memberd_t(Document, Names, Truth).

notification_date_problems(_, false, _, _, [wrong_type(notification_date)]).
notification_date_problems(false, true, _, _, []).
notification_date_problems(true, true, TriggerDate, NotificationDate, Problems) :-
    implements(eu_reg_2024_1689_art_52_1),
    days_between(NotificationDate, TriggerDate, Offset),
    notification_order_problems(Offset, Problems).

notification_order_problems(Offset, []) :-
    Offset #>= 0.
notification_order_problems(Offset, [wrong_type(notification_date)]) :-
    Offset #< 0.

application_status(AssessmentDate, before_application) :-
    implements(eu_reg_2024_1689_art_113_b),
    statutory_date(chapter_five_application, ApplicationDate, _),
    days_between(AssessmentDate, ApplicationDate, Offset),
    Offset #< 0.
application_status(AssessmentDate, from_application) :-
    implements(eu_reg_2024_1689_art_113_b),
    statutory_date(chapter_five_application, ApplicationDate, _),
    days_between(AssessmentDate, ApplicationDate, Offset),
    Offset #>= 0.

transition_status(AssessmentDate, before_transition_end) :-
    implements(eu_reg_2024_1689_art_111_3),
    statutory_date(transitional_compliance, EndDate, _),
    days_between(AssessmentDate, EndDate, Offset),
    Offset #< 0.
transition_status(AssessmentDate, from_transition_end) :-
    implements(eu_reg_2024_1689_art_111_3),
    statutory_date(transitional_compliance, EndDate, _),
    days_between(AssessmentDate, EndDate, Offset),
    Offset #>= 0.

start_day(TriggerDate, TriggerDate) :-
    implements(eu_reg_2024_1689_art_113_b),
    statutory_date(chapter_five_application, ApplicationDate, _),
    days_between(TriggerDate, ApplicationDate, Offset),
    Offset #>= 0.
start_day(TriggerDate, ApplicationDate) :-
    implements(eu_reg_2024_1689_art_113_b),
    statutory_date(chapter_five_application, ApplicationDate, _),
    days_between(TriggerDate, ApplicationDate, Offset),
    Offset #< 0.

notification_timing(TriggerDate, NotificationDate, timing(WithinTwoWeeks, AfterTransitionEnd)) :-
    implements(eu_reg_2024_1689_art_52_1),
    start_day(TriggerDate, StartDate),
    days_between(NotificationDate, StartDate, Elapsed),
    two_week_truth(Elapsed, WithinTwoWeeks),
    statutory_date(transitional_compliance, EndDate, _),
    days_between(NotificationDate, EndDate, AfterEnd),
    transition_end_truth(AfterEnd, AfterTransitionEnd).

two_week_truth(Elapsed, true) :-
    implements(eu_reg_2024_1689_art_52_1),
    Elapsed #< 15.
two_week_truth(Elapsed, false) :-
    implements(eu_reg_2024_1689_art_52_1),
    Elapsed #> 14.

transition_end_truth(Offset, true) :-
    implements(eu_reg_2024_1689_art_111_3),
    Offset #> 0.
transition_end_truth(Offset, false) :-
    implements(eu_reg_2024_1689_art_111_3),
    Offset #< 1.

value_of(Completion, Key, Value) :-
    member(Key - Value, Completion).

negation(true, false).
negation(false, true).

general_purpose_ai_model_test(Completion, Truth) :-
    implements(eu_reg_2024_1689_art_3_63),
    value_of(Completion, general_purpose_ai_model, Generality),
    research_exception_route(Generality, Completion, Truth).

research_exception_route(false, _, false).
research_exception_route(true, Completion, Truth) :-
    implements(eu_reg_2024_1689_art_3_63),
    value_of(Completion, used_for_research_development_or_prototyping_before_being_placed_on_the_market, Research),
    negation(Research, Truth).

high_impact_test(Completion, Truth) :-
    implements(eu_reg_2024_1689_art_51_2),
    value_of(Completion, cumulative_training_computation_in_floating_point_operations, Computation),
    presumption_truth(Computation, Presumed),
    high_impact_route(Presumed, Completion, Truth).

presumption_truth(Computation, true) :-
    implements(eu_reg_2024_1689_art_51_2),
    Computation #> 10000000000000000000000000.
presumption_truth(Computation, false) :-
    implements(eu_reg_2024_1689_art_51_2),
    Computation #< 10000000000000000000000001.

high_impact_route(true, _, true).
high_impact_route(false, Completion, Truth) :-
    implements(eu_reg_2024_1689_art_51_1_a),
    value_of(Completion, high_impact_capabilities, Truth).

systemic_risk_test(Completion, Truth) :-
    implements(eu_reg_2024_1689_art_51_1),
    value_of(Completion, designated_by_a_commission_decision_as_a_model_with_systemic_risk, Designated),
    designation_route(Designated, Completion, Truth).

designation_route(true, _, true) :-
    implements(eu_reg_2024_1689_art_51_1_b).
designation_route(false, Completion, Truth) :-
    implements(eu_reg_2024_1689_art_52_3),
    high_impact_test(Completion, HighImpact),
    arguments_route(HighImpact, Completion, Truth).

arguments_route(false, _, false).
arguments_route(true, Completion, Truth) :-
    implements(eu_reg_2024_1689_art_52_2),
    value_of(Completion, commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, Accepted),
    negation(Accepted, Truth).

open_source_test(Completion, Truth) :-
    implements(eu_reg_2024_1689_art_53_2),
    value_of(Completion, released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, Licence),
    publication_route(Licence, Completion, Truth).

publication_route(false, _, false).
publication_route(true, Completion, Truth) :-
    implements(eu_reg_2024_1689_art_53_2),
    value_of(Completion, parameters_weights_architecture_and_usage_information_made_publicly_available, Truth).

exception_test(Obligation, Completion, Truth) :-
    obligation_row(Obligation, Kind, _, _),
    exception_by_kind(Kind, Completion, Truth).

exception_by_kind(open_source_points_a_b, Completion, Truth) :-
    implements(eu_reg_2024_1689_art_53_2),
    open_source_test(Completion, OpenSource),
    open_source_route(OpenSource, Completion, Truth).
exception_by_kind(no_exception, _, false) :-
    implements(eu_reg_2024_1689_art_53_1).
exception_by_kind(authorised_representative_exception, Completion, Truth) :-
    implements(eu_reg_2024_1689_art_54_1),
    value_of(Completion, provider_established_in_a_third_country, ThirdCountry),
    authorised_representative_route(ThirdCountry, Completion, Truth).
exception_by_kind(systemic_risk_only, Completion, Truth) :-
    implements(eu_reg_2024_1689_art_55_1),
    systemic_risk_test(Completion, SystemicRisk),
    negation(SystemicRisk, Truth).

open_source_route(false, _, false).
open_source_route(true, Completion, Truth) :-
    implements(eu_reg_2024_1689_art_53_2),
    systemic_risk_test(Completion, SystemicRisk),
    negation(SystemicRisk, Truth).

authorised_representative_route(false, _, true) :-
    implements(eu_reg_2024_1689_art_54_1).
authorised_representative_route(true, Completion, Truth) :-
    implements(eu_reg_2024_1689_art_54_6),
    open_source_test(Completion, OpenSource),
    open_source_route(OpenSource, Completion, Truth).

late_test(_, timing(true, _), false) :-
    implements(eu_reg_2024_1689_art_52_1).
late_test(_, timing(false, true), true) :-
    implements(eu_reg_2024_1689_art_111_3).
late_test(Completion, timing(false, false), Truth) :-
    implements(eu_reg_2024_1689_art_111_3),
    value_of(Completion, placed_on_the_market_before_2_august_2025, Placed),
    negation(Placed, Truth).

ladder(classification(before_application), _, answer(not_applicable_on_date, [cite(eu_reg_2024_1689_art_113_b)])) :-
    implements(eu_reg_2024_1689_art_113_b).
ladder(classification(from_application), Completion, answer(not_a_general_purpose_ai_model, [cite(eu_reg_2024_1689_art_3_63)])) :-
    implements(eu_reg_2024_1689_art_3_63),
    general_purpose_ai_model_test(Completion, false).
ladder(classification(from_application), Completion, answer(general_purpose_ai_model_with_systemic_risk, [cite(eu_reg_2024_1689_art_51_1), cite(eu_reg_2024_1689_art_51_1_a), cite(eu_reg_2024_1689_art_51_1_b), cite(eu_reg_2024_1689_art_51_2), cite(eu_reg_2024_1689_art_52_3), cite(eu_reg_2024_1689_art_52_4)])) :-
    implements(eu_reg_2024_1689_art_51_1),
    general_purpose_ai_model_test(Completion, true),
    systemic_risk_test(Completion, true).
ladder(classification(from_application), Completion, answer(general_purpose_ai_model_without_systemic_risk, [cite(eu_reg_2024_1689_art_51_1), cite(eu_reg_2024_1689_art_51_1_a), cite(eu_reg_2024_1689_art_51_1_b), cite(eu_reg_2024_1689_art_51_2), cite(eu_reg_2024_1689_art_52_2)])) :-
    implements(eu_reg_2024_1689_art_51_1),
    general_purpose_ai_model_test(Completion, true),
    systemic_risk_test(Completion, false).
ladder(notification(_), Completion, answer(not_a_general_purpose_ai_model, [cite(eu_reg_2024_1689_art_3_63)])) :-
    implements(eu_reg_2024_1689_art_3_63),
    value_of(Completion, general_purpose_ai_model, false).
ladder(notification(_), Completion, answer(no_notification_duty, [cite(eu_reg_2024_1689_art_51_1_a), cite(eu_reg_2024_1689_art_51_2), cite(eu_reg_2024_1689_art_52_1)])) :-
    implements(eu_reg_2024_1689_art_52_1),
    value_of(Completion, general_purpose_ai_model, true),
    high_impact_test(Completion, false).
ladder(notification(Timing), Completion, answer(notification_after_the_time_limit, [cite(eu_reg_2024_1689_art_52_1), cite(eu_reg_2024_1689_art_111_3), cite(eu_reg_2024_1689_art_113_b)])) :-
    implements(eu_reg_2024_1689_art_52_1),
    value_of(Completion, general_purpose_ai_model, true),
    high_impact_test(Completion, true),
    late_test(Completion, Timing, true).
ladder(notification(Timing), Completion, answer(notification_within_the_time_limit, [cite(eu_reg_2024_1689_art_52_1), cite(eu_reg_2024_1689_art_111_3), cite(eu_reg_2024_1689_art_113_b)])) :-
    implements(eu_reg_2024_1689_art_52_1),
    value_of(Completion, general_purpose_ai_model, true),
    high_impact_test(Completion, true),
    late_test(Completion, Timing, false).
ladder(obligation(_, before_application, _), _, answer(not_applicable_on_date, [cite(eu_reg_2024_1689_art_113_b)])) :-
    implements(eu_reg_2024_1689_art_113_b).
ladder(obligation(_, from_application, _), Completion, answer(not_a_general_purpose_ai_model, [cite(eu_reg_2024_1689_art_3_63)])) :-
    implements(eu_reg_2024_1689_art_3_63),
    general_purpose_ai_model_test(Completion, false).
ladder(obligation(Obligation, from_application, _), Completion, answer(obligation_does_not_apply, NotApplying)) :-
    implements(eu_reg_2024_1689_art_53_2),
    general_purpose_ai_model_test(Completion, true),
    exception_test(Obligation, Completion, true),
    obligation_row(Obligation, _, _, NotApplying).
ladder(obligation(Obligation, from_application, before_transition_end), Completion, answer(compliance_required_by_2_august_2027, [cite(eu_reg_2024_1689_art_111_3)|Applying])) :-
    implements(eu_reg_2024_1689_art_111_3),
    general_purpose_ai_model_test(Completion, true),
    exception_test(Obligation, Completion, false),
    value_of(Completion, placed_on_the_market_before_2_august_2025, true),
    obligation_row(Obligation, _, Applying, _).
ladder(obligation(Obligation, from_application, _), Completion, answer(obligation_applies, Applying)) :-
    implements(eu_reg_2024_1689_art_53_1),
    general_purpose_ai_model_test(Completion, true),
    exception_test(Obligation, Completion, false),
    value_of(Completion, placed_on_the_market_before_2_august_2025, false),
    obligation_row(Obligation, _, Applying, _).
ladder(obligation(Obligation, from_application, from_transition_end), Completion, answer(obligation_applies, Applying)) :-
    implements(eu_reg_2024_1689_art_111_3),
    general_purpose_ai_model_test(Completion, true),
    exception_test(Obligation, Completion, false),
    value_of(Completion, placed_on_the_market_before_2_august_2025, true),
    obligation_row(Obligation, _, Applying, _).

key_domains([], _, []).
key_domains([Key|Keys], Profile, [Domain|Domains]) :-
    key_domain(Profile, Key, Domain),
    key_domains(Keys, Profile, Domains).

key_domain(Profile, Key, Key - absent - Values) :-
    profile_lacks(Profile, Key),
    absent_values(Key, Values).
key_domain(Profile, Key, Key - Kind - Values) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    given_domain(Value, Kind, Values).

absent_values(cumulative_training_computation_in_floating_point_operations, [0, Above]) :-
    implements(eu_reg_2024_1689_art_51_2),
    Above #= 10000000000000000000000000 + 1.
absent_values(Key, [true, false]) :-
    dif(Key, cumulative_training_computation_in_floating_point_operations).

given_domain(unsure, unsure, [true, false]).
given_domain(Value, fixed, [Value]) :-
    dif(Value, unsure).

completion([], []).
completion([Key - _ - Values|Domains], [Key - Value|Completion]) :-
    member(Value, Values),
    completion(Domains, Completion).

completion_answer(Arguments, Domains, Answer) :-
    completion(Domains, Completion),
    ladder(Arguments, Completion, Answer).

determine(Arguments, Profile, Query, ReadKeys, Result, Citations) :-
    key_domains(ReadKeys, Profile, Domains),
    findall(Answer, completion_answer(Arguments, Domains, Answer), Answers),
    sort(Answers, DistinctAnswers),
    settle(DistinctAnswers, Arguments, Profile, Query, Domains, Result, Citations).

settle([answer(Result, Citations)], _, _, _, _, Result, Citations).
settle([_, _|_], Arguments, Profile, Query, Domains, Result, Citations) :-
    key_informations(Domains, Arguments, Domains, Informations),
    absent_mattering(Informations, Mattering),
    unsettled_answer(Mattering, Informations, Profile, Query, Result, Citations).

unsettled_answer([], Informations, Profile, Query, needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]), []) :-
    unsure_mattering(Informations, [information(Key, unsure, _, _)|_]),
    referral_row(Query, Key, Citation),
    relied_pairs(Query, Profile, Pairs).
unsettled_answer([First|Rest], _, _, _, indeterminate([Key]), []) :-
    standing_keys([First|Rest], [First|Rest], Standing),
    named_key([First|Rest], Standing, Key).

key_informations([], _, _, []).
key_informations([_ - fixed - _|Rest], Arguments, Domains, Informations) :-
    key_informations(Rest, Arguments, Domains, Informations).
key_informations([Key - absent - Values|Rest], Arguments, Domains, [information(Key, absent, Values, Witnesses)|Informations]) :-
    key_witnesses(Arguments, Domains, Key, Values, Witnesses),
    key_informations(Rest, Arguments, Domains, Informations).
key_informations([Key - unsure - Values|Rest], Arguments, Domains, [information(Key, unsure, Values, Witnesses)|Informations]) :-
    key_witnesses(Arguments, Domains, Key, Values, Witnesses),
    key_informations(Rest, Arguments, Domains, Informations).

key_witnesses(Arguments, Domains, Key, [FirstValue, SecondValue], Witnesses) :-
    fix_domain(Domains, Key, FirstValue, FirstDomains),
    findall(Completion, witness(Arguments, FirstDomains, Key, SecondValue, Completion), Witnesses).

witness(Arguments, FirstDomains, Key, SecondValue, Completion) :-
    completion(FirstDomains, Completion),
    ladder(Arguments, Completion, FirstAnswer),
    replace_value(Completion, Key, SecondValue, OtherCompletion),
    ladder(Arguments, OtherCompletion, SecondAnswer),
    dif(FirstAnswer, SecondAnswer).

fix_domain([Key - Kind - _|Rest], Key, Value, [Key - Kind - [Value]|Rest]).
fix_domain([Other - Kind - Values|Rest], Key, Value, [Other - Kind - Values|Fixed]) :-
    dif(Other, Key),
    fix_domain(Rest, Key, Value, Fixed).

replace_value([Key - _|Rest], Key, Value, [Key - Value|Rest]).
replace_value([Other - Given|Rest], Key, Value, [Other - Given|Replaced]) :-
    dif(Other, Key),
    replace_value(Rest, Key, Value, Replaced).

absent_mattering([], []).
absent_mattering([information(Key, absent, Values, [Witness|Witnesses])|Informations], [information(Key, absent, Values, [Witness|Witnesses])|Mattering]) :-
    absent_mattering(Informations, Mattering).
absent_mattering([information(_, absent, _, [])|Informations], Mattering) :-
    absent_mattering(Informations, Mattering).
absent_mattering([information(_, unsure, _, _)|Informations], Mattering) :-
    absent_mattering(Informations, Mattering).

unsure_mattering([], []).
unsure_mattering([information(Key, unsure, Values, [Witness|Witnesses])|Informations], [information(Key, unsure, Values, [Witness|Witnesses])|Mattering]) :-
    unsure_mattering(Informations, Mattering).
unsure_mattering([information(_, unsure, _, [])|Informations], Mattering) :-
    unsure_mattering(Informations, Mattering).
unsure_mattering([information(_, absent, _, _)|Informations], Mattering) :-
    unsure_mattering(Informations, Mattering).

standing_keys([], _, []).
standing_keys([Information|Informations], Mattering, Standing) :-
    findall(Other, behind_member(Information, Mattering, Other), Fronts),
    standing_entry(Fronts, Information, Rest, Standing),
    standing_keys(Informations, Mattering, Rest).

behind_member(Information, Mattering, Other) :-
    member(Other, Mattering),
    behind(Information, Other).

standing_entry([], Information, Rest, [Information|Rest]).
standing_entry([_|_], _, Rest, Rest).

behind(information(Key, absent, KeyDomain, KeyWitnesses), information(OtherKey, absent, OtherDomain, OtherWitnesses)) :-
    dif(Key, OtherKey),
    key_values(KeyWitnesses, OtherKey, OtherValues),
    length(OtherValues, OtherCount),
    length(OtherDomain, OtherDomainCount),
    OtherCount #< OtherDomainCount,
    key_values(OtherWitnesses, Key, KeyValues),
    sort(KeyDomain, SortedKeyDomain),
    KeyValues == SortedKeyDomain.

key_values(Witnesses, Key, Values) :-
    findall(Value, witness_value(Witnesses, Key, Value), AllValues),
    sort(AllValues, Values).

witness_value(Witnesses, Key, Value) :-
    member(Completion, Witnesses),
    member(Key - Value, Completion).

named_key(_, [information(Key, _, _, _)|_], Key).
named_key([information(Key, _, _, _)|_], [], Key).

relied_pairs(Query, Profile, Pairs) :-
    query_keys(Query, Keys),
    findall(Key - Value, relied_pair(Keys, Profile, Key, Value), Pairs).

relied_pair(Keys, Profile, Key, Value) :-
    member(Key, Keys),
    judgement_key(Key),
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value).

systemic_risk_classification_status(Profile, AssessmentDate, Result, Citations) :-
    gpai_models_input_problems(Profile, ProfileProblems),
    calendar_date_t(AssessmentDate, DateIsValid),
    argument_problems(DateIsValid, wrong_type(assessment_date), DateProblems),
    append(ProfileProblems, DateProblems, Problems),
    classification_outcome(Problems, Profile, AssessmentDate, Result, Citations).

classification_outcome([], Profile, AssessmentDate, Result, Citations) :-
    application_status(AssessmentDate, Application),
    query_keys(classification, Keys),
    determine(classification(Application), Profile, classification, Keys, Result, Citations).
classification_outcome([Problem|Problems], _, _, input_problems([Problem|Problems]), []).

systemic_risk_notification_status(Profile, TriggerDate, NotificationDate, Result, Citations) :-
    gpai_models_input_problems(Profile, ProfileProblems),
    calendar_date_t(TriggerDate, TriggerIsValid),
    calendar_date_t(NotificationDate, NotificationIsValid),
    argument_problems(TriggerIsValid, wrong_type(trigger_date), TriggerProblems),
    notification_date_problems(TriggerIsValid, NotificationIsValid, TriggerDate, NotificationDate, NotificationProblems),
    append([ProfileProblems, TriggerProblems, NotificationProblems], Problems),
    notification_outcome(Problems, Profile, TriggerDate, NotificationDate, Result, Citations).

notification_outcome([], Profile, TriggerDate, NotificationDate, Result, Citations) :-
    notification_timing(TriggerDate, NotificationDate, Timing),
    query_keys(notification, Keys),
    determine(notification(Timing), Profile, notification, Keys, Result, Citations).
notification_outcome([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).

provider_obligation_status(Profile, Obligation, AssessmentDate, Result, Citations) :-
    gpai_models_input_problems(Profile, ProfileProblems),
    obligation_atom_t(Obligation, ObligationIsValid),
    argument_problems(ObligationIsValid, wrong_type(obligation), ObligationProblems),
    calendar_date_t(AssessmentDate, DateIsValid),
    argument_problems(DateIsValid, wrong_type(assessment_date), DateProblems),
    append([ProfileProblems, ObligationProblems, DateProblems], Problems),
    obligation_outcome(Problems, Profile, Obligation, AssessmentDate, Result, Citations).

obligation_outcome([], Profile, Obligation, AssessmentDate, Result, Citations) :-
    application_status(AssessmentDate, Application),
    transition_status(AssessmentDate, Transition),
    obligation_row(Obligation, Kind, _, _),
    kind_read_keys(Kind, ReadKeys),
    determine(obligation(Obligation, Application, Transition), Profile, obligation, ReadKeys, Result, Citations).
obligation_outcome([Problem|Problems], _, _, _, input_problems([Problem|Problems]), []).

documentation_elements(Document, Elements, Citations) :-
    document_atom_t(Document, DocumentIsValid),
    documentation_outcome(DocumentIsValid, Document, Elements, Citations).

documentation_outcome(false, _, input_problems([wrong_type(document)]), []).
documentation_outcome(true, technical_documentation, Elements, Citations) :-
    implements(eu_reg_2024_1689_annex_xi_section_1),
    element_list(technical_documentation, Elements, Citations).
documentation_outcome(true, additional_technical_documentation_for_models_with_systemic_risk, Elements, Citations) :-
    implements(eu_reg_2024_1689_annex_xi_section_2),
    element_list(additional_technical_documentation_for_models_with_systemic_risk, Elements, Citations).
documentation_outcome(true, information_for_downstream_providers, Elements, Citations) :-
    implements(eu_reg_2024_1689_annex_xii),
    element_list(information_for_downstream_providers, Elements, Citations).

decide_gpai_models(classification(Profile, AssessmentDate), gpai_models_verdict(Result, Citations)) :-
    systemic_risk_classification_status(Profile, AssessmentDate, Result, Citations).
decide_gpai_models(notification(Profile, TriggerDate, NotificationDate), gpai_models_verdict(Result, Citations)) :-
    systemic_risk_notification_status(Profile, TriggerDate, NotificationDate, Result, Citations).
decide_gpai_models(obligation(Profile, Obligation, AssessmentDate), gpai_models_verdict(Result, Citations)) :-
    provider_obligation_status(Profile, Obligation, AssessmentDate, Result, Citations).
decide_gpai_models(documentation(Document), gpai_models_verdict(Elements, Citations)) :-
    documentation_elements(Document, Elements, Citations).

gpai_models_status(Request, Status) :-
    decide_gpai_models(Request, gpai_models_verdict(Status, _Citations)).

gpai_models_checklist(Request, [item(overall, Status, Citations)|Rows]) :-
    decide_gpai_models(Request, gpai_models_verdict(Status, Citations)),
    findall(item(Key, Status, cite(Key)), member(cite(Key), Citations), Rows).

gpai_models_decision_resolvable(Request) :-
    decide_gpai_models(Request, _Verdict).

gpai_models_status_values([not_applicable_on_date, not_a_general_purpose_ai_model, general_purpose_ai_model_with_systemic_risk, general_purpose_ai_model_without_systemic_risk, no_notification_duty, notification_after_the_time_limit, notification_within_the_time_limit, obligation_does_not_apply, compliance_required_by_2_august_2027, obligation_applies]).

complete_classification_profile(Computation, Designated, Accepted, [attribute(general_purpose_ai_model, true), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, false), attribute(cumulative_training_computation_in_floating_point_operations, Computation), attribute(high_impact_capabilities, false), attribute(designated_by_a_commission_decision_as_a_model_with_systemic_risk, Designated), attribute(commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, Accepted)]).

complete_obligation_profile(SystemicRisk, Licence, ThirdCountry, Placed, [attribute(general_purpose_ai_model, true), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, false), attribute(cumulative_training_computation_in_floating_point_operations, 0), attribute(high_impact_capabilities, false), attribute(designated_by_a_commission_decision_as_a_model_with_systemic_risk, SystemicRisk), attribute(commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, false), attribute(released_under_a_free_and_open_source_licence_allowing_access_usage_modification_and_distribution, Licence), attribute(parameters_weights_architecture_and_usage_information_made_publicly_available, true), attribute(provider_established_in_a_third_country, ThirdCountry), attribute(placed_on_the_market_before_2_august_2025, Placed)]).

test(before_chapter_five_is_not_applicable) :-
    systemic_risk_classification_status([], date(2025, 8, 1), not_applicable_on_date, [cite(eu_reg_2024_1689_art_113_b)]).
test(above_the_threshold_has_systemic_risk) :-
    complete_classification_profile(10000000000000000000000001, false, false, Profile),
    systemic_risk_classification_status(Profile, date(2025, 8, 2), general_purpose_ai_model_with_systemic_risk, _).
test(exactly_the_threshold_has_no_systemic_risk) :-
    complete_classification_profile(10000000000000000000000000, false, false, Profile),
    systemic_risk_classification_status(Profile, date(2026, 1, 1), general_purpose_ai_model_without_systemic_risk, _).
test(accepted_arguments_take_the_model_out) :-
    complete_classification_profile(10000000000000000000000001, false, true, Profile),
    systemic_risk_classification_status(Profile, date(2026, 1, 1), general_purpose_ai_model_without_systemic_risk, _).
test(a_designation_classifies_whatever_the_arguments) :-
    complete_classification_profile(0, true, true, Profile),
    systemic_risk_classification_status(Profile, date(2026, 1, 1), general_purpose_ai_model_with_systemic_risk, _).
test(one_solution_only) :-
    complete_classification_profile(0, true, true, Profile),
    findall(Result - Citations, systemic_risk_classification_status(Profile, date(2026, 1, 1), Result, Citations), Solutions),
    length(Solutions, 1).
test(the_research_key_is_named_first) :-
    systemic_risk_classification_status([attribute(general_purpose_ai_model, true)], date(2026, 1, 1), indeterminate([used_for_research_development_or_prototyping_before_being_placed_on_the_market]), []).
test(the_computation_waits_behind_the_designation) :-
    systemic_risk_classification_status([attribute(general_purpose_ai_model, true), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, false)], date(2026, 1, 1), indeterminate([designated_by_a_commission_decision_as_a_model_with_systemic_risk]), []).
test(an_unsure_definition_is_referred) :-
    Profile = [attribute(general_purpose_ai_model, unsure), attribute(used_for_research_development_or_prototyping_before_being_placed_on_the_market, false), attribute(cumulative_training_computation_in_floating_point_operations, 0), attribute(high_impact_capabilities, false), attribute(designated_by_a_commission_decision_as_a_model_with_systemic_risk, false), attribute(commission_accepted_the_providers_arguments_that_the_model_presents_no_systemic_risks, false)],
    systemic_risk_classification_status(Profile, date(2026, 1, 1), needs_legal_review(open_textured(general_purpose_ai_model, cite(eu_reg_2024_1689_art_3_63)), [inputs_relied_on([general_purpose_ai_model - unsure, high_impact_capabilities - false])]), []).
test(an_unknown_key_is_an_input_problem) :-
    systemic_risk_classification_status([attribute(colour, blue)], date(2026, 1, 1), input_problems([unknown_key(colour)]), []).
test(an_impossible_date_is_an_input_problem) :-
    systemic_risk_classification_status([], date(2026, 2, 30), input_problems([wrong_type(assessment_date)]), []).
test(notification_on_the_two_week_day_is_within) :-
    notification_profile(false, Profile),
    systemic_risk_notification_status(Profile, date(2026, 3, 1), date(2026, 3, 15), notification_within_the_time_limit, _).
test(notification_the_day_after_is_late) :-
    notification_profile(false, Profile),
    systemic_risk_notification_status(Profile, date(2026, 3, 1), date(2026, 3, 16), notification_after_the_time_limit, _).
test(an_early_trigger_counts_from_chapter_five) :-
    notification_profile(false, Profile),
    systemic_risk_notification_status(Profile, date(2025, 7, 1), date(2025, 8, 16), notification_within_the_time_limit, _).
test(a_model_on_the_market_has_until_2_august_2027) :-
    notification_profile(true, Profile),
    systemic_risk_notification_status(Profile, date(2025, 7, 1), date(2027, 8, 2), notification_within_the_time_limit, _).
test(a_model_on_the_market_is_late_after_2_august_2027) :-
    notification_profile(true, Profile),
    systemic_risk_notification_status(Profile, date(2025, 7, 1), date(2027, 8, 3), notification_after_the_time_limit, _).
test(a_notification_before_the_trigger_is_an_input_problem) :-
    notification_profile(false, Profile),
    systemic_risk_notification_status(Profile, date(2026, 3, 1), date(2026, 2, 28), input_problems([wrong_type(notification_date)]), []).
test(no_high_impact_means_no_notification_duty) :-
    systemic_risk_notification_status([attribute(general_purpose_ai_model, true), attribute(cumulative_training_computation_in_floating_point_operations, 5), attribute(high_impact_capabilities, false)], date(2026, 3, 1), date(2026, 3, 2), no_notification_duty, _).
test(copyright_policy_waits_for_2_august_2027) :-
    complete_obligation_profile(false, false, true, true, Profile),
    provider_obligation_status(Profile, copyright_policy, date(2026, 1, 15), compliance_required_by_2_august_2027, [cite(eu_reg_2024_1689_art_111_3), cite(eu_reg_2024_1689_art_53_1), cite(eu_reg_2024_1689_art_53_1_c)]).
test(copyright_policy_applies_from_2_august_2027) :-
    complete_obligation_profile(false, false, true, true, Profile),
    provider_obligation_status(Profile, copyright_policy, date(2027, 8, 2), obligation_applies, _).
test(a_union_provider_needs_no_representative) :-
    complete_obligation_profile(false, false, false, false, Profile),
    provider_obligation_status(Profile, authorised_representative, date(2026, 1, 15), obligation_does_not_apply, [cite(eu_reg_2024_1689_art_54_1), cite(eu_reg_2024_1689_art_54_6)]).
test(a_third_country_provider_needs_a_representative) :-
    complete_obligation_profile(false, false, true, false, Profile),
    provider_obligation_status(Profile, authorised_representative, date(2026, 1, 15), obligation_applies, _).
test(open_source_removes_technical_documentation) :-
    complete_obligation_profile(false, true, true, false, Profile),
    provider_obligation_status(Profile, technical_documentation, date(2026, 1, 15), obligation_does_not_apply, _).
test(open_source_never_removes_it_for_systemic_risk) :-
    complete_obligation_profile(true, true, true, false, Profile),
    provider_obligation_status(Profile, technical_documentation, date(2026, 1, 15), obligation_applies, _).
test(model_evaluation_needs_systemic_risk) :-
    complete_obligation_profile(false, false, true, false, Profile),
    provider_obligation_status(Profile, model_evaluation, date(2026, 1, 15), obligation_does_not_apply, _).
test(an_unknown_obligation_is_an_input_problem) :-
    provider_obligation_status([], swimming, date(2026, 1, 15), input_problems([wrong_type(obligation)]), []).
test(the_definition_is_named_first_for_copyright) :-
    provider_obligation_status([], copyright_policy, date(2026, 1, 15), indeterminate([general_purpose_ai_model]), []).
test(the_additional_documentation_list) :-
    documentation_elements(additional_technical_documentation_for_models_with_systemic_risk, [evaluation_strategies_and_results, adversarial_testing_and_model_adaptation_measures, system_architecture], _).
test(an_unknown_document_is_an_input_problem) :-
    documentation_elements(brochure, input_problems([wrong_type(document)]), []).
test(an_unbound_document_is_an_input_problem) :-
    documentation_elements(_, input_problems([wrong_type(document)]), []).
test(the_checklist_carries_citations) :-
    gpai_models_checklist(classification([], date(2025, 1, 1)), [item(overall, not_applicable_on_date, _), item(eu_reg_2024_1689_art_113_b, not_applicable_on_date, cite(eu_reg_2024_1689_art_113_b))]).

test(before_chapter_five_is_not_indeterminate, fail) :-
    systemic_risk_classification_status([], date(2025, 8, 1), indeterminate(_), _).
test(exactly_the_threshold_is_not_systemic, fail) :-
    complete_classification_profile(10000000000000000000000000, false, false, Profile),
    systemic_risk_classification_status(Profile, date(2026, 1, 1), general_purpose_ai_model_with_systemic_risk, _).
test(notification_the_day_after_is_not_within, fail) :-
    notification_profile(false, Profile),
    systemic_risk_notification_status(Profile, date(2026, 3, 1), date(2026, 3, 16), notification_within_the_time_limit, _).

notification_profile(Placed, [attribute(general_purpose_ai_model, true), attribute(cumulative_training_computation_in_floating_point_operations, 0), attribute(high_impact_capabilities, true), attribute(placed_on_the_market_before_2_august_2025, Placed)]).
