% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_subscriber_features_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__eu_eprivacy_subscriber_features_eprivacy_subscriber_features, [decide_eprivacy_subscriber_features/2, eprivacy_subscriber_features_status/2, eprivacy_subscriber_features_checklist/2, eprivacy_subscriber_features_decision_resolvable/1, eprivacy_subscriber_features_status_values/1]).
:- use_module(m__eu_eprivacy_subscriber_features_fixtures, [eprivacy_subscriber_features_subject/1, eprivacy_subscriber_features_profile_for/2, eprivacy_subscriber_features_assess/2]).
:- use_module(m__eu_eprivacy_subscriber_features_eprivacy_subscriber_features, [non_itemised_billing_status/3, calling_line_identification_status/3, line_identification_override_status/3, automatic_call_forwarding_status/3, directory_inclusion_status/3, directory_charge_status/3, provenance/2]).
:- use_module(m__eu_eprivacy_subscriber_features_kernel, [eprivacy_subscriber_features_input_problems/2]).
:- use_module(m__eu_eprivacy_subscriber_features_queries, [eprivacy_subscriber_features_what_if/4, eprivacy_subscriber_features_profile_keys/1]).

expected_result(billing_subscriber, non_itemised_billing_status, non_itemised_bills_right).
expected_result(billing_non_subscriber, non_itemised_billing_status, not_applicable).
expected_result(billing_non_subscriber, calling_line_identification_status, not_applicable).
expected_result(billing_non_subscriber, line_identification_override_status, not_applicable).
expected_result(billing_non_subscriber, automatic_call_forwarding_status, not_applicable).
expected_result(billing_non_subscriber, directory_inclusion_status, not_applicable).
expected_result(billing_non_subscriber, directory_charge_status, not_applicable).
expected_result(line_per_call_within_community, calling_line_identification_status, offer_required_free_of_charge).
expected_result(line_per_call_incoming_near_miss, calling_line_identification_status, not_required).
expected_result(line_per_line_outgoing, calling_line_identification_status, offer_required_free_of_charge).
expected_result(line_per_line_not_offered_near_miss, calling_line_identification_status, not_required).
expected_result(line_incoming_prevention_incoming, calling_line_identification_status, offer_required_free_for_reasonable_use).
expected_result(line_incoming_prevention_outgoing_near_miss, calling_line_identification_status, not_required).
expected_result(line_anonymous_rejection, calling_line_identification_status, offer_required).
expected_result(line_anonymous_rejection_after_call_near_miss, calling_line_identification_status, not_required).
expected_result(line_connected_prevention, calling_line_identification_status, offer_required_free_of_charge).
expected_result(line_connected_prevention_outside_near_miss, calling_line_identification_status, not_required).
expected_result(line_public_information, calling_line_identification_status, public_information_required).
expected_result(line_public_information_not_offered_near_miss, calling_line_identification_status, not_required).
expected_result(override_tracing_allowed, line_identification_override_status, override_allowed).
expected_result(override_tracing_not_temporary_near_miss, line_identification_override_status, override_not_allowed).
expected_result(override_tracing_location_data, line_identification_override_status, override_not_allowed).
expected_result(override_emergency_allowed, line_identification_override_status, override_allowed).
expected_result(override_emergency_not_per_line_near_miss, line_identification_override_status, override_not_allowed).
expected_result(override_other_ground, line_identification_override_status, override_not_allowed).
expected_result(forwarding_by_third_party, automatic_call_forwarding_status, stop_possibility_required_free_of_charge).
expected_result(forwarding_not_by_third_party_near_miss, automatic_call_forwarding_status, not_applicable).
expected_result(directory_inclusion_permitted, directory_inclusion_status, inclusion_permitted).
expected_result(directory_inclusion_not_chosen_near_miss, directory_inclusion_status, inclusion_not_permitted).
expected_result(directory_other_purpose_with_consent, directory_inclusion_status, inclusion_permitted).
expected_result(directory_other_purpose_without_consent_near_miss, directory_inclusion_status, national_law_decides).
expected_result(directory_legal_person, directory_inclusion_status, national_law_decides).
expected_result(directory_legal_person, directory_charge_status, national_law_decides).
expected_result(directory_not_public, directory_inclusion_status, not_applicable).
expected_result(directory_not_public, directory_charge_status, not_applicable).
expected_result(directory_charge_withdrawal, directory_charge_status, free_of_charge_required).
expected_result(directory_charge_inclusion_near_miss, directory_charge_status, charge_not_regulated).
expected_result(status_missing_route, calling_line_identification_status, indeterminate([call_route])).
expected_result(status_input_problem, non_itemised_billing_status, input_problems([wrong_type(subscriber_of_publicly_available_service)])).

expected_status(billing_subscriber, eligible).
expected_status(billing_non_subscriber, ineligible).
expected_status(line_per_call_within_community, eligible).
expected_status(line_per_call_incoming_near_miss, ineligible).
expected_status(line_per_line_outgoing, eligible).
expected_status(line_per_line_not_offered_near_miss, ineligible).
expected_status(line_incoming_prevention_incoming, eligible).
expected_status(line_incoming_prevention_outgoing_near_miss, ineligible).
expected_status(line_anonymous_rejection, eligible).
expected_status(line_anonymous_rejection_after_call_near_miss, ineligible).
expected_status(line_connected_prevention, eligible).
expected_status(line_connected_prevention_outside_near_miss, ineligible).
expected_status(line_public_information, eligible).
expected_status(line_public_information_not_offered_near_miss, ineligible).
expected_status(override_tracing_allowed, eligible).
expected_status(override_tracing_not_temporary_near_miss, ineligible).
expected_status(override_tracing_location_data, ineligible).
expected_status(override_emergency_allowed, eligible).
expected_status(override_emergency_not_per_line_near_miss, ineligible).
expected_status(override_other_ground, ineligible).
expected_status(forwarding_by_third_party, eligible).
expected_status(forwarding_not_by_third_party_near_miss, eligible).
expected_status(directory_inclusion_permitted, eligible).
expected_status(directory_inclusion_not_chosen_near_miss, eligible).
expected_status(directory_other_purpose_with_consent, eligible).
expected_status(directory_other_purpose_without_consent_near_miss, eligible).
expected_status(directory_legal_person, eligible).
expected_status(directory_not_public, eligible).
expected_status(directory_charge_withdrawal, eligible).
expected_status(directory_charge_inclusion_near_miss, eligible).
expected_status(status_missing_route, indeterminate).
expected_status(status_unsure_subscriber, indeterminate).
expected_status(status_input_problem, rejected_input).

subject_result(Subject, Query, Result) :-
    eprivacy_subscriber_features_profile_for(Subject, Profile),
    call(Query, Profile, Result, _Citations).

subject_profile(Subject, Profile) :-
    eprivacy_subscriber_features_profile_for(Subject, Profile).

test(every_expected_query_result_holds_exactly_once) :-
    findall(Subject - Query - Result, expected_result(Subject, Query, Result), Expected),
    findall(Subject - Query - Result, (expected_result(Subject, Query, _), subject_result(Subject, Query, Result)), Actual),
    Actual == Expected.
test(every_expected_verdict_status_holds_exactly_once) :-
    findall(Subject - Status, expected_status(Subject, Status), Expected),
    findall(Subject - Status, (expected_status(Subject, _), eprivacy_subscriber_features_assess(Subject, eprivacy_subscriber_features_verdict(Status, _))), Actual),
    Actual == Expected.
test(every_subject_has_an_expected_status) :-
    findall(Subject, eprivacy_subscriber_features_subject(Subject), Subjects),
    findall(Subject, expected_status(Subject, _), Covered),
    Subjects == Covered.
test(every_status_is_in_the_vocabulary) :-
    eprivacy_subscriber_features_status_values(StatusValues),
    findall(Status, expected_status(_, Status), Statuses),
    sort(Statuses, DistinctStatuses),
    subtract(DistinctStatuses, StatusValues, Outside),
    Outside == [].
test(billing_subscriber_has_the_right) :-
    subject_profile(billing_subscriber, Profile),
    findall(Result - Citations, non_itemised_billing_status(Profile, Result, Citations), Answers),
    Answers == [non_itemised_bills_right - [cite(eu_dir_2002_58_art_7_1)]].
test(billing_non_subscriber_is_not_applicable) :-
    subject_profile(billing_non_subscriber, Profile),
    non_itemised_billing_status(Profile, not_applicable, [cite(eu_dir_2002_58_art_7_1)]).
test(billing_non_subscriber_is_ineligible) :-
    eprivacy_subscriber_features_assess(billing_non_subscriber, eprivacy_subscriber_features_verdict(ineligible, _)).
test(per_call_within_community_cites_the_fixed_set) :-
    subject_profile(line_per_call_within_community, Profile),
    calling_line_identification_status(Profile, offer_required_free_of_charge, [cite(eu_dir_2002_58_art_8_1), cite(eu_dir_2002_58_art_8_4), cite(eu_dir_2002_58_art_8_5)]).
test(per_call_incoming_is_not_required) :-
    subject_profile(line_per_call_incoming_near_miss, Profile),
    calling_line_identification_status(Profile, not_required, [cite(eu_dir_2002_58_art_8_1), cite(eu_dir_2002_58_art_8_2), cite(eu_dir_2002_58_art_8_3), cite(eu_dir_2002_58_art_8_4), cite(eu_dir_2002_58_art_8_5), cite(eu_dir_2002_58_art_8_6)]).
test(per_call_near_miss_flips_the_verdict) :-
    eprivacy_subscriber_features_assess(line_per_call_within_community, eprivacy_subscriber_features_verdict(eligible, _)),
    eprivacy_subscriber_features_assess(line_per_call_incoming_near_miss, eprivacy_subscriber_features_verdict(ineligible, _)).
test(incoming_prevention_is_free_for_reasonable_use) :-
    subject_profile(line_incoming_prevention_incoming, Profile),
    calling_line_identification_status(Profile, offer_required_free_for_reasonable_use, [cite(eu_dir_2002_58_art_8_2), cite(eu_dir_2002_58_art_8_5)]).
test(anonymous_rejection_is_offer_required) :-
    subject_profile(line_anonymous_rejection, Profile),
    calling_line_identification_status(Profile, offer_required, [cite(eu_dir_2002_58_art_8_3), cite(eu_dir_2002_58_art_8_5)]).
test(anonymous_rejection_after_call_is_not_required) :-
    subject_profile(line_anonymous_rejection_after_call_near_miss, Profile),
    calling_line_identification_status(Profile, not_required, _).
test(public_information_cites_article_8_6) :-
    subject_profile(line_public_information, Profile),
    calling_line_identification_status(Profile, public_information_required, [cite(eu_dir_2002_58_art_8_6)]).
test(missing_route_names_only_the_route) :-
    subject_profile(status_missing_route, Profile),
    findall(Result - Citations, calling_line_identification_status(Profile, Result, Citations), Answers),
    Answers == [indeterminate([call_route]) - []].
test(tracing_override_is_allowed) :-
    subject_profile(override_tracing_allowed, Profile),
    line_identification_override_status(Profile, override_allowed, [cite(eu_dir_2002_58_art_10), cite(eu_dir_2002_58_art_10_a), cite(eu_dir_2002_58_art_10_b)]).
test(not_temporary_tracing_is_not_allowed) :-
    subject_profile(override_tracing_not_temporary_near_miss, Profile),
    line_identification_override_status(Profile, override_not_allowed, _).
test(emergency_override_of_location_data_is_allowed) :-
    subject_profile(override_emergency_allowed, Profile),
    line_identification_override_status(Profile, override_allowed, _).
test(emergency_near_miss_flips_the_verdict) :-
    eprivacy_subscriber_features_assess(override_emergency_allowed, eprivacy_subscriber_features_verdict(eligible, _)),
    eprivacy_subscriber_features_assess(override_emergency_not_per_line_near_miss, eprivacy_subscriber_features_verdict(ineligible, _)).
test(forwarding_by_third_party_requires_stop) :-
    subject_profile(forwarding_by_third_party, Profile),
    automatic_call_forwarding_status(Profile, stop_possibility_required_free_of_charge, [cite(eu_dir_2002_58_art_11)]).
test(forwarding_not_by_third_party_is_not_applicable) :-
    subject_profile(forwarding_not_by_third_party_near_miss, Profile),
    automatic_call_forwarding_status(Profile, not_applicable, [cite(eu_dir_2002_58_art_11)]).
test(directory_inclusion_is_permitted) :-
    subject_profile(directory_inclusion_permitted, Profile),
    directory_inclusion_status(Profile, inclusion_permitted, [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2), cite(eu_dir_2002_58_art_12_3)]).
test(directory_inclusion_not_chosen_is_not_permitted) :-
    subject_profile(directory_inclusion_not_chosen_near_miss, Profile),
    directory_inclusion_status(Profile, inclusion_not_permitted, [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2)]).
test(other_purpose_without_consent_is_left_to_national_law) :-
    subject_profile(directory_other_purpose_without_consent_near_miss, Profile),
    directory_inclusion_status(Profile, national_law_decides, [cite(eu_dir_2002_58_art_12_3), cite(eu_dir_2002_58_art_12_4)]).
test(legal_person_charge_cites_article_12_4_alone) :-
    subject_profile(directory_legal_person, Profile),
    directory_charge_status(Profile, national_law_decides, [cite(eu_dir_2002_58_art_12_4)]).
test(withdrawal_is_free_of_charge) :-
    subject_profile(directory_charge_withdrawal, Profile),
    directory_charge_status(Profile, free_of_charge_required, [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2)]).
test(inclusion_charge_is_not_regulated) :-
    subject_profile(directory_charge_inclusion_near_miss, Profile),
    directory_charge_status(Profile, charge_not_regulated, [cite(eu_dir_2002_58_art_12_2)]).
test(unsure_subscriber_is_referred_with_its_pairs) :-
    subject_profile(status_unsure_subscriber, Profile),
    findall(Result - Citations, non_itemised_billing_status(Profile, Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(subscriber_of_publicly_available_service, cite(eu_dir_2002_58_art_7_1)), [inputs_relied_on([subscriber_of_publicly_available_service - unsure])]) - []].
test(unsure_subscriber_forwarding_asks_for_the_missing_key_first) :-
    subject_profile(status_unsure_subscriber, Profile),
    automatic_call_forwarding_status(Profile, indeterminate([automatic_forwarding_by_third_party_to_subscriber_terminal]), []).
test(input_problem_comes_first_in_every_query) :-
    subject_profile(status_input_problem, Profile),
    findall(Result, (member(Query, [non_itemised_billing_status, calling_line_identification_status, line_identification_override_status, automatic_call_forwarding_status, directory_inclusion_status, directory_charge_status]), call(Query, Profile, Result, [])), Results),
    length(Results, 6),
    sort(Results, [input_problems([wrong_type(subscriber_of_publicly_available_service)])]).
test(input_problem_is_rejected_input) :-
    eprivacy_subscriber_features_assess(status_input_problem, eprivacy_subscriber_features_verdict(rejected_input, [])).
test(provenance_constructor_accepts_a_citation_list) :-
    provenance(limb_a_2, [cite(eu_dir_2002_58_art_7_1)]).
test(provenance_constructor_accepts_an_empty_citation_list) :-
    provenance(limb_b_1, []).
test(fixture_profiles_with_good_values_have_no_problems) :-
    subject_profile(directory_other_purpose_with_consent, Profile),
    eprivacy_subscriber_features_input_problems(Profile, []).
test(duplicate_key_is_never_also_wrong_type) :-
    eprivacy_subscriber_features_input_problems([attribute(call_route, nowhere), attribute(call_route, within_community)], Problems),
    Problems == [duplicate_key(call_route)].
test(unsure_on_a_boolean_is_wrong_type) :-
    eprivacy_subscriber_features_input_problems([attribute(directory_additional_consent_given, unsure)], Problems),
    Problems == [wrong_type(directory_additional_consent_given)].
test(attested_value_is_wrong_type) :-
    eprivacy_subscriber_features_input_problems([attribute(public_directory_of_subscribers, attested(true))], Problems),
    Problems == [wrong_type(public_directory_of_subscribers)].
test(unknown_keys_follow_contract_problems_in_first_occurrence_order) :-
    eprivacy_subscriber_features_input_problems([attribute(colour, blue), attribute(override_ground, unsure), attribute(size, large), attribute(colour, red)], Problems),
    Problems == [wrong_type(override_ground), unknown_key(colour), unknown_key(size)].
test(non_list_profile_is_wrong_type_profile) :-
    eprivacy_subscriber_features_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(non_attribute_element_is_wrong_type_profile) :-
    eprivacy_subscriber_features_input_problems([attribute(call_route, within_community), call_route], Problems),
    Problems == [wrong_type(profile)].
test(checklist_has_six_cited_items) :-
    subject_profile(line_public_information, Profile),
    eprivacy_subscriber_features_checklist(Profile, ChecklistItems),
    length(ChecklistItems, 6),
    member(item(calling_line_identification_status, met, [cite(eu_dir_2002_58_art_8_6)]), ChecklistItems).
test(checklist_is_non_empty_and_resolvable_for_every_good_subject) :-
    findall(Subject, (eprivacy_subscriber_features_subject(Subject), subject_profile(Subject, Profile), eprivacy_subscriber_features_input_problems(Profile, []), eprivacy_subscriber_features_decision_resolvable(Profile), eprivacy_subscriber_features_checklist(Profile, [_FirstItem|_OtherItems])), Resolved),
    length(Resolved, 32).
test(status_projects_the_verdict) :-
    subject_profile(override_other_ground, Profile),
    eprivacy_subscriber_features_status(Profile, ineligible),
    decide_eprivacy_subscriber_features(Profile, eprivacy_subscriber_features_verdict(ineligible, [_|_])).
test(what_if_route_flips_a_near_miss_to_eligible) :-
    subject_profile(line_connected_prevention_outside_near_miss, Profile),
    eprivacy_subscriber_features_what_if(Profile, call_route, incoming_from_third_country, Status),
    Status == eligible.
test(what_if_route_outside_stays_ineligible) :-
    subject_profile(line_connected_prevention_outside_near_miss, Profile),
    eprivacy_subscriber_features_what_if(Profile, call_route, outside_community, Status),
    Status == ineligible.
test(profile_keys_are_the_twenty_five_contract_keys) :-
    eprivacy_subscriber_features_profile_keys(KeyNames),
    length(KeyNames, 25).

test(billing_non_subscriber_has_no_right, fail) :-
    subject_profile(billing_non_subscriber, Profile),
    non_itemised_billing_status(Profile, non_itemised_bills_right, _).
test(billing_non_subscriber_is_not_eligible, fail) :-
    eprivacy_subscriber_features_assess(billing_non_subscriber, eprivacy_subscriber_features_verdict(eligible, _)).
test(per_call_incoming_is_not_offered, fail) :-
    subject_profile(line_per_call_incoming_near_miss, Profile),
    calling_line_identification_status(Profile, offer_required_free_of_charge, _).
test(anonymous_rejection_after_call_is_not_offered, fail) :-
    subject_profile(line_anonymous_rejection_after_call_near_miss, Profile),
    calling_line_identification_status(Profile, offer_required, _).
test(not_temporary_tracing_is_not_override_allowed, fail) :-
    subject_profile(override_tracing_not_temporary_near_miss, Profile),
    line_identification_override_status(Profile, override_allowed, _).
test(forwarding_not_by_third_party_requires_no_stop, fail) :-
    subject_profile(forwarding_not_by_third_party_near_miss, Profile),
    automatic_call_forwarding_status(Profile, stop_possibility_required_free_of_charge, _).
test(directory_inclusion_not_chosen_is_not_inclusion_permitted, fail) :-
    subject_profile(directory_inclusion_not_chosen_near_miss, Profile),
    directory_inclusion_status(Profile, inclusion_permitted, _).
test(inclusion_charge_is_not_free_of_charge_required, fail) :-
    subject_profile(directory_charge_inclusion_near_miss, Profile),
    directory_charge_status(Profile, free_of_charge_required, _).
test(provenance_constructor_rejects_a_bare_citation, fail) :-
    provenance(limb_a_2, cite(eu_dir_2002_58_art_7_1)).

cp_test_names([every_expected_query_result_holds_exactly_once, every_expected_verdict_status_holds_exactly_once, every_subject_has_an_expected_status, every_status_is_in_the_vocabulary, billing_subscriber_has_the_right, billing_non_subscriber_is_not_applicable, billing_non_subscriber_is_ineligible, per_call_within_community_cites_the_fixed_set, per_call_incoming_is_not_required, per_call_near_miss_flips_the_verdict, incoming_prevention_is_free_for_reasonable_use, anonymous_rejection_is_offer_required, anonymous_rejection_after_call_is_not_required, public_information_cites_article_8_6, missing_route_names_only_the_route, tracing_override_is_allowed, not_temporary_tracing_is_not_allowed, emergency_override_of_location_data_is_allowed, emergency_near_miss_flips_the_verdict, forwarding_by_third_party_requires_stop, forwarding_not_by_third_party_is_not_applicable, directory_inclusion_is_permitted, directory_inclusion_not_chosen_is_not_permitted, other_purpose_without_consent_is_left_to_national_law, legal_person_charge_cites_article_12_4_alone, withdrawal_is_free_of_charge, inclusion_charge_is_not_regulated, unsure_subscriber_is_referred_with_its_pairs, unsure_subscriber_forwarding_asks_for_the_missing_key_first, input_problem_comes_first_in_every_query, input_problem_is_rejected_input, provenance_constructor_accepts_a_citation_list, provenance_constructor_accepts_an_empty_citation_list, fixture_profiles_with_good_values_have_no_problems, duplicate_key_is_never_also_wrong_type, unsure_on_a_boolean_is_wrong_type, attested_value_is_wrong_type, unknown_keys_follow_contract_problems_in_first_occurrence_order, non_list_profile_is_wrong_type_profile, non_attribute_element_is_wrong_type_profile, checklist_has_six_cited_items, checklist_is_non_empty_and_resolvable_for_every_good_subject, status_projects_the_verdict, what_if_route_flips_a_near_miss_to_eligible, what_if_route_outside_stays_ineligible, profile_keys_are_the_twenty_five_contract_keys]).
cp_test_fail_names([billing_non_subscriber_has_no_right, billing_non_subscriber_is_not_eligible, per_call_incoming_is_not_offered, anonymous_rejection_after_call_is_not_offered, not_temporary_tracing_is_not_override_allowed, forwarding_not_by_third_party_requires_no_stop, directory_inclusion_not_chosen_is_not_inclusion_permitted, inclusion_charge_is_not_free_of_charge_required, provenance_constructor_rejects_a_bare_citation]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
