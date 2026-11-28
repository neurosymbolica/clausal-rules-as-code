% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_exceptional_need_data_sharing_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_data_act_exceptional_need_data_sharing, [decide_data_act_exceptional_need_data_sharing/2, data_act_exceptional_need_data_sharing_status/2, exceptional_need_status/3, data_holder_duty_status/3, decline_period_status/3, compensation_status/3, received_data_act_status/3, cross_border_notification_status/3]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_fixtures, [data_act_exceptional_need_data_sharing_profile_for/2]).

test(the_duty_profile_yields_exactly_one_status) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    findall(Status, data_act_exceptional_need_data_sharing_status(Profile, Status), Statuses),
    Statuses == [data_must_be_made_available].
test(the_verdict_carries_its_citations) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_public_emergency_must_be_made_available, Profile),
    decide_data_act_exceptional_need_data_sharing(Profile, data_act_exceptional_need_data_sharing_verdict(Status, Citations)),
    Status == data_must_be_made_available,
    Citations == [cite(eu_reg_2023_2854_art_14_t1), cite(eu_reg_2023_2854_art_18_1)].
test(an_emergency_decline_on_the_fifth_working_day_is_in_time) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_emergency_at_limit, Profile),
    findall(Result - Citations, decline_period_status(Profile, Result, Citations), Answers),
    Answers == [decline_in_time - [cite(eu_reg_2023_2854_art_18_2)]].
test(an_emergency_decline_on_the_sixth_working_day_is_out_of_time) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_emergency_beyond_limit, Profile),
    findall(Result - Citations, decline_period_status(Profile, Result, Citations), Answers),
    Answers == [decline_out_of_time - [cite(eu_reg_2023_2854_art_18_2)]].
test(another_decline_on_the_thirtieth_working_day_is_in_time) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_other_need_at_limit, Profile),
    findall(Result, decline_period_status(Profile, Result, _Citations), Results),
    Results == [decline_in_time].
test(another_decline_on_the_thirty_first_working_day_is_out_of_time) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_other_need_beyond_limit, Profile),
    findall(Result, decline_period_status(Profile, Result, _Citations), Results),
    Results == [decline_out_of_time].
test(the_other_need_is_read_out_with_its_citations) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_other_need_must_be_made_available, Profile),
    findall(Result - Citations, exceptional_need_status(Profile, Result, Citations), Answers),
    Answers == [exceptional_need_other - [cite(eu_reg_2023_2854_art_15_1), cite(eu_reg_2023_2854_art_15_1_b), cite(eu_reg_2023_2854_art_15_3)]].
test(the_statistics_relief_is_not_read_out_for_the_commission) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_statistics_relief_commission_no_duty, Profile),
    exceptional_need_status(Profile, Result, Citations),
    Result == no_exceptional_need,
    Citations == [cite(eu_reg_2023_2854_art_15_1), cite(eu_reg_2023_2854_art_15_2)].
test(the_missing_size_of_the_data_holder_is_read_out) :-
    data_act_exceptional_need_data_sharing_profile_for(decline_emergency_at_limit, Profile),
    compensation_status(Profile, Result, Citations),
    Result == indeterminate([data_holder_is_micro_or_small_enterprise]),
    Citations == [].
test(the_unsure_reasons_are_read_out_as_a_referral) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_reasons_unsure_needs_legal_review, Profile),
    data_holder_duty_status(Profile, Result, Citations),
    Result = needs_legal_review(open_textured(Key, Citation), [inputs_relied_on(Pairs)]),
    Key == request_duly_reasoned,
    Citation == cite(eu_reg_2023_2854_art_14_t1),
    Pairs == [requester_kind - public_sector_body, request_serves_law_enforcement_customs_or_taxation - false, data_holder_is_legal_person_not_public_sector_body - true, need_limited_in_time_and_scope - true, public_emergency_exists - true, data_necessary_to_respond_to_public_emergency - true, data_not_obtainable_by_alternative_means_in_time - true, request_duly_reasoned - unsure, request_meets_article_17_requirements - true, data_holder_has_control_over_requested_data - true, earlier_similar_request_not_erased - false],
    Citations == [].
test(the_commission_is_read_out_as_notifying_first) :-
    findall(Result - Citations, cross_border_notification_status([attribute(requester_kind, commission)], Result, Citations), Answers),
    Answers == [prior_notification_required - [cite(eu_reg_2023_2854_art_22_3)]].
test(a_research_sharing_is_read_out_as_permitted_with_notice) :-
    received_data_act_status([attribute(received_data_act_kind, sharing_for_research), attribute(act_serves_competing_product, false), attribute(research_compatible_with_request_purpose, true), attribute(research_recipient_not_for_profit_or_public_interest_mission, true), attribute(research_recipient_under_significant_commercial_influence, false)], Result, Citations),
    Result == sharing_permitted_with_notice_to_data_holder,
    Citations == [cite(eu_reg_2023_2854_art_17_4), cite(eu_reg_2023_2854_art_21_1), cite(eu_reg_2023_2854_art_21_5)].
test(an_input_problem_is_read_out) :-
    data_act_exceptional_need_data_sharing_profile_for(duty_unlisted_key_input_problem, Profile),
    data_holder_duty_status(Profile, Result, Citations),
    Result == input_problems([unknown_key(request_reference_number)]),
    Citations == [].

cp_test_names([the_duty_profile_yields_exactly_one_status, the_verdict_carries_its_citations, an_emergency_decline_on_the_fifth_working_day_is_in_time, an_emergency_decline_on_the_sixth_working_day_is_out_of_time, another_decline_on_the_thirtieth_working_day_is_in_time, another_decline_on_the_thirty_first_working_day_is_out_of_time, the_other_need_is_read_out_with_its_citations, the_statistics_relief_is_not_read_out_for_the_commission, the_missing_size_of_the_data_holder_is_read_out, the_unsure_reasons_are_read_out_as_a_referral, the_commission_is_read_out_as_notifying_first, a_research_sharing_is_read_out_as_permitted_with_notice, an_input_problem_is_read_out]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
