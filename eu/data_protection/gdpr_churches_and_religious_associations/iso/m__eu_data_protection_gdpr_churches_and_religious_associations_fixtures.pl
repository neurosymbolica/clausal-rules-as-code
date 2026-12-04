% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_churches_and_religious_associations_fixtures, [gdpr_churches_and_religious_associations_subject/1, gdpr_churches_and_religious_associations_profile_for/2, gdpr_churches_and_religious_associations_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_churches_and_religious_associations_gdpr_churches_and_religious_associations, [decide_gdpr_churches_and_religious_associations/2]).

gdpr_churches_and_religious_associations_subject(rules_continue_all_conditions_met).
gdpr_churches_and_religious_associations_subject(not_a_religious_body).
gdpr_churches_and_religious_associations_subject(rules_applied_outside_member_state).
gdpr_churches_and_religious_associations_subject(rules_not_comprehensive).
gdpr_churches_and_religious_associations_subject(rules_not_applied_at_entry_into_force).
gdpr_churches_and_religious_associations_subject(rules_not_brought_into_line).
gdpr_churches_and_religious_associations_subject(specific_authority_meeting_chapter_vi).
gdpr_churches_and_religious_associations_subject(specific_authority_failing_chapter_vi).
gdpr_churches_and_religious_associations_subject(specific_authority_without_chapter_vi_statement).
gdpr_churches_and_religious_associations_subject(entry_statement_not_given).
gdpr_churches_and_religious_associations_subject(body_status_not_stated).
gdpr_churches_and_religious_associations_subject(comprehensive_rules_unsure).
gdpr_churches_and_religious_associations_subject(brought_into_line_unsure).
gdpr_churches_and_religious_associations_subject(specific_status_not_stated).
gdpr_churches_and_religious_associations_subject(malformed_judgement_value).

entry_statement(TruthValue, attested(TruthValue, attestation(registry_officer, '2026-11-20', rules_in_force_at_entry_into_force, none))).

chapter_statement(TruthValue, attested(TruthValue, attestation(authority_registry_officer, '2026-11-20', chapter_vi_assessment, url('https://example.org/authority-statute', '2026-11-20')))).

gdpr_churches_and_religious_associations_profile_for(rules_continue_all_conditions_met, Profile) :-
    entry_statement(true, EntryStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, false)].
gdpr_churches_and_religious_associations_profile_for(not_a_religious_body, Profile) :-
    entry_statement(true, EntryStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, false), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, false)].
gdpr_churches_and_religious_associations_profile_for(rules_applied_outside_member_state, Profile) :-
    entry_statement(true, EntryStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, false), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, false)].
gdpr_churches_and_religious_associations_profile_for(rules_not_comprehensive, Profile) :-
    entry_statement(true, EntryStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, false), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, false)].
gdpr_churches_and_religious_associations_profile_for(rules_not_applied_at_entry_into_force, Profile) :-
    entry_statement(false, EntryStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, false)].
gdpr_churches_and_religious_associations_profile_for(rules_not_brought_into_line, Profile) :-
    entry_statement(true, EntryStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, false), attribute(supervisory_authority_is_specific, false)].
gdpr_churches_and_religious_associations_profile_for(specific_authority_meeting_chapter_vi, Profile) :-
    entry_statement(true, EntryStatement),
    chapter_statement(true, ChapterStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, true), attribute(specific_authority_fulfils_chapter_vi_conditions, ChapterStatement)].
gdpr_churches_and_religious_associations_profile_for(specific_authority_failing_chapter_vi, Profile) :-
    entry_statement(true, EntryStatement),
    chapter_statement(false, ChapterStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, true), attribute(specific_authority_fulfils_chapter_vi_conditions, ChapterStatement)].
gdpr_churches_and_religious_associations_profile_for(specific_authority_without_chapter_vi_statement, Profile) :-
    entry_statement(true, EntryStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, true)].
gdpr_churches_and_religious_associations_profile_for(entry_statement_not_given, Profile) :-
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, false)].
gdpr_churches_and_religious_associations_profile_for(body_status_not_stated, Profile) :-
    entry_statement(true, EntryStatement),
    Profile = [attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, false)].
gdpr_churches_and_religious_associations_profile_for(comprehensive_rules_unsure, Profile) :-
    entry_statement(true, EntryStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, unsure), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, false)].
gdpr_churches_and_religious_associations_profile_for(brought_into_line_unsure, Profile) :-
    entry_statement(true, EntryStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, unsure), attribute(supervisory_authority_is_specific, false)].
gdpr_churches_and_religious_associations_profile_for(specific_status_not_stated, Profile) :-
    entry_statement(true, EntryStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, true), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true)].
gdpr_churches_and_religious_associations_profile_for(malformed_judgement_value, Profile) :-
    entry_statement(true, EntryStatement),
    Profile = [attribute(body_is_church_or_religious_association_or_community, true), attribute(rules_applied_in_a_member_state, true), attribute(comprehensive_rules_relating_to_protection_with_regard_to_processing, maybe), attribute(rules_applied_at_entry_into_force_of_the_regulation, EntryStatement), attribute(rules_brought_into_line_with_the_regulation, true), attribute(supervisory_authority_is_specific, false)].

gdpr_churches_and_religious_associations_assess(Subject, Result) :-
    gdpr_churches_and_religious_associations_profile_for(Subject, Profile),
    decide_gdpr_churches_and_religious_associations(Profile, Result).
