% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_queries, [uk_pecr_breach_notification_profile_keys/1, uk_pecr_breach_notification_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [uk_pecr_breach_notification_status/2]).

uk_pecr_breach_notification_profile_keys([breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, authority_required_individual_notification, breach_likely_to_adversely_affect_subscriber_or_user, protection_measures_demonstrated_to_authority, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, delay_justified_by_reasons, notification_describes_nature_of_breach, notification_describes_consequences_of_breach, notification_describes_measures_taken_or_proposed, communication_made_without_undue_delay, communication_describes_nature_of_breach, communication_gives_contact_point, communication_recommends_mitigation_measures]).

uk_pecr_breach_notification_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    uk_pecr_breach_notification_input_problems(Profile, Problems),
    hypothesis_for(Problems, Profile, OverriddenKey, NewValue, Hypothesis),
    uk_pecr_breach_notification_status(Hypothesis, NewStatus).

hypothesis_for([wrong_type(profile)], Profile, _, _, Profile).
hypothesis_for(Problems, Profile, OverriddenKey, NewValue, Hypothesis) :-
    dif(Problems, [wrong_type(profile)]),
    without_key(Profile, OverriddenKey, KeptElements),
    append(KeptElements, [attribute(OverriddenKey, NewValue)], Hypothesis).

without_key([], _, []).
without_key([attribute(ElementKey, _)|Elements], Key, KeptElements) :-
    ElementKey == Key,
    without_key(Elements, Key, KeptElements).
without_key([attribute(ElementKey, Value)|Elements], Key, [attribute(ElementKey, Value)|KeptElements]) :-
    ElementKey \== Key,
    without_key(Elements, Key, KeptElements).

test(what_if_lifts_the_protection_exception) :-
    findall(Status, uk_pecr_breach_notification_what_if([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, true)], protection_measures_demonstrated_to_authority, false, Status), Statuses),
    Statuses == [authority_and_individual_notification_due].
test(what_if_replaces_a_duplicated_key) :-
    findall(Status, uk_pecr_breach_notification_what_if([attribute(breach_provider_of_public_electronic_communications_service, false), attribute(breach_provider_of_public_electronic_communications_service, true)], breach_provider_of_public_electronic_communications_service, false, Status), Statuses),
    Statuses == [not_applicable].
test(what_if_on_a_non_list_is_refused) :-
    findall(Status, uk_pecr_breach_notification_what_if(not_a_profile, personal_data_breach_occurred, true, Status), Statuses),
    Statuses == [input_problems([wrong_type(profile)])].
test(profile_keys_has_fifteen_keys) :-
    uk_pecr_breach_notification_profile_keys(ProfileKeys),
    length(ProfileKeys, 15).
