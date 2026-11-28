% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_queries, [dora_incident_report_deadlines_profile_keys/1, dora_incident_report_deadlines_what_if/4, entity_excluded_from_weekend_relief/0, competent_authority_decision_notified/0, bank_holidays/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2]).

dora_incident_report_deadlines_profile_keys([entity_excluded_from_weekend_relief, competent_authority_decision_notified, bank_holidays]).

entity_excluded_from_weekend_relief.

competent_authority_decision_notified.

bank_holidays.

dora_incident_report_deadlines_what_if(Request, OverriddenKey, NewValue, NewVerdict) :-
    compound(Request),
    Request =.. [QueryName, Profile|Inputs],
    profile_without_key(Profile, OverriddenKey, KeptAttributes),
    append(KeptAttributes, [attribute(OverriddenKey, NewValue)], Hypothesis),
    HypotheticalRequest =.. [QueryName, Hypothesis|Inputs],
    decide_dora_incident_report_deadlines(HypotheticalRequest, NewVerdict).

profile_without_key(Profile, _, []) :-
    Profile == [].
profile_without_key(Profile, Key, Kept) :-
    nonvar(Profile),
    Profile = [Element|Elements],
    element_kept(Element, Key, Kept, Rest),
    profile_without_key(Elements, Key, Rest).

element_kept(Element, Key, Kept, Kept) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == Key.
element_kept(Element, Key, [Element|Rest], Rest) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== Key.
element_kept(Element, _, [Element|Rest], Rest) :-
    nonvar(Element),
    Element \= attribute(_, _).
element_kept(Element, _, [Element|Rest], Rest) :-
    var(Element).

test(the_profile_keys_follow_the_contract_order) :-
    dora_incident_report_deadlines_profile_keys(Keys),
    Keys == [entity_excluded_from_weekend_relief, competent_authority_decision_notified, bank_holidays].
test(the_profile_key_atoms_are_served) :-
    entity_excluded_from_weekend_relief,
    competent_authority_decision_notified,
    bank_holidays.
test(what_if_an_excluded_entity_keeps_the_saturday_end) :-
    dora_incident_report_deadlines_what_if(initial_notification_period_end([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1), entity_excluded_from_weekend_relief, true, dora_incident_report_deadlines_verdict(Result, _)),
    Result == ends(period_end(date(2025, 3, 8), 0, 1)).
test(what_if_the_relief_stays_when_the_entity_is_not_excluded) :-
    dora_incident_report_deadlines_what_if(initial_notification_period_end([attribute(entity_excluded_from_weekend_relief, true), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 3, 7), 20, 0, date(2025, 3, 7), 20, 1), entity_excluded_from_weekend_relief, false, dora_incident_report_deadlines_verdict(Result, _)),
    Result == ends(period_end(date(2025, 3, 10), 12, 0)).
test(what_if_the_absent_holidays_are_given) :-
    findall(Verdict, dora_incident_report_deadlines_what_if(final_report_period_end([], date(2025, 3, 15)), bank_holidays, [], Verdict), Verdicts),
    Verdicts = [dora_incident_report_deadlines_verdict(Result, _)],
    Result == ends(period_end(date(2025, 4, 15), 24, 0)).
test(the_input_check_is_reexported) :-
    dora_incident_report_deadlines_input_problems([foo], Problems),
    Problems == [wrong_type(profile)].
