% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_kernel, [gdpr_fine_calculation_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_citations, [citation/2, implements/1]).

test(the_starting_amount_term_builds_and_destructures) :-
    Result = starting_amount(legal_maximum(single_infringement, higher_maximum_tier, fixed_amount, 2000000000), seriousness_range(low_seriousness, 0, 200000000), turnover_adjustment_range(0, 80000000)),
    Result = starting_amount(Maximum, Seriousness, Adjustment),
    Maximum = legal_maximum(Mode, Tier, Basis, CapInEuroCents),
    Mode == single_infringement,
    Tier == higher_maximum_tier,
    Basis == fixed_amount,
    CapInEuroCents =:= 2000000000,
    Seriousness = seriousness_range(Level, LowerInEuroCents, UpperInEuroCents),
    Level == low_seriousness,
    LowerInEuroCents =:= 0,
    UpperInEuroCents =:= 200000000,
    Adjustment = turnover_adjustment_range(AdjustedLowerInEuroCents, AdjustedUpperInEuroCents),
    AdjustedLowerInEuroCents =:= 0,
    AdjustedUpperInEuroCents =:= 80000000.
test(the_legal_maximum_check_terms_build_and_destructure) :-
    Maximum = legal_maximum(gravest_of_several_infringements, lower_maximum_tier, percentage_of_turnover, 1200000000),
    Within = amount_within_legal_maximum(Maximum),
    Exceeds = amount_exceeds_legal_maximum(Maximum),
    Within = amount_within_legal_maximum(legal_maximum(WithinMode, _, _, WithinCap)),
    Exceeds = amount_exceeds_legal_maximum(legal_maximum(_, ExceedsTier, ExceedsBasis, _)),
    WithinMode == gravest_of_several_infringements,
    WithinCap =:= 1200000000,
    ExceedsTier == lower_maximum_tier,
    ExceedsBasis == percentage_of_turnover,
    dif(Within, Exceeds).
test(the_open_textured_referral_term_builds_and_destructures) :-
    Result = needs_legal_review(open_textured(infringer_is_undertaking, cite(eu_reg_2016_679_art_83_4)), [inputs_relied_on([infringer_is_undertaking - unsure])]),
    Result = needs_legal_review(Reason, [inputs_relied_on(Pairs)]),
    Reason = open_textured(Input, cite(CitationKey)),
    Input == infringer_is_undertaking,
    CitationKey == eu_reg_2016_679_art_83_4,
    Pairs == [infringer_is_undertaking - unsure],
    citation(CitationKey, _Record).
test(the_not_governed_here_referral_term_builds_and_destructures) :-
    Result = needs_legal_review(not_governed_here([cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_6)]), [inputs_relied_on([infringed_provisions - [article_99]])]),
    Result = needs_legal_review(not_governed_here(Citations), [inputs_relied_on(Pairs)]),
    Citations == [cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_5), cite(eu_reg_2016_679_art_83_6)],
    Pairs == [infringed_provisions - [article_99]].
test(the_indeterminate_status_names_one_key) :-
    Result = indeterminate([infringer_is_undertaking]),
    Result = indeterminate([MissingKey]),
    MissingKey == infringer_is_undertaking.
test(the_final_answer_atoms_are_distinct) :-
    dif(separate_fine_for_each_infringement, single_infringement),
    dif(single_infringement, gravest_of_several_infringements),
    dif(lower_maximum_tier, higher_maximum_tier),
    dif(fixed_amount, percentage_of_turnover),
    dif(percentage_of_turnover, fixed_amount_for_non_undertaking),
    dif(fixed_amount, fixed_amount_for_non_undertaking),
    dif(low_seriousness, medium_seriousness),
    dif(medium_seriousness, high_seriousness),
    dif(low_seriousness, high_seriousness),
    dif(no_turnover_adjustment_above_500_million_euros, no_turnover_adjustment_stated_for_non_undertaking).
test(the_fourteen_effect_atoms_are_distinct) :-
    Effects = [may_be_mitigating, mitigating, may_be_aggravating, likely_aggravating_or_neutral, neutral, not_mitigating, may_be_aggravating_or_separate_infringement, no_effect_stated, circumstance_does_not_arise, requirement_met, further_adjustment_necessary, increase_may_be_considered, reduction_may_be_considered, no_reduction_for_inability_to_pay],
    sort(Effects, Distinct),
    length(Effects, Count),
    length(Distinct, Count),
    Count #= 14.
test(the_twelve_factor_atoms_are_distinct) :-
    Factors = [action_to_mitigate_damage, degree_of_responsibility, previous_infringements, cooperation_with_supervisory_authority, manner_infringement_became_known, compliance_with_measures_previously_ordered, adherence_to_codes_of_conduct_or_certification, financial_benefit_from_infringement, effectiveness, proportionality, dissuasiveness, inability_to_pay],
    sort(Factors, Distinct),
    length(Factors, Count),
    length(Distinct, Count),
    Count #= 12.
test(the_status_constructors_are_distinct) :-
    dif(indeterminate([infringed_provisions]), input_problems([wrong_type(profile)])),
    dif(unknown_key(infringed_provisions), wrong_type(infringed_provisions)),
    dif(wrong_type(infringed_provisions), duplicate_key(infringed_provisions)).
test(the_lower_maximum_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_83_4, _Record).
test(the_seriousness_citation_is_recorded) :-
    citation(edpb_gl_04_2022_para_60, _Record).
test(implements_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2016_679_art_83_3).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, gdpr_fine_calculation_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(infringed_provisions, [article_6, article_32]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 500000001), attribute(infringement_seriousness_level, medium_seriousness)],
    findall(Problems, gdpr_fine_calculation_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    findall(Problems, gdpr_fine_calculation_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_negative_turnover_is_wrong_type) :-
    Profile = [attribute(total_worldwide_annual_turnover_in_euros, -1)],
    findall(Problems, gdpr_fine_calculation_input_problems(Profile, Problems), Answers),
    Answers == [[wrong_type(total_worldwide_annual_turnover_in_euros)]].
test(a_repeated_key_is_duplicate_key) :-
    Profile = [attribute(infringer_is_undertaking, true), attribute(infringer_is_undertaking, true)],
    findall(Problems, gdpr_fine_calculation_input_problems(Profile, Problems), Answers),
    Answers == [[duplicate_key(infringer_is_undertaking)]].
test(a_key_outside_the_contract_is_unknown_key) :-
    Profile = [attribute(turnover_band, small)],
    findall(Problems, gdpr_fine_calculation_input_problems(Profile, Problems), Answers),
    Answers == [[unknown_key(turnover_band)]].

test(implements_fails_for_an_unrecorded_key, fail) :-
    implements(eu_todo_primary_source).
test(a_well_formed_profile_is_not_reported_as_malformed, fail) :-
    Profile = [attribute(infringer_is_undertaking, false)],
    gdpr_fine_calculation_input_problems(Profile, [_|_]).

cp_test_names([the_starting_amount_term_builds_and_destructures, the_legal_maximum_check_terms_build_and_destructure, the_open_textured_referral_term_builds_and_destructures, the_not_governed_here_referral_term_builds_and_destructures, the_indeterminate_status_names_one_key, the_final_answer_atoms_are_distinct, the_fourteen_effect_atoms_are_distinct, the_twelve_factor_atoms_are_distinct, the_status_constructors_are_distinct, the_lower_maximum_citation_is_recorded, the_seriousness_citation_is_recorded, implements_succeeds_for_a_recorded_key, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, a_negative_turnover_is_wrong_type, a_repeated_key_is_duplicate_key, a_key_outside_the_contract_is_unknown_key]).
cp_test_fail_names([implements_fails_for_an_unrecorded_key, a_well_formed_profile_is_not_reported_as_malformed]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
