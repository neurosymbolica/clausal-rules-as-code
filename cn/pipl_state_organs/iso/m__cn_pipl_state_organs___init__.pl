% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_state_organs_kernel, [pipl_state_organs_input_problems/2]).
:- use_module(m__cn_pipl_state_organs_citations, [citation/2, implements/1]).
:- use_module(m__cn_pipl_state_organs_answer_shape, [answer_shape/1, notice_duty/3, state_organ_rules_apply/3, statutory_bounds/3, storage_and_provision_abroad/3]).
:- use_module(m__cn_pipl_state_organs_pipl_state_organs, [applies_to_authorised_organisation/0, applies_to_state_organ/0, decide_pipl_state_organs/2, duplicate_key/1, indeterminate/1, input_problems/1, inputs_relied_on/1, needs_legal_review/2, notice_not_owed/0, notice_owed/0, open_textured/2, outside_article_34/0, pinned_text_not_applicable/0, pipl_state_organs_checklist/2, pipl_state_organs_decision_resolvable/1, pipl_state_organs_status/2, pipl_state_organs_status_values/1, provision_abroad_after_security_assessment/0, provision_abroad_not_permitted/0, section_not_applicable/0, security_assessment_required/0, store_within_china/0, within_article_34/0, wrong_type/1]).
:- use_module(m__cn_pipl_state_organs_queries, [pipl_state_organs_coverage_checklist/2, pipl_state_organs_eligibility/2, pipl_state_organs_profile_keys/1, pipl_state_organs_what_if/4]).
:- use_module(m__cn_pipl_state_organs_fixtures, [pipl_state_organs_assess/2, pipl_state_organs_profile_for/2, pipl_state_organs_subject/1]).

root_export(applies_to_authorised_organisation).
root_export(applies_to_state_organ).
root_export(article_18_1_case).
root_export(authorised_public_affairs_organisation).
root_export(because).
root_export(duty).
root_export(handler_category).
root_export(in_scope).
root_export(met).
root_export(no_duty).
root_export(no_text).
root_export(not_met).
root_export(not_permitted).
root_export(notice_not_owed).
root_export(notice_owed).
root_export(notice_would_hinder_statutory_duties).
root_export(other_handler).
root_export(out_of_scope).
root_export(outside_article_34).
root_export(permitted).
root_export(pinned_text_in_force_on_reference_day).
root_export(pinned_text_not_applicable).
root_export(processing_for_statutory_duties).
root_export(provision_abroad_after_security_assessment).
root_export(provision_abroad_intended).
root_export(provision_abroad_not_permitted).
root_export(provision_abroad_truly_necessary).
root_export(section_not_applicable).
root_export(security_assessment_conducted).
root_export(security_assessment_required).
root_export(state_organ).
root_export(store_within_china).
root_export(unknown_key).
root_export(unsure).
root_export(within_article_34).
root_export(within_necessary_scope_and_limit).
root_export(within_statutory_authority_and_procedure).
