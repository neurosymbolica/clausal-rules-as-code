% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_gdpr_fine_calculation, [fine_starting_amount/3, fine_legal_maximum_check/3, fine_adjustment_factor/4, gdpr_fine_calculation_status/2, gdpr_fine_calculation_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_fixtures, [gdpr_fine_calculation_profile_for/2]).

check(Subject, Result, Citations) :-
    gdpr_fine_calculation_profile_for(Subject, Profile),
    fine_legal_maximum_check(Profile, Result, Citations).

starting(Subject, Result, Citations) :-
    gdpr_fine_calculation_profile_for(Subject, Profile),
    fine_starting_amount(Profile, Result, Citations).

factor(Subject, Factor, Result) :-
    gdpr_fine_calculation_profile_for(Subject, Profile),
    fine_adjustment_factor(Profile, Factor, Result, _).

test(the_status_table_has_a_near_miss_atom) :-
    gdpr_fine_calculation_status_values(StatusValues),
    member(amount_within_legal_maximum, StatusValues),
    member(amount_exceeds_legal_maximum, StatusValues).
test(at_the_maximum_is_within) :-
    check(lower_tier_at_maximum, amount_within_legal_maximum(_), _).
test(one_cent_above_exceeds) :-
    check(lower_tier_one_cent_above_maximum, amount_exceeds_legal_maximum(_), _).
test(order_non_compliance_at_the_maximum_is_within_and_cites_article_83_6) :-
    check(order_non_compliance_at_maximum, amount_within_legal_maximum(legal_maximum(_, higher_maximum_tier, _, _)), Citations),
    member(cite(eu_reg_2016_679_art_83_6), Citations).
test(the_tie_gives_the_fixed_amount) :-
    check(turnover_tie_at_500_million_euros, amount_exceeds_legal_maximum(legal_maximum(_, _, fixed_amount, _)), _).
test(one_euro_above_gives_the_percentage) :-
    check(turnover_one_euro_above_500_million_euros, amount_within_legal_maximum(legal_maximum(_, _, percentage_of_turnover, _)), _).
test(not_linked_gives_separate_fines) :-
    check(separate_fines_not_linked, separate_fine_for_each_infringement, _).
test(without_fault_gives_separate_fines) :-
    starting(separate_fines_without_fault, separate_fine_for_each_infringement, _).
test(linked_with_fault_is_the_gravest_of_several) :-
    check(gravest_of_several_at_maximum, amount_within_legal_maximum(legal_maximum(gravest_of_several_infringements, higher_maximum_tier, _, _)), _).
test(an_unlisted_provision_is_referred) :-
    check(unlisted_provision, needs_legal_review(not_governed_here(_), _), []).
test(a_listed_provision_is_answered) :-
    check(listed_provision_control, amount_within_legal_maximum(_), _).
test(an_unsure_undertaking_is_referred) :-
    starting(undertaking_unsure, needs_legal_review(open_textured(infringer_is_undertaking, _), _), []).
test(a_stated_undertaking_is_answered) :-
    starting(undertaking_stated_control, starting_amount(_, _, turnover_adjustment_range(_, _)), _).
test(a_negative_turnover_is_an_input_problem) :-
    check(negative_turnover, input_problems([wrong_type(total_worldwide_annual_turnover_in_euros)]), []).
test(a_zero_turnover_is_within_type) :-
    check(zero_turnover_control, amount_within_legal_maximum(legal_maximum(_, _, fixed_amount, 1000000000)), _).
test(an_undertaking_without_turnover_asks_for_it) :-
    check(turnover_key_missing, indeterminate([total_worldwide_annual_turnover_in_euros]), []).
test(a_non_undertaking_is_asked_for_the_proposed_amount) :-
    check(proposed_amount_missing, indeterminate([proposed_fine_amount_in_euro_cents]), []).
test(fifty_million_euros_is_in_the_third_band) :-
    starting(turnover_band_three_at_50_million_euros, _, Citations),
    member(cite(edpb_gl_04_2022_para_65_bullet3), Citations).
test(fifty_million_and_one_euros_is_in_the_fourth_band) :-
    starting(turnover_band_four_one_euro_above_50_million_euros, _, Citations),
    member(cite(edpb_gl_04_2022_para_66_bullet1), Citations).
test(non_compliance_may_be_aggravating_or_separate) :-
    factor(factors_non_compliance, compliance_with_measures_previously_ordered, may_be_aggravating_or_separate_infringement).
test(compliance_without_commitment_is_not_mitigating) :-
    factor(factors_mixed, compliance_with_measures_previously_ordered, not_mitigating).
test(a_missing_commitment_is_asked_for) :-
    factor(factors_commitment_missing, compliance_with_measures_previously_ordered, indeterminate([reinforced_commitment_beyond_measures_ordered])).
test(a_relevant_failure_to_comply_may_be_aggravating) :-
    factor(factors_all_true, adherence_to_codes_of_conduct_or_certification, may_be_aggravating).
test(own_motion_notification_without_duty_may_be_mitigating) :-
    factor(factors_mixed, manner_infringement_became_known, may_be_mitigating).
test(an_amount_that_is_not_dissuasive_may_be_increased) :-
    factor(factors_all_false, dissuasiveness, increase_may_be_considered).

test(at_the_maximum_does_not_exceed, fail) :-
    check(lower_tier_at_maximum, amount_exceeds_legal_maximum(_), _).
test(one_cent_above_is_not_within, fail) :-
    check(lower_tier_one_cent_above_maximum, amount_within_legal_maximum(_), _).
test(a_lower_tier_infringement_does_not_cite_article_83_6, fail) :-
    check(lower_tier_at_maximum, _, Citations),
    member(cite(eu_reg_2016_679_art_83_6), Citations).
test(order_non_compliance_one_cent_above_is_not_within, fail) :-
    check(order_non_compliance_one_cent_above_maximum, amount_within_legal_maximum(_), _).
test(the_tie_does_not_give_the_percentage, fail) :-
    check(turnover_tie_at_500_million_euros, amount_exceeds_legal_maximum(legal_maximum(_, _, percentage_of_turnover, _)), _).
test(one_euro_above_does_not_give_the_fixed_amount, fail) :-
    check(turnover_one_euro_above_500_million_euros, amount_within_legal_maximum(legal_maximum(_, _, fixed_amount, _)), _).
test(linked_with_fault_is_not_separate, fail) :-
    check(gravest_of_several_at_maximum, separate_fine_for_each_infringement, _).
test(the_gravest_above_its_maximum_is_not_within, fail) :-
    check(gravest_of_several_above_maximum, amount_within_legal_maximum(_), _).
test(a_listed_provision_is_not_referred, fail) :-
    check(listed_provision_control, needs_legal_review(_, _), _).
test(a_stated_undertaking_is_not_referred, fail) :-
    starting(undertaking_stated_control, needs_legal_review(_, _), _).
test(a_zero_turnover_is_not_an_input_problem, fail) :-
    check(zero_turnover_control, input_problems(_), _).
test(a_non_undertaking_is_not_asked_for_turnover, fail) :-
    check(proposed_amount_missing, indeterminate([total_worldwide_annual_turnover_in_euros]), _).
test(fifty_million_and_one_euros_is_not_in_the_third_band, fail) :-
    starting(turnover_band_four_one_euro_above_50_million_euros, _, Citations),
    member(cite(edpb_gl_04_2022_para_65_bullet3), Citations).
test(compliance_without_commitment_is_not_aggravating, fail) :-
    factor(factors_mixed, compliance_with_measures_previously_ordered, may_be_aggravating_or_separate_infringement).
test(a_missing_commitment_is_not_mitigating, fail) :-
    factor(factors_commitment_missing, compliance_with_measures_previously_ordered, may_be_mitigating).
test(adherence_without_relevant_failure_is_not_aggravating, fail) :-
    factor(factors_mixed, adherence_to_codes_of_conduct_or_certification, may_be_aggravating).
test(notification_under_a_specific_duty_is_not_mitigating, fail) :-
    factor(factors_all_true, manner_infringement_became_known, may_be_mitigating).
test(a_dissuasive_amount_is_not_increased, fail) :-
    factor(factors_all_true, dissuasiveness, increase_may_be_considered).
test(the_baseline_profile_yields_no_other_table_status, fail) :-
    gdpr_fine_calculation_profile_for(lower_tier_at_maximum, Profile),
    gdpr_fine_calculation_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, amount_within_legal_maximum),
    gdpr_fine_calculation_status(Profile, Other).

cp_test_names([the_status_table_has_a_near_miss_atom, at_the_maximum_is_within, one_cent_above_exceeds, order_non_compliance_at_the_maximum_is_within_and_cites_article_83_6, the_tie_gives_the_fixed_amount, one_euro_above_gives_the_percentage, not_linked_gives_separate_fines, without_fault_gives_separate_fines, linked_with_fault_is_the_gravest_of_several, an_unlisted_provision_is_referred, a_listed_provision_is_answered, an_unsure_undertaking_is_referred, a_stated_undertaking_is_answered, a_negative_turnover_is_an_input_problem, a_zero_turnover_is_within_type, an_undertaking_without_turnover_asks_for_it, a_non_undertaking_is_asked_for_the_proposed_amount, fifty_million_euros_is_in_the_third_band, fifty_million_and_one_euros_is_in_the_fourth_band, non_compliance_may_be_aggravating_or_separate, compliance_without_commitment_is_not_mitigating, a_missing_commitment_is_asked_for, a_relevant_failure_to_comply_may_be_aggravating, own_motion_notification_without_duty_may_be_mitigating, an_amount_that_is_not_dissuasive_may_be_increased]).
cp_test_fail_names([at_the_maximum_does_not_exceed, one_cent_above_is_not_within, a_lower_tier_infringement_does_not_cite_article_83_6, order_non_compliance_one_cent_above_is_not_within, the_tie_does_not_give_the_percentage, one_euro_above_does_not_give_the_fixed_amount, linked_with_fault_is_not_separate, the_gravest_above_its_maximum_is_not_within, a_listed_provision_is_not_referred, a_stated_undertaking_is_not_referred, a_zero_turnover_is_not_an_input_problem, a_non_undertaking_is_not_asked_for_turnover, fifty_million_and_one_euros_is_not_in_the_third_band, compliance_without_commitment_is_not_aggravating, a_missing_commitment_is_not_mitigating, adherence_without_relevant_failure_is_not_aggravating, notification_under_a_specific_duty_is_not_mitigating, a_dissuasive_amount_is_not_increased, the_baseline_profile_yields_no_other_table_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
