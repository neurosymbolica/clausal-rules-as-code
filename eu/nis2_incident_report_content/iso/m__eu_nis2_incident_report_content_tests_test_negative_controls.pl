% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_content_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_content_nis2_incident_report_content, [report_content_requirement/4, report_content_items/3, report_recipient/3, onward_transmission_duties/3, nis2_incident_report_content_status/2, nis2_incident_report_content_status_values/1]).
:- use_module(m__eu_nis2_incident_report_content_fixtures, [nis2_incident_report_content_profile_for/2]).

subject_status(Subject, Status) :-
    nis2_incident_report_content_profile_for(Subject, Profile),
    nis2_incident_report_content_status(Profile, Status).

test(the_status_table_holds_the_near_miss_atoms) :-
    nis2_incident_report_content_status_values(StatusValues),
    member(duties, StatusValues),
    member(no_onward_transmission_duty, StatusValues),
    member(indeterminate, StatusValues),
    member(needs_legal_review, StatusValues),
    member(input_problems, StatusValues).
test(both_duties_positive) :-
    subject_status(both_duties, duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information])).
test(forwarding_positive) :-
    subject_status(competent_authority_domestic, duties([competent_authority_forwards_notification_to_csirt])).
test(single_point_of_contact_positive) :-
    subject_status(csirt_cross_border, duties([single_point_of_contact_provided_with_relevant_information])).
test(no_duty_positive) :-
    subject_status(no_duty, no_onward_transmission_duty).
test(referral_positive) :-
    subject_status(unsure_judgement, needs_legal_review(open_textured(significant_incident_cross_border_or_cross_sectoral, cite(eu_dir_2022_2555_art_23_1)), _)).
test(missing_judgement_positive) :-
    subject_status(missing_judgement, indeterminate([significant_incident_cross_border_or_cross_sectoral])).
test(missing_member_state_choice_positive) :-
    subject_status(missing_member_state_choice, indeterminate([member_state_provides_notification_to_competent_authority])).
test(input_problems_positive) :-
    subject_status(fact_key_unsure, input_problems([wrong_type(member_state_provides_notification_to_competent_authority)])).
test(unknown_key_positive) :-
    subject_status(unknown_key_present, input_problems([unknown_key(reporting_member_state)])).
test(recipient_competent_authority_positive) :-
    report_recipient([attribute(member_state_provides_notification_to_competent_authority, true)], competent_authority, _).
test(recipient_csirt_positive) :-
    report_recipient([attribute(member_state_provides_notification_to_competent_authority, false)], csirt, _).
test(recipient_indeterminate_positive) :-
    report_recipient([], indeterminate([member_state_provides_notification_to_competent_authority]), []).
test(initial_assessment_where_applicable_positive) :-
    report_content_requirement(incident_notification, initial_assessment_including_severity_and_impact, required_where_applicable, _).
test(indicators_where_available_positive) :-
    report_content_requirement(incident_notification, indicators_of_compromise, required_where_available, _).
test(cross_border_information_required_positive) :-
    report_content_requirement(intermediate_report, information_enabling_determination_of_cross_border_impact, required, _).
test(contact_person_not_named_positive) :-
    report_content_requirement(early_warning, contact_person, not_named_for_this_step, _).
test(argument_at_fault_positive) :-
    report_content_requirement(trust_notification, contact_person, input_problems([wrong_type(step)]), []).
test(progress_report_items_empty_positive) :-
    report_content_items(progress_report, items([]), _).
test(items_step_at_fault_positive) :-
    report_content_items(trust_notification, input_problems([wrong_type(step)]), []).

test(both_duties_near_miss_domestic, fail) :-
    subject_status(competent_authority_domestic, duties([competent_authority_forwards_notification_to_csirt, single_point_of_contact_provided_with_relevant_information])).
test(forwarding_near_miss_csirt_recipient, fail) :-
    subject_status(no_duty, duties([competent_authority_forwards_notification_to_csirt])).
test(single_point_of_contact_near_miss_domestic, fail) :-
    subject_status(no_duty, duties([single_point_of_contact_provided_with_relevant_information])).
test(no_duty_near_miss_cross_border, fail) :-
    subject_status(csirt_cross_border, no_onward_transmission_duty).
test(referral_near_miss_judgement_given, fail) :-
    subject_status(both_duties, needs_legal_review(_, _)).
test(missing_judgement_near_miss_judgement_given, fail) :-
    subject_status(competent_authority_domestic, indeterminate(_)).
test(missing_member_state_choice_is_named_before_referral, fail) :-
    subject_status(missing_member_state_choice, needs_legal_review(_, _)).
test(missing_member_state_choice_near_miss_choice_given, fail) :-
    subject_status(unsure_judgement, indeterminate(_)).
test(input_problems_near_miss_well_formed, fail) :-
    subject_status(both_duties, input_problems(_)).
test(unknown_key_near_miss_without_the_key, fail) :-
    subject_status(no_duty, input_problems(_)).
test(recipient_competent_authority_near_miss, fail) :-
    report_recipient([attribute(member_state_provides_notification_to_competent_authority, false)], competent_authority, _).
test(recipient_csirt_near_miss, fail) :-
    report_recipient([attribute(member_state_provides_notification_to_competent_authority, true)], csirt, _).
test(recipient_indeterminate_near_miss, fail) :-
    report_recipient([attribute(member_state_provides_notification_to_competent_authority, false)], indeterminate(_), _).
test(initial_assessment_is_not_plainly_required, fail) :-
    report_content_requirement(incident_notification, initial_assessment_including_severity_and_impact, required, _).
test(indicators_near_miss_early_warning, fail) :-
    report_content_requirement(early_warning, indicators_of_compromise, required_where_available, _).
test(cross_border_information_near_miss_progress_report, fail) :-
    report_content_requirement(progress_report, information_enabling_determination_of_cross_border_impact, required, _).
test(contact_person_is_named_for_no_step, fail) :-
    member(ReportStep, [early_warning, incident_notification, intermediate_report, final_report, progress_report, final_report_after_handling]),
    report_content_requirement(ReportStep, contact_person, Result, _),
    dif(Result, not_named_for_this_step).
test(argument_at_fault_near_miss_valid_step, fail) :-
    report_content_requirement(incident_notification, contact_person, input_problems(_), _).
test(progress_report_items_near_miss_final_report, fail) :-
    report_content_items(final_report, items([]), _).
test(items_step_at_fault_near_miss_valid_step, fail) :-
    report_content_items(early_warning, input_problems(_), _).

cp_test_names([the_status_table_holds_the_near_miss_atoms, both_duties_positive, forwarding_positive, single_point_of_contact_positive, no_duty_positive, referral_positive, missing_judgement_positive, missing_member_state_choice_positive, input_problems_positive, unknown_key_positive, recipient_competent_authority_positive, recipient_csirt_positive, recipient_indeterminate_positive, initial_assessment_where_applicable_positive, indicators_where_available_positive, cross_border_information_required_positive, contact_person_not_named_positive, argument_at_fault_positive, progress_report_items_empty_positive, items_step_at_fault_positive]).
cp_test_fail_names([both_duties_near_miss_domestic, forwarding_near_miss_csirt_recipient, single_point_of_contact_near_miss_domestic, no_duty_near_miss_cross_border, referral_near_miss_judgement_given, missing_judgement_near_miss_judgement_given, missing_member_state_choice_is_named_before_referral, missing_member_state_choice_near_miss_choice_given, input_problems_near_miss_well_formed, unknown_key_near_miss_without_the_key, recipient_competent_authority_near_miss, recipient_csirt_near_miss, recipient_indeterminate_near_miss, initial_assessment_is_not_plainly_required, indicators_near_miss_early_warning, cross_border_information_near_miss_progress_report, contact_person_is_named_for_no_step, argument_at_fault_near_miss_valid_step, progress_report_items_near_miss_final_report, items_step_at_fault_near_miss_valid_step]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
