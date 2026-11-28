% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_exceptional_need_data_sharing_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_queries, [data_act_exceptional_need_data_sharing_profile_keys/1, data_act_exceptional_need_data_sharing_what_if/4, input_problems/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_kernel, [data_act_exceptional_need_data_sharing_input_problems/2]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_data_act_exceptional_need_data_sharing, [data_act_exceptional_need_data_sharing_checklist/2, data_act_exceptional_need_data_sharing_eligibility/2]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_fixtures, [data_act_exceptional_need_data_sharing_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    data_act_exceptional_need_data_sharing_profile_keys(ProfileKeys),
    ProfileKeys == [requester_kind, request_serves_law_enforcement_customs_or_taxation, data_holder_is_legal_person_not_public_sector_body, need_limited_in_time_and_scope, public_emergency_exists, data_necessary_to_respond_to_public_emergency, data_not_obtainable_by_alternative_means_in_time, data_requested_include_personal_data, data_holder_is_micro_or_small_enterprise, specific_task_and_data_gap_identified, purchase_on_market_exhausted, task_is_official_statistics, purchase_not_allowed_by_national_law, other_means_exhausted, request_duly_reasoned, request_meets_article_17_requirements, data_holder_has_control_over_requested_data, earlier_similar_request_not_erased, request_made_under, request_specifies_data_and_metadata, request_demonstrates_exceptional_need, request_explains_purpose_use_and_duration, request_specifies_expected_erasure_if_possible, request_justifies_choice_of_data_holder, request_specifies_bodies_and_third_parties_to_share_with, request_specifies_personal_data_measures, request_states_legal_provision_allocating_task, request_specifies_both_deadlines, request_makes_best_efforts_against_data_holder_liability, request_in_writing_clear_and_plain, request_specific_and_within_data_holder_control, request_proportionate_and_duly_justified, request_respects_data_holder_legitimate_aims, non_personal_data_shown_insufficient, personal_data_requested_pseudonymised_with_measures, request_informs_of_penalties, request_transmitted_to_data_coordinator, request_made_available_online, request_notified_to_supervisory_authority, working_days_from_receipt_to_decline, decline_without_undue_delay, disclosure_of_personal_data_required, received_data_act_kind, act_serves_competing_product, use_compatible_with_request_purpose, exchange_for_article_15_tasks_and_specified_in_request, delegation_by_publicly_available_agreement, research_compatible_with_request_purpose, research_recipient_not_for_profit_or_public_interest_mission, research_recipient_under_significant_commercial_influence, data_no_longer_necessary_for_stated_purpose, archiving_required_by_public_access_law, data_holder_established_in_other_member_state].
test(there_are_fifty_three_profile_keys) :-
    data_act_exceptional_need_data_sharing_profile_keys(ProfileKeys),
    length(ProfileKeys, 53).
test(what_if_reasons_withdrawn_gives_no_duty) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    data_act_exceptional_need_data_sharing_what_if(Profile, request_duly_reasoned, false, NewStatus),
    NewStatus == no_duty.
test(what_if_control_lost_gives_a_ground_to_decline) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    data_act_exceptional_need_data_sharing_what_if(Profile, data_holder_has_control_over_requested_data, false, NewStatus),
    NewStatus == request_may_be_declined.
test(what_if_the_same_value_keeps_the_duty) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    data_act_exceptional_need_data_sharing_what_if(Profile, request_duly_reasoned, true, NewStatus),
    NewStatus == data_must_be_made_available.
test(the_duty_profile_is_eligible) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    data_act_exceptional_need_data_sharing_eligibility(Profile, assessment(data_holder_duty, Decision, _Items)),
    Decision == eligible.
test(an_unmet_ground_is_ineligible) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_article_17_unmet_may_be_declined, Profile),
    data_act_exceptional_need_data_sharing_eligibility(Profile, assessment(data_holder_duty, Decision, _Items)),
    Decision == ineligible.
test(an_absent_ground_is_indeterminate) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_reasons_absent_indeterminate, Profile),
    data_act_exceptional_need_data_sharing_eligibility(Profile, assessment(data_holder_duty, Decision, _Items)),
    Decision == indeterminate.
test(the_checklist_cites_the_unmet_ground) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_article_17_unmet_may_be_declined, Profile),
    data_act_exceptional_need_data_sharing_checklist(Profile, Items),
    member(item(article_17_requirements_met, unmet(article_17_not_met), cite(eu_reg_2023_2854_art_18_2_c)), Items).
test(the_checklist_has_eight_rows) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    data_act_exceptional_need_data_sharing_checklist(Profile, Items),
    length(Items, 8).
test(the_reexported_input_check_accepts_a_fixture) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    data_act_exceptional_need_data_sharing_input_problems(Profile, Problems),
    Problems == [].
test(the_result_constructors_recognise_their_shapes) :-
    input_problems([wrong_type(profile)]),
    indeterminate([request_duly_reasoned]),
    needs_legal_review(open_textured(request_duly_reasoned, cite(eu_reg_2023_2854_art_14_t1)), [inputs_relied_on([request_duly_reasoned - unsure])]),
    open_textured(request_duly_reasoned, cite(eu_reg_2023_2854_art_14_t1)),
    inputs_relied_on([request_duly_reasoned - unsure]),
    provenance(data_holder_duty_status, [cite(eu_reg_2023_2854_art_14_t1)]).

test(what_if_reasons_withdrawn_is_not_a_duty, fail) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    data_act_exceptional_need_data_sharing_what_if(Profile, request_duly_reasoned, false, data_must_be_made_available).
test(indeterminate_names_exactly_one_key, fail) :-
    indeterminate([request_duly_reasoned, requester_kind]).

cp_test_names([profile_keys_are_the_contract_keys, there_are_fifty_three_profile_keys, what_if_reasons_withdrawn_gives_no_duty, what_if_control_lost_gives_a_ground_to_decline, what_if_the_same_value_keeps_the_duty, the_duty_profile_is_eligible, an_unmet_ground_is_ineligible, an_absent_ground_is_indeterminate, the_checklist_cites_the_unmet_ground, the_checklist_has_eight_rows, the_reexported_input_check_accepts_a_fixture, the_result_constructors_recognise_their_shapes]).
cp_test_fail_names([what_if_reasons_withdrawn_is_not_a_duty, indeterminate_names_exactly_one_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
