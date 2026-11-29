% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration_queries, [bsig_entities_and_registration_profile_keys/1, bsig_entities_and_registration_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_kernel, [bsig_entities_and_registration_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_bsig_entities_and_registration, [bsig_entities_and_registration_status/2]).

bsig_entities_and_registration_profile_keys([excluded_under_section_28_absatz_8, operator_of_critical_facility, entity_of_the_federal_administration, einrichtungsart, qualified_trust_service_provider, offers_goods_or_services_for_payment, activities_of_the_einrichtungsart_negligible, employee_count, annual_turnover_euro, annual_balance_sheet_total_euro, federal_body_named_in_section_29_absatz_3, einrichtungsart_named_in_section_60_absatz_1_satz_1]).

bsig_entities_and_registration_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    attribute_override(Profile, OverriddenKey, NewValue, Hypothesis),
    bsig_entities_and_registration_status(Hypothesis, NewStatus).

attribute_override([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
attribute_override([attribute(ElementKey, _OldValue)|Elements], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)|Elements]) :-
    ElementKey == OverriddenKey.
attribute_override([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, NewValue, [attribute(ElementKey, ElementValue)|Hypothesis]) :-
    ElementKey \== OverriddenKey,
    attribute_override(Elements, OverriddenKey, NewValue, Hypothesis).
