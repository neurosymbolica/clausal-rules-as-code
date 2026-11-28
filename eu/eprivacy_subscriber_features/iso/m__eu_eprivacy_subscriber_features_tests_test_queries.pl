% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_subscriber_features_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_eprivacy_subscriber_features_queries, [eprivacy_subscriber_features_profile_keys/1, eprivacy_subscriber_features_what_if/4]).
:- use_module(m__eu_eprivacy_subscriber_features_kernel, [eprivacy_subscriber_features_input_problems/2]).
:- use_module(m__eu_eprivacy_subscriber_features_eprivacy_subscriber_features, [decide_eprivacy_subscriber_features/2, eprivacy_subscriber_features_checklist/2]).
:- use_module(m__eu_eprivacy_subscriber_features_fixtures, [eprivacy_subscriber_features_profile_for/2, eprivacy_subscriber_features_assess/2]).

test(profile_keys_are_the_contract_keys) :-
    eprivacy_subscriber_features_profile_keys(ProfileKeys),
    ProfileKeys == [subscriber_of_publicly_available_service, line_identification_provider_of_publicly_available_service, line_identification_facility, calling_line_identification_presentation_offered, connected_line_identification_presentation_offered, call_route, calling_line_identification_presented_before_call_established, override_provider_of_public_network_or_service, override_ground, override_object, override_subscriber_applied_for_tracing, override_calls_malicious_or_nuisance, override_on_temporary_basis, override_organisation_recognised_for_emergency_calls, override_for_responding_to_emergency_calls, override_on_per_line_basis, automatic_forwarding_by_third_party_to_subscriber_terminal, public_directory_of_subscribers, directory_subscriber_is_natural_person, directory_subscriber_informed_before_inclusion, directory_subscriber_chose_inclusion_of_these_data, directory_data_relevant_for_directory_purpose, directory_purpose, directory_additional_consent_given, directory_item].
test(input_check_through_the_query_layer) :-
    eprivacy_subscriber_features_input_problems([attribute(directory_item, gift)], Problems),
    Problems == [wrong_type(directory_item)].
test(input_check_through_the_query_layer_accepts_a_good_profile) :-
    eprivacy_subscriber_features_profile_for(directory_inclusion_permitted, Profile),
    eprivacy_subscriber_features_input_problems(Profile, Problems),
    Problems == [].
test(what_if_route_into_the_community_flips_to_eligible) :-
    eprivacy_subscriber_features_profile_for(line_per_call_incoming_near_miss, Profile),
    findall(Status, eprivacy_subscriber_features_what_if(Profile, call_route, within_community, Status), Statuses),
    Statuses == [eligible].
test(what_if_route_out_of_reach_flips_to_ineligible) :-
    eprivacy_subscriber_features_profile_for(line_per_call_within_community, Profile),
    eprivacy_subscriber_features_what_if(Profile, call_route, incoming_from_third_country, Status),
    Status == ineligible.
test(what_if_temporary_override_flips_to_eligible) :-
    eprivacy_subscriber_features_profile_for(override_tracing_not_temporary_near_miss, Profile),
    eprivacy_subscriber_features_what_if(Profile, override_on_temporary_basis, true, Status),
    Status == eligible.
test(what_if_adding_the_missing_key_settles_the_verdict) :-
    eprivacy_subscriber_features_profile_for(status_missing_route, Profile),
    eprivacy_subscriber_features_what_if(Profile, call_route, within_community, Status),
    Status == eligible.
test(what_if_an_unsure_key_keeps_the_verdict_indeterminate) :-
    eprivacy_subscriber_features_profile_for(billing_non_subscriber, Profile),
    eprivacy_subscriber_features_what_if(Profile, subscriber_of_publicly_available_service, unsure, Status),
    Status == indeterminate.
test(what_if_a_bad_value_is_rejected) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    eprivacy_subscriber_features_what_if(Profile, call_route, nowhere, Status),
    Status == rejected_input.
test(checklist_has_one_item_per_query) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    eprivacy_subscriber_features_checklist(Profile, ChecklistItems),
    length(ChecklistItems, 6),
    ChecklistItems = [FirstItem|_],
    FirstItem == item(non_itemised_billing_status, met, [cite(eu_dir_2002_58_art_7_1)]).
test(checklist_marks_a_missing_key_unknown) :-
    eprivacy_subscriber_features_profile_for(status_missing_route, Profile),
    eprivacy_subscriber_features_checklist(Profile, ChecklistItems),
    member(item(calling_line_identification_status, unknown([call_route]), []), ChecklistItems).
test(verdict_through_the_fixture_wrapper) :-
    eprivacy_subscriber_features_assess(line_anonymous_rejection, Verdict),
    Verdict = eprivacy_subscriber_features_verdict(eligible, [_|_]).
test(verdict_of_a_near_miss) :-
    eprivacy_subscriber_features_profile_for(line_anonymous_rejection_after_call_near_miss, Profile),
    decide_eprivacy_subscriber_features(Profile, eprivacy_subscriber_features_verdict(ineligible, [_|_])).

test(what_if_does_not_give_the_old_status, fail) :-
    eprivacy_subscriber_features_profile_for(line_per_call_incoming_near_miss, Profile),
    eprivacy_subscriber_features_what_if(Profile, call_route, within_community, ineligible).

cp_test_names([profile_keys_are_the_contract_keys, input_check_through_the_query_layer, input_check_through_the_query_layer_accepts_a_good_profile, what_if_route_into_the_community_flips_to_eligible, what_if_route_out_of_reach_flips_to_ineligible, what_if_temporary_override_flips_to_eligible, what_if_adding_the_missing_key_settles_the_verdict, what_if_an_unsure_key_keeps_the_verdict_indeterminate, what_if_a_bad_value_is_rejected, checklist_has_one_item_per_query, checklist_marks_a_missing_key_unknown, verdict_through_the_fixture_wrapper, verdict_of_a_near_miss]).
cp_test_fail_names([what_if_does_not_give_the_old_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
