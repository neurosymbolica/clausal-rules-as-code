% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_content_queries, [nis2_incident_report_content_profile_keys/1, nis2_incident_report_content_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_content_kernel, [nis2_incident_report_content_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_content_nis2_incident_report_content, [nis2_incident_report_content_status/2]).

nis2_incident_report_content_profile_keys([member_state_provides_notification_to_competent_authority, significant_incident_cross_border_or_cross_sectoral]).

nis2_incident_report_content_what_if(Profile, _OverriddenKey, _NewValue, input_problems([wrong_type(profile)])) :-
    nis2_incident_report_content_input_problems(Profile, [wrong_type(profile)]).
nis2_incident_report_content_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    nis2_incident_report_content_input_problems(Profile, Problems),
    dif(Problems, [wrong_type(profile)]),
    replaced_attributes(Profile, OverriddenKey, NewValue, Found, Replaced),
    hypothesis_with_key(Found, Replaced, OverriddenKey, NewValue, Hypothesis),
    nis2_incident_report_content_status(Hypothesis, NewStatus).

replaced_attributes([], _, _, false, []).
replaced_attributes([Element|Elements], Key, Value, Found, [NewElement|NewElements]) :-
    replaced_element(Element, Key, Value, ElementFound, NewElement),
    replaced_attributes(Elements, Key, Value, RestFound, NewElements),
    found_either(ElementFound, RestFound, Found).

replaced_element(attribute(ElementKey, _), Key, Value, true, attribute(Key, Value)) :-
    ElementKey == Key.
replaced_element(attribute(ElementKey, ElementValue), Key, _, false, attribute(ElementKey, ElementValue)) :-
    ElementKey \== Key.

found_either(true, _, true).
found_either(false, Found, Found).

hypothesis_with_key(true, Replaced, _, _, Replaced).
hypothesis_with_key(false, Replaced, Key, Value, Hypothesis) :-
    append(Replaced, [attribute(Key, Value)], Hypothesis).
