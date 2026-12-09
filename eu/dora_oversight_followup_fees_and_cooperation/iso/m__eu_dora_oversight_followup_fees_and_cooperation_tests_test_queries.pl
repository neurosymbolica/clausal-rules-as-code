% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_oversight_followup_fees_and_cooperation_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_queries, [dora_oversight_followup_fees_and_cooperation_profile_keys/1, dora_oversight_followup_fees_and_cooperation_what_if/4, not_designated_as_critical/0, worldwide_turnover_any_clients/0, no_timely_notification/0, provider_cooperate_fully_with_impacted_financial_entities/0, fee_year/0]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_kernel, [dora_oversight_followup_fees_and_cooperation_input_problems/2]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_dora_oversight_followup_fees_and_cooperation, [dora_oversight_followup_fees_and_cooperation_status/2]).
:- use_module(m__eu_dora_oversight_followup_fees_and_cooperation_fixtures, [dora_oversight_followup_fees_and_cooperation_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    dora_oversight_followup_fees_and_cooperation_profile_keys(ProfileKeys),
    ProfileKeys == [provider_designated_as_critical, recommendations_issued_to_provider, recommendations_received_on, provider_response, provider_response_given_on, lead_overseer_deems_explanation_insufficient, competent_authority_deems_risks_not_addressed, possible_decision_notification_given, possible_decision_notification_received_on, appropriate_contractual_arrangements_in_place, suspension_decision_taken, termination_required, audited_figures_with_financial_entity_revenues_given_in_time, audited_figures_with_union_revenues_given_in_time, revenue_in_reporting_currency_minor_units, reporting_currency_minor_units_per_unit, euro_rate_currency_units_numerator, euro_rate_currency_units_denominator, overall_annual_costs_estimated, turnover_coefficient_numerator, turnover_coefficient_denominator, fee_year_is_first_year_of_designation, provider_on_first_published_list, first_list_overall_estimated_expenditure, first_list_number_of_designated_providers, designation_date, designation_requested_under_article_31_11, fee_year, subject_to_oversight_on_1_january, fee_paid, fee_paid_on, assessment_date].
test(the_reexported_input_check_is_the_kernel_check) :-
    dora_oversight_followup_fees_and_cooperation_input_problems([attribute(fee_year, 5)], Problems),
    Problems == [wrong_type(fee_year)].
test(what_if_the_late_payment_had_been_in_time) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_first_of_may, Profile),
    dora_oversight_followup_fees_and_cooperation_what_if(Profile, fee_paid_on, date(2025, 4, 30), Status),
    Status == compliant.
test(what_if_leaves_the_original_profile_alone) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_first_of_may, Profile),
    dora_oversight_followup_fees_and_cooperation_what_if(Profile, fee_paid_on, date(2025, 4, 30), _),
    dora_oversight_followup_fees_and_cooperation_status(Profile, OriginalStatus),
    OriginalStatus == non_compliant.
test(what_if_the_provider_were_not_designated) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_thirtieth_of_april, Profile),
    dora_oversight_followup_fees_and_cooperation_what_if(Profile, provider_designated_as_critical, false, Status),
    Status == not_designated_as_critical.
test(what_if_the_fee_year_were_2200) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(payment_on_thirtieth_of_april, Profile),
    dora_oversight_followup_fees_and_cooperation_what_if(Profile, fee_year, 2200, Status),
    Status == input_rejected.
test(what_if_a_duplicate_key_is_overridden_once) :-
    dora_oversight_followup_fees_and_cooperation_what_if([attribute(provider_designated_as_critical, true), attribute(provider_designated_as_critical, false)], provider_designated_as_critical, false, Status),
    Status == not_designated_as_critical.
test(what_if_answers_exactly_once) :-
    dora_oversight_followup_fees_and_cooperation_profile_for(response_intention_one_day_late, Profile),
    findall(Status, dora_oversight_followup_fees_and_cooperation_what_if(Profile, provider_response_given_on, date(2025, 3, 11), Status), Statuses),
    Statuses == [compliant].
test(what_if_on_a_partial_list_is_rejected) :-
    dora_oversight_followup_fees_and_cooperation_what_if([attribute(fee_paid, true)|_], fee_paid, false, Status),
    Status == input_rejected.
test(a_final_answer_atom_is_served) :-
    not_designated_as_critical,
    worldwide_turnover_any_clients.
test(a_ground_and_a_duty_atom_are_served) :-
    no_timely_notification,
    provider_cooperate_fully_with_impacted_financial_entities.
test(a_profile_key_atom_is_served) :-
    fee_year.
test(the_result_terms_build_and_destructure) :-
    Duties = required([provider_notify_intention_or_explain_non_compliance]),
    Duties = required([FirstDuty]),
    FirstDuty == provider_notify_intention_or_explain_non_compliance,
    Amount = amount(5000000, 1),
    Amount = amount(Numerator, _),
    Numerator =:= 5000000.

cp_test_names([profile_keys_are_the_contract_keys, the_reexported_input_check_is_the_kernel_check, what_if_the_late_payment_had_been_in_time, what_if_leaves_the_original_profile_alone, what_if_the_provider_were_not_designated, what_if_the_fee_year_were_2200, what_if_a_duplicate_key_is_overridden_once, what_if_answers_exactly_once, what_if_on_a_partial_list_is_rejected, a_final_answer_atom_is_served, a_ground_and_a_duty_atom_are_served, a_profile_key_atom_is_served, the_result_terms_build_and_destructure]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
