% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_tlpt_kernel, [dora_tlpt_input_problems/2]).
:- use_module(m__eu_dora_tlpt_dora_tlpt, [dora_tlpt_status_values/1, tlpt_identification_basis/3, tlpt_duty/3, tlpt_tester_requirements_required/3, tlpt_tester_requirements_complete/3, tlpt_tester_requirements_outstanding/3]).
:- use_module(m__eu_dora_tlpt_fixtures, [dora_tlpt_profile_for/2]).

identification(Subject, Result) :-
    dora_tlpt_profile_for(Subject, Profile),
    tlpt_identification_basis(Profile, Result, _).

duty(Subject, Result) :-
    dora_tlpt_profile_for(Subject, Profile),
    tlpt_duty(Profile, Result, _).

completeness(Subject, Result) :-
    dora_tlpt_profile_for(Subject, Profile),
    tlpt_tester_requirements_complete(Profile, Result, _).

outstanding_list(Subject, Result) :-
    dora_tlpt_profile_for(Subject, Profile),
    tlpt_tester_requirements_outstanding(Profile, Result, _).

test(the_status_table_has_a_near_miss_atom) :-
    dora_tlpt_status_values(StatusValues),
    StatusValues = [_, _|_].
test(an_article_16_entity_is_excluded_on_that_ground) :-
    identification(article_16_entity, excluded_from_tlpt(article_16_1_entity)).
test(a_microenterprise_is_excluded_as_microenterprise) :-
    identification(microenterprise, excluded_from_tlpt(microenterprise)).
test(an_entity_that_is_no_microenterprise_reaches_its_point) :-
    identification(central_securities_depository, listed_for_tlpt(point_d)).
test(a_systemic_credit_institution_is_listed) :-
    identification(credit_institution_systemic, listed_for_tlpt(point_a)).
test(a_credit_institution_that_is_not_systemic_is_not_listed_positively) :-
    identification(credit_institution_not_systemic, not_listed_for_tlpt).
test(a_payment_volume_one_euro_over_is_listed) :-
    identification(payment_institution_above_threshold, listed_for_tlpt(point_b)).
test(a_payment_volume_at_the_threshold_is_not_listed_positively) :-
    identification(payment_institution_at_threshold, not_listed_for_tlpt).
test(electronic_money_in_mixed_years_is_listed) :-
    identification(electronic_money_institution_mixed_years, listed_for_tlpt(point_c)).
test(electronic_money_at_the_threshold_is_not_listed_positively) :-
    identification(electronic_money_institution_at_threshold, not_listed_for_tlpt).
test(a_central_counterparty_is_listed) :-
    identification(central_counterparty, listed_for_tlpt(point_e)).
test(a_trade_repository_is_not_listed_positively) :-
    identification(trade_repository, not_listed_for_tlpt).
test(a_leading_electronic_trading_venue_is_listed) :-
    identification(trading_venue_national_leader, listed_for_tlpt(point_f)).
test(a_trading_venue_without_electronic_system_is_not_listed_positively) :-
    identification(trading_venue_without_electronic_system, not_listed_for_tlpt).
test(a_large_life_insurer_is_listed) :-
    identification(life_insurer_above_thresholds, listed_for_tlpt(point_g)).
test(a_life_insurer_at_the_assets_share_is_not_listed_positively) :-
    identification(life_insurer_share_at_threshold, not_listed_for_tlpt).
test(a_composite_insurer_over_the_subset_premium_is_listed) :-
    identification(composite_insurer_premium_above_subset_threshold, listed_for_tlpt(point_g)).
test(a_reinsurer_over_the_second_list_share_is_listed) :-
    identification(reinsurer_share_above_second_list_threshold, listed_for_tlpt(point_g)).
test(a_reinsurer_at_the_subset_provisions_is_not_listed_positively) :-
    identification(reinsurer_provisions_at_subset_threshold, not_listed_for_tlpt).
test(an_identified_entity_must_test) :-
    duty(identified_entity, tlpt_required(at_least_every_three_years)).
test(an_unidentified_entity_has_no_duty_positively) :-
    duty(unidentified_entity, no_tlpt_duty(not_identified)).
test(a_listed_entity_not_identified_is_listed) :-
    identification(listed_but_not_identified, listed_for_tlpt(point_d)).
test(a_changed_frequency_is_set_by_the_authority) :-
    duty(identified_entity_with_changed_frequency, tlpt_required(frequency_set_by_competent_authority)).
test(external_testers_carry_the_contract_duty) :-
    tlpt_tester_requirements_required([attribute(tlpt_tester_kind, external_testers)], required(Duties), _),
    member(ensure_contracts_with_external_testers_protect_tlpt_results, Duties).
test(internal_testers_carry_the_approval_duty) :-
    tlpt_tester_requirements_required([attribute(tlpt_tester_kind, internal_testers)], required(Duties), _),
    member(obtain_approval_for_use_of_internal_testers, Duties).
test(external_testers_all_met_are_complete) :-
    completeness(external_testers_all_met, complete).
test(a_failed_contract_is_incomplete) :-
    completeness(external_testers_contract_failed, incomplete).
test(internal_testers_all_met_are_complete) :-
    completeness(internal_testers_all_met, complete).
test(internal_testers_all_met_have_none_outstanding) :-
    outstanding_list(internal_testers_all_met, none_outstanding).
test(a_refused_approval_lists_the_approval) :-
    outstanding_list(internal_testers_approval_refused, outstanding([obtain_approval_for_use_of_internal_testers])).
test(an_unsure_judgement_with_nothing_missing_is_referred) :-
    completeness(external_testers_suitability_unsure, needs_legal_review(open_textured(testers_are_of_highest_suitability_and_reputability, cite(eu_reg_2022_2554_art_27_1_a)), _)).
test(an_unsure_judgement_with_a_key_missing_names_the_key) :-
    completeness(external_testers_suitability_unsure_insurance_absent, indeterminate([testers_are_duly_and_fully_covered_by_professional_indemnity_insurances])).
test(a_float_premium_is_wrong_type) :-
    dora_tlpt_profile_for(float_premium, Profile),
    dora_tlpt_input_problems(Profile, [wrong_type(gross_written_premium_eur)]).
test(an_integer_premium_is_no_problem) :-
    dora_tlpt_input_problems([attribute(gross_written_premium_eur, 1500000000)], []).

test(a_microenterprise_is_not_excluded_as_article_16_entity, fail) :-
    identification(microenterprise, excluded_from_tlpt(article_16_1_entity)).
test(an_entity_that_is_no_microenterprise_is_not_excluded, fail) :-
    identification(central_securities_depository, excluded_from_tlpt(_)).
test(a_credit_institution_that_is_not_systemic_is_not_listed, fail) :-
    identification(credit_institution_not_systemic, listed_for_tlpt(_)).
test(a_payment_volume_at_the_threshold_is_not_listed, fail) :-
    identification(payment_institution_at_threshold, listed_for_tlpt(_)).
test(one_year_at_the_threshold_is_not_listed, fail) :-
    identification(payment_institution_one_year_at_threshold, listed_for_tlpt(_)).
test(electronic_money_at_the_threshold_is_not_listed, fail) :-
    identification(electronic_money_institution_at_threshold, listed_for_tlpt(_)).
test(a_trade_repository_is_not_listed, fail) :-
    identification(trade_repository, listed_for_tlpt(_)).
test(a_trading_venue_without_electronic_system_is_not_listed, fail) :-
    identification(trading_venue_without_electronic_system, listed_for_tlpt(_)).
test(a_life_insurer_at_the_assets_share_is_not_listed, fail) :-
    identification(life_insurer_share_at_threshold, listed_for_tlpt(_)).
test(a_composite_insurer_at_the_subset_premium_is_not_listed, fail) :-
    identification(composite_insurer_premium_at_subset_threshold, listed_for_tlpt(_)).
test(a_reinsurer_at_the_second_list_share_is_not_listed, fail) :-
    identification(reinsurer_share_at_second_list_threshold, listed_for_tlpt(_)).
test(a_reinsurer_at_the_subset_provisions_is_not_listed, fail) :-
    identification(reinsurer_provisions_at_subset_threshold, listed_for_tlpt(_)).
test(an_unidentified_entity_need_not_test, fail) :-
    duty(unidentified_entity, tlpt_required(_)).
test(the_list_alone_gives_no_duty, fail) :-
    duty(listed_but_not_identified, tlpt_required(_)).
test(a_changed_frequency_is_not_every_three_years, fail) :-
    duty(identified_entity_with_changed_frequency, tlpt_required(at_least_every_three_years)).
test(internal_testers_do_not_carry_the_contract_duty, fail) :-
    tlpt_tester_requirements_required([attribute(tlpt_tester_kind, internal_testers)], required(Duties), _),
    member(ensure_contracts_with_external_testers_protect_tlpt_results, Duties).
test(a_failed_contract_is_not_complete, fail) :-
    completeness(external_testers_contract_failed, complete).
test(a_refused_approval_is_not_complete, fail) :-
    completeness(internal_testers_approval_refused, complete).
test(a_refused_approval_has_something_outstanding, fail) :-
    outstanding_list(internal_testers_approval_refused, none_outstanding).
test(an_unsure_judgement_with_a_key_missing_is_not_referred, fail) :-
    completeness(external_testers_suitability_unsure_insurance_absent, needs_legal_review(_, _)).
test(an_integer_premium_is_not_wrong_type, fail) :-
    dora_tlpt_input_problems([attribute(gross_written_premium_eur, 1500000000)], [_|_]).

cp_test_names([the_status_table_has_a_near_miss_atom, an_article_16_entity_is_excluded_on_that_ground, a_microenterprise_is_excluded_as_microenterprise, an_entity_that_is_no_microenterprise_reaches_its_point, a_systemic_credit_institution_is_listed, a_credit_institution_that_is_not_systemic_is_not_listed_positively, a_payment_volume_one_euro_over_is_listed, a_payment_volume_at_the_threshold_is_not_listed_positively, electronic_money_in_mixed_years_is_listed, electronic_money_at_the_threshold_is_not_listed_positively, a_central_counterparty_is_listed, a_trade_repository_is_not_listed_positively, a_leading_electronic_trading_venue_is_listed, a_trading_venue_without_electronic_system_is_not_listed_positively, a_large_life_insurer_is_listed, a_life_insurer_at_the_assets_share_is_not_listed_positively, a_composite_insurer_over_the_subset_premium_is_listed, a_reinsurer_over_the_second_list_share_is_listed, a_reinsurer_at_the_subset_provisions_is_not_listed_positively, an_identified_entity_must_test, an_unidentified_entity_has_no_duty_positively, a_listed_entity_not_identified_is_listed, a_changed_frequency_is_set_by_the_authority, external_testers_carry_the_contract_duty, internal_testers_carry_the_approval_duty, external_testers_all_met_are_complete, a_failed_contract_is_incomplete, internal_testers_all_met_are_complete, internal_testers_all_met_have_none_outstanding, a_refused_approval_lists_the_approval, an_unsure_judgement_with_nothing_missing_is_referred, an_unsure_judgement_with_a_key_missing_names_the_key, a_float_premium_is_wrong_type, an_integer_premium_is_no_problem]).
cp_test_fail_names([a_microenterprise_is_not_excluded_as_article_16_entity, an_entity_that_is_no_microenterprise_is_not_excluded, a_credit_institution_that_is_not_systemic_is_not_listed, a_payment_volume_at_the_threshold_is_not_listed, one_year_at_the_threshold_is_not_listed, electronic_money_at_the_threshold_is_not_listed, a_trade_repository_is_not_listed, a_trading_venue_without_electronic_system_is_not_listed, a_life_insurer_at_the_assets_share_is_not_listed, a_composite_insurer_at_the_subset_premium_is_not_listed, a_reinsurer_at_the_second_list_share_is_not_listed, a_reinsurer_at_the_subset_provisions_is_not_listed, an_unidentified_entity_need_not_test, the_list_alone_gives_no_duty, a_changed_frequency_is_not_every_three_years, internal_testers_do_not_carry_the_contract_duty, a_failed_contract_is_not_complete, a_refused_approval_is_not_complete, a_refused_approval_has_something_outstanding, an_unsure_judgement_with_a_key_missing_is_not_referred, an_integer_premium_is_not_wrong_type]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
