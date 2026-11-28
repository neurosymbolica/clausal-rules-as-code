% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights, [decide_uae_pdpl_data_subject_rights/2, uae_pdpl_data_subject_rights_status/2, uae_pdpl_data_subject_rights_checklist/2, pdpl_right_to_information/3, pdpl_prior_information_duty/3, pdpl_right_portability_available/3, pdpl_right_transfer_to_controller/3, pdpl_right_correction_available/3, pdpl_right_erasure_available/3, pdpl_right_restriction_available/3, pdpl_right_retention_for_claims/3, pdpl_right_to_object/3, pdpl_right_automated_decision_objection/3]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_fixtures, [uae_pdpl_data_subject_rights_profile_for/2]).

answers(Subject, Query, Answers) :-
    uae_pdpl_data_subject_rights_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers).

statuses(Subject, Statuses) :-
    uae_pdpl_data_subject_rights_profile_for(Subject, Profile),
    findall(Status, uae_pdpl_data_subject_rights_status(Profile, Status), Statuses).

test(the_baseline_profile_yields_exactly_one_status) :-
    statuses(todo_baseline_subject, Statuses),
    Statuses = [_].
test(the_verdict_carries_a_citation) :-
    uae_pdpl_data_subject_rights_profile_for(todo_baseline_subject, Profile),
    decide_uae_pdpl_data_subject_rights(Profile, uae_pdpl_data_subject_rights_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(commencement_day_reads_the_table) :-
    answers(information_right_on_commencement_day, pdpl_right_to_information, Answers),
    Answers == [information_right_available - [cite(uae_pdpl_art_13_1), cite(uae_pdpl_art_13_1_a), cite(uae_pdpl_art_13_1_b), cite(uae_pdpl_art_13_1_c), cite(uae_pdpl_art_13_1_d), cite(uae_pdpl_art_13_1_e), cite(uae_pdpl_art_13_1_f), cite(uae_pdpl_art_13_1_g), cite(uae_pdpl_art_13_1_h), cite(uae_pdpl_art_13_1_i), cite(uae_pdpl_art_13_3)]].
test(the_day_before_commencement_is_not_in_force) :-
    answers(information_right_day_before_commencement, pdpl_right_to_information, Answers),
    Answers == [not_in_force - [cite(uae_pdpl_art_31)]].
test(the_day_before_commencement_is_not_in_force_for_erasure) :-
    answers(information_right_day_before_commencement, pdpl_right_erasure_available, Answers),
    Answers == [not_in_force - [cite(uae_pdpl_art_31)]].
test(rejection_names_the_ground) :-
    answers(information_rejected_for_third_party_privacy, pdpl_right_to_information, Answers),
    Answers == [controller_may_reject(third_party_privacy_and_confidentiality) - [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_d)]].
test(the_base_rejects_as_unrelated) :-
    answers(all_rights_refused_on_commencement_day, pdpl_right_to_information, Answers),
    Answers == [controller_may_reject(unrelated_request) - [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_a)]].
test(prior_information_given_read_out) :-
    answers(prior_information_all_given, pdpl_prior_information_duty, Answers),
    Answers == [prior_information_given - [cite(uae_pdpl_art_13_2), cite(uae_pdpl_art_13_1_b), cite(uae_pdpl_art_13_1_d), cite(uae_pdpl_art_13_1_g)]].
test(prior_information_not_given_read_out) :-
    answers(prior_information_cross_border_not_given, pdpl_prior_information_duty, Answers),
    Answers == [prior_information_not_given(cross_border_protection_measures) - [cite(uae_pdpl_art_13_2), cite(uae_pdpl_art_13_1_g)]].
test(prior_information_needs_the_processing_start_date) :-
    answers(all_rights_refused_on_commencement_day, pdpl_prior_information_duty, Answers),
    Answers == [indeterminate([processing_start_date]) - []].
test(the_request_date_is_needed_without_it) :-
    answers(prior_information_all_given, pdpl_right_to_object, Answers),
    Answers == [indeterminate([request_date]) - []].
test(portability_read_out) :-
    answers(portability_right_by_automated_means, pdpl_right_portability_available, Answers),
    Answers == [portability_right_available - [cite(uae_pdpl_art_14_1)]].
test(portability_not_by_automated_means_read_out) :-
    answers(portability_not_by_automated_means, pdpl_right_portability_available, Answers),
    Answers == [portability_right_not_available(not_by_automated_means) - [cite(uae_pdpl_art_14_1)]].
test(portability_base_read_out) :-
    answers(all_rights_refused_on_commencement_day, pdpl_right_portability_available, Answers),
    Answers == [portability_right_not_available(data_not_provided_by_data_subject) - [cite(uae_pdpl_art_14_1)]].
test(transfer_read_out) :-
    answers(transfer_technically_feasible_request, pdpl_right_transfer_to_controller, Answers),
    Answers == [transfer_right_available - [cite(uae_pdpl_art_14_2)]].
test(transfer_base_read_out) :-
    answers(all_rights_refused_on_commencement_day, pdpl_right_transfer_to_controller, Answers),
    Answers == [transfer_right_not_available - [cite(uae_pdpl_art_14_2)]].
test(transfer_unsure_read_out) :-
    answers(transfer_feasibility_unsure, pdpl_right_transfer_to_controller, Answers),
    Answers == [needs_legal_review(open_textured(transfer_technically_feasible, cite(uae_pdpl_art_14_2)), [inputs_relied_on([transfer_technically_feasible - unsure])]) - []].
test(transfer_missing_read_out) :-
    answers(transfer_feasibility_missing, pdpl_right_transfer_to_controller, Answers),
    Answers == [indeterminate([transfer_technically_feasible]) - []].
test(correction_read_out) :-
    answers(correction_inaccurate_data_held, pdpl_right_correction_available, Answers),
    Answers == [correction_right_available - [cite(uae_pdpl_art_15_1)]].
test(correction_accurate_read_out) :-
    answers(correction_data_accurate_and_complete, pdpl_right_correction_available, Answers),
    Answers == [correction_right_not_available(data_accurate_and_complete) - [cite(uae_pdpl_art_15_1)]].
test(correction_not_held_read_out) :-
    answers(all_rights_refused_on_commencement_day, pdpl_right_correction_available, Answers),
    Answers == [correction_right_not_available(data_not_held_by_controller) - [cite(uae_pdpl_art_15_1)]].
test(erasure_read_out) :-
    answers(erasure_after_consent_withdrawn, pdpl_right_erasure_available, Answers),
    Answers == [erasure_right_available - [cite(uae_pdpl_art_15_2), cite(uae_pdpl_art_15_2_a), cite(uae_pdpl_art_15_2_b), cite(uae_pdpl_art_15_2_c), cite(uae_pdpl_art_15_2_d), cite(uae_pdpl_art_15_3), cite(uae_pdpl_art_15_3_a), cite(uae_pdpl_art_15_3_b), cite(uae_pdpl_art_15_3_c)]].
test(erasure_exception_read_out) :-
    answers(erasure_contradicts_legislation, pdpl_right_erasure_available, Answers),
    Answers == [erasure_right_not_available(contradicts_legislation_controller_subject_to) - [cite(uae_pdpl_art_15_3), cite(uae_pdpl_art_15_3_c)]].
test(erasure_prejudice_read_out) :-
    answers(correction_inaccurate_data_held, pdpl_right_erasure_available, Answers),
    Answers == [erasure_right_not_available(prejudice_to_legislation_or_public_interest) - [cite(uae_pdpl_art_15_2)]].
test(restriction_read_out) :-
    answers(restriction_while_accuracy_contested, pdpl_right_restriction_available, Answers),
    Answers == [restriction_right_available - [cite(uae_pdpl_art_16_1), cite(uae_pdpl_art_16_1_a), cite(uae_pdpl_art_16_1_b), cite(uae_pdpl_art_16_1_c), cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_a), cite(uae_pdpl_art_16_3_b), cite(uae_pdpl_art_16_3_c), cite(uae_pdpl_art_16_3_d)]].
test(restriction_continuation_read_out) :-
    answers(restriction_overridden_by_storage_only, pdpl_right_restriction_available, Answers),
    Answers == [controller_may_continue_processing(storage_only) - [cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_a)]].
test(restriction_base_read_out) :-
    answers(all_rights_refused_on_commencement_day, pdpl_right_restriction_available, Answers),
    Answers == [restriction_right_not_available - [cite(uae_pdpl_art_16_1), cite(uae_pdpl_art_16_1_a), cite(uae_pdpl_art_16_1_b), cite(uae_pdpl_art_16_1_c)]].
test(retention_read_out) :-
    answers(retention_needed_for_claims, pdpl_right_retention_for_claims, Answers),
    Answers == [retention_right_available - [cite(uae_pdpl_art_16_2)]].
test(retention_not_necessary_read_out) :-
    answers(retention_not_necessary_for_claims, pdpl_right_retention_for_claims, Answers),
    Answers == [retention_right_not_available(not_necessary_for_claims_or_defence_of_rights) - [cite(uae_pdpl_art_16_2)]].
test(objection_read_out) :-
    answers(objection_to_statistical_surveys, pdpl_right_to_object, Answers),
    Answers == [objection_right_available - [cite(uae_pdpl_art_17), cite(uae_pdpl_art_17_1), cite(uae_pdpl_art_17_2), cite(uae_pdpl_art_17_3)]].
test(objection_not_available_read_out) :-
    answers(objection_statistics_necessary_for_public_interest, pdpl_right_to_object, Answers),
    Answers == [objection_right_not_available - [cite(uae_pdpl_art_17), cite(uae_pdpl_art_17_1), cite(uae_pdpl_art_17_2), cite(uae_pdpl_art_17_3)]].
test(automated_decision_read_out) :-
    answers(automated_decision_without_bar, pdpl_right_automated_decision_objection, Answers),
    Answers == [automated_decision_objection_available - [cite(uae_pdpl_art_18_1), cite(uae_pdpl_art_18_2), cite(uae_pdpl_art_18_2_a), cite(uae_pdpl_art_18_2_b), cite(uae_pdpl_art_18_2_c), cite(uae_pdpl_art_1_automated_processing), cite(uae_pdpl_art_1_profiling)]].
test(automated_decision_bar_read_out) :-
    answers(automated_decision_with_prior_consent, pdpl_right_automated_decision_objection, Answers),
    Answers == [automated_decision_objection_not_available(prior_consent_given) - [cite(uae_pdpl_art_18_2), cite(uae_pdpl_art_18_2_c)]].
test(automated_decision_base_read_out) :-
    answers(all_rights_refused_on_commencement_day, pdpl_right_automated_decision_objection, Answers),
    Answers == [automated_decision_objection_not_available(not_automated_processing_decision) - [cite(uae_pdpl_art_18_1), cite(uae_pdpl_art_1_automated_processing), cite(uae_pdpl_art_1_profiling)]].
test(facade_eligible_read_out) :-
    statuses(erasure_after_consent_withdrawn, Statuses),
    Statuses == [eligible].
test(facade_ineligible_read_out) :-
    statuses(all_rights_refused_on_commencement_day, Statuses),
    Statuses == [ineligible].
test(facade_indeterminate_read_out) :-
    statuses(prior_information_all_given, Statuses),
    Statuses == [indeterminate].
test(facade_citations_are_the_nine_rights) :-
    uae_pdpl_data_subject_rights_profile_for(todo_baseline_subject, Profile),
    decide_uae_pdpl_data_subject_rights(Profile, uae_pdpl_data_subject_rights_verdict(ineligible, Citations)),
    length(Citations, 9).
test(checklist_read_out_names_met_and_unmet) :-
    uae_pdpl_data_subject_rights_profile_for(information_right_on_commencement_day, Profile),
    uae_pdpl_data_subject_rights_checklist(Profile, Items),
    member(item(right_to_information, met, cite(uae_pdpl_art_13_1)), Items),
    member(item(right_to_request_transfer, unmet(transfer_right_not_available), cite(uae_pdpl_art_14_2)), Items).
test(checklist_read_out_names_an_open_item) :-
    uae_pdpl_data_subject_rights_profile_for(transfer_feasibility_unsure, Profile),
    uae_pdpl_data_subject_rights_checklist(Profile, Items),
    member(item(right_to_request_transfer, unknown([transfer_technically_feasible]), cite(uae_pdpl_art_14_2)), Items).

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, commencement_day_reads_the_table, the_day_before_commencement_is_not_in_force, the_day_before_commencement_is_not_in_force_for_erasure, rejection_names_the_ground, the_base_rejects_as_unrelated, prior_information_given_read_out, prior_information_not_given_read_out, prior_information_needs_the_processing_start_date, the_request_date_is_needed_without_it, portability_read_out, portability_not_by_automated_means_read_out, portability_base_read_out, transfer_read_out, transfer_base_read_out, transfer_unsure_read_out, transfer_missing_read_out, correction_read_out, correction_accurate_read_out, correction_not_held_read_out, erasure_read_out, erasure_exception_read_out, erasure_prejudice_read_out, restriction_read_out, restriction_continuation_read_out, restriction_base_read_out, retention_read_out, retention_not_necessary_read_out, objection_read_out, objection_not_available_read_out, automated_decision_read_out, automated_decision_bar_read_out, automated_decision_base_read_out, facade_eligible_read_out, facade_ineligible_read_out, facade_indeterminate_read_out, facade_citations_are_the_nine_rights, checklist_read_out_names_met_and_unmet, checklist_read_out_names_an_open_item]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
