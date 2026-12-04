% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representation_and_suspension_fixtures, [gdpr_representation_and_suspension_subject/1, gdpr_representation_and_suspension_profile_for/2, gdpr_representation_and_suspension_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_representation_and_suspension_gdpr_representation_and_suspension, [decide_gdpr_representation_and_suspension/2]).

gdpr_representation_and_suspension_subject(mandate_complaint_full).
gdpr_representation_and_suspension_subject(mandate_complaint_no_mandate).
gdpr_representation_and_suspension_subject(mandate_compensation_law_attested_true).
gdpr_representation_and_suspension_subject(mandate_compensation_law_attested_false).
gdpr_representation_and_suspension_subject(mandate_compensation_law_absent).
gdpr_representation_and_suspension_subject(mandate_not_for_profit_missing).
gdpr_representation_and_suspension_subject(mandate_public_interest_unsure).
gdpr_representation_and_suspension_subject(without_mandate_complaint_full).
gdpr_representation_and_suspension_subject(without_mandate_law_attested_false).
gdpr_representation_and_suspension_subject(without_mandate_compensation).
gdpr_representation_and_suspension_subject(without_mandate_view_missing).
gdpr_representation_and_suspension_subject(without_mandate_law_absent).
gdpr_representation_and_suspension_subject(contact_information_only).
gdpr_representation_and_suspension_subject(contact_other_controller).
gdpr_representation_and_suspension_subject(contact_subject_matter_unsure).
gdpr_representation_and_suspension_subject(suspension_later_court).
gdpr_representation_and_suspension_subject(suspension_court_first_seized).
gdpr_representation_and_suspension_subject(suspension_competence_missing).
gdpr_representation_and_suspension_subject(declining_full_competence_not_read).
gdpr_representation_and_suspension_subject(declining_no_application).
gdpr_representation_and_suspension_subject(declining_consolidation_absent).
gdpr_representation_and_suspension_subject(input_bare_outside_fact).
gdpr_representation_and_suspension_subject(input_duplicate_key).
gdpr_representation_and_suspension_subject(input_unknown_action).

body_attributes([attribute(body_is_not_for_profit, true), attribute(body_properly_constituted_under_member_state_law, true), attribute(body_statutory_objectives_in_public_interest, true), attribute(body_active_in_protection_of_data_subjects_rights_and_freedoms, true)]).

attested_true(attested(true, attestation(host, moment, reason, none))).

attested_false(attested(false, attestation(host, moment, reason, none))).

later_court_attributes([attribute(court_is_competent_court, true), attribute(other_proceedings_pending_in_court_of_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, true), attribute(other_proceedings_concern_same_subject_matter, true)]).

declining_facts([attribute(other_proceedings_pending_in_court_of_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, true), attribute(other_proceedings_concern_same_subject_matter, true), attribute(court_is_court_first_seized, false), attribute(other_proceedings_pending_at_first_instance, true)]).

gdpr_representation_and_suspension_profile_for(mandate_complaint_full, Profile) :-
    body_attributes(Body),
    append(Body, [attribute(data_subject_mandated_the_body, true)], Profile).
gdpr_representation_and_suspension_profile_for(mandate_complaint_no_mandate, Profile) :-
    body_attributes(Body),
    append(Body, [attribute(data_subject_mandated_the_body, false)], Profile).
gdpr_representation_and_suspension_profile_for(mandate_compensation_law_attested_true, Profile) :-
    body_attributes(Body),
    attested_true(Attested),
    append(Body, [attribute(data_subject_mandated_the_body, true), attribute(member_state_law_provides_for_mandated_compensation_claims, Attested)], Profile).
gdpr_representation_and_suspension_profile_for(mandate_compensation_law_attested_false, Profile) :-
    body_attributes(Body),
    attested_false(Attested),
    append(Body, [attribute(data_subject_mandated_the_body, true), attribute(member_state_law_provides_for_mandated_compensation_claims, Attested)], Profile).
gdpr_representation_and_suspension_profile_for(mandate_compensation_law_absent, Profile) :-
    Profile = [attribute(body_properly_constituted_under_member_state_law, true), attribute(body_statutory_objectives_in_public_interest, true), attribute(body_active_in_protection_of_data_subjects_rights_and_freedoms, true), attribute(data_subject_mandated_the_body, true)].
gdpr_representation_and_suspension_profile_for(mandate_not_for_profit_missing, Profile) :-
    Profile = [attribute(body_properly_constituted_under_member_state_law, true), attribute(body_statutory_objectives_in_public_interest, true), attribute(body_active_in_protection_of_data_subjects_rights_and_freedoms, true), attribute(data_subject_mandated_the_body, true)].
gdpr_representation_and_suspension_profile_for(mandate_public_interest_unsure, Profile) :-
    Profile = [attribute(body_is_not_for_profit, true), attribute(body_properly_constituted_under_member_state_law, true), attribute(body_statutory_objectives_in_public_interest, unsure), attribute(body_active_in_protection_of_data_subjects_rights_and_freedoms, true), attribute(data_subject_mandated_the_body, true)].
gdpr_representation_and_suspension_profile_for(without_mandate_complaint_full, Profile) :-
    body_attributes(Body),
    attested_true(Attested),
    append(Body, [attribute(member_state_law_provides_for_the_action_without_mandate, Attested), attribute(body_considers_data_subject_rights_infringed_by_processing, true)], Profile).
gdpr_representation_and_suspension_profile_for(without_mandate_law_attested_false, Profile) :-
    body_attributes(Body),
    attested_false(Attested),
    append(Body, [attribute(member_state_law_provides_for_the_action_without_mandate, Attested), attribute(body_considers_data_subject_rights_infringed_by_processing, true)], Profile).
gdpr_representation_and_suspension_profile_for(without_mandate_compensation, Profile) :-
    body_attributes(Body),
    attested_true(Attested),
    append(Body, [attribute(member_state_law_provides_for_the_action_without_mandate, Attested), attribute(body_considers_data_subject_rights_infringed_by_processing, true)], Profile).
gdpr_representation_and_suspension_profile_for(without_mandate_view_missing, Profile) :-
    body_attributes(Profile).
gdpr_representation_and_suspension_profile_for(without_mandate_law_absent, Profile) :-
    body_attributes(Body),
    append(Body, [attribute(body_considers_data_subject_rights_infringed_by_processing, true)], Profile).
gdpr_representation_and_suspension_profile_for(contact_information_only, Profile) :-
    Profile = [attribute(court_is_competent_court, true), attribute(court_has_information_on_proceedings_pending_in_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, true), attribute(other_proceedings_concern_same_subject_matter, true)].
gdpr_representation_and_suspension_profile_for(contact_other_controller, Profile) :-
    Profile = [attribute(court_is_competent_court, true), attribute(court_has_information_on_proceedings_pending_in_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, false), attribute(other_proceedings_concern_same_subject_matter, true)].
gdpr_representation_and_suspension_profile_for(contact_subject_matter_unsure, Profile) :-
    Profile = [attribute(court_is_competent_court, true), attribute(court_has_information_on_proceedings_pending_in_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, true), attribute(other_proceedings_concern_same_subject_matter, unsure)].
gdpr_representation_and_suspension_profile_for(suspension_later_court, Profile) :-
    later_court_attributes(Court),
    append(Court, [attribute(court_is_court_first_seized, false)], Profile).
gdpr_representation_and_suspension_profile_for(suspension_court_first_seized, Profile) :-
    later_court_attributes(Court),
    append(Court, [attribute(court_is_court_first_seized, true)], Profile).
gdpr_representation_and_suspension_profile_for(suspension_competence_missing, Profile) :-
    Profile = [attribute(other_proceedings_pending_in_court_of_another_member_state, true), attribute(other_proceedings_concern_same_controller_or_processor, true), attribute(other_proceedings_concern_same_subject_matter, true), attribute(court_is_court_first_seized, false)].
gdpr_representation_and_suspension_profile_for(declining_full_competence_not_read, Profile) :-
    declining_facts(Facts),
    attested_true(Attested),
    append(Facts, [attribute(party_applied_for_court_to_decline_jurisdiction, true), attribute(court_first_seized_has_jurisdiction_over_the_actions, Attested), attribute(law_of_court_first_seized_permits_consolidation, Attested), attribute(court_is_competent_court, false)], Profile).
gdpr_representation_and_suspension_profile_for(declining_no_application, Profile) :-
    declining_facts(Facts),
    attested_true(Attested),
    append(Facts, [attribute(party_applied_for_court_to_decline_jurisdiction, false), attribute(court_first_seized_has_jurisdiction_over_the_actions, Attested), attribute(law_of_court_first_seized_permits_consolidation, Attested)], Profile).
gdpr_representation_and_suspension_profile_for(declining_consolidation_absent, Profile) :-
    declining_facts(Facts),
    attested_true(Attested),
    append(Facts, [attribute(party_applied_for_court_to_decline_jurisdiction, true), attribute(court_first_seized_has_jurisdiction_over_the_actions, Attested)], Profile).
gdpr_representation_and_suspension_profile_for(input_bare_outside_fact, [attribute(law_of_court_first_seized_permits_consolidation, true)]).
gdpr_representation_and_suspension_profile_for(input_duplicate_key, [attribute(court_is_competent_court, true), attribute(court_is_competent_court, false)]).
gdpr_representation_and_suspension_profile_for(input_unknown_action, Profile) :-
    body_attributes(Body),
    append(Body, [attribute(data_subject_mandated_the_body, true)], Profile).

subject_request(mandate_complaint_full, Profile, mandated_representation(Profile, lodge_complaint_under_article_77)).
subject_request(mandate_complaint_no_mandate, Profile, mandated_representation(Profile, lodge_complaint_under_article_77)).
subject_request(mandate_compensation_law_attested_true, Profile, mandated_representation(Profile, receive_compensation_under_article_82)).
subject_request(mandate_compensation_law_attested_false, Profile, mandated_representation(Profile, receive_compensation_under_article_82)).
subject_request(mandate_compensation_law_absent, Profile, mandated_representation(Profile, receive_compensation_under_article_82)).
subject_request(mandate_not_for_profit_missing, Profile, mandated_representation(Profile, exercise_rights_under_article_78)).
subject_request(mandate_public_interest_unsure, Profile, mandated_representation(Profile, exercise_right_under_article_79)).
subject_request(without_mandate_complaint_full, Profile, representation_without_mandate(Profile, lodge_complaint_under_article_77)).
subject_request(without_mandate_law_attested_false, Profile, representation_without_mandate(Profile, lodge_complaint_under_article_77)).
subject_request(without_mandate_compensation, Profile, representation_without_mandate(Profile, receive_compensation_under_article_82)).
subject_request(without_mandate_view_missing, Profile, representation_without_mandate(Profile, exercise_rights_under_article_78)).
subject_request(without_mandate_law_absent, Profile, representation_without_mandate(Profile, exercise_right_under_article_79)).
subject_request(contact_information_only, Profile, court_contact_duty(Profile)).
subject_request(contact_other_controller, Profile, court_contact_duty(Profile)).
subject_request(contact_subject_matter_unsure, Profile, court_contact_duty(Profile)).
subject_request(suspension_later_court, Profile, court_suspension_option(Profile)).
subject_request(suspension_court_first_seized, Profile, court_suspension_option(Profile)).
subject_request(suspension_competence_missing, Profile, court_suspension_option(Profile)).
subject_request(declining_full_competence_not_read, Profile, court_declining_jurisdiction_option(Profile)).
subject_request(declining_no_application, Profile, court_declining_jurisdiction_option(Profile)).
subject_request(declining_consolidation_absent, Profile, court_declining_jurisdiction_option(Profile)).
subject_request(input_bare_outside_fact, Profile, court_declining_jurisdiction_option(Profile)).
subject_request(input_duplicate_key, Profile, court_contact_duty(Profile)).
subject_request(input_unknown_action, Profile, mandated_representation(Profile, appeal)).

gdpr_representation_and_suspension_assess(Subject, Verdict) :-
    gdpr_representation_and_suspension_profile_for(Subject, Profile),
    subject_request(Subject, Profile, Request),
    decide_gdpr_representation_and_suspension(Request, Verdict).
