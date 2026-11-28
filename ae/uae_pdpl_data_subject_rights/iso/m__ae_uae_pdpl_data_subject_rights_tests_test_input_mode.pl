% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights, [uae_pdpl_data_subject_rights_status/2, uae_pdpl_data_subject_rights_status_values/1, pdpl_right_to_information/3, pdpl_prior_information_duty/3, pdpl_right_portability_available/3, pdpl_right_transfer_to_controller/3, pdpl_right_correction_available/3, pdpl_right_erasure_available/3, pdpl_right_restriction_available/3, pdpl_right_retention_for_claims/3, pdpl_right_to_object/3, pdpl_right_automated_decision_objection/3]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_kernel, [uae_pdpl_data_subject_rights_input_problems/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_fixtures, [uae_pdpl_data_subject_rights_profile_for/2]).

bound_answer(Subject, Query, Result, Citations) :-
    uae_pdpl_data_subject_rights_profile_for(Subject, Profile),
    call(Query, Profile, Result, Citations).

test(status_holds_with_the_verdict_bound) :-
    uae_pdpl_data_subject_rights_profile_for(todo_baseline_subject, Profile),
    findall(Status, uae_pdpl_data_subject_rights_status(Profile, Status), [BaselineStatus]),
    uae_pdpl_data_subject_rights_status(Profile, BaselineStatus).
test(bound_not_in_force_before_commencement) :-
    bound_answer(information_right_day_before_commencement, pdpl_right_to_information, not_in_force, [cite(uae_pdpl_art_31)]).
test(bound_information_right_on_commencement_day) :-
    bound_answer(information_right_on_commencement_day, pdpl_right_to_information, information_right_available, _).
test(bound_rejection_ground) :-
    bound_answer(information_rejected_for_third_party_privacy, pdpl_right_to_information, controller_may_reject(third_party_privacy_and_confidentiality), [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_d)]).
test(bound_prior_information_given) :-
    bound_answer(prior_information_all_given, pdpl_prior_information_duty, prior_information_given, _).
test(bound_portability_available) :-
    bound_answer(portability_right_by_automated_means, pdpl_right_portability_available, portability_right_available, [cite(uae_pdpl_art_14_1)]).
test(bound_transfer_available) :-
    bound_answer(transfer_technically_feasible_request, pdpl_right_transfer_to_controller, transfer_right_available, [cite(uae_pdpl_art_14_2)]).
test(bound_correction_available) :-
    bound_answer(correction_inaccurate_data_held, pdpl_right_correction_available, correction_right_available, [cite(uae_pdpl_art_15_1)]).
test(bound_erasure_available) :-
    bound_answer(erasure_after_consent_withdrawn, pdpl_right_erasure_available, erasure_right_available, _).
test(bound_restriction_available) :-
    bound_answer(restriction_while_accuracy_contested, pdpl_right_restriction_available, restriction_right_available, _).
test(bound_retention_available) :-
    bound_answer(retention_needed_for_claims, pdpl_right_retention_for_claims, retention_right_available, [cite(uae_pdpl_art_16_2)]).
test(bound_objection_available) :-
    bound_answer(objection_to_direct_marketing, pdpl_right_to_object, objection_right_available, _).
test(bound_automated_decision_objection_available) :-
    bound_answer(automated_decision_without_bar, pdpl_right_automated_decision_objection, automated_decision_objection_available, _).
test(bound_indeterminate) :-
    bound_answer(transfer_feasibility_missing, pdpl_right_transfer_to_controller, indeterminate([transfer_technically_feasible]), []).
test(bound_referral) :-
    bound_answer(transfer_feasibility_unsure, pdpl_right_transfer_to_controller, needs_legal_review(open_textured(transfer_technically_feasible, cite(uae_pdpl_art_14_2)), [inputs_relied_on([transfer_technically_feasible - unsure])]), []).
test(bound_status_eligible) :-
    uae_pdpl_data_subject_rights_profile_for(transfer_technically_feasible_request, Profile),
    uae_pdpl_data_subject_rights_status(Profile, eligible).
test(bound_status_indeterminate) :-
    uae_pdpl_data_subject_rights_profile_for(transfer_feasibility_unsure, Profile),
    uae_pdpl_data_subject_rights_status(Profile, indeterminate).
test(attribute_order_does_not_matter) :-
    pdpl_right_transfer_to_controller([attribute(transfer_technically_feasible, true), attribute(request_date, date(2023, 1, 1))], transfer_right_available, [cite(uae_pdpl_art_14_2)]).
test(an_atom_is_not_a_profile) :-
    uae_pdpl_data_subject_rights_input_problems(nothing, [wrong_type(profile)]).
test(an_unbound_profile_is_not_a_profile) :-
    uae_pdpl_data_subject_rights_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_not_a_profile) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(request_date, date(2023, 1, 1))|_], [wrong_type(profile)]).
test(a_list_with_an_unbound_element_is_not_a_profile) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(request_date, date(2023, 1, 1)), _], [wrong_type(profile)]).
test(a_list_with_a_foreign_element_is_not_a_profile) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(request_date, date(2023, 1, 1)), request_date], [wrong_type(profile)]).
test(the_empty_list_is_a_profile) :-
    uae_pdpl_data_subject_rights_input_problems([], []).
test(a_crisp_key_given_unsure_is_wrong_type) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(processing_based_on_consent, unsure)], [wrong_type(processing_based_on_consent)]).
test(a_judgement_key_given_unsure_is_well_formed) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(processing_necessary_for_contractual_obligation, unsure)], []).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(transfer_technically_feasible, _)], [wrong_type(transfer_technically_feasible)]).
test(an_unknown_key_value_is_never_checked) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(no_such_key, _)], [unknown_key(no_such_key)]).
test(an_unbound_key_is_reported_as_given) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(Key, true)], [unknown_key(Reported)]),
    Reported == Key.
test(two_unbound_keys_are_two_unknown_keys) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(First, true), attribute(Second, true)], [unknown_key(ReportedFirst), unknown_key(ReportedSecond)]),
    ReportedFirst == First,
    ReportedSecond == Second.
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(Key, true), attribute(Key, false)], [unknown_key(Reported)]),
    Reported == Key.
test(a_repeated_contract_key_is_one_duplicate_key) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(request_date, date(2023, 1, 1)), attribute(request_date, date(2023, 1, 1))], [duplicate_key(request_date)]).
test(problems_come_in_contract_order_then_unknown_keys) :-
    uae_pdpl_data_subject_rights_input_problems([attribute(zebra_key, 1), attribute(transfer_technically_feasible, true), attribute(processing_based_on_consent, unsure), attribute(request_date, bad), attribute(transfer_technically_feasible, false)], [wrong_type(request_date), wrong_type(processing_based_on_consent), duplicate_key(transfer_technically_feasible), unknown_key(zebra_key)]).
test(a_query_on_a_term_that_is_not_a_profile_gives_input_problems) :-
    findall(Result - Citations, pdpl_right_to_object(nothing, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(a_month_thirteen_is_wrong_type) :-
    pdpl_right_erasure_available([attribute(request_date, date(2023, 13, 1))], input_problems([wrong_type(request_date)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    uae_pdpl_data_subject_rights_profile_for(todo_baseline_subject, Profile),
    findall(Status, uae_pdpl_data_subject_rights_status(Profile, Status), [BaselineStatus]),
    uae_pdpl_data_subject_rights_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uae_pdpl_data_subject_rights_status(Profile, Other).
test(bound_transfer_available_is_rejected_when_infeasible, fail) :-
    bound_answer(all_rights_refused_on_commencement_day, pdpl_right_transfer_to_controller, transfer_right_available, _).

cp_test_names([status_holds_with_the_verdict_bound, bound_not_in_force_before_commencement, bound_information_right_on_commencement_day, bound_rejection_ground, bound_prior_information_given, bound_portability_available, bound_transfer_available, bound_correction_available, bound_erasure_available, bound_restriction_available, bound_retention_available, bound_objection_available, bound_automated_decision_objection_available, bound_indeterminate, bound_referral, bound_status_eligible, bound_status_indeterminate, attribute_order_does_not_matter, an_atom_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_partial_list_is_not_a_profile, a_list_with_an_unbound_element_is_not_a_profile, a_list_with_a_foreign_element_is_not_a_profile, the_empty_list_is_a_profile, a_crisp_key_given_unsure_is_wrong_type, a_judgement_key_given_unsure_is_well_formed, an_unbound_value_of_a_contract_key_is_wrong_type, an_unknown_key_value_is_never_checked, an_unbound_key_is_reported_as_given, two_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, a_repeated_contract_key_is_one_duplicate_key, problems_come_in_contract_order_then_unknown_keys, a_query_on_a_term_that_is_not_a_profile_gives_input_problems, a_month_thirteen_is_wrong_type]).
cp_test_fail_names([every_other_bound_status_is_rejected, bound_transfer_available_is_rejected_when_infeasible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
