% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation_fixtures, [dpdp_breach_intimation_subject/1, dpdp_breach_intimation_profile_for/2, dpdp_breach_intimation_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_breach_intimation_dpdp_breach_intimation, [decide_dpdp_breach_intimation/2]).

dpdp_breach_intimation_subject(rule_seven_first_day_seventy_two_hours).
dpdp_breach_intimation_subject(rule_seven_day_before_manner_not_prescribed).
dpdp_breach_intimation_subject(longer_period_allowed).
dpdp_breach_intimation_subject(longer_period_refused).
dpdp_breach_intimation_subject(section_8_6_not_in_force).
dpdp_breach_intimation_subject(not_data_fiduciary).
dpdp_breach_intimation_subject(not_personal_data_breach).
dpdp_breach_intimation_subject(section_8_6_key_missing).
dpdp_breach_intimation_subject(fiduciary_key_missing).
dpdp_breach_intimation_subject(breach_key_missing).
dpdp_breach_intimation_subject(aware_date_key_missing).
dpdp_breach_intimation_subject(longer_period_key_missing_rule_seven_in_force).
dpdp_breach_intimation_subject(longer_period_key_missing_before_rule_seven).
dpdp_breach_intimation_subject(fiduciary_unsure).
dpdp_breach_intimation_subject(breach_unsure).
dpdp_breach_intimation_subject(unknown_key_profile).
dpdp_breach_intimation_subject(crisp_key_given_unsure).
dpdp_breach_intimation_subject(duplicate_section_key).

full_profile(InForce, AwareDate, Fiduciary, Breach, Longer, [attribute(section_8_6_in_force_when_aware, InForce), attribute(became_aware_date, AwareDate), attribute(acts_as_data_fiduciary, Fiduciary), attribute(is_personal_data_breach, Breach), attribute(board_allowed_longer_period, Longer)]).

dpdp_breach_intimation_profile_for(rule_seven_first_day_seventy_two_hours, Profile) :-
    full_profile(true, date(2027, 5, 13), true, true, false, Profile).
dpdp_breach_intimation_profile_for(rule_seven_day_before_manner_not_prescribed, Profile) :-
    full_profile(true, date(2027, 5, 12), true, true, false, Profile).
dpdp_breach_intimation_profile_for(longer_period_allowed, Profile) :-
    full_profile(true, date(2027, 6, 1), true, true, true, Profile).
dpdp_breach_intimation_profile_for(longer_period_refused, Profile) :-
    full_profile(true, date(2027, 6, 1), true, true, false, Profile).
dpdp_breach_intimation_profile_for(section_8_6_not_in_force, Profile) :-
    full_profile(false, date(2027, 5, 13), true, true, false, Profile).
dpdp_breach_intimation_profile_for(not_data_fiduciary, Profile) :-
    full_profile(true, date(2027, 5, 13), false, true, false, Profile).
dpdp_breach_intimation_profile_for(not_personal_data_breach, Profile) :-
    full_profile(true, date(2027, 5, 13), true, false, false, Profile).
dpdp_breach_intimation_profile_for(section_8_6_key_missing, [attribute(became_aware_date, date(2027, 5, 13)), attribute(acts_as_data_fiduciary, true), attribute(is_personal_data_breach, true), attribute(board_allowed_longer_period, false)]).
dpdp_breach_intimation_profile_for(fiduciary_key_missing, [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 5, 13)), attribute(is_personal_data_breach, true), attribute(board_allowed_longer_period, false)]).
dpdp_breach_intimation_profile_for(breach_key_missing, [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 5, 13)), attribute(acts_as_data_fiduciary, true), attribute(board_allowed_longer_period, false)]).
dpdp_breach_intimation_profile_for(aware_date_key_missing, [attribute(section_8_6_in_force_when_aware, true), attribute(acts_as_data_fiduciary, true), attribute(is_personal_data_breach, true), attribute(board_allowed_longer_period, false)]).
dpdp_breach_intimation_profile_for(longer_period_key_missing_rule_seven_in_force, [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 5, 13)), attribute(acts_as_data_fiduciary, true), attribute(is_personal_data_breach, true)]).
dpdp_breach_intimation_profile_for(longer_period_key_missing_before_rule_seven, [attribute(section_8_6_in_force_when_aware, true), attribute(became_aware_date, date(2027, 5, 12)), attribute(acts_as_data_fiduciary, true), attribute(is_personal_data_breach, true)]).
dpdp_breach_intimation_profile_for(fiduciary_unsure, Profile) :-
    full_profile(true, date(2027, 6, 1), unsure, true, false, Profile).
dpdp_breach_intimation_profile_for(breach_unsure, Profile) :-
    full_profile(true, date(2027, 6, 1), true, unsure, false, Profile).
dpdp_breach_intimation_profile_for(unknown_key_profile, Profile) :-
    full_profile(true, date(2027, 5, 13), true, true, false, BaseProfile),
    append(BaseProfile, [attribute(severity, high)], Profile).
dpdp_breach_intimation_profile_for(crisp_key_given_unsure, Profile) :-
    full_profile(true, date(2027, 5, 13), true, true, unsure, Profile).
dpdp_breach_intimation_profile_for(duplicate_section_key, Profile) :-
    full_profile(true, date(2027, 5, 13), true, true, false, BaseProfile),
    append(BaseProfile, [attribute(section_8_6_in_force_when_aware, true)], Profile).

dpdp_breach_intimation_assess(Subject, Result) :-
    dpdp_breach_intimation_profile_for(Subject, Profile),
    decide_dpdp_breach_intimation(Profile, Result).

test(every_subject_has_one_profile) :-
    findall(Subject, dpdp_breach_intimation_subject(Subject), Subjects),
    findall(Subject, dpdp_breach_intimation_profile_for(Subject, _), ProfiledSubjects),
    Subjects == ProfiledSubjects.
test(the_first_day_subject_is_required) :-
    dpdp_breach_intimation_assess(rule_seven_first_day_seventy_two_hours, dpdp_breach_intimation_verdict(intimation_required, _)).

test(the_day_before_subject_is_not_required, fail) :-
    dpdp_breach_intimation_assess(rule_seven_day_before_manner_not_prescribed, dpdp_breach_intimation_verdict(intimation_required, _)).
