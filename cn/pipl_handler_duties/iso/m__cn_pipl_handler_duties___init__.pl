% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_handler_duties___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_handler_duties_kernel, [pipl_handler_duties_input_problems/2]).
:- use_module(m__cn_pipl_handler_duties_citations, [citation/2, citation_vocabulary/1, duty_primary_citation/2, implements/1]).
:- use_module(m__cn_pipl_handler_duties_answer_shape, [answer_shape/1, duty_status/4]).
:- use_module(m__cn_pipl_handler_duties_pipl_handler_duties, [content_item/2, decide_pipl_handler_duties/2, duplicate_key/1, duty_contents/2, indeterminate/1, input_problems/1, inputs_relied_on/1, needs_legal_review/2, not_in_force/0, not_required/0, notice_may_be_omitted/0, open_textured/2, pinned_text_not_applicable/0, pipl_handler_duties_checklist/2, pipl_handler_duties_decision_resolvable/1, pipl_handler_duties_status/2, pipl_handler_duties_status_values/1, provenance/2, required/0, required_for_at_least_three_years/0, required_immediately/0, required_in_advance/0, unknown_key/1, wrong_type/1]).
:- use_module(m__cn_pipl_handler_duties_queries, [pipl_handler_duties_profile_keys/1, pipl_handler_duties_what_if/4]).
:- use_module(m__cn_pipl_handler_duties_fixtures, [pipl_handler_duties_assess/2, pipl_handler_duties_profile_for/2, pipl_handler_duties_subject/1]).

root_export(analyses_or_evaluates_individuals_in_china).
root_export(assessment_record_retention).
root_export(because).
root_export(breach_notice).
root_export(breach_notice_to_department).
root_export(breach_notice_to_individuals).
root_export(breach_remedial_measures).
root_export(categories_causes_and_possible_harm).
root_export(china_representative).
root_export(classified_management_of_personal_information).
root_export(compliance_audit).
root_export(compliance_measures).
root_export(compliance_system_and_independent_supervisory_body).
root_export(decides_purposes_and_means).
root_export(department_required_individual_notice).
root_export(duty).
root_export(encryption_and_de_identification_security_measures).
root_export(entrusted_party_safeguards).
root_export(entrusts_processing).
root_export(handler_contact_details).
root_export(handler_located_outside_china).
root_export(harm_effectively_avoided).
root_export(impact_assessment).
root_export(impact_on_rights_and_security_risks).
root_export(important_platform_handler).
root_export(incident_occurred_or_possible).
root_export(internal_management_rules_and_operating_procedures).
root_export(large_platform_obligations).
root_export(lawfulness_effectiveness_and_proportionality_of_protection_measures).
root_export(lawfulness_legitimacy_and_necessity_of_purpose_and_method).
root_export(makes_personal_information_public).
root_export(no_duty).
root_export(no_text).
root_export(not_in_force).
root_export(not_required).
root_export(notice_may_be_omitted).
root_export(offers_products_or_services_to_individuals_in_china).
root_export(officer_contact_details).
root_export(operating_permissions_and_staff_security_training).
root_export(other_case_prescribed_by_law).
root_export(other_measures_prescribed_by_law).
root_export(other_significant_impact_processing).
root_export(personal_information_of_individuals_in_china).
root_export(pinned_articles_unamended_on_reference_date).
root_export(pinned_text_not_applicable).
root_export(platform_rules_for_providers_on_the_platform).
root_export(processes_on_entrustment).
root_export(processes_sensitive_personal_information).
root_export(protection_officer).
root_export(provides_outside_china).
root_export(provides_to_another_handler).
root_export(reaches_officer_quantity).
root_export(reference_date).
root_export(regular_social_responsibility_report).
root_export(remedial_measures_and_steps_individuals_can_take).
root_export(required).
root_export(required_for_at_least_three_years).
root_export(required_immediately).
root_export(required_in_advance).
root_export(security_incident_emergency_plan).
root_export(stop_services_to_providers_in_serious_violation).
root_export(unsure).
root_export(uses_automated_decision_making).
