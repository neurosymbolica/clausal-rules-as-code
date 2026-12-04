% SPDX-License-Identifier: EUPL-1.2
:- module(m__ch_swiss_fadp_art24_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_swiss_fadp_art24_breach_notification, [swiss_fadp_art24_breach_notification_status/2, swiss_fadp_art24_breach_notification_status_values/1, swiss_controller_report_to_commissioner/3, swiss_processor_report_to_controller/3, swiss_information_of_data_subject/3, eu_controller_notification_to_supervisory_authority/3, compare_swiss_eu_authority_notification/5, breach_report_content_check/3, data_subject_information_content_check/3]).
:- use_module(m__ch_swiss_fadp_art24_breach_notification_fixtures, [swiss_fadp_art24_breach_notification_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    swiss_fadp_art24_breach_notification_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_baseline_profile_yields_exactly_one_status) :-
    swiss_fadp_art24_breach_notification_profile_for(todo_baseline_subject, Profile),
    findall(Status, swiss_fadp_art24_breach_notification_status(Profile, Status), [_]).
test(controller_high_risk_breach_must_report) :-
    swiss_fadp_art24_breach_notification_profile_for(high_risk_breach, Profile),
    swiss_controller_report_to_commissioner(Profile, authority_notification_required, _).
test(controller_low_risk_breach_need_not_report) :-
    swiss_fadp_art24_breach_notification_profile_for(low_risk_breach, Profile),
    swiss_controller_report_to_commissioner(Profile, authority_notification_not_required, _).
test(controller_unsure_risk_is_referred) :-
    swiss_fadp_art24_breach_notification_profile_for(breach_risk_unsure, Profile),
    swiss_controller_report_to_commissioner(Profile, needs_legal_review(open_textured(breach_likely_to_lead_to_high_risk_to_personality_or_fundamental_rights, cite(ch_fadp_art_24_1)), _), []).
test(processor_reports_a_low_risk_breach) :-
    swiss_fadp_art24_breach_notification_profile_for(low_risk_breach, Profile),
    swiss_processor_report_to_controller(Profile, report_to_controller_required, _).
test(processor_no_breach_needs_no_report) :-
    swiss_fadp_art24_breach_notification_profile_for(no_breach, Profile),
    swiss_processor_report_to_controller(Profile, report_to_controller_not_required, _).
test(information_owed_without_exception_is_required) :-
    swiss_fadp_art24_breach_notification_profile_for(information_owed_without_exception, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_required, _).
test(information_with_announcement_may_be_restricted) :-
    swiss_fadp_art24_breach_notification_profile_for(information_owed_with_announcement, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_may_be_restricted_deferred_or_omitted, _).
test(information_neither_ground_is_not_required) :-
    swiss_fadp_art24_breach_notification_profile_for(information_neither_necessary_nor_requested, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_not_required, _).
test(information_commissioner_request_may_be_restricted) :-
    swiss_fadp_art24_breach_notification_profile_for(commissioner_request_with_announcement, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_may_be_restricted_deferred_or_omitted, _).
test(information_missing_request_is_named) :-
    swiss_fadp_art24_breach_notification_profile_for(information_request_missing, Profile),
    swiss_information_of_data_subject(Profile, indeterminate([commissioner_requested_information_of_data_subject]), []).
test(union_breach_not_unlikely_must_notify) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_and_eu_both_required, Profile),
    eu_controller_notification_to_supervisory_authority(Profile, authority_notification_required, _).
test(union_no_personal_data_breach_need_not_notify) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_open_eu_not_required, Profile),
    eu_controller_notification_to_supervisory_authority(Profile, authority_notification_not_required, _).
test(comparison_same_when_both_required) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_and_eu_both_required, Profile),
    compare_swiss_eu_authority_notification(Profile, _, _, same, []).
test(comparison_differs_on_the_thresholds) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_not_required_eu_required, Profile),
    compare_swiss_eu_authority_notification(Profile, _, _, differs, [cite(ch_fadp_art_24_1), cite(eu_reg_2016_679_art_33_1)]).
test(comparison_open_side_is_not_comparable) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_open_eu_not_required, Profile),
    compare_swiss_eu_authority_notification(Profile, _, _, not_comparable, []).
test(report_complete_meets_the_requirements) :-
    swiss_fadp_art24_breach_notification_profile_for(report_complete, Profile),
    breach_report_content_check(Profile, all_requirements_met, _).
test(report_missing_contact_lists_it) :-
    swiss_fadp_art24_breach_notification_profile_for(report_missing_contact, Profile),
    breach_report_content_check(Profile, requirements_not_met([contact_person]), _).
test(report_items_in_letter_order) :-
    swiss_fadp_art24_breach_notification_profile_for(report_missing_nature_and_contact, Profile),
    breach_report_content_check(Profile, requirements_not_met([nature_of_breach, contact_person]), _).
test(report_absent_key_named_first) :-
    swiss_fadp_art24_breach_notification_profile_for(report_absent_beats_unsure, Profile),
    breach_report_content_check(Profile, indeterminate([report_states_nature_of_breach]), []).
test(information_content_complete_meets_the_requirements) :-
    swiss_fadp_art24_breach_notification_profile_for(information_content_complete, Profile),
    data_subject_information_content_check(Profile, all_requirements_met, _).
test(information_content_language_missing_lists_it) :-
    swiss_fadp_art24_breach_notification_profile_for(information_content_language_missing, Profile),
    data_subject_information_content_check(Profile, requirements_not_met([simple_and_understandable_language]), _).
test(information_content_unsure_language_is_referred) :-
    swiss_fadp_art24_breach_notification_profile_for(information_content_language_unsure, Profile),
    data_subject_information_content_check(Profile, needs_legal_review(open_textured(data_subject_information_in_simple_and_understandable_language, cite(ch_fadp_ord_art_15_3)), _), []).
test(crisp_key_unsure_is_an_input_problem) :-
    swiss_fadp_art24_breach_notification_profile_for(crisp_key_given_unsure, Profile),
    swiss_information_of_data_subject(Profile, input_problems([wrong_type(commissioner_requested_information_of_data_subject)]), []).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(todo_baseline_subject, Profile),
    findall(Status, swiss_fadp_art24_breach_notification_status(Profile, Status), [BaselineStatus]),
    swiss_fadp_art24_breach_notification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    swiss_fadp_art24_breach_notification_status(Profile, Other).
test(controller_low_risk_breach_is_not_required, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(low_risk_breach, Profile),
    swiss_controller_report_to_commissioner(Profile, authority_notification_required, _).
test(controller_unsure_risk_is_not_settled_as_required, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(breach_risk_unsure, Profile),
    swiss_controller_report_to_commissioner(Profile, authority_notification_required, _).
test(processor_no_breach_is_not_required, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(no_breach, Profile),
    swiss_processor_report_to_controller(Profile, report_to_controller_required, _).
test(information_with_announcement_is_not_required_outright, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(information_owed_with_announcement, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_required, _).
test(information_neither_ground_is_not_owed, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(information_neither_necessary_nor_requested, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_required, _).
test(information_commissioner_request_is_not_required_outright, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(commissioner_request_with_announcement, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_required, _).
test(information_missing_request_is_not_referred, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(information_request_missing, Profile),
    swiss_information_of_data_subject(Profile, needs_legal_review(_, _), _).
test(union_no_personal_data_breach_is_not_required, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_open_eu_not_required, Profile),
    eu_controller_notification_to_supervisory_authority(Profile, authority_notification_required, _).
test(comparison_differing_thresholds_are_not_same, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_not_required_eu_required, Profile),
    compare_swiss_eu_authority_notification(Profile, _, _, same, _).
test(comparison_open_side_is_not_differs, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(swiss_open_eu_not_required, Profile),
    compare_swiss_eu_authority_notification(Profile, _, _, differs, _).
test(report_missing_contact_is_not_met, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(report_missing_contact, Profile),
    breach_report_content_check(Profile, all_requirements_met, _).
test(report_items_out_of_letter_order_are_wrong, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(report_missing_nature_and_contact, Profile),
    breach_report_content_check(Profile, requirements_not_met([contact_person, nature_of_breach]), _).
test(report_absent_key_is_not_referred, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(report_absent_beats_unsure, Profile),
    breach_report_content_check(Profile, needs_legal_review(_, _), _).
test(information_content_language_missing_is_not_met, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(information_content_language_missing, Profile),
    data_subject_information_content_check(Profile, all_requirements_met, _).
test(information_content_unsure_language_is_not_met, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(information_content_language_unsure, Profile),
    data_subject_information_content_check(Profile, all_requirements_met, _).
test(crisp_key_unsure_gets_no_final_answer, fail) :-
    swiss_fadp_art24_breach_notification_profile_for(crisp_key_given_unsure, Profile),
    swiss_information_of_data_subject(Profile, information_of_data_subject_not_required, _).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, controller_high_risk_breach_must_report, controller_low_risk_breach_need_not_report, controller_unsure_risk_is_referred, processor_reports_a_low_risk_breach, processor_no_breach_needs_no_report, information_owed_without_exception_is_required, information_with_announcement_may_be_restricted, information_neither_ground_is_not_required, information_commissioner_request_may_be_restricted, information_missing_request_is_named, union_breach_not_unlikely_must_notify, union_no_personal_data_breach_need_not_notify, comparison_same_when_both_required, comparison_differs_on_the_thresholds, comparison_open_side_is_not_comparable, report_complete_meets_the_requirements, report_missing_contact_lists_it, report_items_in_letter_order, report_absent_key_named_first, information_content_complete_meets_the_requirements, information_content_language_missing_lists_it, information_content_unsure_language_is_referred, crisp_key_unsure_is_an_input_problem]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, controller_low_risk_breach_is_not_required, controller_unsure_risk_is_not_settled_as_required, processor_no_breach_is_not_required, information_with_announcement_is_not_required_outright, information_neither_ground_is_not_owed, information_commissioner_request_is_not_required_outright, information_missing_request_is_not_referred, union_no_personal_data_breach_is_not_required, comparison_differing_thresholds_are_not_same, comparison_open_side_is_not_differs, report_missing_contact_is_not_met, report_items_out_of_letter_order_are_wrong, report_absent_key_is_not_referred, information_content_language_missing_is_not_met, information_content_unsure_language_is_not_met, crisp_key_unsure_gets_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
