% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_significant_fiduciary_queries, [dpdp_significant_fiduciary_profile_keys/1, dpdp_significant_fiduciary_what_if/4, section_10_in_force_on_reference_date/0, is_significant_data_fiduciary/0, reference_date/0, processes_specified_personal_data/0, data_protection_officer/0, independent_data_auditor/0, periodic_impact_assessment/0, periodic_audit/0, report_to_board/0, algorithmic_due_diligence/0, specified_data_kept_in_india/0, represents_significant_data_fiduciary/0, based_in_india/0, individual_responsible_to_governing_body/0, grievance_redressal_point_of_contact/0, description_of_rights_and_purposes_of_processing/0, assessment_and_management_of_risk_to_rights/0, significant_observations_of_assessment_and_audit/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ind_dpdp_significant_fiduciary_kernel, [dpdp_significant_fiduciary_input_problems/2]).
:- use_module(m__ind_dpdp_significant_fiduciary_dpdp_significant_fiduciary, [dpdp_significant_fiduciary_status/2]).

section_10_in_force_on_reference_date.

is_significant_data_fiduciary.

reference_date.

processes_specified_personal_data.

data_protection_officer.

independent_data_auditor.

periodic_impact_assessment.

periodic_audit.

report_to_board.

algorithmic_due_diligence.

specified_data_kept_in_india.

represents_significant_data_fiduciary.

based_in_india.

individual_responsible_to_governing_body.

grievance_redressal_point_of_contact.

description_of_rights_and_purposes_of_processing.

assessment_and_management_of_risk_to_rights.

significant_observations_of_assessment_and_audit.

unsure.

dpdp_significant_fiduciary_profile_keys([section_10_in_force_on_reference_date, is_significant_data_fiduciary, reference_date, processes_specified_personal_data]).

dpdp_significant_fiduciary_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    dpdp_significant_fiduciary_input_problems(Profile, Problems),
    hypothesis(Problems, Profile, OverriddenKey, NewValue, Hypothesis),
    dpdp_significant_fiduciary_status(Hypothesis, NewStatus).

hypothesis([wrong_type(profile)], Profile, _, _, Profile).
hypothesis(Problems, Profile, OverriddenKey, NewValue, Hypothesis) :-
    dif(Problems, [wrong_type(profile)]),
    without_key(Profile, OverriddenKey, KeptAttributes),
    append(KeptAttributes, [attribute(OverriddenKey, NewValue)], Hypothesis).

without_key([], _, []).
without_key([attribute(ElementKey, _)|Elements], OverriddenKey, KeptAttributes) :-
    ElementKey == OverriddenKey,
    without_key(Elements, OverriddenKey, KeptAttributes).
without_key([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, [attribute(ElementKey, ElementValue)|KeptAttributes]) :-
    ElementKey \== OverriddenKey,
    without_key(Elements, OverriddenKey, KeptAttributes).

test(what_if_settles_an_unsure_designation) :-
    findall(Status, dpdp_significant_fiduciary_what_if([attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, unsure)], is_significant_data_fiduciary, true, Status), Answers),
    Answers == [subject_to_additional_obligations].
test(what_if_denies_the_designation) :-
    dpdp_significant_fiduciary_what_if([attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true)], is_significant_data_fiduciary, false, not_subject_to_additional_obligations).
test(what_if_on_a_non_profile_reports_the_problem) :-
    findall(Status, dpdp_significant_fiduciary_what_if(not_a_profile, reference_date, date(2027, 6, 1), Status), Answers),
    Answers == [input_problems([wrong_type(profile)])].
test(what_if_replaces_a_duplicated_key) :-
    dpdp_significant_fiduciary_what_if([attribute(section_10_in_force_on_reference_date, false), attribute(section_10_in_force_on_reference_date, false), attribute(is_significant_data_fiduciary, true)], section_10_in_force_on_reference_date, true, subject_to_additional_obligations).
test(root_atoms_are_served) :-
    unsure,
    reference_date,
    specified_data_kept_in_india,
    significant_observations_of_assessment_and_audit.

test(what_if_denied_designation_is_not_subject, fail) :-
    dpdp_significant_fiduciary_what_if([attribute(section_10_in_force_on_reference_date, true), attribute(is_significant_data_fiduciary, true)], is_significant_data_fiduciary, false, subject_to_additional_obligations).
