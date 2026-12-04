% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_queries, [dora_incident_report_deadlines_profile_keys/1, dora_incident_report_deadlines_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [dora_incident_report_deadlines_status/2]).

dora_incident_report_deadlines_profile_keys([entity_excluded_from_weekend_relief, competent_authority_decision_notified, bank_holidays]).

dora_incident_report_deadlines_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    dora_incident_report_deadlines_input_problems(Profile, Problems),
    what_if_route(Problems, Profile, OverriddenKey, NewValue, NewStatus).

what_if_route([wrong_type(profile)], Profile, _OverriddenKey, _NewValue, NewStatus) :-
    dora_incident_report_deadlines_status(Profile, NewStatus).
what_if_route(Problems, Profile, OverriddenKey, NewValue, NewStatus) :-
    dif(Problems, [wrong_type(profile)]),
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    dora_incident_report_deadlines_status(Hypothesis, NewStatus).

override_attribute([], ProfileKey, NewValue, [attribute(ProfileKey, NewValue)]).
override_attribute([attribute(ElementKey, _ElementValue)|Elements], ProfileKey, NewValue, Hypothesis) :-
    ElementKey == ProfileKey,
    override_attribute(Elements, ProfileKey, NewValue, Hypothesis).
override_attribute([attribute(ElementKey, ElementValue)|Elements], ProfileKey, NewValue, [attribute(ElementKey, ElementValue)|Hypothesis]) :-
    ElementKey \== ProfileKey,
    override_attribute(Elements, ProfileKey, NewValue, Hypothesis).

test(the_profile_keys_are_in_contract_order) :-
    dora_incident_report_deadlines_profile_keys([entity_excluded_from_weekend_relief, competent_authority_decision_notified, bank_holidays]).
test(an_exclusion_set_true_removes_the_relief) :-
    findall(NewStatus, dora_incident_report_deadlines_what_if([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], entity_excluded_from_weekend_relief, true, NewStatus), Statuses),
    Statuses == [weekend_relief_excluded].
test(an_exclusion_set_false_keeps_the_relief) :-
    dora_incident_report_deadlines_what_if([attribute(entity_excluded_from_weekend_relief, true), attribute(competent_authority_decision_notified, false)], entity_excluded_from_weekend_relief, false, weekend_relief_applies).
test(an_override_on_an_empty_profile_names_the_next_key) :-
    dora_incident_report_deadlines_what_if([], entity_excluded_from_weekend_relief, false, indeterminate([competent_authority_decision_notified])).
test(an_override_clears_a_duplicate_key) :-
    dora_incident_report_deadlines_what_if([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, true), attribute(competent_authority_decision_notified, false)], competent_authority_decision_notified, false, weekend_relief_applies).
test(an_override_outside_the_type_is_an_input_problem) :-
    dora_incident_report_deadlines_what_if([], competent_authority_decision_notified, maybe, input_problems([wrong_type(competent_authority_decision_notified)])).
test(a_non_list_keeps_its_input_problem) :-
    dora_incident_report_deadlines_what_if(wrong, entity_excluded_from_weekend_relief, false, input_problems([wrong_type(profile)])).
