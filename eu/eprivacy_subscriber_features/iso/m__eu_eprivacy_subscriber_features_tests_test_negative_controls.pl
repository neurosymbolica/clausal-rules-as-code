% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_subscriber_features_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_eprivacy_subscriber_features_eprivacy_subscriber_features, [eprivacy_subscriber_features_status/2, eprivacy_subscriber_features_status_values/1, non_itemised_billing_status/3, calling_line_identification_status/3, line_identification_override_status/3, automatic_call_forwarding_status/3, directory_inclusion_status/3, directory_charge_status/3]).
:- use_module(m__eu_eprivacy_subscriber_features_fixtures, [eprivacy_subscriber_features_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    eprivacy_subscriber_features_status_values(StatusValues),
    member(eligible, StatusValues),
    member(ineligible, StatusValues).
test(billing_positive) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    non_itemised_billing_status(Profile, non_itemised_bills_right, _).
test(billing_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(billing_non_subscriber, Profile),
    non_itemised_billing_status(Profile, not_applicable, _).
test(billing_facade_near_miss_is_ineligible) :-
    eprivacy_subscriber_features_profile_for(billing_non_subscriber, Profile),
    eprivacy_subscriber_features_status(Profile, ineligible).
test(per_call_positive) :-
    eprivacy_subscriber_features_profile_for(line_per_call_within_community, Profile),
    calling_line_identification_status(Profile, offer_required_free_of_charge, _).
test(per_call_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(line_per_call_incoming_near_miss, Profile),
    calling_line_identification_status(Profile, not_required, _).
test(per_call_facade_pair) :-
    eprivacy_subscriber_features_profile_for(line_per_call_within_community, Profile),
    eprivacy_subscriber_features_profile_for(line_per_call_incoming_near_miss, NearMiss),
    eprivacy_subscriber_features_status(Profile, eligible),
    eprivacy_subscriber_features_status(NearMiss, ineligible).
test(per_line_positive) :-
    eprivacy_subscriber_features_profile_for(line_per_line_outgoing, Profile),
    calling_line_identification_status(Profile, offer_required_free_of_charge, _).
test(per_line_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(line_per_line_not_offered_near_miss, Profile),
    calling_line_identification_status(Profile, not_required, _).
test(incoming_prevention_positive) :-
    eprivacy_subscriber_features_profile_for(line_incoming_prevention_incoming, Profile),
    calling_line_identification_status(Profile, offer_required_free_for_reasonable_use, _).
test(incoming_prevention_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(line_incoming_prevention_outgoing_near_miss, Profile),
    calling_line_identification_status(Profile, not_required, _).
test(anonymous_rejection_positive) :-
    eprivacy_subscriber_features_profile_for(line_anonymous_rejection, Profile),
    calling_line_identification_status(Profile, offer_required, _).
test(anonymous_rejection_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(line_anonymous_rejection_after_call_near_miss, Profile),
    calling_line_identification_status(Profile, not_required, _).
test(connected_line_positive) :-
    eprivacy_subscriber_features_profile_for(line_connected_prevention, Profile),
    calling_line_identification_status(Profile, offer_required_free_of_charge, _).
test(connected_line_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(line_connected_prevention_outside_near_miss, Profile),
    calling_line_identification_status(Profile, not_required, _).
test(public_information_positive) :-
    eprivacy_subscriber_features_profile_for(line_public_information, Profile),
    calling_line_identification_status(Profile, public_information_required, _).
test(public_information_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(line_public_information_not_offered_near_miss, Profile),
    calling_line_identification_status(Profile, not_required, _).
test(non_provider_positive) :-
    calling_line_identification_status([attribute(line_identification_provider_of_publicly_available_service, false), attribute(line_identification_facility, public_information), attribute(connected_line_identification_presentation_offered, true)], not_applicable, _).
test(tracing_positive) :-
    eprivacy_subscriber_features_profile_for(override_tracing_allowed, Profile),
    line_identification_override_status(Profile, override_allowed, _).
test(tracing_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(override_tracing_not_temporary_near_miss, Profile),
    line_identification_override_status(Profile, override_not_allowed, _).
test(tracing_location_data_positive) :-
    eprivacy_subscriber_features_profile_for(override_tracing_location_data, Profile),
    line_identification_override_status(Profile, override_not_allowed, _).
test(tracing_facade_pair) :-
    eprivacy_subscriber_features_profile_for(override_tracing_allowed, Profile),
    eprivacy_subscriber_features_profile_for(override_tracing_not_temporary_near_miss, NearMiss),
    eprivacy_subscriber_features_status(Profile, eligible),
    eprivacy_subscriber_features_status(NearMiss, ineligible).
test(emergency_positive) :-
    eprivacy_subscriber_features_profile_for(override_emergency_allowed, Profile),
    line_identification_override_status(Profile, override_allowed, _).
test(emergency_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(override_emergency_not_per_line_near_miss, Profile),
    line_identification_override_status(Profile, override_not_allowed, _).
test(other_ground_positive) :-
    eprivacy_subscriber_features_profile_for(override_other_ground, Profile),
    line_identification_override_status(Profile, override_not_allowed, _).
test(non_override_provider_positive) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    line_identification_override_status(Profile, not_applicable, _).
test(forwarding_positive) :-
    eprivacy_subscriber_features_profile_for(forwarding_by_third_party, Profile),
    automatic_call_forwarding_status(Profile, stop_possibility_required_free_of_charge, _).
test(forwarding_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(forwarding_not_by_third_party_near_miss, Profile),
    automatic_call_forwarding_status(Profile, not_applicable, _).
test(inclusion_positive) :-
    eprivacy_subscriber_features_profile_for(directory_inclusion_permitted, Profile),
    directory_inclusion_status(Profile, inclusion_permitted, _).
test(inclusion_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(directory_inclusion_not_chosen_near_miss, Profile),
    directory_inclusion_status(Profile, inclusion_not_permitted, _).
test(other_purpose_positive) :-
    eprivacy_subscriber_features_profile_for(directory_other_purpose_with_consent, Profile),
    directory_inclusion_status(Profile, inclusion_permitted, _).
test(other_purpose_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(directory_other_purpose_without_consent_near_miss, Profile),
    directory_inclusion_status(Profile, national_law_decides, _).
test(legal_person_positive) :-
    eprivacy_subscriber_features_profile_for(directory_legal_person, Profile),
    directory_inclusion_status(Profile, national_law_decides, _).
test(not_public_directory_positive) :-
    eprivacy_subscriber_features_profile_for(directory_not_public, Profile),
    directory_inclusion_status(Profile, not_applicable, _).
test(conditions_fail_before_other_purpose) :-
    directory_inclusion_status([attribute(subscriber_of_publicly_available_service, true), attribute(public_directory_of_subscribers, true), attribute(directory_subscriber_is_natural_person, true), attribute(directory_subscriber_informed_before_inclusion, false), attribute(directory_purpose, other_purpose), attribute(directory_additional_consent_given, false)], inclusion_not_permitted, _).
test(charge_positive) :-
    eprivacy_subscriber_features_profile_for(directory_charge_withdrawal, Profile),
    directory_charge_status(Profile, free_of_charge_required, _).
test(charge_near_miss_positive) :-
    eprivacy_subscriber_features_profile_for(directory_charge_inclusion_near_miss, Profile),
    directory_charge_status(Profile, charge_not_regulated, _).
test(charge_legal_person_positive) :-
    eprivacy_subscriber_features_profile_for(directory_legal_person, Profile),
    directory_charge_status(Profile, national_law_decides, _).
test(charge_not_public_positive) :-
    eprivacy_subscriber_features_profile_for(directory_not_public, Profile),
    directory_charge_status(Profile, not_applicable, _).

test(billing_near_miss_has_no_right, fail) :-
    eprivacy_subscriber_features_profile_for(billing_non_subscriber, Profile),
    non_itemised_billing_status(Profile, non_itemised_bills_right, _).
test(per_call_near_miss_is_not_offered, fail) :-
    eprivacy_subscriber_features_profile_for(line_per_call_incoming_near_miss, Profile),
    calling_line_identification_status(Profile, offer_required_free_of_charge, _).
test(per_line_near_miss_is_not_offered, fail) :-
    eprivacy_subscriber_features_profile_for(line_per_line_not_offered_near_miss, Profile),
    calling_line_identification_status(Profile, offer_required_free_of_charge, _).
test(incoming_prevention_near_miss_is_not_offered, fail) :-
    eprivacy_subscriber_features_profile_for(line_incoming_prevention_outgoing_near_miss, Profile),
    calling_line_identification_status(Profile, offer_required_free_for_reasonable_use, _).
test(anonymous_rejection_near_miss_is_not_offered, fail) :-
    eprivacy_subscriber_features_profile_for(line_anonymous_rejection_after_call_near_miss, Profile),
    calling_line_identification_status(Profile, offer_required, _).
test(connected_line_near_miss_is_not_offered, fail) :-
    eprivacy_subscriber_features_profile_for(line_connected_prevention_outside_near_miss, Profile),
    calling_line_identification_status(Profile, offer_required_free_of_charge, _).
test(public_information_near_miss_is_not_required, fail) :-
    eprivacy_subscriber_features_profile_for(line_public_information_not_offered_near_miss, Profile),
    calling_line_identification_status(Profile, public_information_required, _).
test(non_provider_has_no_duty, fail) :-
    calling_line_identification_status([attribute(line_identification_provider_of_publicly_available_service, false), attribute(line_identification_facility, public_information), attribute(connected_line_identification_presentation_offered, true)], public_information_required, _).
test(tracing_near_miss_is_not_allowed, fail) :-
    eprivacy_subscriber_features_profile_for(override_tracing_not_temporary_near_miss, Profile),
    line_identification_override_status(Profile, override_allowed, _).
test(tracing_location_data_is_not_allowed, fail) :-
    eprivacy_subscriber_features_profile_for(override_tracing_location_data, Profile),
    line_identification_override_status(Profile, override_allowed, _).
test(emergency_near_miss_is_not_allowed, fail) :-
    eprivacy_subscriber_features_profile_for(override_emergency_not_per_line_near_miss, Profile),
    line_identification_override_status(Profile, override_allowed, _).
test(other_ground_is_not_allowed, fail) :-
    eprivacy_subscriber_features_profile_for(override_other_ground, Profile),
    line_identification_override_status(Profile, override_allowed, _).
test(forwarding_near_miss_needs_no_stop, fail) :-
    eprivacy_subscriber_features_profile_for(forwarding_not_by_third_party_near_miss, Profile),
    automatic_call_forwarding_status(Profile, stop_possibility_required_free_of_charge, _).
test(inclusion_near_miss_is_not_permitted, fail) :-
    eprivacy_subscriber_features_profile_for(directory_inclusion_not_chosen_near_miss, Profile),
    directory_inclusion_status(Profile, inclusion_permitted, _).
test(other_purpose_near_miss_is_not_permitted, fail) :-
    eprivacy_subscriber_features_profile_for(directory_other_purpose_without_consent_near_miss, Profile),
    directory_inclusion_status(Profile, inclusion_permitted, _).
test(legal_person_is_not_permitted_by_the_directive, fail) :-
    eprivacy_subscriber_features_profile_for(directory_legal_person, Profile),
    directory_inclusion_status(Profile, inclusion_permitted, _).
test(not_public_directory_is_not_regulated, fail) :-
    eprivacy_subscriber_features_profile_for(directory_not_public, Profile),
    directory_inclusion_status(Profile, inclusion_not_permitted, _).
test(charge_near_miss_is_not_free, fail) :-
    eprivacy_subscriber_features_profile_for(directory_charge_inclusion_near_miss, Profile),
    directory_charge_status(Profile, free_of_charge_required, _).
test(charge_not_public_is_not_free, fail) :-
    eprivacy_subscriber_features_profile_for(directory_not_public, Profile),
    directory_charge_status(Profile, free_of_charge_required, _).

cp_test_names([the_status_table_has_a_near_miss_atom, billing_positive, billing_near_miss_positive, billing_facade_near_miss_is_ineligible, per_call_positive, per_call_near_miss_positive, per_call_facade_pair, per_line_positive, per_line_near_miss_positive, incoming_prevention_positive, incoming_prevention_near_miss_positive, anonymous_rejection_positive, anonymous_rejection_near_miss_positive, connected_line_positive, connected_line_near_miss_positive, public_information_positive, public_information_near_miss_positive, non_provider_positive, tracing_positive, tracing_near_miss_positive, tracing_location_data_positive, tracing_facade_pair, emergency_positive, emergency_near_miss_positive, other_ground_positive, non_override_provider_positive, forwarding_positive, forwarding_near_miss_positive, inclusion_positive, inclusion_near_miss_positive, other_purpose_positive, other_purpose_near_miss_positive, legal_person_positive, not_public_directory_positive, conditions_fail_before_other_purpose, charge_positive, charge_near_miss_positive, charge_legal_person_positive, charge_not_public_positive]).
cp_test_fail_names([billing_near_miss_has_no_right, per_call_near_miss_is_not_offered, per_line_near_miss_is_not_offered, incoming_prevention_near_miss_is_not_offered, anonymous_rejection_near_miss_is_not_offered, connected_line_near_miss_is_not_offered, public_information_near_miss_is_not_required, non_provider_has_no_duty, tracing_near_miss_is_not_allowed, tracing_location_data_is_not_allowed, emergency_near_miss_is_not_allowed, other_ground_is_not_allowed, forwarding_near_miss_needs_no_stop, inclusion_near_miss_is_not_permitted, other_purpose_near_miss_is_not_permitted, legal_person_is_not_permitted_by_the_directive, not_public_directory_is_not_regulated, charge_near_miss_is_not_free, charge_not_public_is_not_free]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
