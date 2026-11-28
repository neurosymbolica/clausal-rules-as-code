% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_designation_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_designation_dora_ctpp_designation, [ctpp_designation_criteria_status/3, ctpp_step_1_indicators/3, ctpp_lead_overseer/3, ctpp_designated_provider_duties/3, dora_ctpp_designation_status/2, dora_ctpp_designation_status_values/1]).
:- use_module(m__eu_dora_ctpp_designation_kernel, [dora_ctpp_designation_input_problems/2]).
:- use_module(m__eu_dora_ctpp_designation_fixtures, [dora_ctpp_designation_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    findall(Status, dora_ctpp_designation_status(Profile, Status), [BaselineStatus]),
    BaselineStatus == step_1_sub_criteria_fulfilled,
    dora_ctpp_designation_status(Profile, step_1_sub_criteria_fulfilled).
test(the_financial_entity_ground_holds_bound_with_its_citations) :-
    dora_ctpp_designation_profile_for(financial_entity_provider, Profile),
    ctpp_designation_criteria_status(Profile, designation_not_applicable(financial_entity), [cite(eu_reg_2022_2554_art_31_8), cite(eu_reg_2022_2554_art_31_8_i)]).
test(the_lead_overseer_holds_bound) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    ctpp_lead_overseer(Profile, lead_overseer(eba), [cite(eu_reg_2022_2554_art_31_1_b)]).
test(the_duties_hold_bound) :-
    dora_ctpp_designation_profile_for(designated_provider_outside_group_in_union, Profile),
    ctpp_designated_provider_duties(Profile, required([notify_financial_entities_of_designation]), [cite(eu_reg_2022_2554_art_31_5)]).
test(the_indicators_hold_bound) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    ctpp_step_1_indicators(Profile, step_1_indicators([sub_criteria_1_1_and_1_2([credit_institution]), sub_criterion_2_1, sub_criterion_2_2, sub_criterion_4_1([credit_institution])]), _Citations).
test(a_well_formed_profile_has_no_problem_bound) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    dora_ctpp_designation_input_problems(Profile, []).
test(the_directive_2013_36_atom_is_a_wrong_type) :-
    dora_ctpp_designation_profile_for(directive_2013_36_exempted_type_given, Profile),
    dora_ctpp_designation_input_problems(Profile, Problems),
    Problems == [wrong_type(dora_entity_type)].
test(an_unbound_profile_is_not_an_attribute_list) :-
    findall(Problems, dora_ctpp_designation_input_problems(_Profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_partial_list_is_not_an_attribute_list) :-
    findall(Problems, dora_ctpp_designation_input_problems([attribute(g_sii_served_count, 1)|_Rest], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_element_that_is_not_an_attribute_spoils_the_list) :-
    dora_ctpp_designation_input_problems([attribute(g_sii_served_count, 1), g_sii_served_count], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_key_is_reported_as_itself) :-
    dora_ctpp_designation_input_problems([attribute(FreshKey, 1)], Problems),
    Problems = [unknown_key(ReportedKey)],
    ReportedKey == FreshKey.
test(an_unbound_value_is_a_wrong_type) :-
    dora_ctpp_designation_input_problems([attribute(g_sii_served_count, _Value)], Problems),
    Problems == [wrong_type(g_sii_served_count)].
test(a_crisp_key_given_unsure_is_a_wrong_type) :-
    dora_ctpp_designation_input_problems([attribute(provider_is_part_of_a_group, unsure)], Problems),
    Problems == [wrong_type(provider_is_part_of_a_group)].
test(a_record_with_a_numerator_above_its_total_is_a_wrong_type) :-
    dora_ctpp_designation_input_problems([attribute(systemic_impact_figures, [category_share_figures(credit_institution, 21, 20, 1, 10)])], Problems),
    Problems == [wrong_type(systemic_impact_figures)].
test(a_main_atom_beside_its_synonym_is_no_problem) :-
    dora_ctpp_designation_input_problems([attribute(substitutability_figures, [category_substitutability_figures(payment_institution, 1, 1, 10), category_substitutability_figures(exempted_payment_institution, 1, 1, 10)])], Problems),
    Problems == [].
test(the_same_category_twice_is_a_wrong_type) :-
    dora_ctpp_designation_input_problems([attribute(substitutability_figures, [category_substitutability_figures(credit_institution, 1, 1, 10), category_substitutability_figures(credit_institution, 1, 1, 10)])], Problems),
    Problems == [wrong_type(substitutability_figures)].

test(every_other_bound_status_is_rejected, fail) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    dora_ctpp_designation_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, step_1_sub_criteria_fulfilled),
    dora_ctpp_designation_status(Profile, Other).
test(another_ground_bound_is_rejected, fail) :-
    dora_ctpp_designation_profile_for(financial_entity_provider, Profile),
    ctpp_designation_criteria_status(Profile, designation_not_applicable(article_127_2_tfeu_oversight_framework), _Citations).
test(a_wrong_lead_overseer_bound_is_rejected, fail) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    ctpp_lead_overseer(Profile, lead_overseer(esma), _Citations).

cp_test_names([status_holds_with_the_verdict_bound, the_financial_entity_ground_holds_bound_with_its_citations, the_lead_overseer_holds_bound, the_duties_hold_bound, the_indicators_hold_bound, a_well_formed_profile_has_no_problem_bound, the_directive_2013_36_atom_is_a_wrong_type, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_element_that_is_not_an_attribute_spoils_the_list, an_unbound_key_is_reported_as_itself, an_unbound_value_is_a_wrong_type, a_crisp_key_given_unsure_is_a_wrong_type, a_record_with_a_numerator_above_its_total_is_a_wrong_type, a_main_atom_beside_its_synonym_is_no_problem, the_same_category_twice_is_a_wrong_type]).
cp_test_fail_names([every_other_bound_status_is_rejected, another_ground_bound_is_rejected, a_wrong_lead_overseer_bound_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
