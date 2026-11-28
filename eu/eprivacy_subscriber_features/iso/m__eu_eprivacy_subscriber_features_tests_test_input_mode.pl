% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_subscriber_features_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_eprivacy_subscriber_features_eprivacy_subscriber_features, [eprivacy_subscriber_features_status/2, eprivacy_subscriber_features_status_values/1, non_itemised_billing_status/3, calling_line_identification_status/3, line_identification_override_status/3, automatic_call_forwarding_status/3, directory_inclusion_status/3, directory_charge_status/3]).
:- use_module(m__eu_eprivacy_subscriber_features_kernel, [eprivacy_subscriber_features_input_problems/2]).
:- use_module(m__eu_eprivacy_subscriber_features_fixtures, [eprivacy_subscriber_features_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    eprivacy_subscriber_features_status(Profile, eligible).
test(near_miss_status_bound_ineligible) :-
    eprivacy_subscriber_features_profile_for(billing_non_subscriber, Profile),
    eprivacy_subscriber_features_status(Profile, ineligible).
test(missing_route_status_bound_indeterminate) :-
    eprivacy_subscriber_features_profile_for(status_missing_route, Profile),
    eprivacy_subscriber_features_status(Profile, indeterminate).
test(input_problem_status_bound_rejected) :-
    eprivacy_subscriber_features_profile_for(status_input_problem, Profile),
    eprivacy_subscriber_features_status(Profile, rejected_input).
test(billing_with_result_and_citations_bound) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    non_itemised_billing_status(Profile, non_itemised_bills_right, [cite(eu_dir_2002_58_art_7_1)]).
test(calling_line_with_result_and_citations_bound) :-
    eprivacy_subscriber_features_profile_for(line_per_call_within_community, Profile),
    calling_line_identification_status(Profile, offer_required_free_of_charge, [cite(eu_dir_2002_58_art_8_1), cite(eu_dir_2002_58_art_8_4), cite(eu_dir_2002_58_art_8_5)]).
test(override_with_result_and_citations_bound) :-
    eprivacy_subscriber_features_profile_for(override_emergency_allowed, Profile),
    line_identification_override_status(Profile, override_allowed, [cite(eu_dir_2002_58_art_10), cite(eu_dir_2002_58_art_10_a), cite(eu_dir_2002_58_art_10_b)]).
test(forwarding_with_result_and_citations_bound) :-
    eprivacy_subscriber_features_profile_for(forwarding_by_third_party, Profile),
    automatic_call_forwarding_status(Profile, stop_possibility_required_free_of_charge, [cite(eu_dir_2002_58_art_11)]).
test(directory_inclusion_with_result_and_citations_bound) :-
    eprivacy_subscriber_features_profile_for(directory_inclusion_permitted, Profile),
    directory_inclusion_status(Profile, inclusion_permitted, [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2), cite(eu_dir_2002_58_art_12_3)]).
test(directory_charge_with_result_and_citations_bound) :-
    eprivacy_subscriber_features_profile_for(directory_charge_withdrawal, Profile),
    directory_charge_status(Profile, free_of_charge_required, [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2)]).
test(indeterminate_bound) :-
    eprivacy_subscriber_features_profile_for(status_missing_route, Profile),
    calling_line_identification_status(Profile, indeterminate([call_route]), []).
test(attribute_order_does_not_matter) :-
    eprivacy_subscriber_features_profile_for(directory_other_purpose_without_consent_near_miss, Profile),
    reverse(Profile, ReversedProfile),
    directory_inclusion_status(ReversedProfile, national_law_decides, [cite(eu_dir_2002_58_art_12_3), cite(eu_dir_2002_58_art_12_4)]).
test(empty_profile_has_no_problems) :-
    eprivacy_subscriber_features_input_problems([], Problems),
    Problems == [].
test(unknown_key_is_named) :-
    eprivacy_subscriber_features_input_problems([attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour)].
test(repeated_unknown_key_is_named_once) :-
    eprivacy_subscriber_features_input_problems([attribute(colour, blue), attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(number_key_is_unknown_as_given) :-
    eprivacy_subscriber_features_input_problems([attribute(42, true)], Problems),
    Problems == [unknown_key(42)].
test(unbound_key_is_reported_as_given) :-
    eprivacy_subscriber_features_input_problems([attribute(KeyTerm, true)], Problems),
    Problems = [unknown_key(Reported)],
    Reported == KeyTerm.
test(unbound_value_is_wrong_type) :-
    eprivacy_subscriber_features_input_problems([attribute(call_route, _)], Problems),
    Problems == [wrong_type(call_route)].
test(duplicate_key_reads_no_value) :-
    eprivacy_subscriber_features_input_problems([attribute(call_route, within_community), attribute(call_route, bogus)], Problems),
    Problems == [duplicate_key(call_route)].
test(problems_in_contract_order_then_unknown) :-
    eprivacy_subscriber_features_input_problems([attribute(colour, blue), attribute(call_route, bogus), attribute(subscriber_of_publicly_available_service, maybe)], Problems),
    Problems == [wrong_type(subscriber_of_publicly_available_service), wrong_type(call_route), unknown_key(colour)].
test(unsure_boolean_is_wrong_type) :-
    eprivacy_subscriber_features_input_problems([attribute(calling_line_identification_presentation_offered, unsure)], Problems),
    Problems == [wrong_type(calling_line_identification_presentation_offered)].
test(unsure_judgement_is_well_typed) :-
    eprivacy_subscriber_features_input_problems([attribute(override_on_temporary_basis, unsure)], Problems),
    Problems == [].
test(attested_value_is_wrong_type) :-
    eprivacy_subscriber_features_input_problems([attribute(subscriber_of_publicly_available_service, attested(true))], Problems),
    Problems == [wrong_type(subscriber_of_publicly_available_service)].
test(non_attribute_element_rejects_the_profile) :-
    eprivacy_subscriber_features_input_problems([attribute(call_route, within_community), foo], Problems),
    Problems == [wrong_type(profile)].
test(unbound_profile_is_rejected) :-
    eprivacy_subscriber_features_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(partial_list_is_rejected) :-
    eprivacy_subscriber_features_input_problems([attribute(call_route, within_community)|_], Problems),
    Problems == [wrong_type(profile)].
test(unbound_element_is_rejected) :-
    eprivacy_subscriber_features_input_problems([_], Problems),
    Problems == [wrong_type(profile)].
test(input_problems_come_before_every_query) :-
    directory_charge_status([attribute(directory_item, gift)], Result, Citations),
    Result == input_problems([wrong_type(directory_item)]),
    Citations == [].
test(key_of_another_query_is_still_checked) :-
    non_itemised_billing_status([attribute(subscriber_of_publicly_available_service, true), attribute(override_ground, whim)], Result, Citations),
    Result == input_problems([wrong_type(override_ground)]),
    Citations == [].

test(every_other_bound_status_is_rejected, fail) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    eprivacy_subscriber_features_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, eligible),
    eprivacy_subscriber_features_status(Profile, Other).
test(near_miss_status_bound_eligible_fails, fail) :-
    eprivacy_subscriber_features_profile_for(billing_non_subscriber, Profile),
    eprivacy_subscriber_features_status(Profile, eligible).
test(billing_with_a_wrong_result_bound, fail) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    non_itemised_billing_status(Profile, not_applicable, _).
test(calling_line_with_a_wrong_result_bound, fail) :-
    eprivacy_subscriber_features_profile_for(line_per_call_within_community, Profile),
    calling_line_identification_status(Profile, offer_required, _).
test(override_with_a_wrong_result_bound, fail) :-
    eprivacy_subscriber_features_profile_for(override_emergency_allowed, Profile),
    line_identification_override_status(Profile, override_not_allowed, _).
test(forwarding_with_a_wrong_result_bound, fail) :-
    eprivacy_subscriber_features_profile_for(forwarding_by_third_party, Profile),
    automatic_call_forwarding_status(Profile, not_applicable, _).
test(directory_inclusion_with_a_wrong_result_bound, fail) :-
    eprivacy_subscriber_features_profile_for(directory_inclusion_permitted, Profile),
    directory_inclusion_status(Profile, national_law_decides, _).
test(directory_charge_with_a_wrong_result_bound, fail) :-
    eprivacy_subscriber_features_profile_for(directory_charge_withdrawal, Profile),
    directory_charge_status(Profile, charge_not_regulated, _).

cp_test_names([status_holds_with_the_verdict_bound, near_miss_status_bound_ineligible, missing_route_status_bound_indeterminate, input_problem_status_bound_rejected, billing_with_result_and_citations_bound, calling_line_with_result_and_citations_bound, override_with_result_and_citations_bound, forwarding_with_result_and_citations_bound, directory_inclusion_with_result_and_citations_bound, directory_charge_with_result_and_citations_bound, indeterminate_bound, attribute_order_does_not_matter, empty_profile_has_no_problems, unknown_key_is_named, repeated_unknown_key_is_named_once, number_key_is_unknown_as_given, unbound_key_is_reported_as_given, unbound_value_is_wrong_type, duplicate_key_reads_no_value, problems_in_contract_order_then_unknown, unsure_boolean_is_wrong_type, unsure_judgement_is_well_typed, attested_value_is_wrong_type, non_attribute_element_rejects_the_profile, unbound_profile_is_rejected, partial_list_is_rejected, unbound_element_is_rejected, input_problems_come_before_every_query, key_of_another_query_is_still_checked]).
cp_test_fail_names([every_other_bound_status_is_rejected, near_miss_status_bound_eligible_fails, billing_with_a_wrong_result_bound, calling_line_with_a_wrong_result_bound, override_with_a_wrong_result_bound, forwarding_with_a_wrong_result_bound, directory_inclusion_with_a_wrong_result_bound, directory_charge_with_a_wrong_result_bound]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
