% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_data_subject_rights_queries, [uae_pdpl_data_subject_rights_profile_keys/1, uae_pdpl_data_subject_rights_what_if/4, request_date/0, prior_consent_to_automated_processing/0, unsure/0]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_kernel, [uae_pdpl_data_subject_rights_input_problems/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights, [decide_uae_pdpl_data_subject_rights/2, uae_pdpl_data_subject_rights_status/2, uae_pdpl_data_subject_rights_checklist/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_fixtures, [uae_pdpl_data_subject_rights_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    uae_pdpl_data_subject_rights_profile_keys(ProfileKeys),
    ProfileKeys == [request_date, processing_start_date, request_unrelated_to_listed_information, request_excessively_repetitive, request_conflicts_with_judicial_procedures_or_investigations, request_may_harm_information_security_efforts, request_affects_privacy_of_third_parties, purposes_information_given_before_processing, sharing_information_given_before_processing, cross_border_protection_information_given_before_processing, data_provided_to_controller_by_data_subject, processing_based_on_consent, processing_necessary_for_contractual_obligation, processing_by_automated_means, transfer_technically_feasible, personal_data_held_by_controller, personal_data_inaccurate_or_incomplete, erasure_prejudices_legislation_or_public_interest, personal_data_no_longer_necessary_for_purposes, consent_for_processing_withdrawn, data_subject_objected_to_processing, no_legitimate_reasons_to_continue_processing, processed_in_violation_and_erasure_necessary, erasure_request_concerns_public_health_data_in_private_facilities, erasure_request_affects_investigation_or_rights_claims, erasure_request_contradicts_legislation_controller_subject_to, data_subject_contests_accuracy, objection_to_processing_against_agreed_purposes, processing_in_violation_of_decree_law_or_legislation, processing_limited_to_storage, processing_necessary_for_claims_or_judicial_proceedings, processing_necessary_to_protect_third_party_rights, processing_necessary_to_protect_public_interest, processing_purposes_completed, data_necessary_for_claims_or_defence_of_rights, processing_for_direct_marketing, processing_in_violation_of_article_5, processing_for_statistical_surveys, statistical_processing_necessary_for_public_interest, decision_results_from_automated_processing, automated_processing_agreed_in_contract, automated_processing_required_by_other_legislation, prior_consent_to_automated_processing].
test(root_export_atoms_are_served) :-
    request_date,
    prior_consent_to_automated_processing,
    unsure.
test(the_reexported_input_check_accepts_a_fixture) :-
    uae_pdpl_data_subject_rights_profile_for(todo_baseline_subject, Profile),
    uae_pdpl_data_subject_rights_input_problems(Profile, []).
test(status_of_the_base_is_ineligible) :-
    uae_pdpl_data_subject_rights_profile_for(all_rights_refused_on_commencement_day, Profile),
    uae_pdpl_data_subject_rights_status(Profile, ineligible).
test(checklist_has_nine_cited_items) :-
    uae_pdpl_data_subject_rights_profile_for(todo_baseline_subject, Profile),
    uae_pdpl_data_subject_rights_checklist(Profile, Items),
    findall(Key, member(item(_, _, cite(Key)), Items), Keys),
    length(Keys, 9).
test(the_eligible_verdict_cites_the_right_that_is_available) :-
    uae_pdpl_data_subject_rights_profile_for(transfer_technically_feasible_request, Profile),
    decide_uae_pdpl_data_subject_rights(Profile, uae_pdpl_data_subject_rights_verdict(eligible, Citations)),
    member(cite(uae_pdpl_art_14_2), Citations).
test(what_if_a_feasible_transfer_makes_the_base_eligible) :-
    uae_pdpl_data_subject_rights_profile_for(all_rights_refused_on_commencement_day, Profile),
    uae_pdpl_data_subject_rights_what_if(Profile, transfer_technically_feasible, true, eligible).
test(what_if_the_request_date_moves_before_commencement) :-
    uae_pdpl_data_subject_rights_profile_for(information_right_on_commencement_day, Profile),
    uae_pdpl_data_subject_rights_what_if(Profile, request_date, date(2022, 1, 1), ineligible).
test(what_if_the_request_date_moves_onto_commencement) :-
    uae_pdpl_data_subject_rights_profile_for(information_right_day_before_commencement, Profile),
    uae_pdpl_data_subject_rights_what_if(Profile, request_date, date(2022, 1, 2), eligible).
test(what_if_an_unsure_judgement_is_indeterminate) :-
    uae_pdpl_data_subject_rights_profile_for(transfer_technically_feasible_request, Profile),
    uae_pdpl_data_subject_rights_what_if(Profile, transfer_technically_feasible, unsure, indeterminate).
test(what_if_an_unknown_key_is_indeterminate) :-
    uae_pdpl_data_subject_rights_profile_for(transfer_technically_feasible_request, Profile),
    uae_pdpl_data_subject_rights_what_if(Profile, no_such_key, true, indeterminate).
test(what_if_an_unbound_value_is_indeterminate) :-
    uae_pdpl_data_subject_rights_profile_for(transfer_technically_feasible_request, Profile),
    uae_pdpl_data_subject_rights_what_if(Profile, transfer_technically_feasible, _, indeterminate).
test(what_if_on_a_term_that_is_not_a_profile_is_indeterminate) :-
    uae_pdpl_data_subject_rights_what_if(nothing, transfer_technically_feasible, true, indeterminate).
test(what_if_gives_exactly_one_answer) :-
    uae_pdpl_data_subject_rights_profile_for(all_rights_refused_on_commencement_day, Profile),
    findall(Status, uae_pdpl_data_subject_rights_what_if(Profile, transfer_technically_feasible, true, Status), Statuses),
    Statuses == [eligible].

test(what_if_a_feasible_transfer_does_not_leave_the_base_ineligible, fail) :-
    uae_pdpl_data_subject_rights_profile_for(all_rights_refused_on_commencement_day, Profile),
    uae_pdpl_data_subject_rights_what_if(Profile, transfer_technically_feasible, true, ineligible).

cp_test_names([profile_keys_are_the_contract_keys, root_export_atoms_are_served, the_reexported_input_check_accepts_a_fixture, status_of_the_base_is_ineligible, checklist_has_nine_cited_items, the_eligible_verdict_cites_the_right_that_is_available, what_if_a_feasible_transfer_makes_the_base_eligible, what_if_the_request_date_moves_before_commencement, what_if_the_request_date_moves_onto_commencement, what_if_an_unsure_judgement_is_indeterminate, what_if_an_unknown_key_is_indeterminate, what_if_an_unbound_value_is_indeterminate, what_if_on_a_term_that_is_not_a_profile_is_indeterminate, what_if_gives_exactly_one_answer]).
cp_test_fail_names([what_if_a_feasible_transfer_does_not_leave_the_base_ineligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
