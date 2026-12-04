% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_breach_notification_answer_shape, [pdpl_breach_notifications_due/3, pdpl_breach_notice_content/3]).
:- use_module(m__ae_uae_pdpl_breach_notification_kernel, [uae_pdpl_breach_notification_input_problems/2]).
:- use_module(m__ae_uae_pdpl_breach_notification_queries, [uae_pdpl_breach_notification_what_if/4]).
:- use_module(m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification, [decide_uae_pdpl_breach_notification/2, uae_pdpl_breach_notification_status/2, uae_pdpl_breach_notification_checklist/2, uae_pdpl_breach_notification_decision_resolvable/1, uae_pdpl_breach_notification_status_values/1]).
:- use_module(m__ae_uae_pdpl_breach_notification_fixtures, [uae_pdpl_breach_notification_subject/1, uae_pdpl_breach_notification_profile_for/2, uae_pdpl_breach_notification_assess/2]).

expected_status(controller_both_notices, notification_required).
expected_status(controller_bureau_only, notification_required).
expected_status(controller_data_subject_only, notification_required).
expected_status(controller_no_prejudice, no_notification_required).
expected_status(processor_breach, notification_required).
expected_status(processor_not_aware, no_notification_required).
expected_status(actor_not_aware, no_notification_required).
expected_status(no_breach, no_notification_required).
expected_status(missing_awareness, indeterminate).
expected_status(missing_role, indeterminate).
expected_status(controller_missing_bureau_prejudice, indeterminate).
expected_status(controller_breach_unsure, needs_legal_review).
expected_status(controller_bureau_prejudice_unsure, needs_legal_review).
expected_status(controller_data_subject_prejudice_unsure, needs_legal_review).
expected_status(processor_unsure_breach_with_prejudice_keys, needs_legal_review).
expected_status(notice_complete, notification_required).
expected_status(notice_complete_without_officer, indeterminate).
expected_status(notice_missing_officer_details, indeterminate).
expected_status(notice_missing_item_a, indeterminate).
expected_status(notice_missing_item_f, indeterminate).
expected_status(notice_item_c_open_item_e_failing, indeterminate).
expected_status(notice_officer_appointment_open, indeterminate).
expected_status(notice_officer_details_open, indeterminate).
expected_status(duplicate_and_unknown_keys, input_problems).
expected_status(wrong_type_role, input_problems).

notifications_of(Subject, Answers) :-
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, pdpl_breach_notifications_due(Profile, Result, Citations), Answers).

content_of(Subject, Answers) :-
    uae_pdpl_breach_notification_profile_for(Subject, Profile),
    findall(Result - Citations, pdpl_breach_notice_content(Profile, Result, Citations), Answers).

test(every_subject_resolves_once_to_its_expected_status) :-
    findall(Subject - Status, (uae_pdpl_breach_notification_subject(Subject), uae_pdpl_breach_notification_assess(Subject, uae_pdpl_breach_notification_verdict(Status, _))), Answers),
    findall(Subject - Status, expected_status(Subject, Status), Expected),
    Answers == Expected.
test(every_status_is_in_the_vocabulary) :-
    uae_pdpl_breach_notification_status_values(StatusValues),
    findall(Status, (expected_status(_, Status), member(Status, StatusValues)), Known),
    findall(Status, expected_status(_, Status), Every),
    Known == Every.
test(every_subject_has_a_non_empty_cited_checklist) :-
    findall(Subject, (uae_pdpl_breach_notification_subject(Subject), uae_pdpl_breach_notification_profile_for(Subject, Profile), uae_pdpl_breach_notification_decision_resolvable(Profile), uae_pdpl_breach_notification_checklist(Profile, [item(_, _, cite(_)), item(_, _, cite(_)), item(_, _, cite(_))])), Checked),
    findall(Subject, uae_pdpl_breach_notification_subject(Subject), Subjects),
    Checked == Subjects.
test(controller_both_notices_owes_both) :-
    notifications_of(controller_both_notices, Answers),
    Answers == [duty(notices_due([controller_notifies_bureau, controller_notifies_data_subject])) - because(duty(notices_due([controller_notifies_bureau, controller_notifies_data_subject])), [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2)], [])].
test(controller_bureau_only_owes_the_bureau) :-
    notifications_of(controller_bureau_only, Answers),
    Answers == [duty(notices_due([controller_notifies_bureau])) - because(duty(notices_due([controller_notifies_bureau])), [cite(uae_pdpl_art_9_1)], [])].
test(controller_data_subject_only_owes_the_data_subject) :-
    notifications_of(controller_data_subject_only, Answers),
    Answers == [duty(notices_due([controller_notifies_data_subject])) - because(duty(notices_due([controller_notifies_data_subject])), [cite(uae_pdpl_art_9_2)], [])].
test(controller_no_prejudice_owes_none) :-
    notifications_of(controller_no_prejudice, Answers),
    Answers == [no_duty(none_required) - because(no_duty(none_required), [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)], [])].
test(processor_breach_notifies_the_controller) :-
    notifications_of(processor_breach, Answers),
    Answers == [duty(notices_due([processor_notifies_controller])) - because(duty(notices_due([processor_notifies_controller])), [cite(uae_pdpl_art_9_3)], [])].
test(processor_not_aware_owes_none) :-
    notifications_of(processor_not_aware, Answers),
    Answers == [no_duty(none_required) - because(no_duty(none_required), [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)], [])].
test(processor_unsure_breach_lists_every_given_key) :-
    notifications_of(processor_unsure_breach_with_prejudice_keys, Answers),
    Answers == [needs_legal_review(open_textured(breach_or_violation_of_personal_data, cite(uae_pdpl_art_1_data_breach)), [inputs_relied_on([actor_aware_of_breach - true, breach_or_violation_of_personal_data - unsure, actor_role - processor, breach_would_prejudice_privacy_confidentiality_and_security_of_data - true, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data - false])]) - []].
test(actor_not_aware_owes_none) :-
    notifications_of(actor_not_aware, Answers),
    Answers == [no_duty(none_required) - because(no_duty(none_required), [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)], [])].
test(no_breach_owes_none) :-
    notifications_of(no_breach, Answers),
    Answers == [no_duty(none_required) - because(no_duty(none_required), [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)], [])].
test(missing_awareness_names_awareness) :-
    notifications_of(missing_awareness, Answers),
    Answers == [indeterminate([actor_aware_of_breach]) - []].
test(missing_role_names_the_role) :-
    notifications_of(missing_role, Answers),
    Answers == [indeterminate([actor_role]) - []].
test(controller_missing_bureau_prejudice_names_it) :-
    notifications_of(controller_missing_bureau_prejudice, Answers),
    Answers == [indeterminate([breach_would_prejudice_privacy_confidentiality_and_security_of_data]) - []].
test(controller_breach_unsure_is_referred_with_five_pairs) :-
    notifications_of(controller_breach_unsure, Answers),
    Answers == [needs_legal_review(open_textured(breach_or_violation_of_personal_data, cite(uae_pdpl_art_1_data_breach)), [inputs_relied_on([actor_aware_of_breach - true, breach_or_violation_of_personal_data - unsure, actor_role - controller, breach_would_prejudice_privacy_confidentiality_and_security_of_data - true, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data - false])]) - []].
test(controller_bureau_prejudice_unsure_is_referred) :-
    notifications_of(controller_bureau_prejudice_unsure, Answers),
    Answers == [needs_legal_review(open_textured(breach_would_prejudice_privacy_confidentiality_and_security_of_data, cite(uae_pdpl_art_9_1)), [inputs_relied_on([actor_aware_of_breach - true, breach_or_violation_of_personal_data - true, actor_role - controller, breach_would_prejudice_privacy_confidentiality_and_security_of_data - unsure, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data - true])]) - []].
test(controller_data_subject_prejudice_unsure_is_referred) :-
    notifications_of(controller_data_subject_prejudice_unsure, Answers),
    Answers == [needs_legal_review(open_textured(breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, cite(uae_pdpl_art_9_2)), [inputs_relied_on([actor_aware_of_breach - true, breach_or_violation_of_personal_data - true, actor_role - controller, breach_would_prejudice_privacy_confidentiality_and_security_of_data - true, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data - unsure])]) - []].
test(the_provenance_constructor_builds_and_destructures) :-
    Context = [inputs_relied_on([actor_role - controller]), provenance(step_8c, [cite(uae_pdpl_art_1_data_breach)])],
    Context = [inputs_relied_on(Pairs), provenance(Clause, Citations)],
    Pairs == [actor_role - controller],
    Clause == step_8c,
    Citations == [cite(uae_pdpl_art_1_data_breach)].
test(a_referral_context_is_inputs_relied_on_alone) :-
    notifications_of(controller_breach_unsure, [needs_legal_review(_, Context) - []]),
    Context = [inputs_relied_on(_)].
test(notice_complete_is_complete) :-
    content_of(notice_complete, Answers),
    Answers == [met(complete) - because(met(complete), [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_a), cite(uae_pdpl_art_9_1_b), cite(uae_pdpl_art_9_1_c), cite(uae_pdpl_art_9_1_d), cite(uae_pdpl_art_9_1_e), cite(uae_pdpl_art_9_1_f)], [])].
test(notice_complete_without_officer_is_complete) :-
    content_of(notice_complete_without_officer, [met(complete) - _]).
test(notice_missing_officer_details_names_item_b) :-
    content_of(notice_missing_officer_details, Answers),
    Answers == [not_met(missing_item(item_b_data_protection_officer_details)) - because(not_met(missing_item(item_b_data_protection_officer_details)), [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_b)], [])].
test(notice_missing_item_a_names_item_a) :-
    content_of(notice_missing_item_a, Answers),
    Answers == [not_met(missing_item(item_a_nature_of_breach)) - because(not_met(missing_item(item_a_nature_of_breach)), [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_a)], [])].
test(notice_missing_item_f_names_item_f) :-
    content_of(notice_missing_item_f, Answers),
    Answers == [not_met(missing_item(item_f_other_bureau_requirements)) - because(not_met(missing_item(item_f_other_bureau_requirements)), [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_1_f)], [])].
test(an_earlier_open_item_is_named_before_a_later_failing_item) :-
    content_of(notice_item_c_open_item_e_failing, Answers),
    Answers == [indeterminate([notice_gives_potential_and_expected_effects]) - []].
test(an_open_officer_question_names_the_appointment) :-
    content_of(notice_officer_appointment_open, Answers),
    Answers == [indeterminate([data_protection_officer_appointed]) - []].
test(an_appointed_officer_without_details_stated_names_the_details) :-
    content_of(notice_officer_details_open, Answers),
    Answers == [indeterminate([notice_gives_data_protection_officer_details]) - []].
test(duplicate_and_unknown_keys_are_listed_in_order) :-
    notifications_of(duplicate_and_unknown_keys, Answers),
    Answers == [input_problems([wrong_type(actor_aware_of_breach), duplicate_key(actor_role), unknown_key(colour)]) - []].
test(duplicate_and_unknown_keys_block_the_content_query) :-
    content_of(duplicate_and_unknown_keys, Answers),
    Answers == [input_problems([wrong_type(actor_aware_of_breach), duplicate_key(actor_role), unknown_key(colour)]) - []].
test(wrong_type_role_is_named) :-
    notifications_of(wrong_type_role, Answers),
    Answers == [input_problems([wrong_type(actor_role)]) - []].
test(a_good_profile_has_no_problem) :-
    uae_pdpl_breach_notification_profile_for(notice_complete, Profile),
    findall(Problems, uae_pdpl_breach_notification_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(an_unbound_profile_is_wrong_type) :-
    findall(Problems, uae_pdpl_breach_notification_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_partial_list_is_wrong_type) :-
    uae_pdpl_breach_notification_input_problems([attribute(actor_role, controller)|_], [wrong_type(profile)]).
test(a_non_attribute_element_is_wrong_type) :-
    uae_pdpl_breach_notification_input_problems([attribute(actor_role, controller), actor_role], [wrong_type(profile)]).
test(two_unbound_keys_are_two_unknown_keys) :-
    uae_pdpl_breach_notification_input_problems([attribute(FirstKey, one), attribute(SecondKey, two)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    uae_pdpl_breach_notification_input_problems([attribute(SameKey, one), attribute(SameKey, two)], Problems),
    Problems == [unknown_key(SameKey)].
test(an_unknown_key_value_is_never_checked) :-
    uae_pdpl_breach_notification_input_problems([attribute(colour, _)], [unknown_key(colour)]).
test(an_unbound_contract_value_is_wrong_type) :-
    uae_pdpl_breach_notification_input_problems([attribute(data_protection_officer_appointed, _)], [wrong_type(data_protection_officer_appointed)]).
test(verdict_carries_the_query_citations) :-
    uae_pdpl_breach_notification_profile_for(controller_bureau_only, Profile),
    findall(Verdict, decide_uae_pdpl_breach_notification(Profile, Verdict), Verdicts),
    Verdicts == [uae_pdpl_breach_notification_verdict(notification_required, [cite(uae_pdpl_art_9_1)])].
test(status_projects_the_verdict) :-
    uae_pdpl_breach_notification_profile_for(no_breach, Profile),
    uae_pdpl_breach_notification_status(Profile, no_notification_required).
test(checklist_marks_the_due_controller_notices) :-
    uae_pdpl_breach_notification_profile_for(controller_both_notices, Profile),
    uae_pdpl_breach_notification_checklist(Profile, Items),
    Items == [item(processor_notifies_controller, unmet(not_due), cite(uae_pdpl_art_9_3)), item(controller_notifies_bureau, met, cite(uae_pdpl_art_9_1)), item(controller_notifies_data_subject, met, cite(uae_pdpl_art_9_2))].
test(checklist_of_a_missing_key_is_unknown) :-
    uae_pdpl_breach_notification_profile_for(missing_role, Profile),
    uae_pdpl_breach_notification_checklist(Profile, [item(processor_notifies_controller, unknown([actor_role]), cite(uae_pdpl_art_9_3))|_]).
test(what_if_the_data_subject_test_is_met) :-
    uae_pdpl_breach_notification_profile_for(controller_no_prejudice, Profile),
    findall(Status, uae_pdpl_breach_notification_what_if(Profile, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, true, Status), Answers),
    Answers == [notification_required].
test(what_if_the_actor_becomes_aware) :-
    uae_pdpl_breach_notification_profile_for(actor_not_aware, Profile),
    uae_pdpl_breach_notification_what_if(Profile, actor_aware_of_breach, true, notification_required).
test(what_if_the_role_is_given) :-
    uae_pdpl_breach_notification_profile_for(missing_role, Profile),
    uae_pdpl_breach_notification_what_if(Profile, actor_role, processor, notification_required).
test(what_if_the_breach_is_not_a_breach_gives_none) :-
    uae_pdpl_breach_notification_profile_for(controller_both_notices, Profile),
    uae_pdpl_breach_notification_what_if(Profile, breach_or_violation_of_personal_data, false, no_notification_required).

test(controller_no_prejudice_is_not_notification_required, fail) :-
    uae_pdpl_breach_notification_assess(controller_no_prejudice, uae_pdpl_breach_notification_verdict(notification_required, _)).
test(controller_both_notices_is_not_no_notification_required, fail) :-
    uae_pdpl_breach_notification_assess(controller_both_notices, uae_pdpl_breach_notification_verdict(no_notification_required, _)).
test(processor_not_aware_is_not_notification_required, fail) :-
    uae_pdpl_breach_notification_assess(processor_not_aware, uae_pdpl_breach_notification_verdict(notification_required, _)).
test(no_breach_is_not_notification_required, fail) :-
    uae_pdpl_breach_notification_assess(no_breach, uae_pdpl_breach_notification_verdict(notification_required, _)).
test(missing_role_is_not_notification_required, fail) :-
    uae_pdpl_breach_notification_assess(missing_role, uae_pdpl_breach_notification_verdict(notification_required, _)).
test(controller_breach_unsure_is_not_notification_required, fail) :-
    uae_pdpl_breach_notification_assess(controller_breach_unsure, uae_pdpl_breach_notification_verdict(notification_required, _)).
test(a_referral_context_never_carries_provenance, fail) :-
    notifications_of(controller_breach_unsure, [needs_legal_review(_, Context) - []]),
    member(provenance(_, _), Context).
test(a_processor_referral_context_never_carries_provenance, fail) :-
    notifications_of(processor_unsure_breach_with_prejudice_keys, [needs_legal_review(_, Context) - []]),
    member(provenance(_, _), Context).
test(notice_missing_officer_details_is_not_complete, fail) :-
    content_of(notice_missing_officer_details, [met(complete) - _]).
test(notice_missing_item_f_is_not_complete, fail) :-
    content_of(notice_missing_item_f, [met(complete) - _]).
test(what_if_the_breach_is_not_a_breach, fail) :-
    uae_pdpl_breach_notification_profile_for(controller_both_notices, Profile),
    uae_pdpl_breach_notification_what_if(Profile, breach_or_violation_of_personal_data, false, notification_required).

cp_test_names([every_subject_resolves_once_to_its_expected_status, every_status_is_in_the_vocabulary, every_subject_has_a_non_empty_cited_checklist, controller_both_notices_owes_both, controller_bureau_only_owes_the_bureau, controller_data_subject_only_owes_the_data_subject, controller_no_prejudice_owes_none, processor_breach_notifies_the_controller, processor_not_aware_owes_none, processor_unsure_breach_lists_every_given_key, actor_not_aware_owes_none, no_breach_owes_none, missing_awareness_names_awareness, missing_role_names_the_role, controller_missing_bureau_prejudice_names_it, controller_breach_unsure_is_referred_with_five_pairs, controller_bureau_prejudice_unsure_is_referred, controller_data_subject_prejudice_unsure_is_referred, the_provenance_constructor_builds_and_destructures, a_referral_context_is_inputs_relied_on_alone, notice_complete_is_complete, notice_complete_without_officer_is_complete, notice_missing_officer_details_names_item_b, notice_missing_item_a_names_item_a, notice_missing_item_f_names_item_f, an_earlier_open_item_is_named_before_a_later_failing_item, an_open_officer_question_names_the_appointment, an_appointed_officer_without_details_stated_names_the_details, duplicate_and_unknown_keys_are_listed_in_order, duplicate_and_unknown_keys_block_the_content_query, wrong_type_role_is_named, a_good_profile_has_no_problem, an_unbound_profile_is_wrong_type, a_partial_list_is_wrong_type, a_non_attribute_element_is_wrong_type, two_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, an_unknown_key_value_is_never_checked, an_unbound_contract_value_is_wrong_type, verdict_carries_the_query_citations, status_projects_the_verdict, checklist_marks_the_due_controller_notices, checklist_of_a_missing_key_is_unknown, what_if_the_data_subject_test_is_met, what_if_the_actor_becomes_aware, what_if_the_role_is_given, what_if_the_breach_is_not_a_breach_gives_none]).
cp_test_fail_names([controller_no_prejudice_is_not_notification_required, controller_both_notices_is_not_no_notification_required, processor_not_aware_is_not_notification_required, no_breach_is_not_notification_required, missing_role_is_not_notification_required, controller_breach_unsure_is_not_notification_required, a_referral_context_never_carries_provenance, a_processor_referral_context_never_carries_provenance, notice_missing_officer_details_is_not_complete, notice_missing_item_f_is_not_complete, what_if_the_breach_is_not_a_breach]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
