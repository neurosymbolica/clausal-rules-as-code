% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_designation_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_ctpp_designation_dora_ctpp_designation, [decide_dora_ctpp_designation/2, dora_ctpp_designation_status/2, ctpp_designation_criteria_status/3, ctpp_step_1_indicators/3, ctpp_lead_overseer/3, ctpp_designated_provider_duties/3]).
:- use_module(m__eu_dora_ctpp_designation_fixtures, [dora_ctpp_designation_profile_for/2]).

criteria_answers(Subject, Answers) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    findall(Result, ctpp_designation_criteria_status(Profile, Result, _Citations), Answers).

indicator_answers(Subject, Answers) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    findall(Result, ctpp_step_1_indicators(Profile, Result, _Citations), Answers).

lead_answers(Subject, Answers) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    findall(Result, ctpp_lead_overseer(Profile, Result, _Citations), Answers).

duty_answers(Subject, Answers) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    findall(Result - Citations, ctpp_designated_provider_duties(Profile, Result, Citations), Answers).

step_1_citations([cite(eu_reg_2022_2554_art_31_1_a), cite(eu_reg_2022_2554_art_31_2), cite(eu_reg_2022_2554_art_31_3), cite(eu_reg_2024_1502_art_1_1), cite(eu_reg_2024_1502_art_1_2), cite(eu_reg_2024_1502_art_2_1), cite(eu_reg_2024_1502_art_2_4), cite(eu_reg_2024_1502_art_3_1), cite(eu_reg_2024_1502_art_3_2), cite(eu_reg_2024_1502_art_3_3), cite(eu_reg_2024_1502_art_5_1), cite(eu_reg_2024_1502_art_5_4)]).

indicator_citations([cite(eu_reg_2022_2554_art_31_2), cite(eu_reg_2022_2554_art_31_3), cite(eu_reg_2024_1502_art_1_1), cite(eu_reg_2024_1502_art_2_1), cite(eu_reg_2024_1502_art_2_2), cite(eu_reg_2024_1502_art_2_3), cite(eu_reg_2024_1502_art_2_4), cite(eu_reg_2024_1502_art_3_1), cite(eu_reg_2024_1502_art_3_2), cite(eu_reg_2024_1502_art_3_3), cite(eu_reg_2024_1502_art_5_1), cite(eu_reg_2024_1502_art_5_2), cite(eu_reg_2024_1502_art_5_3), cite(eu_reg_2024_1502_art_5_4)]).

test(the_baseline_profile_yields_exactly_one_status) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    findall(Status, dora_ctpp_designation_status(Profile, Status), Statuses),
    Statuses == [step_1_sub_criteria_fulfilled].
test(the_verdict_carries_a_citation) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    decide_dora_ctpp_designation(Profile, dora_ctpp_designation_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_fulfilled_answer_cites_its_fixed_list) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    findall(Citations, ctpp_designation_criteria_status(Profile, _Result, Citations), [Citations]),
    step_1_citations(Expected),
    clausal_msort(Citations, Sorted),
    clausal_msort(Expected, Sorted).
test(the_not_fulfilled_answer_cites_the_same_list) :-
    dora_ctpp_designation_profile_for(entity_share_one_below_threshold, Profile),
    findall(Citations, ctpp_designation_criteria_status(Profile, _Result, Citations), [Citations]),
    step_1_citations(Expected),
    clausal_msort(Citations, Sorted),
    clausal_msort(Expected, Sorted).
test(exactly_ten_percent_of_entities_and_assets_fulfils) :-
    criteria_answers(fulfilling_provider, Answers),
    Answers == [step_1_sub_criteria_fulfilled].
test(one_entity_short_of_ten_percent_does_not_fulfil) :-
    criteria_answers(entity_share_one_below_threshold, Answers),
    Answers == [step_1_sub_criteria_not_fulfilled].
test(one_euro_short_of_ten_percent_does_not_fulfil) :-
    criteria_answers(asset_share_one_below_threshold, Answers),
    Answers == [step_1_sub_criteria_not_fulfilled].
test(shares_in_two_categories_do_not_fulfil) :-
    criteria_answers(shares_met_in_different_categories, Answers),
    Answers == [step_1_sub_criteria_not_fulfilled].
test(a_score_of_3001_fulfils) :-
    criteria_answers(other_systemically_important_score_above_floor, Answers),
    Answers == [step_1_sub_criteria_fulfilled].
test(a_score_of_3000_does_not_fulfil) :-
    criteria_answers(other_systemically_important_score_at_floor, Answers),
    Answers == [step_1_sub_criteria_not_fulfilled].
test(three_other_systemically_important_institutions_fulfil) :-
    criteria_answers(three_other_systemically_important_institutions, Answers),
    Answers == [step_1_sub_criteria_fulfilled].
test(two_other_systemically_important_institutions_do_not_fulfil) :-
    criteria_answers(two_other_systemically_important_institutions, Answers),
    Answers == [step_1_sub_criteria_not_fulfilled].
test(three_other_systemic_entities_fulfil) :-
    criteria_answers(three_other_systemic_entities_served, Answers),
    Answers == [step_1_sub_criteria_fulfilled].
test(two_other_systemic_entities_do_not_fulfil) :-
    criteria_answers(two_other_systemic_entities_served, Answers),
    Answers == [step_1_sub_criteria_not_fulfilled].
test(a_difficult_migration_share_of_ten_percent_fulfils) :-
    criteria_answers(difficult_migration_share_at_threshold, Answers),
    Answers == [step_1_sub_criteria_fulfilled].
test(a_difficult_migration_share_one_below_does_not_fulfil) :-
    criteria_answers(difficult_migration_share_one_below_threshold, Answers),
    Answers == [step_1_sub_criteria_not_fulfilled].
test(a_without_alternative_share_one_below_does_not_fulfil) :-
    criteria_answers(without_alternative_share_one_below_threshold, Answers),
    Answers == [step_1_sub_criteria_not_fulfilled].
test(the_missing_type_is_named_alone) :-
    criteria_answers(entity_type_missing, Answers),
    Answers == [indeterminate([dora_entity_type])].
test(the_missing_oversight_fact_is_named) :-
    criteria_answers(oversight_framework_fact_missing, Answers),
    Answers == [indeterminate([provider_subject_to_article_127_2_tfeu_oversight_framework])].
test(the_missing_intra_group_fact_is_named) :-
    criteria_answers(intra_group_fact_missing, Answers),
    Answers == [indeterminate([provider_is_ict_intra_group_service_provider])].
test(the_first_fact_of_point_iv_is_named) :-
    criteria_answers(point_iv_fact_missing, Answers),
    Answers == [indeterminate([provider_provides_ict_services_solely_in_one_member_state])].
test(the_indicators_of_the_base_profile) :-
    indicator_answers(fulfilling_provider, Answers),
    Answers == [step_1_indicators([sub_criteria_1_1_and_1_2([credit_institution]), sub_criterion_2_1, sub_criterion_2_2, sub_criterion_4_1([credit_institution])])].
test(the_indicators_cite_their_fixed_list) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    findall(Citations, ctpp_step_1_indicators(Profile, _Result, Citations), [Citations]),
    indicator_citations(Expected),
    clausal_msort(Citations, Sorted),
    clausal_msort(Expected, Sorted).
test(pooled_payment_institutions_are_named_by_the_main_atom) :-
    indicator_answers(pooled_payment_institutions, Answers),
    Answers == [step_1_indicators([sub_criteria_1_1_and_1_2([payment_institution]), sub_criterion_2_1, sub_criterion_2_2, sub_criterion_4_1([credit_institution])])].
test(a_synonym_record_alone_is_named_by_the_synonym) :-
    indicator_answers(exempted_payment_institution_record_only, Answers),
    Answers == [step_1_indicators([sub_criteria_1_1_and_1_2([exempted_payment_institution]), sub_criterion_2_1, sub_criterion_2_2, sub_criterion_4_1([credit_institution])])].
test(nothing_met_gives_an_empty_list) :-
    findall(Result, ctpp_step_1_indicators([attribute(systemic_impact_figures, []), attribute(g_sii_served_count, 0), attribute(o_sii_scores_of_o_siis_served, []), attribute(systemic_infrastructure_entities_served_count, 0), attribute(systemic_other_entities_served_count, 0), attribute(substitutability_figures, [])], Result, _Citations), Answers),
    Answers == [step_1_indicators([])].
test(the_indicators_ask_the_impact_figures_first) :-
    findall(Result, ctpp_step_1_indicators([], Result, _Citations), Answers),
    Answers == [indeterminate([systemic_impact_figures])].
test(the_strictly_largest_sum_is_the_lead_overseer) :-
    lead_answers(fulfilling_provider, Answers),
    Answers == [lead_overseer(eba)].
test(two_equal_largest_sums_are_tied) :-
    lead_answers(lead_overseer_two_way_tie, Answers),
    Answers == [lead_overseer_tied([eba, eiopa])].
test(one_euro_below_the_tie_keeps_the_first) :-
    lead_answers(lead_overseer_one_below_tie, Answers),
    Answers == [lead_overseer(eba)].
test(one_euro_above_the_tie_appoints_the_second) :-
    lead_answers(lead_overseer_one_above_tie, Answers),
    Answers == [lead_overseer(eiopa)].
test(three_equal_sums_are_tied) :-
    lead_answers(lead_overseer_three_way_tie, Answers),
    Answers == [lead_overseer_tied([eba, eiopa, esma])].
test(the_first_missing_sum_is_named) :-
    findall(Result, ctpp_lead_overseer([attribute(total_assets_of_users_within_esma_responsibility, 3)], Result, _Citations), Answers),
    Answers == [indeterminate([total_assets_of_users_within_eba_responsibility])].
test(every_duty_of_a_designated_group_provider_in_a_third_country) :-
    duty_answers(fulfilling_provider, Answers),
    Answers == [required([designate_coordination_point, notify_financial_entities_of_designation, notify_lead_overseer_of_subsidiary_management_changes]) - [cite(eu_reg_2022_2554_art_31_4), cite(eu_reg_2022_2554_art_31_5), cite(eu_reg_2022_2554_art_31_13)]].
test(a_provider_not_designated_has_no_duty) :-
    duty_answers(not_designated_provider, Answers),
    Answers == [not_designated_as_critical - [cite(eu_reg_2022_2554_art_31_1_a)]].
test(the_group_fact_is_asked_after_the_designation) :-
    findall(Result, ctpp_designated_provider_duties([attribute(provider_designated_as_critical, true)], Result, _Citations), Answers),
    Answers == [indeterminate([provider_is_part_of_a_group])].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_fulfilled_answer_cites_its_fixed_list, the_not_fulfilled_answer_cites_the_same_list, exactly_ten_percent_of_entities_and_assets_fulfils, one_entity_short_of_ten_percent_does_not_fulfil, one_euro_short_of_ten_percent_does_not_fulfil, shares_in_two_categories_do_not_fulfil, a_score_of_3001_fulfils, a_score_of_3000_does_not_fulfil, three_other_systemically_important_institutions_fulfil, two_other_systemically_important_institutions_do_not_fulfil, three_other_systemic_entities_fulfil, two_other_systemic_entities_do_not_fulfil, a_difficult_migration_share_of_ten_percent_fulfils, a_difficult_migration_share_one_below_does_not_fulfil, a_without_alternative_share_one_below_does_not_fulfil, the_missing_type_is_named_alone, the_missing_oversight_fact_is_named, the_missing_intra_group_fact_is_named, the_first_fact_of_point_iv_is_named, the_indicators_of_the_base_profile, the_indicators_cite_their_fixed_list, pooled_payment_institutions_are_named_by_the_main_atom, a_synonym_record_alone_is_named_by_the_synonym, nothing_met_gives_an_empty_list, the_indicators_ask_the_impact_figures_first, the_strictly_largest_sum_is_the_lead_overseer, two_equal_largest_sums_are_tied, one_euro_below_the_tie_keeps_the_first, one_euro_above_the_tie_appoints_the_second, three_equal_sums_are_tied, the_first_missing_sum_is_named, every_duty_of_a_designated_group_provider_in_a_third_country, a_provider_not_designated_has_no_duty, the_group_fact_is_asked_after_the_designation]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
