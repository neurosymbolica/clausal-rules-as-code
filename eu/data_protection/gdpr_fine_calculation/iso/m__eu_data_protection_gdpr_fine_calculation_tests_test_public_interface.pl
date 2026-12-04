% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_gdpr_fine_calculation, [fine_starting_amount/3, fine_legal_maximum_check/3, fine_adjustment_factor/4, decide_gdpr_fine_calculation/2, gdpr_fine_calculation_status/2, gdpr_fine_calculation_checklist/2, gdpr_fine_calculation_decision_resolvable/1, gdpr_fine_calculation_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_kernel, [gdpr_fine_calculation_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_queries, [gdpr_fine_calculation_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_fixtures, [gdpr_fine_calculation_subject/1, gdpr_fine_calculation_profile_for/2, gdpr_fine_calculation_assess/2]).

single_check_answer(Subject, Result, Citations) :-
    findall(FoundResult - FoundCitations, gdpr_fine_calculation_assess(Subject, gdpr_fine_calculation_verdict(FoundResult, FoundCitations)), Answers),
    Answers = [Result - Citations].

single_starting_answer(Subject, Result, Citations) :-
    gdpr_fine_calculation_profile_for(Subject, Profile),
    findall(FoundResult - FoundCitations, fine_starting_amount(Profile, FoundResult, FoundCitations), Answers),
    Answers = [Result - Citations].

single_factor_answer(Subject, Factor, Result, Citations) :-
    gdpr_fine_calculation_profile_for(Subject, Profile),
    findall(FoundResult - FoundCitations, fine_adjustment_factor(Profile, Factor, FoundResult, FoundCitations), Answers),
    Answers = [Result - Citations].

same_citations(Citations, Expected) :-
    sort(Citations, Sorted),
    sort(Expected, Sorted).

check_expectation(lower_tier_at_maximum, amount_within_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount_for_non_undertaking, 1000000000)), [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(edpb_gl_04_2022_para_113)]).
check_expectation(lower_tier_one_cent_above_maximum, amount_exceeds_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount_for_non_undertaking, 1000000000)), [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(edpb_gl_04_2022_para_113)]).
check_expectation(order_non_compliance_at_maximum, amount_within_legal_maximum(legal_maximum(single_infringement, higher_maximum_tier, fixed_amount_for_non_undertaking, 2000000000)), [cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_6), cite(eu_reg_2016_679_art_83_5_e), cite(edpb_gl_04_2022_para_113)]).
check_expectation(order_non_compliance_one_cent_above_maximum, amount_exceeds_legal_maximum(legal_maximum(single_infringement, higher_maximum_tier, fixed_amount_for_non_undertaking, 2000000000)), [cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_6), cite(eu_reg_2016_679_art_83_5_e), cite(edpb_gl_04_2022_para_113)]).
check_expectation(turnover_tie_at_500_million_euros, amount_exceeds_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000)), [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(edpb_gl_04_2022_para_113)]).
check_expectation(turnover_one_euro_above_500_million_euros, amount_within_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, percentage_of_turnover, 1000000002)), [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(edpb_gl_04_2022_para_113)]).
check_expectation(higher_tier_turnover_above_500_million_euros, amount_within_legal_maximum(legal_maximum(single_infringement, higher_maximum_tier, percentage_of_turnover, 2000000004)), [cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_5_a), cite(edpb_gl_04_2022_para_113)]).
check_expectation(gravest_of_several_above_maximum, amount_exceeds_legal_maximum(legal_maximum(gravest_of_several_infringements, higher_maximum_tier, percentage_of_turnover, 4000000000)), [cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_5_a), cite(eu_reg_2016_679_art_83_3), cite(edpb_gl_04_2022_para_39), cite(edpb_gl_04_2022_para_43), cite(edpb_gl_04_2022_para_113)]).
check_expectation(gravest_of_several_at_maximum, amount_within_legal_maximum(legal_maximum(gravest_of_several_infringements, higher_maximum_tier, percentage_of_turnover, 4000000000)), [cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_5_a), cite(eu_reg_2016_679_art_83_3), cite(edpb_gl_04_2022_para_39), cite(edpb_gl_04_2022_para_43), cite(edpb_gl_04_2022_para_113)]).
check_expectation(separate_fines_not_linked, separate_fine_for_each_infringement, [cite(eu_reg_2016_679_art_83_3), cite(edpb_gl_04_2022_para_45)]).
check_expectation(separate_fines_without_fault, separate_fine_for_each_infringement, [cite(eu_reg_2016_679_art_83_3), cite(edpb_gl_04_2022_para_45)]).
check_expectation(several_provisions_link_key_missing, indeterminate([infringements_concern_same_or_linked_processing_operations]), []).
check_expectation(undertaking_key_missing, indeterminate([infringer_is_undertaking]), []).
check_expectation(turnover_key_missing, indeterminate([total_worldwide_annual_turnover_in_euros]), []).
check_expectation(proposed_amount_missing, indeterminate([proposed_fine_amount_in_euro_cents]), []).
check_expectation(unlisted_provision, needs_legal_review(not_governed_here([cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_6)]), [inputs_relied_on([infringed_provisions - [article_99]])]), []).
check_expectation(listed_provision_control, amount_within_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount_for_non_undertaking, 1000000000)), [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(edpb_gl_04_2022_para_113)]).
check_expectation(undertaking_unsure, needs_legal_review(open_textured(infringer_is_undertaking, cite(eu_reg_2016_679_art_83_4)), [inputs_relied_on([infringer_is_undertaking - unsure])]), []).
check_expectation(undertaking_stated_control, amount_within_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000)), [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(edpb_gl_04_2022_para_113)]).
check_expectation(turnover_band_three_at_50_million_euros, amount_within_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000)), [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(edpb_gl_04_2022_para_113)]).
check_expectation(turnover_band_four_one_euro_above_50_million_euros, amount_within_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000)), [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(edpb_gl_04_2022_para_113)]).
check_expectation(negative_turnover, input_problems([wrong_type(total_worldwide_annual_turnover_in_euros)]), []).
check_expectation(zero_turnover_control, amount_within_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000)), [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(edpb_gl_04_2022_para_113)]).
check_expectation(duplicate_undertaking_key, input_problems([duplicate_key(infringer_is_undertaking)]), []).
check_expectation(factors_all_true, indeterminate([infringed_provisions]), []).
check_expectation(factors_all_false, indeterminate([infringed_provisions]), []).
check_expectation(factors_mixed, indeterminate([infringed_provisions]), []).
check_expectation(factors_non_compliance, indeterminate([infringed_provisions]), []).
check_expectation(factors_commitment_unsure, indeterminate([infringed_provisions]), []).
check_expectation(factors_commitment_missing, indeterminate([infringed_provisions]), []).

check_expectations_hold([]).
check_expectations_hold([Subject|Subjects]) :-
    check_expectation(Subject, Expected, ExpectedCitations),
    single_check_answer(Subject, Result, Citations),
    Result = Expected,
    same_citations(Citations, ExpectedCitations),
    check_expectations_hold(Subjects).

factor_expectation(factors_all_true, action_to_mitigate_damage, may_be_mitigating).
factor_expectation(factors_all_true, degree_of_responsibility, mitigating).
factor_expectation(factors_all_true, previous_infringements, may_be_aggravating).
factor_expectation(factors_all_true, cooperation_with_supervisory_authority, may_be_mitigating).
factor_expectation(factors_all_true, manner_infringement_became_known, neutral).
factor_expectation(factors_all_true, compliance_with_measures_previously_ordered, may_be_mitigating).
factor_expectation(factors_all_true, adherence_to_codes_of_conduct_or_certification, may_be_aggravating).
factor_expectation(factors_all_true, financial_benefit_from_infringement, may_be_aggravating).
factor_expectation(factors_all_true, effectiveness, requirement_met).
factor_expectation(factors_all_true, proportionality, requirement_met).
factor_expectation(factors_all_true, dissuasiveness, requirement_met).
factor_expectation(factors_all_true, inability_to_pay, reduction_may_be_considered).
factor_expectation(factors_all_false, action_to_mitigate_damage, no_effect_stated).
factor_expectation(factors_all_false, degree_of_responsibility, likely_aggravating_or_neutral).
factor_expectation(factors_all_false, previous_infringements, neutral).
factor_expectation(factors_all_false, cooperation_with_supervisory_authority, neutral).
factor_expectation(factors_all_false, manner_infringement_became_known, neutral).
factor_expectation(factors_all_false, compliance_with_measures_previously_ordered, circumstance_does_not_arise).
factor_expectation(factors_all_false, adherence_to_codes_of_conduct_or_certification, no_effect_stated).
factor_expectation(factors_all_false, financial_benefit_from_infringement, no_effect_stated).
factor_expectation(factors_all_false, effectiveness, further_adjustment_necessary).
factor_expectation(factors_all_false, proportionality, further_adjustment_necessary).
factor_expectation(factors_all_false, dissuasiveness, increase_may_be_considered).
factor_expectation(factors_all_false, inability_to_pay, no_reduction_for_inability_to_pay).
factor_expectation(factors_mixed, manner_infringement_became_known, may_be_mitigating).
factor_expectation(factors_mixed, compliance_with_measures_previously_ordered, not_mitigating).
factor_expectation(factors_mixed, adherence_to_codes_of_conduct_or_certification, may_be_mitigating).
factor_expectation(factors_non_compliance, compliance_with_measures_previously_ordered, may_be_aggravating_or_separate_infringement).

factor_expectations_hold([]).
factor_expectations_hold([Subject - Factor - Effect|Expectations]) :-
    single_factor_answer(Subject, Factor, Result, Citations),
    Result = Effect,
    Citations = [_|_],
    factor_expectations_hold(Expectations).

each_subject_one_verdict([]).
each_subject_one_verdict([Subject|Subjects]) :-
    findall(Verdict, gdpr_fine_calculation_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1),
    each_subject_one_verdict(Subjects).

each_subject_checklist_non_empty([]).
each_subject_checklist_non_empty([Subject|Subjects]) :-
    gdpr_fine_calculation_profile_for(Subject, Profile),
    gdpr_fine_calculation_checklist(Profile, [_|_]),
    gdpr_fine_calculation_decision_resolvable(Profile),
    each_subject_checklist_non_empty(Subjects).

test(every_subject_has_its_expected_verdict) :-
    findall(Subject, gdpr_fine_calculation_subject(Subject), Subjects),
    length(Subjects, 30),
    check_expectations_hold(Subjects).
test(every_subject_resolves_exactly_once) :-
    findall(Subject, gdpr_fine_calculation_subject(Subject), Subjects),
    each_subject_one_verdict(Subjects).
test(every_subject_has_a_non_empty_checklist) :-
    findall(Subject, gdpr_fine_calculation_subject(Subject), Subjects),
    each_subject_checklist_non_empty(Subjects).
test(every_status_is_a_declared_status_value) :-
    gdpr_fine_calculation_status_values(StatusValues),
    findall(Status, (gdpr_fine_calculation_subject(Subject), gdpr_fine_calculation_profile_for(Subject, Profile), gdpr_fine_calculation_status(Profile, Status)), Statuses),
    sort(Statuses, Distinct),
    subtract(Distinct, StatusValues, Undeclared),
    Undeclared == [].
test(every_factor_expectation_holds) :-
    findall(Subject - Factor - Effect, factor_expectation(Subject, Factor, Effect), Expectations),
    length(Expectations, 28),
    factor_expectations_hold(Expectations).
test(at_the_lower_maximum_is_within) :-
    single_check_answer(lower_tier_at_maximum, amount_within_legal_maximum(_), _).
test(one_cent_above_the_lower_maximum_exceeds) :-
    single_check_answer(lower_tier_one_cent_above_maximum, amount_exceeds_legal_maximum(_), _).
test(the_turnover_tie_keeps_the_fixed_amount) :-
    single_check_answer(turnover_tie_at_500_million_euros, amount_exceeds_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000)), _).
test(one_euro_above_the_tie_uses_the_percentage) :-
    single_check_answer(turnover_one_euro_above_500_million_euros, amount_within_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, percentage_of_turnover, 1000000002)), _).
test(gravest_of_several_one_cent_above_exceeds) :-
    single_check_answer(gravest_of_several_above_maximum, amount_exceeds_legal_maximum(legal_maximum(gravest_of_several_infringements, higher_maximum_tier, percentage_of_turnover, 4000000000)), _).
test(gravest_of_several_at_the_maximum_is_within) :-
    single_check_answer(gravest_of_several_at_maximum, amount_within_legal_maximum(legal_maximum(gravest_of_several_infringements, higher_maximum_tier, percentage_of_turnover, 4000000000)), _).
test(not_linked_gives_separate_fines) :-
    single_check_answer(separate_fines_not_linked, separate_fine_for_each_infringement, _).
test(without_fault_gives_separate_fines) :-
    single_check_answer(separate_fines_without_fault, separate_fine_for_each_infringement, _).
test(an_unlisted_provision_is_referred) :-
    single_check_answer(unlisted_provision, needs_legal_review(not_governed_here(_), _), []).
test(a_listed_provision_is_within) :-
    single_check_answer(listed_provision_control, amount_within_legal_maximum(_), _).
test(an_unsure_undertaking_is_referred) :-
    single_check_answer(undertaking_unsure, needs_legal_review(open_textured(infringer_is_undertaking, cite(eu_reg_2016_679_art_83_4)), _), []).
test(a_negative_turnover_is_an_input_problem) :-
    single_check_answer(negative_turnover, input_problems([wrong_type(total_worldwide_annual_turnover_in_euros)]), []).
test(the_status_projection_names_the_result) :-
    gdpr_fine_calculation_profile_for(lower_tier_one_cent_above_maximum, Profile),
    gdpr_fine_calculation_status(Profile, amount_exceeds_legal_maximum).
test(the_status_projection_of_separate_fines) :-
    gdpr_fine_calculation_profile_for(separate_fines_not_linked, Profile),
    gdpr_fine_calculation_status(Profile, separate_fine_for_each_infringement).
test(the_facade_verdict_is_the_legal_maximum_check) :-
    gdpr_fine_calculation_profile_for(order_non_compliance_at_maximum, Profile),
    decide_gdpr_fine_calculation(Profile, gdpr_fine_calculation_verdict(Result, Citations)),
    fine_legal_maximum_check(Profile, Result, Citations).
test(the_non_undertaking_starting_amount) :-
    single_starting_answer(lower_tier_at_maximum, Result, Citations),
    Result = starting_amount(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount_for_non_undertaking, 1000000000), seriousness_range(low_seriousness, 0, 100000000), no_turnover_adjustment_stated_for_non_undertaking),
    same_citations(Citations, [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_a), cite(eu_reg_2016_679_art_83_2_b), cite(eu_reg_2016_679_art_83_2_g), cite(edpb_gl_04_2022_para_60), cite(edpb_gl_04_2022_para_60_bullet1)]).
test(the_tie_is_in_the_sixth_band) :-
    single_starting_answer(turnover_tie_at_500_million_euros, Result, Citations),
    Result = starting_amount(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000), seriousness_range(low_seriousness, 0, 100000000), turnover_adjustment_range(0, 100000000)),
    same_citations(Citations, [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_a), cite(eu_reg_2016_679_art_83_2_b), cite(eu_reg_2016_679_art_83_2_g), cite(edpb_gl_04_2022_para_60), cite(edpb_gl_04_2022_para_60_bullet1), cite(edpb_gl_04_2022_para_66), cite(edpb_gl_04_2022_para_66_bullet3)]).
test(one_euro_above_the_tie_has_no_adjustment) :-
    single_starting_answer(turnover_one_euro_above_500_million_euros, Result, Citations),
    Result = starting_amount(legal_maximum(single_infringement, lower_maximum_tier, percentage_of_turnover, 1000000002), seriousness_range(low_seriousness, 0, 100000000), no_turnover_adjustment_above_500_million_euros),
    member(cite(edpb_gl_04_2022_para_66_bullet4), Citations).
test(the_higher_tier_range_rounds_inwards) :-
    single_starting_answer(higher_tier_turnover_above_500_million_euros, starting_amount(legal_maximum(single_infringement, higher_maximum_tier, percentage_of_turnover, 2000000004), seriousness_range(medium_seriousness, 200000001, 400000000), no_turnover_adjustment_above_500_million_euros), _).
test(the_gravest_starting_amount) :-
    single_starting_answer(gravest_of_several_at_maximum, Result, Citations),
    Result = starting_amount(legal_maximum(gravest_of_several_infringements, higher_maximum_tier, percentage_of_turnover, 4000000000), seriousness_range(high_seriousness, 800000000, 4000000000), no_turnover_adjustment_above_500_million_euros),
    same_citations(Citations, [cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_5_a), cite(eu_reg_2016_679_art_83_3), cite(edpb_gl_04_2022_para_39), cite(edpb_gl_04_2022_para_43), cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_a), cite(eu_reg_2016_679_art_83_2_b), cite(eu_reg_2016_679_art_83_2_g), cite(edpb_gl_04_2022_para_60), cite(edpb_gl_04_2022_para_60_bullet3), cite(edpb_gl_04_2022_para_66), cite(edpb_gl_04_2022_para_66_bullet4)]).
test(fifty_million_euros_is_in_the_third_band) :-
    single_starting_answer(turnover_band_three_at_50_million_euros, Result, Citations),
    Result = starting_amount(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000), seriousness_range(medium_seriousness, 100000000, 200000000), turnover_adjustment_range(1500000, 20000000)),
    member(cite(edpb_gl_04_2022_para_65_bullet3), Citations).
test(one_euro_above_fifty_million_is_in_the_fourth_band) :-
    single_starting_answer(turnover_band_four_one_euro_above_50_million_euros, Result, Citations),
    Result = starting_amount(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000), seriousness_range(medium_seriousness, 100000000, 200000000), turnover_adjustment_range(8000000, 40000000)),
    member(cite(edpb_gl_04_2022_para_66_bullet1), Citations).
test(the_starting_amount_reads_the_level_not_the_amount) :-
    single_starting_answer(proposed_amount_missing, starting_amount(_, seriousness_range(low_seriousness, 0, 100000000), _), _).
test(the_check_asks_for_the_amount) :-
    single_check_answer(proposed_amount_missing, indeterminate([proposed_fine_amount_in_euro_cents]), []).
test(the_unsure_undertaking_starting_referral_carries_the_level) :-
    single_starting_answer(undertaking_unsure, needs_legal_review(open_textured(infringer_is_undertaking, cite(eu_reg_2016_679_art_83_4)), [inputs_relied_on([infringer_is_undertaking - unsure, infringement_seriousness_level - medium_seriousness])]), []).
test(the_dissuasiveness_citations) :-
    single_factor_answer(factors_all_true, dissuasiveness, requirement_met, Citations),
    same_citations(Citations, [cite(eu_reg_2016_679_art_83_1), cite(edpb_gl_04_2022_para_132), cite(edpb_gl_04_2022_para_134), cite(edpb_gl_04_2022_para_144)]).
test(non_compliance_may_be_aggravating_or_separate) :-
    single_factor_answer(factors_non_compliance, compliance_with_measures_previously_ordered, may_be_aggravating_or_separate_infringement, _).
test(an_unsure_commitment_is_referred_with_all_present_keys) :-
    single_factor_answer(factors_commitment_unsure, compliance_with_measures_previously_ordered, needs_legal_review(open_textured(reinforced_commitment_beyond_measures_ordered, cite(eu_reg_2016_679_art_83_2_i)), [inputs_relied_on([measures_previously_ordered_on_same_subject_matter - true, previously_ordered_measures_complied_with - true, reinforced_commitment_beyond_measures_ordered - unsure])]), []).
test(a_missing_commitment_is_asked_for) :-
    single_factor_answer(factors_commitment_missing, compliance_with_measures_previously_ordered, indeterminate([reinforced_commitment_beyond_measures_ordered]), []).
test(a_factor_that_is_not_one_of_the_twelve) :-
    fine_adjustment_factor([], not_a_factor_atom, input_problems([wrong_type(factor)]), []).
test(a_profile_problem_comes_before_the_factor_problem) :-
    fine_adjustment_factor([attribute(calculated_amount_is_effective, maybe)], not_a_factor_atom, input_problems([wrong_type(calculated_amount_is_effective), wrong_type(factor)]), []).
test(the_checklist_carries_the_citations_of_the_check) :-
    gdpr_fine_calculation_profile_for(gravest_of_several_at_maximum, Profile),
    gdpr_fine_calculation_checklist(Profile, Items),
    length(Items, 14),
    member(item(legal_maximum_check, amount_within_legal_maximum(_), Citations), Items),
    member(cite(edpb_gl_04_2022_para_113), Citations),
    member(item(starting_amount, starting_amount(_, _, _), StartingCitations), Items),
    member(cite(edpb_gl_04_2022_para_60_bullet3), StartingCitations).
test(a_well_formed_profile_has_no_problem) :-
    gdpr_fine_calculation_profile_for(gravest_of_several_at_maximum, Profile),
    gdpr_fine_calculation_input_problems(Profile, []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    gdpr_fine_calculation_input_problems(_, [wrong_type(profile)]).
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    gdpr_fine_calculation_input_problems([attribute(UnboundKey, 1), attribute(UnboundKey, 2)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == UnboundKey.
test(a_duplicate_key_is_never_also_a_wrong_type) :-
    gdpr_fine_calculation_input_problems([attribute(infringer_is_undertaking, true), attribute(infringer_is_undertaking, 7)], [duplicate_key(infringer_is_undertaking)]).
test(what_if_one_cent_above_the_maximum) :-
    gdpr_fine_calculation_profile_for(lower_tier_at_maximum, Profile),
    gdpr_fine_calculation_what_if(Profile, proposed_fine_amount_in_euro_cents, 1000000001, amount_exceeds_legal_maximum).
test(what_if_the_infringements_are_linked) :-
    gdpr_fine_calculation_profile_for(separate_fines_not_linked, Profile),
    gdpr_fine_calculation_what_if(Profile, infringements_concern_same_or_linked_processing_operations, true, indeterminate).

test(at_the_lower_maximum_does_not_exceed, fail) :-
    single_check_answer(lower_tier_at_maximum, amount_exceeds_legal_maximum(_), _).
test(one_cent_above_the_lower_maximum_is_not_within, fail) :-
    single_check_answer(lower_tier_one_cent_above_maximum, amount_within_legal_maximum(_), _).
test(the_turnover_tie_is_not_the_percentage, fail) :-
    single_check_answer(turnover_tie_at_500_million_euros, _, _),
    gdpr_fine_calculation_assess(turnover_tie_at_500_million_euros, gdpr_fine_calculation_verdict(amount_exceeds_legal_maximum(legal_maximum(_, _, percentage_of_turnover, _)), _)).
test(gravest_of_several_is_not_separate_fines, fail) :-
    single_check_answer(gravest_of_several_at_maximum, separate_fine_for_each_infringement, _).
test(a_listed_provision_is_not_referred, fail) :-
    single_check_answer(listed_provision_control, needs_legal_review(_, _), _).
test(a_stated_undertaking_is_not_referred, fail) :-
    single_check_answer(undertaking_stated_control, needs_legal_review(_, _), _).
test(a_zero_turnover_is_not_an_input_problem, fail) :-
    single_check_answer(zero_turnover_control, input_problems(_), _).
test(fifty_million_euros_is_not_in_the_fourth_band, fail) :-
    single_starting_answer(turnover_band_three_at_50_million_euros, _, Citations),
    member(cite(edpb_gl_04_2022_para_66_bullet1), Citations).
test(non_compliance_is_not_mitigating, fail) :-
    single_factor_answer(factors_non_compliance, compliance_with_measures_previously_ordered, may_be_mitigating, _).

cp_test_names([every_subject_has_its_expected_verdict, every_subject_resolves_exactly_once, every_subject_has_a_non_empty_checklist, every_status_is_a_declared_status_value, every_factor_expectation_holds, at_the_lower_maximum_is_within, one_cent_above_the_lower_maximum_exceeds, the_turnover_tie_keeps_the_fixed_amount, one_euro_above_the_tie_uses_the_percentage, gravest_of_several_one_cent_above_exceeds, gravest_of_several_at_the_maximum_is_within, not_linked_gives_separate_fines, without_fault_gives_separate_fines, an_unlisted_provision_is_referred, a_listed_provision_is_within, an_unsure_undertaking_is_referred, a_negative_turnover_is_an_input_problem, the_status_projection_names_the_result, the_status_projection_of_separate_fines, the_facade_verdict_is_the_legal_maximum_check, the_non_undertaking_starting_amount, the_tie_is_in_the_sixth_band, one_euro_above_the_tie_has_no_adjustment, the_higher_tier_range_rounds_inwards, the_gravest_starting_amount, fifty_million_euros_is_in_the_third_band, one_euro_above_fifty_million_is_in_the_fourth_band, the_starting_amount_reads_the_level_not_the_amount, the_check_asks_for_the_amount, the_unsure_undertaking_starting_referral_carries_the_level, the_dissuasiveness_citations, non_compliance_may_be_aggravating_or_separate, an_unsure_commitment_is_referred_with_all_present_keys, a_missing_commitment_is_asked_for, a_factor_that_is_not_one_of_the_twelve, a_profile_problem_comes_before_the_factor_problem, the_checklist_carries_the_citations_of_the_check, a_well_formed_profile_has_no_problem, an_unbound_profile_is_not_an_attribute_list, the_same_unbound_key_twice_is_one_unknown_key, a_duplicate_key_is_never_also_a_wrong_type, what_if_one_cent_above_the_maximum, what_if_the_infringements_are_linked]).
cp_test_fail_names([at_the_lower_maximum_does_not_exceed, one_cent_above_the_lower_maximum_is_not_within, the_turnover_tie_is_not_the_percentage, gravest_of_several_is_not_separate_fines, a_listed_provision_is_not_referred, a_stated_undertaking_is_not_referred, a_zero_turnover_is_not_an_input_problem, fifty_million_euros_is_not_in_the_fourth_band, non_compliance_is_not_mitigating]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
