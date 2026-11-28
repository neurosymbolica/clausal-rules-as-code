% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_designation_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_designation_dora_ctpp_designation, [ctpp_designation_criteria_status/3, ctpp_step_1_indicators/3, ctpp_lead_overseer/3, ctpp_designated_provider_duties/3, dora_ctpp_designation_status/2, dora_ctpp_designation_status_values/1]).
:- use_module(m__eu_dora_ctpp_designation_fixtures, [dora_ctpp_designation_profile_for/2]).

criteria_result(Subject, Result) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    ctpp_designation_criteria_status(Profile, Result, _Citations).

indicators_result(Subject, Result) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    ctpp_step_1_indicators(Profile, Result, _Citations).

lead_result(Subject, Result) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    ctpp_lead_overseer(Profile, Result, _Citations).

duties_result(Subject, Result) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    ctpp_designated_provider_duties(Profile, Result, _Citations).

test(the_status_table_has_a_near_miss_atom) :-
    dora_ctpp_designation_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_baseline_status_is_a_table_atom) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, Profile),
    dora_ctpp_designation_status(Profile, Status),
    dora_ctpp_designation_status_values(StatusValues),
    member(Status, StatusValues).
test(a_financial_entity_is_excluded) :-
    criteria_result(financial_entity_provider, designation_not_applicable(financial_entity)).
test(an_exempted_payment_institution_is_a_financial_entity) :-
    criteria_result(exempted_payment_institution_provider, designation_not_applicable(financial_entity)).
test(an_ict_provider_meeting_step_1_is_fulfilled) :-
    criteria_result(fulfilling_provider, step_1_sub_criteria_fulfilled).
test(none_of_the_listed_types_is_not_a_provider) :-
    criteria_result(not_an_ict_provider, not_an_ict_third_party_service_provider).
test(an_overseen_provider_is_excluded) :-
    criteria_result(oversight_framework_provider, designation_not_applicable(article_127_2_tfeu_oversight_framework)).
test(an_intra_group_provider_is_excluded) :-
    criteria_result(intra_group_provider, designation_not_applicable(ict_intra_group_service_provider)).
test(a_single_member_state_provider_is_excluded) :-
    criteria_result(single_member_state_provider, designation_not_applicable(single_member_state_provider)).
test(entities_active_elsewhere_leave_step_1_fulfilled) :-
    criteria_result(solely_one_member_state_entities_active_elsewhere, step_1_sub_criteria_fulfilled).
test(one_entity_short_is_not_fulfilled_positively) :-
    criteria_result(entity_share_one_below_threshold, step_1_sub_criteria_not_fulfilled).
test(one_euro_short_is_not_fulfilled_positively) :-
    criteria_result(asset_share_one_below_threshold, step_1_sub_criteria_not_fulfilled).
test(two_categories_are_not_fulfilled_positively) :-
    criteria_result(shares_met_in_different_categories, step_1_sub_criteria_not_fulfilled).
test(a_score_above_3000_fulfils) :-
    criteria_result(other_systemically_important_score_above_floor, step_1_sub_criteria_fulfilled).
test(a_score_of_3000_is_not_fulfilled_positively) :-
    criteria_result(other_systemically_important_score_at_floor, step_1_sub_criteria_not_fulfilled).
test(three_institutions_fulfil) :-
    criteria_result(three_other_systemically_important_institutions, step_1_sub_criteria_fulfilled).
test(two_institutions_are_not_fulfilled_positively) :-
    criteria_result(two_other_systemically_important_institutions, step_1_sub_criteria_not_fulfilled).
test(three_other_systemic_entities_fulfil) :-
    criteria_result(three_other_systemic_entities_served, step_1_sub_criteria_fulfilled).
test(two_other_systemic_entities_are_not_fulfilled_positively) :-
    criteria_result(two_other_systemic_entities_served, step_1_sub_criteria_not_fulfilled).
test(a_difficult_migration_share_alone_fulfils) :-
    criteria_result(difficult_migration_share_at_threshold, step_1_sub_criteria_fulfilled).
test(a_difficult_migration_share_one_below_is_not_fulfilled_positively) :-
    criteria_result(difficult_migration_share_one_below_threshold, step_1_sub_criteria_not_fulfilled).
test(a_without_alternative_share_one_below_is_not_fulfilled_positively) :-
    criteria_result(without_alternative_share_one_below_threshold, step_1_sub_criteria_not_fulfilled).
test(a_main_atom_pooled_with_its_synonym_fulfils) :-
    criteria_result(pooled_payment_institutions, step_1_sub_criteria_fulfilled).
test(the_main_atom_alone_is_not_fulfilled_positively) :-
    criteria_result(payment_institution_record_alone, step_1_sub_criteria_not_fulfilled).
test(the_missing_type_is_asked) :-
    criteria_result(entity_type_missing, indeterminate([dora_entity_type])).
test(a_known_type_moves_to_the_oversight_fact) :-
    criteria_result(oversight_framework_fact_missing, indeterminate([provider_subject_to_article_127_2_tfeu_oversight_framework])).
test(a_float_count_is_refused) :-
    criteria_result(float_count_given, input_problems([wrong_type(g_sii_served_count)])).
test(a_duplicate_key_is_refused) :-
    criteria_result(duplicate_key_given, input_problems([duplicate_key(g_sii_served_count)])).
test(an_unknown_key_is_refused) :-
    criteria_result(unknown_key_given, input_problems([unknown_key(annual_turnover)])).
test(the_indicators_list_sub_criterion_2_1) :-
    indicators_result(fulfilling_provider, step_1_indicators(MetItems)),
    member(sub_criterion_2_1, MetItems).
test(a_score_of_3000_keeps_the_other_indicators) :-
    indicators_result(other_systemically_important_score_at_floor, Result),
    Result == step_1_indicators([sub_criteria_1_1_and_1_2([credit_institution]), sub_criterion_2_2, sub_criterion_4_1([credit_institution])]).
test(equal_largest_sums_are_tied) :-
    lead_result(lead_overseer_two_way_tie, lead_overseer_tied([eba, eiopa])).
test(one_euro_below_the_tie_appoints_eba) :-
    lead_result(lead_overseer_one_below_tie, lead_overseer(eba)).
test(one_euro_above_the_tie_appoints_eiopa) :-
    lead_result(lead_overseer_one_above_tie, lead_overseer(eiopa)).
test(a_provider_not_designated_has_no_duty) :-
    duties_result(not_designated_provider, not_designated_as_critical).
test(a_group_provider_designates_a_coordination_point) :-
    duties_result(fulfilling_provider, required(Duties)),
    member(designate_coordination_point, Duties).
test(a_union_provider_outside_a_group_only_notifies) :-
    duties_result(designated_provider_outside_group_in_union, required([notify_financial_entities_of_designation])).

test(an_ict_provider_is_not_excluded_as_a_financial_entity, fail) :-
    criteria_result(fulfilling_provider, designation_not_applicable(financial_entity)).
test(an_ict_provider_is_a_provider, fail) :-
    criteria_result(fulfilling_provider, not_an_ict_third_party_service_provider).
test(a_provider_outside_the_framework_is_not_excluded_on_point_ii, fail) :-
    criteria_result(fulfilling_provider, designation_not_applicable(article_127_2_tfeu_oversight_framework)).
test(a_provider_outside_its_group_is_not_excluded_on_point_iii, fail) :-
    criteria_result(fulfilling_provider, designation_not_applicable(ict_intra_group_service_provider)).
test(entities_active_elsewhere_defeat_point_iv, fail) :-
    criteria_result(solely_one_member_state_entities_active_elsewhere, designation_not_applicable(single_member_state_provider)).
test(one_entity_short_is_not_fulfilled, fail) :-
    criteria_result(entity_share_one_below_threshold, step_1_sub_criteria_fulfilled).
test(one_euro_short_is_not_fulfilled, fail) :-
    criteria_result(asset_share_one_below_threshold, step_1_sub_criteria_fulfilled).
test(two_categories_are_not_one, fail) :-
    criteria_result(shares_met_in_different_categories, step_1_sub_criteria_fulfilled).
test(a_score_of_3000_is_not_above, fail) :-
    criteria_result(other_systemically_important_score_at_floor, step_1_sub_criteria_fulfilled).
test(two_institutions_do_not_fulfil, fail) :-
    criteria_result(two_other_systemically_important_institutions, step_1_sub_criteria_fulfilled).
test(two_other_systemic_entities_do_not_fulfil, fail) :-
    criteria_result(two_other_systemic_entities_served, step_1_sub_criteria_fulfilled).
test(a_difficult_migration_share_one_below_does_not, fail) :-
    criteria_result(difficult_migration_share_one_below_threshold, step_1_sub_criteria_fulfilled).
test(a_without_alternative_share_one_below_does_not, fail) :-
    criteria_result(without_alternative_share_one_below_threshold, step_1_sub_criteria_fulfilled).
test(the_main_atom_alone_does_not_fulfil, fail) :-
    criteria_result(payment_institution_record_alone, step_1_sub_criteria_fulfilled).
test(a_known_type_is_not_asked, fail) :-
    criteria_result(oversight_framework_fact_missing, indeterminate([dora_entity_type])).
test(an_integer_count_is_not_refused, fail) :-
    criteria_result(fulfilling_provider, input_problems(_Problems)).
test(a_score_of_3000_drops_sub_criterion_2_1, fail) :-
    indicators_result(other_systemically_important_score_at_floor, step_1_indicators(MetItems)),
    member(sub_criterion_2_1, MetItems).
test(one_euro_below_the_tie_is_no_tie, fail) :-
    lead_result(lead_overseer_one_below_tie, lead_overseer_tied(_Authorities)).
test(one_euro_above_the_tie_is_not_eba, fail) :-
    lead_result(lead_overseer_one_above_tie, lead_overseer(eba)).
test(a_designated_provider_is_not_without_duty, fail) :-
    duties_result(fulfilling_provider, not_designated_as_critical).
test(a_provider_outside_a_group_designates_none, fail) :-
    duties_result(designated_provider_outside_group_in_union, required(Duties)),
    member(designate_coordination_point, Duties).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_status_is_a_table_atom, a_financial_entity_is_excluded, an_exempted_payment_institution_is_a_financial_entity, an_ict_provider_meeting_step_1_is_fulfilled, none_of_the_listed_types_is_not_a_provider, an_overseen_provider_is_excluded, an_intra_group_provider_is_excluded, a_single_member_state_provider_is_excluded, entities_active_elsewhere_leave_step_1_fulfilled, one_entity_short_is_not_fulfilled_positively, one_euro_short_is_not_fulfilled_positively, two_categories_are_not_fulfilled_positively, a_score_above_3000_fulfils, a_score_of_3000_is_not_fulfilled_positively, three_institutions_fulfil, two_institutions_are_not_fulfilled_positively, three_other_systemic_entities_fulfil, two_other_systemic_entities_are_not_fulfilled_positively, a_difficult_migration_share_alone_fulfils, a_difficult_migration_share_one_below_is_not_fulfilled_positively, a_without_alternative_share_one_below_is_not_fulfilled_positively, a_main_atom_pooled_with_its_synonym_fulfils, the_main_atom_alone_is_not_fulfilled_positively, the_missing_type_is_asked, a_known_type_moves_to_the_oversight_fact, a_float_count_is_refused, a_duplicate_key_is_refused, an_unknown_key_is_refused, the_indicators_list_sub_criterion_2_1, a_score_of_3000_keeps_the_other_indicators, equal_largest_sums_are_tied, one_euro_below_the_tie_appoints_eba, one_euro_above_the_tie_appoints_eiopa, a_provider_not_designated_has_no_duty, a_group_provider_designates_a_coordination_point, a_union_provider_outside_a_group_only_notifies]).
cp_test_fail_names([an_ict_provider_is_not_excluded_as_a_financial_entity, an_ict_provider_is_a_provider, a_provider_outside_the_framework_is_not_excluded_on_point_ii, a_provider_outside_its_group_is_not_excluded_on_point_iii, entities_active_elsewhere_defeat_point_iv, one_entity_short_is_not_fulfilled, one_euro_short_is_not_fulfilled, two_categories_are_not_one, a_score_of_3000_is_not_above, two_institutions_do_not_fulfil, two_other_systemic_entities_do_not_fulfil, a_difficult_migration_share_one_below_does_not, a_without_alternative_share_one_below_does_not, the_main_atom_alone_does_not_fulfil, a_known_type_is_not_asked, an_integer_count_is_not_refused, a_score_of_3000_drops_sub_criterion_2_1, one_euro_below_the_tie_is_no_tie, one_euro_above_the_tie_is_not_eba, a_designated_provider_is_not_without_duty, a_provider_outside_a_group_designates_none]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
