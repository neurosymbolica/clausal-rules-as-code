% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_duaa_complaints_to_controllers___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_kernel, [uk_duaa_complaints_to_controllers_input_problems/2]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_citations, [citation/2, implements/1]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_uk_duaa_complaints_to_controllers, [acknowledgement_status/6, decide_uk_duaa_complaints_to_controllers/2, facilitation_duty_status/3, outcome_information_status/4, response_steps_status/4, uk_duaa_complaints_to_controllers_checklist/2, uk_duaa_complaints_to_controllers_decision_resolvable/1, uk_duaa_complaints_to_controllers_status/2, uk_duaa_complaints_to_controllers_status_values/1]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_queries, [acknowledged_after_period/0, acknowledged_within_period/0, acknowledgement_period_expired/0, acknowledgement_period_running/0, appropriate_response_steps_taken_without_undue_delay/0, complainant_informed_about_progress/0, complainant_informed_of_outcome_without_undue_delay/0, complaint_received_before_19_june_2026/0, complaint_received_under_section_164a/0, duty_met/0, duty_not_met/0, enquiries_made_to_extent_appropriate/0, is_a_controller/0, not_a_complaint_under_section_164a/0, not_a_controller/0, not_acknowledged/0, steps_taken_to_facilitate_complaints/0, uk_duaa_complaints_to_controllers_profile_keys/1, uk_duaa_complaints_to_controllers_what_if/4, unsure/0]).
:- use_module(m__uk_uk_duaa_complaints_to_controllers_fixtures, [uk_duaa_complaints_to_controllers_assess/2, uk_duaa_complaints_to_controllers_profile_for/2, uk_duaa_complaints_to_controllers_subject/1]).

root_export(acknowledged_after_period).
root_export(acknowledged_within_period).
root_export(acknowledgement_period_expired).
root_export(acknowledgement_period_running).
root_export(appropriate_response_steps_taken_without_undue_delay).
root_export(complainant_informed_about_progress).
root_export(complainant_informed_of_outcome_without_undue_delay).
root_export(complaint_received_before_19_june_2026).
root_export(complaint_received_under_section_164a).
root_export(duplicate_key).
root_export(duty_met).
root_export(duty_not_met).
root_export(enquiries_made_to_extent_appropriate).
root_export(indeterminate).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(is_a_controller).
root_export(needs_legal_review).
root_export(not_a_complaint_under_section_164a).
root_export(not_a_controller).
root_export(not_acknowledged).
root_export(open_textured).
root_export(steps_taken_to_facilitate_complaints).
root_export(unknown_key).
root_export(unsure).
root_export(wrong_type).
