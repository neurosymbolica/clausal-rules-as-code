% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_nis_regulations_incident_reporting___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_kernel, [uk_nis_regulations_incident_reporting_input_problems/2]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_citations, [citation/2, citation_vocabulary/1, implements/1]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_uk_nis_regulations_incident_reporting, [decide_uk_nis_regulations_incident_reporting/2, incident_reporting_steps/2, incident_significance/3, not_significant/0, on_time/0, reporting_step_timeliness/4, significant/0, uk_nis_regulations_incident_reporting_checklist/2, uk_nis_regulations_incident_reporting_decision_resolvable/1, uk_nis_regulations_incident_reporting_status/2, uk_nis_regulations_incident_reporting_status_values/1]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_queries, [digital_service_provider_has_information_to_assess_impact/0, entity_class/0, incident_notification/0, operator_notification_without_undue_delay/0, operator_of_essential_services/0, provider_notification_without_undue_delay/0, relevant_digital_service_provider/0, significant_impact_on_continuity_of_essential_service/0, substantial_impact_on_provision_of_digital_service/0, uk_nis_regulations_incident_reporting_profile_keys/1, uk_nis_regulations_incident_reporting_what_if/4, unsure/0]).
:- use_module(m__uk_uk_nis_regulations_incident_reporting_fixtures, [uk_nis_regulations_incident_reporting_assess/2, uk_nis_regulations_incident_reporting_profile_for/2, uk_nis_regulations_incident_reporting_subject/1]).

root_export(digital_service_provider_has_information_to_assess_impact).
root_export(duplicate_key).
root_export(entity_class).
root_export(hours_after_awareness).
root_export(incident_notification).
root_export(indeterminate).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(late).
root_export(needs_legal_review).
root_export(not_significant).
root_export(on_time).
root_export(open_textured).
root_export(operator_notification_without_undue_delay).
root_export(operator_of_essential_services).
root_export(provenance).
root_export(provider_notification_without_undue_delay).
root_export(relevant_digital_service_provider).
root_export(significant).
root_export(significant_impact_on_continuity_of_essential_service).
root_export(step_due).
root_export(substantial_impact_on_provision_of_digital_service).
root_export(unknown_key).
root_export(unsure).
root_export(wrong_type).
