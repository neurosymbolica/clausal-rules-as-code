% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_breach_notification_queries, [uae_pdpl_breach_notification_profile_keys/1, uae_pdpl_breach_notification_what_if/4, none_required/0, processor_notifies_controller/0, controller_notifies_bureau/0, controller_notifies_data_subject/0, complete/0, item_a_nature_of_breach/0, item_b_data_protection_officer_details/0, item_c_effects_of_breach/0, item_d_corrective_measures/0, item_e_documents_of_violation_and_corrective_actions/0, item_f_other_bureau_requirements/0]).
:- use_module(m__ae_uae_pdpl_breach_notification_kernel, [uae_pdpl_breach_notification_input_problems/2]).
:- use_module(m__ae_uae_pdpl_breach_notification_uae_pdpl_breach_notification, [decide_uae_pdpl_breach_notification/2, uae_pdpl_breach_notification_checklist/2]).
:- use_module(m__ae_uae_pdpl_breach_notification_fixtures, [uae_pdpl_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    uae_pdpl_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [actor_aware_of_breach, breach_or_violation_of_personal_data, actor_role, breach_would_prejudice_privacy_confidentiality_and_security_of_data, breach_would_prejudice_privacy_and_confidentiality_of_security_of_personal_data, notice_describes_nature_form_causes_approximate_number_and_records, data_protection_officer_appointed, notice_gives_data_protection_officer_details, notice_gives_potential_and_expected_effects, notice_gives_corrective_measures_taken_or_suggested, notice_attaches_documents_of_violation_and_corrective_actions, notice_meets_other_bureau_requirements].
test(input_check_is_re_exported) :-
    uae_pdpl_breach_notification_profile_for(controller_both_notices, Profile),
    uae_pdpl_breach_notification_input_problems(Profile, []).
test(verdict_for_a_controller_without_prejudice) :-
    uae_pdpl_breach_notification_profile_for(controller_no_prejudice, Profile),
    decide_uae_pdpl_breach_notification(Profile, uae_pdpl_breach_notification_verdict(no_notification_required, [cite(uae_pdpl_art_9_1), cite(uae_pdpl_art_9_2), cite(uae_pdpl_art_9_3)])).
test(checklist_rows_carry_citations) :-
    uae_pdpl_breach_notification_profile_for(controller_both_notices, Profile),
    uae_pdpl_breach_notification_checklist(Profile, Items),
    Items == [item(processor_notifies_controller, unmet(not_due), cite(uae_pdpl_art_9_3)), item(controller_notifies_bureau, met, cite(uae_pdpl_art_9_1)), item(controller_notifies_data_subject, met, cite(uae_pdpl_art_9_2))].
test(checklist_of_a_referral_marks_the_judgement_unknown) :-
    uae_pdpl_breach_notification_profile_for(controller_breach_unsure, Profile),
    uae_pdpl_breach_notification_checklist(Profile, Items),
    Items == [item(processor_notifies_controller, unknown([breach_or_violation_of_personal_data]), cite(uae_pdpl_art_9_3)), item(controller_notifies_bureau, unknown([breach_or_violation_of_personal_data]), cite(uae_pdpl_art_9_1)), item(controller_notifies_data_subject, unknown([breach_or_violation_of_personal_data]), cite(uae_pdpl_art_9_2))].
test(what_if_bureau_prejudice_turns_true) :-
    uae_pdpl_breach_notification_profile_for(controller_no_prejudice, Profile),
    findall(Status, uae_pdpl_breach_notification_what_if(Profile, breach_would_prejudice_privacy_confidentiality_and_security_of_data, true, Status), Statuses),
    Statuses == [notification_required].
test(what_if_the_processor_becomes_aware) :-
    uae_pdpl_breach_notification_profile_for(processor_not_aware, Profile),
    uae_pdpl_breach_notification_what_if(Profile, actor_aware_of_breach, true, notification_required).
test(what_if_awareness_is_supplied) :-
    uae_pdpl_breach_notification_profile_for(missing_awareness, Profile),
    uae_pdpl_breach_notification_what_if(Profile, actor_aware_of_breach, true, notification_required).
test(what_if_the_breach_turns_unsure) :-
    uae_pdpl_breach_notification_profile_for(controller_bureau_only, Profile),
    uae_pdpl_breach_notification_what_if(Profile, breach_or_violation_of_personal_data, unsure, needs_legal_review).
test(what_if_a_duplicate_key_is_overridden) :-
    uae_pdpl_breach_notification_profile_for(duplicate_and_unknown_keys, Profile),
    findall(Status, uae_pdpl_breach_notification_what_if(Profile, actor_role, processor, Status), Statuses),
    Statuses == [input_problems].
test(what_if_on_a_term_that_is_not_a_profile) :-
    findall(Status, uae_pdpl_breach_notification_what_if(profile, actor_role, controller, Status), Statuses),
    Statuses == [input_problems].
test(result_atoms_are_served) :-
    none_required,
    processor_notifies_controller,
    controller_notifies_bureau,
    controller_notifies_data_subject,
    complete,
    item_a_nature_of_breach,
    item_b_data_protection_officer_details,
    item_c_effects_of_breach,
    item_d_corrective_measures,
    item_e_documents_of_violation_and_corrective_actions,
    item_f_other_bureau_requirements.
test(result_constructors_build_terms) :-
    functor(notices_due([processor_notifies_controller]), notices_due, 1),
    functor(missing_item(item_a_nature_of_breach), missing_item, 1),
    functor(indeterminate([actor_role]), indeterminate, 1),
    functor(needs_legal_review(open_textured(actor_role, cite(uae_pdpl_art_9_1)), [inputs_relied_on([])]), needs_legal_review, 2),
    functor(open_textured(actor_role, cite(uae_pdpl_art_9_1)), open_textured, 2),
    functor(inputs_relied_on([]), inputs_relied_on, 1),
    functor(provenance(clause, []), provenance, 2),
    functor(input_problems([wrong_type(profile)]), input_problems, 1),
    functor(unknown_key(colour), unknown_key, 1),
    functor(wrong_type(actor_role), wrong_type, 1),
    functor(duplicate_key(actor_role), duplicate_key, 1).

cp_test_names([profile_keys_are_the_contract_keys, input_check_is_re_exported, verdict_for_a_controller_without_prejudice, checklist_rows_carry_citations, checklist_of_a_referral_marks_the_judgement_unknown, what_if_bureau_prejudice_turns_true, what_if_the_processor_becomes_aware, what_if_awareness_is_supplied, what_if_the_breach_turns_unsure, what_if_a_duplicate_key_is_overridden, what_if_on_a_term_that_is_not_a_profile, result_atoms_are_served, result_constructors_build_terms]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
