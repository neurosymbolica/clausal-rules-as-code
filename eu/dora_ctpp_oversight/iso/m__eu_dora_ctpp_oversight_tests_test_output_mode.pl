% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_oversight_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_oversight_dora_ctpp_oversight, [ctpp_oversight_duties_required/3, ctpp_lead_overseer_powers/3, ctpp_response_window_status/3, ctpp_periodic_penalty_payment_status/3, ctpp_periodic_penalty_payment_limits/3, ctpp_competent_authority_measure_condition/3, decide_dora_ctpp_oversight/2, dora_ctpp_oversight_status/2, dora_ctpp_oversight_checklist/2]).
:- use_module(m__eu_dora_ctpp_oversight_fixtures, [dora_ctpp_oversight_profile_for/2]).

duties_answers(Subject, Answers) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    findall(Result - Citations, ctpp_oversight_duties_required(Profile, Result, Citations), Answers).

powers_answers(Subject, Answers) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    findall(Result - Citations, ctpp_lead_overseer_powers(Profile, Result, Citations), Answers).

window_answers(Subject, Answers) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    findall(Result - Citations, ctpp_response_window_status(Profile, Result, Citations), Answers).

penalty_answers(Subject, Answers) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    findall(Result - Citations, ctpp_periodic_penalty_payment_status(Profile, Result, Citations), Answers).

limits_answers(Subject, Answers) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    findall(Result - Citations, ctpp_periodic_penalty_payment_limits(Profile, Result, Citations), Answers).

measure_answers(Subject, Answers) :-
    dora_ctpp_oversight_profile_for(Subject, Profile),
    findall(Result - Citations, ctpp_competent_authority_measure_condition(Profile, Result, Citations), Answers).

test(duties_planning) :-
    duties_answers(designated_planning_subcontracting, Answers),
    Answers == [required([transmit_subcontracting_information_to_lead_overseer, cooperate_in_good_faith_with_lead_overseer]) - [cite(eu_reg_2022_2554_art_35_1_d), cite(eu_reg_2022_2554_art_35_5)]].
test(duties_not_planning) :-
    duties_answers(designated_not_planning_subcontracting, Answers),
    Answers == [required([cooperate_in_good_faith_with_lead_overseer]) - [cite(eu_reg_2022_2554_art_35_5)]].
test(duties_not_designated) :-
    duties_answers(not_designated, Answers),
    Answers == [not_designated_as_critical - [cite(eu_reg_2022_2554_art_35_5)]].
test(powers_all) :-
    powers_answers(designated_planning_subcontracting, Answers),
    Answers == [powers([request_information_and_documentation, conduct_general_investigations_and_inspections, request_remediation_reports, issue_recommendations, recommend_refraining_from_further_subcontracting]) - [cite(eu_reg_2022_2554_art_35_1), cite(eu_reg_2022_2554_art_35_1_a), cite(eu_reg_2022_2554_art_35_1_b), cite(eu_reg_2022_2554_art_35_1_c), cite(eu_reg_2022_2554_art_35_1_d), cite(eu_reg_2022_2554_art_35_1_d_iv)]].
test(powers_one_point_four_fact_false) :-
    powers_answers(powers_one_point_four_fact_false, Answers),
    Answers == [powers([request_information_and_documentation, conduct_general_investigations_and_inspections, request_remediation_reports, issue_recommendations]) - [cite(eu_reg_2022_2554_art_35_1), cite(eu_reg_2022_2554_art_35_1_a), cite(eu_reg_2022_2554_art_35_1_b), cite(eu_reg_2022_2554_art_35_1_c), cite(eu_reg_2022_2554_art_35_1_d)]].
test(powers_not_planning_not_completed) :-
    powers_answers(designated_not_planning_subcontracting, Answers),
    Answers == [powers([request_information_and_documentation, conduct_general_investigations_and_inspections, issue_recommendations]) - [cite(eu_reg_2022_2554_art_35_1), cite(eu_reg_2022_2554_art_35_1_a), cite(eu_reg_2022_2554_art_35_1_b), cite(eu_reg_2022_2554_art_35_1_d)]].
test(oversight_plan_window_before_start) :-
    window_answers(oversight_plan_window_day_before_start, Answers),
    Answers == [window_not_yet_open(date(2025, 3, 25)) - [cite(eu_reg_2022_2554_art_33_4)]].
test(oversight_plan_window_day_after) :-
    window_answers(oversight_plan_window_day_after, Answers),
    Answers == [window_closed(date(2025, 3, 25)) - [cite(eu_reg_2022_2554_art_33_4)]].
test(recommendation_window_last_day) :-
    window_answers(recommendation_window_last_day, Answers),
    Answers == [window_open(date(2025, 2, 14)) - [cite(eu_reg_2022_2554_art_35_3)]].
test(recommendation_window_day_after) :-
    window_answers(recommendation_window_day_after, Answers),
    Answers == [window_closed(date(2025, 2, 14)) - [cite(eu_reg_2022_2554_art_35_3)]].
test(penalty_first_day) :-
    penalty_answers(penalty_first_day, Answers),
    Answers == [penalty_decision_required - [cite(eu_reg_2022_2554_art_35_6)]].
test(penalty_day_before_first_day) :-
    penalty_answers(penalty_day_before_first_day, Answers),
    Answers == [penalty_waiting_period_running(date(2025, 2, 1)) - [cite(eu_reg_2022_2554_art_35_6)]].
test(penalty_recommendation) :-
    penalty_answers(penalty_recommendation_measure, Answers),
    Answers == [no_penalty_ground_recommendation - [cite(eu_reg_2022_2554_art_35_6)]].
test(penalty_full_compliance) :-
    penalty_answers(penalty_full_compliance, Answers),
    Answers == [no_penalty_ground_full_compliance - [cite(eu_reg_2022_2554_art_35_6)]].
test(limits_august_month_end) :-
    limits_answers(limits_august_month_end, Answers),
    Answers == [penalty_limits(amount(5, 183), date(2026, 2, 28)) - [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]].
test(limits_leap_february) :-
    limits_answers(limits_leap_february, Answers),
    Answers == [penalty_limits(amount(1000, 1), date(2028, 2, 29)) - [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]].
test(limits_zero_turnover) :-
    limits_answers(limits_zero_turnover, Answers),
    Answers == [penalty_limits(amount(0, 1), date(2025, 7, 15)) - [cite(eu_reg_2022_2554_art_35_7), cite(eu_reg_2022_2554_art_35_8)]].
test(limits_days_unstated) :-
    limits_answers(limits_days_unstated, Answers),
    Answers == [indeterminate([preceding_business_year_length_in_days]) - []].
test(measure_agreement_required) :-
    measure_answers(designated_planning_subcontracting, Answers),
    Answers == [lead_overseer_agreement_required - [cite(eu_reg_2022_2554_art_33_5)]].
test(measure_no_condition) :-
    measure_answers(designated_not_planning_subcontracting, Answers),
    Answers == [no_article_33_5_condition - [cite(eu_reg_2022_2554_art_33_5)]].
test(designation_unstated_in_every_query) :-
    duties_answers(designation_unstated, Duties),
    powers_answers(designation_unstated, Powers),
    window_answers(designation_unstated, Windows),
    penalty_answers(designation_unstated, Penalties),
    limits_answers(designation_unstated, Limits),
    measure_answers(designation_unstated, Measures),
    Expected = [indeterminate([provider_designated_as_critical]) - []],
    Duties == Expected,
    Powers == Expected,
    Windows == Expected,
    Penalties == Expected,
    Limits == Expected,
    Measures == Expected.
test(input_problems_in_every_query) :-
    Expected = [input_problems([duplicate_key(oversight_activities_completed), wrong_type(penalty_decision_notified_on), wrong_type(preceding_business_year_length_in_days), unknown_key(foreign_key_not_in_contract)]) - []],
    duties_answers(input_problems_profile, Duties),
    powers_answers(input_problems_profile, Powers),
    window_answers(input_problems_profile, Windows),
    penalty_answers(input_problems_profile, Penalties),
    limits_answers(input_problems_profile, Limits),
    measure_answers(input_problems_profile, Measures),
    Duties == Expected,
    Powers == Expected,
    Windows == Expected,
    Penalties == Expected,
    Limits == Expected,
    Measures == Expected.
test(facade_one_status) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    findall(Status, dora_ctpp_oversight_status(Profile, Status), Statuses),
    Statuses == [required].
test(the_verdict_carries_a_citation) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    decide_dora_ctpp_oversight(Profile, dora_ctpp_oversight_verdict(required, [_FirstCitation|_OtherCitations])).
test(checklist_rows_out) :-
    dora_ctpp_oversight_profile_for(designated_not_planning_subcontracting, Profile),
    findall(Items, dora_ctpp_oversight_checklist(Profile, Items), Answers),
    Answers == [[item(designation, met, cite(eu_reg_2022_2554_art_35_5)), item(transmit_subcontracting_information_to_lead_overseer, unmet(no_planned_further_subcontracting_arrangement), cite(eu_reg_2022_2554_art_35_1_d)), item(cooperate_in_good_faith_with_lead_overseer, met, cite(eu_reg_2022_2554_art_35_5))]].

cp_test_names([duties_planning, duties_not_planning, duties_not_designated, powers_all, powers_one_point_four_fact_false, powers_not_planning_not_completed, oversight_plan_window_before_start, oversight_plan_window_day_after, recommendation_window_last_day, recommendation_window_day_after, penalty_first_day, penalty_day_before_first_day, penalty_recommendation, penalty_full_compliance, limits_august_month_end, limits_leap_february, limits_zero_turnover, limits_days_unstated, measure_agreement_required, measure_no_condition, designation_unstated_in_every_query, input_problems_in_every_query, facade_one_status, the_verdict_carries_a_citation, checklist_rows_out]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
