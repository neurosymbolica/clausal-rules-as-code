% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_subject/1, dora_incident_report_deadlines_profile_for/2, dora_incident_report_deadlines_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2]).

dora_incident_report_deadlines_subject(ordinary_entity_no_holidays).
dora_incident_report_deadlines_subject(ordinary_entity_italy_december).
dora_incident_report_deadlines_subject(ordinary_entity_holidays_unstated).
dora_incident_report_deadlines_subject(credit_institution).
dora_incident_report_deadlines_subject(systemic_entity_with_decision).
dora_incident_report_deadlines_subject(entity_exclusion_unstated).
dora_incident_report_deadlines_subject(entity_decision_unstated).
dora_incident_report_deadlines_subject(profile_with_duplicate_holidays).
dora_incident_report_deadlines_subject(holiday_list_with_unreal_day).
dora_incident_report_deadlines_subject(holiday_list_with_leap_day).

dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
dora_incident_report_deadlines_profile_for(ordinary_entity_italy_december, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2025, 12, 8), date(2025, 12, 25), date(2025, 12, 26)])]).
dora_incident_report_deadlines_profile_for(ordinary_entity_holidays_unstated, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false)]).
dora_incident_report_deadlines_profile_for(credit_institution, [attribute(entity_excluded_from_weekend_relief, true), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
dora_incident_report_deadlines_profile_for(systemic_entity_with_decision, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, true), attribute(bank_holidays, [])]).
dora_incident_report_deadlines_profile_for(entity_exclusion_unstated, [attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).
dora_incident_report_deadlines_profile_for(entity_decision_unstated, [attribute(entity_excluded_from_weekend_relief, false), attribute(bank_holidays, [])]).
dora_incident_report_deadlines_profile_for(profile_with_duplicate_holidays, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, []), attribute(bank_holidays, [date(2025, 12, 25)]), attribute(member_state, ita)]).
dora_incident_report_deadlines_profile_for(holiday_list_with_unreal_day, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2025, 2, 29)])]).
dora_incident_report_deadlines_profile_for(holiday_list_with_leap_day, [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2028, 2, 29)])]).

dora_incident_report_deadlines_assess(Subject, Result) :-
    dora_incident_report_deadlines_profile_for(Subject, Profile),
    decide_dora_incident_report_deadlines(Profile, Result).

test(every_subject_has_one_profile) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    findall(Subject, dora_incident_report_deadlines_profile_for(Subject, _Profile), ProfiledSubjects),
    Subjects == ProfiledSubjects.
test(the_ordinary_entity_has_the_relief) :-
    dora_incident_report_deadlines_assess(ordinary_entity_no_holidays, dora_incident_report_deadlines_verdict(weekend_relief_applies, [cite(eu_reg_2025_301_art_5_4)])).
test(the_credit_institution_has_no_relief) :-
    dora_incident_report_deadlines_assess(credit_institution, dora_incident_report_deadlines_verdict(weekend_relief_excluded, [cite(eu_reg_2025_301_art_5_4)])).

test(the_credit_institution_does_not_get_the_relief, fail) :-
    dora_incident_report_deadlines_assess(credit_institution, dora_incident_report_deadlines_verdict(weekend_relief_applies, _Citations)).
