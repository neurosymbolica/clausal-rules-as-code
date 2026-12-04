% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_special_categories_kernel, [gdpr_special_categories_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_citations, [citation/2, implements/1]).
:- use_module(m__eu_data_protection_gdpr_special_categories_processing_permitted, [decide_processing_permitted/2, decide_special_category_processing/2, processing_permitted/2, processing_permitted_checklist/2, processing_permitted_decision_resolvable/1, processing_permitted_status/2, processing_permitted_status_values/1, special_category_outside_facts/2, special_category_scope/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_permitted_bases, [decide_permitted_bases/2, permitted_bases/2, permitted_bases_checklist/2, permitted_bases_decision_resolvable/1, permitted_bases_status/2, permitted_bases_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_special_categories_queries, [attestation/4, attested/2, cross_reference_unresolved/2, document/2, duplicate_key/1, gdpr_special_categories_profile_keys/1, gdpr_special_categories_what_if/4, indeterminate/1, input_problems/1, inputs_relied_on/1, needs_legal_review/2, open_textured/2, outside_fact/2, provenance/2, resolution/2, special_category_verdict/4, url/2, wrong_type/1]).
:- use_module(m__eu_data_protection_gdpr_special_categories_fixtures, [gdpr_special_categories_assess/2, gdpr_special_categories_profile_for/2, gdpr_special_categories_subject/1]).

root_export(absent).
root_export(accordance_with_article_89_1).
root_export(appropriate_safeguards).
root_export(art10_authorised_by_law).
root_export(art10_official_authority).
root_export(art9_2_a).
root_export(art9_2_b).
root_export(art9_2_c).
root_export(art9_2_d).
root_export(art9_2_e).
root_export(art9_2_f).
root_export(art9_2_g).
root_export(art9_2_h).
root_export(art9_2_i).
root_export(art9_2_j).
root_export(attested_not_modelled).
root_export(authorising_law_proportionate_and_respects_essence).
root_export(biometric_data_present).
root_export(biometric_used_for_unique_identification).
root_export(comprehensive_register_of_criminal_convictions).
root_export(concerns_health).
root_export(concerns_sex_life_or_sexual_orientation).
root_export(consent_purposes_specified).
root_export(consent_satisfies_definition).
root_export(criminal_data_authorising_law_exists).
root_export(criminal_data_law_safeguards_appropriate).
root_export(criminal_offence_data_present).
root_export(data_not_disclosed_outside_body_without_consent).
root_export(data_subject_incapable_of_giving_consent).
root_export(employment_law_or_collective_agreement_authorises).
root_export(employment_social_security_or_social_protection_field).
root_export(exception_claimed).
root_export(explicit_consent_given).
root_export(genetic_data_present).
root_export(health_care_law_basis_exists).
root_export(manifestly_made_public_by_data_subject).
root_export(member_state_further_conditions_exist).
root_export(none).
root_export(not_attempted).
root_export(not_for_profit_body_with_specified_aim).
root_export(not_special_category_data).
root_export(processed_under_professional_secrecy).
root_export(processing_in_course_of_legitimate_activities).
root_export(processing_limited_to_data_made_public_by_the_data_subject).
root_export(processing_necessary).
root_export(processing_relates_solely_to_members_or_regular_contacts).
root_export(processing_under_official_authority_control).
root_export(prohibition_lifting_barred_by_law).
root_export(public_health_law_basis_exists).
root_export(public_health_public_interest).
root_export(purpose_is_archiving_research_or_statistics).
root_export(purpose_is_health_or_social_care).
root_export(purpose_is_legal_claims_or_judicial_capacity).
root_export(pursuant_to_contract_with_health_professional).
root_export(research_archiving_statistics_law_basis_exists).
root_export(reveals_political_opinions).
root_export(reveals_racial_or_ethnic_origin).
root_export(reveals_religious_or_philosophical_beliefs).
root_export(reveals_trade_union_membership).
root_export(substantial_public_interest).
root_export(substantial_public_interest_law_exists).
root_export(suitable_and_specific_measures).
root_export(unknown_key).
root_export(unsure).
root_export(vital_interest_at_stake).
