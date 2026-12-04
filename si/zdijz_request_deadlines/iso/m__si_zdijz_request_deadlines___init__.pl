% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_zdijz_request_deadlines_kernel, [zdijz_request_deadlines_add_calendar_days/3, zdijz_request_deadlines_date_order/3, zdijz_request_deadlines_day_of_week/2, zdijz_request_deadlines_input_problems/2, zdijz_request_deadlines_next_day/2, zdijz_request_deadlines_previous_day/2, zdijz_request_deadlines_valid_date/1]).
:- use_module(m__si_zdijz_request_deadlines_citations, [citation/2, implements/1, zdijz_request_deadlines_appeal_citations/1, zdijz_request_deadlines_class_citations/2, zdijz_request_deadlines_day_citations/1, zdijz_request_deadlines_extension_citations/1, zdijz_request_deadlines_period_citation/2, zdijz_request_deadlines_refusal_citations/2, zdijz_request_deadlines_silence_citations/2, zdijz_request_deadlines_supplement_citation/1, zdijz_request_deadlines_transition_citations/1, zdijz_request_deadlines_working_day_citations/1]).
:- use_module(m__si_zdijz_request_deadlines_zdijz_request_deadlines, [appeal_window/3, decide_zdijz_request_deadlines/2, deemed_refusal_date/3, extension_check/3, extension_limit_end/3, extension_resolution_deadline/3, request_period_end/3, supplement_period_minimum/3, working_day_offset/3, zdijz_request_deadlines_checklist/2, zdijz_request_deadlines_decision_resolvable/1, zdijz_request_deadlines_status/2, zdijz_request_deadlines_status_values/1]).
:- use_module(m__si_zdijz_request_deadlines_queries, [access_given/0, answer/0, answer_date/0, authority_class/0, authority_closed_days/0, controlled_company/0, exceeds_limit/0, extension_adopted/0, extension_resolution_date/0, extension_served_date/0, extension_working_days/0, letter_sending_date_not_in_profile/0, mixed_body/0, no_extension/0, no_refusal/0, no_supplement_requested/0, none/0, not_deemed_refused/0, not_in_scope/0, not_served/0, offset_from/0, offset_working_days/0, outside_date_range/0, public_body/0, received_date/0, resolution_late/0, served_before_zup_i/0, silence_appeal_end/0, supplement_requested/0, supplement_requested_date/0, supplemented_date/0, within_limit/0, work_free_days/0, work_free_days_years/0, written_refusal/0, zdijz_request_deadlines_compliance/3, zdijz_request_deadlines_deadline/3, zdijz_request_deadlines_lookup/3, zdijz_request_deadlines_profile_keys/1, zdijz_request_deadlines_supplement_period_lawful/3, zdijz_request_deadlines_what_if/4]).
:- use_module(m__si_zdijz_request_deadlines_fixtures, [zdijz_request_deadlines_assess/2, zdijz_request_deadlines_profile_for/2, zdijz_request_deadlines_subject/1]).

root_export(access_given).
root_export(answer).
root_export(answer_date).
root_export(authority_class).
root_export(authority_closed_days).
root_export(controlled_company).
root_export(deemed_refused).
root_export(ends).
root_export(exceeds_limit).
root_export(extension_adopted).
root_export(extension_resolution_date).
root_export(extension_served_date).
root_export(extension_validity).
root_export(extension_working_days).
root_export(indeterminate).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(letter_sending_date_not_in_profile).
root_export(mixed_body).
root_export(no_extension).
root_export(no_refusal).
root_export(no_supplement_requested).
root_export(none).
root_export(not_deemed_refused).
root_export(not_in_scope).
root_export(not_served).
root_export(offset_from).
root_export(offset_working_days).
root_export(opens).
root_export(outside_date_range).
root_export(public_body).
root_export(received_date).
root_export(resolution_late).
root_export(served_before_zup_i).
root_export(silence_appeal_end).
root_export(supplement_requested).
root_export(supplement_requested_date).
root_export(supplemented_date).
root_export(within_limit).
root_export(work_free_days).
root_export(work_free_days_years).
root_export(written_refusal).
root_export(wrong_type).
