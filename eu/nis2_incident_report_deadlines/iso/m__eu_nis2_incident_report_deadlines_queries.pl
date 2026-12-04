% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_queries, [nis2_incident_report_deadlines_profile_keys/1, nis2_incident_report_deadlines_what_if/4, met/0, not_met/0, end_of_hour/0, trust_service_provider_incident_affects_trust_services/0, public_holidays/0, early_warning/0, incident_notification/0, final_report/0, progress_report/0, final_report_after_handling/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [(=)/3]).
:- use_module(library(reif), [if_/3]).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [nis2_incident_report_deadlines_status/2]).

nis2_incident_report_deadlines_profile_keys([trust_service_provider_incident_affects_trust_services, public_holidays]).

met.

not_met.

end_of_hour.

trust_service_provider_incident_affects_trust_services.

public_holidays.

early_warning.

incident_notification.

final_report.

progress_report.

final_report_after_handling.

nis2_incident_report_deadlines_what_if(Case, OverriddenKey, NewValue, NewStatus) :-
    case_with_profile(Case, Profile, Hypothesis, HypotheticalCase),
    attribute_list_override(Profile, OverriddenKey, NewValue, Hypothesis),
    nis2_incident_report_deadlines_status(HypotheticalCase, NewStatus).

attribute_list_override(Profile, Key, Value, [attribute(Key, Value)|KeptAttributes]) :-
    attributes_without_key(Profile, Key, KeptAttributes).

attributes_without_key([], _, []).
attributes_without_key([attribute(ElementKey, ElementValue)|Attributes], Key, KeptAttributes) :-
    if_(ElementKey = Key, KeptAttributes = RestKeptAttributes, KeptAttributes = [attribute(ElementKey, ElementValue)|RestKeptAttributes]),
    attributes_without_key(Attributes, Key, RestKeptAttributes).

case_with_profile(period_end_case(Profile, Step, AnchorDate, AnchorHour), Profile, NewProfile, period_end_case(NewProfile, Step, AnchorDate, AnchorHour)).
case_with_profile(deadline_met_case(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour), Profile, NewProfile, deadline_met_case(NewProfile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour)).
case_with_profile(other_reading_case(Profile, Step, AnchorDate, AnchorHour), Profile, NewProfile, other_reading_case(NewProfile, Step, AnchorDate, AnchorHour)).
