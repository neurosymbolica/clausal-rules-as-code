% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_risk_and_reporting_duties_queries, [bsig_risk_and_reporting_duties_profile_keys/1, bsig_risk_and_reporting_duties_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_kernel, [bsig_risk_and_reporting_duties_input_problems/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_bsig_risk_and_reporting_duties, [bsig_risk_and_reporting_duties_status/2, risk_management_measures_duty/4, critical_facility_operator_duties/4, incident_significance/4, incident_reporting_steps/3, reporting_step_timeliness/5, final_report_period_end/4, final_report_deadline_met/5, incident_recipient_information_duty/4, cyber_threat_information_duty/4, management_duties/4, management_liability/3]).

bsig_risk_and_reporting_duties_profile_keys([entity_class, einrichtungsart_named_in_section_30_absatz_3, entity_of_the_federal_administration, event_is_security_incident, reporting_channel_established, bundesamt_ordered_recipient_information, severe_operational_disruption_or_financial_loss, considerable_damage_to_other_persons, bundesamt_requested_interim_report, incident_ongoing_at_final_report_due, operator_of_critical_facility, incident_affects_or_could_affect_operated_critical_facility, early_initial_report_without_undue_delay, incident_report_without_undue_delay, entity_in_a_sector_named_in_section_35_absatz_2, significant_cyber_threat, recipient_interests_prevail, management_duty_breached, damage_culpably_caused, company_law_contains_liability_rule, significant_incident_defined_by_regulation_under_section_56_absatz_5]).

bsig_risk_and_reporting_duties_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    overridden_profile(Profile, OverriddenKey, NewValue, Hypothesis),
    bsig_risk_and_reporting_duties_status(Hypothesis, NewStatus).

overridden_profile([], Key, Value, [attribute(Key, Value)]).
overridden_profile([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|Hypothesis]) :-
    ElementKey \== Key,
    overridden_profile(Elements, Key, Value, Hypothesis).
overridden_profile([attribute(ElementKey, _)|Elements], Key, Value, Hypothesis) :-
    ElementKey == Key,
    overridden_profile(Elements, Key, Value, Hypothesis).

test(what_if_a_class_turns_the_duty_on) :-
    bsig_risk_and_reporting_duties_what_if([attribute(entity_class, neither), attribute(einrichtungsart_named_in_section_30_absatz_3, false)], entity_class, wichtige_einrichtung, applies).
test(what_if_neither_turns_the_duty_off) :-
    bsig_risk_and_reporting_duties_what_if([attribute(entity_class, wichtige_einrichtung), attribute(einrichtungsart_named_in_section_30_absatz_3, false)], entity_class, neither, does_not_apply).
test(what_if_adds_an_absent_key) :-
    bsig_risk_and_reporting_duties_what_if([attribute(entity_class, wichtige_einrichtung)], einrichtungsart_named_in_section_30_absatz_3, true, applies_with_priority_of_commission_implementing_act).
test(what_if_one_solution) :-
    findall(Status, bsig_risk_and_reporting_duties_what_if([attribute(entity_class, wichtige_einrichtung)], einrichtungsart_named_in_section_30_absatz_3, false, Status), Statuses),
    Statuses == [applies].
test(re_exported_reporting_steps_answer) :-
    incident_reporting_steps([attribute(entity_class, neither)], no_reporting_duty, Citations),
    length(Citations, 14).

test(what_if_neither_is_not_applies, fail) :-
    bsig_risk_and_reporting_duties_what_if([attribute(entity_class, wichtige_einrichtung), attribute(einrichtungsart_named_in_section_30_absatz_3, false)], entity_class, neither, applies).
