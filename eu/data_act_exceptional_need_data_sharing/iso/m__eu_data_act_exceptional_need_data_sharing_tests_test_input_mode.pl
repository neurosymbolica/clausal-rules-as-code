% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_exceptional_need_data_sharing_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_data_act_exceptional_need_data_sharing, [data_act_exceptional_need_data_sharing_status/2, data_act_exceptional_need_data_sharing_status_values/1, data_holder_duty_status/3, decline_period_status/3, compensation_status/3]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_fixtures, [data_act_exceptional_need_data_sharing_profile_for/2]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_kernel, [data_act_exceptional_need_data_sharing_input_problems/2]).

test(the_duty_holds_with_the_verdict_bound) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    data_act_exceptional_need_data_sharing_status(Profile, data_must_be_made_available).
test(not_applicable_holds_with_the_verdict_bound) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_other_requester_not_applicable, Profile),
    data_act_exceptional_need_data_sharing_status(Profile, not_applicable).
test(no_duty_holds_with_the_verdict_bound) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_need_not_limited_no_duty, Profile),
    data_act_exceptional_need_data_sharing_status(Profile, no_duty).
test(may_be_declined_holds_with_the_verdict_bound) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_no_control_may_be_declined, Profile),
    data_act_exceptional_need_data_sharing_status(Profile, request_may_be_declined).
test(bound_result_and_citations_are_accepted) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    data_holder_duty_status(Profile, data_must_be_made_available, [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_18_1)]).
test(a_bound_indeterminate_answer_is_accepted) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_reasons_absent_indeterminate, Profile),
    data_holder_duty_status(Profile, indeterminate([request_duly_reasoned]), []).
test(a_bound_in_time_decline_is_accepted) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_emergency_at_limit, Profile),
    decline_period_status(Profile, decline_in_time, [cite(eu_reg_2023_2854_art_18_2)]).
test(a_well_formed_empty_profile_has_no_problem) :-
    data_act_exceptional_need_data_sharing_input_problems([], Problems),
    Problems == [].
test(a_non_list_profile_is_wrong_type) :-
    data_act_exceptional_need_data_sharing_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type) :-
    data_act_exceptional_need_data_sharing_input_problems(_Unbound, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_wrong_type) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(requester_kind, commission)|_Tail], Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_a_stray_element_is_wrong_type_alone) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(requester_kind, nobody), stray], Problems),
    Problems == [wrong_type(profile)].
test(a_repeated_key_is_a_duplicate_and_not_wrong_type) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(requester_kind, nobody), attribute(requester_kind, commission)], Problems),
    Problems == [duplicate_key(requester_kind)].
test(a_negative_integer_is_wrong_type) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(working_days_from_receipt_to_decline, -1)], Problems),
    Problems == [wrong_type(working_days_from_receipt_to_decline)].
test(a_float_count_is_wrong_type) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(working_days_from_receipt_to_decline, 2.5)], Problems),
    Problems == [wrong_type(working_days_from_receipt_to_decline)].
test(an_unsure_boolean_is_wrong_type) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(request_informs_of_penalties, unsure)], Problems),
    Problems == [wrong_type(request_informs_of_penalties)].
test(an_unsure_judgement_is_well_formed) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(need_limited_in_time_and_scope, unsure)], Problems),
    Problems == [].
test(an_attested_value_is_wrong_type) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(need_limited_in_time_and_scope, attested(true))], Problems),
    Problems == [wrong_type(need_limited_in_time_and_scope)].
test(an_unbound_value_is_wrong_type) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(public_emergency_exists, _Unbound)], Problems),
    Problems == [wrong_type(public_emergency_exists)].
test(a_number_key_is_an_unknown_key_as_given) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(42, true)], Problems),
    Problems == [unknown_key(42)].
test(an_unbound_key_is_an_unknown_key_as_given) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(GivenKey, true)], Problems),
    Problems = [unknown_key(Found)],
    Found == GivenKey.
test(contract_problems_come_before_unknown_keys) :-
    data_act_exceptional_need_data_sharing_input_problems([attribute(stray_key, 1), attribute(public_emergency_exists, perhaps), attribute(stray_key, 2)], Problems),
    Problems == [wrong_type(public_emergency_exists), unknown_key(stray_key)].
test(a_query_answers_input_problems_first) :-
    compensation_status(not_a_profile, Result, Citations),
    Result == input_problems([wrong_type(profile)]),
    Citations == [].

test(the_duty_profile_rejects_every_other_bound_status, fail) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    data_act_exceptional_need_data_sharing_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, data_must_be_made_available),
    data_act_exceptional_need_data_sharing_status(Profile, Other).
test(may_be_declined_profile_rejects_the_duty, fail) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_no_control_may_be_declined, Profile),
    data_act_exceptional_need_data_sharing_status(Profile, data_must_be_made_available).
test(bound_wrong_citations_are_rejected, fail) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    data_holder_duty_status(Profile, data_must_be_made_available, [cite(eu_reg_2023_2854_art_18_2)]).
test(a_bound_out_of_time_answer_is_rejected_at_the_limit, fail) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_emergency_at_limit, Profile),
    decline_period_status(Profile, decline_out_of_time, _).

cp_test_names([the_duty_holds_with_the_verdict_bound, not_applicable_holds_with_the_verdict_bound, no_duty_holds_with_the_verdict_bound, may_be_declined_holds_with_the_verdict_bound, bound_result_and_citations_are_accepted, a_bound_indeterminate_answer_is_accepted, a_bound_in_time_decline_is_accepted, a_well_formed_empty_profile_has_no_problem, a_non_list_profile_is_wrong_type, an_unbound_profile_is_wrong_type, a_partial_list_is_wrong_type, a_list_with_a_stray_element_is_wrong_type_alone, a_repeated_key_is_a_duplicate_and_not_wrong_type, a_negative_integer_is_wrong_type, a_float_count_is_wrong_type, an_unsure_boolean_is_wrong_type, an_unsure_judgement_is_well_formed, an_attested_value_is_wrong_type, an_unbound_value_is_wrong_type, a_number_key_is_an_unknown_key_as_given, an_unbound_key_is_an_unknown_key_as_given, contract_problems_come_before_unknown_keys, a_query_answers_input_problems_first]).
cp_test_fail_names([the_duty_profile_rejects_every_other_bound_status, may_be_declined_profile_rejects_the_duty, bound_wrong_citations_are_rejected, a_bound_out_of_time_answer_is_rejected_at_the_limit]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
