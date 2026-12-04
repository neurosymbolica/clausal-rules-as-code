% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_kernel, [gdpr_fine_calculation_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_gdpr_fine_calculation, [fine_starting_amount/3, fine_legal_maximum_check/3, fine_adjustment_factor/4, gdpr_fine_calculation_status/2, gdpr_fine_calculation_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_fixtures, [gdpr_fine_calculation_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    gdpr_fine_calculation_profile_for(lower_tier_at_maximum, Profile),
    gdpr_fine_calculation_status(Profile, amount_within_legal_maximum).
test(the_check_holds_with_the_whole_result_bound) :-
    gdpr_fine_calculation_profile_for(lower_tier_one_cent_above_maximum, Profile),
    fine_legal_maximum_check(Profile, amount_exceeds_legal_maximum(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount_for_non_undertaking, 1000000000)), Citations),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2016_679_art_83_4), cite(eu_reg_2016_679_art_83_4_a), cite(edpb_gl_04_2022_para_113)], Sorted).
test(the_starting_amount_holds_with_the_whole_result_bound) :-
    gdpr_fine_calculation_profile_for(turnover_tie_at_500_million_euros, Profile),
    fine_starting_amount(Profile, starting_amount(legal_maximum(single_infringement, lower_maximum_tier, fixed_amount, 1000000000), seriousness_range(low_seriousness, 0, 100000000), turnover_adjustment_range(0, 100000000)), Citations),
    member(cite(edpb_gl_04_2022_para_66_bullet3), Citations).
test(a_factor_holds_with_the_effect_bound) :-
    gdpr_fine_calculation_profile_for(factors_all_true, Profile),
    fine_adjustment_factor(Profile, previous_infringements, may_be_aggravating, Citations),
    sort(Citations, Sorted),
    sort([cite(eu_reg_2016_679_art_83_2), cite(eu_reg_2016_679_art_83_2_e), cite(edpb_gl_04_2022_para_94)], Sorted).
test(an_atom_is_not_a_profile) :-
    fine_starting_amount(not_a_profile, input_problems([wrong_type(profile)]), []).
test(an_unbound_profile_is_not_a_profile) :-
    fine_legal_maximum_check(_, input_problems([wrong_type(profile)]), []).
test(a_partial_list_is_not_a_profile) :-
    gdpr_fine_calculation_input_problems([attribute(infringed_provisions, [article_5])|_], [wrong_type(profile)]).
test(a_list_with_a_foreign_item_is_not_a_profile) :-
    gdpr_fine_calculation_input_problems([attribute(infringed_provisions, [article_5]), stray_item], [wrong_type(profile)]).
test(an_unknown_key_is_named) :-
    gdpr_fine_calculation_input_problems([attribute(colour, blue)], [unknown_key(colour)]).
test(the_value_of_an_unknown_key_is_not_checked) :-
    gdpr_fine_calculation_input_problems([attribute(colour, _)], [unknown_key(colour)]).
test(an_unbound_key_is_named_as_given) :-
    gdpr_fine_calculation_input_problems([attribute(UnboundKey, true)], [unknown_key(NamedKey)]),
    NamedKey == UnboundKey.
test(a_float_turnover_is_a_wrong_type) :-
    gdpr_fine_calculation_input_problems([attribute(total_worldwide_annual_turnover_in_euros, 1.5)], [wrong_type(total_worldwide_annual_turnover_in_euros)]).
test(a_negative_turnover_is_a_wrong_type) :-
    gdpr_fine_calculation_profile_for(negative_turnover, Profile),
    fine_legal_maximum_check(Profile, input_problems([wrong_type(total_worldwide_annual_turnover_in_euros)]), []).
test(a_number_among_the_provisions_is_a_wrong_type) :-
    gdpr_fine_calculation_input_problems([attribute(infringed_provisions, [article_5, 7])], [wrong_type(infringed_provisions)]).
test(an_unbound_value_is_a_wrong_type) :-
    gdpr_fine_calculation_input_problems([attribute(infringer_is_undertaking, _)], [wrong_type(infringer_is_undertaking)]).
test(a_repeated_key_is_a_duplicate_only) :-
    gdpr_fine_calculation_profile_for(duplicate_undertaking_key, Profile),
    fine_starting_amount(Profile, input_problems([duplicate_key(infringer_is_undertaking)]), []).
test(an_unknown_factor_is_a_wrong_type) :-
    fine_adjustment_factor([], not_a_factor, input_problems([wrong_type(factor)]), []).
test(the_factor_problem_comes_after_the_profile_problems) :-
    fine_adjustment_factor([attribute(colour, blue)], not_a_factor, input_problems([unknown_key(colour), wrong_type(factor)]), []).
test(an_unbound_factor_is_not_enumerated) :-
    findall(Result, fine_adjustment_factor([], _, Result, _), Results),
    Results == [input_problems([wrong_type(factor)])].

test(every_other_bound_status_is_rejected, fail) :-
    gdpr_fine_calculation_profile_for(lower_tier_at_maximum, Profile),
    gdpr_fine_calculation_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, amount_within_legal_maximum),
    gdpr_fine_calculation_status(Profile, Other).
test(a_wrong_bound_effect_is_rejected, fail) :-
    gdpr_fine_calculation_profile_for(factors_all_true, Profile),
    fine_adjustment_factor(Profile, previous_infringements, neutral, _).

cp_test_names([status_holds_with_the_verdict_bound, the_check_holds_with_the_whole_result_bound, the_starting_amount_holds_with_the_whole_result_bound, a_factor_holds_with_the_effect_bound, an_atom_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_partial_list_is_not_a_profile, a_list_with_a_foreign_item_is_not_a_profile, an_unknown_key_is_named, the_value_of_an_unknown_key_is_not_checked, an_unbound_key_is_named_as_given, a_float_turnover_is_a_wrong_type, a_negative_turnover_is_a_wrong_type, a_number_among_the_provisions_is_a_wrong_type, an_unbound_value_is_a_wrong_type, a_repeated_key_is_a_duplicate_only, an_unknown_factor_is_a_wrong_type, the_factor_problem_comes_after_the_profile_problems, an_unbound_factor_is_not_enumerated]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_wrong_bound_effect_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
