% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_codes_and_certification_fixtures, [gdpr_codes_and_certification_subject/1, gdpr_codes_and_certification_profile_for/2, gdpr_codes_and_certification_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_gdpr_codes_and_certification, [certification_status/5, code_monitoring_status/3, accreditation_status/6]).

gdpr_codes_and_certification_subject(Subject) :-
    subject_case(Subject, _Request, _BaseName, _Changes).

gdpr_codes_and_certification_profile_for(Subject, Profile) :-
    subject_case(Subject, _Request, BaseName, Changes),
    base_profile(BaseName, Base),
    foldl(apply_change, Changes, Base, Profile).

gdpr_codes_and_certification_assess(Subject, gdpr_codes_and_certification_verdict(Result, Citations)) :-
    subject_case(Subject, Request, _BaseName, _Changes),
    gdpr_codes_and_certification_profile_for(Subject, Profile),
    answer_request(Request, Profile, Result, Citations).

answer_request(certification(IssuedOn, CheckDate), Profile, Result, Citations) :-
    certification_status(Profile, IssuedOn, CheckDate, Result, Citations).
answer_request(code, Profile, Result, Citations) :-
    code_monitoring_status(Profile, Result, Citations).
answer_request(accreditation(Body, AccreditedOn, CheckDate), Profile, Result, Citations) :-
    accreditation_status(Profile, Body, AccreditedOn, CheckDate, Result, Citations).

apply_change(set(Key, Value), ProfileIn, ProfileOut) :-
    without_key(ProfileIn, Key, Remaining),
    append(Remaining, [attribute(Key, Value)], ProfileOut).
apply_change(drop(Key), ProfileIn, ProfileOut) :-
    without_key(ProfileIn, Key, ProfileOut).
apply_change(repeat(Key, Value), ProfileIn, ProfileOut) :-
    append(ProfileIn, [attribute(Key, Value)], ProfileOut).
apply_change(merge(BaseName), ProfileIn, ProfileOut) :-
    base_profile(BaseName, Extra),
    append(ProfileIn, Extra, ProfileOut).

without_key([], _Key, []).
without_key([attribute(Key, _Value)|Attributes], Key, Remaining) :-
    without_key(Attributes, Key, Remaining).
without_key([attribute(OtherKey, Value)|Attributes], Key, [attribute(OtherKey, Value)|Remaining]) :-
    dif(OtherKey, Key),
    without_key(Attributes, Key, Remaining).

base_profile(certification, [attribute(certification_issuer, competent_supervisory_authority), attribute(certification_criteria_approved, true), attribute(certification_withdrawn, false), attribute(certification_requirements_not_met, false), attribute(certification_holder_not_subject_to_regulation, false)]).
base_profile(certification_body_issuer, [attribute(certification_issuer, certification_body), attribute(certification_body_accredited, true), attribute(certification_criteria_approved, true), attribute(supervisory_authority_informed_before_issue_or_renewal, true), attribute(certification_withdrawn, false), attribute(certification_requirements_not_met, false), attribute(certification_holder_not_subject_to_regulation, false)]).
base_profile(code, [attribute(processing_by_public_authority_or_body, false), attribute(code_prepared_by_body_representing_controllers_or_processors, true), attribute(code_approved_by_competent_supervisory_authority, true), attribute(code_contains_monitoring_mechanisms, true), attribute(monitoring_body_accredited, true), attribute(code_adhered_to_by_party_not_subject_to_regulation, false)]).
base_profile(monitoring_body, [attribute(monitoring_body_accreditation_revoked, false), attribute(monitoring_body_independence_and_expertise_demonstrated, true), attribute(monitoring_body_eligibility_monitoring_and_review_procedures_established, true), attribute(monitoring_body_complaint_procedures_and_structures_established, true), attribute(monitoring_body_no_conflict_of_interests_demonstrated, true), attribute(monitoring_body_actions_infringe_regulation, false)]).
base_profile(certification_body, [attribute(certification_body_accreditation_revoked, false), attribute(certification_body_accrediting_entity, national_accreditation_body), attribute(certification_body_independence_and_expertise_demonstrated, true), attribute(certification_body_undertook_to_respect_approved_criteria, true), attribute(certification_body_issuing_review_and_withdrawal_procedures_established, true), attribute(certification_body_complaint_procedures_and_structures_established, true), attribute(certification_body_no_conflict_of_interests_demonstrated, true), attribute(certification_body_actions_infringe_regulation, false)]).

subject_case(certification_within_maximum_period, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, []).
subject_case(certification_on_last_day_of_period, certification(date(2024, 1, 1), date(2027, 1, 1)), certification, []).
subject_case(certification_day_after_last_day_of_period, certification(date(2024, 1, 1), date(2027, 1, 2)), certification, []).
subject_case(certification_leap_day_start_on_last_day, certification(date(2024, 2, 29), date(2027, 2, 28)), certification, []).
subject_case(certification_leap_day_start_day_after_last_day, certification(date(2024, 2, 29), date(2027, 3, 1)), certification, []).
subject_case(certification_checked_on_issue_day, certification(date(2024, 1, 1), date(2024, 1, 1)), certification, []).
subject_case(certification_checked_day_before_issue, certification(date(2024, 1, 1), date(2023, 12, 31)), certification, []).
subject_case(certification_period_ending_beyond_year_9999, certification(date(9998, 6, 1), date(9999, 12, 31)), certification, []).
subject_case(certification_by_other_issuer, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_issuer, other_issuer)]).
subject_case(certification_by_accredited_certification_body, certification(date(2024, 1, 1), date(2026, 12, 31)), certification_body_issuer, []).
subject_case(certification_by_unaccredited_certification_body, certification(date(2024, 1, 1), date(2026, 12, 31)), certification_body_issuer, [set(certification_body_accredited, false)]).
subject_case(certification_issued_without_informing_authority, certification(date(2024, 1, 1), date(2026, 12, 31)), certification_body_issuer, [set(supervisory_authority_informed_before_issue_or_renewal, false)]).
subject_case(certification_criteria_not_approved, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_criteria_approved, false)]).
subject_case(certification_withdrawn_by_issuer, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_withdrawn, true)]).
subject_case(certification_requirements_no_longer_met, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_requirements_not_met, true)]).
subject_case(certification_requirements_unsure, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_requirements_not_met, unsure)]).
subject_case(certification_transfer_conditions_met, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_holder_not_subject_to_regulation, true), set(certification_holder_binding_commitments_made, true)]).
subject_case(certification_transfer_without_commitments, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_holder_not_subject_to_regulation, true), set(certification_holder_binding_commitments_made, false)]).
subject_case(certification_transfer_criteria_not_approved, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_criteria_approved, false), set(certification_holder_not_subject_to_regulation, true), set(certification_holder_binding_commitments_made, true)]).
subject_case(certification_withdrawn_beside_transfer_conditions_met, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_withdrawn, true), set(certification_holder_not_subject_to_regulation, true), set(certification_holder_binding_commitments_made, true)]).
subject_case(certification_issuer_missing, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [drop(certification_issuer)]).
subject_case(certification_body_accreditation_key_missing, certification(date(2024, 1, 1), date(2026, 12, 31)), certification_body_issuer, [drop(certification_body_accredited)]).
subject_case(certification_transfer_commitments_missing, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_holder_not_subject_to_regulation, true)]).
subject_case(certification_transfer_absence_beats_validity_judgement, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_requirements_not_met, unsure), drop(certification_holder_not_subject_to_regulation)]).
subject_case(certification_with_unread_code_keys, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [merge(code)]).
subject_case(certification_invalid_issue_date, certification(date(2023, 2, 29), date(2025, 1, 1)), certification, []).
subject_case(certification_check_date_beyond_year_9999, certification(date(2024, 1, 1), date(10000, 1, 1)), certification, []).
subject_case(certification_duplicate_key, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [repeat(certification_withdrawn, true)]).
subject_case(certification_attested_value, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [set(certification_withdrawn, attested(false))]).
subject_case(certification_unknown_key, certification(date(2024, 1, 1), date(2026, 12, 31)), certification, [repeat(certification_seal_colour, blue)]).
subject_case(code_monitored_by_accredited_body, code, code, []).
subject_case(code_for_public_authority_processing, code, code, [set(processing_by_public_authority_or_body, true)]).
subject_case(code_not_prepared_by_representative_body, code, code, [set(code_prepared_by_body_representing_controllers_or_processors, false)]).
subject_case(code_without_approval, code, code, [set(code_approved_by_competent_supervisory_authority, false)]).
subject_case(code_without_monitoring_mechanisms, code, code, [set(code_contains_monitoring_mechanisms, false)]).
subject_case(code_without_accredited_monitoring_body, code, code, [set(monitoring_body_accredited, false)]).
subject_case(code_transfer_conditions_met, code, code, [set(code_adhered_to_by_party_not_subject_to_regulation, true), set(code_has_general_validity, true), set(code_adherent_binding_commitments_made, true)]).
subject_case(code_transfer_without_general_validity, code, code, [set(code_adhered_to_by_party_not_subject_to_regulation, true), set(code_has_general_validity, false), set(code_adherent_binding_commitments_made, true)]).
subject_case(code_transfer_adherence_missing, code, code, [drop(code_adhered_to_by_party_not_subject_to_regulation)]).
subject_case(code_preparation_unsure, code, code, [set(code_prepared_by_body_representing_controllers_or_processors, unsure)]).
subject_case(code_preparation_unsure_then_approval_missing, code, code, [set(code_prepared_by_body_representing_controllers_or_processors, unsure), drop(code_approved_by_competent_supervisory_authority)]).
subject_case(code_preparation_unsure_then_not_approved, code, code, [set(code_prepared_by_body_representing_controllers_or_processors, unsure), set(code_approved_by_competent_supervisory_authority, false)]).
subject_case(code_for_public_authority_beside_monitoring_body, code, code, [set(processing_by_public_authority_or_body, true), merge(monitoring_body)]).
subject_case(monitoring_body_conditions_met, accreditation(monitoring_body, date(2020, 1, 1), date(2030, 1, 1)), monitoring_body, []).
subject_case(monitoring_body_checked_on_accreditation_day, accreditation(monitoring_body, date(2020, 1, 1), date(2020, 1, 1)), monitoring_body, []).
subject_case(monitoring_body_checked_day_before_accreditation, accreditation(monitoring_body, date(2020, 1, 1), date(2019, 12, 31)), monitoring_body, []).
subject_case(monitoring_body_with_revoked_accreditation, accreditation(monitoring_body, date(2020, 1, 1), date(2030, 1, 1)), monitoring_body, [set(monitoring_body_accreditation_revoked, true)]).
subject_case(monitoring_body_complaint_procedures_missing, accreditation(monitoring_body, date(2020, 1, 1), date(2030, 1, 1)), monitoring_body, [set(monitoring_body_complaint_procedures_and_structures_established, false)]).
subject_case(monitoring_body_with_infringing_actions, accreditation(monitoring_body, date(2020, 1, 1), date(2030, 1, 1)), monitoring_body, [set(monitoring_body_actions_infringe_regulation, true)]).
subject_case(monitoring_body_independence_unsure, accreditation(monitoring_body, date(2020, 1, 1), date(2030, 1, 1)), monitoring_body, [set(monitoring_body_independence_and_expertise_demonstrated, unsure)]).
subject_case(monitoring_body_no_conflict_unsure, accreditation(monitoring_body, date(2020, 1, 1), date(2030, 1, 1)), monitoring_body, [set(monitoring_body_no_conflict_of_interests_demonstrated, unsure)]).
subject_case(monitoring_body_infringement_unsure, accreditation(monitoring_body, date(2020, 1, 1), date(2030, 1, 1)), monitoring_body, [set(monitoring_body_actions_infringe_regulation, unsure)]).
subject_case(monitoring_body_revocation_key_missing, accreditation(monitoring_body, date(2020, 1, 1), date(2030, 1, 1)), monitoring_body, [drop(monitoring_body_accreditation_revoked)]).
subject_case(monitoring_body_beside_public_authority_code, accreditation(monitoring_body, date(2020, 1, 1), date(2030, 1, 1)), code, [set(processing_by_public_authority_or_body, true), merge(monitoring_body)]).
subject_case(certification_body_conditions_met_on_last_day, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 1)), certification_body, []).
subject_case(certification_body_day_after_last_day, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 2)), certification_body, []).
subject_case(certification_body_checked_day_before_accreditation, accreditation(certification_body, date(2020, 1, 1), date(2019, 12, 31)), certification_body, []).
subject_case(certification_body_leap_day_start_on_last_day, accreditation(certification_body, date(2020, 2, 29), date(2025, 2, 28)), certification_body, []).
subject_case(certification_body_leap_day_start_day_after_last_day, accreditation(certification_body, date(2020, 2, 29), date(2025, 3, 1)), certification_body, []).
subject_case(certification_body_with_revoked_accreditation, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 1)), certification_body, [set(certification_body_accreditation_revoked, true)]).
subject_case(certification_body_accredited_by_other_entity, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 1)), certification_body, [set(certification_body_accrediting_entity, other_entity)]).
subject_case(certification_body_accredited_by_both_named_entities, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 1)), certification_body, [set(certification_body_accrediting_entity, both_named_entities)]).
subject_case(certification_body_accrediting_entity_missing, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 1)), certification_body, [drop(certification_body_accrediting_entity)]).
subject_case(certification_body_conflict_of_interests_not_excluded, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 1)), certification_body, [set(certification_body_no_conflict_of_interests_demonstrated, false)]).
subject_case(certification_body_with_infringing_actions, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 1)), certification_body, [set(certification_body_actions_infringe_regulation, true)]).
subject_case(certification_body_independence_unsure, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 1)), certification_body, [set(certification_body_independence_and_expertise_demonstrated, unsure)]).
subject_case(certification_body_no_conflict_unsure, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 1)), certification_body, [set(certification_body_no_conflict_of_interests_demonstrated, unsure)]).
subject_case(certification_body_infringement_unsure, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 1)), certification_body, [set(certification_body_actions_infringe_regulation, unsure)]).
subject_case(certification_body_false_point_beside_unsure, accreditation(certification_body, date(2020, 1, 1), date(2025, 1, 1)), certification_body, [set(certification_body_independence_and_expertise_demonstrated, unsure), set(certification_body_undertook_to_respect_approved_criteria, false)]).
subject_case(certification_body_unknown_body_argument, accreditation(auditor, date(2020, 1, 1), date(2025, 1, 1)), certification_body, []).
