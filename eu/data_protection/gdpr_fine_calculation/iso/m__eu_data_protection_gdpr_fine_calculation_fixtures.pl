% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation_fixtures, [gdpr_fine_calculation_subject/1, gdpr_fine_calculation_profile_for/2, gdpr_fine_calculation_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_gdpr_fine_calculation, [decide_gdpr_fine_calculation/2]).

gdpr_fine_calculation_subject(lower_tier_at_maximum).
gdpr_fine_calculation_subject(lower_tier_one_cent_above_maximum).
gdpr_fine_calculation_subject(order_non_compliance_at_maximum).
gdpr_fine_calculation_subject(order_non_compliance_one_cent_above_maximum).
gdpr_fine_calculation_subject(turnover_tie_at_500_million_euros).
gdpr_fine_calculation_subject(turnover_one_euro_above_500_million_euros).
gdpr_fine_calculation_subject(higher_tier_turnover_above_500_million_euros).
gdpr_fine_calculation_subject(gravest_of_several_above_maximum).
gdpr_fine_calculation_subject(gravest_of_several_at_maximum).
gdpr_fine_calculation_subject(separate_fines_not_linked).
gdpr_fine_calculation_subject(separate_fines_without_fault).
gdpr_fine_calculation_subject(several_provisions_link_key_missing).
gdpr_fine_calculation_subject(undertaking_key_missing).
gdpr_fine_calculation_subject(turnover_key_missing).
gdpr_fine_calculation_subject(proposed_amount_missing).
gdpr_fine_calculation_subject(unlisted_provision).
gdpr_fine_calculation_subject(listed_provision_control).
gdpr_fine_calculation_subject(undertaking_unsure).
gdpr_fine_calculation_subject(undertaking_stated_control).
gdpr_fine_calculation_subject(turnover_band_three_at_50_million_euros).
gdpr_fine_calculation_subject(turnover_band_four_one_euro_above_50_million_euros).
gdpr_fine_calculation_subject(negative_turnover).
gdpr_fine_calculation_subject(zero_turnover_control).
gdpr_fine_calculation_subject(duplicate_undertaking_key).
gdpr_fine_calculation_subject(factors_all_true).
gdpr_fine_calculation_subject(factors_all_false).
gdpr_fine_calculation_subject(factors_mixed).
gdpr_fine_calculation_subject(factors_non_compliance).
gdpr_fine_calculation_subject(factors_commitment_unsure).
gdpr_fine_calculation_subject(factors_commitment_missing).

gdpr_fine_calculation_profile_for(lower_tier_at_maximum, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(infringement_seriousness_level, low_seriousness), attribute(proposed_fine_amount_in_euro_cents, 1000000000)]).
gdpr_fine_calculation_profile_for(lower_tier_one_cent_above_maximum, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(infringement_seriousness_level, low_seriousness), attribute(proposed_fine_amount_in_euro_cents, 1000000001)]).
gdpr_fine_calculation_profile_for(order_non_compliance_at_maximum, [attribute(infringed_provisions, [non_compliance_with_supervisory_authority_order]), attribute(infringer_is_undertaking, false), attribute(proposed_fine_amount_in_euro_cents, 2000000000)]).
gdpr_fine_calculation_profile_for(order_non_compliance_one_cent_above_maximum, [attribute(infringed_provisions, [non_compliance_with_supervisory_authority_order]), attribute(infringer_is_undertaking, false), attribute(proposed_fine_amount_in_euro_cents, 2000000001)]).
gdpr_fine_calculation_profile_for(turnover_tie_at_500_million_euros, [attribute(infringed_provisions, [article_33]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 500000000), attribute(infringement_seriousness_level, low_seriousness), attribute(proposed_fine_amount_in_euro_cents, 1000000001)]).
gdpr_fine_calculation_profile_for(turnover_one_euro_above_500_million_euros, [attribute(infringed_provisions, [article_33]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 500000001), attribute(infringement_seriousness_level, low_seriousness), attribute(proposed_fine_amount_in_euro_cents, 1000000001)]).
gdpr_fine_calculation_profile_for(higher_tier_turnover_above_500_million_euros, [attribute(infringed_provisions, [article_5]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 500000001), attribute(infringement_seriousness_level, medium_seriousness), attribute(proposed_fine_amount_in_euro_cents, 2000000004)]).
gdpr_fine_calculation_profile_for(gravest_of_several_above_maximum, [attribute(infringed_provisions, [article_6, article_32, article_6]), attribute(infringements_concern_same_or_linked_processing_operations, true), attribute(infringements_intentional_or_negligent, true), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 1000000000), attribute(infringement_seriousness_level, high_seriousness), attribute(proposed_fine_amount_in_euro_cents, 4000000001)]).
gdpr_fine_calculation_profile_for(gravest_of_several_at_maximum, [attribute(infringed_provisions, [article_6, article_32, article_6]), attribute(infringements_concern_same_or_linked_processing_operations, true), attribute(infringements_intentional_or_negligent, true), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 1000000000), attribute(infringement_seriousness_level, high_seriousness), attribute(proposed_fine_amount_in_euro_cents, 4000000000)]).
gdpr_fine_calculation_profile_for(separate_fines_not_linked, [attribute(infringed_provisions, [article_6, article_32]), attribute(infringements_concern_same_or_linked_processing_operations, false)]).
gdpr_fine_calculation_profile_for(separate_fines_without_fault, [attribute(infringed_provisions, [article_6, article_32]), attribute(infringements_concern_same_or_linked_processing_operations, true), attribute(infringements_intentional_or_negligent, false)]).
gdpr_fine_calculation_profile_for(several_provisions_link_key_missing, [attribute(infringed_provisions, [article_5, article_32])]).
gdpr_fine_calculation_profile_for(undertaking_key_missing, [attribute(infringed_provisions, [article_32])]).
gdpr_fine_calculation_profile_for(turnover_key_missing, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, true), attribute(proposed_fine_amount_in_euro_cents, 5)]).
gdpr_fine_calculation_profile_for(proposed_amount_missing, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(infringement_seriousness_level, low_seriousness)]).
gdpr_fine_calculation_profile_for(unlisted_provision, [attribute(infringed_provisions, [article_99]), attribute(infringer_is_undertaking, false), attribute(infringement_seriousness_level, low_seriousness), attribute(proposed_fine_amount_in_euro_cents, 5)]).
gdpr_fine_calculation_profile_for(listed_provision_control, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, false), attribute(infringement_seriousness_level, low_seriousness), attribute(proposed_fine_amount_in_euro_cents, 5)]).
gdpr_fine_calculation_profile_for(undertaking_unsure, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, unsure), attribute(total_worldwide_annual_turnover_in_euros, 30000000), attribute(infringement_seriousness_level, medium_seriousness), attribute(proposed_fine_amount_in_euro_cents, 5)]).
gdpr_fine_calculation_profile_for(undertaking_stated_control, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 30000000), attribute(infringement_seriousness_level, medium_seriousness), attribute(proposed_fine_amount_in_euro_cents, 5)]).
gdpr_fine_calculation_profile_for(turnover_band_three_at_50_million_euros, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 50000000), attribute(infringement_seriousness_level, medium_seriousness), attribute(proposed_fine_amount_in_euro_cents, 200000000)]).
gdpr_fine_calculation_profile_for(turnover_band_four_one_euro_above_50_million_euros, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 50000001), attribute(infringement_seriousness_level, medium_seriousness), attribute(proposed_fine_amount_in_euro_cents, 200000000)]).
gdpr_fine_calculation_profile_for(negative_turnover, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, -1), attribute(proposed_fine_amount_in_euro_cents, 5)]).
gdpr_fine_calculation_profile_for(zero_turnover_control, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, true), attribute(total_worldwide_annual_turnover_in_euros, 0), attribute(proposed_fine_amount_in_euro_cents, 1000000000)]).
gdpr_fine_calculation_profile_for(duplicate_undertaking_key, [attribute(infringed_provisions, [article_32]), attribute(infringer_is_undertaking, true), attribute(infringer_is_undertaking, false)]).
gdpr_fine_calculation_profile_for(factors_all_true, [attribute(appropriate_measures_taken_to_mitigate_damage, true), attribute(controller_or_processor_went_above_and_beyond_its_obligations, true), attribute(relevant_previous_infringements_established, true), attribute(cooperation_limited_or_avoided_negative_consequences, true), attribute(infringement_notified_of_own_motion_before_authority_knew, true), attribute(notification_required_by_specific_notification_obligation, true), attribute(measures_previously_ordered_on_same_subject_matter, true), attribute(previously_ordered_measures_complied_with, true), attribute(reinforced_commitment_beyond_measures_ordered, true), attribute(adheres_to_approved_code_of_conduct_or_certification_mechanism, true), attribute(failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, true), attribute(financial_benefit_gained_from_infringement, true), attribute(calculated_amount_is_effective, true), attribute(calculated_amount_is_proportionate, true), attribute(calculated_amount_is_dissuasive, true), attribute(inability_to_pay_criteria_met, true)]).
gdpr_fine_calculation_profile_for(factors_all_false, [attribute(appropriate_measures_taken_to_mitigate_damage, false), attribute(controller_or_processor_went_above_and_beyond_its_obligations, false), attribute(relevant_previous_infringements_established, false), attribute(cooperation_limited_or_avoided_negative_consequences, false), attribute(infringement_notified_of_own_motion_before_authority_knew, false), attribute(notification_required_by_specific_notification_obligation, false), attribute(measures_previously_ordered_on_same_subject_matter, false), attribute(previously_ordered_measures_complied_with, false), attribute(reinforced_commitment_beyond_measures_ordered, false), attribute(adheres_to_approved_code_of_conduct_or_certification_mechanism, false), attribute(failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, false), attribute(financial_benefit_gained_from_infringement, false), attribute(calculated_amount_is_effective, false), attribute(calculated_amount_is_proportionate, false), attribute(calculated_amount_is_dissuasive, false), attribute(inability_to_pay_criteria_met, false)]).
gdpr_fine_calculation_profile_for(factors_mixed, [attribute(infringement_notified_of_own_motion_before_authority_knew, true), attribute(notification_required_by_specific_notification_obligation, false), attribute(measures_previously_ordered_on_same_subject_matter, true), attribute(previously_ordered_measures_complied_with, true), attribute(reinforced_commitment_beyond_measures_ordered, false), attribute(adheres_to_approved_code_of_conduct_or_certification_mechanism, true), attribute(failure_to_comply_with_code_or_certification_directly_relevant_to_infringement, false)]).
gdpr_fine_calculation_profile_for(factors_non_compliance, [attribute(measures_previously_ordered_on_same_subject_matter, true), attribute(previously_ordered_measures_complied_with, false)]).
gdpr_fine_calculation_profile_for(factors_commitment_unsure, [attribute(measures_previously_ordered_on_same_subject_matter, true), attribute(previously_ordered_measures_complied_with, true), attribute(reinforced_commitment_beyond_measures_ordered, unsure)]).
gdpr_fine_calculation_profile_for(factors_commitment_missing, [attribute(measures_previously_ordered_on_same_subject_matter, true), attribute(previously_ordered_measures_complied_with, true)]).

gdpr_fine_calculation_assess(Subject, Result) :-
    gdpr_fine_calculation_profile_for(Subject, Profile),
    decide_gdpr_fine_calculation(Profile, Result).
