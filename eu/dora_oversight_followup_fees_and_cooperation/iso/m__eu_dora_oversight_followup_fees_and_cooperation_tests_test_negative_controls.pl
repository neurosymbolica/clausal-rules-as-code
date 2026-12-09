% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_dora_oversight_followup_fees_and_cooperation, [dora_oversight_followup_fees_and_cooperation_status/2, dora_oversight_followup_fees_and_cooperation_status_values/1, ctpp_recommendation_response_status/3, recommendation_follow_up_duties_required/3, suspension_or_termination_decision_status/3, ctpp_annual_oversight_fee/3, ict_provider_opt_in_fee/3, ctpp_applicable_turnover_basis/3, ctpp_turnover_in_euro/3, ctpp_oversight_fee_payment_status/3]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_fixtures, [dora_oversight_followup_fees_and_cooperation_profile_for/2]).

the_status_table_has_a_near_miss_atom :-
    dora_oversight_followup_fees_and_cooperation_status_values(StatusValues),
    StatusValues = [_, _|_].

test(the_status_table_has_two_statuses_or_more) :-
    the_status_table_has_a_near_miss_atom.
test(designation_false_is_not_designated) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(provider_not_designated, Profile),
    ctpp_applicable_turnover_basis(Profile, not_designated_as_critical, _).
test(response_on_last_day_is_in_time) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_on_last_day, Profile),
    ctpp_recommendation_response_status(Profile, intention_to_follow_notified_in_time(date(2025, 3, 11)), _).
test(response_a_day_late_is_a_ground) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_one_day_late, Profile),
    ctpp_recommendation_response_status(Profile, public_disclosure_ground(no_timely_notification, date(2025, 3, 11)), _).
test(no_response_on_last_day_is_running) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_none_on_last_day, Profile),
    ctpp_recommendation_response_status(Profile, response_period_running(date(2025, 3, 11)), _).
test(sufficient_explanation_is_in_time) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_explanation_sufficient, Profile),
    ctpp_recommendation_response_status(Profile, reasoned_explanation_given_in_time(date(2025, 3, 11)), _).
test(insufficient_explanation_is_its_own_ground) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_explanation_insufficient, Profile),
    ctpp_recommendation_response_status(Profile, public_disclosure_ground(explanation_not_deemed_sufficient, date(2025, 3, 11)), _).
test(leap_year_last_day_is_the_first_of_march) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_leap_year_on_last_day, Profile),
    ctpp_recommendation_response_status(Profile, intention_to_follow_notified_in_time(date(2024, 3, 1)), _).
test(no_recommendations_is_its_own_answer) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_thirtieth_of_april, Profile),
    ctpp_recommendation_response_status(Profile, no_recommendations_issued, _).
test(finding_adds_the_notification_duty) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(duties_with_finding_and_no_decision, Profile),
    recommendation_follow_up_duties_required(Profile, required(Duties), _),
    member(competent_authority_notify_possibility_of_decision, Duties).
test(suspension_adds_cooperation) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(duties_with_suspension, Profile),
    recommendation_follow_up_duties_required(Profile, required(Duties), _),
    member(provider_cooperate_fully_with_impacted_financial_entities, Duties).
test(termination_adds_termination) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(duties_with_termination, Profile),
    recommendation_follow_up_duties_required(Profile, required(Duties), _),
    member(financial_entity_terminate_contractual_arrangements, Duties).
test(waiting_on_the_last_day) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(decision_waiting_on_last_day, Profile),
    suspension_or_termination_decision_status(Profile, decision_waiting_period_running(date(2025, 3, 11)), _).
test(decision_available_without_arrangements) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(decision_available_day_after, Profile),
    suspension_or_termination_decision_status(Profile, suspension_or_termination_decision_available, _).
test(arrangements_in_place_address_risks) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(decision_arrangements_in_place, Profile),
    suspension_or_termination_decision_status(Profile, contractual_arrangements_address_risks, _).
test(notification_first_without_notice) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(decision_notification_required_first, Profile),
    suspension_or_termination_decision_status(Profile, notification_of_possible_decision_required_first, _).
test(no_finding_is_no_decision_ground) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(duties_without_finding, Profile),
    suspension_or_termination_decision_status(Profile, no_decision_ground, _).
test(product_at_the_floor_is_the_floor) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(annual_fee_product_at_floor, Profile),
    ctpp_annual_oversight_fee(Profile, annual_oversight_fee(amount(5000000, 1)), _).
test(one_cent_above_is_its_own_amount) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(annual_fee_product_one_cent_above_floor, Profile),
    ctpp_annual_oversight_fee(Profile, annual_oversight_fee(amount(5000001, 1)), _).
test(quotient_below_the_floor_is_the_floor) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(annual_fee_quotient_below_floor, Profile),
    ctpp_annual_oversight_fee(Profile, annual_oversight_fee(amount(5000000, 1)), _).
test(first_list_provider_pays_an_equal_share) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(first_published_list_equal_share, Profile),
    ctpp_annual_oversight_fee(Profile, first_published_list_fee(amount(200000000, 3)), _).
test(designation_on_the_last_day_of_a_leap_year_is_one_day) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(first_year_from_thirty_first_of_december_2024, Profile),
    ctpp_annual_oversight_fee(Profile, first_year_of_designation_fee(amount(500, 549)), _).
test(a_request_costs_the_fixed_fee) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(opt_in_requested, Profile),
    ict_provider_opt_in_fee(Profile, opt_in_fee(amount(5000000, 1)), _).
test(no_request_is_no_opt_in_fee) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(opt_in_not_requested, Profile),
    ict_provider_opt_in_fee(Profile, no_opt_in_fee, _).
test(both_figures_give_union_revenues) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(turnover_basis_both_figures, Profile),
    ctpp_applicable_turnover_basis(Profile, union_revenues_from_listed_services_to_financial_entities, _).
test(entity_figures_only_give_worldwide_listed_services) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(turnover_basis_financial_entity_figures_only, Profile),
    ctpp_applicable_turnover_basis(Profile, worldwide_turnover_from_listed_services, _).
test(neither_figure_gives_worldwide_any_clients) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(turnover_basis_neither_figure, Profile),
    ctpp_applicable_turnover_basis(Profile, worldwide_turnover_any_clients, _).
test(revenue_is_converted_exactly) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(turnover_converted_exactly, Profile),
    ctpp_turnover_in_euro(Profile, turnover_in_euro(amount(1028800, 9)), _).
test(zero_revenue_is_nothing) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(turnover_zero_revenue, Profile),
    ctpp_turnover_in_euro(Profile, turnover_in_euro(amount(0, 1)), _).
test(payment_on_the_thirtieth_of_april_is_in_time) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_thirtieth_of_april, Profile),
    ctpp_oversight_fee_payment_status(Profile, paid_in_time(date(2025, 4, 30)), _).
test(payment_on_the_first_of_may_is_late) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_first_of_may, Profile),
    ctpp_oversight_fee_payment_status(Profile, paid_late(date(2025, 4, 30)), _).
test(unpaid_on_the_year_end_is_due) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_unpaid_on_last_day_of_year, Profile),
    ctpp_oversight_fee_payment_status(Profile, payment_due_by(date(2025, 12, 31)), _).
test(unpaid_after_the_year_end_is_overdue) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_unpaid_after_year_end, Profile),
    ctpp_oversight_fee_payment_status(Profile, payment_overdue(date(2025, 12, 31)), _).
test(fee_year_1900_is_judged) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_fee_year_1900_accepted, Profile),
    ctpp_oversight_fee_payment_status(Profile, paid_in_time(date(1900, 4, 30)), _).
test(fee_year_2200_is_rejected) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_fee_year_2200_rejected, Profile),
    ctpp_oversight_fee_payment_status(Profile, input_problems([wrong_type(fee_year)]), []).
test(facade_in_time_is_compliant) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_thirtieth_of_april, Profile),
    dora_oversight_followup_fees_and_cooperation_status(Profile, compliant).

test(designated_provider_is_not_answered_not_designated, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(turnover_basis_both_figures, Profile),
    ctpp_applicable_turnover_basis(Profile, not_designated_as_critical, _).
test(response_a_day_late_is_not_in_time, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_one_day_late, Profile),
    ctpp_recommendation_response_status(Profile, intention_to_follow_notified_in_time(_), _).
test(response_on_last_day_is_no_ground, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_on_last_day, Profile),
    ctpp_recommendation_response_status(Profile, public_disclosure_ground(_, _), _).
test(no_response_a_day_after_is_not_running, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_none_one_day_after, Profile),
    ctpp_recommendation_response_status(Profile, response_period_running(_), _).
test(insufficient_explanation_is_not_in_time, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_explanation_insufficient, Profile),
    ctpp_recommendation_response_status(Profile, reasoned_explanation_given_in_time(_), _).
test(leap_year_second_of_march_is_late, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_leap_year_one_day_late, Profile),
    ctpp_recommendation_response_status(Profile, intention_to_follow_notified_in_time(_), _).
test(issued_recommendations_are_not_no_recommendations, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_on_last_day, Profile),
    ctpp_recommendation_response_status(Profile, no_recommendations_issued, _).
test(no_finding_has_no_notification_duty, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(duties_without_finding, Profile),
    recommendation_follow_up_duties_required(Profile, required(Duties), _),
    member(competent_authority_notify_possibility_of_decision, Duties).
test(no_decision_has_no_cooperation_duty, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(duties_with_finding_and_no_decision, Profile),
    recommendation_follow_up_duties_required(Profile, required(Duties), _),
    member(provider_cooperate_fully_with_impacted_financial_entities, Duties).
test(termination_alone_has_no_suspension, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(duties_with_termination, Profile),
    recommendation_follow_up_duties_required(Profile, required(Duties), _),
    member(financial_entity_suspend_use_of_service, Duties).
test(the_day_after_is_not_waiting, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(decision_available_day_after, Profile),
    suspension_or_termination_decision_status(Profile, decision_waiting_period_running(_), _).
test(arrangements_in_place_block_the_decision, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(decision_arrangements_in_place, Profile),
    suspension_or_termination_decision_status(Profile, suspension_or_termination_decision_available, _).
test(a_finding_is_a_decision_ground, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(decision_notification_required_first, Profile),
    suspension_or_termination_decision_status(Profile, no_decision_ground, _).
test(one_cent_above_is_not_the_floor, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(annual_fee_product_one_cent_above_floor, Profile),
    ctpp_annual_oversight_fee(Profile, annual_oversight_fee(amount(5000000, 1)), _).
test(quotient_above_the_floor_is_not_the_floor, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(annual_fee_quotient_one_cent_above_floor, Profile),
    ctpp_annual_oversight_fee(Profile, annual_oversight_fee(amount(5000000, 1)), _).
test(later_designation_is_not_a_first_list_fee, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(first_year_from_first_of_july_2025, Profile),
    ctpp_annual_oversight_fee(Profile, first_published_list_fee(_), _).
test(designation_on_the_last_day_is_not_the_full_amount, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(first_year_from_thirty_first_of_december_2024, Profile),
    ctpp_annual_oversight_fee(Profile, first_year_of_designation_fee(amount(1000, 3)), _).
test(no_request_costs_no_fee, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(opt_in_not_requested, Profile),
    ict_provider_opt_in_fee(Profile, opt_in_fee(_), _).
test(union_figures_only_are_not_union_revenues, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(turnover_basis_union_figures_only, Profile),
    ctpp_applicable_turnover_basis(Profile, union_revenues_from_listed_services_to_financial_entities, _).
test(neither_figure_is_not_listed_services, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(turnover_basis_neither_figure, Profile),
    ctpp_applicable_turnover_basis(Profile, worldwide_turnover_from_listed_services, _).
test(converted_revenue_is_not_nothing, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(turnover_converted_exactly, Profile),
    ctpp_turnover_in_euro(Profile, turnover_in_euro(amount(0, 1)), _).
test(payment_on_the_first_of_may_is_not_in_time, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_first_of_may, Profile),
    ctpp_oversight_fee_payment_status(Profile, paid_in_time(_), _).
test(unpaid_after_the_year_end_is_not_due, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_unpaid_after_year_end, Profile),
    ctpp_oversight_fee_payment_status(Profile, payment_due_by(_), _).
test(fee_year_1899_is_not_judged, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_fee_year_1899_rejected, Profile),
    ctpp_oversight_fee_payment_status(Profile, paid_in_time(_), _).
test(fee_year_2199_is_not_rejected, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_fee_year_2199_accepted, Profile),
    ctpp_oversight_fee_payment_status(Profile, input_problems(_), _).
test(facade_late_is_not_compliant, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_first_of_may, Profile),
    dora_oversight_followup_fees_and_cooperation_status(Profile, compliant).
test(facade_baseline_yields_no_other_table_status, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_first_of_may, Profile),
    dora_oversight_followup_fees_and_cooperation_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, non_compliant),
    dora_oversight_followup_fees_and_cooperation_status(Profile, Other).

cp_test_names([the_status_table_has_two_statuses_or_more, designation_false_is_not_designated, response_on_last_day_is_in_time, response_a_day_late_is_a_ground, no_response_on_last_day_is_running, sufficient_explanation_is_in_time, insufficient_explanation_is_its_own_ground, leap_year_last_day_is_the_first_of_march, no_recommendations_is_its_own_answer, finding_adds_the_notification_duty, suspension_adds_cooperation, termination_adds_termination, waiting_on_the_last_day, decision_available_without_arrangements, arrangements_in_place_address_risks, notification_first_without_notice, no_finding_is_no_decision_ground, product_at_the_floor_is_the_floor, one_cent_above_is_its_own_amount, quotient_below_the_floor_is_the_floor, first_list_provider_pays_an_equal_share, designation_on_the_last_day_of_a_leap_year_is_one_day, a_request_costs_the_fixed_fee, no_request_is_no_opt_in_fee, both_figures_give_union_revenues, entity_figures_only_give_worldwide_listed_services, neither_figure_gives_worldwide_any_clients, revenue_is_converted_exactly, zero_revenue_is_nothing, payment_on_the_thirtieth_of_april_is_in_time, payment_on_the_first_of_may_is_late, unpaid_on_the_year_end_is_due, unpaid_after_the_year_end_is_overdue, fee_year_1900_is_judged, fee_year_2200_is_rejected, facade_in_time_is_compliant]).
cp_test_fail_names([designated_provider_is_not_answered_not_designated, response_a_day_late_is_not_in_time, response_on_last_day_is_no_ground, no_response_a_day_after_is_not_running, insufficient_explanation_is_not_in_time, leap_year_second_of_march_is_late, issued_recommendations_are_not_no_recommendations, no_finding_has_no_notification_duty, no_decision_has_no_cooperation_duty, termination_alone_has_no_suspension, the_day_after_is_not_waiting, arrangements_in_place_block_the_decision, a_finding_is_a_decision_ground, one_cent_above_is_not_the_floor, quotient_above_the_floor_is_not_the_floor, later_designation_is_not_a_first_list_fee, designation_on_the_last_day_is_not_the_full_amount, no_request_costs_no_fee, union_figures_only_are_not_union_revenues, neither_figure_is_not_listed_services, converted_revenue_is_not_nothing, payment_on_the_first_of_may_is_not_in_time, unpaid_after_the_year_end_is_not_due, fee_year_1899_is_not_judged, fee_year_2199_is_not_rejected, facade_late_is_not_compliant, facade_baseline_yields_no_other_table_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
