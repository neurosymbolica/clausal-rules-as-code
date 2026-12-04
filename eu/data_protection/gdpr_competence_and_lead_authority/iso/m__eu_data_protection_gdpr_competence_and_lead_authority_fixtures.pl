% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_competence_and_lead_authority_fixtures, [gdpr_competence_and_lead_authority_subject/1, gdpr_competence_and_lead_authority_profile_for/2, gdpr_competence_and_lead_authority_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_competence_and_lead_authority_gdpr_competence_and_lead_authority, [decide_gdpr_competence_and_lead_authority/2]).

gdpr_competence_and_lead_authority_subject(lead_in_ireland).
gdpr_competence_and_lead_authority_subject(lead_near_miss_not_cross_border).
gdpr_competence_and_lead_authority_subject(public_task_processing).
gdpr_competence_and_lead_authority_subject(public_task_near_miss_private_basis).
gdpr_competence_and_lead_authority_subject(scope_not_met).
gdpr_competence_and_lead_authority_subject(scope_near_miss_missing).
gdpr_competence_and_lead_authority_subject(no_main_establishment).
gdpr_competence_and_lead_authority_subject(seized_is_lead).
gdpr_competence_and_lead_authority_subject(not_local_case).
gdpr_competence_and_lead_authority_subject(local_lead_handles).
gdpr_competence_and_lead_authority_subject(local_informing_handles).
gdpr_competence_and_lead_authority_subject(local_awaiting).
gdpr_competence_and_lead_authority_subject(sole_interlocutor_yes).
gdpr_competence_and_lead_authority_subject(sole_interlocutor_no).
gdpr_competence_and_lead_authority_subject(judgement_unsure).
gdpr_competence_and_lead_authority_subject(judgement_unsure_near_miss_decision_missing).
gdpr_competence_and_lead_authority_subject(malformed).

lead_base([attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)]).

with_base(Extra, Profile) :-
    lead_base(Base),
    append(Base, Extra, Profile).

gdpr_competence_and_lead_authority_profile_for(lead_in_ireland, Profile) :-
    lead_base(Profile).
gdpr_competence_and_lead_authority_profile_for(lead_near_miss_not_cross_border, [attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, not_met), attribute(main_or_single_establishment_member_state, ireland)]).
gdpr_competence_and_lead_authority_profile_for(public_task_processing, [attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, true), attribute(member_state_concerned, france), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)]).
gdpr_competence_and_lead_authority_profile_for(public_task_near_miss_private_basis, [attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(member_state_concerned, france), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)]).
gdpr_competence_and_lead_authority_profile_for(scope_not_met, [attribute(gdpr_applies, does_not_apply), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)]).
gdpr_competence_and_lead_authority_profile_for(scope_near_miss_missing, [attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, ireland)]).
gdpr_competence_and_lead_authority_profile_for(no_main_establishment, [attribute(gdpr_applies, applies), attribute(processing_by_body_acting_on_article_6_1_c_or_e, false), attribute(cross_border_processing, met), attribute(main_or_single_establishment_member_state, no_main_or_single_establishment_identified)]).
gdpr_competence_and_lead_authority_profile_for(seized_is_lead, Profile) :-
    with_base([attribute(seized_authority_member_state, ireland)], Profile).
gdpr_competence_and_lead_authority_profile_for(not_local_case, Profile) :-
    with_base([attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, false), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false), attribute(lead_authority_decision, decided_to_handle)], Profile).
gdpr_competence_and_lead_authority_profile_for(local_lead_handles, Profile) :-
    with_base([attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, true), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false), attribute(lead_authority_decision, decided_to_handle)], Profile).
gdpr_competence_and_lead_authority_profile_for(local_informing_handles, Profile) :-
    with_base([attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, true), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false), attribute(lead_authority_decision, decided_not_to_handle)], Profile).
gdpr_competence_and_lead_authority_profile_for(local_awaiting, Profile) :-
    with_base([attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, true), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false), attribute(lead_authority_decision, not_yet_decided)], Profile).
gdpr_competence_and_lead_authority_profile_for(sole_interlocutor_yes, Profile) :-
    with_base([attribute(interlocutor_member_state, ireland)], Profile).
gdpr_competence_and_lead_authority_profile_for(sole_interlocutor_no, Profile) :-
    with_base([attribute(interlocutor_member_state, germany)], Profile).
gdpr_competence_and_lead_authority_profile_for(judgement_unsure, Profile) :-
    with_base([attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, unsure), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false), attribute(lead_authority_decision, decided_to_handle)], Profile).
gdpr_competence_and_lead_authority_profile_for(judgement_unsure_near_miss_decision_missing, Profile) :-
    with_base([attribute(seized_authority_member_state, france), attribute(subject_matter_relates_only_to_establishment_in_seized_member_state, unsure), attribute(substantially_affects_data_subjects_only_in_seized_member_state, false)], Profile).
gdpr_competence_and_lead_authority_profile_for(malformed, [attribute(gdpr_applies, applies), attribute(gdpr_applies, does_not_apply), attribute(colour, blue)]).

gdpr_competence_and_lead_authority_assess(Subject, Result) :-
    gdpr_competence_and_lead_authority_profile_for(Subject, Profile),
    decide_gdpr_competence_and_lead_authority(Profile, Result).
