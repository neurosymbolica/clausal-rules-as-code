% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification, [pdpl_breach_notifications_due/3, pdpl_breach_notice_content/3, decide_uae_pdpl_breach_notification/2, uae_pdpl_breach_notification_status/2, uae_pdpl_breach_notification_status_values/1]).
:- use_module(m__ae_uae_pdpl_breach_notification_fixtures, [uae_pdpl_breach_notification_subject/1, uae_pdpl_breach_notification_profile_for/2]).

notification_answers(Subject, Answers) :-
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, pdpl_breach_notifications_due(Profile, Result, Citations), Answers).

content_answers(Subject, Answers) :-
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, pdpl_breach_notice_content(Profile, Result, Citations), Answers).

test(both_notices_read_out) :-
    notification_answers(controller_both_notices, Answers),
    Answers == [notices_due([controller_notifies_bureau, controller_notifies_data_subject]) - [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2)]].
test(bureau_notice_read_out) :-
    notification_answers(controller_bureau_only, Answers),
    Answers == [notices_due([controller_notifies_bureau]) - [cite(uae_pdpl_art_9_1)]].
test(data_subject_notice_read_out) :-
    notification_answers(controller_data_subject_only, Answers),
    Answers == [notices_due([controller_notifies_data_subject]) - [cite(uae_pdpl_art_9_2)]].
test(no_prejudice_read_out) :-
    notification_answers(controller_no_prejudice, Answers),
    Answers == [none_required - [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)]].
test(unaware_read_out) :-
    notification_answers(actor_not_aware, Answers),
    Answers == [none_required - [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)]].
test(no_breach_read_out) :-
    notification_answers(no_breach, Answers),
    Answers == [none_required - [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)]].
test(processor_read_out) :-
    notification_answers(processor_breach, Answers),
    Answers == [notices_due([processor_notifies_controller]) - [cite(uae_pdpl_art_9_3)]].
test(missing_awareness_read_out) :-
    notification_answers(missing_awareness, Answers),
    Answers == [indeterminate([actor_aware_of_breach]) - []].
test(missing_role_read_out) :-
    notification_answers(missing_role, Answers),
    Answers == [indeterminate([actor_role]) - []].
test(missing_bureau_prejudice_read_out) :-
    notification_answers(controller_missing_bureau_prejudice, Answers),
    Answers == [indeterminate([breach_would_prejudice_privacy_confidentiality_and_security_of_data]) - []].
test(controller_breach_unsure_read_out) :-
    notification_answers(controller_breach_unsure, Answers),
    Answers == [needs_legal_review(open_textured(breach_or_violation_of_personal_data, cite(uae_pdpl_art_1_data_breach)), [inputs_relied_on([actor_aware_of_breach - true, breach_or_violation_of_personal_data - unsure, actor_role - controller, breach_would_prejudice_privacy_confidentiality_and_security_of_data - true, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data - false])]) - []].
test(bureau_prejudice_unsure_read_out) :-
    notification_answers(controller_bureau_prejudice_unsure, Answers),
    Answers == [needs_legal_review(open_textured(breach_would_prejudice_privacy_confidentiality_and_security_of_data, cite(uae_pdpl_art_9_1)), [inputs_relied_on([actor_aware_of_breach - true, breach_or_violation_of_personal_data - true, actor_role - controller, breach_would_prejudice_privacy_confidentiality_and_security_of_data - unsure, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data - true])]) - []].
test(data_subject_prejudice_unsure_read_out) :-
    notification_answers(controller_data_subject_prejudice_unsure, Answers),
    Answers == [needs_legal_review(open_textured(breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, cite(uae_pdpl_art_9_2)), [inputs_relied_on([actor_aware_of_breach - true, breach_or_violation_of_personal_data - true, actor_role - controller, breach_would_prejudice_privacy_confidentiality_and_security_of_data - true, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data - unsure])]) - []].
test(processor_referral_lists_the_given_prejudice_keys) :-
    notification_answers(processor_unsure_breach_with_prejudice_keys, Answers),
    Answers == [needs_legal_review(open_textured(breach_or_violation_of_personal_data, cite(uae_pdpl_art_1_data_breach)), [inputs_relied_on([actor_aware_of_breach - true, breach_or_violation_of_personal_data - unsure, actor_role - processor, breach_would_prejudice_privacy_confidentiality_and_security_of_data - true, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data - false])]) - []].
test(wrong_type_role_read_out) :-
    notification_answers(wrong_type_role, Answers),
    Answers == [input_problems([wrong_type(actor_role)]) - []].
test(complete_read_out) :-
    content_answers(notice_complete, Answers),
    Answers == [complete - [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_a), cite(uae_pdpl_art_9_1_b), cite(uae_pdpl_art_9_1_c), cite(uae_pdpl_art_9_1_d), cite(uae_pdpl_art_9_1_e), cite(uae_pdpl_art_9_1_f)]].
test(complete_without_officer_read_out) :-
    content_answers(notice_complete_without_officer, Answers),
    Answers == [complete - [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_a), cite(uae_pdpl_art_9_1_b), cite(uae_pdpl_art_9_1_c), cite(uae_pdpl_art_9_1_d), cite(uae_pdpl_art_9_1_e), cite(uae_pdpl_art_9_1_f)]].
test(missing_officer_details_read_out) :-
    content_answers(notice_missing_officer_details, Answers),
    Answers == [missing_item(item_b_data_protection_officer_details) - [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_b)]].
test(missing_item_f_read_out) :-
    content_answers(notice_missing_item_f, Answers),
    Answers == [missing_item(item_f_other_bureau_requirements) - [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_f)]].
test(open_earlier_item_read_out) :-
    content_answers(notice_item_c_open_item_e_failing, Answers),
    Answers == [indeterminate([notice_gives_potential_and_expected_effects]) - []].
test(officer_appointment_open_read_out) :-
    content_answers(notice_officer_appointment_open, Answers),
    Answers == [indeterminate([data_protection_officer_appointed]) - []].
test(officer_details_open_read_out) :-
    content_answers(notice_officer_details_open, Answers),
    Answers == [indeterminate([notice_gives_data_protection_officer_details]) - []].
test(the_verdict_carries_its_citations) :-
    uae_pdpl_breach_notification_profile_for(controller_both_notices, Profile),
    findall(Verdict, decide_uae_pdpl_breach_notification(Profile, Verdict), Verdicts),
    Verdicts == [uae_pdpl_breach_notification_verdict(notification_required, [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2)])].
test(the_fixtures_reach_every_status_value) :-
    findall(Status, (uae_pdpl_breach_notification_subject(Subject), uae_pdpl_breach_notification_profile_for(Subject, Profile), uae_pdpl_breach_notification_status(Profile, Status)), Statuses),
    sort(Statuses, StatusSet),
    uae_pdpl_breach_notification_status_values(StatusValues),
    sort(StatusValues, StatusSet).

cp_test_names([both_notices_read_out, bureau_notice_read_out, data_subject_notice_read_out, no_prejudice_read_out, unaware_read_out, no_breach_read_out, processor_read_out, missing_awareness_read_out, missing_role_read_out, missing_bureau_prejudice_read_out, controller_breach_unsure_read_out, bureau_prejudice_unsure_read_out, data_subject_prejudice_unsure_read_out, processor_referral_lists_the_given_prejudice_keys, wrong_type_role_read_out, complete_read_out, complete_without_officer_read_out, missing_officer_details_read_out, missing_item_f_read_out, open_earlier_item_read_out, officer_appointment_open_read_out, officer_details_open_read_out, the_verdict_carries_its_citations, the_fixtures_reach_every_status_value]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
