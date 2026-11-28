% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights, [uae_pdpl_data_subject_rights_status/2, uae_pdpl_data_subject_rights_status_values/1, pdpl_right_to_information/3, pdpl_prior_information_duty/3, pdpl_right_portability_available/3, pdpl_right_transfer_to_controller/3, pdpl_right_correction_available/3, pdpl_right_erasure_available/3, pdpl_right_restriction_available/3, pdpl_right_retention_for_claims/3, pdpl_right_to_object/3, pdpl_right_automated_decision_objection/3]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_fixtures, [uae_pdpl_data_subject_rights_profile_for/2]).

answer_of(Subject, Query, Result) :-
    uae_pdpl_data_subject_rights_profile_for(Subject, Profile),
    call(Query, Profile, Result, _).

status_of(Subject, Status) :-
    uae_pdpl_data_subject_rights_profile_for(Subject, Profile),
    uae_pdpl_data_subject_rights_status(Profile, Status).

test(the_status_table_has_a_near_miss_atom) :-
    uae_pdpl_data_subject_rights_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_baseline_profile_yields_exactly_one_status) :-
    uae_pdpl_data_subject_rights_profile_for(todo_baseline_subject, Profile),
    findall(Status, uae_pdpl_data_subject_rights_status(Profile, Status), [_]).
test(commencement_positive) :-
    answer_of(information_right_on_commencement_day, pdpl_right_to_information, information_right_available).
test(commencement_near_miss) :-
    answer_of(information_right_day_before_commencement, pdpl_right_to_information, not_in_force).
test(rejection_near_miss) :-
    answer_of(information_rejected_for_third_party_privacy, pdpl_right_to_information, controller_may_reject(third_party_privacy_and_confidentiality)).
test(prior_information_positive) :-
    answer_of(prior_information_all_given, pdpl_prior_information_duty, prior_information_given).
test(prior_information_near_miss) :-
    answer_of(prior_information_cross_border_not_given, pdpl_prior_information_duty, prior_information_not_given(cross_border_protection_measures)).
test(portability_positive) :-
    answer_of(portability_right_by_automated_means, pdpl_right_portability_available, portability_right_available).
test(portability_near_miss) :-
    answer_of(portability_not_by_automated_means, pdpl_right_portability_available, portability_right_not_available(not_by_automated_means)).
test(transfer_positive) :-
    answer_of(transfer_technically_feasible_request, pdpl_right_transfer_to_controller, transfer_right_available).
test(transfer_near_miss) :-
    answer_of(all_rights_refused_on_commencement_day, pdpl_right_transfer_to_controller, transfer_right_not_available).
test(missing_positive) :-
    answer_of(transfer_feasibility_missing, pdpl_right_transfer_to_controller, indeterminate([transfer_technically_feasible])).
test(unsure_positive) :-
    answer_of(transfer_feasibility_unsure, pdpl_right_transfer_to_controller, needs_legal_review(open_textured(transfer_technically_feasible, cite(uae_pdpl_art_14_2)), _)).
test(correction_positive) :-
    answer_of(correction_inaccurate_data_held, pdpl_right_correction_available, correction_right_available).
test(correction_near_miss) :-
    answer_of(correction_data_accurate_and_complete, pdpl_right_correction_available, correction_right_not_available(data_accurate_and_complete)).
test(erasure_positive) :-
    answer_of(erasure_after_consent_withdrawn, pdpl_right_erasure_available, erasure_right_available).
test(erasure_near_miss) :-
    answer_of(erasure_contradicts_legislation, pdpl_right_erasure_available, erasure_right_not_available(contradicts_legislation_controller_subject_to)).
test(erasure_prejudice_positive) :-
    answer_of(correction_inaccurate_data_held, pdpl_right_erasure_available, erasure_right_not_available(prejudice_to_legislation_or_public_interest)).
test(restriction_positive) :-
    answer_of(restriction_while_accuracy_contested, pdpl_right_restriction_available, restriction_right_available).
test(restriction_near_miss) :-
    answer_of(restriction_overridden_by_storage_only, pdpl_right_restriction_available, controller_may_continue_processing(storage_only)).
test(no_case_positive) :-
    answer_of(all_rights_refused_on_commencement_day, pdpl_right_restriction_available, restriction_right_not_available).
test(retention_positive) :-
    answer_of(retention_needed_for_claims, pdpl_right_retention_for_claims, retention_right_available).
test(retention_near_miss) :-
    answer_of(retention_not_necessary_for_claims, pdpl_right_retention_for_claims, retention_right_not_available(not_necessary_for_claims_or_defence_of_rights)).
test(retention_before_completion_positive) :-
    answer_of(all_rights_refused_on_commencement_day, pdpl_right_retention_for_claims, retention_right_not_available(processing_purposes_not_completed)).
test(objection_positive) :-
    answer_of(objection_to_statistical_surveys, pdpl_right_to_object, objection_right_available).
test(objection_near_miss) :-
    answer_of(objection_statistics_necessary_for_public_interest, pdpl_right_to_object, objection_right_not_available).
test(direct_marketing_positive) :-
    answer_of(objection_to_direct_marketing, pdpl_right_to_object, objection_right_available).
test(automated_positive) :-
    answer_of(automated_decision_without_bar, pdpl_right_automated_decision_objection, automated_decision_objection_available).
test(automated_near_miss) :-
    answer_of(automated_decision_with_prior_consent, pdpl_right_automated_decision_objection, automated_decision_objection_not_available(prior_consent_given)).
test(well_formed_positive) :-
    pdpl_right_transfer_to_controller([attribute(request_date, date(2023, 1, 1)), attribute(transfer_technically_feasible, true)], transfer_right_available, _).
test(unknown_key_near_miss) :-
    pdpl_right_transfer_to_controller([attribute(request_date, date(2023, 1, 1)), attribute(transfer_technically_feasible, true), attribute(no_such_key, true)], input_problems([unknown_key(no_such_key)]), []).
test(facade_positive) :-
    status_of(transfer_technically_feasible_request, eligible).
test(facade_near_miss) :-
    status_of(all_rights_refused_on_commencement_day, ineligible).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    uae_pdpl_data_subject_rights_profile_for(todo_baseline_subject, Profile),
    findall(Status, uae_pdpl_data_subject_rights_status(Profile, Status), [BaselineStatus]),
    uae_pdpl_data_subject_rights_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uae_pdpl_data_subject_rights_status(Profile, Other).
test(commencement_day_is_not_not_in_force, fail) :-
    answer_of(information_right_on_commencement_day, pdpl_right_to_information, not_in_force).
test(day_before_is_not_available, fail) :-
    answer_of(information_right_day_before_commencement, pdpl_right_to_information, information_right_available).
test(a_ground_established_is_not_available, fail) :-
    answer_of(information_rejected_for_third_party_privacy, pdpl_right_to_information, information_right_available).
test(no_ground_is_not_a_rejection, fail) :-
    answer_of(information_right_on_commencement_day, pdpl_right_to_information, controller_may_reject(_)).
test(an_item_not_given_is_not_given_duty_met, fail) :-
    answer_of(prior_information_cross_border_not_given, pdpl_prior_information_duty, prior_information_given).
test(not_by_automated_means_is_not_available, fail) :-
    answer_of(portability_not_by_automated_means, pdpl_right_portability_available, portability_right_available).
test(infeasible_transfer_is_not_available, fail) :-
    answer_of(all_rights_refused_on_commencement_day, pdpl_right_transfer_to_controller, transfer_right_available).
test(a_missing_key_is_not_referred, fail) :-
    answer_of(transfer_feasibility_missing, pdpl_right_transfer_to_controller, needs_legal_review(_, _)).
test(an_unsure_judgement_is_not_missing, fail) :-
    answer_of(transfer_feasibility_unsure, pdpl_right_transfer_to_controller, indeterminate(_)).
test(accurate_data_is_not_correctable, fail) :-
    answer_of(correction_data_accurate_and_complete, pdpl_right_correction_available, correction_right_available).
test(an_excepted_erasure_is_not_available, fail) :-
    answer_of(erasure_contradicts_legislation, pdpl_right_erasure_available, erasure_right_available).
test(a_prejudicial_erasure_is_not_available, fail) :-
    answer_of(correction_inaccurate_data_held, pdpl_right_erasure_available, erasure_right_available).
test(storage_only_is_not_restriction_available, fail) :-
    answer_of(restriction_overridden_by_storage_only, pdpl_right_restriction_available, restriction_right_available).
test(unnecessary_retention_is_not_available, fail) :-
    answer_of(retention_not_necessary_for_claims, pdpl_right_retention_for_claims, retention_right_available).
test(public_interest_statistics_are_not_objectable, fail) :-
    answer_of(objection_statistics_necessary_for_public_interest, pdpl_right_to_object, objection_right_available).
test(direct_marketing_is_not_unavailable, fail) :-
    answer_of(objection_to_direct_marketing, pdpl_right_to_object, objection_right_not_available).
test(prior_consent_is_not_objectable, fail) :-
    answer_of(automated_decision_with_prior_consent, pdpl_right_automated_decision_objection, automated_decision_objection_available).
test(a_profile_with_a_problem_is_not_answered, fail) :-
    pdpl_right_transfer_to_controller([attribute(request_date, date(2023, 1, 1)), attribute(transfer_technically_feasible, true), attribute(no_such_key, true)], transfer_right_available, _).
test(facade_with_no_right_is_not_eligible, fail) :-
    status_of(all_rights_refused_on_commencement_day, eligible).
test(facade_with_an_open_item_is_not_ineligible, fail) :-
    status_of(transfer_feasibility_unsure, ineligible).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, commencement_positive, commencement_near_miss, rejection_near_miss, prior_information_positive, prior_information_near_miss, portability_positive, portability_near_miss, transfer_positive, transfer_near_miss, missing_positive, unsure_positive, correction_positive, correction_near_miss, erasure_positive, erasure_near_miss, erasure_prejudice_positive, restriction_positive, restriction_near_miss, no_case_positive, retention_positive, retention_near_miss, retention_before_completion_positive, objection_positive, objection_near_miss, direct_marketing_positive, automated_positive, automated_near_miss, well_formed_positive, unknown_key_near_miss, facade_positive, facade_near_miss]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, commencement_day_is_not_not_in_force, day_before_is_not_available, a_ground_established_is_not_available, no_ground_is_not_a_rejection, an_item_not_given_is_not_given_duty_met, not_by_automated_means_is_not_available, infeasible_transfer_is_not_available, a_missing_key_is_not_referred, an_unsure_judgement_is_not_missing, accurate_data_is_not_correctable, an_excepted_erasure_is_not_available, a_prejudicial_erasure_is_not_available, storage_only_is_not_restriction_available, unnecessary_retention_is_not_available, public_interest_statistics_are_not_objectable, direct_marketing_is_not_unavailable, prior_consent_is_not_objectable, a_profile_with_a_problem_is_not_answered, facade_with_no_right_is_not_eligible, facade_with_an_open_item_is_not_ineligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
