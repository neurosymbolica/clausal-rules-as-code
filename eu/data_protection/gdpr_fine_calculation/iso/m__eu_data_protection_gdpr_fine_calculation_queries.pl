% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_queries, [gdpr_fine_calculation_profile_keys/1, gdpr_fine_calculation_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_kernel, [gdpr_fine_calculation_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_gdpr_fine_calculation, [gdpr_fine_calculation_status/2]).

gdpr_fine_calculation_profile_keys([infringed_provisions, infringements_concern_same_or_linked_processing_operations, infringements_intentional_or_negligent, infringer_is_undertaking, total_worldwide_annual_turnover_in_euros, infringement_seriousness_level, proposed_fine_amount_in_euro_cents, appropriate_measures_taken_to_mitigate_damage, controller_or_processor_went_above_and_beyond_its_obligations, relevant_previous_infringements_established, cooperation_limited_or_avoided_negative_consequences, infringement_notified_of_own_motion_before_authority_knew, notification_required_by_specific_notification_obligation, measures_previously_ordered_on_same_subject_matter, previously_ordered_measures_complied_with, reinforced_commitment_beyond_measures_ordered, adheres_to_approved_code_of_conduct_or_certification_mechanism, failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, financial_benefit_gained_from_infringement, calculated_amount_is_effective, calculated_amount_is_proportionate, calculated_amount_is_dissuasive, inability_to_pay_criteria_met]).

gdpr_fine_calculation_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    profile_with_value(Profile, OverriddenKey, NewValue, Hypothesis),
    gdpr_fine_calculation_status(Hypothesis, NewStatus).

profile_with_value(Profile, OverriddenKey, NewValue, Hypothesis) :-
    profile_without_key(Profile, OverriddenKey, Remaining),
    append(Remaining, [attribute(OverriddenKey, NewValue)], Hypothesis).

profile_without_key([], _, []).
profile_without_key([attribute(ElementKey, _)|Elements], OverriddenKey, Remaining) :-
    ElementKey == OverriddenKey,
    profile_without_key(Elements, OverriddenKey, Remaining).
profile_without_key([attribute(ElementKey, ElementValue)|Elements], OverriddenKey, [attribute(ElementKey, ElementValue)|Remaining]) :-
    ElementKey \== OverriddenKey,
    profile_without_key(Elements, OverriddenKey, Remaining).

test(the_key_schema_has_twenty_three_keys) :-
    gdpr_fine_calculation_profile_keys(ProfileKeys),
    length(ProfileKeys, 23).
test(what_if_one_cent_above_the_maximum_exceeds_it) :-
    gdpr_fine_calculation_what_if([attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(proposed_fine_amount_in_euro_cents, 1000000000)], proposed_fine_amount_in_euro_cents, 1000000001, amount_exceeds_legal_maximum).
test(what_if_at_the_maximum_stays_within_it) :-
    gdpr_fine_calculation_what_if([attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(proposed_fine_amount_in_euro_cents, 1000000001)], proposed_fine_amount_in_euro_cents, 1000000000, amount_within_legal_maximum).
test(what_if_adds_an_absent_key) :-
    gdpr_fine_calculation_what_if([attribute(infringed_provisions, [article_32]), attribute(proposed_fine_amount_in_euro_cents, 5)], infringer_is_undertaking, false, amount_within_legal_maximum).
test(what_if_leaves_one_occurrence_of_the_key) :-
    profile_with_value([attribute(infringer_is_undertaking, true), attribute(infringed_provisions, [article_5])], infringer_is_undertaking, false, Hypothesis),
    Hypothesis == [attribute(infringed_provisions, [article_5]), attribute(infringer_is_undertaking, false)].

test(what_if_at_the_maximum_does_not_exceed_it, fail) :-
    gdpr_fine_calculation_what_if([attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(proposed_fine_amount_in_euro_cents, 1000000001)], proposed_fine_amount_in_euro_cents, 1000000000, amount_exceeds_legal_maximum).
