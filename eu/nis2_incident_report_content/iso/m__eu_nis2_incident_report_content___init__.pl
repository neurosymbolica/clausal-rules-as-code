% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_content___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_content_kernel, [nis2_incident_report_content_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_content_citations, [citation/2, implements/1]).
:- use_module(m__eu_nis2_incident_report_content_nis2_incident_report_content, [competent_authority/0, competent_authority_forwards_notification_to_csirt/0, csirt/0, decide_nis2_incident_report_content/2, nis2_incident_report_content_checklist/2, nis2_incident_report_content_decision_resolvable/1, nis2_incident_report_content_status/2, nis2_incident_report_content_status_values/1, no_onward_transmission_duty/0, not_named_for_this_step/0, onward_transmission_duties/3, report_content_items/3, report_content_requirement/4, report_recipient/3, required/0, required_where_applicable/0, required_where_available/0, single_point_of_contact_provided_with_relevant_information/0]).
:- use_module(m__eu_nis2_incident_report_content_queries, [nis2_incident_report_content_profile_keys/1, nis2_incident_report_content_what_if/4]).
:- use_module(m__eu_nis2_incident_report_content_fixtures, [nis2_incident_report_content_assess/2, nis2_incident_report_content_profile_for/2, nis2_incident_report_content_subject/1]).

root_export(applied_and_ongoing_mitigation_measures).
root_export(competent_authority).
root_export(competent_authority_forwards_notification_to_csirt).
root_export(contact_person).
root_export(cross_border_impact).
root_export(csirt).
root_export(detailed_description_including_severity_and_impact).
root_export(duplicate_key).
root_export(duties).
root_export(early_warning).
root_export(final_report).
root_export(final_report_after_handling).
root_export(incident_notification).
root_export(indeterminate).
root_export(indicators_of_compromise).
root_export(information_enabling_determination_of_cross_border_impact).
root_export(initial_assessment_including_severity_and_impact).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(intermediate_report).
root_export(item).
root_export(items).
root_export(member_state_provides_notification_to_competent_authority).
root_export(needs_legal_review).
root_export(no_onward_transmission_duty).
root_export(not_named_for_this_step).
root_export(open_textured).
root_export(possible_cross_border_impact).
root_export(progress_report).
root_export(provenance).
root_export(relevant_status_updates).
root_export(required).
root_export(required_where_applicable).
root_export(required_where_available).
root_export(significant_incident_cross_border_or_cross_sectoral).
root_export(single_point_of_contact_provided_with_relevant_information).
root_export(suspected_unlawful_or_malicious_acts).
root_export(type_of_threat_or_root_cause).
root_export(unknown_key).
root_export(unsure).
root_export(update_of_early_warning_information).
root_export(wrong_type).
