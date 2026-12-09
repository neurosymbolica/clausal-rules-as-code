% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_state_organs_fixtures, [pipl_state_organs_subject/1, pipl_state_organs_profile_for/2, pipl_state_organs_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_state_organs_pipl_state_organs, [decide_pipl_state_organs/2]).

pipl_state_organs_subject(state_organ_full_compliance).
pipl_state_organs_subject(state_organ_text_not_in_force).
pipl_state_organs_subject(authorised_organisation_for_statutory_duties).
pipl_state_organs_subject(authorised_organisation_not_for_statutory_duties).
pipl_state_organs_subject(other_handler_processing).
pipl_state_organs_subject(state_organ_outside_statutory_authority).
pipl_state_organs_subject(state_organ_beyond_necessary_scope).
pipl_state_organs_subject(state_organ_necessity_unsure).
pipl_state_organs_subject(state_organ_article_18_1_case).
pipl_state_organs_subject(state_organ_notice_would_hinder).
pipl_state_organs_subject(state_organ_hindrance_unsure).
pipl_state_organs_subject(state_organ_security_assessment_required).
pipl_state_organs_subject(state_organ_provision_not_truly_necessary).
pipl_state_organs_subject(state_organ_true_necessity_unsure).
pipl_state_organs_subject(state_organ_assessment_unstated).
pipl_state_organs_subject(state_organ_not_for_statutory_duties).
pipl_state_organs_subject(empty_profile).
pipl_state_organs_subject(handler_category_unstated).
pipl_state_organs_subject(authorised_organisation_purpose_unstated).
pipl_state_organs_subject(profile_with_unknown_key).
pipl_state_organs_subject(crisp_key_given_unsure).

pipl_state_organs_profile_for(state_organ_full_compliance, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, false)]).
pipl_state_organs_profile_for(state_organ_text_not_in_force, [attribute(pinned_text_in_force_on_reference_day, false), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, false)]).
pipl_state_organs_profile_for(authorised_organisation_for_statutory_duties, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, authorised_public_affairs_organisation), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, true), attribute(provision_abroad_truly_necessary, true), attribute(security_assessment_conducted, true)]).
pipl_state_organs_profile_for(authorised_organisation_not_for_statutory_duties, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, authorised_public_affairs_organisation), attribute(processing_for_statutory_duties, false), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, true), attribute(provision_abroad_truly_necessary, true), attribute(security_assessment_conducted, true)]).
pipl_state_organs_profile_for(other_handler_processing, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, other_handler), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, false)]).
pipl_state_organs_profile_for(state_organ_outside_statutory_authority, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, false), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, false)]).
pipl_state_organs_profile_for(state_organ_beyond_necessary_scope, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, false), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, false)]).
pipl_state_organs_profile_for(state_organ_necessity_unsure, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, unsure), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, false)]).
pipl_state_organs_profile_for(state_organ_article_18_1_case, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, true), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, false)]).
pipl_state_organs_profile_for(state_organ_notice_would_hinder, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, true), attribute(provision_abroad_intended, false)]).
pipl_state_organs_profile_for(state_organ_hindrance_unsure, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, unsure), attribute(provision_abroad_intended, false)]).
pipl_state_organs_profile_for(state_organ_security_assessment_required, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, true), attribute(provision_abroad_truly_necessary, true), attribute(security_assessment_conducted, false)]).
pipl_state_organs_profile_for(state_organ_provision_not_truly_necessary, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, true), attribute(provision_abroad_truly_necessary, false), attribute(security_assessment_conducted, false)]).
pipl_state_organs_profile_for(state_organ_true_necessity_unsure, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, true), attribute(provision_abroad_truly_necessary, unsure), attribute(security_assessment_conducted, false)]).
pipl_state_organs_profile_for(state_organ_assessment_unstated, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, true), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, true), attribute(provision_abroad_truly_necessary, unsure)]).
pipl_state_organs_profile_for(state_organ_not_for_statutory_duties, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(processing_for_statutory_duties, false), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, false)]).
pipl_state_organs_profile_for(empty_profile, []).
pipl_state_organs_profile_for(handler_category_unstated, [attribute(pinned_text_in_force_on_reference_day, true)]).
pipl_state_organs_profile_for(authorised_organisation_purpose_unstated, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, authorised_public_affairs_organisation), attribute(within_statutory_authority_and_procedure, true), attribute(within_necessary_scope_and_limit, true), attribute(article_18_1_case, false), attribute(notice_would_hinder_statutory_duties, false), attribute(provision_abroad_intended, false)]).
pipl_state_organs_profile_for(profile_with_unknown_key, [attribute(pinned_text_in_force_on_reference_day, true), attribute(handler_category, state_organ), attribute(favourite_colour, blue)]).
pipl_state_organs_profile_for(crisp_key_given_unsure, [attribute(pinned_text_in_force_on_reference_day, unsure), attribute(handler_category, state_organ)]).

pipl_state_organs_assess(Subject, Result) :-
    pipl_state_organs_profile_for(Subject, Profile),
    decide_pipl_state_organs(Profile, Result).
