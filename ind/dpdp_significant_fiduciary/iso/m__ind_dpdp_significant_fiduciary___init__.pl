% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_significant_fiduciary_kernel, [calendar_day_before/2, calendar_day_on_or_after/2, clamped_same_day/4, day_before/2, dpdp_significant_fiduciary_input_problems/2, real_calendar_day/1]).
:- use_module(m__ind_dpdp_significant_fiduciary_citations, [citation/2, implements/1]).
:- use_module(m__ind_dpdp_significant_fiduciary_dpdp_significant_fiduciary, [assessment_period/3, before_notification/0, content_item/2, date/3, decide_dpdp_significant_fiduciary/2, dpdp_significant_fiduciary_checklist/2, dpdp_significant_fiduciary_decision_resolvable/1, dpdp_significant_fiduciary_status/2, dpdp_significant_fiduciary_status_values/1, duplicate_key/1, duty_contents/2, duty_status/4, indeterminate/1, input_problems/1, inputs_relied_on/1, needs_legal_review/2, not_in_force/0, not_required/0, open_textured/2, provenance/2, required/0, required_once_every_twelve_months/0, required_period_not_prescribed/0, twelve_month_period/2, unknown_key/1, wrong_type/1]).
:- use_module(m__ind_dpdp_significant_fiduciary_queries, [algorithmic_due_diligence/0, assessment_and_management_of_risk_to_rights/0, based_in_india/0, data_protection_officer/0, description_of_rights_and_purposes_of_processing/0, dpdp_significant_fiduciary_profile_keys/1, dpdp_significant_fiduciary_what_if/4, grievance_redressal_point_of_contact/0, independent_data_auditor/0, individual_responsible_to_governing_body/0, is_significant_data_fiduciary/0, periodic_audit/0, periodic_impact_assessment/0, processes_specified_personal_data/0, reference_date/0, report_to_board/0, represents_significant_data_fiduciary/0, section_10_in_force_on_reference_date/0, significant_observations_of_assessment_and_audit/0, specified_data_kept_in_india/0, unsure/0]).
:- use_module(m__ind_dpdp_significant_fiduciary_fixtures, [dpdp_significant_fiduciary_assess/2, dpdp_significant_fiduciary_profile_for/2, dpdp_significant_fiduciary_subject/1]).

root_export(algorithmic_due_diligence).
root_export(assessment_and_management_of_risk_to_rights).
root_export(based_in_india).
root_export(before_notification).
root_export(data_protection_officer).
root_export(description_of_rights_and_purposes_of_processing).
root_export(grievance_redressal_point_of_contact).
root_export(independent_data_auditor).
root_export(individual_responsible_to_governing_body).
root_export(is_significant_data_fiduciary).
root_export(not_in_force).
root_export(not_required).
root_export(periodic_audit).
root_export(periodic_impact_assessment).
root_export(processes_specified_personal_data).
root_export(reference_date).
root_export(report_to_board).
root_export(represents_significant_data_fiduciary).
root_export(required).
root_export(required_once_every_twelve_months).
root_export(required_period_not_prescribed).
root_export(section_10_in_force_on_reference_date).
root_export(significant_observations_of_assessment_and_audit).
root_export(specified_data_kept_in_india).
root_export(unsure).
