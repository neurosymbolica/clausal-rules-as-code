% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_oversight_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_dora_ctpp_oversight_dora_ctpp_oversight, [ctpp_oversight_duties_required/3, ctpp_lead_overseer_powers/3, ctpp_response_window_status/3, ctpp_periodic_penalty_payment_status/3, ctpp_periodic_penalty_payment_limits/3, ctpp_competent_authority_measure_condition/3, dora_ctpp_oversight_status/2, dora_ctpp_oversight_status_values/1]).
:- use_module(m__eu_dora_ctpp_oversight_fixtures, [dora_ctpp_oversight_profile_for/2]).

control_profile(powers_completed, [attribute(provider_designated_as_critical, true), attribute(oversight_activities_completed, true), attribute(provider_plans_further_subcontracting_arrangement, false)]).
control_profile(powers_not_completed, [attribute(provider_designated_as_critical, true), attribute(oversight_activities_completed, false), attribute(provider_plans_further_subcontracting_arrangement, false)]).
control_profile(penalty_information_request_none, [attribute(provider_designated_as_critical, true), attribute(measure_power, information_request), attribute(measure_compliance, none), attribute(measure_notification_received_on, date(2025, 1, 1)), attribute(assessment_date, date(2025, 6, 1))]).
control_profile(penalty_inspection_partial, [attribute(provider_designated_as_critical, true), attribute(measure_power, inspection), attribute(measure_compliance, partial), attribute(measure_notification_received_on, date(2025, 1, 1)), attribute(assessment_date, date(2025, 2, 1))]).

test(the_status_table_has_a_near_miss_atom) :-
    dora_ctpp_oversight_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_designated_profile_yields_exactly_one_status) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    findall(Status, dora_ctpp_oversight_status(Profile, Status), [required]).
test(designated_provider_has_duties) :-
    dora_ctpp_oversight_profile_for(designated_not_planning_subcontracting, Profile),
    ctpp_oversight_duties_required(Profile, required([cooperate_in_good_faith_with_lead_overseer]), _).
test(undesignated_provider_is_not_designated) :-
    dora_ctpp_oversight_profile_for(not_designated, Profile),
    ctpp_oversight_duties_required(Profile, not_designated_as_critical, _).
test(planning_provider_must_transmit) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    ctpp_oversight_duties_required(Profile, required([transmit_subcontracting_information_to_lead_overseer|_]), _).
test(completed_oversight_allows_remediation_reports) :-
    control_profile(powers_completed, Profile),
    ctpp_lead_overseer_powers(Profile, powers(Powers), _),
    member(request_remediation_reports, Powers).
test(uncompleted_oversight_has_its_powers) :-
    control_profile(powers_not_completed, Profile),
    ctpp_lead_overseer_powers(Profile, powers([request_information_and_documentation, conduct_general_investigations_and_inspections, issue_recommendations]), _).
test(all_point_four_facts_allow_refraining) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    ctpp_lead_overseer_powers(Profile, powers(Powers), _),
    last(Powers, recommend_refraining_from_further_subcontracting).
test(one_false_point_four_fact_still_has_powers) :-
    dora_ctpp_oversight_profile_for(powers_one_point_four_fact_false, Profile),
    ctpp_lead_overseer_powers(Profile, powers(Powers), _),
    last(Powers, issue_recommendations).
test(oversight_plan_window_open_on_last_day) :-
    dora_ctpp_oversight_profile_for(oversight_plan_window_last_day, Profile),
    ctpp_response_window_status(Profile, window_open(date(2025, 3, 25)), _).
test(oversight_plan_window_closed_day_after) :-
    dora_ctpp_oversight_profile_for(oversight_plan_window_day_after, Profile),
    ctpp_response_window_status(Profile, window_closed(date(2025, 3, 25)), _).
test(oversight_plan_window_not_yet_open_before_start) :-
    dora_ctpp_oversight_profile_for(oversight_plan_window_day_before_start, Profile),
    ctpp_response_window_status(Profile, window_not_yet_open(date(2025, 3, 25)), _).
test(recommendation_window_open_on_last_day) :-
    dora_ctpp_oversight_profile_for(recommendation_window_last_day, Profile),
    ctpp_response_window_status(Profile, window_open(date(2025, 2, 14)), [cite(eu_reg_2022_2554_art_35_3)]).
test(recommendation_window_closed_day_after) :-
    dora_ctpp_oversight_profile_for(recommendation_window_day_after, Profile),
    ctpp_response_window_status(Profile, window_closed(date(2025, 2, 14)), _).
test(penalty_required_on_first_day) :-
    dora_ctpp_oversight_profile_for(penalty_first_day, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_decision_required, _).
test(penalty_waiting_day_before_first_day) :-
    dora_ctpp_oversight_profile_for(penalty_day_before_first_day, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_waiting_period_running(date(2025, 2, 1)), _).
test(recommendation_is_no_ground) :-
    dora_ctpp_oversight_profile_for(penalty_recommendation_measure, Profile),
    ctpp_periodic_penalty_payment_status(Profile, no_penalty_ground_recommendation, _).
test(information_request_is_a_ground) :-
    control_profile(penalty_information_request_none, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_decision_required, _).
test(full_compliance_is_no_ground) :-
    dora_ctpp_oversight_profile_for(penalty_full_compliance, Profile),
    ctpp_periodic_penalty_payment_status(Profile, no_penalty_ground_full_compliance, _).
test(partial_compliance_is_a_ground) :-
    control_profile(penalty_inspection_partial, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_decision_required, _).
test(zero_turnover_needs_no_days) :-
    dora_ctpp_oversight_profile_for(limits_zero_turnover, Profile),
    ctpp_periodic_penalty_payment_limits(Profile, penalty_limits(amount(0, 1), date(2025, 7, 15)), _).
test(positive_turnover_without_days_asks_for_days) :-
    dora_ctpp_oversight_profile_for(limits_days_unstated, Profile),
    ctpp_periodic_penalty_payment_limits(Profile, indeterminate([preceding_business_year_length_in_days]), []).
test(leap_february_clamp) :-
    dora_ctpp_oversight_profile_for(limits_leap_february, Profile),
    ctpp_periodic_penalty_payment_limits(Profile, penalty_limits(_, date(2028, 2, 29)), _).
test(adopted_plan_requires_agreement) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    ctpp_competent_authority_measure_condition(Profile, lead_overseer_agreement_required, _).
test(unadopted_plan_sets_no_condition) :-
    dora_ctpp_oversight_profile_for(designated_not_planning_subcontracting, Profile),
    ctpp_competent_authority_measure_condition(Profile, no_article_33_5_condition, _).
test(malformed_profile_is_refused) :-
    dora_ctpp_oversight_profile_for(input_problems_profile, Profile),
    ctpp_oversight_duties_required(Profile, input_problems([_|_]), []).
test(corrected_profile_is_judged) :-
    dora_ctpp_oversight_profile_for(input_corrected_profile, Profile),
    ctpp_oversight_duties_required(Profile, required([cooperate_in_good_faith_with_lead_overseer]), _).

test(the_designated_profile_yields_no_other_table_status, fail) :-
    dora_ctpp_oversight_profile_for(designated_planning_subcontracting, Profile),
    dora_ctpp_oversight_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, required),
    dora_ctpp_oversight_status(Profile, Other).
test(undesignated_provider_has_no_duties, fail) :-
    dora_ctpp_oversight_profile_for(not_designated, Profile),
    ctpp_oversight_duties_required(Profile, required(_), _).
test(non_planning_provider_need_not_transmit, fail) :-
    dora_ctpp_oversight_profile_for(designated_not_planning_subcontracting, Profile),
    ctpp_oversight_duties_required(Profile, required([transmit_subcontracting_information_to_lead_overseer|_]), _).
test(uncompleted_oversight_bars_remediation_reports, fail) :-
    control_profile(powers_not_completed, Profile),
    ctpp_lead_overseer_powers(Profile, powers(Powers), _),
    member(request_remediation_reports, Powers).
test(one_false_point_four_fact_bars_refraining, fail) :-
    dora_ctpp_oversight_profile_for(powers_one_point_four_fact_false, Profile),
    ctpp_lead_overseer_powers(Profile, powers(Powers), _),
    member(recommend_refraining_from_further_subcontracting, Powers).
test(oversight_plan_window_not_open_day_after, fail) :-
    dora_ctpp_oversight_profile_for(oversight_plan_window_day_after, Profile),
    ctpp_response_window_status(Profile, window_open(_), _).
test(oversight_plan_window_not_open_before_start, fail) :-
    dora_ctpp_oversight_profile_for(oversight_plan_window_day_before_start, Profile),
    ctpp_response_window_status(Profile, window_open(_), _).
test(recommendation_window_not_open_day_after, fail) :-
    dora_ctpp_oversight_profile_for(recommendation_window_day_after, Profile),
    ctpp_response_window_status(Profile, window_open(_), _).
test(penalty_not_required_day_before_first_day, fail) :-
    dora_ctpp_oversight_profile_for(penalty_day_before_first_day, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_decision_required, _).
test(recommendation_never_requires_a_decision, fail) :-
    dora_ctpp_oversight_profile_for(penalty_recommendation_measure, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_decision_required, _).
test(full_compliance_never_requires_a_decision, fail) :-
    dora_ctpp_oversight_profile_for(penalty_full_compliance, Profile),
    ctpp_periodic_penalty_payment_status(Profile, penalty_decision_required, _).
test(zero_turnover_is_not_indeterminate, fail) :-
    dora_ctpp_oversight_profile_for(limits_zero_turnover, Profile),
    ctpp_periodic_penalty_payment_limits(Profile, indeterminate(_), _).
test(positive_turnover_without_days_gives_no_limits, fail) :-
    dora_ctpp_oversight_profile_for(limits_days_unstated, Profile),
    ctpp_periodic_penalty_payment_limits(Profile, penalty_limits(_, _), _).
test(common_february_clamp_is_not_the_29th, fail) :-
    dora_ctpp_oversight_profile_for(limits_august_month_end, Profile),
    ctpp_periodic_penalty_payment_limits(Profile, penalty_limits(_, date(2026, 2, 29)), _).
test(unadopted_plan_requires_no_agreement, fail) :-
    dora_ctpp_oversight_profile_for(designated_not_planning_subcontracting, Profile),
    ctpp_competent_authority_measure_condition(Profile, lead_overseer_agreement_required, _).
test(corrected_profile_is_not_refused, fail) :-
    dora_ctpp_oversight_profile_for(input_corrected_profile, Profile),
    ctpp_oversight_duties_required(Profile, input_problems(_), _).

cp_test_names([the_status_table_has_a_near_miss_atom, the_designated_profile_yields_exactly_one_status, designated_provider_has_duties, undesignated_provider_is_not_designated, planning_provider_must_transmit, completed_oversight_allows_remediation_reports, uncompleted_oversight_has_its_powers, all_point_four_facts_allow_refraining, one_false_point_four_fact_still_has_powers, oversight_plan_window_open_on_last_day, oversight_plan_window_closed_day_after, oversight_plan_window_not_yet_open_before_start, recommendation_window_open_on_last_day, recommendation_window_closed_day_after, penalty_required_on_first_day, penalty_waiting_day_before_first_day, recommendation_is_no_ground, information_request_is_a_ground, full_compliance_is_no_ground, partial_compliance_is_a_ground, zero_turnover_needs_no_days, positive_turnover_without_days_asks_for_days, leap_february_clamp, adopted_plan_requires_agreement, unadopted_plan_sets_no_condition, malformed_profile_is_refused, corrected_profile_is_judged]).
cp_test_fail_names([the_designated_profile_yields_no_other_table_status, undesignated_provider_has_no_duties, non_planning_provider_need_not_transmit, uncompleted_oversight_bars_remediation_reports, one_false_point_four_fact_bars_refraining, oversight_plan_window_not_open_day_after, oversight_plan_window_not_open_before_start, recommendation_window_not_open_day_after, penalty_not_required_day_before_first_day, recommendation_never_requires_a_decision, full_compliance_never_requires_a_decision, zero_turnover_is_not_indeterminate, positive_turnover_without_days_gives_no_limits, common_february_clamp_is_not_the_29th, unadopted_plan_requires_no_agreement, corrected_profile_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
