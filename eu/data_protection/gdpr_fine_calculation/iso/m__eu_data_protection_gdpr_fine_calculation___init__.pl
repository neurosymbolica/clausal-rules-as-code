% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_fine_calculation___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_kernel, [gdpr_fine_calculation_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_citations, [citation/2, implements/1]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_gdpr_fine_calculation, [amount_exceeds_legal_maximum/1, amount_within_legal_maximum/1, circumstance_does_not_arise/0, decide_gdpr_fine_calculation/2, fine_adjustment_factor/4, fine_legal_maximum_check/3, fine_starting_amount/3, fixed_amount/0, fixed_amount_for_non_undertaking/0, further_adjustment_necessary/0, gdpr_fine_calculation_checklist/2, gdpr_fine_calculation_decision_resolvable/1, gdpr_fine_calculation_status/2, gdpr_fine_calculation_status_values/1, gravest_of_several_infringements/0, high_seriousness/0, higher_maximum_tier/0, increase_may_be_considered/0, indeterminate/1, input_problems/1, inputs_relied_on/1, legal_maximum/4, likely_aggravating_or_neutral/0, low_seriousness/0, lower_maximum_tier/0, may_be_aggravating/0, may_be_aggravating_or_separate_infringement/0, may_be_mitigating/0, medium_seriousness/0, mitigating/0, needs_legal_review/2, neutral/0, no_effect_stated/0, no_reduction_for_inability_to_pay/0, no_turnover_adjustment_above_500_million_euros/0, no_turnover_adjustment_stated_for_non_undertaking/0, not_governed_here/1, not_mitigating/0, open_textured/2, percentage_of_turnover/0, reduction_may_be_considered/0, requirement_met/0, separate_fine_for_each_infringement/0, seriousness_range/3, single_infringement/0, starting_amount/3, turnover_adjustment_range/2]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_queries, [gdpr_fine_calculation_profile_keys/1, gdpr_fine_calculation_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_fine_calculation_fixtures, [gdpr_fine_calculation_assess/2, gdpr_fine_calculation_profile_for/2, gdpr_fine_calculation_subject/1]).

root_export(action_to_mitigate_damage).
root_export(adherence_to_codes_of_conduct_or_certification).
root_export(adheres_to_approved_code_of_conduct_or_certification_mechanism).
root_export(appropriate_measures_taken_to_mitigate_damage).
root_export(calculated_amount_is_dissuasive).
root_export(calculated_amount_is_effective).
root_export(calculated_amount_is_proportionate).
root_export(circumstance_does_not_arise).
root_export(compliance_with_measures_previously_ordered).
root_export(controller_or_processor_went_above_and_beyond_its_obligations).
root_export(cooperation_limited_or_avoided_negative_consequences).
root_export(cooperation_with_supervisory_authority).
root_export(degree_of_responsibility).
root_export(dissuasiveness).
root_export(duplicate_key).
root_export(effectiveness).
root_export(failure_to_comply_with_code_or_certification_directly_relevant_to_infringement).
root_export(financial_benefit_from_infringement).
root_export(financial_benefit_gained_from_infringement).
root_export(fixed_amount).
root_export(fixed_amount_for_non_undertaking).
root_export(further_adjustment_necessary).
root_export(gravest_of_several_infringements).
root_export(high_seriousness).
root_export(higher_maximum_tier).
root_export(inability_to_pay).
root_export(inability_to_pay_criteria_met).
root_export(increase_may_be_considered).
root_export(infringed_provisions).
root_export(infringement_notified_of_own_motion_before_authority_knew).
root_export(infringement_seriousness_level).
root_export(infringements_concern_same_or_linked_processing_operations).
root_export(infringements_intentional_or_negligent).
root_export(infringer_is_undertaking).
root_export(likely_aggravating_or_neutral).
root_export(low_seriousness).
root_export(lower_maximum_tier).
root_export(manner_infringement_became_known).
root_export(may_be_aggravating).
root_export(may_be_aggravating_or_separate_infringement).
root_export(may_be_mitigating).
root_export(measures_previously_ordered_on_same_subject_matter).
root_export(medium_seriousness).
root_export(mitigating).
root_export(neutral).
root_export(no_effect_stated).
root_export(no_reduction_for_inability_to_pay).
root_export(no_turnover_adjustment_above_500_million_euros).
root_export(no_turnover_adjustment_stated_for_non_undertaking).
root_export(not_mitigating).
root_export(notification_required_by_specific_notification_obligation).
root_export(percentage_of_turnover).
root_export(previous_infringements).
root_export(previously_ordered_measures_complied_with).
root_export(proportionality).
root_export(proposed_fine_amount_in_euro_cents).
root_export(reduction_may_be_considered).
root_export(reinforced_commitment_beyond_measures_ordered).
root_export(relevant_previous_infringements_established).
root_export(requirement_met).
root_export(separate_fine_for_each_infringement).
root_export(single_infringement).
root_export(total_worldwide_annual_turnover_in_euros).
root_export(unknown_key).
root_export(unsure).
root_export(wrong_type).
