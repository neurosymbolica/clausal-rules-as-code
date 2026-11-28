% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_subscriber_features___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_eprivacy_subscriber_features_kernel, [eprivacy_subscriber_features_input_problems/2]).
:- use_module(m__eu_eprivacy_subscriber_features_citations, [citation/2, implements/1]).
:- use_module(m__eu_eprivacy_subscriber_features_eprivacy_subscriber_features, [automatic_call_forwarding_status/3, calling_line_identification_status/3, decide_eprivacy_subscriber_features/2, directory_charge_status/3, directory_inclusion_status/3, duplicate_key/1, eprivacy_subscriber_features_checklist/2, eprivacy_subscriber_features_decision_resolvable/1, eprivacy_subscriber_features_status/2, eprivacy_subscriber_features_status_values/1, indeterminate/1, input_problems/1, inputs_relied_on/1, line_identification_override_status/3, needs_legal_review/2, non_itemised_billing_status/3, open_textured/2, provenance/2, wrong_type/1]).
:- use_module(m__eu_eprivacy_subscriber_features_queries, [eprivacy_subscriber_features_profile_keys/1, eprivacy_subscriber_features_what_if/4]).
:- use_module(m__eu_eprivacy_subscriber_features_fixtures, [eprivacy_subscriber_features_assess/2, eprivacy_subscriber_features_profile_for/2, eprivacy_subscriber_features_subject/1]).

root_export(anonymous_call_rejection).
root_export(automatic_forwarding_by_third_party_to_subscriber_terminal).
root_export(call_route).
root_export(calling_line_identification_elimination).
root_export(calling_line_identification_presentation_offered).
root_export(calling_line_identification_presented_before_call_established).
root_export(connected_line_identification_presentation_offered).
root_export(connected_line_prevention).
root_export(contact_details_search_by_name).
root_export(correction).
root_export(directory_additional_consent_given).
root_export(directory_data_relevant_for_directory_purpose).
root_export(directory_item).
root_export(directory_purpose).
root_export(directory_subscriber_chose_inclusion_of_these_data).
root_export(directory_subscriber_informed_before_inclusion).
root_export(directory_subscriber_is_natural_person).
root_export(emergency_call_response).
root_export(inclusion).
root_export(incoming_from_third_country).
root_export(incoming_prevention_by_called_subscriber).
root_export(information_before_inclusion).
root_export(line_identification_facility).
root_export(line_identification_provider_of_publicly_available_service).
root_export(location_data_consent_denial_or_absence).
root_export(malicious_or_nuisance_call_tracing).
root_export(non_inclusion).
root_export(other_ground).
root_export(other_purpose).
root_export(outgoing_to_third_country).
root_export(outside_community).
root_export(override_calls_malicious_or_nuisance).
root_export(override_for_responding_to_emergency_calls).
root_export(override_ground).
root_export(override_object).
root_export(override_on_per_line_basis).
root_export(override_on_temporary_basis).
root_export(override_organisation_recognised_for_emergency_calls).
root_export(override_provider_of_public_network_or_service).
root_export(override_subscriber_applied_for_tracing).
root_export(per_call_prevention_by_calling_user).
root_export(per_line_prevention_by_calling_subscriber).
root_export(public_directory_of_subscribers).
root_export(public_information).
root_export(subscriber_of_publicly_available_service).
root_export(unknown_key).
root_export(unsure).
root_export(verification).
root_export(withdrawal).
root_export(within_community).
