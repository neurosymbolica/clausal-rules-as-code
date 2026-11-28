% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_queries, [uae_pdpl_data_subject_rights_profile_keys/1, uae_pdpl_data_subject_rights_what_if/4, request_date/0, processing_start_date/0, request_unrelated_to_listed_information/0, request_excessively_repetitive/0, request_conflicts_with_judicial_procedures_or_investigations/0, request_may_harm_information_security_efforts/0, request_affects_privacy_of_third_parties/0, purposes_information_given_before_processing/0, sharing_information_given_before_processing/0, cross_border_protection_information_given_before_processing/0, data_provided_to_controller_by_data_subject/0, processing_based_on_consent/0, processing_necessary_for_contractual_obligation/0, processing_by_automated_means/0, transfer_technically_feasible/0, personal_data_held_by_controller/0, personal_data_inaccurate_or_incomplete/0, erasure_prejudices_legislation_or_public_interest/0, personal_data_no_longer_necessary_for_purposes/0, consent_for_processing_withdrawn/0, data_subject_objected_to_processing/0, no_legitimate_reasons_to_continue_processing/0, processed_in_violation_and_erasure_necessary/0, erasure_request_concerns_public_health_data_in_private_facilities/0, erasure_request_affects_investigation_or_rights_claims/0, erasure_request_contradicts_legislation_controller_subject_to/0, data_subject_contests_accuracy/0, objection_to_processing_against_agreed_purposes/0, processing_in_violation_of_decree_law_or_legislation/0, processing_limited_to_storage/0, processing_necessary_for_claims_or_judicial_proceedings/0, processing_necessary_to_protect_third_party_rights/0, processing_necessary_to_protect_public_interest/0, processing_purposes_completed/0, data_necessary_for_claims_or_defence_of_rights/0, processing_for_direct_marketing/0, processing_in_violation_of_article_5/0, processing_for_statistical_surveys/0, statistical_processing_necessary_for_public_interest/0, decision_results_from_automated_processing/0, automated_processing_agreed_in_contract/0, automated_processing_required_by_other_legislation/0, prior_consent_to_automated_processing/0, unsure/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_kernel, [uae_pdpl_data_subject_rights_input_problems/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights, [uae_pdpl_data_subject_rights_status/2]).

uae_pdpl_data_subject_rights_profile_keys([request_date, processing_start_date, request_unrelated_to_listed_information, request_excessively_repetitive, request_conflicts_with_judicial_procedures_or_investigations, request_may_harm_information_security_efforts, request_affects_privacy_of_third_parties, purposes_information_given_before_processing, sharing_information_given_before_processing, cross_border_protection_information_given_before_processing, data_provided_to_controller_by_data_subject, processing_based_on_consent, processing_necessary_for_contractual_obligation, processing_by_automated_means, transfer_technically_feasible, personal_data_held_by_controller, personal_data_inaccurate_or_incomplete, erasure_prejudices_legislation_or_public_interest, personal_data_no_longer_necessary_for_purposes, consent_for_processing_withdrawn, data_subject_objected_to_processing, no_legitimate_reasons_to_continue_processing, processed_in_violation_and_erasure_necessary, erasure_request_concerns_public_health_data_in_private_facilities, erasure_request_affects_investigation_or_rights_claims, erasure_request_contradicts_legislation_controller_subject_to, data_subject_contests_accuracy, objection_to_processing_against_agreed_purposes, processing_in_violation_of_decree_law_or_legislation, processing_limited_to_storage, processing_necessary_for_claims_or_judicial_proceedings, processing_necessary_to_protect_third_party_rights, processing_necessary_to_protect_public_interest, processing_purposes_completed, data_necessary_for_claims_or_defence_of_rights, processing_for_direct_marketing, processing_in_violation_of_article_5, processing_for_statistical_surveys, statistical_processing_necessary_for_public_interest, decision_results_from_automated_processing, automated_processing_agreed_in_contract, automated_processing_required_by_other_legislation, prior_consent_to_automated_processing]).

request_date.

processing_start_date.

request_unrelated_to_listed_information.

request_excessively_repetitive.

request_conflicts_with_judicial_procedures_or_investigations.

request_may_harm_information_security_efforts.

request_affects_privacy_of_third_parties.

purposes_information_given_before_processing.

sharing_information_given_before_processing.

cross_border_protection_information_given_before_processing.

data_provided_to_controller_by_data_subject.

processing_based_on_consent.

processing_necessary_for_contractual_obligation.

processing_by_automated_means.

transfer_technically_feasible.

personal_data_held_by_controller.

personal_data_inaccurate_or_incomplete.

erasure_prejudices_legislation_or_public_interest.

personal_data_no_longer_necessary_for_purposes.

consent_for_processing_withdrawn.

data_subject_objected_to_processing.

no_legitimate_reasons_to_continue_processing.

processed_in_violation_and_erasure_necessary.

erasure_request_concerns_public_health_data_in_private_facilities.

erasure_request_affects_investigation_or_rights_claims.

erasure_request_contradicts_legislation_controller_subject_to.

data_subject_contests_accuracy.

objection_to_processing_against_agreed_purposes.

processing_in_violation_of_decree_law_or_legislation.

processing_limited_to_storage.

processing_necessary_for_claims_or_judicial_proceedings.

processing_necessary_to_protect_third_party_rights.

processing_necessary_to_protect_public_interest.

processing_purposes_completed.

data_necessary_for_claims_or_defence_of_rights.

processing_for_direct_marketing.

processing_in_violation_of_article_5.

processing_for_statistical_surveys.

statistical_processing_necessary_for_public_interest.

decision_results_from_automated_processing.

automated_processing_agreed_in_contract.

automated_processing_required_by_other_legislation.

prior_consent_to_automated_processing.

unsure.

uae_pdpl_data_subject_rights_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    uae_pdpl_data_subject_rights_input_problems(Profile, ProfileProblems),
    profile_what_if(ProfileProblems, Profile, OverriddenKey, NewValue, NewStatus).

profile_what_if([wrong_type(profile)], _, _, _, indeterminate).
profile_what_if(ProfileProblems, Profile, OverriddenKey, NewValue, NewStatus) :-
    dif(ProfileProblems, [wrong_type(profile)]),
    overridden_profile(Profile, OverriddenKey, NewValue, Hypothesis),
    uae_pdpl_data_subject_rights_input_problems(Hypothesis, Problems),
    hypothesis_status(Problems, Hypothesis, NewStatus).

hypothesis_status([], Hypothesis, Status) :-
    uae_pdpl_data_subject_rights_status(Hypothesis, Status).
hypothesis_status([_|_], _, indeterminate).

overridden_profile(Profile, Key, Value, Hypothesis) :-
    clausal_is_list(Profile),
    attributes_without_key(Profile, Key, Kept),
    append(Kept, [attribute(Key, Value)], Hypothesis).

attributes_without_key([], _, []).
attributes_without_key([attribute(Key, _)|Elements], Wanted, Kept) :-
    Key == Wanted,
    attributes_without_key(Elements, Wanted, Kept).
attributes_without_key([attribute(Key, Value)|Elements], Wanted, [attribute(Key, Value)|Kept]) :-
    Key \== Wanted,
    attributes_without_key(Elements, Wanted, Kept).

every_key_served([]).
every_key_served([Key|Keys]) :-
    call(Key),
    every_key_served(Keys).

test(the_schema_has_forty_three_keys) :-
    uae_pdpl_data_subject_rights_profile_keys(Keys),
    length(Keys, 43).
test(every_schema_key_is_a_root_atom) :-
    uae_pdpl_data_subject_rights_profile_keys(Keys),
    every_key_served(Keys).
test(the_judgement_value_unsure_is_a_root_atom) :-
    unsure.
test(an_infeasible_transfer_alone_is_indeterminate) :-
    uae_pdpl_data_subject_rights_status([attribute(request_date, date(2023, 1, 1)), attribute(transfer_technically_feasible, false)], indeterminate).
test(what_if_a_feasible_transfer_is_eligible) :-
    uae_pdpl_data_subject_rights_what_if([attribute(request_date, date(2023, 1, 1)), attribute(transfer_technically_feasible, false)], transfer_technically_feasible, true, eligible).
test(what_if_the_request_date_moves_before_commencement) :-
    uae_pdpl_data_subject_rights_what_if([attribute(request_date, date(2023, 1, 1)), attribute(transfer_technically_feasible, true)], request_date, date(2022, 1, 1), ineligible).
test(what_if_an_ill_typed_value_is_indeterminate) :-
    uae_pdpl_data_subject_rights_what_if([attribute(request_date, date(2023, 1, 1))], transfer_technically_feasible, maybe, indeterminate).
test(what_if_on_a_term_that_is_not_a_profile_is_indeterminate) :-
    uae_pdpl_data_subject_rights_what_if(nothing, transfer_technically_feasible, true, indeterminate).
test(what_if_replaces_a_duplicated_key) :-
    uae_pdpl_data_subject_rights_what_if([attribute(request_date, date(2023, 1, 1)), attribute(transfer_technically_feasible, false), attribute(transfer_technically_feasible, true)], transfer_technically_feasible, true, eligible).
test(what_if_gives_one_answer) :-
    findall(Status, uae_pdpl_data_subject_rights_what_if([attribute(request_date, date(2023, 1, 1)), attribute(transfer_technically_feasible, false)], transfer_technically_feasible, true, Status), Statuses),
    Statuses == [eligible].

test(what_if_a_feasible_transfer_is_not_ineligible, fail) :-
    uae_pdpl_data_subject_rights_what_if([attribute(request_date, date(2023, 1, 1)), attribute(transfer_technically_feasible, false)], transfer_technically_feasible, true, ineligible).
