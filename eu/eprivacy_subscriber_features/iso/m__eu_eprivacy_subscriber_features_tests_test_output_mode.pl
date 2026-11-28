% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_subscriber_features_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_eprivacy_subscriber_features_eprivacy_subscriber_features, [decide_eprivacy_subscriber_features/2, eprivacy_subscriber_features_status/2, non_itemised_billing_status/3, calling_line_identification_status/3, line_identification_override_status/3, automatic_call_forwarding_status/3, directory_inclusion_status/3, directory_charge_status/3]).
:- use_module(m__eu_eprivacy_subscriber_features_fixtures, [eprivacy_subscriber_features_profile_for/2]).

all_article_8_citations([cite(eu_dir_2002_58_art_8_1), cite(eu_dir_2002_58_art_8_2), cite(eu_dir_2002_58_art_8_3), cite(eu_dir_2002_58_art_8_4), cite(eu_dir_2002_58_art_8_5), cite(eu_dir_2002_58_art_8_6)]).

free_of_charge_citations([cite(eu_dir_2002_58_art_8_1), cite(eu_dir_2002_58_art_8_4), cite(eu_dir_2002_58_art_8_5)]).

article_10_citations([cite(eu_dir_2002_58_art_10), cite(eu_dir_2002_58_art_10_a), cite(eu_dir_2002_58_art_10_b)]).

billing_answers(Subject, Answers) :-
    eprivacy_subscriber_features_profile_for(Subject, Profile),
    findall(Result - Citations, non_itemised_billing_status(Profile, Result, Citations), Answers).

line_answers(Subject, Answers) :-
    eprivacy_subscriber_features_profile_for(Subject, Profile),
    findall(Result - Citations, calling_line_identification_status(Profile, Result, Citations), Answers).

override_answers(Subject, Answers) :-
    eprivacy_subscriber_features_profile_for(Subject, Profile),
    findall(Result - Citations, line_identification_override_status(Profile, Result, Citations), Answers).

forwarding_answers(Subject, Answers) :-
    eprivacy_subscriber_features_profile_for(Subject, Profile),
    findall(Result - Citations, automatic_call_forwarding_status(Profile, Result, Citations), Answers).

inclusion_answers(Subject, Answers) :-
    eprivacy_subscriber_features_profile_for(Subject, Profile),
    findall(Result - Citations, directory_inclusion_status(Profile, Result, Citations), Answers).

charge_answers(Subject, Answers) :-
    eprivacy_subscriber_features_profile_for(Subject, Profile),
    findall(Result - Citations, directory_charge_status(Profile, Result, Citations), Answers).

test(the_baseline_profile_yields_exactly_one_status) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    findall(Status, eprivacy_subscriber_features_status(Profile, Status), Statuses),
    Statuses == [eligible].
test(the_verdict_carries_a_citation) :-
    eprivacy_subscriber_features_profile_for(billing_subscriber, Profile),
    decide_eprivacy_subscriber_features(Profile, eprivacy_subscriber_features_verdict(eligible, [_FirstCitation|_OtherCitations])).
test(the_rejected_verdict_carries_no_citation) :-
    eprivacy_subscriber_features_profile_for(status_input_problem, Profile),
    findall(Verdict, decide_eprivacy_subscriber_features(Profile, Verdict), Verdicts),
    Verdicts == [eprivacy_subscriber_features_verdict(rejected_input, [])].
test(billing_subscriber_answer) :-
    billing_answers(billing_subscriber, Answers),
    Answers == [non_itemised_bills_right - [cite(eu_dir_2002_58_art_7_1)]].
test(billing_non_subscriber_answer) :-
    billing_answers(billing_non_subscriber, Answers),
    Answers == [not_applicable - [cite(eu_dir_2002_58_art_7_1)]].
test(billing_unsure_answer_refers) :-
    billing_answers(status_unsure_subscriber, Answers),
    Answers == [needs_legal_review(open_textured(subscriber_of_publicly_available_service, cite(eu_dir_2002_58_art_7_1)), [inputs_relied_on([subscriber_of_publicly_available_service - unsure])]) - []].
test(per_call_within_community_answer) :-
    free_of_charge_citations(Citations),
    line_answers(line_per_call_within_community, Answers),
    Answers == [offer_required_free_of_charge - Citations].
test(per_call_incoming_answer) :-
    all_article_8_citations(Citations),
    line_answers(line_per_call_incoming_near_miss, Answers),
    Answers == [not_required - Citations].
test(per_line_outgoing_answer) :-
    free_of_charge_citations(Citations),
    line_answers(line_per_line_outgoing, Answers),
    Answers == [offer_required_free_of_charge - Citations].
test(per_line_not_offered_answer) :-
    all_article_8_citations(Citations),
    line_answers(line_per_line_not_offered_near_miss, Answers),
    Answers == [not_required - Citations].
test(incoming_prevention_answer) :-
    line_answers(line_incoming_prevention_incoming, Answers),
    Answers == [offer_required_free_for_reasonable_use - [cite(eu_dir_2002_58_art_8_2), cite(eu_dir_2002_58_art_8_5)]].
test(incoming_prevention_outgoing_answer) :-
    all_article_8_citations(Citations),
    line_answers(line_incoming_prevention_outgoing_near_miss, Answers),
    Answers == [not_required - Citations].
test(anonymous_rejection_answer) :-
    line_answers(line_anonymous_rejection, Answers),
    Answers == [offer_required - [cite(eu_dir_2002_58_art_8_3), cite(eu_dir_2002_58_art_8_5)]].
test(anonymous_rejection_after_call_answer) :-
    all_article_8_citations(Citations),
    line_answers(line_anonymous_rejection_after_call_near_miss, Answers),
    Answers == [not_required - Citations].
test(connected_line_answer) :-
    free_of_charge_citations(Citations),
    line_answers(line_connected_prevention, Answers),
    Answers == [offer_required_free_of_charge - Citations].
test(connected_line_outside_answer) :-
    all_article_8_citations(Citations),
    line_answers(line_connected_prevention_outside_near_miss, Answers),
    Answers == [not_required - Citations].
test(public_information_answer) :-
    line_answers(line_public_information, Answers),
    Answers == [public_information_required - [cite(eu_dir_2002_58_art_8_6)]].
test(public_information_not_offered_answer) :-
    all_article_8_citations(Citations),
    line_answers(line_public_information_not_offered_near_miss, Answers),
    Answers == [not_required - Citations].
test(non_provider_answer) :-
    all_article_8_citations(Citations),
    line_answers(billing_subscriber, Answers),
    Answers == [not_applicable - Citations].
test(missing_route_answer) :-
    line_answers(status_missing_route, Answers),
    Answers == [indeterminate([call_route]) - []].
test(tracing_allowed_answer) :-
    article_10_citations(Citations),
    override_answers(override_tracing_allowed, Answers),
    Answers == [override_allowed - Citations].
test(tracing_not_temporary_answer) :-
    article_10_citations(Citations),
    override_answers(override_tracing_not_temporary_near_miss, Answers),
    Answers == [override_not_allowed - Citations].
test(tracing_location_data_answer) :-
    article_10_citations(Citations),
    override_answers(override_tracing_location_data, Answers),
    Answers == [override_not_allowed - Citations].
test(emergency_allowed_answer) :-
    article_10_citations(Citations),
    override_answers(override_emergency_allowed, Answers),
    Answers == [override_allowed - Citations].
test(emergency_not_per_line_answer) :-
    article_10_citations(Citations),
    override_answers(override_emergency_not_per_line_near_miss, Answers),
    Answers == [override_not_allowed - Citations].
test(other_ground_answer) :-
    article_10_citations(Citations),
    override_answers(override_other_ground, Answers),
    Answers == [override_not_allowed - Citations].
test(unsure_provider_on_tracing_refers_with_pairs) :-
    findall(Result - Citations, line_identification_override_status([attribute(override_provider_of_public_network_or_service, unsure), attribute(override_ground, malicious_or_nuisance_call_tracing), attribute(override_object, calling_line_identification_elimination), attribute(override_subscriber_applied_for_tracing, true), attribute(override_calls_malicious_or_nuisance, true), attribute(override_on_temporary_basis, true)], Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(override_provider_of_public_network_or_service, cite(eu_dir_2002_58_art_10)), [inputs_relied_on([override_provider_of_public_network_or_service - unsure, override_ground - malicious_or_nuisance_call_tracing, override_object - calling_line_identification_elimination, override_subscriber_applied_for_tracing - true, override_calls_malicious_or_nuisance - true, override_on_temporary_basis - true])]) - []].
test(first_unsure_judgement_is_referred) :-
    findall(Result - Citations, line_identification_override_status([attribute(override_provider_of_public_network_or_service, true), attribute(override_ground, malicious_or_nuisance_call_tracing), attribute(override_object, calling_line_identification_elimination), attribute(override_subscriber_applied_for_tracing, true), attribute(override_calls_malicious_or_nuisance, unsure), attribute(override_on_temporary_basis, unsure)], Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(override_calls_malicious_or_nuisance, cite(eu_dir_2002_58_art_10_a)), [inputs_relied_on([override_provider_of_public_network_or_service - true, override_ground - malicious_or_nuisance_call_tracing, override_object - calling_line_identification_elimination, override_subscriber_applied_for_tracing - true, override_calls_malicious_or_nuisance - unsure, override_on_temporary_basis - unsure])]) - []].
test(forwarding_by_third_party_answer) :-
    forwarding_answers(forwarding_by_third_party, Answers),
    Answers == [stop_possibility_required_free_of_charge - [cite(eu_dir_2002_58_art_11)]].
test(forwarding_not_by_third_party_answer) :-
    forwarding_answers(forwarding_not_by_third_party_near_miss, Answers),
    Answers == [not_applicable - [cite(eu_dir_2002_58_art_11)]].
test(forwarding_missing_key_named_before_unsure_judgement) :-
    forwarding_answers(status_unsure_subscriber, Answers),
    Answers == [indeterminate([automatic_forwarding_by_third_party_to_subscriber_terminal]) - []].
test(inclusion_permitted_answer) :-
    inclusion_answers(directory_inclusion_permitted, Answers),
    Answers == [inclusion_permitted - [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2), cite(eu_dir_2002_58_art_12_3)]].
test(inclusion_not_chosen_answer) :-
    inclusion_answers(directory_inclusion_not_chosen_near_miss, Answers),
    Answers == [inclusion_not_permitted - [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2)]].
test(other_purpose_with_consent_answer) :-
    inclusion_answers(directory_other_purpose_with_consent, Answers),
    Answers == [inclusion_permitted - [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2), cite(eu_dir_2002_58_art_12_3)]].
test(other_purpose_without_consent_answer) :-
    inclusion_answers(directory_other_purpose_without_consent_near_miss, Answers),
    Answers == [national_law_decides - [cite(eu_dir_2002_58_art_12_3), cite(eu_dir_2002_58_art_12_4)]].
test(legal_person_inclusion_answer) :-
    inclusion_answers(directory_legal_person, Answers),
    Answers == [national_law_decides - [cite(eu_dir_2002_58_art_12_3), cite(eu_dir_2002_58_art_12_4)]].
test(not_public_directory_answer) :-
    inclusion_answers(directory_not_public, Answers),
    Answers == [not_applicable - [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2)]].
test(unsure_public_directory_refers) :-
    findall(Result - Citations, directory_inclusion_status([attribute(subscriber_of_publicly_available_service, true), attribute(public_directory_of_subscribers, unsure), attribute(directory_subscriber_is_natural_person, true), attribute(directory_subscriber_informed_before_inclusion, true), attribute(directory_subscriber_chose_inclusion_of_these_data, true), attribute(directory_data_relevant_for_directory_purpose, true), attribute(directory_purpose, contact_details_search_by_name)], Result, Citations), Answers),
    Answers == [needs_legal_review(open_textured(public_directory_of_subscribers, cite(eu_dir_2002_58_art_12_1)), [inputs_relied_on([subscriber_of_publicly_available_service - true, public_directory_of_subscribers - unsure, directory_subscriber_is_natural_person - true, directory_subscriber_informed_before_inclusion - true, directory_subscriber_chose_inclusion_of_these_data - true, directory_data_relevant_for_directory_purpose - true, directory_purpose - contact_details_search_by_name])]) - []].
test(inclusion_missing_key_named_before_unsure_judgement) :-
    inclusion_answers(status_unsure_subscriber, Answers),
    Answers == [indeterminate([public_directory_of_subscribers]) - []].
test(withdrawal_charge_answer) :-
    charge_answers(directory_charge_withdrawal, Answers),
    Answers == [free_of_charge_required - [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2)]].
test(inclusion_charge_answer) :-
    charge_answers(directory_charge_inclusion_near_miss, Answers),
    Answers == [charge_not_regulated - [cite(eu_dir_2002_58_art_12_2)]].
test(legal_person_charge_answer) :-
    charge_answers(directory_legal_person, Answers),
    Answers == [national_law_decides - [cite(eu_dir_2002_58_art_12_4)]].
test(charge_asks_for_the_item) :-
    charge_answers(directory_inclusion_permitted, Answers),
    Answers == [indeterminate([directory_item]) - []].

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, the_rejected_verdict_carries_no_citation, billing_subscriber_answer, billing_non_subscriber_answer, billing_unsure_answer_refers, per_call_within_community_answer, per_call_incoming_answer, per_line_outgoing_answer, per_line_not_offered_answer, incoming_prevention_answer, incoming_prevention_outgoing_answer, anonymous_rejection_answer, anonymous_rejection_after_call_answer, connected_line_answer, connected_line_outside_answer, public_information_answer, public_information_not_offered_answer, non_provider_answer, missing_route_answer, tracing_allowed_answer, tracing_not_temporary_answer, tracing_location_data_answer, emergency_allowed_answer, emergency_not_per_line_answer, other_ground_answer, unsure_provider_on_tracing_refers_with_pairs, first_unsure_judgement_is_referred, forwarding_by_third_party_answer, forwarding_not_by_third_party_answer, forwarding_missing_key_named_before_unsure_judgement, inclusion_permitted_answer, inclusion_not_chosen_answer, other_purpose_with_consent_answer, other_purpose_without_consent_answer, legal_person_inclusion_answer, not_public_directory_answer, unsure_public_directory_refers, inclusion_missing_key_named_before_unsure_judgement, withdrawal_charge_answer, inclusion_charge_answer, legal_person_charge_answer, charge_asks_for_the_item]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
