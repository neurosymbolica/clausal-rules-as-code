% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification, [pdpl_breach_notifications_due/3, pdpl_breach_notice_content/3, uae_pdpl_breach_notification_status/2, uae_pdpl_breach_notification_status_values/1]).
:- use_module(m__ae_uae_pdpl_breach_notification_fixtures, [uae_pdpl_breach_notification_profile_for/2]).

notifications_result(Subject, Result) :-
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    pdpl_breach_notifications_due(Profile, Result, _Citations).

content_result(Subject, Result) :-
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    pdpl_breach_notice_content(Profile, Result, _Citations).

test(the_status_table_has_a_near_miss_atom) :-
    uae_pdpl_breach_notification_status_values(StatusValues),
    member(notification_required, StatusValues),
    member(no_notification_required, StatusValues).
test(unaware_actor_needs_no_notice) :-
    notifications_result(actor_not_aware, none_required).
test(aware_actor_gets_both_notices) :-
    notifications_result(controller_both_notices, notices_due([controller_notifies_bureau, controller_notifies_data_subject])).
test(no_breach_needs_no_notice) :-
    notifications_result(no_breach, none_required).
test(controller_without_prejudice_needs_no_notice) :-
    notifications_result(controller_no_prejudice, none_required).
test(controller_with_bureau_prejudice_notifies_the_bureau) :-
    notifications_result(controller_bureau_only, notices_due([controller_notifies_bureau])).
test(aware_processor_notifies_the_controller) :-
    notifications_result(processor_breach, notices_due([processor_notifies_controller])).
test(unaware_processor_needs_no_notice) :-
    notifications_result(processor_not_aware, none_required).
test(missing_awareness_is_asked_for) :-
    notifications_result(missing_awareness, indeterminate([actor_aware_of_breach])).
test(missing_role_is_asked_for) :-
    notifications_result(missing_role, indeterminate([actor_role])).
test(unsure_breach_is_referred) :-
    notifications_result(controller_breach_unsure, needs_legal_review(open_textured(breach_or_violation_of_personal_data, cite(uae_pdpl_art_1_data_breach)), _)).
test(unsure_bureau_prejudice_is_referred) :-
    notifications_result(controller_bureau_prejudice_unsure, needs_legal_review(open_textured(breach_would_prejudice_privacy_confidentiality_and_security_of_data, cite(uae_pdpl_art_9_1)), _)).
test(unsure_data_subject_prejudice_is_referred) :-
    notifications_result(controller_data_subject_prejudice_unsure, needs_legal_review(open_textured(breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, cite(uae_pdpl_art_9_2)), _)).
test(full_notice_is_complete) :-
    content_result(notice_complete, complete).
test(notice_without_officer_details_lacks_item_b) :-
    content_result(notice_missing_officer_details, missing_item(item_b_data_protection_officer_details)).
test(no_officer_passes_item_b) :-
    content_result(notice_complete_without_officer, complete).
test(notice_failing_item_f_lacks_item_f) :-
    content_result(notice_missing_item_f, missing_item(item_f_other_bureau_requirements)).
test(notice_failing_item_a_lacks_item_a) :-
    content_result(notice_missing_item_a, missing_item(item_a_nature_of_breach)).
test(open_earlier_item_is_named_first) :-
    content_result(notice_item_c_open_item_e_failing, indeterminate([notice_gives_potential_and_expected_effects])).
test(unsure_role_is_an_input_problem) :-
    notifications_result(wrong_type_role, input_problems([wrong_type(actor_role)])).
test(input_problem_status_projects) :-
    uae_pdpl_breach_notification_profile_for(wrong_type_role, Profile),
    uae_pdpl_breach_notification_status(Profile, input_problems).

test(aware_actor_is_not_none_required, fail) :-
    notifications_result(controller_both_notices, none_required).
test(no_breach_is_not_owed_a_notice, fail) :-
    notifications_result(no_breach, notices_due(_)).
test(controller_with_bureau_prejudice_is_not_none_required, fail) :-
    notifications_result(controller_bureau_only, none_required).
test(controller_with_bureau_prejudice_does_not_notify_the_data_subject, fail) :-
    notifications_result(controller_bureau_only, notices_due([controller_notifies_bureau, controller_notifies_data_subject])).
test(unaware_processor_does_not_notify, fail) :-
    notifications_result(processor_not_aware, notices_due(_)).
test(processor_never_notifies_the_bureau, fail) :-
    notifications_result(processor_breach, notices_due([controller_notifies_bureau])).
test(given_awareness_is_not_asked_for, fail) :-
    notifications_result(controller_both_notices, indeterminate(_)).
test(given_role_is_not_asked_for, fail) :-
    notifications_result(processor_breach, indeterminate([actor_role])).
test(sure_breach_is_not_referred, fail) :-
    notifications_result(controller_bureau_only, needs_legal_review(_, _)).
test(sure_bureau_prejudice_is_not_referred, fail) :-
    notifications_result(controller_both_notices, needs_legal_review(_, _)).
test(unsure_data_subject_prejudice_is_not_a_bureau_notice, fail) :-
    notifications_result(controller_data_subject_prejudice_unsure, notices_due(_)).
test(notice_without_officer_details_is_not_complete, fail) :-
    content_result(notice_missing_officer_details, complete).
test(notice_failing_item_f_is_not_complete, fail) :-
    content_result(notice_missing_item_f, complete).
test(later_failing_item_does_not_settle_while_an_earlier_one_is_open, fail) :-
    content_result(notice_item_c_open_item_e_failing, missing_item(_)).
test(processor_role_is_not_an_input_problem, fail) :-
    notifications_result(processor_breach, input_problems(_)).

cp_test_names([the_status_table_has_a_near_miss_atom, unaware_actor_needs_no_notice, aware_actor_gets_both_notices, no_breach_needs_no_notice, controller_without_prejudice_needs_no_notice, controller_with_bureau_prejudice_notifies_the_bureau, aware_processor_notifies_the_controller, unaware_processor_needs_no_notice, missing_awareness_is_asked_for, missing_role_is_asked_for, unsure_breach_is_referred, unsure_bureau_prejudice_is_referred, unsure_data_subject_prejudice_is_referred, full_notice_is_complete, notice_without_officer_details_lacks_item_b, no_officer_passes_item_b, notice_failing_item_f_lacks_item_f, notice_failing_item_a_lacks_item_a, open_earlier_item_is_named_first, unsure_role_is_an_input_problem, input_problem_status_projects]).
cp_test_fail_names([aware_actor_is_not_none_required, no_breach_is_not_owed_a_notice, controller_with_bureau_prejudice_is_not_none_required, controller_with_bureau_prejudice_does_not_notify_the_data_subject, unaware_processor_does_not_notify, processor_never_notifies_the_bureau, given_awareness_is_not_asked_for, given_role_is_not_asked_for, sure_breach_is_not_referred, sure_bureau_prejudice_is_not_referred, unsure_data_subject_prejudice_is_not_a_bureau_notice, notice_without_officer_details_is_not_complete, notice_failing_item_f_is_not_complete, later_failing_item_does_not_settle_while_an_earlier_one_is_open, processor_role_is_not_an_input_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
