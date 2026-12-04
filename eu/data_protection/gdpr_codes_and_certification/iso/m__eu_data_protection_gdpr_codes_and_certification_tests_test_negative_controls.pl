% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_codes_and_certification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_gdpr_codes_and_certification, [gdpr_codes_and_certification_status/2, gdpr_codes_and_certification_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_codes_and_certification_fixtures, [gdpr_codes_and_certification_profile_for/2, gdpr_codes_and_certification_assess/2]).

verdict_of(Subject, Result) :-
    gdpr_codes_and_certification_assess(Subject, gdpr_codes_and_certification_verdict(Result, _Citations)).

duties([take_appropriate_action_on_infringement, inform_supervisory_authority_of_actions_and_reasons]).

test(the_status_table_has_a_near_miss_atom) :-
    gdpr_codes_and_certification_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    findall(Status, gdpr_codes_and_certification_status(Profile, Status), [code_result]).
test(within_maximum_period_positive) :-
    verdict_of(certification_within_maximum_period, certification_result(within_maximum_period, not_relied_on_for_transfers)).
test(unsure_requirements_are_referred) :-
    verdict_of(certification_requirements_unsure, needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_42_7)), [inputs_relied_on(_Pairs)])).
test(not_yet_issued_positive) :-
    verdict_of(certification_checked_day_before_issue, certification_result(not_yet_issued, not_relied_on_for_transfers)).
test(issue_day_is_within) :-
    verdict_of(certification_checked_on_issue_day, certification_result(within_maximum_period, not_relied_on_for_transfers)).
test(maximum_period_ended_positive) :-
    verdict_of(certification_day_after_last_day_of_period, certification_result(maximum_period_ended, not_relied_on_for_transfers)).
test(last_day_is_within) :-
    verdict_of(certification_on_last_day_of_period, certification_result(within_maximum_period, not_relied_on_for_transfers)).
test(leap_day_period_ended_positive) :-
    verdict_of(certification_leap_day_start_day_after_last_day, certification_result(maximum_period_ended, not_relied_on_for_transfers)).
test(leap_day_twenty_eighth_is_within) :-
    verdict_of(certification_leap_day_start_on_last_day, certification_result(within_maximum_period, not_relied_on_for_transfers)).
test(other_issuer_positive) :-
    verdict_of(certification_by_other_issuer, certification_result(not_issued_by_competent_issuer, not_relied_on_for_transfers)).
test(unaccredited_body_positive) :-
    verdict_of(certification_by_unaccredited_certification_body, certification_result(not_issued_by_competent_issuer, not_relied_on_for_transfers)).
test(accredited_body_is_within) :-
    verdict_of(certification_by_accredited_certification_body, certification_result(within_maximum_period, not_relied_on_for_transfers)).
test(not_informing_positive) :-
    verdict_of(certification_issued_without_informing_authority, certification_result(issued_without_informing_supervisory_authority, not_relied_on_for_transfers)).
test(criteria_not_approved_positive) :-
    verdict_of(certification_criteria_not_approved, certification_result(criteria_not_approved, not_relied_on_for_transfers)).
test(withdrawn_positive) :-
    verdict_of(certification_withdrawn_by_issuer, certification_result(withdrawn, not_relied_on_for_transfers)).
test(withdrawal_required_positive) :-
    verdict_of(certification_requirements_no_longer_met, certification_result(withdrawal_required, not_relied_on_for_transfers)).
test(missing_issuer_positive) :-
    verdict_of(certification_issuer_missing, indeterminate([certification_issuer])).
test(missing_accreditation_key_positive) :-
    verdict_of(certification_body_accreditation_key_missing, indeterminate([certification_body_accredited])).
test(certification_transfer_met_positive) :-
    verdict_of(certification_transfer_conditions_met, certification_result(within_maximum_period, transfer_conditions_met)).
test(certification_transfer_without_commitments_not_met) :-
    verdict_of(certification_transfer_without_commitments, certification_result(within_maximum_period, transfer_conditions_not_met)).
test(certification_transfer_criteria_not_approved_positive) :-
    verdict_of(certification_transfer_criteria_not_approved, certification_result(criteria_not_approved, transfer_conditions_not_met)).
test(transfer_part_does_not_depend_on_validity) :-
    verdict_of(certification_withdrawn_beside_transfer_conditions_met, certification_result(withdrawn, transfer_conditions_met)).
test(missing_commitments_positive) :-
    verdict_of(certification_transfer_commitments_missing, indeterminate([certification_holder_binding_commitments_made])).
test(absence_beats_judgement_positive) :-
    verdict_of(certification_transfer_absence_beats_validity_judgement, indeterminate([certification_holder_not_subject_to_regulation])).
test(monitored_by_accredited_body_positive) :-
    duties(Duties),
    verdict_of(code_monitored_by_accredited_body, code_result(monitoring_by_accredited_body(Duties), not_relied_on_for_transfers)).
test(article_41_not_applicable_positive) :-
    verdict_of(code_for_public_authority_processing, code_result(article_41_not_applicable, not_relied_on_for_transfers)).
test(not_a_code_positive) :-
    verdict_of(code_not_prepared_by_representative_body, code_result(not_a_code_under_article_40_2, not_relied_on_for_transfers)).
test(code_not_approved_positive) :-
    verdict_of(code_without_approval, code_result(code_not_approved, not_relied_on_for_transfers)).
test(monitoring_mechanisms_missing_positive) :-
    verdict_of(code_without_monitoring_mechanisms, code_result(monitoring_mechanisms_missing, not_relied_on_for_transfers)).
test(no_accredited_monitoring_body_positive) :-
    verdict_of(code_without_accredited_monitoring_body, code_result(no_accredited_monitoring_body, not_relied_on_for_transfers)).
test(code_preparation_unsure_positive) :-
    verdict_of(code_preparation_unsure, needs_legal_review(open_textured(code_prepared_by_body_representing_controllers_or_processors, cite(eu_reg_2016_679_art_40_2)), [inputs_relied_on(_Pairs)])).
test(code_preparation_unsure_then_missing_names_the_key) :-
    verdict_of(code_preparation_unsure_then_approval_missing, indeterminate([code_approved_by_competent_supervisory_authority])).
test(later_false_beside_unsure_is_referred) :-
    verdict_of(code_preparation_unsure_then_not_approved, needs_legal_review(open_textured(code_prepared_by_body_representing_controllers_or_processors, cite(eu_reg_2016_679_art_40_2)), [inputs_relied_on(_Pairs)])).
test(code_transfer_met_positive) :-
    duties(Duties),
    verdict_of(code_transfer_conditions_met, code_result(monitoring_by_accredited_body(Duties), transfer_conditions_met)).
test(code_transfer_without_general_validity_not_met) :-
    duties(Duties),
    verdict_of(code_transfer_without_general_validity, code_result(monitoring_by_accredited_body(Duties), transfer_conditions_not_met)).
test(code_adherence_missing_positive) :-
    verdict_of(code_transfer_adherence_missing, indeterminate([code_adhered_to_by_party_not_subject_to_regulation])).
test(monitoring_body_met_positive) :-
    verdict_of(monitoring_body_conditions_met, accreditation_conditions_met).
test(monitoring_body_revocation_required_positive) :-
    verdict_of(monitoring_body_with_infringing_actions, revocation_required).
test(monitoring_body_not_yet_accredited_positive) :-
    verdict_of(monitoring_body_checked_day_before_accreditation, not_yet_accredited).
test(monitoring_body_accreditation_day_is_met) :-
    verdict_of(monitoring_body_checked_on_accreditation_day, accreditation_conditions_met).
test(monitoring_body_revoked_positive) :-
    verdict_of(monitoring_body_with_revoked_accreditation, accreditation_revoked).
test(monitoring_body_conditions_not_met_positive) :-
    verdict_of(monitoring_body_complaint_procedures_missing, accreditation_conditions_not_met).
test(monitoring_body_independence_unsure_positive) :-
    verdict_of(monitoring_body_independence_unsure, needs_legal_review(open_textured(monitoring_body_independence_and_expertise_demonstrated, cite(eu_reg_2016_679_art_41_2_a)), [inputs_relied_on(_Pairs)])).
test(monitoring_body_no_conflict_unsure_positive) :-
    verdict_of(monitoring_body_no_conflict_unsure, needs_legal_review(open_textured(monitoring_body_no_conflict_of_interests_demonstrated, cite(eu_reg_2016_679_art_41_2_d)), [inputs_relied_on(_Pairs)])).
test(monitoring_body_infringement_unsure_positive) :-
    verdict_of(monitoring_body_infringement_unsure, needs_legal_review(open_textured(monitoring_body_actions_infringe_regulation, cite(eu_reg_2016_679_art_41_5)), [inputs_relied_on(_Pairs)])).
test(monitoring_body_revocation_key_missing_positive) :-
    verdict_of(monitoring_body_revocation_key_missing, indeterminate([monitoring_body_accreditation_revoked])).
test(certification_body_met_positive) :-
    verdict_of(certification_body_conditions_met_on_last_day, accreditation_conditions_met).
test(certification_body_period_ended_positive) :-
    verdict_of(certification_body_day_after_last_day, maximum_period_ended).
test(certification_body_leap_day_ended_positive) :-
    verdict_of(certification_body_leap_day_start_day_after_last_day, maximum_period_ended).
test(certification_body_leap_day_twenty_eighth_is_met) :-
    verdict_of(certification_body_leap_day_start_on_last_day, accreditation_conditions_met).
test(certification_body_not_yet_accredited_positive) :-
    verdict_of(certification_body_checked_day_before_accreditation, not_yet_accredited).
test(certification_body_revoked_positive) :-
    verdict_of(certification_body_with_revoked_accreditation, accreditation_revoked).
test(other_entity_positive) :-
    verdict_of(certification_body_accredited_by_other_entity, not_accredited_by_entity_named_in_article_43_1).
test(both_named_entities_are_met) :-
    verdict_of(certification_body_accredited_by_both_named_entities, accreditation_conditions_met).
test(accrediting_entity_missing_positive) :-
    verdict_of(certification_body_accrediting_entity_missing, indeterminate([certification_body_accrediting_entity])).
test(certification_body_conditions_not_met_positive) :-
    verdict_of(certification_body_conflict_of_interests_not_excluded, accreditation_conditions_not_met).
test(certification_body_false_point_decides_over_unsure) :-
    verdict_of(certification_body_false_point_beside_unsure, accreditation_conditions_not_met).
test(certification_body_revocation_required_positive) :-
    verdict_of(certification_body_with_infringing_actions, revocation_required).
test(certification_body_independence_unsure_positive) :-
    verdict_of(certification_body_independence_unsure, needs_legal_review(open_textured(certification_body_independence_and_expertise_demonstrated, cite(eu_reg_2016_679_art_43_2_a)), [inputs_relied_on(_Pairs)])).
test(certification_body_no_conflict_unsure_positive) :-
    verdict_of(certification_body_no_conflict_unsure, needs_legal_review(open_textured(certification_body_no_conflict_of_interests_demonstrated, cite(eu_reg_2016_679_art_43_2_e)), [inputs_relied_on(_Pairs)])).
test(certification_body_infringement_unsure_positive) :-
    verdict_of(certification_body_infringement_unsure, needs_legal_review(open_textured(certification_body_actions_infringe_regulation, cite(eu_reg_2016_679_art_43_7)), [inputs_relied_on(_Pairs)])).
test(wrong_body_positive) :-
    verdict_of(certification_body_unknown_body_argument, input_problems([wrong_type(body)])).
test(invalid_issue_date_positive) :-
    verdict_of(certification_invalid_issue_date, input_problems([wrong_type(issued_on)])).
test(check_date_beyond_year_9999_positive) :-
    verdict_of(certification_check_date_beyond_year_9999, input_problems([wrong_type(check_date)])).
test(duplicate_key_positive) :-
    verdict_of(certification_duplicate_key, input_problems([duplicate_key(certification_withdrawn)])).
test(attested_value_positive) :-
    verdict_of(certification_attested_value, input_problems([wrong_type(certification_withdrawn)])).
test(unknown_key_positive) :-
    verdict_of(certification_unknown_key, input_problems([unknown_key(certification_seal_colour)])).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    gdpr_codes_and_certification_profile_for(code_monitored_by_accredited_body, Profile),
    gdpr_codes_and_certification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, code_result),
    gdpr_codes_and_certification_status(Profile, Other).
test(within_maximum_period_near_miss_unsure_requirements, fail) :-
    verdict_of(certification_requirements_unsure, certification_result(within_maximum_period, _Transfer)).
test(not_yet_issued_near_miss_on_issue_day, fail) :-
    verdict_of(certification_checked_on_issue_day, certification_result(not_yet_issued, _Transfer)).
test(maximum_period_ended_near_miss_on_last_day, fail) :-
    verdict_of(certification_on_last_day_of_period, certification_result(maximum_period_ended, _Transfer)).
test(leap_day_period_near_miss_on_twenty_eighth, fail) :-
    verdict_of(certification_leap_day_start_on_last_day, certification_result(maximum_period_ended, _Transfer)).
test(other_issuer_near_miss_authority_issues, fail) :-
    verdict_of(certification_within_maximum_period, certification_result(not_issued_by_competent_issuer, _Transfer)).
test(unaccredited_body_near_miss_accredited, fail) :-
    verdict_of(certification_by_accredited_certification_body, certification_result(not_issued_by_competent_issuer, _Transfer)).
test(not_informing_near_miss_informed, fail) :-
    verdict_of(certification_by_accredited_certification_body, certification_result(issued_without_informing_supervisory_authority, _Transfer)).
test(criteria_not_approved_near_miss, fail) :-
    verdict_of(certification_within_maximum_period, certification_result(criteria_not_approved, _Transfer)).
test(withdrawn_near_miss, fail) :-
    verdict_of(certification_within_maximum_period, certification_result(withdrawn, _Transfer)).
test(withdrawal_required_near_miss, fail) :-
    verdict_of(certification_within_maximum_period, certification_result(withdrawal_required, _Transfer)).
test(missing_issuer_near_miss, fail) :-
    verdict_of(certification_within_maximum_period, indeterminate(_Keys)).
test(missing_accreditation_key_near_miss, fail) :-
    verdict_of(certification_by_accredited_certification_body, indeterminate(_Keys)).
test(certification_transfer_met_near_miss_without_commitments, fail) :-
    verdict_of(certification_transfer_without_commitments, certification_result(_Validity, transfer_conditions_met)).
test(certification_transfer_not_met_near_miss, fail) :-
    verdict_of(certification_transfer_conditions_met, certification_result(_Validity, transfer_conditions_not_met)).
test(missing_commitments_near_miss, fail) :-
    verdict_of(certification_transfer_conditions_met, indeterminate(_Keys)).
test(absence_beats_judgement_near_miss, fail) :-
    verdict_of(certification_requirements_unsure, indeterminate(_Keys)).
test(monitored_by_accredited_body_near_miss, fail) :-
    verdict_of(code_without_accredited_monitoring_body, code_result(monitoring_by_accredited_body(_Duties), _Transfer)).
test(article_41_not_applicable_near_miss, fail) :-
    verdict_of(code_monitored_by_accredited_body, code_result(article_41_not_applicable, _Transfer)).
test(not_a_code_near_miss, fail) :-
    verdict_of(code_monitored_by_accredited_body, code_result(not_a_code_under_article_40_2, _Transfer)).
test(code_not_approved_near_miss, fail) :-
    verdict_of(code_monitored_by_accredited_body, code_result(code_not_approved, _Transfer)).
test(monitoring_mechanisms_missing_near_miss, fail) :-
    verdict_of(code_monitored_by_accredited_body, code_result(monitoring_mechanisms_missing, _Transfer)).
test(no_accredited_monitoring_body_near_miss, fail) :-
    verdict_of(code_monitored_by_accredited_body, code_result(no_accredited_monitoring_body, _Transfer)).
test(code_preparation_unsure_near_miss_is_not_referred, fail) :-
    verdict_of(code_preparation_unsure_then_approval_missing, needs_legal_review(_Reason, _Context)).
test(later_false_does_not_decide_over_unsure, fail) :-
    verdict_of(code_preparation_unsure_then_not_approved, code_result(code_not_approved, _Transfer)).
test(code_transfer_met_near_miss_without_general_validity, fail) :-
    verdict_of(code_transfer_without_general_validity, code_result(_Monitoring, transfer_conditions_met)).
test(code_adherence_missing_near_miss, fail) :-
    verdict_of(code_monitored_by_accredited_body, indeterminate(_Keys)).
test(monitoring_body_met_near_miss_infringing, fail) :-
    verdict_of(monitoring_body_with_infringing_actions, accreditation_conditions_met).
test(monitoring_body_revocation_required_near_miss, fail) :-
    verdict_of(monitoring_body_conditions_met, revocation_required).
test(monitoring_body_not_yet_accredited_near_miss, fail) :-
    verdict_of(monitoring_body_checked_on_accreditation_day, not_yet_accredited).
test(monitoring_body_revoked_near_miss, fail) :-
    verdict_of(monitoring_body_conditions_met, accreditation_revoked).
test(monitoring_body_conditions_not_met_near_miss, fail) :-
    verdict_of(monitoring_body_conditions_met, accreditation_conditions_not_met).
test(monitoring_body_referral_near_miss, fail) :-
    verdict_of(monitoring_body_conditions_met, needs_legal_review(_Reason, _Context)).
test(monitoring_body_revocation_key_missing_near_miss, fail) :-
    verdict_of(monitoring_body_conditions_met, indeterminate(_Keys)).
test(certification_body_period_ended_near_miss, fail) :-
    verdict_of(certification_body_conditions_met_on_last_day, maximum_period_ended).
test(certification_body_leap_day_near_miss, fail) :-
    verdict_of(certification_body_leap_day_start_on_last_day, maximum_period_ended).
test(certification_body_not_yet_accredited_near_miss, fail) :-
    verdict_of(certification_body_conditions_met_on_last_day, not_yet_accredited).
test(certification_body_revoked_near_miss, fail) :-
    verdict_of(certification_body_conditions_met_on_last_day, accreditation_revoked).
test(other_entity_near_miss_both_named_entities, fail) :-
    verdict_of(certification_body_accredited_by_both_named_entities, not_accredited_by_entity_named_in_article_43_1).
test(accrediting_entity_missing_near_miss, fail) :-
    verdict_of(certification_body_conditions_met_on_last_day, indeterminate(_Keys)).
test(certification_body_conditions_not_met_near_miss, fail) :-
    verdict_of(certification_body_conditions_met_on_last_day, accreditation_conditions_not_met).
test(certification_body_unsure_point_alone_does_not_decide, fail) :-
    verdict_of(certification_body_independence_unsure, accreditation_conditions_not_met).
test(certification_body_revocation_required_near_miss, fail) :-
    verdict_of(certification_body_conditions_met_on_last_day, revocation_required).
test(certification_body_referral_near_miss, fail) :-
    verdict_of(certification_body_conditions_met_on_last_day, needs_legal_review(_Reason, _Context)).
test(wrong_body_near_miss, fail) :-
    verdict_of(certification_body_conditions_met_on_last_day, input_problems(_Problems)).
test(input_problems_near_miss, fail) :-
    verdict_of(certification_within_maximum_period, input_problems(_Problems)).

cp_test_names([the_status_table_has_a_near_miss_atom, the_baseline_profile_yields_exactly_one_status, within_maximum_period_positive, unsure_requirements_are_referred, not_yet_issued_positive, issue_day_is_within, maximum_period_ended_positive, last_day_is_within, leap_day_period_ended_positive, leap_day_twenty_eighth_is_within, other_issuer_positive, unaccredited_body_positive, accredited_body_is_within, not_informing_positive, criteria_not_approved_positive, withdrawn_positive, withdrawal_required_positive, missing_issuer_positive, missing_accreditation_key_positive, certification_transfer_met_positive, certification_transfer_without_commitments_not_met, certification_transfer_criteria_not_approved_positive, transfer_part_does_not_depend_on_validity, missing_commitments_positive, absence_beats_judgement_positive, monitored_by_accredited_body_positive, article_41_not_applicable_positive, not_a_code_positive, code_not_approved_positive, monitoring_mechanisms_missing_positive, no_accredited_monitoring_body_positive, code_preparation_unsure_positive, code_preparation_unsure_then_missing_names_the_key, later_false_beside_unsure_is_referred, code_transfer_met_positive, code_transfer_without_general_validity_not_met, code_adherence_missing_positive, monitoring_body_met_positive, monitoring_body_revocation_required_positive, monitoring_body_not_yet_accredited_positive, monitoring_body_accreditation_day_is_met, monitoring_body_revoked_positive, monitoring_body_conditions_not_met_positive, monitoring_body_independence_unsure_positive, monitoring_body_no_conflict_unsure_positive, monitoring_body_infringement_unsure_positive, monitoring_body_revocation_key_missing_positive, certification_body_met_positive, certification_body_period_ended_positive, certification_body_leap_day_ended_positive, certification_body_leap_day_twenty_eighth_is_met, certification_body_not_yet_accredited_positive, certification_body_revoked_positive, other_entity_positive, both_named_entities_are_met, accrediting_entity_missing_positive, certification_body_conditions_not_met_positive, certification_body_false_point_decides_over_unsure, certification_body_revocation_required_positive, certification_body_independence_unsure_positive, certification_body_no_conflict_unsure_positive, certification_body_infringement_unsure_positive, wrong_body_positive, invalid_issue_date_positive, check_date_beyond_year_9999_positive, duplicate_key_positive, attested_value_positive, unknown_key_positive]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, within_maximum_period_near_miss_unsure_requirements, not_yet_issued_near_miss_on_issue_day, maximum_period_ended_near_miss_on_last_day, leap_day_period_near_miss_on_twenty_eighth, other_issuer_near_miss_authority_issues, unaccredited_body_near_miss_accredited, not_informing_near_miss_informed, criteria_not_approved_near_miss, withdrawn_near_miss, withdrawal_required_near_miss, missing_issuer_near_miss, missing_accreditation_key_near_miss, certification_transfer_met_near_miss_without_commitments, certification_transfer_not_met_near_miss, missing_commitments_near_miss, absence_beats_judgement_near_miss, monitored_by_accredited_body_near_miss, article_41_not_applicable_near_miss, not_a_code_near_miss, code_not_approved_near_miss, monitoring_mechanisms_missing_near_miss, no_accredited_monitoring_body_near_miss, code_preparation_unsure_near_miss_is_not_referred, later_false_does_not_decide_over_unsure, code_transfer_met_near_miss_without_general_validity, code_adherence_missing_near_miss, monitoring_body_met_near_miss_infringing, monitoring_body_revocation_required_near_miss, monitoring_body_not_yet_accredited_near_miss, monitoring_body_revoked_near_miss, monitoring_body_conditions_not_met_near_miss, monitoring_body_referral_near_miss, monitoring_body_revocation_key_missing_near_miss, certification_body_period_ended_near_miss, certification_body_leap_day_near_miss, certification_body_not_yet_accredited_near_miss, certification_body_revoked_near_miss, other_entity_near_miss_both_named_entities, accrediting_entity_missing_near_miss, certification_body_conditions_not_met_near_miss, certification_body_unsure_point_alone_does_not_decide, certification_body_revocation_required_near_miss, certification_body_referral_near_miss, wrong_body_near_miss, input_problems_near_miss]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
