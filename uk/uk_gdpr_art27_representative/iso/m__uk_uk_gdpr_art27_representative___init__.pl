% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_art27_representative_kernel, [uk_gdpr_art27_representative_input_problems/2]).
:- use_module(m__uk_uk_gdpr_art27_representative_citations, [citation/2, implements/1]).
:- use_module(m__uk_uk_gdpr_art27_representative_uk_gdpr_art27_representative, [all_requirements_met/0, applies_by_establishment/0, applies_by_public_international_law/0, applies_by_targeting/0, decide_uk_gdpr_art27_representative/2, designation_in_writing/0, exempt_art27_2_a/0, exempt_art27_2_b/0, mandate_on_all_issues_related_to_processing/0, mandate_to_be_addressed_by_commission_and_data_subjects/0, no_representative_designated/0, not_applicable/0, representative_designation_check/3, representative_designation_duty/3, representative_in_united_kingdom/0, required/0, territorial_scope_not_met/0, uk_gdpr_art27_representative_checklist/2, uk_gdpr_art27_representative_decision_resolvable/1, uk_gdpr_art27_representative_status/2, uk_gdpr_art27_representative_status_values/1, uk_gdpr_territorial_scope/3]).
:- use_module(m__uk_uk_gdpr_art27_representative_queries, [uk_gdpr_art27_representative_profile_keys/1, uk_gdpr_art27_representative_what_if/4]).
:- use_module(m__uk_uk_gdpr_art27_representative_fixtures, [uk_gdpr_art27_representative_assess/2, uk_gdpr_art27_representative_profile_for/2, uk_gdpr_art27_representative_subject/1]).

root_export(all_requirements_met).
root_export(applies_by_establishment).
root_export(applies_by_public_international_law).
root_export(applies_by_targeting).
root_export(controller).
root_export(data_subjects_in_united_kingdom).
root_export(designation_in_writing).
root_export(domestic_law_applies_by_public_international_law).
root_export(duplicate_key).
root_export(established_in_united_kingdom).
root_export(exempt_art27_2_a).
root_export(exempt_art27_2_b).
root_export(indeterminate).
root_export(input_problems).
root_export(inputs_relied_on).
root_export(mandate_covers_all_issues_related_to_processing).
root_export(mandate_on_all_issues_related_to_processing).
root_export(mandate_to_be_addressed_by_commission_and_data_subjects).
root_export(monitoring_behaviour_of_data_subjects_in_united_kingdom).
root_export(needs_legal_review).
root_export(no_representative_designated).
root_export(not_applicable).
root_export(occasional_processing).
root_export(offering_goods_or_services_to_data_subjects_in_united_kingdom).
root_export(open_textured).
root_export(party_role).
root_export(processing_in_context_of_establishment_activities).
root_export(processor).
root_export(provenance).
root_export(public_authority_or_body).
root_export(relevant_processing_of_personal_data).
root_export(representative_designated).
root_export(representative_designated_in_writing).
root_export(representative_in_united_kingdom).
root_export(representative_mandated_to_be_addressed_by_commission_and_data_subjects).
root_export(required).
root_export(requirements_not_met).
root_export(special_or_criminal_data_on_large_scale).
root_export(territorial_scope_not_met).
root_export(unknown_key).
root_export(unlikely_to_result_in_risk).
root_export(unsure).
root_export(wrong_type).
