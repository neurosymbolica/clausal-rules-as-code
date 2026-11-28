% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_cra_art14_manufacturer_reporting_queries, [cra_art14_manufacturer_reporting_profile_keys/1, cra_art14_manufacturer_reporting_what_if/4, severe/0, not_severe/0, on_time/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_cra_art14_manufacturer_reporting_kernel, [cra_art14_manufacturer_reporting_input_problems/2]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_cra_art14_manufacturer_reporting, [cra_art14_manufacturer_reporting_status/2]).

cra_art14_manufacturer_reporting_profile_keys([economic_operator_role, operator_carried_out_substantial_modification, operator_places_product_under_own_name_or_trademark, affects_protection_of_sensitive_or_important_data_or_functions, leads_to_malicious_code_in_product_or_user_systems, early_warning_without_undue_delay, notification_without_undue_delay]).

cra_art14_manufacturer_reporting_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    attribute_override(Profile, OverriddenKey, NewValue, Hypothesis),
    cra_art14_manufacturer_reporting_status(Hypothesis, NewStatus).

attribute_override([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
attribute_override([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, NewValue, [attribute(ElementKey, ElementValue)|Overridden]) :-
    ElementKey \== OverriddenKey,
    attribute_override(Elements, OverriddenKey, NewValue, Overridden).
attribute_override([attribute(ElementKey, _)|Elements], OverriddenKey, NewValue, Overridden) :-
    ElementKey == OverriddenKey,
    attribute_override(Elements, OverriddenKey, NewValue, Overridden).

severe.

not_severe.

on_time.

test(profile_keys_hold_the_seven_contract_keys) :-
    cra_art14_manufacturer_reporting_profile_keys(Keys),
    length(Keys, 7).
test(profile_keys_start_with_the_role_key) :-
    cra_art14_manufacturer_reporting_profile_keys([economic_operator_role|_]).
test(what_if_adding_limb_b_true_makes_the_incident_severe) :-
    cra_art14_manufacturer_reporting_what_if([attribute(affects_protection_of_sensitive_or_important_data_or_functions, false)], leads_to_malicious_code_in_product_or_user_systems, true, severe).
test(what_if_replaces_an_existing_key) :-
    cra_art14_manufacturer_reporting_what_if([attribute(affects_protection_of_sensitive_or_important_data_or_functions, true), attribute(leads_to_malicious_code_in_product_or_user_systems, false)], affects_protection_of_sensitive_or_important_data_or_functions, false, not_severe).
