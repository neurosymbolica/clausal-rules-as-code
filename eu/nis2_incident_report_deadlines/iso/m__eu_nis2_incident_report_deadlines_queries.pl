% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_queries, [nis2_incident_report_deadlines_profile_keys/1, nis2_incident_report_deadlines_what_if/4, met/0, not_met/0, ends/1, period_end/2, indeterminate/1, input_problems/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [nis2_incident_report_deadlines_status/2]).

nis2_incident_report_deadlines_profile_keys([trust_service_provider_incident_affects_trust_services, public_holidays]).

met.

not_met.

ends(period_end(_Date, _Hour)).

period_end(date(_Year, _Month, _Day), _Hour).

indeterminate([_Key]).

input_problems([_Problem|_Problems]).

nis2_incident_report_deadlines_what_if(Request, OverriddenKey, NewValue, NewStatus) :-
    request_profile(Request, Profile, HypothesisProfile, Hypothesis),
    overridden_profile(Profile, OverriddenKey, NewValue, HypothesisProfile),
    nis2_incident_report_deadlines_status(Hypothesis, NewStatus).

request_profile(period_end_case(Profile, Step, AnchorDate, AnchorHour), Profile, NewProfile, period_end_case(NewProfile, Step, AnchorDate, AnchorHour)).
request_profile(deadline_case(Profile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour), Profile, NewProfile, deadline_case(NewProfile, Step, AnchorDate, AnchorHour, ActionDate, ActionHour)).

overridden_profile(Profile, Key, Value, NewProfile) :-
    nis2_incident_report_deadlines_input_problems(Profile, Problems),
    profile_override(Problems, Profile, Key, Value, NewProfile).

profile_override([wrong_type(profile)], Profile, _, _, Profile).
profile_override(Problems, Profile, Key, Value, NewProfile) :-
    Problems \= [wrong_type(profile)],
    profile_without_key(Profile, Key, KeptEntries),
    append(KeptEntries, [attribute(Key, Value)], NewProfile).

profile_without_key([], _, []).
profile_without_key([attribute(EntryKey, _)|Entries], Key, KeptEntries) :-
    EntryKey == Key,
    profile_without_key(Entries, Key, KeptEntries).
profile_without_key([attribute(EntryKey, EntryValue)|Entries], Key, [attribute(EntryKey, EntryValue)|KeptEntries]) :-
    EntryKey \== Key,
    profile_without_key(Entries, Key, KeptEntries).

test(the_profile_keys_are_in_contract_order) :-
    nis2_incident_report_deadlines_profile_keys([trust_service_provider_incident_affects_trust_services, public_holidays]).
test(the_result_constructors_have_their_forms) :-
    met,
    not_met,
    ends(period_end(date(2025, 3, 15), 10)),
    period_end(date(2025, 4, 14), 24),
    indeterminate([public_holidays]),
    input_problems([wrong_type(step)]).
test(what_if_the_provider_is_a_trust_service_provider) :-
    findall(Status, nis2_incident_report_deadlines_what_if(period_end_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2025, 3, 14), 10), trust_service_provider_incident_affects_trust_services, true, Status), Statuses),
    Statuses == [ends(period_end(date(2025, 3, 15), 10))].
test(what_if_the_provider_is_not_a_trust_service_provider) :-
    nis2_incident_report_deadlines_what_if(period_end_case([], incident_notification, date(2025, 3, 14), 10), trust_service_provider_incident_affects_trust_services, false, ends(period_end(date(2025, 3, 17), 10))).
test(what_if_a_holiday_is_listed) :-
    nis2_incident_report_deadlines_what_if(deadline_case([attribute(public_holidays, [])], final_report, date(2025, 3, 12), 0, date(2025, 4, 15), 0), public_holidays, [date(2025, 4, 14)], met).
test(what_if_keeps_a_malformed_profile_malformed) :-
    nis2_incident_report_deadlines_what_if(period_end_case(profile, early_warning, date(2025, 3, 14), 10), public_holidays, [], input_problems([wrong_type(profile)])).

test(an_empty_list_is_not_an_input_problems_form, fail) :-
    input_problems([]).
