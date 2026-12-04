% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_accountability_security_fixtures, [gdpr_accountability_security_subject/1, gdpr_accountability_security_profile_for/2, gdpr_accountability_security_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_gdpr_accountability_security, [decide_gdpr_accountability_security/2]).

gdpr_accountability_security_subject(all_duties_attested_true).
gdpr_accountability_security_subject(security_statement_false).
gdpr_accountability_security_subject(accountability_statement_absent).
gdpr_accountability_security_subject(by_default_all_cut_keys_true).
gdpr_accountability_security_subject(by_default_amount_aspect_false).
gdpr_accountability_security_subject(by_default_crisp_accessibility_false).
gdpr_accountability_security_subject(by_default_two_cut_keys_false).
gdpr_accountability_security_subject(by_default_aspects_true_overall_absent).
gdpr_accountability_security_subject(joint_controllers_arrangement_in_place).
gdpr_accountability_security_subject(joint_controllers_arrangement_missing).
gdpr_accountability_security_subject(joint_controllers_law_sets_responsibilities).
gdpr_accountability_security_subject(not_joint_controllers).
gdpr_accountability_security_subject(joint_controllers_unsure_with_all_facts).
gdpr_accountability_security_subject(joint_controllers_unsure_law_absent).
gdpr_accountability_security_subject(arrangement_content_met).
gdpr_accountability_security_subject(arrangement_content_essence_false).
gdpr_accountability_security_subject(arrangement_content_roles_absent).
gdpr_accountability_security_subject(arrangement_content_roles_false).
gdpr_accountability_security_subject(empty_profile).
gdpr_accountability_security_subject(unknown_key_profile).
gdpr_accountability_security_subject(duplicate_key_profile).
gdpr_accountability_security_subject(unbound_attestation_part).
gdpr_accountability_security_subject(crisp_key_given_unsure).

true_statement(attested(true, attestation(data_protection_officer, attested_moment, statement_supplied, none))).

false_statement(attested(false, attestation(data_protection_officer, attested_moment, statement_supplied, none))).

duty_statement_keys([accountability_demonstrated, controller_measures_implemented_and_reviewed, data_protection_policies_implemented, by_design_measures_implemented, by_default_only_necessary_data_processed, security_level_appropriate_to_risk, authorised_persons_process_only_on_instructions]).

true_attribute(ProfileKey, attribute(ProfileKey, Statement)) :-
    true_statement(Statement).

all_duties_true(Profile) :-
    duty_statement_keys(Keys),
    maplist(true_attribute, Keys, Profile).

duties_with_false(FalseKey, Profile) :-
    duty_statement_keys(Keys),
    maplist(duty_attribute(FalseKey), Keys, Profile).

duty_attribute(FalseKey, ProfileKey, attribute(ProfileKey, Statement)) :-
    ProfileKey == FalseKey,
    false_statement(Statement).
duty_attribute(FalseKey, ProfileKey, attribute(ProfileKey, Statement)) :-
    ProfileKey \== FalseKey,
    true_statement(Statement).

duties_without(AbsentKey, Profile) :-
    duty_statement_keys(Keys),
    subtract(Keys, [AbsentKey], KeptKeys),
    maplist(true_attribute, KeptKeys, Profile).

all_cut_keys_true(Attributes) :-
    true_statement(Statement),
    Attributes = [attribute(by_default_amount_collected_limited_to_necessary, Statement), attribute(by_default_extent_of_processing_limited_to_necessary, Statement), attribute(by_default_storage_period_limited_to_necessary, Statement), attribute(by_default_accessibility_limited_to_necessary, Statement), attribute(by_default_not_accessible_to_indefinite_number_without_intervention, true)].

gdpr_accountability_security_profile_for(all_duties_attested_true, Profile) :-
    all_duties_true(Profile).
gdpr_accountability_security_profile_for(security_statement_false, Profile) :-
    duties_with_false(security_level_appropriate_to_risk, Profile).
gdpr_accountability_security_profile_for(accountability_statement_absent, Profile) :-
    duties_without(accountability_demonstrated, Profile).
gdpr_accountability_security_profile_for(by_default_all_cut_keys_true, Profile) :-
    all_duties_true(Duties),
    all_cut_keys_true(CutKeys),
    append(Duties, CutKeys, Profile).
gdpr_accountability_security_profile_for(by_default_amount_aspect_false, Profile) :-
    all_duties_true(Duties),
    false_statement(FalseStatement),
    append(Duties, [attribute(by_default_amount_collected_limited_to_necessary, FalseStatement)], Profile).
gdpr_accountability_security_profile_for(by_default_crisp_accessibility_false, Profile) :-
    all_duties_true(Duties),
    append(Duties, [attribute(by_default_not_accessible_to_indefinite_number_without_intervention, false)], Profile).
gdpr_accountability_security_profile_for(by_default_two_cut_keys_false, Profile) :-
    all_duties_true(Duties),
    false_statement(FalseStatement),
    append(Duties, [attribute(by_default_accessibility_limited_to_necessary, FalseStatement), attribute(by_default_extent_of_processing_limited_to_necessary, FalseStatement)], Profile).
gdpr_accountability_security_profile_for(by_default_aspects_true_overall_absent, Profile) :-
    duties_without(by_default_only_necessary_data_processed, Duties),
    all_cut_keys_true(CutKeys),
    append(Duties, CutKeys, Profile).
gdpr_accountability_security_profile_for(joint_controllers_arrangement_in_place, [attribute(controllers_jointly_determine_purposes_and_means, true), attribute(responsibilities_set_by_union_or_member_state_law, false), attribute(arrangement_between_controllers_exists, true)]).
gdpr_accountability_security_profile_for(joint_controllers_arrangement_missing, [attribute(controllers_jointly_determine_purposes_and_means, true), attribute(responsibilities_set_by_union_or_member_state_law, false), attribute(arrangement_between_controllers_exists, false)]).
gdpr_accountability_security_profile_for(joint_controllers_law_sets_responsibilities, [attribute(controllers_jointly_determine_purposes_and_means, true), attribute(responsibilities_set_by_union_or_member_state_law, true)]).
gdpr_accountability_security_profile_for(not_joint_controllers, [attribute(controllers_jointly_determine_purposes_and_means, false), attribute(responsibilities_set_by_union_or_member_state_law, true)]).
gdpr_accountability_security_profile_for(joint_controllers_unsure_with_all_facts, [attribute(controllers_jointly_determine_purposes_and_means, unsure), attribute(responsibilities_set_by_union_or_member_state_law, false), attribute(arrangement_between_controllers_exists, false)]).
gdpr_accountability_security_profile_for(joint_controllers_unsure_law_absent, [attribute(controllers_jointly_determine_purposes_and_means, unsure)]).
gdpr_accountability_security_profile_for(arrangement_content_met, Profile) :-
    true_statement(Statement),
    Profile = [attribute(essence_of_arrangement_made_available, true), attribute(arrangement_reflects_roles_and_relationships, Statement)].
gdpr_accountability_security_profile_for(arrangement_content_essence_false, Profile) :-
    true_statement(Statement),
    Profile = [attribute(essence_of_arrangement_made_available, false), attribute(arrangement_reflects_roles_and_relationships, Statement)].
gdpr_accountability_security_profile_for(arrangement_content_roles_absent, [attribute(essence_of_arrangement_made_available, true)]).
gdpr_accountability_security_profile_for(arrangement_content_roles_false, Profile) :-
    false_statement(Statement),
    Profile = [attribute(essence_of_arrangement_made_available, true), attribute(arrangement_reflects_roles_and_relationships, Statement)].
gdpr_accountability_security_profile_for(empty_profile, []).
gdpr_accountability_security_profile_for(unknown_key_profile, [attribute(surprise_entry, true)]).
gdpr_accountability_security_profile_for(duplicate_key_profile, [attribute(arrangement_between_controllers_exists, true), attribute(arrangement_between_controllers_exists, true)]).
gdpr_accountability_security_profile_for(unbound_attestation_part, [attribute(accountability_demonstrated, attested(true, attestation(_, _, _, _)))]).
gdpr_accountability_security_profile_for(crisp_key_given_unsure, [attribute(essence_of_arrangement_made_available, unsure)]).

gdpr_accountability_security_assess(Subject, Result) :-
    gdpr_accountability_security_profile_for(Subject, Profile),
    decide_gdpr_accountability_security(Profile, Result).
