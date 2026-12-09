% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_queries, [uk_pecr_breach_notification_profile_keys/1, uk_pecr_breach_notification_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [include/3]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [uk_pecr_breach_notification_status/2]).

uk_pecr_breach_notification_profile_keys([breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, authority_required_individual_notification, breach_likely_to_adversely_affect_subscriber_or_user, protection_measures_demonstrated_to_authority, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, delay_justified_by_reasons, notification_describes_nature_of_breach, notification_describes_consequences_of_breach, notification_describes_measures_taken_or_proposed, communication_made_without_undue_delay, communication_describes_nature_of_breach, communication_gives_contact_point, communication_recommends_mitigation_measures]).

uk_pecr_breach_notification_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    profile_with_value(Profile, OverriddenKey, NewValue, Hypothesis),
    uk_pecr_breach_notification_status(Hypothesis, NewStatus).

profile_with_value(Profile, OverriddenKey, NewValue, Hypothesis) :-
    include(other_key(OverriddenKey), Profile, KeptAttributes),
    append(KeptAttributes, [attribute(OverriddenKey, NewValue)], Hypothesis).

other_key(OverriddenKey, attribute(ElementKey, _Value)) :-
    ElementKey \== OverriddenKey.

test(the_schema_lists_fifteen_keys) :-
    uk_pecr_breach_notification_profile_keys(ProfileKeys),
    length(ProfileKeys, 15).
test(what_if_withdrawn_protection_owes_both) :-
    uk_pecr_breach_notification_what_if([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, true)], protection_measures_demonstrated_to_authority, false, authority_and_individual_notification_due).
test(what_if_adds_an_absent_key) :-
    uk_pecr_breach_notification_what_if([attribute(breach_provider_of_public_electronic_communications_service, true)], personal_data_breach_occurred, false, not_applicable).
test(what_if_replaces_a_duplicated_key) :-
    uk_pecr_breach_notification_what_if([attribute(personal_data_breach_occurred, true), attribute(personal_data_breach_occurred, true)], personal_data_breach_occurred, false, not_applicable).
test(what_if_has_exactly_one_answer) :-
    findall(NewStatus, uk_pecr_breach_notification_what_if([attribute(personal_data_breach_occurred, true)], breach_provider_of_public_electronic_communications_service, false, NewStatus), Answers),
    Answers == [not_applicable].

test(what_if_withdrawn_protection_is_not_commission_only, fail) :-
    uk_pecr_breach_notification_what_if([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, true), attribute(protection_measures_demonstrated_to_authority, true)], protection_measures_demonstrated_to_authority, false, authority_notification_due).
