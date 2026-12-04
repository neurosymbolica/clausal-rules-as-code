% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_queries, [dora_incident_report_deadlines_profile_keys/1, dora_incident_report_deadlines_what_if/4, dora_incident_report_deadlines_deadline/3, dora_incident_report_deadlines_compliance_check/3, dora_incident_report_deadlines_obligations/3, dora_incident_report_deadlines_reading_comparison/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2]).

dora_incident_report_deadlines_profile_keys([entity_excluded_from_weekend_relief, competent_authority_decision_notified, bank_holidays]).

deadline_query(initial_notification_period_end).
deadline_query(intermediate_report_period_end).
deadline_query(final_report_period_end).
deadline_query(notification_period_end_other_reading).
deadline_query(initial_notification_delay_notice_period_end).
deadline_query(intermediate_report_delay_notice_period_end).
deadline_query(final_report_delay_notice_period_end).

compliance_query(initial_notification_deadline_met).
compliance_query(intermediate_report_deadline_met).
compliance_query(final_report_deadline_met).
compliance_query(initial_notification_delay_notice_deadline_met).
compliance_query(intermediate_report_delay_notice_deadline_met).
compliance_query(final_report_delay_notice_deadline_met).

other_reading_own_query(7, initial_notification_period_end).
other_reading_own_query(4, intermediate_report_period_end).

dora_incident_report_deadlines_deadline(Request, Result, Citations) :-
    functor(Request, QueryName, _InputCount),
    deadline_query(QueryName),
    decide_dora_incident_report_deadlines(Request, dora_incident_report_deadlines_verdict(Result, Citations)).

dora_incident_report_deadlines_compliance_check(Request, Result, Citations) :-
    functor(Request, QueryName, _InputCount),
    compliance_query(QueryName),
    decide_dora_incident_report_deadlines(Request, dora_incident_report_deadlines_verdict(Result, Citations)).

dora_incident_report_deadlines_obligations(Profile, Result, Citations) :-
    decide_dora_incident_report_deadlines(delay_notice_duty_content(Profile), dora_incident_report_deadlines_verdict(Result, Citations)).

dora_incident_report_deadlines_reading_comparison(Request, OwnStatus, OtherStatus) :-
    Request =.. [notification_period_end_other_reading|Inputs],
    length(Inputs, InputCount),
    other_reading_own_query(InputCount, OwnQueryName),
    OwnRequest =.. [OwnQueryName|Inputs],
    dora_incident_report_deadlines_status(OwnRequest, OwnStatus),
    dora_incident_report_deadlines_status(Request, OtherStatus).

dora_incident_report_deadlines_what_if(Request, ProfileKey, NewValue, NewStatus) :-
    Request =.. [QueryName, Profile|Inputs],
    profile_without_key(Profile, ProfileKey, KeptAttributes),
    append(KeptAttributes, [attribute(ProfileKey, NewValue)], Hypothesis),
    HypotheticalRequest =.. [QueryName, Hypothesis|Inputs],
    dora_incident_report_deadlines_status(HypotheticalRequest, NewStatus).

profile_without_key([], _, []).
profile_without_key([attribute(ElementKey, _ElementValue)|Elements], ProfileKey, Kept) :-
    ElementKey == ProfileKey,
    profile_without_key(Elements, ProfileKey, Kept).
profile_without_key([attribute(ElementKey, ElementValue)|Elements], ProfileKey, [attribute(ElementKey, ElementValue)|Kept]) :-
    ElementKey \== ProfileKey,
    profile_without_key(Elements, ProfileKey, Kept).

test(the_profile_keys_in_contract_order) :-
    dora_incident_report_deadlines_profile_keys([entity_excluded_from_weekend_relief, competent_authority_decision_notified, bank_holidays]).
test(what_if_an_excluded_entity_keeps_the_saturday_end) :-
    dora_incident_report_deadlines_what_if(intermediate_report_period_end([], date(2025, 12, 3), 10, 0), entity_excluded_from_weekend_relief, true, ends(period_end(date(2025, 12, 6), 10, 0))).
test(what_if_replaces_a_present_key_once) :-
    findall(Status, dora_incident_report_deadlines_what_if(intermediate_report_period_end([attribute(entity_excluded_from_weekend_relief, true), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 3), 10, 0), entity_excluded_from_weekend_relief, false, Status), Statuses),
    Statuses == [ends(period_end(date(2025, 12, 8), 12, 0))].
test(deadline_serves_a_period_end_request) :-
    dora_incident_report_deadlines_deadline(final_report_period_end([attribute(bank_holidays, [])], date(2025, 1, 31)), ends(period_end(date(2025, 2, 28), 24, 0)), _Citations).
test(compliance_check_serves_a_deadline_met_request) :-
    dora_incident_report_deadlines_compliance_check(final_report_deadline_met([], date(2025, 1, 31), date(2025, 3, 1), 0, 0), met, _Citations).
test(obligations_are_the_two_parts_of_the_duty) :-
    dora_incident_report_deadlines_obligations([], duties([inform_competent_authority_of_inability, explain_reasons_for_delay]), [cite(eu_reg_2025_301_art_5_3)]).
test(the_other_reading_is_the_own_end_rounded_down) :-
    dora_incident_report_deadlines_reading_comparison(notification_period_end_other_reading([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 12, 1), 10, 30), ends(period_end(date(2025, 12, 4), 10, 30)), ends(period_end(date(2025, 12, 4), 10, 0))).

test(deadline_refuses_a_compliance_request, fail) :-
    dora_incident_report_deadlines_deadline(final_report_deadline_met([], date(2025, 1, 31), date(2025, 3, 1), 0, 0), _Result, _Citations).
