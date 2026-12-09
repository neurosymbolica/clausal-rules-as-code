% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_dora_oversight_followup_fees_and_cooperation, [dora_oversight_followup_fees_and_cooperation_status/2, dora_oversight_followup_fees_and_cooperation_status_values/1, ctpp_recommendation_response_status/3, recommendation_follow_up_duties_required/3, suspension_or_termination_decision_status/3, ctpp_annual_oversight_fee/3, ict_provider_opt_in_fee/3, ctpp_applicable_turnover_basis/3, ctpp_turnover_in_euro/3, ctpp_oversight_fee_payment_status/3]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_fixtures, [dora_oversight_followup_fees_and_cooperation_profile_for/2]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_kernel, [dora_oversight_followup_fees_and_cooperation_input_problems/2]).

test(compliant_holds_when_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_thirtieth_of_april, Profile),
    dora_oversight_followup_fees_and_cooperation_status(Profile, compliant).
test(non_compliant_holds_when_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_first_of_may, Profile),
    dora_oversight_followup_fees_and_cooperation_status(Profile, non_compliant).
test(undetermined_holds_when_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(provider_designation_unstated, Profile),
    dora_oversight_followup_fees_and_cooperation_status(Profile, compliance_undetermined).
test(not_designated_holds_when_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(provider_not_designated, Profile),
    dora_oversight_followup_fees_and_cooperation_status(Profile, not_designated_as_critical).
test(input_rejected_holds_when_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_fee_year_1899_rejected, Profile),
    dora_oversight_followup_fees_and_cooperation_status(Profile, input_rejected).
test(response_result_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_on_last_day, Profile),
    ctpp_recommendation_response_status(Profile, intention_to_follow_notified_in_time(date(2025, 3, 11)), _).
test(duties_result_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(duties_without_finding, Profile),
    recommendation_follow_up_duties_required(Profile, required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account]), _).
test(decision_result_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(decision_available_day_after, Profile),
    suspension_or_termination_decision_status(Profile, suspension_or_termination_decision_available, _).
test(fee_result_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(annual_fee_product_at_floor, Profile),
    ctpp_annual_oversight_fee(Profile, annual_oversight_fee(amount(5000000, 1)), _).
test(opt_in_result_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(opt_in_requested, Profile),
    ict_provider_opt_in_fee(Profile, opt_in_fee(amount(5000000, 1)), [cite(eu_reg_2024_1505_art_4_3)]).
test(basis_result_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(turnover_basis_union_figures_only, Profile),
    ctpp_applicable_turnover_basis(Profile, union_turnover_from_listed_services_any_clients, _).
test(euro_result_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(turnover_converted_exactly, Profile),
    ctpp_turnover_in_euro(Profile, turnover_in_euro(amount(1028800, 9)), [cite(eu_reg_2024_1505_art_2_4)]).
test(payment_result_bound) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_unpaid_after_year_end, Profile),
    ctpp_oversight_fee_payment_status(Profile, payment_overdue(date(2025, 12, 31)), _).
test(status_result_carries_no_citation) :-
    ctpp_oversight_fee_payment_status([attribute(provider_designated_as_critical, true)], indeterminate([fee_year]), []).
test(an_empty_profile_has_no_problem) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([], Problems),
    Problems == [].
test(a_list_holding_a_non_attribute_is_not_a_profile) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_paid, true), oops], Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_a_profile) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_paid, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(an_atom_is_not_a_profile) :-
    dora_oversight_followup_fees_and_cooperation_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(a_float_fee_year_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, 2025.0)], Problems),
    Problems == [wrong_type(fee_year)].
test(a_fee_year_of_1899_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, 1899)], Problems),
    Problems == [wrong_type(fee_year)].
test(fee_years_1900_and_2199_are_accepted) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, 1900)], FirstProblems),
    FirstProblems == [],
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, 2199)], LastProblems),
    LastProblems == [].
test(an_atom_fee_year_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, twenty)], Problems),
    Problems == [wrong_type(fee_year)].
test(a_negative_integer_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(overall_annual_costs_estimated, -5)], Problems),
    Problems == [wrong_type(overall_annual_costs_estimated)].
test(a_float_one_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(reporting_currency_minor_units_per_unit, 1.0)], Problems),
    Problems == [wrong_type(reporting_currency_minor_units_per_unit)].
test(a_zero_count_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(first_list_number_of_designated_providers, 0)], Problems),
    Problems == [wrong_type(first_list_number_of_designated_providers)].
test(a_zero_revenue_is_no_problem) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(revenue_in_reporting_currency_minor_units, 0)], Problems),
    Problems == [].
test(unsure_is_wrong_type_for_a_crisp_key) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(provider_designated_as_critical, unsure)], Problems),
    Problems == [wrong_type(provider_designated_as_critical)].
test(a_string_is_wrong_type_for_a_crisp_key) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_paid, "true")], Problems),
    Problems == [wrong_type(fee_paid)].
test(an_unknown_response_value_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(provider_response, silence)], Problems),
    Problems == [wrong_type(provider_response)].
test(the_twenty_ninth_of_february_2024_is_a_date) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(designation_date, date(2024, 2, 29))], Problems),
    Problems == [].
test(the_twenty_ninth_of_february_1900_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(designation_date, date(1900, 2, 29))], Problems),
    Problems == [wrong_type(designation_date)].
test(the_thirty_first_of_april_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_paid_on, date(2025, 4, 31))], Problems),
    Problems == [wrong_type(fee_paid_on)].
test(a_date_in_2200_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(assessment_date, date(2200, 1, 1))], Problems),
    Problems == [wrong_type(assessment_date)].
test(a_date_with_an_unbound_part_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(assessment_date, date(2025, _, 1))], Problems),
    Problems == [wrong_type(assessment_date)].
test(an_atom_date_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(recommendations_received_on, tomorrow)], Problems),
    Problems == [wrong_type(recommendations_received_on)].
test(an_unbound_contract_value_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_paid, _)], Problems),
    Problems == [wrong_type(fee_paid)].
test(an_unknown_key_with_an_unbound_value_is_only_unknown) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(colour, _)], Problems),
    Problems == [unknown_key(colour)].
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(FirstKey, 1), attribute(SecondKey, 2)], Problems),
    Problems = [unknown_key(FirstReported), unknown_key(SecondReported)],
    FirstReported == FirstKey,
    SecondReported == SecondKey.
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(SameKey, 1), attribute(SameKey, 2)], Problems),
    Problems = [unknown_key(Reported)],
    Reported == SameKey.
test(seven_and_seven_point_zero_are_two_keys) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(7, a), attribute(7.0, b), attribute(7, c)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(a_repeated_unknown_key_is_named_once) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(colour, red), attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour)].
test(a_duplicate_with_equal_values_is_a_duplicate) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_paid, true), attribute(fee_paid, true)], Problems),
    Problems == [duplicate_key(fee_paid)].
test(problems_follow_contract_order_then_unknown_keys) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(zebra, 1), attribute(assessment_date, bad), attribute(provider_designated_as_critical, maybe), attribute(fee_year, 3), attribute(fee_year, 4)], Problems),
    Problems == [wrong_type(provider_designated_as_critical), duplicate_key(fee_year), wrong_type(assessment_date), unknown_key(zebra)].
test(the_input_check_answers_once) :-
    findall(Problems, dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, 5), attribute(colour, red)], Problems), AllProblems),
    AllProblems == [[wrong_type(fee_year), unknown_key(colour)]].
test(every_query_rejects_a_fee_year_of_2200_alike) :-
    Profile = [attribute(provider_designated_as_critical, true), attribute(fee_year, 2200)],
    ctpp_recommendation_response_status(Profile, ResponseResult, ResponseCitations),
    ResponseResult == input_problems([wrong_type(fee_year)]),
    ResponseCitations == [],
    ict_provider_opt_in_fee(Profile, OptInResult, OptInCitations),
    OptInResult == input_problems([wrong_type(fee_year)]),
    OptInCitations == [],
    ctpp_oversight_fee_payment_status(Profile, PaymentResult, PaymentCitations),
    PaymentResult == input_problems([wrong_type(fee_year)]),
    PaymentCitations == [].

test(compliant_profile_is_not_non_compliant, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_thirtieth_of_april, Profile),
    dora_oversight_followup_fees_and_cooperation_status(Profile, non_compliant).
test(non_compliant_profile_is_not_compliant, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_first_of_may, Profile),
    dora_oversight_followup_fees_and_cooperation_status(Profile, compliant).
test(every_other_bound_status_is_rejected, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_thirtieth_of_april, Profile),
    dora_oversight_followup_fees_and_cooperation_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, compliant),
    dora_oversight_followup_fees_and_cooperation_status(Profile, Other).
test(response_result_bound_to_a_wrong_last_day, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_on_last_day, Profile),
    ctpp_recommendation_response_status(Profile, intention_to_follow_notified_in_time(date(2025, 3, 10)), _).
test(opt_in_requested_is_not_no_fee, fail) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(opt_in_requested, Profile),
    ict_provider_opt_in_fee(Profile, no_opt_in_fee, _).

cp_test_names([compliant_holds_when_bound, non_compliant_holds_when_bound, undetermined_holds_when_bound, not_designated_holds_when_bound, input_rejected_holds_when_bound, response_result_bound, duties_result_bound, decision_result_bound, fee_result_bound, opt_in_result_bound, basis_result_bound, euro_result_bound, payment_result_bound, status_result_carries_no_citation, an_empty_profile_has_no_problem, a_list_holding_a_non_attribute_is_not_a_profile, a_partial_list_is_not_a_profile, an_atom_is_not_a_profile, a_float_fee_year_is_wrong_type, a_fee_year_of_1899_is_wrong_type, fee_years_1900_and_2199_are_accepted, an_atom_fee_year_is_wrong_type, a_negative_integer_is_wrong_type, a_float_one_is_wrong_type, a_zero_count_is_wrong_type, a_zero_revenue_is_no_problem, unsure_is_wrong_type_for_a_crisp_key, a_string_is_wrong_type_for_a_crisp_key, an_unknown_response_value_is_wrong_type, the_twenty_ninth_of_february_2024_is_a_date, the_twenty_ninth_of_february_1900_is_wrong_type, the_thirty_first_of_april_is_wrong_type, a_date_in_2200_is_wrong_type, a_date_with_an_unbound_part_is_wrong_type, an_atom_date_is_wrong_type, an_unbound_contract_value_is_wrong_type, an_unknown_key_with_an_unbound_value_is_only_unknown, two_distinct_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, seven_and_seven_point_zero_are_two_keys, a_repeated_unknown_key_is_named_once, a_duplicate_with_equal_values_is_a_duplicate, problems_follow_contract_order_then_unknown_keys, the_input_check_answers_once, every_query_rejects_a_fee_year_of_2200_alike]).
cp_test_fail_names([compliant_profile_is_not_non_compliant, non_compliant_profile_is_not_compliant, every_other_bound_status_is_rejected, response_result_bound_to_a_wrong_last_day, opt_in_requested_is_not_no_fee]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
