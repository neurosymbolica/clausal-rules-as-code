% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_tlpt_kernel, [dora_tlpt_input_problems/2]).
:- use_module(m__eu_dora_tlpt_dora_tlpt, [decide_dora_tlpt/2, dora_tlpt_status/2, dora_tlpt_checklist/2, tlpt_identification_basis/3, tlpt_duty/3, tlpt_tester_requirements_required/3, tlpt_tester_requirements_complete/3, tlpt_tester_requirements_outstanding/3]).
:- use_module(m__eu_dora_tlpt_fixtures, [dora_tlpt_profile_for/2]).

identification_of(Subject, Results) :-
    dora_tlpt_profile_for(Subject, Profile),
    findall(Result, tlpt_identification_basis(Profile, Result, _), Results).

duty_of(Subject, Results) :-
    dora_tlpt_profile_for(Subject, Profile),
    findall(Result, tlpt_duty(Profile, Result, _), Results).

complete_of(Subject, Results) :-
    dora_tlpt_profile_for(Subject, Profile),
    findall(Result, tlpt_tester_requirements_complete(Profile, Result, _), Results).

outstanding_of(Subject, Results) :-
    dora_tlpt_profile_for(Subject, Profile),
    findall(Result, tlpt_tester_requirements_outstanding(Profile, Result, _), Results).

test(the_identified_profile_yields_exactly_one_status) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    findall(Status, dora_tlpt_status(Profile, Status), Statuses),
    Statuses == [tlpt_required(at_least_every_three_years)].
test(the_verdict_carries_a_citation) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    decide_dora_tlpt(Profile, dora_tlpt_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_checklist_items_carry_their_citations) :-
    dora_tlpt_profile_for(identified_entity, Profile),
    dora_tlpt_checklist(Profile, Items),
    Items == [item(not_article_16_1_entity, met, cite(eu_reg_2022_2554_art_26_1)), item(not_microenterprise, met, cite(eu_reg_2022_2554_art_26_1)), item(identified_by_tlpt_authority, met, cite(eu_reg_2022_2554_art_26_8))].
test(the_article_16_entity_is_excluded) :-
    identification_of(article_16_entity, Results),
    Results == [excluded_from_tlpt(article_16_1_entity)].
test(the_microenterprise_is_excluded) :-
    identification_of(microenterprise, Results),
    Results == [excluded_from_tlpt(microenterprise)].
test(a_systemic_credit_institution_is_listed_under_point_a) :-
    identification_of(credit_institution_systemic, Results),
    Results == [listed_for_tlpt(point_a)].
test(a_credit_institution_that_is_not_systemic_is_not_listed) :-
    identification_of(credit_institution_not_systemic, Results),
    Results == [not_listed_for_tlpt].
test(payment_volume_above_the_threshold_is_listed_with_its_citations) :-
    dora_tlpt_profile_for(payment_institution_above_threshold, Profile),
    findall(Result - Citations, tlpt_identification_basis(Profile, Result, Citations), [Result - Citations]),
    Result == listed_for_tlpt(point_b),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2025_1190_art_2_2), cite(eu_reg_2025_1190_art_2_2_b)].
test(payment_volume_at_the_threshold_is_not_listed_with_its_citations) :-
    dora_tlpt_profile_for(payment_institution_at_threshold, Profile),
    findall(Result - Citations, tlpt_identification_basis(Profile, Result, Citations), [Result - Citations]),
    Result == not_listed_for_tlpt,
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2022_2554_art_26_8), cite(eu_reg_2025_1190_art_2_1), cite(eu_reg_2025_1190_art_2_2)].
test(payment_volume_at_the_threshold_in_one_year_is_not_listed) :-
    identification_of(payment_institution_one_year_at_threshold, Results),
    Results == [not_listed_for_tlpt].
test(electronic_money_in_mixed_years_is_listed_under_point_c) :-
    identification_of(electronic_money_institution_mixed_years, Results),
    Results == [listed_for_tlpt(point_c)].
test(electronic_money_at_the_threshold_is_not_listed) :-
    identification_of(electronic_money_institution_at_threshold, Results),
    Results == [not_listed_for_tlpt].
test(a_central_securities_depository_is_listed_under_point_d) :-
    identification_of(central_securities_depository, Results),
    Results == [listed_for_tlpt(point_d)].
test(a_central_counterparty_is_listed_under_point_e) :-
    identification_of(central_counterparty, Results),
    Results == [listed_for_tlpt(point_e)].
test(an_exempted_payment_institution_is_not_listed) :-
    identification_of(exempted_payment_institution, Results),
    Results == [not_listed_for_tlpt].
test(a_trade_repository_is_not_listed) :-
    identification_of(trade_repository, Results),
    Results == [not_listed_for_tlpt].
test(a_leading_electronic_trading_venue_is_listed_under_point_f) :-
    identification_of(trading_venue_national_leader, Results),
    Results == [listed_for_tlpt(point_f)].
test(a_trading_venue_without_electronic_system_is_not_listed) :-
    identification_of(trading_venue_without_electronic_system, Results),
    Results == [not_listed_for_tlpt].
test(a_large_life_insurer_is_listed_under_point_g) :-
    identification_of(life_insurer_above_thresholds, Results),
    Results == [listed_for_tlpt(point_g)].
test(a_life_insurer_with_its_share_at_the_threshold_is_not_listed) :-
    identification_of(life_insurer_share_at_threshold, Results),
    Results == [not_listed_for_tlpt].
test(a_life_insurer_with_its_premium_at_the_second_list_threshold_is_not_listed) :-
    identification_of(life_insurer_premium_at_second_list_threshold, Results),
    Results == [not_listed_for_tlpt].
test(a_composite_insurer_above_the_subset_premium_is_listed) :-
    identification_of(composite_insurer_premium_above_subset_threshold, Results),
    Results == [listed_for_tlpt(point_g)].
test(a_composite_insurer_at_the_subset_premium_is_not_listed) :-
    identification_of(composite_insurer_premium_at_subset_threshold, Results),
    Results == [not_listed_for_tlpt].
test(a_non_life_insurer_needs_no_assets_share) :-
    identification_of(non_life_insurer_above_thresholds, Results),
    Results == [listed_for_tlpt(point_g)].
test(a_reinsurer_above_the_second_list_share_is_listed) :-
    identification_of(reinsurer_share_above_second_list_threshold, Results),
    Results == [listed_for_tlpt(point_g)].
test(a_reinsurer_at_the_second_list_share_is_not_listed) :-
    identification_of(reinsurer_share_at_second_list_threshold, Results),
    Results == [not_listed_for_tlpt].
test(a_reinsurer_at_the_subset_provisions_is_not_listed) :-
    identification_of(reinsurer_provisions_at_subset_threshold, Results),
    Results == [not_listed_for_tlpt].
test(an_insurer_without_figures_is_asked_its_premium) :-
    identification_of(insurer_without_figures, Results),
    Results == [indeterminate([gross_written_premium_eur])].
test(a_changed_frequency_is_set_by_the_authority) :-
    duty_of(identified_entity_with_changed_frequency, Results),
    Results == [tlpt_required(frequency_set_by_competent_authority)].
test(an_identified_entity_without_frequency_is_asked_it) :-
    duty_of(identified_entity_without_frequency, Results),
    Results == [indeterminate([tlpt_frequency_changed_by_competent_authority])].
test(the_list_without_identification_gives_no_duty) :-
    duty_of(listed_but_not_identified, Results),
    Results == [no_tlpt_duty(not_identified)].
test(an_empty_profile_is_asked_the_article_16_fact) :-
    duty_of(empty_profile, Results),
    Results == [indeterminate([financial_entity_is_article_16_1_entity])].
test(external_testers_have_their_six_duties_and_citations) :-
    dora_tlpt_profile_for(external_testers_all_met, Profile),
    findall(Result - Citations, tlpt_tester_requirements_required(Profile, Result, Citations), [Result - Citations]),
    Result == required([use_testers_of_highest_suitability_and_reputability, use_testers_with_capabilities_and_specific_expertise, use_testers_certified_or_adhering_to_codes_of_conduct, use_testers_providing_independent_assurance_or_audit_report, use_testers_covered_by_professional_indemnity_insurances, ensure_contracts_with_external_testers_protect_tlpt_results]),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2022_2554_art_27_1), cite(eu_reg_2022_2554_art_27_1_a), cite(eu_reg_2022_2554_art_27_1_b), cite(eu_reg_2022_2554_art_27_1_c), cite(eu_reg_2022_2554_art_27_1_d), cite(eu_reg_2022_2554_art_27_1_e), cite(eu_reg_2022_2554_art_27_3)], Expected),
    Sorted == Expected.
test(without_the_kind_the_required_query_asks_it) :-
    findall(Result, tlpt_tester_requirements_required([], Result, _), Results),
    Results == [indeterminate([tlpt_tester_kind])].
test(external_testers_all_met_are_complete) :-
    complete_of(external_testers_all_met, Results),
    Results == [complete].
test(external_testers_all_met_have_none_outstanding) :-
    outstanding_of(external_testers_all_met, Results),
    Results == [none_outstanding].
test(a_failed_contract_is_incomplete) :-
    complete_of(external_testers_contract_failed, Results),
    Results == [incomplete].
test(a_failed_contract_is_outstanding_with_paragraph_three) :-
    dora_tlpt_profile_for(external_testers_contract_failed, Profile),
    findall(Result - Citations, tlpt_tester_requirements_outstanding(Profile, Result, Citations), [Result - Citations]),
    Result == outstanding([ensure_contracts_with_external_testers_protect_tlpt_results]),
    Citations == [cite(eu_reg_2022_2554_art_27_3)].
test(internal_testers_all_met_are_complete) :-
    complete_of(internal_testers_all_met, Results),
    Results == [complete].
test(a_refused_approval_is_outstanding_with_paragraph_two) :-
    dora_tlpt_profile_for(internal_testers_approval_refused, Profile),
    findall(Result - Citations, tlpt_tester_requirements_outstanding(Profile, Result, Citations), [Result - Citations]),
    Result == outstanding([obtain_approval_for_use_of_internal_testers]),
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2022_2554_art_27_2), cite(eu_reg_2022_2554_art_27_2_a)].
test(a_failed_paragraph_one_duty_without_the_kind_is_incomplete) :-
    complete_of(paragraph_one_failed_kind_unknown, Results),
    Results == [incomplete].
test(a_failed_paragraph_one_duty_without_the_kind_asks_the_kind_for_the_list) :-
    outstanding_of(paragraph_one_failed_kind_unknown, Results),
    Results == [indeterminate([tlpt_tester_kind])].
test(an_unsure_suitability_is_referred_with_the_present_tester_keys) :-
    dora_tlpt_profile_for(external_testers_suitability_unsure, Profile),
    findall(Result - Citations, tlpt_tester_requirements_complete(Profile, Result, Citations), [Result - Citations]),
    Citations == [],
    Result = needs_legal_review(Reason, [inputs_relied_on(Pairs)|_]),
    Reason == open_textured(testers_are_of_highest_suitability_and_reputability, cite(eu_reg_2022_2554_art_27_1_a)),
    Pairs == [tlpt_tester_kind - external_testers, testers_are_of_highest_suitability_and_reputability - unsure, testers_possess_capabilities_and_demonstrate_specific_expertise - true, testers_are_certified_by_accreditation_body_in_member_state - true, testers_provided_independent_assurance_or_audit_report - true, testers_are_duly_and_fully_covered_by_professional_indemnity_insurances - true, contracts_with_external_testers_require_sound_management_of_tlpt_results - true, contracts_with_external_testers_require_that_processing_of_tlpt_results_creates_no_risks - true].
test(an_unsure_suitability_is_referred_in_the_outstanding_query) :-
    outstanding_of(external_testers_suitability_unsure, [Result]),
    Result = needs_legal_review(open_textured(Input, _), _),
    Input == testers_are_of_highest_suitability_and_reputability.
test(a_missing_key_is_named_before_an_unsure_judgement) :-
    complete_of(external_testers_suitability_unsure_insurance_absent, Results),
    Results == [indeterminate([testers_are_duly_and_fully_covered_by_professional_indemnity_insurances])].
test(an_unknown_key_profile_has_one_problem_list) :-
    dora_tlpt_profile_for(unknown_key_profile, Profile),
    findall(Problems, dora_tlpt_input_problems(Profile, Problems), Solutions),
    Solutions == [[unknown_key(foreign_key)]].
test(a_duplicate_tester_kind_is_one_duplicate_problem) :-
    dora_tlpt_profile_for(duplicate_tester_kind, Profile),
    findall(Result, tlpt_tester_requirements_required(Profile, Result, _), Results),
    Results == [input_problems([duplicate_key(tlpt_tester_kind)])].

cp_test_names([the_identified_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_checklist_items_carry_their_citations, the_article_16_entity_is_excluded, the_microenterprise_is_excluded, a_systemic_credit_institution_is_listed_under_point_a, a_credit_institution_that_is_not_systemic_is_not_listed, payment_volume_above_the_threshold_is_listed_with_its_citations, payment_volume_at_the_threshold_is_not_listed_with_its_citations, payment_volume_at_the_threshold_in_one_year_is_not_listed, electronic_money_in_mixed_years_is_listed_under_point_c, electronic_money_at_the_threshold_is_not_listed, a_central_securities_depository_is_listed_under_point_d, a_central_counterparty_is_listed_under_point_e, an_exempted_payment_institution_is_not_listed, a_trade_repository_is_not_listed, a_leading_electronic_trading_venue_is_listed_under_point_f, a_trading_venue_without_electronic_system_is_not_listed, a_large_life_insurer_is_listed_under_point_g, a_life_insurer_with_its_share_at_the_threshold_is_not_listed, a_life_insurer_with_its_premium_at_the_second_list_threshold_is_not_listed, a_composite_insurer_above_the_subset_premium_is_listed, a_composite_insurer_at_the_subset_premium_is_not_listed, a_non_life_insurer_needs_no_assets_share, a_reinsurer_above_the_second_list_share_is_listed, a_reinsurer_at_the_second_list_share_is_not_listed, a_reinsurer_at_the_subset_provisions_is_not_listed, an_insurer_without_figures_is_asked_its_premium, a_changed_frequency_is_set_by_the_authority, an_identified_entity_without_frequency_is_asked_it, the_list_without_identification_gives_no_duty, an_empty_profile_is_asked_the_article_16_fact, external_testers_have_their_six_duties_and_citations, without_the_kind_the_required_query_asks_it, external_testers_all_met_are_complete, external_testers_all_met_have_none_outstanding, a_failed_contract_is_incomplete, a_failed_contract_is_outstanding_with_paragraph_three, internal_testers_all_met_are_complete, a_refused_approval_is_outstanding_with_paragraph_two, a_failed_paragraph_one_duty_without_the_kind_is_incomplete, a_failed_paragraph_one_duty_without_the_kind_asks_the_kind_for_the_list, an_unsure_suitability_is_referred_with_the_present_tester_keys, an_unsure_suitability_is_referred_in_the_outstanding_query, a_missing_key_is_named_before_an_unsure_judgement, an_unknown_key_profile_has_one_problem_list, a_duplicate_tester_kind_is_one_duplicate_problem]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
