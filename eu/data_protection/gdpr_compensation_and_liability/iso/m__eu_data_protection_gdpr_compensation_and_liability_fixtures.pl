% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_compensation_and_liability_fixtures, [gdpr_compensation_and_liability_subject/1, gdpr_compensation_and_liability_profile_for/2, gdpr_compensation_and_liability_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_gdpr_compensation_and_liability, [decide_gdpr_compensation_and_liability/2]).

gdpr_compensation_and_liability_subject(controller_liable).
gdpr_compensation_and_liability_subject(controller_exempt).
gdpr_compensation_and_liability_subject(controller_not_involved).
gdpr_compensation_and_liability_subject(processor_liable_instructions).
gdpr_compensation_and_liability_subject(processor_no_breach).
gdpr_compensation_and_liability_subject(no_damage).
gdpr_compensation_and_liability_subject(no_infringement).
gdpr_compensation_and_liability_subject(no_causal_link).
gdpr_compensation_and_liability_subject(inside_statement_absent).
gdpr_compensation_and_liability_subject(undecided_role_absent).
gdpr_compensation_and_liability_subject(undecided_role_named).
gdpr_compensation_and_liability_subject(outside_judgement_absent).
gdpr_compensation_and_liability_subject(processor_limb_key_absent).
gdpr_compensation_and_liability_subject(outside_unsure).
gdpr_compensation_and_liability_subject(inside_unsure).
gdpr_compensation_and_liability_subject(input_unknown_key).
gdpr_compensation_and_liability_subject(input_duplicate_key).
gdpr_compensation_and_liability_subject(input_wrong_type_crisp).
gdpr_compensation_and_liability_subject(input_not_attribute_list).

gdpr_compensation_and_liability_profile_for(controller_liable, [attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))]).
gdpr_compensation_and_liability_profile_for(controller_exempt, [attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(true, attestation(host, moment, reason, url(address, retrieved))))]).
gdpr_compensation_and_liability_profile_for(controller_not_involved, [attribute(party_role, controller), attribute(involved_in_the_processing, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))]).
gdpr_compensation_and_liability_profile_for(processor_liable_instructions, [attribute(party_role, processor), attribute(processor_breached_obligations_directed_to_processors, false), attribute(processor_acted_outside_or_contrary_to_lawful_instructions, true), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, document(upload, digest))))]).
gdpr_compensation_and_liability_profile_for(processor_no_breach, [attribute(party_role, processor), attribute(processor_breached_obligations_directed_to_processors, false), attribute(processor_acted_outside_or_contrary_to_lawful_instructions, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, document(upload, digest))))]).
gdpr_compensation_and_liability_profile_for(no_damage, [attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, false), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))]).
gdpr_compensation_and_liability_profile_for(no_infringement, [attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, false), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))]).
gdpr_compensation_and_liability_profile_for(no_causal_link, [attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, false), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))]).
gdpr_compensation_and_liability_profile_for(inside_statement_absent, [attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true)]).
gdpr_compensation_and_liability_profile_for(undecided_role_absent, [attribute(involved_in_the_processing, true), attribute(processor_breached_obligations_directed_to_processors, false), attribute(processor_acted_outside_or_contrary_to_lawful_instructions, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true)]).
gdpr_compensation_and_liability_profile_for(undecided_role_named, [attribute(involved_in_the_processing, true), attribute(processor_breached_obligations_directed_to_processors, false), attribute(processor_acted_outside_or_contrary_to_lawful_instructions, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))]).
gdpr_compensation_and_liability_profile_for(outside_judgement_absent, [attribute(party_role, controller), attribute(involved_in_the_processing, false), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))]).
gdpr_compensation_and_liability_profile_for(processor_limb_key_absent, [attribute(party_role, processor), attribute(processor_breached_obligations_directed_to_processors, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, document(upload, digest))))]).
gdpr_compensation_and_liability_profile_for(outside_unsure, [attribute(party_role, processor), attribute(processor_breached_obligations_directed_to_processors, false), attribute(processor_acted_outside_or_contrary_to_lawful_instructions, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, unsure), attribute(damage_resulted_from_the_infringement, true)]).
gdpr_compensation_and_liability_profile_for(inside_unsure, [attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, unsure), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))]).
gdpr_compensation_and_liability_profile_for(input_unknown_key, [attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(colour, blue)]).
gdpr_compensation_and_liability_profile_for(input_duplicate_key, [attribute(party_role, controller), attribute(damage_suffered, true), attribute(damage_suffered, true)]).
gdpr_compensation_and_liability_profile_for(input_wrong_type_crisp, [attribute(party_role, controller), attribute(involved_in_the_processing, unsure)]).
gdpr_compensation_and_liability_profile_for(input_not_attribute_list, [party_role - controller]).

gdpr_compensation_and_liability_assess(Subject, Result) :-
    gdpr_compensation_and_liability_profile_for(Subject, Profile),
    decide_gdpr_compensation_and_liability(Profile, Result).
