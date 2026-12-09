% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_fixtures, [dpdp_significant_fiduciary_subject/1, dpdp_significant_fiduciary_profile_for/2, dpdp_significant_fiduciary_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_significant_fiduciary_dpdp_significant_fiduciary, [decide_dpdp_significant_fiduciary/2]).

dpdp_significant_fiduciary_subject(designated_after_rule_13).
dpdp_significant_fiduciary_subject(designated_on_rule_13_first_day).
dpdp_significant_fiduciary_subject(designated_day_before_rule_13).
dpdp_significant_fiduciary_subject(no_specified_data).
dpdp_significant_fiduciary_subject(not_designated).
dpdp_significant_fiduciary_subject(section_10_not_in_force).
dpdp_significant_fiduciary_subject(designation_unsure).
dpdp_significant_fiduciary_subject(designation_unsure_specification_missing).
dpdp_significant_fiduciary_subject(section_10_missing).
dpdp_significant_fiduciary_subject(designation_missing).
dpdp_significant_fiduciary_subject(empty_profile).
dpdp_significant_fiduciary_subject(bad_types).
dpdp_significant_fiduciary_subject(duplicate_and_unknown).

dpdp_significant_fiduciary_profile_for(designated_after_rule_13, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true), attribute(reference_date, date(2027, 6, 1)), attribute(processes_specified_personal_data, true)]).
dpdp_significant_fiduciary_profile_for(designated_on_rule_13_first_day, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true), attribute(reference_date, date(2027, 5, 13)), attribute(processes_specified_personal_data, true)]).
dpdp_significant_fiduciary_profile_for(designated_day_before_rule_13, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true), attribute(reference_date, date(2027, 5, 12)), attribute(processes_specified_personal_data, true)]).
dpdp_significant_fiduciary_profile_for(no_specified_data, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true), attribute(reference_date, date(2027, 6, 1)), attribute(processes_specified_personal_data, false)]).
dpdp_significant_fiduciary_profile_for(not_designated, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, false), attribute(reference_date, date(2027, 6, 1))]).
dpdp_significant_fiduciary_profile_for(section_10_not_in_force, [attribute(section_10_in_force_on_reference_date, false), attribute(is_significant_data_fiduciary, true), attribute(reference_date, date(2027, 6, 1)), attribute(processes_specified_personal_data, true)]).
dpdp_significant_fiduciary_profile_for(designation_unsure, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, unsure), attribute(reference_date, date(2027, 6, 1)), attribute(processes_specified_personal_data, true)]).
dpdp_significant_fiduciary_profile_for(designation_unsure_specification_missing, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, unsure), attribute(reference_date, date(2027, 6, 1))]).
dpdp_significant_fiduciary_profile_for(section_10_missing, [attribute(is_significant_data_fiduciary, true), attribute(reference_date, date(2027, 6, 1)), attribute(processes_specified_personal_data, true)]).
dpdp_significant_fiduciary_profile_for(designation_missing, [attribute(section_10_in_force_on_reference_date, true), attribute(reference_date, date(2027, 6, 1)), attribute(processes_specified_personal_data, true)]).
dpdp_significant_fiduciary_profile_for(empty_profile, []).
dpdp_significant_fiduciary_profile_for(bad_types, [attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, maybe), attribute(reference_date, date(2027, 2, 30))]).
dpdp_significant_fiduciary_profile_for(duplicate_and_unknown, [attribute(section_10_in_force_on_reference_date, true), attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true), attribute(turnover_inr_paise, 5)]).

dpdp_significant_fiduciary_assess(Subject, Result) :-
    dpdp_significant_fiduciary_profile_for(Subject, Profile),
    decide_dpdp_significant_fiduciary(Profile, Result).
