% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_fixtures, [gdpr_chapter_v_transfers_subject/1, gdpr_chapter_v_transfers_profile_for/2, gdpr_chapter_v_transfers_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer, [decide_transfer/2]).

gdpr_chapter_v_transfers_subject(adequacy_attested_true).
gdpr_chapter_v_transfers_subject(adequacy_false_safeguard_false_no_claim).
gdpr_chapter_v_transfers_subject(binding_corporate_rules_over_false_safeguard).
gdpr_chapter_v_transfers_subject(binding_corporate_rules_false_inert).
gdpr_chapter_v_transfers_subject(binding_corporate_rules_adequacy_absent_safeguard_unsure).
gdpr_chapter_v_transfers_subject(adequacy_absent_safeguard_absent).
gdpr_chapter_v_transfers_subject(safeguard_true_adequacy_absent).
gdpr_chapter_v_transfers_subject(adequacy_absent_safeguard_false_claim_a).
gdpr_chapter_v_transfers_subject(adequacy_false_safeguard_true).
gdpr_chapter_v_transfers_subject(adequacy_false_safeguard_absent).
gdpr_chapter_v_transfers_subject(safeguard_unsure_claim_b_contract_absent).
gdpr_chapter_v_transfers_subject(safeguard_unsure_claim_b_contract_true).
gdpr_chapter_v_transfers_subject(consent_made_out).
gdpr_chapter_v_transfers_subject(consent_public_powers).
gdpr_chapter_v_transfers_subject(consent_not_obtained).
gdpr_chapter_v_transfers_subject(contract_made_out).
gdpr_chapter_v_transfers_subject(contract_public_powers).
gdpr_chapter_v_transfers_subject(data_subject_interest_contract_made_out).
gdpr_chapter_v_transfers_subject(data_subject_interest_contract_public_powers).
gdpr_chapter_v_transfers_subject(public_interest_public_powers).
gdpr_chapter_v_transfers_subject(public_interest_not_important).
gdpr_chapter_v_transfers_subject(legal_claims_necessary).
gdpr_chapter_v_transfers_subject(legal_claims_unsure).
gdpr_chapter_v_transfers_subject(vital_interests_made_out).
gdpr_chapter_v_transfers_subject(vital_interests_absent).
gdpr_chapter_v_transfers_subject(register_requester_absent).
gdpr_chapter_v_transfers_subject(register_requester_false).
gdpr_chapter_v_transfers_subject(register_flags_absent).
gdpr_chapter_v_transfers_subject(second_subparagraph_made_out).
gdpr_chapter_v_transfers_subject(second_subparagraph_point_met).
gdpr_chapter_v_transfers_subject(second_subparagraph_contract_unsure).
gdpr_chapter_v_transfers_subject(well_formed_counterpart).
gdpr_chapter_v_transfers_subject(malformed_profile).
gdpr_chapter_v_transfers_subject(onward_and_article_48_recorded).
gdpr_chapter_v_transfers_subject(recorded_facts_change_nothing).

gdpr_chapter_v_transfers_profile_for(adequacy_attested_true, [attribute(adequacy_decision_in_force, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none)))]).
gdpr_chapter_v_transfers_profile_for(adequacy_false_safeguard_false_no_claim, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false)]).
gdpr_chapter_v_transfers_profile_for(binding_corporate_rules_over_false_safeguard, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(binding_corporate_rules_approved, attested(true, attestation(fixture_host, fixture_time, fixture_reason, document(fixture_upload, fixture_content_hash))))]).
gdpr_chapter_v_transfers_profile_for(binding_corporate_rules_false_inert, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(binding_corporate_rules_approved, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none)))]).
gdpr_chapter_v_transfers_profile_for(binding_corporate_rules_adequacy_absent_safeguard_unsure, [attribute(safeguard_in_place, unsure), attribute(binding_corporate_rules_approved, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none)))]).
gdpr_chapter_v_transfers_profile_for(adequacy_absent_safeguard_absent, []).
gdpr_chapter_v_transfers_profile_for(safeguard_true_adequacy_absent, [attribute(safeguard_in_place, true)]).
gdpr_chapter_v_transfers_profile_for(adequacy_absent_safeguard_false_claim_a, [attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_a), attribute(explicit_consent_obtained, true)]).
gdpr_chapter_v_transfers_profile_for(adequacy_false_safeguard_true, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, true)]).
gdpr_chapter_v_transfers_profile_for(adequacy_false_safeguard_absent, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none)))]).
gdpr_chapter_v_transfers_profile_for(safeguard_unsure_claim_b_contract_absent, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, unsure), attribute(derogation_claimed, art49_1_b)]).
gdpr_chapter_v_transfers_profile_for(safeguard_unsure_claim_b_contract_true, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, unsure), attribute(derogation_claimed, art49_1_b), attribute(contract_necessity, true)]).
gdpr_chapter_v_transfers_profile_for(consent_made_out, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_a), attribute(explicit_consent_obtained, true)]).
gdpr_chapter_v_transfers_profile_for(consent_public_powers, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_a), attribute(explicit_consent_obtained, true), attribute(public_authority_public_powers, true)]).
gdpr_chapter_v_transfers_profile_for(consent_not_obtained, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_a), attribute(explicit_consent_obtained, false)]).
gdpr_chapter_v_transfers_profile_for(contract_made_out, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_b), attribute(contract_necessity, true)]).
gdpr_chapter_v_transfers_profile_for(contract_public_powers, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_b), attribute(contract_necessity, true), attribute(public_authority_public_powers, true)]).
gdpr_chapter_v_transfers_profile_for(data_subject_interest_contract_made_out, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_c), attribute(data_subject_interest_contract_necessity, true)]).
gdpr_chapter_v_transfers_profile_for(data_subject_interest_contract_public_powers, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_c), attribute(data_subject_interest_contract_necessity, true), attribute(public_authority_public_powers, true)]).
gdpr_chapter_v_transfers_profile_for(public_interest_public_powers, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_d), attribute(important_public_interest, true), attribute(public_authority_public_powers, true)]).
gdpr_chapter_v_transfers_profile_for(public_interest_not_important, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_d), attribute(important_public_interest, false), attribute(public_authority_public_powers, true)]).
gdpr_chapter_v_transfers_profile_for(legal_claims_necessary, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_e), attribute(legal_claims_necessity, true)]).
gdpr_chapter_v_transfers_profile_for(legal_claims_unsure, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_e), attribute(legal_claims_necessity, unsure)]).
gdpr_chapter_v_transfers_profile_for(vital_interests_made_out, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_f), attribute(vital_interests_necessity, true)]).
gdpr_chapter_v_transfers_profile_for(vital_interests_absent, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_f)]).
gdpr_chapter_v_transfers_profile_for(register_requester_absent, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_g), attribute(register_public_by_law, true), attribute(register_consultation_conditions_fulfilled, true), attribute(register_not_entire, true)]).
gdpr_chapter_v_transfers_profile_for(register_requester_false, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_g), attribute(register_public_by_law, true), attribute(register_consultation_conditions_fulfilled, true), attribute(register_not_entire, true), attribute(register_requester_condition_met, false)]).
gdpr_chapter_v_transfers_profile_for(register_flags_absent, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_g), attribute(register_consultation_conditions_fulfilled, true)]).
gdpr_chapter_v_transfers_profile_for(second_subparagraph_made_out, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_second_subpara), attribute(explicit_consent_obtained, false), attribute(contract_necessity, false), attribute(data_subject_interest_contract_necessity, false), attribute(important_public_interest, false), attribute(legal_claims_necessity, false), attribute(vital_interests_necessity, false), attribute(register_public_by_law, false), attribute(legitimate_interests_derogation, true)]).
gdpr_chapter_v_transfers_profile_for(second_subparagraph_point_met, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_second_subpara), attribute(explicit_consent_obtained, true), attribute(legitimate_interests_derogation, true)]).
gdpr_chapter_v_transfers_profile_for(second_subparagraph_contract_unsure, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(derogation_claimed, art49_1_second_subpara), attribute(explicit_consent_obtained, false), attribute(contract_necessity, unsure), attribute(data_subject_interest_contract_necessity, false), attribute(important_public_interest, false), attribute(legal_claims_necessity, false), attribute(vital_interests_necessity, false), attribute(register_public_by_law, false), attribute(legitimate_interests_derogation, true)]).
gdpr_chapter_v_transfers_profile_for(well_formed_counterpart, [attribute(explicit_consent_obtained, false), attribute(safeguard_in_place, true)]).
gdpr_chapter_v_transfers_profile_for(malformed_profile, [attribute(explicit_consent_obtained, unsure), attribute(safeguard_in_place, true), attribute(safeguard_in_place, false), attribute(transfer_destination, usa)]).
gdpr_chapter_v_transfers_profile_for(onward_and_article_48_recorded, [attribute(adequacy_decision_in_force, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(transfer_is_onward_transfer, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(third_country_judgment_or_decision_requires_transfer, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(international_agreement_basis_for_judgment_or_decision, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none)))]).
gdpr_chapter_v_transfers_profile_for(recorded_facts_change_nothing, [attribute(adequacy_decision_in_force, attested(false, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(safeguard_in_place, false), attribute(transfer_is_onward_transfer, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(third_country_judgment_or_decision_requires_transfer, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none))), attribute(international_agreement_basis_for_judgment_or_decision, attested(true, attestation(fixture_host, fixture_time, fixture_reason, none)))]).

gdpr_chapter_v_transfers_assess(Subject, Result) :-
    gdpr_chapter_v_transfers_profile_for(Subject, Profile),
    decide_transfer(Profile, Result).
