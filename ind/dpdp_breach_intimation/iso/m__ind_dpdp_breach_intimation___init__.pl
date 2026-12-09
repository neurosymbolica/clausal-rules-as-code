% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_breach_intimation_kernel, [dpdp_breach_intimation_contract_key/2, dpdp_breach_intimation_input_problems/2, dpdp_breach_intimation_real_day_t/2]).
:- use_module(m__ind_dpdp_breach_intimation_citations, [citation/2, implements/1]).
:- use_module(m__ind_dpdp_breach_intimation_dpdp_breach_intimation, [board_intimation/3, board_report_period_end/2, data_principal_intimation/3, decide_dpdp_breach_intimation/2, dpdp_breach_intimation_checklist/2, dpdp_breach_intimation_decision_resolvable/1, dpdp_breach_intimation_status/2, dpdp_breach_intimation_status_values/1, intimation_contents/2]).
:- use_module(m__ind_dpdp_breach_intimation_queries, [acts_as_data_fiduciary/0, became_aware_date/0, board_allowed_longer_period/0, board_initial/0, board_report/0, breach_description_nature_extent_timing/0, breach_description_nature_extent_timing_location_likely_impact/0, business_contact_for_queries/0, content_item/2, data_principal/0, dpdp_breach_intimation_profile_keys/1, dpdp_breach_intimation_what_if/4, duplicate_key/1, facts_events_circumstances_and_reasons/0, findings_on_person_who_caused_breach/0, indeterminate/1, input_problems/1, is_personal_data_breach/0, likely_consequences_for_data_principal/0, mitigation_measures_implemented_or_being_implemented/0, mitigation_measures_implemented_or_proposed/0, needs_legal_review/2, not_in_force/0, not_required/0, provenance/2, remedial_measures_to_prevent_recurrence/0, report_on_data_principal_intimations/0, required/0, required_manner_not_prescribed/0, required_report_within_longer_period_allowed/0, required_report_within_seventy_two_hours/0, safety_measures_data_principal_may_take/0, section_8_6_in_force_when_aware/0, unknown_key/1, unsure/0, updated_detailed_description/0]).
:- use_module(m__ind_dpdp_breach_intimation_fixtures, [dpdp_breach_intimation_assess/2, dpdp_breach_intimation_profile_for/2, dpdp_breach_intimation_subject/1]).

root_export(acts_as_data_fiduciary).
root_export(became_aware_date).
root_export(board_allowed_longer_period).
root_export(board_initial).
root_export(board_report).
root_export(breach_description_nature_extent_timing).
root_export(breach_description_nature_extent_timing_location_likely_impact).
root_export(business_contact_for_queries).
root_export(data_principal).
root_export(facts_events_circumstances_and_reasons).
root_export(findings_on_person_who_caused_breach).
root_export(inputs_relied_on).
root_export(is_personal_data_breach).
root_export(likely_consequences_for_data_principal).
root_export(mitigation_measures_implemented_or_being_implemented).
root_export(mitigation_measures_implemented_or_proposed).
root_export(not_in_force).
root_export(not_required).
root_export(open_textured).
root_export(remedial_measures_to_prevent_recurrence).
root_export(report_on_data_principal_intimations).
root_export(required).
root_export(required_manner_not_prescribed).
root_export(required_report_within_longer_period_allowed).
root_export(required_report_within_seventy_two_hours).
root_export(safety_measures_data_principal_may_take).
root_export(section_8_6_in_force_when_aware).
root_export(unsure).
root_export(updated_detailed_description).
root_export(wrong_type).
