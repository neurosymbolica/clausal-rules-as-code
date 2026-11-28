% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_kernel, [gdpr_competence_and_lead_authority_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_citations, [citation/2, implements/1]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [article_55_2_applies/0, case_handling_check/3, decide_gdpr_competence_and_lead_authority/2, gdpr_competence_and_lead_authority_checklist/2, gdpr_competence_and_lead_authority_decision_resolvable/1, gdpr_competence_and_lead_authority_status/2, gdpr_competence_and_lead_authority_status_values/1, gdpr_does_not_apply/0, interlocutor_check/3, is_not_the_sole_interlocutor/0, is_the_sole_interlocutor/0, lead_authority_check/3, lead_authority_of_the_main_or_single_establishment/0, local_case_awaiting_the_lead_decision/0, local_case_handled_by_the_informing_authority/0, local_case_handled_by_the_lead_under_article_60/0, no_authority_named/0, no_lead_main_or_single_establishment_not_identified/0, no_lead_processing_not_cross_border/0, not_a_local_case_lead_authority_handles/0, seized_authority_is_the_lead/0]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_queries, [gdpr_competence_and_lead_authority_profile_keys/1, gdpr_competence_and_lead_authority_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_assess/2, gdpr_competence_and_lead_authority_profile_for/2, gdpr_competence_and_lead_authority_subject/1]).

root_export(applies).
root_export(article_55_2_applies).
root_export(austria).
root_export(belgium).
root_export(bulgaria).
root_export(competence_result).
root_export(croatia).
root_export(cross_border_processing).
root_export(cyprus).
root_export(czechia).
root_export(decided_not_to_handle).
root_export(decided_to_handle).
root_export(denmark).
root_export(does_not_apply).
root_export(duplicate_key).
root_export(estonia).
root_export(finland).
root_export(france).
root_export(gdpr_applies).
root_export(gdpr_does_not_apply).
root_export(germany).
root_export(greece).
root_export(hungary).
root_export(indeterminate).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(interlocutor_member_state).
root_export(ireland).
root_export(is_not_the_sole_interlocutor).
root_export(is_the_sole_interlocutor).
root_export(italy).
root_export(latvia).
root_export(lead_authority_decision).
root_export(lead_authority_of_the_main_or_single_establishment).
root_export(lithuania).
root_export(local_case_awaiting_the_lead_decision).
root_export(local_case_handled_by_the_informing_authority).
root_export(local_case_handled_by_the_lead_under_article_60).
root_export(luxembourg).
root_export(main_or_single_establishment_member_state).
root_export(malta).
root_export(member_state_concerned).
root_export(met).
root_export(needs_legal_review).
root_export(netherlands).
root_export(no_authority_named).
root_export(no_lead_main_or_single_establishment_not_identified).
root_export(no_lead_processing_not_cross_border).
root_export(no_main_or_single_establishment_identified).
root_export(not_a_local_case_lead_authority_handles).
root_export(not_met).
root_export(not_yet_decided).
root_export(open_textured).
root_export(poland).
root_export(portugal).
root_export(processing_by_body_acting_on_article_6_1_c_or_e).
root_export(romania).
root_export(seized_authority_is_the_lead).
root_export(seized_authority_member_state).
root_export(slovakia).
root_export(slovenia).
root_export(spain).
root_export(subject_matter_relates_only_to_establishment_in_seized_member_state).
root_export(substantially_affects_data_subjects_only_in_seized_member_state).
root_export(supervisory_authority_of).
root_export(sweden).
root_export(unknown_key).
root_export(unsure).
root_export(wrong_type).
