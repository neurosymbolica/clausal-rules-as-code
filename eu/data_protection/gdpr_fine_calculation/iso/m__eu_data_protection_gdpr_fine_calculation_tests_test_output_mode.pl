% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_gdpr_fine_calculation, [fine_starting_amount/3, fine_legal_maximum_check/3, fine_adjustment_factor/4, decide_gdpr_fine_calculation/2, gdpr_fine_calculation_status/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_fixtures, [gdpr_fine_calculation_profile_for/2]).

twelve_factors([action_to_mitigate_damage, degree_of_responsibility, previous_infringements, cooperation_with_supervisory_authority, manner_infringement_became_known, compliance_with_measures_previously_ordered, adherence_to_codes_of_conduct_or_certification, financial_benefit_from_infringement, effectiveness, proportionality, dissuasiveness, inability_to_pay]).

check_results(Subject, Results) :-
    gdpr_fine_calculation_profile_for(Subject, Profile),
    findall(Result, fine_legal_maximum_check(Profile, Result, _), Results).

starting_results(Subject, Results) :-
    gdpr_fine_calculation_profile_for(Subject, Profile),
    findall(Result, fine_starting_amount(Profile, Result, _), Results).

factor_pairs(Subject, Pairs) :-
    gdpr_fine_calculation_profile_for(Subject, Profile),
    twelve_factors(Factors),
    findall(Factor - Result, (member(Factor, Factors), fine_adjustment_factor(Profile, Factor, Result, _)), Pairs).

test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_fine_calculation_profile_for(lower_tier_at_maximum, Profile),
    findall(Status, gdpr_fine_calculation_status(Profile, Status), Statuses),
    Statuses == [amount_within_legal_maximum].
test(the_verdict_carries_a_citation) :-
    gdpr_fine_calculation_profile_for(lower_tier_at_maximum, Profile),
    decide_gdpr_fine_calculation(Profile, gdpr_fine_calculation_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(lower_tier_at_the_maximum_is_within_it) :-
    check_results(lower_tier_at_maximum, Results),
    Results == [amount_within_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount_for_non_undertaking, 1000000000))].
test(order_non_compliance_one_cent_above_exceeds_the_higher_maximum) :-
    check_results(order_non_compliance_one_cent_above_maximum, Results),
    Results == [amount_exceeds_legal_maximum(legal_maximum(single_infringement, higher_maximum_tier, fixed_amount_for_non_undertaking, 2000000000))].
test(the_tie_at_500_million_euros_gives_the_fixed_amount) :-
    check_results(turnover_tie_at_500_million_euros, Results),
    Results == [amount_exceeds_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000))].
test(one_euro_above_500_million_gives_the_percentage) :-
    check_results(turnover_one_euro_above_500_million_euros, Results),
    Results == [amount_within_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, percentage_of_turnover, 1000000002))].
test(the_gravest_of_several_above_its_maximum) :-
    check_results(gravest_of_several_above_maximum, Results),
    Results == [amount_exceeds_legal_maximum(legal_maximum(gravest_of_several_infringements, higher_maximum_tier, percentage_of_turnover, 4000000000))].
test(separate_fines_are_read_out_with_their_citations) :-
    gdpr_fine_calculation_profile_for(separate_fines_without_fault, Profile),
    findall(Result - Citations, fine_legal_maximum_check(Profile, Result, Citations), [separate_fine_for_each_infringement - Citations]),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2016_679_art_83_3), cite(edpb_gl_04_2022_para_45)], Sorted).
test(the_missing_keys_are_named_one_at_a_time) :-
    check_results(several_provisions_link_key_missing, [indeterminate([infringements_concern_same_or_linked_processing_operations])]),
    check_results(undertaking_key_missing, [indeterminate([infringer_is_undertaking])]),
    check_results(turnover_key_missing, [indeterminate([total_worldwide_annual_turnover_in_euros])]),
    check_results(proposed_amount_missing, [indeterminate([proposed_fine_amount_in_euro_cents])]).
test(an_unlisted_provision_is_read_out_as_a_referral) :-
    check_results(unlisted_provision, Results),
    Results == [needs_legal_review(not_governed_here([cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_6)]), [inputs_relied_on([infringed_provisions - [article_99]])])].
test(an_unsure_undertaking_is_read_out_with_its_pairs) :-
    check_results(undertaking_unsure, Results),
    Results == [needs_legal_review(open_textured(infringer_is_undertaking, cite(eu_reg_2016_679_art_83_4)), [inputs_relied_on([infringer_is_undertaking - unsure])])].
test(the_starting_amount_referral_also_carries_the_level) :-
    starting_results(undertaking_unsure, Results),
    Results == [needs_legal_review(open_textured(infringer_is_undertaking, cite(eu_reg_2016_679_art_83_4)), [inputs_relied_on([infringer_is_undertaking - unsure, infringement_seriousness_level - medium_seriousness])])].
test(the_third_band_adjustment) :-
    starting_results(turnover_band_three_at_50_million_euros, Results),
    Results == [starting_amount(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000), seriousness_range(medium_seriousness, 100000000, 200000000), turnover_adjustment_range(1500000, 20000000))].
test(the_fourth_band_adjustment) :-
    starting_results(turnover_band_four_one_euro_above_50_million_euros, Results),
    Results == [starting_amount(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000), seriousness_range(medium_seriousness, 100000000, 200000000), turnover_adjustment_range(8000000, 40000000))].
test(the_whole_cent_rounding_of_a_turnover_maximum) :-
    starting_results(higher_tier_turnover_above_500_million_euros, Results),
    Results == [starting_amount(legal_maximum(single_infringement, higher_maximum_tier, percentage_of_turnover, 2000000004), seriousness_range(medium_seriousness, 200000001, 400000000), no_turnover_adjustment_above_500_million_euros)].
test(the_gravest_starting_amount_with_its_citations) :-
    gdpr_fine_calculation_profile_for(gravest_of_several_at_maximum, Profile),
    findall(Result - Citations, fine_starting_amount(Profile, Result, Citations), [Result - Citations]),
    Result == starting_amount(legal_maximum(gravest_of_several_infringements, higher_maximum_tier, percentage_of_turnover, 4000000000), seriousness_range(high_seriousness, 800000000, 4000000000), no_turnover_adjustment_above_500_million_euros),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_5_a), cite(eu_reg_2016_679_art_83_3), cite(edpb_gl_04_2022_para_39), cite(edpb_gl_04_2022_para_43), cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_a), cite(eu_reg_2016_679_art_83_2_b), cite(eu_reg_2016_679_art_83_2_g), cite(edpb_gl_04_2022_para_60), cite(edpb_gl_04_2022_para_60_bullet3), cite(edpb_gl_04_2022_para_66), cite(edpb_gl_04_2022_para_66_bullet4)], Sorted).
test(every_factor_when_every_key_is_true) :-
    factor_pairs(factors_all_true, Pairs),
    Pairs == [action_to_mitigate_damage - may_be_mitigating, degree_of_responsibility - mitigating, previous_infringements - may_be_aggravating, cooperation_with_supervisory_authority - may_be_mitigating, manner_infringement_became_known - neutral, compliance_with_measures_previously_ordered - may_be_mitigating, adherence_to_codes_of_conduct_or_certification - may_be_aggravating, financial_benefit_from_infringement - may_be_aggravating, effectiveness - requirement_met, proportionality - requirement_met, dissuasiveness - requirement_met, inability_to_pay - reduction_may_be_considered].
test(every_factor_when_every_key_is_false) :-
    factor_pairs(factors_all_false, Pairs),
    Pairs == [action_to_mitigate_damage - no_effect_stated, degree_of_responsibility - likely_aggravating_or_neutral, previous_infringements - neutral, cooperation_with_supervisory_authority - neutral, manner_infringement_became_known - neutral, compliance_with_measures_previously_ordered - circumstance_does_not_arise, adherence_to_codes_of_conduct_or_certification - no_effect_stated, financial_benefit_from_infringement - no_effect_stated, effectiveness - further_adjustment_necessary, proportionality - further_adjustment_necessary, dissuasiveness - increase_may_be_considered, inability_to_pay - no_reduction_for_inability_to_pay].
test(the_mixed_factors) :-
    gdpr_fine_calculation_profile_for(factors_mixed, Profile),
    findall(Result, fine_adjustment_factor(Profile, manner_infringement_became_known, Result, _), [may_be_mitigating]),
    findall(Result, fine_adjustment_factor(Profile, compliance_with_measures_previously_ordered, Result, _), [not_mitigating]),
    findall(Result, fine_adjustment_factor(Profile, adherence_to_codes_of_conduct_or_certification, Result, _), [may_be_mitigating]),
    findall(Result, fine_adjustment_factor(Profile, action_to_mitigate_damage, Result, _), [indeterminate([appropriate_measures_taken_to_mitigate_damage])]).
test(an_unsure_commitment_is_read_out_with_every_present_key) :-
    gdpr_fine_calculation_profile_for(factors_commitment_unsure, Profile),
    findall(Result - Citations, fine_adjustment_factor(Profile, compliance_with_measures_previously_ordered, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(reinforced_commitment_beyond_measures_ordered, cite(eu_reg_2016_679_art_83_2_i)), [inputs_relied_on([measures_previously_ordered_on_same_subject_matter - true, previously_ordered_measures_complied_with - true, reinforced_commitment_beyond_measures_ordered - unsure])]) - []].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, lower_tier_at_the_maximum_is_within_it, order_non_compliance_one_cent_above_exceeds_the_higher_maximum, the_tie_at_500_million_euros_gives_the_fixed_amount, one_euro_above_500_million_gives_the_percentage, the_gravest_of_several_above_its_maximum, separate_fines_are_read_out_with_their_citations, the_missing_keys_are_named_one_at_a_time, an_unlisted_provision_is_read_out_as_a_referral, an_unsure_undertaking_is_read_out_with_its_pairs, the_starting_amount_referral_also_carries_the_level, the_third_band_adjustment, the_fourth_band_adjustment, the_whole_cent_rounding_of_a_turnover_maximum, the_gravest_starting_amount_with_its_citations, every_factor_when_every_key_is_true, every_factor_when_every_key_is_false, the_mixed_factors, an_unsure_commitment_is_read_out_with_every_present_key]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
