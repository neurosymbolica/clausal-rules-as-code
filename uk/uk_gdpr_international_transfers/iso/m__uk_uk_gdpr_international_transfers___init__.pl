% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_international_transfers___init__, [root_export/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_international_transfers_kernel, [uk_gdpr_international_transfers_input_problems/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_citations, [citation/2, implements/1]).
:- use_module(m__uk_uk_gdpr_international_transfers_uk_gdpr_international_transfers, [decide_uk_gdpr_international_transfers/2, uk_appropriate_safeguards/3, uk_approval_regulations_power/3, uk_gdpr_international_transfers_checklist/2, uk_gdpr_international_transfers_decision_resolvable/1, uk_gdpr_international_transfers_status/2, uk_gdpr_international_transfers_status_values/1, uk_transfer_condition/3, uk_transfer_permitted/3]).
:- use_module(m__uk_uk_gdpr_international_transfers_queries, [approval_regulations_may_be_made/0, approval_regulations_may_not_be_made/0, article_47a_4_regulations/0, authorised_administrative_arrangement/0, authorised_contractual_clauses/0, binding_corporate_rules/0, certification_with_commitments/0, code_of_conduct_with_commitments/0, commission_clauses_document_status/0, commission_standard_clauses/0, condition_met_by_appropriate_safeguards/0, condition_met_by_approval_regulations/0, condition_met_by_derogation/0, condition_not_met/0, controller_or_processor_considers_test_met/0, derogation_for_specific_situation_relied_on/0, duplicate_key/1, in_force_at_transfer/0, indeterminate/1, input_problems/1, inputs_relied_on/1, needs_legal_review/2, no_safeguards/0, not_in_force_at_transfer/0, not_subject_to_appropriate_safeguards/0, open_textured/2, provenance/2, public_body_instrument/0, public_body_parties_consider_test_met/0, safeguard_mechanism/0, secretary_of_state_considers_test_met/0, secretary_of_state_standard_clauses/0, subject_to_appropriate_safeguards/0, transfer_approved_by_regulations_in_force/0, transfer_breaches_article_49a_restriction/0, transfer_complies_with_other_provisions/0, transfer_not_permitted/0, transfer_permitted/0, treated_as_not_issued/0, uk_gdpr_international_transfers_profile_keys/1, uk_gdpr_international_transfers_what_if/4, unknown_key/1, unsure/0, wrong_type/1]).
:- use_module(m__uk_uk_gdpr_international_transfers_fixtures, [uk_gdpr_international_transfers_assess/2, uk_gdpr_international_transfers_profile_for/2, uk_gdpr_international_transfers_subject/1]).

root_export(approval_regulations_may_be_made).
root_export(approval_regulations_may_not_be_made).
root_export(article_47a_4_regulations).
root_export(authorised_administrative_arrangement).
root_export(authorised_contractual_clauses).
root_export(binding_corporate_rules).
root_export(certification_with_commitments).
root_export(code_of_conduct_with_commitments).
root_export(commission_clauses_document_status).
root_export(commission_standard_clauses).
root_export(condition_met_by_appropriate_safeguards).
root_export(condition_met_by_approval_regulations).
root_export(condition_met_by_derogation).
root_export(condition_not_met).
root_export(controller_or_processor_considers_test_met).
root_export(derogation_for_specific_situation_relied_on).
root_export(in_force_at_transfer).
root_export(no_safeguards).
root_export(not_in_force_at_transfer).
root_export(not_subject_to_appropriate_safeguards).
root_export(public_body_instrument).
root_export(public_body_parties_consider_test_met).
root_export(safeguard_mechanism).
root_export(secretary_of_state_considers_test_met).
root_export(secretary_of_state_standard_clauses).
root_export(subject_to_appropriate_safeguards).
root_export(transfer_approved_by_regulations_in_force).
root_export(transfer_breaches_article_49a_restriction).
root_export(transfer_complies_with_other_provisions).
root_export(transfer_not_permitted).
root_export(transfer_permitted).
root_export(treated_as_not_issued).
root_export(unsure).
