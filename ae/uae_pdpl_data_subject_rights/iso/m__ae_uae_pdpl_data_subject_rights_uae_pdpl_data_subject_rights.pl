% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights, [decide_uae_pdpl_data_subject_rights/2, uae_pdpl_data_subject_rights_status/2, uae_pdpl_data_subject_rights_checklist/2, uae_pdpl_data_subject_rights_decision_resolvable/1, uae_pdpl_data_subject_rights_status_values/1, pdpl_right_to_information/3, pdpl_prior_information_duty/3, pdpl_right_portability_available/3, pdpl_right_transfer_to_controller/3, pdpl_right_correction_available/3, pdpl_right_erasure_available/3, pdpl_right_restriction_available/3, pdpl_right_retention_for_claims/3, pdpl_right_to_object/3, pdpl_right_automated_decision_objection/3, unrelated_request/0, excessively_repetitive_request/0, judicial_procedures_or_investigations/0, information_security_efforts/0, third_party_privacy_and_confidentiality/0, information_right_available/0, not_in_force/0, purposes_of_processing/0, sectors_or_establishments_shared_with/0, cross_border_protection_measures/0, prior_information_given/0, data_not_provided_by_data_subject/0, no_consent_or_contract_basis/0, not_by_automated_means/0, portability_right_available/0, transfer_right_not_available/0, transfer_right_available/0, data_not_held_by_controller/0, data_accurate_and_complete/0, correction_right_available/0, prejudice_to_legislation_or_public_interest/0, no_erasure_ground/0, public_health_data_in_private_facilities/0, investigation_or_claiming_and_defending_rights/0, contradicts_legislation_controller_subject_to/0, erasure_right_available/0, restriction_right_not_available/0, storage_only/0, claims_or_judicial_proceedings/0, third_party_rights/0, public_interest/0, restriction_right_available/0, processing_purposes_not_completed/0, not_necessary_for_claims_or_defence_of_rights/0, retention_right_available/0, objection_right_available/0, objection_right_not_available/0, not_automated_processing_decision/0, agreed_in_contract/0, required_by_other_legislation/0, prior_consent_given/0, automated_decision_objection_available/0, controller_may_reject/1, prior_information_not_given/1, portability_right_not_available/1, correction_right_not_available/1, erasure_right_not_available/1, controller_may_continue_processing/1, retention_right_not_available/1, automated_decision_objection_not_available/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2, input_problems/1, wrong_type/1, duplicate_key/1]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(clpz)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(formalize_lib, [profile_get/3, profile_has/2, profile_lacks/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_kernel, [uae_pdpl_data_subject_rights_input_problems/2, calendar_date_before/2, calendar_date_on_or_after/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_citations, [implements/1]).

commencement_date(date(2022, 1, 2), cite(uae_pdpl_art_31)).

uae_pdpl_data_subject_rights_status_values([eligible, ineligible, indeterminate]).

query_definition(pdpl_right_to_information, request_date, [request_unrelated_to_listed_information, request_excessively_repetitive, request_conflicts_with_judicial_procedures_or_investigations, request_may_harm_information_security_efforts, request_affects_privacy_of_third_parties], information_table).
query_definition(pdpl_prior_information_duty, processing_start_date, [purposes_information_given_before_processing, sharing_information_given_before_processing, cross_border_protection_information_given_before_processing], prior_information_table).
query_definition(pdpl_right_portability_available, request_date, [data_provided_to_controller_by_data_subject, processing_based_on_consent, processing_necessary_for_contractual_obligation, processing_by_automated_means], portability_table).
query_definition(pdpl_right_transfer_to_controller, request_date, [transfer_technically_feasible], transfer_table).
query_definition(pdpl_right_correction_available, request_date, [personal_data_held_by_controller, personal_data_inaccurate_or_incomplete], correction_table).
query_definition(pdpl_right_erasure_available, request_date, [personal_data_held_by_controller, erasure_prejudices_legislation_or_public_interest, personal_data_no_longer_necessary_for_purposes, consent_for_processing_withdrawn, data_subject_objected_to_processing, no_legitimate_reasons_to_continue_processing, processed_in_violation_and_erasure_necessary, erasure_request_concerns_public_health_data_in_private_facilities, erasure_request_affects_investigation_or_rights_claims, erasure_request_contradicts_legislation_controller_subject_to], erasure_table).
query_definition(pdpl_right_restriction_available, request_date, [data_subject_contests_accuracy, objection_to_processing_against_agreed_purposes, processing_in_violation_of_decree_law_or_legislation, processing_limited_to_storage, processing_necessary_for_claims_or_judicial_proceedings, processing_necessary_to_protect_third_party_rights, processing_necessary_to_protect_public_interest], restriction_table).
query_definition(pdpl_right_retention_for_claims, request_date, [processing_purposes_completed, data_necessary_for_claims_or_defence_of_rights], retention_table).
query_definition(pdpl_right_to_object, request_date, [processing_for_direct_marketing, processing_in_violation_of_article_5, processing_for_statistical_surveys, statistical_processing_necessary_for_public_interest], objection_table).
query_definition(pdpl_right_automated_decision_objection, request_date, [decision_results_from_automated_processing, automated_processing_agreed_in_contract, automated_processing_required_by_other_legislation, prior_consent_to_automated_processing], automated_decision_table).

rejection_grounds([case(request_unrelated_to_listed_information, unrelated_request, cite(uae_pdpl_art_13_3_a)), case(request_excessively_repetitive, excessively_repetitive_request, cite(uae_pdpl_art_13_3_a)), case(request_conflicts_with_judicial_procedures_or_investigations, judicial_procedures_or_investigations, cite(uae_pdpl_art_13_3_b)), case(request_may_harm_information_security_efforts, information_security_efforts, cite(uae_pdpl_art_13_3_c)), case(request_affects_privacy_of_third_parties, third_party_privacy_and_confidentiality, cite(uae_pdpl_art_13_3_d))]).

prior_information_items([case(purposes_information_given_before_processing, purposes_of_processing, cite(uae_pdpl_art_13_1_b)), case(sharing_information_given_before_processing, sectors_or_establishments_shared_with, cite(uae_pdpl_art_13_1_d)), case(cross_border_protection_information_given_before_processing, cross_border_protection_measures, cite(uae_pdpl_art_13_1_g))]).

erasure_grounds([case(personal_data_no_longer_necessary_for_purposes, no_longer_necessary, cite(uae_pdpl_art_15_2_a)), case(consent_for_processing_withdrawn, consent_withdrawn, cite(uae_pdpl_art_15_2_b)), case(data_subject_objected_to_processing, objection_to_processing, cite(uae_pdpl_art_15_2_c)), case(no_legitimate_reasons_to_continue_processing, no_legitimate_reasons, cite(uae_pdpl_art_15_2_c)), case(processed_in_violation_and_erasure_necessary, unlawful_processing, cite(uae_pdpl_art_15_2_d))]).

erasure_exceptions([case(erasure_request_concerns_public_health_data_in_private_facilities, public_health_data_in_private_facilities, cite(uae_pdpl_art_15_3_a)), case(erasure_request_affects_investigation_or_rights_claims, investigation_or_claiming_and_defending_rights, cite(uae_pdpl_art_15_3_b)), case(erasure_request_contradicts_legislation_controller_subject_to, contradicts_legislation_controller_subject_to, cite(uae_pdpl_art_15_3_c))]).

restriction_cases([case(data_subject_contests_accuracy, accuracy_contested, cite(uae_pdpl_art_16_1_a)), case(objection_to_processing_against_agreed_purposes, agreed_purposes_violated, cite(uae_pdpl_art_16_1_b)), case(processing_in_violation_of_decree_law_or_legislation, unlawful_processing, cite(uae_pdpl_art_16_1_c))]).

continuance_cases([case(processing_limited_to_storage, storage_only, cite(uae_pdpl_art_16_3_a)), case(processing_necessary_for_claims_or_judicial_proceedings, claims_or_judicial_proceedings, cite(uae_pdpl_art_16_3_b)), case(processing_necessary_to_protect_third_party_rights, third_party_rights, cite(uae_pdpl_art_16_3_c)), case(processing_necessary_to_protect_public_interest, public_interest, cite(uae_pdpl_art_16_3_d))]).

automated_decision_bars([case(automated_processing_agreed_in_contract, agreed_in_contract, cite(uae_pdpl_art_18_2_a)), case(automated_processing_required_by_other_legislation, required_by_other_legislation, cite(uae_pdpl_art_18_2_b)), case(prior_consent_to_automated_processing, prior_consent_given, cite(uae_pdpl_art_18_2_c))]).

result_citation_row(pdpl_right_to_information, not_in_force, [cite(uae_pdpl_art_31)]).
result_citation_row(pdpl_right_to_information, controller_may_reject(unrelated_request), [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_a)]).
result_citation_row(pdpl_right_to_information, controller_may_reject(excessively_repetitive_request), [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_a)]).
result_citation_row(pdpl_right_to_information, controller_may_reject(judicial_procedures_or_investigations), [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_b)]).
result_citation_row(pdpl_right_to_information, controller_may_reject(information_security_efforts), [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_c)]).
result_citation_row(pdpl_right_to_information, controller_may_reject(third_party_privacy_and_confidentiality), [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_d)]).
result_citation_row(pdpl_right_to_information, information_right_available, [cite(uae_pdpl_art_13_1), cite(uae_pdpl_art_13_1_a), cite(uae_pdpl_art_13_1_b), cite(uae_pdpl_art_13_1_c), cite(uae_pdpl_art_13_1_d), cite(uae_pdpl_art_13_1_e), cite(uae_pdpl_art_13_1_f), cite(uae_pdpl_art_13_1_g), cite(uae_pdpl_art_13_1_h), cite(uae_pdpl_art_13_1_i), cite(uae_pdpl_art_13_3)]).
result_citation_row(pdpl_prior_information_duty, not_in_force, [cite(uae_pdpl_art_31)]).
result_citation_row(pdpl_prior_information_duty, prior_information_not_given(purposes_of_processing), [cite(uae_pdpl_art_13_2), cite(uae_pdpl_art_13_1_b)]).
result_citation_row(pdpl_prior_information_duty, prior_information_not_given(sectors_or_establishments_shared_with), [cite(uae_pdpl_art_13_2), cite(uae_pdpl_art_13_1_d)]).
result_citation_row(pdpl_prior_information_duty, prior_information_not_given(cross_border_protection_measures), [cite(uae_pdpl_art_13_2), cite(uae_pdpl_art_13_1_g)]).
result_citation_row(pdpl_prior_information_duty, prior_information_given, [cite(uae_pdpl_art_13_2), cite(uae_pdpl_art_13_1_b), cite(uae_pdpl_art_13_1_d), cite(uae_pdpl_art_13_1_g)]).
result_citation_row(pdpl_right_portability_available, not_in_force, [cite(uae_pdpl_art_31)]).
result_citation_row(pdpl_right_portability_available, portability_right_not_available(data_not_provided_by_data_subject), [cite(uae_pdpl_art_14_1)]).
result_citation_row(pdpl_right_portability_available, portability_right_not_available(no_consent_or_contract_basis), [cite(uae_pdpl_art_14_1)]).
result_citation_row(pdpl_right_portability_available, portability_right_not_available(not_by_automated_means), [cite(uae_pdpl_art_14_1)]).
result_citation_row(pdpl_right_portability_available, portability_right_available, [cite(uae_pdpl_art_14_1)]).
result_citation_row(pdpl_right_transfer_to_controller, not_in_force, [cite(uae_pdpl_art_31)]).
result_citation_row(pdpl_right_transfer_to_controller, transfer_right_not_available, [cite(uae_pdpl_art_14_2)]).
result_citation_row(pdpl_right_transfer_to_controller, transfer_right_available, [cite(uae_pdpl_art_14_2)]).
result_citation_row(pdpl_right_correction_available, not_in_force, [cite(uae_pdpl_art_31)]).
result_citation_row(pdpl_right_correction_available, correction_right_not_available(data_not_held_by_controller), [cite(uae_pdpl_art_15_1)]).
result_citation_row(pdpl_right_correction_available, correction_right_not_available(data_accurate_and_complete), [cite(uae_pdpl_art_15_1)]).
result_citation_row(pdpl_right_correction_available, correction_right_available, [cite(uae_pdpl_art_15_1)]).
result_citation_row(pdpl_right_erasure_available, not_in_force, [cite(uae_pdpl_art_31)]).
result_citation_row(pdpl_right_erasure_available, erasure_right_not_available(data_not_held_by_controller), [cite(uae_pdpl_art_15_2)]).
result_citation_row(pdpl_right_erasure_available, erasure_right_not_available(prejudice_to_legislation_or_public_interest), [cite(uae_pdpl_art_15_2)]).
result_citation_row(pdpl_right_erasure_available, erasure_right_not_available(no_erasure_ground), [cite(uae_pdpl_art_15_2), cite(uae_pdpl_art_15_2_a), cite(uae_pdpl_art_15_2_b), cite(uae_pdpl_art_15_2_c), cite(uae_pdpl_art_15_2_d)]).
result_citation_row(pdpl_right_erasure_available, erasure_right_not_available(public_health_data_in_private_facilities), [cite(uae_pdpl_art_15_3), cite(uae_pdpl_art_15_3_a)]).
result_citation_row(pdpl_right_erasure_available, erasure_right_not_available(investigation_or_claiming_and_defending_rights), [cite(uae_pdpl_art_15_3), cite(uae_pdpl_art_15_3_b)]).
result_citation_row(pdpl_right_erasure_available, erasure_right_not_available(contradicts_legislation_controller_subject_to), [cite(uae_pdpl_art_15_3), cite(uae_pdpl_art_15_3_c)]).
result_citation_row(pdpl_right_erasure_available, erasure_right_available, [cite(uae_pdpl_art_15_2), cite(uae_pdpl_art_15_2_a), cite(uae_pdpl_art_15_2_b), cite(uae_pdpl_art_15_2_c), cite(uae_pdpl_art_15_2_d), cite(uae_pdpl_art_15_3), cite(uae_pdpl_art_15_3_a), cite(uae_pdpl_art_15_3_b), cite(uae_pdpl_art_15_3_c)]).
result_citation_row(pdpl_right_restriction_available, not_in_force, [cite(uae_pdpl_art_31)]).
result_citation_row(pdpl_right_restriction_available, restriction_right_not_available, [cite(uae_pdpl_art_16_1), cite(uae_pdpl_art_16_1_a), cite(uae_pdpl_art_16_1_b), cite(uae_pdpl_art_16_1_c)]).
result_citation_row(pdpl_right_restriction_available, controller_may_continue_processing(storage_only), [cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_a)]).
result_citation_row(pdpl_right_restriction_available, controller_may_continue_processing(claims_or_judicial_proceedings), [cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_b)]).
result_citation_row(pdpl_right_restriction_available, controller_may_continue_processing(third_party_rights), [cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_c)]).
result_citation_row(pdpl_right_restriction_available, controller_may_continue_processing(public_interest), [cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_d)]).
result_citation_row(pdpl_right_restriction_available, restriction_right_available, [cite(uae_pdpl_art_16_1), cite(uae_pdpl_art_16_1_a), cite(uae_pdpl_art_16_1_b), cite(uae_pdpl_art_16_1_c), cite(uae_pdpl_art_16_3), cite(uae_pdpl_art_16_3_a), cite(uae_pdpl_art_16_3_b), cite(uae_pdpl_art_16_3_c), cite(uae_pdpl_art_16_3_d)]).
result_citation_row(pdpl_right_retention_for_claims, not_in_force, [cite(uae_pdpl_art_31)]).
result_citation_row(pdpl_right_retention_for_claims, retention_right_not_available(processing_purposes_not_completed), [cite(uae_pdpl_art_16_2)]).
result_citation_row(pdpl_right_retention_for_claims, retention_right_not_available(not_necessary_for_claims_or_defence_of_rights), [cite(uae_pdpl_art_16_2)]).
result_citation_row(pdpl_right_retention_for_claims, retention_right_available, [cite(uae_pdpl_art_16_2)]).
result_citation_row(pdpl_right_to_object, not_in_force, [cite(uae_pdpl_art_31)]).
result_citation_row(pdpl_right_to_object, objection_right_available, [cite(uae_pdpl_art_17), cite(uae_pdpl_art_17_1), cite(uae_pdpl_art_17_2), cite(uae_pdpl_art_17_3)]).
result_citation_row(pdpl_right_to_object, objection_right_not_available, [cite(uae_pdpl_art_17), cite(uae_pdpl_art_17_1), cite(uae_pdpl_art_17_2), cite(uae_pdpl_art_17_3)]).
result_citation_row(pdpl_right_automated_decision_objection, not_in_force, [cite(uae_pdpl_art_31)]).
result_citation_row(pdpl_right_automated_decision_objection, automated_decision_objection_not_available(not_automated_processing_decision), [cite(uae_pdpl_art_18_1), cite(uae_pdpl_art_1_automated_processing), cite(uae_pdpl_art_1_profiling)]).
result_citation_row(pdpl_right_automated_decision_objection, automated_decision_objection_not_available(agreed_in_contract), [cite(uae_pdpl_art_18_2), cite(uae_pdpl_art_18_2_a)]).
result_citation_row(pdpl_right_automated_decision_objection, automated_decision_objection_not_available(required_by_other_legislation), [cite(uae_pdpl_art_18_2), cite(uae_pdpl_art_18_2_b)]).
result_citation_row(pdpl_right_automated_decision_objection, automated_decision_objection_not_available(prior_consent_given), [cite(uae_pdpl_art_18_2), cite(uae_pdpl_art_18_2_c)]).
result_citation_row(pdpl_right_automated_decision_objection, automated_decision_objection_available, [cite(uae_pdpl_art_18_1), cite(uae_pdpl_art_18_2), cite(uae_pdpl_art_18_2_a), cite(uae_pdpl_art_18_2_b), cite(uae_pdpl_art_18_2_c), cite(uae_pdpl_art_1_automated_processing), cite(uae_pdpl_art_1_profiling)]).

referral_row(pdpl_right_to_information, request_unrelated_to_listed_information, uae_pdpl_art_13_3_a).
referral_row(pdpl_right_to_information, request_excessively_repetitive, uae_pdpl_art_13_3_a).
referral_row(pdpl_right_to_information, request_conflicts_with_judicial_procedures_or_investigations, uae_pdpl_art_13_3_b).
referral_row(pdpl_right_to_information, request_may_harm_information_security_efforts, uae_pdpl_art_13_3_c).
referral_row(pdpl_right_to_information, request_affects_privacy_of_third_parties, uae_pdpl_art_13_3_d).
referral_row(pdpl_prior_information_duty, purposes_information_given_before_processing, uae_pdpl_art_13_1_b).
referral_row(pdpl_prior_information_duty, sharing_information_given_before_processing, uae_pdpl_art_13_1_d).
referral_row(pdpl_prior_information_duty, cross_border_protection_information_given_before_processing, uae_pdpl_art_13_1_g).
referral_row(pdpl_right_portability_available, processing_necessary_for_contractual_obligation, uae_pdpl_art_14_1).
referral_row(pdpl_right_transfer_to_controller, transfer_technically_feasible, uae_pdpl_art_14_2).
referral_row(pdpl_right_correction_available, personal_data_inaccurate_or_incomplete, uae_pdpl_art_15_1).
referral_row(pdpl_right_erasure_available, erasure_prejudices_legislation_or_public_interest, uae_pdpl_art_15_2).
referral_row(pdpl_right_erasure_available, personal_data_no_longer_necessary_for_purposes, uae_pdpl_art_15_2_a).
referral_row(pdpl_right_erasure_available, no_legitimate_reasons_to_continue_processing, uae_pdpl_art_15_2_c).
referral_row(pdpl_right_erasure_available, processed_in_violation_and_erasure_necessary, uae_pdpl_art_15_2_d).
referral_row(pdpl_right_erasure_available, erasure_request_concerns_public_health_data_in_private_facilities, uae_pdpl_art_15_3_a).
referral_row(pdpl_right_erasure_available, erasure_request_affects_investigation_or_rights_claims, uae_pdpl_art_15_3_b).
referral_row(pdpl_right_erasure_available, erasure_request_contradicts_legislation_controller_subject_to, uae_pdpl_art_15_3_c).
referral_row(pdpl_right_restriction_available, objection_to_processing_against_agreed_purposes, uae_pdpl_art_16_1_b).
referral_row(pdpl_right_restriction_available, processing_in_violation_of_decree_law_or_legislation, uae_pdpl_art_16_1_c).
referral_row(pdpl_right_restriction_available, processing_necessary_for_claims_or_judicial_proceedings, uae_pdpl_art_16_3_b).
referral_row(pdpl_right_restriction_available, processing_necessary_to_protect_third_party_rights, uae_pdpl_art_16_3_c).
referral_row(pdpl_right_restriction_available, processing_necessary_to_protect_public_interest, uae_pdpl_art_16_3_d).
referral_row(pdpl_right_retention_for_claims, data_necessary_for_claims_or_defence_of_rights, uae_pdpl_art_16_2).
referral_row(pdpl_right_to_object, processing_in_violation_of_article_5, uae_pdpl_art_17_3).
referral_row(pdpl_right_to_object, statistical_processing_necessary_for_public_interest, uae_pdpl_art_17_2).
referral_row(pdpl_right_automated_decision_objection, automated_processing_required_by_other_legislation, uae_pdpl_art_18_2_b).

pdpl_right_to_information(Profile, Result, Citations) :-
    query_answer(pdpl_right_to_information, Profile, Result, Citations).

pdpl_prior_information_duty(Profile, Result, Citations) :-
    query_answer(pdpl_prior_information_duty, Profile, Result, Citations).

pdpl_right_portability_available(Profile, Result, Citations) :-
    query_answer(pdpl_right_portability_available, Profile, Result, Citations).

pdpl_right_transfer_to_controller(Profile, Result, Citations) :-
    query_answer(pdpl_right_transfer_to_controller, Profile, Result, Citations).

pdpl_right_correction_available(Profile, Result, Citations) :-
    query_answer(pdpl_right_correction_available, Profile, Result, Citations).

pdpl_right_erasure_available(Profile, Result, Citations) :-
    query_answer(pdpl_right_erasure_available, Profile, Result, Citations).

pdpl_right_restriction_available(Profile, Result, Citations) :-
    query_answer(pdpl_right_restriction_available, Profile, Result, Citations).

pdpl_right_retention_for_claims(Profile, Result, Citations) :-
    query_answer(pdpl_right_retention_for_claims, Profile, Result, Citations).

pdpl_right_to_object(Profile, Result, Citations) :-
    query_answer(pdpl_right_to_object, Profile, Result, Citations).

pdpl_right_automated_decision_objection(Profile, Result, Citations) :-
    query_answer(pdpl_right_automated_decision_objection, Profile, Result, Citations).

query_answer(Query, Profile, Result, Citations) :-
    uae_pdpl_data_subject_rights_input_problems(Profile, Problems),
    checked_answer(Problems, Query, Profile, Result, Citations).

checked_answer([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
checked_answer([], Query, Profile, Result, Citations) :-
    query_definition(Query, DateKey, _, _),
    date_step(Profile, DateKey, Query, Result, Citations).

date_step(Profile, DateKey, _, indeterminate([DateKey]), []) :-
    profile_lacks(Profile, DateKey).
date_step(Profile, DateKey, Query, Result, Citations) :-
    profile_has(Profile, DateKey),
    profile_get(Profile, DateKey, Date),
    commencement_step(Date, Query, Profile, Result, Citations).

commencement_step(Date, Query, _, not_in_force, Citations) :-
    implements(uae_pdpl_art_31),
    commencement_date(Commencement, cite(uae_pdpl_art_31)),
    calendar_date_before(Date, Commencement),
    result_citation_row(Query, not_in_force, Citations).
commencement_step(Date, Query, Profile, Result, Citations) :-
    implements(uae_pdpl_art_31),
    commencement_date(Commencement, cite(uae_pdpl_art_31)),
    calendar_date_on_or_after(Date, Commencement),
    query_definition(Query, _, Keys, Table),
    decision_outcome(Profile, Keys, Table, Outcome),
    outcome_answer(Outcome, Query, Result, Citations).

outcome_answer(settled(Result), Query, Result, Citations) :-
    result_citation_row(Query, Result, Citations).
outcome_answer(missing(Key), _, indeterminate([Key]), []).
outcome_answer(referred(Key), Query, needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on([Key - unsure])]), []) :-
    referral_row(Query, Key, CitationKey).

decision_outcome(Profile, Keys, Table, Outcome) :-
    key_specification(Keys, Profile, Specification),
    completion_results(Specification, Table, Results),
    decided_outcome(Results, Specification, Table, Outcome).

completion_results(Specification, Table, Results) :-
    findall(Result, (completion(Specification, Assignment), call(Table, Assignment, Result)), AllResults),
    sort(AllResults, Results).

decided_outcome([Result], _, _, settled(Result)).
decided_outcome([_, _|_], Specification, Table, Outcome) :-
    first_open_key_that_matters(Specification, absent, Specification, Table, AbsentFound),
    unsettled_outcome(AbsentFound, Specification, Table, Outcome).

unsettled_outcome(found(Key), _, _, missing(Key)).
unsettled_outcome(none, Specification, Table, referred(Key)) :-
    first_open_key_that_matters(Specification, unsure, Specification, Table, found(Key)).

key_specification([], _, []).
key_specification([Key|Keys], Profile, [Key - State|States]) :-
    key_state(Profile, Key, State),
    key_specification(Keys, Profile, States).

key_state(Profile, Key, open(absent)) :-
    profile_lacks(Profile, Key).
key_state(Profile, Key, State) :-
    profile_has(Profile, Key),
    profile_get(Profile, Key, Value),
    present_key_state(Value, State).

present_key_state(true, fixed(true)).
present_key_state(false, fixed(false)).
present_key_state(unsure, open(unsure)).

completion([], []).
completion([Key - fixed(Value)|States], [Key - Value|Assignment]) :-
    completion(States, Assignment).
completion([Key - open(_)|States], [Key - Value|Assignment]) :-
    member(Value, [true, false]),
    completion(States, Assignment).

first_open_key_that_matters([], _, _, _, none).
first_open_key_that_matters([Key - State|States], Kind, Specification, Table, Found) :-
    open_of_kind_t(State, Kind, IsOfKind),
    candidate_key(IsOfKind, Key, States, Kind, Specification, Table, Found).

open_of_kind_t(fixed(_), _, false).
open_of_kind_t(open(Openness), Kind, true) :-
    Openness == Kind.
open_of_kind_t(open(Openness), Kind, false) :-
    Openness \== Kind.

candidate_key(false, _, States, Kind, Specification, Table, Found) :-
    first_open_key_that_matters(States, Kind, Specification, Table, Found).
candidate_key(true, Key, States, Kind, Specification, Table, Found) :-
    key_matters_t(Specification, Table, Key, Matters),
    mattering_key(Matters, Key, States, Kind, Specification, Table, Found).

mattering_key(true, Key, _, _, _, _, found(Key)).
mattering_key(false, _, States, Kind, Specification, Table, Found) :-
    first_open_key_that_matters(States, Kind, Specification, Table, Found).

key_matters_t(Specification, Table, Key, Matters) :-
    fixed_specification(Specification, Key, true, TrueSpecification),
    findall(Differs, (completion(TrueSpecification, TrueAssignment), flipped_assignment(TrueAssignment, Key, FalseAssignment), call(Table, TrueAssignment, TrueResult), call(Table, FalseAssignment, FalseResult), results_differ_t(TrueResult, FalseResult, Differs)), DiffersList),
    memberd_t(true, DiffersList, Matters).

fixed_specification([], _, _, []).
fixed_specification([Key - _|States], Wanted, Value, [Key - fixed(Value)|Rest]) :-
    Key == Wanted,
    fixed_specification(States, Wanted, Value, Rest).
fixed_specification([Key - State|States], Wanted, Value, [Key - State|Rest]) :-
    Key \== Wanted,
    fixed_specification(States, Wanted, Value, Rest).

flipped_assignment([], _, []).
flipped_assignment([Key - true|Pairs], Wanted, [Key - false|Rest]) :-
    Key == Wanted,
    flipped_assignment(Pairs, Wanted, Rest).
flipped_assignment([Key - Value|Pairs], Wanted, [Key - Value|Rest]) :-
    Key \== Wanted,
    flipped_assignment(Pairs, Wanted, Rest).

results_differ_t(First, Second, true) :-
    First \== Second.
results_differ_t(First, Second, false) :-
    First == Second.

assigned(Assignment, Key, Value) :-
    member(Key - Value, Assignment).

first_holding([], _, _, none).
first_holding([case(Key, ResultAtom, _)|Cases], Wanted, Assignment, Found) :-
    assigned(Assignment, Key, Value),
    holding_step(Value, Wanted, ResultAtom, Cases, Assignment, Found).

holding_step(Value, Wanted, ResultAtom, _, _, found(ResultAtom)) :-
    Value == Wanted.
holding_step(Value, Wanted, _, Cases, Assignment, Found) :-
    Value \== Wanted,
    first_holding(Cases, Wanted, Assignment, Found).

information_table(Assignment, controller_may_reject(Ground)) :-
    implements(uae_pdpl_art_13_3),
    rejection_grounds(Cases),
    first_holding(Cases, true, Assignment, found(Ground)).
information_table(Assignment, information_right_available) :-
    implements(uae_pdpl_art_13_1),
    rejection_grounds(Cases),
    first_holding(Cases, true, Assignment, none).

prior_information_table(Assignment, prior_information_not_given(Item)) :-
    implements(uae_pdpl_art_13_2),
    prior_information_items(Cases),
    first_holding(Cases, false, Assignment, found(Item)).
prior_information_table(Assignment, prior_information_given) :-
    implements(uae_pdpl_art_13_2),
    prior_information_items(Cases),
    first_holding(Cases, false, Assignment, none).

portability_table(Assignment, portability_right_not_available(data_not_provided_by_data_subject)) :-
    implements(uae_pdpl_art_14_1),
    assigned(Assignment, data_provided_to_controller_by_data_subject, false).
portability_table(Assignment, portability_right_not_available(no_consent_or_contract_basis)) :-
    implements(uae_pdpl_art_14_1),
    assigned(Assignment, data_provided_to_controller_by_data_subject, true),
    portability_basis(Assignment, false).
portability_table(Assignment, portability_right_not_available(not_by_automated_means)) :-
    implements(uae_pdpl_art_14_1),
    assigned(Assignment, data_provided_to_controller_by_data_subject, true),
    portability_basis(Assignment, true),
    assigned(Assignment, processing_by_automated_means, false).
portability_table(Assignment, portability_right_available) :-
    implements(uae_pdpl_art_14_1),
    assigned(Assignment, data_provided_to_controller_by_data_subject, true),
    portability_basis(Assignment, true),
    assigned(Assignment, processing_by_automated_means, true).

portability_basis(Assignment, true) :-
    implements(uae_pdpl_art_14_1),
    assigned(Assignment, processing_based_on_consent, true).
portability_basis(Assignment, true) :-
    implements(uae_pdpl_art_14_1),
    assigned(Assignment, processing_based_on_consent, false),
    assigned(Assignment, processing_necessary_for_contractual_obligation, true).
portability_basis(Assignment, false) :-
    implements(uae_pdpl_art_14_1),
    assigned(Assignment, processing_based_on_consent, false),
    assigned(Assignment, processing_necessary_for_contractual_obligation, false).

transfer_table(Assignment, transfer_right_not_available) :-
    implements(uae_pdpl_art_14_2),
    assigned(Assignment, transfer_technically_feasible, false).
transfer_table(Assignment, transfer_right_available) :-
    implements(uae_pdpl_art_14_2),
    assigned(Assignment, transfer_technically_feasible, true).

correction_table(Assignment, correction_right_not_available(data_not_held_by_controller)) :-
    implements(uae_pdpl_art_15_1),
    assigned(Assignment, personal_data_held_by_controller, false).
correction_table(Assignment, correction_right_not_available(data_accurate_and_complete)) :-
    implements(uae_pdpl_art_15_1),
    assigned(Assignment, personal_data_held_by_controller, true),
    assigned(Assignment, personal_data_inaccurate_or_incomplete, false).
correction_table(Assignment, correction_right_available) :-
    implements(uae_pdpl_art_15_1),
    assigned(Assignment, personal_data_held_by_controller, true),
    assigned(Assignment, personal_data_inaccurate_or_incomplete, true).

erasure_table(Assignment, erasure_right_not_available(data_not_held_by_controller)) :-
    implements(uae_pdpl_art_15_2),
    assigned(Assignment, personal_data_held_by_controller, false).
erasure_table(Assignment, erasure_right_not_available(prejudice_to_legislation_or_public_interest)) :-
    implements(uae_pdpl_art_15_2),
    assigned(Assignment, personal_data_held_by_controller, true),
    assigned(Assignment, erasure_prejudices_legislation_or_public_interest, true).
erasure_table(Assignment, erasure_right_not_available(no_erasure_ground)) :-
    implements(uae_pdpl_art_15_2),
    assigned(Assignment, personal_data_held_by_controller, true),
    assigned(Assignment, erasure_prejudices_legislation_or_public_interest, false),
    erasure_grounds(Grounds),
    first_holding(Grounds, true, Assignment, none).
erasure_table(Assignment, erasure_right_not_available(Exception)) :-
    implements(uae_pdpl_art_15_3),
    assigned(Assignment, personal_data_held_by_controller, true),
    assigned(Assignment, erasure_prejudices_legislation_or_public_interest, false),
    erasure_grounds(Grounds),
    first_holding(Grounds, true, Assignment, found(_)),
    erasure_exceptions(Exceptions),
    first_holding(Exceptions, true, Assignment, found(Exception)).
erasure_table(Assignment, erasure_right_available) :-
    implements(uae_pdpl_art_15_2),
    assigned(Assignment, personal_data_held_by_controller, true),
    assigned(Assignment, erasure_prejudices_legislation_or_public_interest, false),
    erasure_grounds(Grounds),
    first_holding(Grounds, true, Assignment, found(_)),
    erasure_exceptions(Exceptions),
    first_holding(Exceptions, true, Assignment, none).

restriction_table(Assignment, restriction_right_not_available) :-
    implements(uae_pdpl_art_16_1),
    restriction_cases(Cases),
    first_holding(Cases, true, Assignment, none).
restriction_table(Assignment, controller_may_continue_processing(Continuance)) :-
    implements(uae_pdpl_art_16_3),
    restriction_cases(Cases),
    first_holding(Cases, true, Assignment, found(_)),
    continuance_cases(Continuances),
    first_holding(Continuances, true, Assignment, found(Continuance)).
restriction_table(Assignment, restriction_right_available) :-
    implements(uae_pdpl_art_16_1),
    restriction_cases(Cases),
    first_holding(Cases, true, Assignment, found(_)),
    continuance_cases(Continuances),
    first_holding(Continuances, true, Assignment, none).

retention_table(Assignment, retention_right_not_available(processing_purposes_not_completed)) :-
    implements(uae_pdpl_art_16_2),
    assigned(Assignment, processing_purposes_completed, false).
retention_table(Assignment, retention_right_not_available(not_necessary_for_claims_or_defence_of_rights)) :-
    implements(uae_pdpl_art_16_2),
    assigned(Assignment, processing_purposes_completed, true),
    assigned(Assignment, data_necessary_for_claims_or_defence_of_rights, false).
retention_table(Assignment, retention_right_available) :-
    implements(uae_pdpl_art_16_2),
    assigned(Assignment, processing_purposes_completed, true),
    assigned(Assignment, data_necessary_for_claims_or_defence_of_rights, true).

objection_table(Assignment, objection_right_available) :-
    implements(uae_pdpl_art_17_1),
    assigned(Assignment, processing_for_direct_marketing, true).
objection_table(Assignment, objection_right_available) :-
    implements(uae_pdpl_art_17_3),
    assigned(Assignment, processing_for_direct_marketing, false),
    assigned(Assignment, processing_in_violation_of_article_5, true).
objection_table(Assignment, objection_right_available) :-
    implements(uae_pdpl_art_17_2),
    assigned(Assignment, processing_for_direct_marketing, false),
    assigned(Assignment, processing_in_violation_of_article_5, false),
    assigned(Assignment, processing_for_statistical_surveys, true),
    assigned(Assignment, statistical_processing_necessary_for_public_interest, false).
objection_table(Assignment, objection_right_not_available) :-
    implements(uae_pdpl_art_17),
    assigned(Assignment, processing_for_direct_marketing, false),
    assigned(Assignment, processing_in_violation_of_article_5, false),
    assigned(Assignment, processing_for_statistical_surveys, false).
objection_table(Assignment, objection_right_not_available) :-
    implements(uae_pdpl_art_17_2),
    assigned(Assignment, processing_for_direct_marketing, false),
    assigned(Assignment, processing_in_violation_of_article_5, false),
    assigned(Assignment, processing_for_statistical_surveys, true),
    assigned(Assignment, statistical_processing_necessary_for_public_interest, true).

automated_decision_table(Assignment, automated_decision_objection_not_available(not_automated_processing_decision)) :-
    implements(uae_pdpl_art_1_automated_processing),
    assigned(Assignment, decision_results_from_automated_processing, false).
automated_decision_table(Assignment, automated_decision_objection_not_available(Bar)) :-
    implements(uae_pdpl_art_18_2),
    assigned(Assignment, decision_results_from_automated_processing, true),
    automated_decision_bars(Bars),
    first_holding(Bars, true, Assignment, found(Bar)).
automated_decision_table(Assignment, automated_decision_objection_available) :-
    implements(uae_pdpl_art_18_1),
    assigned(Assignment, decision_results_from_automated_processing, true),
    automated_decision_bars(Bars),
    first_holding(Bars, true, Assignment, none).

right_row(right_to_information, pdpl_right_to_information, information_right_available, cite(uae_pdpl_art_13_1)).
right_row(right_to_receive_data, pdpl_right_portability_available, portability_right_available, cite(uae_pdpl_art_14_1)).
right_row(right_to_request_transfer, pdpl_right_transfer_to_controller, transfer_right_available, cite(uae_pdpl_art_14_2)).
right_row(right_to_correction, pdpl_right_correction_available, correction_right_available, cite(uae_pdpl_art_15_1)).
right_row(right_to_erasure, pdpl_right_erasure_available, erasure_right_available, cite(uae_pdpl_art_15_2)).
right_row(right_to_restriction, pdpl_right_restriction_available, restriction_right_available, cite(uae_pdpl_art_16_1)).
right_row(right_to_retention_for_claims, pdpl_right_retention_for_claims, retention_right_available, cite(uae_pdpl_art_16_2)).
right_row(right_to_object, pdpl_right_to_object, objection_right_available, cite(uae_pdpl_art_17)).
right_row(right_to_object_to_automated_decisions, pdpl_right_automated_decision_objection, automated_decision_objection_available, cite(uae_pdpl_art_18_1)).

right_identifiers([right_to_information, right_to_receive_data, right_to_request_transfer, right_to_correction, right_to_erasure, right_to_restriction, right_to_retention_for_claims, right_to_object, right_to_object_to_automated_decisions]).

uae_pdpl_data_subject_rights_checklist(Profile, Items) :-
    uae_pdpl_data_subject_rights_input_problems(Profile, []),
    right_identifiers(Identifiers),
    right_items(Identifiers, Profile, Items).

right_items([], _, []).
right_items([Identifier|Identifiers], Profile, [item(Identifier, Status, Citation)|Items]) :-
    right_requirement(Identifier, Profile, Status, Citation),
    right_items(Identifiers, Profile, Items).

right_requirement(Identifier, Profile, Status, Citation) :-
    right_row(Identifier, Query, Available, Citation),
    query_answer(Query, Profile, Result, _),
    result_item_status(Query, Result, Available, Status).

result_item_status(_, indeterminate([Key]), _, unknown([Key])).
result_item_status(_, needs_legal_review(open_textured(Key, _), _), _, unknown([Key])).
result_item_status(Query, Result, Available, met) :-
    result_citation_row(Query, Result, _),
    Result == Available.
result_item_status(Query, Result, Available, unmet(Result)) :-
    result_citation_row(Query, Result, _),
    Result \== Available.

item_counts(Items, MetCount, UnknownCount) :-
    findall(Identifier, member(item(Identifier, met, _), Items), MetIdentifiers),
    length(MetIdentifiers, MetCount),
    findall(Identifier, member(item(Identifier, unknown(_), _), Items), UnknownIdentifiers),
    length(UnknownIdentifiers, UnknownCount).

item_citations(Items, Citations) :-
    findall(Citation, member(item(_, _, Citation), Items), AllCitations),
    sort(AllCitations, Citations).

decide_uae_pdpl_data_subject_rights(Profile, uae_pdpl_data_subject_rights_verdict(eligible, Citations)) :-
    uae_pdpl_data_subject_rights_checklist(Profile, Items),
    item_counts(Items, MetCount, _),
    MetCount #> 0,
    item_citations(Items, Citations).
decide_uae_pdpl_data_subject_rights(Profile, uae_pdpl_data_subject_rights_verdict(ineligible, Citations)) :-
    uae_pdpl_data_subject_rights_checklist(Profile, Items),
    item_counts(Items, MetCount, UnknownCount),
    MetCount #= 0,
    UnknownCount #= 0,
    item_citations(Items, Citations).
decide_uae_pdpl_data_subject_rights(Profile, uae_pdpl_data_subject_rights_verdict(indeterminate, Citations)) :-
    uae_pdpl_data_subject_rights_checklist(Profile, Items),
    item_counts(Items, MetCount, UnknownCount),
    MetCount #= 0,
    UnknownCount #> 0,
    item_citations(Items, Citations).

uae_pdpl_data_subject_rights_status(Profile, Status) :-
    decide_uae_pdpl_data_subject_rights(Profile, uae_pdpl_data_subject_rights_verdict(Status, _)).

uae_pdpl_data_subject_rights_decision_resolvable(Profile) :-
    decide_uae_pdpl_data_subject_rights(Profile, _).

unrelated_request.

excessively_repetitive_request.

judicial_procedures_or_investigations.

information_security_efforts.

third_party_privacy_and_confidentiality.

information_right_available.

not_in_force.

purposes_of_processing.

sectors_or_establishments_shared_with.

cross_border_protection_measures.

prior_information_given.

data_not_provided_by_data_subject.

no_consent_or_contract_basis.

not_by_automated_means.

portability_right_available.

transfer_right_not_available.

transfer_right_available.

data_not_held_by_controller.

data_accurate_and_complete.

correction_right_available.

prejudice_to_legislation_or_public_interest.

no_erasure_ground.

public_health_data_in_private_facilities.

investigation_or_claiming_and_defending_rights.

contradicts_legislation_controller_subject_to.

erasure_right_available.

restriction_right_not_available.

storage_only.

claims_or_judicial_proceedings.

third_party_rights.

public_interest.

restriction_right_available.

processing_purposes_not_completed.

not_necessary_for_claims_or_defence_of_rights.

retention_right_available.

objection_right_available.

objection_right_not_available.

not_automated_processing_decision.

agreed_in_contract.

required_by_other_legislation.

prior_consent_given.

automated_decision_objection_available.

controller_may_reject(Ground) :-
    result_citation_row(pdpl_right_to_information, controller_may_reject(Ground), _).

prior_information_not_given(Item) :-
    result_citation_row(pdpl_prior_information_duty, prior_information_not_given(Item), _).

portability_right_not_available(Reason) :-
    result_citation_row(pdpl_right_portability_available, portability_right_not_available(Reason), _).

correction_right_not_available(Reason) :-
    result_citation_row(pdpl_right_correction_available, correction_right_not_available(Reason), _).

erasure_right_not_available(Reason) :-
    result_citation_row(pdpl_right_erasure_available, erasure_right_not_available(Reason), _).

controller_may_continue_processing(Continuance) :-
    result_citation_row(pdpl_right_restriction_available, controller_may_continue_processing(Continuance), _).

retention_right_not_available(Reason) :-
    result_citation_row(pdpl_right_retention_for_claims, retention_right_not_available(Reason), _).

automated_decision_objection_not_available(Bar) :-
    result_citation_row(pdpl_right_automated_decision_objection, automated_decision_objection_not_available(Bar), _).

contract_keys(Keys) :-
    findall(Key, (query_definition(_, DateKey, QueryKeys, _), member(Key, [DateKey|QueryKeys])), AllKeys),
    sort(AllKeys, Keys).

indeterminate([Key]) :-
    contract_keys(Keys),
    member(Key, Keys).

needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on([Key - unsure])]) :-
    referral_row(_, Key, CitationKey).

open_textured(Key, cite(CitationKey)) :-
    referral_row(_, Key, CitationKey).

inputs_relied_on([Key - unsure]) :-
    referral_row(_, Key, _).

provenance(Query, Citations) :-
    result_citation_row(Query, _, Citations).

input_problems([_|_]).

wrong_type(profile).
wrong_type(Key) :-
    contract_keys(Keys),
    member(Key, Keys).

duplicate_key(Key) :-
    contract_keys(Keys),
    member(Key, Keys).

test(information_with_no_ground_is_available_once) :-
    findall(Result - Citations, pdpl_right_to_information([attribute(request_date, date(2023, 5, 1)), attribute(request_unrelated_to_listed_information, false), attribute(request_excessively_repetitive, false), attribute(request_conflicts_with_judicial_procedures_or_investigations, false), attribute(request_may_harm_information_security_efforts, false), attribute(request_affects_privacy_of_third_parties, false)], Result, Citations), Answers),
    Answers = [information_right_available - Cites],
    length(Cites, 11).
test(information_names_the_first_established_ground) :-
    findall(Result - Citations, pdpl_right_to_information([attribute(request_date, date(2023, 5, 1)), attribute(request_excessively_repetitive, true), attribute(request_affects_privacy_of_third_parties, true), attribute(request_unrelated_to_listed_information, false)], Result, Citations), Answers),
    Answers == [controller_may_reject(excessively_repetitive_request) - [cite(uae_pdpl_art_13_3), cite(uae_pdpl_art_13_3_a)]].
test(the_day_before_commencement_is_not_in_force) :-
    findall(Result - Citations, pdpl_right_transfer_to_controller([attribute(request_date, date(2022, 1, 1))], Result, Citations), Answers),
    Answers == [not_in_force - [cite(uae_pdpl_art_31)]].
test(the_commencement_day_reads_the_table) :-
    findall(Result - Citations, pdpl_right_transfer_to_controller([attribute(request_date, date(2022, 1, 2))], Result, Citations), Answers),
    Answers == [indeterminate([transfer_technically_feasible]) - []].
test(a_missing_request_date_is_named) :-
    findall(Result - Citations, pdpl_right_correction_available([attribute(personal_data_held_by_controller, true)], Result, Citations), Answers),
    Answers == [indeterminate([request_date]) - []].
test(a_bad_value_gives_input_problems) :-
    findall(Result - Citations, pdpl_right_transfer_to_controller([attribute(request_date, unsure)], Result, Citations), Answers),
    Answers == [input_problems([wrong_type(request_date)]) - []].
test(an_unsure_feasibility_is_referred) :-
    findall(Result - Citations, pdpl_right_transfer_to_controller([attribute(request_date, date(2024, 3, 1)), attribute(transfer_technically_feasible, unsure)], Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(transfer_technically_feasible, cite(uae_pdpl_art_14_2)), [inputs_relied_on([transfer_technically_feasible - unsure])]) - []].
test(erasure_asks_for_the_first_ground) :-
    pdpl_right_erasure_available([attribute(request_date, date(2023, 1, 1)), attribute(personal_data_held_by_controller, true), attribute(erasure_prejudices_legislation_or_public_interest, false)], indeterminate([personal_data_no_longer_necessary_for_purposes]), []).
test(erasure_with_no_ground_beats_an_exception) :-
    findall(Result, pdpl_right_erasure_available([attribute(request_date, date(2023, 1, 1)), attribute(personal_data_held_by_controller, true), attribute(erasure_prejudices_legislation_or_public_interest, false), attribute(personal_data_no_longer_necessary_for_purposes, false), attribute(consent_for_processing_withdrawn, false), attribute(data_subject_objected_to_processing, false), attribute(no_legitimate_reasons_to_continue_processing, false), attribute(processed_in_violation_and_erasure_necessary, false), attribute(erasure_request_concerns_public_health_data_in_private_facilities, true)], Result, _), Results),
    Results == [erasure_right_not_available(no_erasure_ground)].
test(erasure_names_the_first_exception) :-
    findall(Result - Citations, pdpl_right_erasure_available([attribute(request_date, date(2023, 1, 1)), attribute(personal_data_held_by_controller, true), attribute(erasure_prejudices_legislation_or_public_interest, false), attribute(consent_for_processing_withdrawn, true), attribute(erasure_request_concerns_public_health_data_in_private_facilities, false), attribute(erasure_request_affects_investigation_or_rights_claims, true)], Result, Citations), Answers),
    Answers == [erasure_right_not_available(investigation_or_claiming_and_defending_rights) - [cite(uae_pdpl_art_15_3), cite(uae_pdpl_art_15_3_b)]].
test(restriction_refers_an_unsure_continuance_case) :-
    pdpl_right_restriction_available([attribute(request_date, date(2024, 6, 1)), attribute(data_subject_contests_accuracy, true), attribute(processing_limited_to_storage, false), attribute(processing_necessary_for_claims_or_judicial_proceedings, unsure), attribute(processing_necessary_to_protect_third_party_rights, false), attribute(processing_necessary_to_protect_public_interest, false)], needs_legal_review(open_textured(processing_necessary_for_claims_or_judicial_proceedings, cite(uae_pdpl_art_16_3_b)), [inputs_relied_on([processing_necessary_for_claims_or_judicial_proceedings - unsure])]), []).
test(direct_marketing_settles_the_objection) :-
    findall(Result, pdpl_right_to_object([attribute(request_date, date(2023, 1, 1)), attribute(processing_for_direct_marketing, true)], Result, _), Results),
    Results == [objection_right_available].
test(objection_asks_for_article_5_before_surveys) :-
    pdpl_right_to_object([attribute(request_date, date(2023, 1, 1)), attribute(processing_for_direct_marketing, false)], indeterminate([processing_in_violation_of_article_5]), []).
test(automated_decision_not_from_automated_processing) :-
    pdpl_right_automated_decision_objection([attribute(request_date, date(2023, 1, 1)), attribute(decision_results_from_automated_processing, false)], automated_decision_objection_not_available(not_automated_processing_decision), _).
test(prior_information_names_the_first_item_not_given) :-
    pdpl_prior_information_duty([attribute(processing_start_date, date(2023, 2, 1)), attribute(purposes_information_given_before_processing, true), attribute(sharing_information_given_before_processing, false)], prior_information_not_given(sectors_or_establishments_shared_with), [cite(uae_pdpl_art_13_2), cite(uae_pdpl_art_13_1_d)]).
test(portability_with_consent_settles_without_contract) :-
    pdpl_right_portability_available([attribute(request_date, date(2023, 1, 1)), attribute(data_provided_to_controller_by_data_subject, true), attribute(processing_based_on_consent, true), attribute(processing_by_automated_means, true)], portability_right_available, [cite(uae_pdpl_art_14_1)]).
test(retention_before_purposes_completed) :-
    pdpl_right_retention_for_claims([attribute(request_date, date(2023, 1, 1)), attribute(processing_purposes_completed, false)], retention_right_not_available(processing_purposes_not_completed), [cite(uae_pdpl_art_16_2)]).
test(facade_with_an_available_right_is_eligible) :-
    uae_pdpl_data_subject_rights_status([attribute(request_date, date(2023, 1, 1)), attribute(processing_for_direct_marketing, true)], eligible).
test(facade_before_commencement_is_ineligible) :-
    uae_pdpl_data_subject_rights_status([attribute(request_date, date(2021, 6, 1))], ineligible).
test(facade_with_open_rights_is_indeterminate) :-
    uae_pdpl_data_subject_rights_status([attribute(request_date, date(2023, 1, 1))], indeterminate).
test(facade_checklist_items_carry_citations) :-
    uae_pdpl_data_subject_rights_checklist([attribute(request_date, date(2023, 1, 1))], Items),
    length(Items, 9),
    member(item(right_to_erasure, _, cite(uae_pdpl_art_15_2)), Items).

test(the_commencement_day_is_not_not_in_force, fail) :-
    pdpl_right_transfer_to_controller([attribute(request_date, date(2022, 1, 2))], not_in_force, _).
test(facade_before_commencement_is_not_eligible, fail) :-
    uae_pdpl_data_subject_rights_status([attribute(request_date, date(2021, 6, 1))], eligible).
test(facade_refuses_a_bad_profile, fail) :-
    decide_uae_pdpl_data_subject_rights([attribute(request_date, unsure)], _).
