% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_codes_and_certification_queries, [gdpr_codes_and_certification_profile_keys/1, gdpr_codes_and_certification_what_if/4, gdpr_codes_and_certification_referral_citation/2, gdpr_codes_and_certification_result_atom/2, gdpr_codes_and_certification_item_authority/3]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_kernel, [gdpr_codes_and_certification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_gdpr_codes_and_certification, [gdpr_codes_and_certification_status/2, gdpr_codes_and_certification_checklist/2, open_textured/2, monitoring_by_accredited_body/1, not_yet_issued/0, maximum_period_ended/0, not_issued_by_competent_issuer/0, criteria_not_approved/0, issued_without_informing_supervisory_authority/0, withdrawn/0, withdrawal_required/0, within_maximum_period/0, not_relied_on_for_transfers/0, transfer_conditions_not_met/0, transfer_conditions_met/0, article_41_not_applicable/0, not_a_code_under_article_40_2/0, code_not_approved/0, monitoring_mechanisms_missing/0, no_accredited_monitoring_body/0, not_yet_accredited/0, accreditation_revoked/0, not_accredited_by_entity_named_in_article_43_1/0, accreditation_conditions_not_met/0, revocation_required/0, accreditation_conditions_met/0, take_appropriate_action_on_infringement/0, inform_supervisory_authority_of_actions_and_reasons/0]).

gdpr_codes_and_certification_profile_keys([certification_issuer, certification_body_accredited, certification_criteria_approved, supervisory_authority_informed_before_issue_or_renewal, certification_withdrawn, certification_requirements_not_met, certification_holder_not_subject_to_regulation, certification_holder_binding_commitments_made, processing_by_public_authority_or_body, code_prepared_by_body_representing_controllers_or_processors, code_approved_by_competent_supervisory_authority, code_contains_monitoring_mechanisms, monitoring_body_accredited, code_adhered_to_by_party_not_subject_to_regulation, code_has_general_validity, code_adherent_binding_commitments_made, monitoring_body_accreditation_revoked, monitoring_body_independence_and_expertise_demonstrated, monitoring_body_eligibility_monitoring_and_review_procedures_established, monitoring_body_complaint_procedures_and_structures_established, monitoring_body_no_conflict_of_interests_demonstrated, monitoring_body_actions_infringe_regulation, certification_body_accreditation_revoked, certification_body_accrediting_entity, certification_body_independence_and_expertise_demonstrated, certification_body_undertook_to_respect_approved_criteria, certification_body_issuing_review_and_withdrawal_procedures_established, certification_body_complaint_procedures_and_structures_established, certification_body_no_conflict_of_interests_demonstrated, certification_body_actions_infringe_regulation]).

gdpr_codes_and_certification_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    profile_with_value(Profile, OverriddenKey, NewValue, Hypothesis),
    gdpr_codes_and_certification_status(Hypothesis, NewStatus).

profile_with_value(Profile, Key, Value, Hypothesis) :-
    profile_without_key(Profile, Key, Remaining),
    append(Remaining, [attribute(Key, Value)], Hypothesis).

profile_without_key([], _Key, []).
profile_without_key([attribute(Key, _Value)|Attributes], Key, Remaining) :-
    profile_without_key(Attributes, Key, Remaining).
profile_without_key([attribute(OtherKey, Value)|Attributes], Key, [attribute(OtherKey, Value)|Remaining]) :-
    dif(OtherKey, Key),
    profile_without_key(Attributes, Key, Remaining).

gdpr_codes_and_certification_referral_citation(Key, Citation) :-
    open_textured(Key, Citation).

gdpr_codes_and_certification_result_atom(certification_validity, not_yet_issued) :-
    not_yet_issued.
gdpr_codes_and_certification_result_atom(certification_validity, maximum_period_ended) :-
    maximum_period_ended.
gdpr_codes_and_certification_result_atom(certification_validity, not_issued_by_competent_issuer) :-
    not_issued_by_competent_issuer.
gdpr_codes_and_certification_result_atom(certification_validity, criteria_not_approved) :-
    criteria_not_approved.
gdpr_codes_and_certification_result_atom(certification_validity, issued_without_informing_supervisory_authority) :-
    issued_without_informing_supervisory_authority.
gdpr_codes_and_certification_result_atom(certification_validity, withdrawn) :-
    withdrawn.
gdpr_codes_and_certification_result_atom(certification_validity, withdrawal_required) :-
    withdrawal_required.
gdpr_codes_and_certification_result_atom(certification_validity, within_maximum_period) :-
    within_maximum_period.
gdpr_codes_and_certification_result_atom(certification_transfer, not_relied_on_for_transfers) :-
    not_relied_on_for_transfers.
gdpr_codes_and_certification_result_atom(certification_transfer, transfer_conditions_not_met) :-
    transfer_conditions_not_met.
gdpr_codes_and_certification_result_atom(certification_transfer, transfer_conditions_met) :-
    transfer_conditions_met.
gdpr_codes_and_certification_result_atom(code_monitoring, article_41_not_applicable) :-
    article_41_not_applicable.
gdpr_codes_and_certification_result_atom(code_monitoring, not_a_code_under_article_40_2) :-
    not_a_code_under_article_40_2.
gdpr_codes_and_certification_result_atom(code_monitoring, code_not_approved) :-
    code_not_approved.
gdpr_codes_and_certification_result_atom(code_monitoring, monitoring_mechanisms_missing) :-
    monitoring_mechanisms_missing.
gdpr_codes_and_certification_result_atom(code_monitoring, no_accredited_monitoring_body) :-
    no_accredited_monitoring_body.
gdpr_codes_and_certification_result_atom(code_monitoring, monitoring_by_accredited_body(Duties)) :-
    monitoring_by_accredited_body(Duties).
gdpr_codes_and_certification_result_atom(code_transfer, not_relied_on_for_transfers) :-
    not_relied_on_for_transfers.
gdpr_codes_and_certification_result_atom(code_transfer, transfer_conditions_not_met) :-
    transfer_conditions_not_met.
gdpr_codes_and_certification_result_atom(code_transfer, transfer_conditions_met) :-
    transfer_conditions_met.
gdpr_codes_and_certification_result_atom(monitoring_body_duties, take_appropriate_action_on_infringement) :-
    take_appropriate_action_on_infringement.
gdpr_codes_and_certification_result_atom(monitoring_body_duties, inform_supervisory_authority_of_actions_and_reasons) :-
    inform_supervisory_authority_of_actions_and_reasons.
gdpr_codes_and_certification_result_atom(monitoring_body_accreditation, not_yet_accredited) :-
    not_yet_accredited.
gdpr_codes_and_certification_result_atom(monitoring_body_accreditation, accreditation_revoked) :-
    accreditation_revoked.
gdpr_codes_and_certification_result_atom(monitoring_body_accreditation, accreditation_conditions_not_met) :-
    accreditation_conditions_not_met.
gdpr_codes_and_certification_result_atom(monitoring_body_accreditation, revocation_required) :-
    revocation_required.
gdpr_codes_and_certification_result_atom(monitoring_body_accreditation, accreditation_conditions_met) :-
    accreditation_conditions_met.
gdpr_codes_and_certification_result_atom(certification_body_accreditation, not_yet_accredited) :-
    not_yet_accredited.
gdpr_codes_and_certification_result_atom(certification_body_accreditation, maximum_period_ended) :-
    maximum_period_ended.
gdpr_codes_and_certification_result_atom(certification_body_accreditation, accreditation_revoked) :-
    accreditation_revoked.
gdpr_codes_and_certification_result_atom(certification_body_accreditation, not_accredited_by_entity_named_in_article_43_1) :-
    not_accredited_by_entity_named_in_article_43_1.
gdpr_codes_and_certification_result_atom(certification_body_accreditation, accreditation_conditions_not_met) :-
    accreditation_conditions_not_met.
gdpr_codes_and_certification_result_atom(certification_body_accreditation, revocation_required) :-
    revocation_required.
gdpr_codes_and_certification_result_atom(certification_body_accreditation, accreditation_conditions_met) :-
    accreditation_conditions_met.

gdpr_codes_and_certification_item_authority(Profile, Identifier, Citation) :-
    gdpr_codes_and_certification_checklist(Profile, Items),
    member(item(Identifier, _Status, Citation), Items).

test(referral_lookup_reads_one_row) :-
    gdpr_codes_and_certification_referral_citation(certification_requirements_not_met, cite(eu_reg_2016_679_art_42_7)).
test(referral_lookup_enumerates_eight_keys_once_each) :-
    findall(Key, gdpr_codes_and_certification_referral_citation(Key, _Citation), Keys),
    length(Keys, 8),
    sort(Keys, SortedKeys),
    length(SortedKeys, 8).
test(validity_part_has_eight_answers) :-
    findall(Answer, gdpr_codes_and_certification_result_atom(certification_validity, Answer), Answers),
    length(Answers, 8).
test(certification_body_ladder_can_end_a_period) :-
    gdpr_codes_and_certification_result_atom(certification_body_accreditation, maximum_period_ended).
test(monitoring_answer_names_the_duties_in_order) :-
    gdpr_codes_and_certification_result_atom(code_monitoring, monitoring_by_accredited_body(Duties)),
    Duties == [take_appropriate_action_on_infringement, inform_supervisory_authority_of_actions_and_reasons].
test(what_if_starts_indeterminate) :-
    gdpr_codes_and_certification_status([attribute(processing_by_public_authority_or_body, false), attribute(code_adhered_to_by_party_not_subject_to_regulation, false)], indeterminate).
test(what_if_public_authority_settles_the_code) :-
    gdpr_codes_and_certification_what_if([attribute(processing_by_public_authority_or_body, false), attribute(code_adhered_to_by_party_not_subject_to_regulation, false)], processing_by_public_authority_or_body, true, Status),
    Status == code_result.
test(what_if_unsure_judgement_goes_to_the_lawyer) :-
    gdpr_codes_and_certification_what_if([attribute(processing_by_public_authority_or_body, false), attribute(code_adhered_to_by_party_not_subject_to_regulation, false)], code_prepared_by_body_representing_controllers_or_processors, unsure, Status),
    Status == indeterminate.
test(item_authority_carries_the_citation) :-
    gdpr_codes_and_certification_item_authority([attribute(processing_by_public_authority_or_body, true)], public_authority_processing, cite(eu_reg_2016_679_art_41_6)).

test(a_crisp_key_has_no_referral_citation, fail) :-
    gdpr_codes_and_certification_referral_citation(certification_withdrawn, _Citation).
test(monitoring_body_ladder_never_ends_a_period, fail) :-
    gdpr_codes_and_certification_result_atom(monitoring_body_accreditation, maximum_period_ended).
