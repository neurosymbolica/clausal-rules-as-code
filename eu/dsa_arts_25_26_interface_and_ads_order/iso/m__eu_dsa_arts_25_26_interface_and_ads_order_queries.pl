% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_25_26_interface_and_ads_order_queries, [dsa_arts_25_26_interface_and_ads_order_profile_keys/1, dsa_arts_25_26_interface_and_ads_order_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_kernel, [dsa_arts_25_26_interface_and_ads_order_input_problems/2]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_dsa_arts_25_26_interface_and_ads_order, [dsa_arts_25_26_interface_and_ads_order_status/2]).

dsa_arts_25_26_interface_and_ads_order_profile_keys([advertisements_presented_to_recipient_on_interface, interface_deceives_manipulates_or_impairs_free_and_informed_decisions, practice_covered_by_directive_2005_29_or_regulation_2016_679, recipients_can_identify_that_information_is_advertisement, recipients_can_identify_person_on_whose_behalf_advertisement_is_presented, recipients_can_access_meaningful_information_on_main_parameters, person_who_paid_differs_from_person_on_whose_behalf_advertisement_is_presented, recipients_can_identify_person_who_paid_for_advertisement, advertisements_based_on_profiling_using_special_categories_of_personal_data, commercial_communications_declaration_functionality_provided, recipient_declared_content_contains_commercial_communications, other_recipients_can_identify_declared_commercial_communications, provider_qualifies_as_micro_or_small_enterprise, provider_within_12_months_after_losing_micro_or_small_status, designated_as_very_large_online_platform]).

dsa_arts_25_26_interface_and_ads_order_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    dsa_arts_25_26_interface_and_ads_order_status(Hypothesis, NewStatus).

override_attribute(Profile, OverriddenKey, NewValue, Hypothesis) :-
    without_key(Profile, OverriddenKey, Kept),
    append(Kept, [attribute(OverriddenKey, NewValue)], Hypothesis).

without_key([], _, []).
without_key([attribute(ElementKey, _)|Elements], OverriddenKey, Kept) :-
    ElementKey == OverriddenKey,
    without_key(Elements, OverriddenKey, Kept).
without_key([attribute(ElementKey, Value)|Elements], OverriddenKey, [attribute(ElementKey, Value)|Kept]) :-
    ElementKey \== OverriddenKey,
    without_key(Elements, OverriddenKey, Kept).
