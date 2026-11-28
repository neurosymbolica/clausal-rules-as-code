% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_fixtures, [uae_pdpl_data_subject_rights_subject/1, uae_pdpl_data_subject_rights_profile_for/2, uae_pdpl_data_subject_rights_assess/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights, [decide_uae_pdpl_data_subject_rights/2]).

base_attributes([attribute(request_unrelated_to_listed_information, true), attribute(data_provided_to_controller_by_data_subject, false), attribute(transfer_technically_feasible, false), attribute(personal_data_held_by_controller, false), attribute(data_subject_contests_accuracy, false), attribute(objection_to_processing_against_agreed_purposes, false), attribute(processing_in_violation_of_decree_law_or_legislation, false), attribute(processing_purposes_completed, false), attribute(processing_for_direct_marketing, false), attribute(processing_in_violation_of_article_5, false), attribute(processing_for_statistical_surveys, false), attribute(decision_results_from_automated_processing, false)]).

fixture_definition(todo_baseline_subject, date(2022, 1, 2), []).
fixture_definition(all_rights_refused_on_commencement_day, date(2022, 1, 2), []).
fixture_definition(information_right_on_commencement_day, date(2022, 1, 2), [attribute(request_unrelated_to_listed_information, false), attribute(request_excessively_repetitive, false), attribute(request_conflicts_with_judicial_procedures_or_investigations, false), attribute(request_may_harm_information_security_efforts, false), attribute(request_affects_privacy_of_third_parties, false)]).
fixture_definition(information_right_day_before_commencement, date(2022, 1, 1), [attribute(request_unrelated_to_listed_information, false), attribute(request_excessively_repetitive, false), attribute(request_conflicts_with_judicial_procedures_or_investigations, false), attribute(request_may_harm_information_security_efforts, false), attribute(request_affects_privacy_of_third_parties, false)]).
fixture_definition(information_rejected_for_third_party_privacy, date(2023, 5, 1), [attribute(request_unrelated_to_listed_information, false), attribute(request_excessively_repetitive, false), attribute(request_conflicts_with_judicial_procedures_or_investigations, false), attribute(request_may_harm_information_security_efforts, false), attribute(request_affects_privacy_of_third_parties, true)]).
fixture_definition(portability_right_by_automated_means, date(2023, 5, 1), [attribute(data_provided_to_controller_by_data_subject, true), attribute(processing_based_on_consent, true), attribute(processing_by_automated_means, true)]).
fixture_definition(portability_not_by_automated_means, date(2023, 5, 1), [attribute(data_provided_to_controller_by_data_subject, true), attribute(processing_based_on_consent, true), attribute(processing_by_automated_means, false)]).
fixture_definition(transfer_technically_feasible_request, date(2024, 2, 29), [attribute(transfer_technically_feasible, true)]).
fixture_definition(transfer_feasibility_unsure, date(2024, 2, 29), [attribute(transfer_technically_feasible, unsure)]).
fixture_definition(correction_inaccurate_data_held, date(2023, 5, 1), [attribute(personal_data_held_by_controller, true), attribute(personal_data_inaccurate_or_incomplete, true), attribute(erasure_prejudices_legislation_or_public_interest, true)]).
fixture_definition(correction_data_accurate_and_complete, date(2023, 5, 1), [attribute(personal_data_held_by_controller, true), attribute(personal_data_inaccurate_or_incomplete, false), attribute(erasure_prejudices_legislation_or_public_interest, true)]).
fixture_definition(erasure_after_consent_withdrawn, date(2023, 5, 1), [attribute(personal_data_held_by_controller, true), attribute(personal_data_inaccurate_or_incomplete, false), attribute(erasure_prejudices_legislation_or_public_interest, false), attribute(consent_for_processing_withdrawn, true), attribute(erasure_request_concerns_public_health_data_in_private_facilities, false), attribute(erasure_request_affects_investigation_or_rights_claims, false), attribute(erasure_request_contradicts_legislation_controller_subject_to, false)]).
fixture_definition(erasure_contradicts_legislation, date(2023, 5, 1), [attribute(personal_data_held_by_controller, true), attribute(personal_data_inaccurate_or_incomplete, false), attribute(erasure_prejudices_legislation_or_public_interest, false), attribute(consent_for_processing_withdrawn, true), attribute(erasure_request_concerns_public_health_data_in_private_facilities, false), attribute(erasure_request_affects_investigation_or_rights_claims, false), attribute(erasure_request_contradicts_legislation_controller_subject_to, true)]).
fixture_definition(restriction_while_accuracy_contested, date(2023, 5, 1), [attribute(data_subject_contests_accuracy, true), attribute(processing_limited_to_storage, false), attribute(processing_necessary_for_claims_or_judicial_proceedings, false), attribute(processing_necessary_to_protect_third_party_rights, false), attribute(processing_necessary_to_protect_public_interest, false)]).
fixture_definition(restriction_overridden_by_storage_only, date(2023, 5, 1), [attribute(data_subject_contests_accuracy, true), attribute(processing_limited_to_storage, true), attribute(processing_necessary_for_claims_or_judicial_proceedings, false), attribute(processing_necessary_to_protect_third_party_rights, false), attribute(processing_necessary_to_protect_public_interest, false)]).
fixture_definition(retention_needed_for_claims, date(2023, 5, 1), [attribute(processing_purposes_completed, true), attribute(data_necessary_for_claims_or_defence_of_rights, true)]).
fixture_definition(retention_not_necessary_for_claims, date(2023, 5, 1), [attribute(processing_purposes_completed, true), attribute(data_necessary_for_claims_or_defence_of_rights, false)]).
fixture_definition(objection_to_direct_marketing, date(2023, 5, 1), [attribute(processing_for_direct_marketing, true)]).
fixture_definition(objection_to_statistical_surveys, date(2023, 5, 1), [attribute(processing_for_statistical_surveys, true), attribute(statistical_processing_necessary_for_public_interest, false)]).
fixture_definition(objection_statistics_necessary_for_public_interest, date(2023, 5, 1), [attribute(processing_for_statistical_surveys, true), attribute(statistical_processing_necessary_for_public_interest, true)]).
fixture_definition(automated_decision_without_bar, date(2023, 5, 1), [attribute(decision_results_from_automated_processing, true), attribute(automated_processing_agreed_in_contract, false), attribute(automated_processing_required_by_other_legislation, false), attribute(prior_consent_to_automated_processing, false)]).
fixture_definition(automated_decision_with_prior_consent, date(2023, 5, 1), [attribute(decision_results_from_automated_processing, true), attribute(automated_processing_agreed_in_contract, false), attribute(automated_processing_required_by_other_legislation, false), attribute(prior_consent_to_automated_processing, true)]).

explicit_profile(transfer_feasibility_missing, Profile) :-
    base_attributes(Base),
    attributes_without_key(Base, transfer_technically_feasible, Kept),
    Profile = [attribute(request_date, date(2023, 5, 1))|Kept].
explicit_profile(prior_information_all_given, [attribute(processing_start_date, date(2023, 3, 1)), attribute(purposes_information_given_before_processing, true), attribute(sharing_information_given_before_processing, true), attribute(cross_border_protection_information_given_before_processing, true)]).
explicit_profile(prior_information_cross_border_not_given, [attribute(processing_start_date, date(2023, 3, 1)), attribute(purposes_information_given_before_processing, true), attribute(sharing_information_given_before_processing, true), attribute(cross_border_protection_information_given_before_processing, false)]).

uae_pdpl_data_subject_rights_subject(Subject) :-
    fixture_definition(Subject, _, _).
uae_pdpl_data_subject_rights_subject(Subject) :-
    explicit_profile(Subject, _).

uae_pdpl_data_subject_rights_profile_for(Subject, Profile) :-
    fixture_definition(Subject, RequestDate, Overrides),
    base_attributes(Base),
    with_attributes([attribute(request_date, RequestDate)|Base], Overrides, Profile).
uae_pdpl_data_subject_rights_profile_for(Subject, Profile) :-
    explicit_profile(Subject, Profile).

with_attributes(Profile, [], Profile).
with_attributes(Profile, [attribute(Key, Value)|Overrides], Result) :-
    attributes_without_key(Profile, Key, Kept),
    append(Kept, [attribute(Key, Value)], Updated),
    with_attributes(Updated, Overrides, Result).

attributes_without_key([], _, []).
attributes_without_key([attribute(Key, _)|Elements], Wanted, Kept) :-
    Key == Wanted,
    attributes_without_key(Elements, Wanted, Kept).
attributes_without_key([attribute(Key, Value)|Elements], Wanted, [attribute(Key, Value)|Kept]) :-
    Key \== Wanted,
    attributes_without_key(Elements, Wanted, Kept).

uae_pdpl_data_subject_rights_assess(Subject, Result) :-
    uae_pdpl_data_subject_rights_profile_for(Subject, Profile),
    decide_uae_pdpl_data_subject_rights(Profile, Result).
