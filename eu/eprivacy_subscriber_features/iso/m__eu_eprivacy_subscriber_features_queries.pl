% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_subscriber_features_queries, [eprivacy_subscriber_features_profile_keys/1, eprivacy_subscriber_features_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_eprivacy_subscriber_features_kernel, [eprivacy_subscriber_features_input_problems/2]).
:- use_module(m__eu_eprivacy_subscriber_features_eprivacy_subscriber_features, [eprivacy_subscriber_features_status/2]).

eprivacy_subscriber_features_profile_keys([subscriber_of_publicly_available_service, line_identification_provider_of_publicly_available_service, line_identification_facility, calling_line_identification_presentation_offered, connected_line_identification_presentation_offered, call_route, calling_line_identification_presented_before_call_established, override_provider_of_public_network_or_service, override_ground, override_object, override_subscriber_applied_for_tracing, override_calls_malicious_or_nuisance, override_on_temporary_basis, override_organisation_recognised_for_emergency_calls, override_for_responding_to_emergency_calls, override_on_per_line_basis, automatic_forwarding_by_third_party_to_subscriber_terminal, public_directory_of_subscribers, directory_subscriber_is_natural_person, directory_subscriber_informed_before_inclusion, directory_subscriber_chose_inclusion_of_these_data, directory_data_relevant_for_directory_purpose, directory_purpose, directory_additional_consent_given, directory_item]).

eprivacy_subscriber_features_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    attribute_replaced(Profile, OverriddenKey, NewValue, Hypothesis),
    eprivacy_subscriber_features_status(Hypothesis, NewStatus).

attribute_replaced(ProfileTerm, _, _, ProfileTerm) :-
    var(ProfileTerm).
attribute_replaced(ProfileTerm, KeyName, NewValue, [attribute(KeyName, NewValue)]) :-
    ProfileTerm == [].
attribute_replaced(ProfileTerm, KeyName, NewValue, Hypothesis) :-
    nonvar(ProfileTerm),
    ProfileTerm = [Element|Elements],
    element_replaced(Element, Elements, KeyName, NewValue, Hypothesis).
attribute_replaced(ProfileTerm, _, _, ProfileTerm) :-
    nonvar(ProfileTerm),
    ProfileTerm \== [],
    ProfileTerm \= [_|_].

element_replaced(Element, Elements, KeyName, NewValue, [Element|Hypothesis]) :-
    var(Element),
    attribute_replaced(Elements, KeyName, NewValue, Hypothesis).
element_replaced(Element, Elements, KeyName, NewValue, Hypothesis) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == KeyName,
    attribute_replaced(Elements, KeyName, NewValue, Hypothesis).
element_replaced(Element, Elements, KeyName, NewValue, [Element|Hypothesis]) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== KeyName,
    attribute_replaced(Elements, KeyName, NewValue, Hypothesis).
element_replaced(Element, Elements, KeyName, NewValue, [Element|Hypothesis]) :-
    nonvar(Element),
    Element \= attribute(_, _),
    attribute_replaced(Elements, KeyName, NewValue, Hypothesis).

test(what_if_makes_a_non_subscriber_eligible) :-
    eprivacy_subscriber_features_what_if([attribute(subscriber_of_publicly_available_service, false), attribute(line_identification_provider_of_publicly_available_service, false), attribute(override_provider_of_public_network_or_service, false)], subscriber_of_publicly_available_service, true, Status),
    Status == eligible.
test(what_if_keeping_the_value_stays_ineligible) :-
    eprivacy_subscriber_features_what_if([attribute(subscriber_of_publicly_available_service, false), attribute(line_identification_provider_of_publicly_available_service, false), attribute(override_provider_of_public_network_or_service, false)], subscriber_of_publicly_available_service, false, Status),
    Status == ineligible.
test(what_if_replacement_leaves_no_duplicate) :-
    attribute_replaced([attribute(call_route, within_community), attribute(override_ground, other_ground)], call_route, outside_community, Hypothesis),
    Hypothesis == [attribute(override_ground, other_ground), attribute(call_route, outside_community)].
test(what_if_on_a_bad_profile_is_rejected) :-
    eprivacy_subscriber_features_what_if(not_a_list, call_route, within_community, Status),
    Status == rejected_input.
test(profile_keys_are_twenty_five) :-
    eprivacy_subscriber_features_profile_keys(KeyNames),
    length(KeyNames, 25).
