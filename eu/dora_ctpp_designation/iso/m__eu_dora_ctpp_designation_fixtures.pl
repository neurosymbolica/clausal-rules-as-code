% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_designation_fixtures, [dora_ctpp_designation_subject/1, dora_ctpp_designation_profile_for/2, dora_ctpp_designation_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_designation_dora_ctpp_designation, [decide_dora_ctpp_designation/2]).

dora_ctpp_designation_subject(fulfilling_provider).
dora_ctpp_designation_subject(financial_entity_provider).
dora_ctpp_designation_subject(exempted_payment_institution_provider).
dora_ctpp_designation_subject(not_an_ict_provider).
dora_ctpp_designation_subject(oversight_framework_provider).
dora_ctpp_designation_subject(intra_group_provider).
dora_ctpp_designation_subject(single_member_state_provider).
dora_ctpp_designation_subject(solely_one_member_state_entities_active_elsewhere).
dora_ctpp_designation_subject(entity_share_one_below_threshold).
dora_ctpp_designation_subject(asset_share_one_below_threshold).
dora_ctpp_designation_subject(shares_met_in_different_categories).
dora_ctpp_designation_subject(other_systemically_important_score_above_floor).
dora_ctpp_designation_subject(other_systemically_important_score_at_floor).
dora_ctpp_designation_subject(three_other_systemically_important_institutions).
dora_ctpp_designation_subject(two_other_systemically_important_institutions).
dora_ctpp_designation_subject(three_other_systemic_entities_served).
dora_ctpp_designation_subject(two_other_systemic_entities_served).
dora_ctpp_designation_subject(difficult_migration_share_at_threshold).
dora_ctpp_designation_subject(difficult_migration_share_one_below_threshold).
dora_ctpp_designation_subject(without_alternative_share_one_below_threshold).
dora_ctpp_designation_subject(pooled_payment_institutions).
dora_ctpp_designation_subject(payment_institution_record_alone).
dora_ctpp_designation_subject(exempted_payment_institution_record_only).
dora_ctpp_designation_subject(entity_type_missing).
dora_ctpp_designation_subject(oversight_framework_fact_missing).
dora_ctpp_designation_subject(intra_group_fact_missing).
dora_ctpp_designation_subject(point_iv_fact_missing).
dora_ctpp_designation_subject(float_count_given).
dora_ctpp_designation_subject(directive_2013_36_exempted_type_given).
dora_ctpp_designation_subject(duplicate_key_given).
dora_ctpp_designation_subject(unknown_key_given).
dora_ctpp_designation_subject(lead_overseer_two_way_tie).
dora_ctpp_designation_subject(lead_overseer_one_below_tie).
dora_ctpp_designation_subject(lead_overseer_one_above_tie).
dora_ctpp_designation_subject(lead_overseer_three_way_tie).
dora_ctpp_designation_subject(not_designated_provider).
dora_ctpp_designation_subject(designated_provider_outside_group_in_union).

fulfilling_attributes([attribute(dora_entity_type, ict_third_party_service_provider), attribute(provider_subject_to_article_127_2_tfeu_oversight_framework, false), attribute(provider_is_ict_intra_group_service_provider, false), attribute(provider_provides_ict_services_solely_in_one_member_state, false), attribute(financial_entities_served_are_active_only_in_that_member_state, false), attribute(systemic_impact_figures, [category_share_figures(credit_institution, 2, 20, 3000, 30000)]), attribute(g_sii_served_count, 1), attribute(o_sii_scores_of_o_siis_served, []), attribute(systemic_infrastructure_entities_served_count, 1), attribute(systemic_other_entities_served_count, 0), attribute(substitutability_figures, [category_substitutability_figures(credit_institution, 2, 0, 20)]), attribute(total_assets_of_users_within_eba_responsibility, 500), attribute(total_assets_of_users_within_eiopa_responsibility, 300), attribute(total_assets_of_users_within_esma_responsibility, 200), attribute(provider_designated_as_critical, true), attribute(provider_is_part_of_a_group, true), attribute(provider_established_in_third_country, true)]).

fulfilling_with_all(Overrides, Profile) :-
    fulfilling_attributes(BaseProfile),
    foldl(apply_override, Overrides, BaseProfile, Profile).

apply_override(NewKey - NewValue, ProfileIn, ProfileOut) :-
    profile_with_attribute(ProfileIn, NewKey, NewValue, ProfileOut).

profile_with_attribute([], NewKey, NewValue, [attribute(NewKey, NewValue)]).
profile_with_attribute([attribute(ExistingKey, ExistingValue)|Elements], NewKey, NewValue, [attribute(ExistingKey, ExistingValue)|NewElements]) :-
    ExistingKey \== NewKey,
    profile_with_attribute(Elements, NewKey, NewValue, NewElements).
profile_with_attribute([attribute(ExistingKey, _)|Elements], NewKey, NewValue, [attribute(NewKey, NewValue)|Elements]) :-
    ExistingKey == NewKey.

dora_ctpp_designation_profile_for(fulfilling_provider, Profile) :-
    fulfilling_with_all([], Profile).
dora_ctpp_designation_profile_for(financial_entity_provider, Profile) :-
    fulfilling_with_all([dora_entity_type - credit_institution], Profile).
dora_ctpp_designation_profile_for(exempted_payment_institution_provider, Profile) :-
    fulfilling_with_all([dora_entity_type - exempted_payment_institution], Profile).
dora_ctpp_designation_profile_for(not_an_ict_provider, Profile) :-
    fulfilling_with_all([dora_entity_type - none_of_the_listed_types], Profile).
dora_ctpp_designation_profile_for(oversight_framework_provider, Profile) :-
    fulfilling_with_all([provider_subject_to_article_127_2_tfeu_oversight_framework - true], Profile).
dora_ctpp_designation_profile_for(intra_group_provider, Profile) :-
    fulfilling_with_all([provider_is_ict_intra_group_service_provider - true], Profile).
dora_ctpp_designation_profile_for(single_member_state_provider, Profile) :-
    fulfilling_with_all([provider_provides_ict_services_solely_in_one_member_state - true, financial_entities_served_are_active_only_in_that_member_state - true], Profile).
dora_ctpp_designation_profile_for(solely_one_member_state_entities_active_elsewhere, Profile) :-
    fulfilling_with_all([provider_provides_ict_services_solely_in_one_member_state - true, financial_entities_served_are_active_only_in_that_member_state - false], Profile).
dora_ctpp_designation_profile_for(entity_share_one_below_threshold, Profile) :-
    fulfilling_with_all([systemic_impact_figures - [category_share_figures(credit_institution, 2, 21, 3000, 30000)]], Profile).
dora_ctpp_designation_profile_for(asset_share_one_below_threshold, Profile) :-
    fulfilling_with_all([systemic_impact_figures - [category_share_figures(credit_institution, 2, 20, 2999, 30000)]], Profile).
dora_ctpp_designation_profile_for(shares_met_in_different_categories, Profile) :-
    fulfilling_with_all([systemic_impact_figures - [category_share_figures(credit_institution, 2, 20, 1, 30000), category_share_figures(investment_firm, 1, 20, 3000, 30000)]], Profile).
dora_ctpp_designation_profile_for(other_systemically_important_score_above_floor, Profile) :-
    fulfilling_with_all([g_sii_served_count - 0, o_sii_scores_of_o_siis_served - [3001]], Profile).
dora_ctpp_designation_profile_for(other_systemically_important_score_at_floor, Profile) :-
    fulfilling_with_all([g_sii_served_count - 0, o_sii_scores_of_o_siis_served - [3000]], Profile).
dora_ctpp_designation_profile_for(three_other_systemically_important_institutions, Profile) :-
    fulfilling_with_all([g_sii_served_count - 0, o_sii_scores_of_o_siis_served - [10, 20, 30]], Profile).
dora_ctpp_designation_profile_for(two_other_systemically_important_institutions, Profile) :-
    fulfilling_with_all([g_sii_served_count - 0, o_sii_scores_of_o_siis_served - [10, 20]], Profile).
dora_ctpp_designation_profile_for(three_other_systemic_entities_served, Profile) :-
    fulfilling_with_all([systemic_infrastructure_entities_served_count - 0, systemic_other_entities_served_count - 3], Profile).
dora_ctpp_designation_profile_for(two_other_systemic_entities_served, Profile) :-
    fulfilling_with_all([systemic_infrastructure_entities_served_count - 0, systemic_other_entities_served_count - 2], Profile).
dora_ctpp_designation_profile_for(difficult_migration_share_at_threshold, Profile) :-
    fulfilling_with_all([substitutability_figures - [category_substitutability_figures(credit_institution, 0, 2, 20)]], Profile).
dora_ctpp_designation_profile_for(difficult_migration_share_one_below_threshold, Profile) :-
    fulfilling_with_all([substitutability_figures - [category_substitutability_figures(credit_institution, 0, 2, 21)]], Profile).
dora_ctpp_designation_profile_for(without_alternative_share_one_below_threshold, Profile) :-
    fulfilling_with_all([substitutability_figures - [category_substitutability_figures(credit_institution, 2, 0, 21)]], Profile).
dora_ctpp_designation_profile_for(pooled_payment_institutions, Profile) :-
    fulfilling_with_all([systemic_impact_figures - [category_share_figures(payment_institution, 1, 15, 100, 1500), category_share_figures(exempted_payment_institution, 1, 5, 100, 500)]], Profile).
dora_ctpp_designation_profile_for(payment_institution_record_alone, Profile) :-
    fulfilling_with_all([systemic_impact_figures - [category_share_figures(payment_institution, 1, 15, 100, 1500)]], Profile).
dora_ctpp_designation_profile_for(exempted_payment_institution_record_only, Profile) :-
    fulfilling_with_all([systemic_impact_figures - [category_share_figures(exempted_payment_institution, 2, 20, 3000, 30000)]], Profile).
dora_ctpp_designation_profile_for(entity_type_missing, []).
dora_ctpp_designation_profile_for(oversight_framework_fact_missing, [attribute(dora_entity_type, ict_third_party_service_provider)]).
dora_ctpp_designation_profile_for(intra_group_fact_missing, [attribute(dora_entity_type, ict_third_party_service_provider), attribute(provider_subject_to_article_127_2_tfeu_oversight_framework, false)]).
dora_ctpp_designation_profile_for(point_iv_fact_missing, [attribute(dora_entity_type, ict_third_party_service_provider), attribute(provider_subject_to_article_127_2_tfeu_oversight_framework, false), attribute(provider_is_ict_intra_group_service_provider, false)]).
dora_ctpp_designation_profile_for(float_count_given, Profile) :-
    FloatCount is float(1),
    fulfilling_with_all([g_sii_served_count - FloatCount], Profile).
dora_ctpp_designation_profile_for(directive_2013_36_exempted_type_given, Profile) :-
    fulfilling_with_all([dora_entity_type - institution_exempted_pursuant_to_directive_2013_36], Profile).
dora_ctpp_designation_profile_for(duplicate_key_given, [attribute(g_sii_served_count, 1)|Profile]) :-
    fulfilling_with_all([], Profile).
dora_ctpp_designation_profile_for(unknown_key_given, [attribute(annual_turnover, 5)|Profile]) :-
    fulfilling_with_all([], Profile).
dora_ctpp_designation_profile_for(lead_overseer_two_way_tie, Profile) :-
    fulfilling_with_all([total_assets_of_users_within_eiopa_responsibility - 500], Profile).
dora_ctpp_designation_profile_for(lead_overseer_one_below_tie, Profile) :-
    fulfilling_with_all([total_assets_of_users_within_eiopa_responsibility - 499], Profile).
dora_ctpp_designation_profile_for(lead_overseer_one_above_tie, Profile) :-
    fulfilling_with_all([total_assets_of_users_within_eiopa_responsibility - 501], Profile).
dora_ctpp_designation_profile_for(lead_overseer_three_way_tie, Profile) :-
    fulfilling_with_all([total_assets_of_users_within_eiopa_responsibility - 500, total_assets_of_users_within_esma_responsibility - 500], Profile).
dora_ctpp_designation_profile_for(not_designated_provider, Profile) :-
    fulfilling_with_all([provider_designated_as_critical - false], Profile).
dora_ctpp_designation_profile_for(designated_provider_outside_group_in_union, Profile) :-
    fulfilling_with_all([provider_is_part_of_a_group - false, provider_established_in_third_country - false], Profile).

dora_ctpp_designation_assess(Subject, Result) :-
    dora_ctpp_designation_profile_for(Subject, Profile),
    decide_dora_ctpp_designation(Profile, Result).
