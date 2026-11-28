% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_oversight_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_oversight_dora_ctpp_oversight, [ctpp_oversight_duties_required/3, ctpp_lead_overseer_powers/3, ctpp_response_window_status/3, ctpp_periodic_penalty_payment_status/3, ctpp_periodic_penalty_payment_limits/3, ctpp_competent_authority_measure_condition/3, dora_ctpp_oversight_status/2, dora_ctpp_oversight_status_values/1]).
:- use_module(m__eu_dora_ctpp_oversight_fixtures, [dora_ctpp_oversight_profile_for/2]).
:- use_module(m__eu_dora_ctpp_oversight_kernel, [dora_ctpp_oversight_input_problems/2]).

test(status_required_bound) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    dora_ctpp_oversight_status(Profile, required).
test(status_not_applicable_bound) :-
    dora_ctpp_oversight_profile_for(not_designated, Profile),
    dora_ctpp_oversight_status(Profile, not_applicable).
test(status_indeterminate_bound) :-
    dora_ctpp_oversight_profile_for(designation_unstated, Profile),
    dora_ctpp_oversight_status(Profile, indeterminate).
test(status_input_problems_bound) :-
    dora_ctpp_oversight_profile_for(input_problems_profile, Profile),
    dora_ctpp_oversight_status(Profile, input_problems).
test(duties_bound) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    ctpp_oversight_duties_required(Profile, required([transmit_subcontracting_information_to_lead_overseer, cooperate_in_good_faith_with_lead_overseer]), [cite(eu_reg_2022_2554_art_35_1_d), cite(eu_reg_2022_2554_art_35_5)]).
test(powers_bound) :-
    dora_ctpp_oversight_profile_for(designated_not_planning_subcontracting, Profile),
    ctpp_lead_overseer_powers(Profile, powers([request_information_and_documentation, conduct_general_investigations_and_inspections, issue_recommendations]), _).
test(window_bound_open) :-
    dora_ctpp_oversight_profile_for(oversight_plan_window_last_day, Profile),
    ctpp_response_window_status(Profile, window_open(date(2025, 3, 25)), [cite(eu_reg_2022_2554_art_33_4)]).
test(penalty_bound) :-
    dora_ctpp_oversight_profile_for(penalty_first_day, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_decision_required, [cite(eu_reg_2022_2554_art_35_6)]).
test(limits_bound) :-
    dora_ctpp_oversight_profile_for(limits_august_month_end, Profile),
    ctpp_periodic_penalty_payment_limits(Profile, penalty_limits(amount(5, 183), date(2026, 2, 28)), _).
test(measure_bound) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    ctpp_competent_authority_measure_condition(Profile, lead_overseer_agreement_required, [cite(eu_reg_2022_2554_art_33_5)]).
test(unbound_key_is_reported_as_that_variable) :-
    dora_ctpp_oversight_input_problems([attribute(Key, 1)], Problems),
    Problems = [unknown_key(Found)],
    Found == Key.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_ctpp_oversight_input_problems([attribute(FirstKey, 1), attribute(SecondKey, 2)], Problems),
    Problems = [unknown_key(FoundFirst), unknown_key(FoundSecond)],
    FoundFirst == FirstKey,
    FoundSecond == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_ctpp_oversight_input_problems([attribute(Key, 1), attribute(Key, 2)], Problems),
    Problems = [unknown_key(Found)],
    Found == Key.
test(integer_and_float_keys_are_two_keys) :-
    dora_ctpp_oversight_input_problems([attribute(7, a), attribute(7.0, b)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(compound_key_is_unknown) :-
    dora_ctpp_oversight_input_problems([attribute(foo(bar), true)], [unknown_key(foo(bar))]).
test(unknown_key_with_unbound_value_is_only_unknown) :-
    dora_ctpp_oversight_input_problems([attribute(foreign_key, _)], Problems),
    Problems == [unknown_key(foreign_key)].
test(unsure_crisp_value_is_wrong_type) :-
    dora_ctpp_oversight_input_problems([attribute(provider_designated_as_critical, unsure)], [wrong_type(provider_designated_as_critical)]).
test(float_turnover_is_wrong_type) :-
    dora_ctpp_oversight_input_problems([attribute(preceding_business_year_worldwide_turnover, 1000.0)], [wrong_type(preceding_business_year_worldwide_turnover)]).
test(negative_turnover_is_wrong_type) :-
    dora_ctpp_oversight_input_problems([attribute(preceding_business_year_worldwide_turnover, -1)], [wrong_type(preceding_business_year_worldwide_turnover)]).
test(float_year_in_date_is_wrong_type) :-
    dora_ctpp_oversight_input_problems([attribute(assessment_date, date(2025.0, 1, 1))], [wrong_type(assessment_date)]).
test(february_29_outside_leap_year_is_wrong_type) :-
    dora_ctpp_oversight_input_problems([attribute(measure_notification_received_on, date(2023, 2, 29))], [wrong_type(measure_notification_received_on)]).
test(february_29_in_leap_year_is_valid) :-
    dora_ctpp_oversight_input_problems([attribute(measure_notification_received_on, date(2024, 2, 29))], []).
test(date_with_unbound_part_is_wrong_type) :-
    dora_ctpp_oversight_input_problems([attribute(assessment_date, date(2025, _, 1))], [wrong_type(assessment_date)]).
test(enumeration_outside_its_atoms_is_wrong_type) :-
    dora_ctpp_oversight_input_problems([attribute(measure_compliance, some)], [wrong_type(measure_compliance)]).
test(duplicate_with_different_values_is_only_duplicate) :-
    dora_ctpp_oversight_input_problems([attribute(measure_power, inspection), attribute(measure_power, nonsense)], [duplicate_key(measure_power)]).
test(problems_follow_contract_order_then_unknown_keys) :-
    dora_ctpp_oversight_input_problems([attribute(foo, 1), attribute(assessment_date, x), attribute(provider_designated_as_critical, maybe)], Problems),
    Problems == [wrong_type(provider_designated_as_critical), wrong_type(assessment_date), unknown_key(foo)].
test(non_attribute_element_is_not_a_profile) :-
    dora_ctpp_oversight_input_problems([attribute(provider_designated_as_critical, true), pair(foo, 1)], [wrong_type(profile)]).
test(partial_list_is_not_a_profile) :-
    dora_ctpp_oversight_input_problems([attribute(provider_designated_as_critical, true)|_], [wrong_type(profile)]).
test(atom_profile_is_not_a_profile) :-
    dora_ctpp_oversight_input_problems(profile, [wrong_type(profile)]).
test(unread_bad_key_still_refuses_every_query) :-
    Profile = [attribute(provider_designated_as_critical, true), attribute(provider_plans_further_subcontracting_arrangement, true), attribute(preceding_business_year_worldwide_turnover, 1.5)],
    ctpp_oversight_duties_required(Profile, input_problems([wrong_type(preceding_business_year_worldwide_turnover)]), []),
    ctpp_competent_authority_measure_condition(Profile, input_problems([wrong_type(preceding_business_year_worldwide_turnover)]), []).
test(other_start_key_is_not_a_problem) :-
    dora_ctpp_oversight_profile_for(recommendation_window_last_day, Profile),
    dora_ctpp_oversight_input_problems(Profile, []).

test(every_other_bound_status_is_rejected, fail) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    dora_ctpp_oversight_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, required),
    dora_ctpp_oversight_status(Profile, Other).
test(window_bound_wrong_state_rejected, fail) :-
    dora_ctpp_oversight_profile_for(oversight_plan_window_last_day, Profile),
    ctpp_response_window_status(Profile, window_closed(_), _).

cp_test_names([status_required_bound, status_not_applicable_bound, status_indeterminate_bound, status_input_problems_bound, duties_bound, powers_bound, window_bound_open, penalty_bound, limits_bound, measure_bound, unbound_key_is_reported_as_that_variable, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, integer_and_float_keys_are_two_keys, compound_key_is_unknown, unknown_key_with_unbound_value_is_only_unknown, unsure_crisp_value_is_wrong_type, float_turnover_is_wrong_type, negative_turnover_is_wrong_type, float_year_in_date_is_wrong_type, february_29_outside_leap_year_is_wrong_type, february_29_in_leap_year_is_valid, date_with_unbound_part_is_wrong_type, enumeration_outside_its_atoms_is_wrong_type, duplicate_with_different_values_is_only_duplicate, problems_follow_contract_order_then_unknown_keys, non_attribute_element_is_not_a_profile, partial_list_is_not_a_profile, atom_profile_is_not_a_profile, unread_bad_key_still_refuses_every_query, other_start_key_is_not_a_problem]).
cp_test_fail_names([every_other_bound_status_is_rejected, window_bound_wrong_state_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
