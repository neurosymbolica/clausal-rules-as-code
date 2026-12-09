% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_kernel, [dora_oversight_followup_fees_and_cooperation_input_problems/2, kernel_date_plus_days/3, kernel_date_on_or_before/2, kernel_date_after/2, kernel_days_to_year_end_inclusive/2, kernel_year_days/2, kernel_reduced_amount/3]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_oversight_followup_fees_and_cooperation_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(provider_designated_as_critical, true), attribute(provider_response, intention_to_follow), attribute(recommendations_received_on, date(2025, 3, 1)), attribute(fee_year, 2025)], Problems),
    Problems == [].
test(a_fee_year_of_1899_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, 1899)], Problems),
    Problems == [wrong_type(fee_year)].
test(a_float_fee_year_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, 2025.0)], Problems),
    Problems == [wrong_type(fee_year)].
test(a_non_list_profile_is_wrong_type_of_profile) :-
    dora_oversight_followup_fees_and_cooperation_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unknown_response_atom_is_wrong_type) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(provider_response, unsure)], Problems),
    Problems == [wrong_type(provider_response)].
test(the_response_period_ends_sixty_days_after_receipt) :-
    kernel_date_plus_days(date(2025, 3, 1), 60, LastDay),
    LastDay == date(2025, 4, 30).
test(the_last_day_is_still_in_time) :-
    kernel_date_on_or_before(date(2025, 4, 30), date(2025, 4, 30)).
test(the_day_after_the_last_day_is_late) :-
    kernel_date_after(date(2025, 5, 1), date(2025, 4, 30)).
test(a_designation_on_the_first_of_july_2025_counts_184_days) :-
    kernel_days_to_year_end_inclusive(date(2025, 7, 1), Days),
    Days =:= 184.
test(the_year_2000_is_a_leap_year) :-
    kernel_year_days(2000, Days),
    Days =:= 366.
test(the_minimum_fee_amount_is_in_lowest_terms) :-
    kernel_reduced_amount(5000000, 1, Amount),
    Amount == amount(5000000, 1).
test(the_annual_fee_term_carries_its_amount) :-
    kernel_reduced_amount(15000000, 3, Amount),
    Result = annual_oversight_fee(Amount),
    Result = annual_oversight_fee(amount(Numerator, Denominator)),
    Numerator =:= 5000000,
    Denominator =:= 1.
test(the_disclosure_ground_term_carries_ground_and_last_day) :-
    Result = public_disclosure_ground(no_timely_notification, date(2025, 4, 30)),
    Result = public_disclosure_ground(Ground, LastDay),
    Ground == no_timely_notification,
    LastDay == date(2025, 4, 30).
test(the_duties_term_carries_an_ordered_list) :-
    Result = required([provider_notify_intention_or_explain_non_compliance, competent_authority_inform_financial_entity_of_identified_risks, financial_entity_take_identified_risks_into_account]),
    Result = required([FirstDuty|_]),
    FirstDuty == provider_notify_intention_or_explain_non_compliance.
test(the_status_compounds_carry_their_lists) :-
    Missing = indeterminate([provider_designated_as_critical]),
    Missing = indeterminate([MissingKey]),
    MissingKey == provider_designated_as_critical,
    Rejected = input_problems([wrong_type(fee_year)]),
    Rejected = input_problems([Problem]),
    Problem == wrong_type(fee_year).
test(the_final_answer_atoms_are_distinct) :-
    dif(not_designated_as_critical, no_recommendations_issued),
    dif(no_decision_ground, notification_of_possible_decision_required_first),
    dif(contractual_arrangements_address_risks, suspension_or_termination_decision_available),
    dif(union_revenues_from_listed_services_to_financial_entities, union_turnover_from_listed_services_any_clients),
    dif(worldwide_turnover_from_listed_services, worldwide_turnover_any_clients),
    dif(no_opt_in_fee, not_designated_as_critical).
test(the_ground_atoms_are_distinct) :-
    dif(no_timely_notification, explanation_not_deemed_sufficient).
test(the_payment_constructors_are_distinct) :-
    dif(paid_in_time(date(2025, 4, 30)), paid_late(date(2025, 4, 30))),
    dif(payment_due_by(date(2025, 4, 30)), payment_overdue(date(2025, 4, 30))).
test(the_response_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_42_1, _Record).
test(the_fee_floor_citation_is_recorded) :-
    citation(eu_reg_2024_1505_art_3_3, _Record).
test(the_payment_citation_implements) :-
    implements(eu_reg_2024_1505_art_5_3).

test(an_unknown_response_atom_is_not_accepted, fail) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(provider_response, unsure)], []).
test(an_invented_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_fee_year_of_1899_is_wrong_type, a_float_fee_year_is_wrong_type, a_non_list_profile_is_wrong_type_of_profile, an_unknown_response_atom_is_wrong_type, the_response_period_ends_sixty_days_after_receipt, the_last_day_is_still_in_time, the_day_after_the_last_day_is_late, a_designation_on_the_first_of_july_2025_counts_184_days, the_year_2000_is_a_leap_year, the_minimum_fee_amount_is_in_lowest_terms, the_annual_fee_term_carries_its_amount, the_disclosure_ground_term_carries_ground_and_last_day, the_duties_term_carries_an_ordered_list, the_status_compounds_carry_their_lists, the_final_answer_atoms_are_distinct, the_ground_atoms_are_distinct, the_payment_constructors_are_distinct, the_response_citation_is_recorded, the_fee_floor_citation_is_recorded, the_payment_citation_implements]).
cp_test_fail_names([an_unknown_response_atom_is_not_accepted, an_invented_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
