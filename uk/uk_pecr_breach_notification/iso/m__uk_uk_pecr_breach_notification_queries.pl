% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_queries, [uk_pecr_breach_notification_profile_keys/1, uk_pecr_breach_notification_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [personal_data_breach_notification_status/3, breach_notification_verdict/4]).

uk_pecr_breach_notification_profile_keys([breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, authority_required_individual_notification, breach_likely_to_adversely_affect_subscriber_or_user, protection_measures_demonstrated_to_authority, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, delay_justified_by_reasons, notification_describes_nature_of_breach, notification_describes_consequences_of_breach, notification_describes_measures_taken_or_proposed, communication_made_without_undue_delay, communication_describes_nature_of_breach, communication_gives_contact_point, communication_recommends_mitigation_measures]).

uk_pecr_breach_notification_what_if(Profile, OverriddenKey, NewValue, NewResult) :-
    attribute_override(Profile, OverriddenKey, NewValue, Hypothesis),
    personal_data_breach_notification_status(Hypothesis, NewResult, _Citations).

attribute_override(Profile, Key, Value, Hypothesis) :-
    other_attributes(Profile, Key, Others),
    append(Others, [attribute(Key, Value)], Hypothesis).

other_attributes([], _, []).
other_attributes([attribute(ElementKey, _)|Elements], Key, Others) :-
    ElementKey == Key,
    other_attributes(Elements, Key, Others).
other_attributes([attribute(ElementKey, Value)|Elements], Key, [attribute(ElementKey, Value)|Others]) :-
    ElementKey \== Key,
    other_attributes(Elements, Key, Others).

verdict_at_hours(Profile, HoursElapsed, Verdict) :-
    breach_notification_verdict(Profile, HoursElapsed, Verdict, _Cites).

test(the_schema_has_fifteen_keys) :-
    uk_pecr_breach_notification_profile_keys(ProfileKeys),
    length(ProfileKeys, 15).
test(the_commission_only_baseline) :-
    personal_data_breach_notification_status([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, false)], Result, _),
    Result == authority_notification_due.
test(what_if_the_commission_requires_notification) :-
    uk_pecr_breach_notification_what_if([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(authority_required_individual_notification, false), attribute(breach_likely_to_adversely_affect_subscriber_or_user, false)], authority_required_individual_notification, true, Result),
    Result == authority_and_individual_notification_due.
test(what_if_an_absent_key_is_added) :-
    uk_pecr_breach_notification_what_if([attribute(breach_provider_of_public_electronic_communications_service, true)], personal_data_breach_occurred, false, Result),
    Result == not_applicable.
test(what_if_gives_one_answer) :-
    findall(Result, uk_pecr_breach_notification_what_if([], breach_provider_of_public_electronic_communications_service, false, Result), Results),
    Results == [not_applicable].
test(what_if_replaces_a_duplicated_key) :-
    uk_pecr_breach_notification_what_if([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(personal_data_breach_occurred, false)], personal_data_breach_occurred, false, Result),
    Result == not_applicable.
test(exactly_72_hours_is_in_time) :-
    verdict_at_hours([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 72, Verdict),
    Verdict == eligible.
test(zero_hours_is_in_time) :-
    verdict_at_hours([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true)], 0, Verdict),
    Verdict == eligible.
test(seventy_three_hours_without_reasons_is_late) :-
    verdict_at_hours([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 73, Verdict),
    Verdict == notification_requirement_not_met(reasons_for_delay).
test(the_reexported_input_check_reads_the_profile) :-
    uk_pecr_breach_notification_input_problems([attribute(stray, 1)], Problems),
    Problems == [unknown_key(stray)].

test(seventy_three_hours_without_reasons_is_not_eligible, fail) :-
    verdict_at_hours([attribute(breach_provider_of_public_electronic_communications_service, true), attribute(personal_data_breach_occurred, true), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false)], 73, eligible).
