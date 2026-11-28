% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_subscriber_features_eprivacy_subscriber_features, [decide_eprivacy_subscriber_features/2, eprivacy_subscriber_features_status/2, eprivacy_subscriber_features_checklist/2, eprivacy_subscriber_features_decision_resolvable/1, eprivacy_subscriber_features_status_values/1, non_itemised_billing_status/3, calling_line_identification_status/3, line_identification_override_status/3, automatic_call_forwarding_status/3, directory_inclusion_status/3, directory_charge_status/3, input_problems/1, wrong_type/1, duplicate_key/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_eprivacy_subscriber_features_kernel, [eprivacy_subscriber_features_input_problems/2]).
:- use_module(m__eu_eprivacy_subscriber_features_citations, [implements/1]).
:- use_module(formalize_lib, [profile_get/3, member_matching/2, not_member/2]).

eprivacy_subscriber_features_status_values([eligible, ineligible, indeterminate, rejected_input]).

input_problems(Problems) :-
    clausal_is_list(Problems).

wrong_type(KeyName) :-
    atom(KeyName).

duplicate_key(KeyName) :-
    atom(KeyName).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

needs_legal_review(Reason, Context) :-
    compound(Reason),
    clausal_is_list(Context).

open_textured(KeyName, Citation) :-
    atom(KeyName),
    compound(Citation).

inputs_relied_on(KeyValuePairs) :-
    clausal_is_list(KeyValuePairs).

provenance(_Clause, Citations) :-
    clausal_is_list(Citations).

query_keys(non_itemised_billing_status, [subscriber_of_publicly_available_service]).
query_keys(calling_line_identification_status, [line_identification_provider_of_publicly_available_service, line_identification_facility, calling_line_identification_presentation_offered, connected_line_identification_presentation_offered, call_route, calling_line_identification_presented_before_call_established]).
query_keys(line_identification_override_status, [override_provider_of_public_network_or_service, override_ground, override_object, override_subscriber_applied_for_tracing, override_calls_malicious_or_nuisance, override_on_temporary_basis, override_organisation_recognised_for_emergency_calls, override_for_responding_to_emergency_calls, override_on_per_line_basis]).
query_keys(automatic_call_forwarding_status, [subscriber_of_publicly_available_service, automatic_forwarding_by_third_party_to_subscriber_terminal]).
query_keys(directory_inclusion_status, [subscriber_of_publicly_available_service, public_directory_of_subscribers, directory_subscriber_is_natural_person, directory_subscriber_informed_before_inclusion, directory_subscriber_chose_inclusion_of_these_data, directory_data_relevant_for_directory_purpose, directory_purpose, directory_additional_consent_given]).
query_keys(directory_charge_status, [subscriber_of_publicly_available_service, public_directory_of_subscribers, directory_subscriber_is_natural_person, directory_item]).

key_domain(subscriber_of_publicly_available_service, [true, false]).
key_domain(line_identification_provider_of_publicly_available_service, [true, false]).
key_domain(line_identification_facility, [per_call_prevention_by_calling_user, per_line_prevention_by_calling_subscriber, incoming_prevention_by_called_subscriber, anonymous_call_rejection, connected_line_prevention, public_information]).
key_domain(calling_line_identification_presentation_offered, [true, false]).
key_domain(connected_line_identification_presentation_offered, [true, false]).
key_domain(call_route, [within_community, outgoing_to_third_country, incoming_from_third_country, outside_community]).
key_domain(calling_line_identification_presented_before_call_established, [true, false]).
key_domain(override_provider_of_public_network_or_service, [true, false]).
key_domain(override_ground, [malicious_or_nuisance_call_tracing, emergency_call_response, other_ground]).
key_domain(override_object, [calling_line_identification_elimination, location_data_consent_denial_or_absence]).
key_domain(override_subscriber_applied_for_tracing, [true, false]).
key_domain(override_calls_malicious_or_nuisance, [true, false]).
key_domain(override_on_temporary_basis, [true, false]).
key_domain(override_organisation_recognised_for_emergency_calls, [true, false]).
key_domain(override_for_responding_to_emergency_calls, [true, false]).
key_domain(override_on_per_line_basis, [true, false]).
key_domain(automatic_forwarding_by_third_party_to_subscriber_terminal, [true, false]).
key_domain(public_directory_of_subscribers, [true, false]).
key_domain(directory_subscriber_is_natural_person, [true, false]).
key_domain(directory_subscriber_informed_before_inclusion, [true, false]).
key_domain(directory_subscriber_chose_inclusion_of_these_data, [true, false]).
key_domain(directory_data_relevant_for_directory_purpose, [true, false]).
key_domain(directory_purpose, [contact_details_search_by_name, other_purpose]).
key_domain(directory_additional_consent_given, [true, false]).
key_domain(directory_item, [information_before_inclusion, non_inclusion, verification, correction, withdrawal, inclusion]).

result_citations(non_itemised_billing_status, not_applicable, [cite(eu_dir_2002_58_art_7_1)]).
result_citations(non_itemised_billing_status, non_itemised_bills_right, [cite(eu_dir_2002_58_art_7_1)]).
result_citations(calling_line_identification_status, not_applicable, [cite(eu_dir_2002_58_art_8_1), cite(eu_dir_2002_58_art_8_2), cite(eu_dir_2002_58_art_8_3), cite(eu_dir_2002_58_art_8_4), cite(eu_dir_2002_58_art_8_5), cite(eu_dir_2002_58_art_8_6)]).
result_citations(calling_line_identification_status, not_required, [cite(eu_dir_2002_58_art_8_1), cite(eu_dir_2002_58_art_8_2), cite(eu_dir_2002_58_art_8_3), cite(eu_dir_2002_58_art_8_4), cite(eu_dir_2002_58_art_8_5), cite(eu_dir_2002_58_art_8_6)]).
result_citations(calling_line_identification_status, public_information_required, [cite(eu_dir_2002_58_art_8_6)]).
result_citations(calling_line_identification_status, offer_required_free_of_charge, [cite(eu_dir_2002_58_art_8_1), cite(eu_dir_2002_58_art_8_4), cite(eu_dir_2002_58_art_8_5)]).
result_citations(calling_line_identification_status, offer_required_free_for_reasonable_use, [cite(eu_dir_2002_58_art_8_2), cite(eu_dir_2002_58_art_8_5)]).
result_citations(calling_line_identification_status, offer_required, [cite(eu_dir_2002_58_art_8_3), cite(eu_dir_2002_58_art_8_5)]).
result_citations(line_identification_override_status, not_applicable, [cite(eu_dir_2002_58_art_10), cite(eu_dir_2002_58_art_10_a), cite(eu_dir_2002_58_art_10_b)]).
result_citations(line_identification_override_status, override_allowed, [cite(eu_dir_2002_58_art_10), cite(eu_dir_2002_58_art_10_a), cite(eu_dir_2002_58_art_10_b)]).
result_citations(line_identification_override_status, override_not_allowed, [cite(eu_dir_2002_58_art_10), cite(eu_dir_2002_58_art_10_a), cite(eu_dir_2002_58_art_10_b)]).
result_citations(automatic_call_forwarding_status, not_applicable, [cite(eu_dir_2002_58_art_11)]).
result_citations(automatic_call_forwarding_status, stop_possibility_required_free_of_charge, [cite(eu_dir_2002_58_art_11)]).
result_citations(directory_inclusion_status, not_applicable, [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2)]).
result_citations(directory_inclusion_status, national_law_decides, [cite(eu_dir_2002_58_art_12_3), cite(eu_dir_2002_58_art_12_4)]).
result_citations(directory_inclusion_status, inclusion_not_permitted, [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2)]).
result_citations(directory_inclusion_status, inclusion_permitted, [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2), cite(eu_dir_2002_58_art_12_3)]).
result_citations(directory_charge_status, not_applicable, [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2)]).
result_citations(directory_charge_status, national_law_decides, [cite(eu_dir_2002_58_art_12_4)]).
result_citations(directory_charge_status, charge_not_regulated, [cite(eu_dir_2002_58_art_12_2)]).
result_citations(directory_charge_status, free_of_charge_required, [cite(eu_dir_2002_58_art_12_1), cite(eu_dir_2002_58_art_12_2)]).

referral_citation(non_itemised_billing_status, subscriber_of_publicly_available_service, cite(eu_dir_2002_58_art_7_1)).
referral_citation(calling_line_identification_status, line_identification_provider_of_publicly_available_service, cite(eu_dir_2002_58_art_8_1)).
referral_citation(line_identification_override_status, override_provider_of_public_network_or_service, cite(eu_dir_2002_58_art_10)).
referral_citation(line_identification_override_status, override_calls_malicious_or_nuisance, cite(eu_dir_2002_58_art_10_a)).
referral_citation(line_identification_override_status, override_on_temporary_basis, cite(eu_dir_2002_58_art_10_a)).
referral_citation(line_identification_override_status, override_for_responding_to_emergency_calls, cite(eu_dir_2002_58_art_10_b)).
referral_citation(automatic_call_forwarding_status, subscriber_of_publicly_available_service, cite(eu_dir_2002_58_art_11)).
referral_citation(automatic_call_forwarding_status, automatic_forwarding_by_third_party_to_subscriber_terminal, cite(eu_dir_2002_58_art_11)).
referral_citation(directory_inclusion_status, subscriber_of_publicly_available_service, cite(eu_dir_2002_58_art_12_1)).
referral_citation(directory_inclusion_status, public_directory_of_subscribers, cite(eu_dir_2002_58_art_12_1)).
referral_citation(directory_inclusion_status, directory_subscriber_informed_before_inclusion, cite(eu_dir_2002_58_art_12_1)).
referral_citation(directory_inclusion_status, directory_data_relevant_for_directory_purpose, cite(eu_dir_2002_58_art_12_2)).
referral_citation(directory_charge_status, subscriber_of_publicly_available_service, cite(eu_dir_2002_58_art_12_1)).
referral_citation(directory_charge_status, public_directory_of_subscribers, cite(eu_dir_2002_58_art_12_1)).

route_reach(paragraph_one, within_community, reached, cite(eu_dir_2002_58_art_8_5)).
route_reach(paragraph_one, outgoing_to_third_country, reached, cite(eu_dir_2002_58_art_8_5)).
route_reach(paragraph_one, incoming_from_third_country, not_reached, cite(eu_dir_2002_58_art_8_5)).
route_reach(paragraph_one, outside_community, not_reached, cite(eu_dir_2002_58_art_8_5)).
route_reach(paragraphs_two_to_four, within_community, reached, cite(eu_dir_2002_58_art_8_5)).
route_reach(paragraphs_two_to_four, outgoing_to_third_country, not_reached, cite(eu_dir_2002_58_art_8_5)).
route_reach(paragraphs_two_to_four, incoming_from_third_country, reached, cite(eu_dir_2002_58_art_8_5)).
route_reach(paragraphs_two_to_four, outside_community, not_reached, cite(eu_dir_2002_58_art_8_5)).

directory_item_charge(information_before_inclusion, free_of_charge_required, cite(eu_dir_2002_58_art_12_1)).
directory_item_charge(non_inclusion, free_of_charge_required, cite(eu_dir_2002_58_art_12_2)).
directory_item_charge(verification, free_of_charge_required, cite(eu_dir_2002_58_art_12_2)).
directory_item_charge(correction, free_of_charge_required, cite(eu_dir_2002_58_art_12_2)).
directory_item_charge(withdrawal, free_of_charge_required, cite(eu_dir_2002_58_art_12_2)).
directory_item_charge(inclusion, charge_not_regulated, cite(eu_dir_2002_58_art_12_2)).

override_object_tracing_truth(calling_line_identification_elimination, true, cite(eu_dir_2002_58_art_10_a)).
override_object_tracing_truth(location_data_consent_denial_or_absence, false, cite(eu_dir_2002_58_art_10_a)).

both_true(true, Truth, Truth).
both_true(false, _, false).

assignment_value(Assignment, KeyName, Value) :-
    member(KeyName - Value, Assignment).

outcome(non_itemised_billing_status, Assignment, not_applicable) :-
    implements(eu_dir_2002_58_art_7_1),
    assignment_value(Assignment, subscriber_of_publicly_available_service, false).
outcome(non_itemised_billing_status, Assignment, non_itemised_bills_right) :-
    implements(eu_dir_2002_58_art_7_1),
    assignment_value(Assignment, subscriber_of_publicly_available_service, true).
outcome(calling_line_identification_status, Assignment, not_applicable) :-
    implements(eu_dir_2002_58_art_8_1),
    assignment_value(Assignment, line_identification_provider_of_publicly_available_service, false).
outcome(calling_line_identification_status, Assignment, Result) :-
    implements(eu_dir_2002_58_art_8_1),
    assignment_value(Assignment, line_identification_provider_of_publicly_available_service, true),
    assignment_value(Assignment, line_identification_facility, Facility),
    facility_result(Facility, Assignment, Result).
outcome(line_identification_override_status, Assignment, not_applicable) :-
    implements(eu_dir_2002_58_art_10),
    assignment_value(Assignment, override_provider_of_public_network_or_service, false).
outcome(line_identification_override_status, Assignment, Result) :-
    implements(eu_dir_2002_58_art_10),
    assignment_value(Assignment, override_provider_of_public_network_or_service, true),
    assignment_value(Assignment, override_ground, Ground),
    override_ground_result(Ground, Assignment, Result).
outcome(automatic_call_forwarding_status, Assignment, Result) :-
    implements(eu_dir_2002_58_art_11),
    assignment_value(Assignment, subscriber_of_publicly_available_service, Subscriber),
    assignment_value(Assignment, automatic_forwarding_by_third_party_to_subscriber_terminal, Forwarding),
    both_true(Subscriber, Forwarding, Applies),
    forwarding_result(Applies, Result).
outcome(directory_inclusion_status, Assignment, not_applicable) :-
    implements(eu_dir_2002_58_art_12_1),
    directory_scope(Assignment, false).
outcome(directory_inclusion_status, Assignment, Result) :-
    implements(eu_dir_2002_58_art_12_4),
    directory_scope(Assignment, true),
    assignment_value(Assignment, directory_subscriber_is_natural_person, NaturalPerson),
    inclusion_for_subscriber(NaturalPerson, Assignment, Result).
outcome(directory_charge_status, Assignment, not_applicable) :-
    implements(eu_dir_2002_58_art_12_1),
    directory_scope(Assignment, false).
outcome(directory_charge_status, Assignment, Result) :-
    implements(eu_dir_2002_58_art_12_4),
    directory_scope(Assignment, true),
    assignment_value(Assignment, directory_subscriber_is_natural_person, NaturalPerson),
    charge_for_subscriber(NaturalPerson, Assignment, Result).

facility_result(public_information, Assignment, Result) :-
    implements(eu_dir_2002_58_art_8_6),
    assignment_value(Assignment, calling_line_identification_presentation_offered, CallingOffered),
    assignment_value(Assignment, connected_line_identification_presentation_offered, ConnectedOffered),
    public_information_result(CallingOffered, ConnectedOffered, Result).
facility_result(per_call_prevention_by_calling_user, Assignment, Result) :-
    implements(eu_dir_2002_58_art_8_1),
    implements(eu_dir_2002_58_art_2_a),
    calling_party_prevention(Assignment, Result).
facility_result(per_line_prevention_by_calling_subscriber, Assignment, Result) :-
    implements(eu_dir_2002_58_art_8_1),
    calling_party_prevention(Assignment, Result).
facility_result(incoming_prevention_by_called_subscriber, Assignment, Result) :-
    implements(eu_dir_2002_58_art_8_2),
    assignment_value(Assignment, calling_line_identification_presentation_offered, CallingOffered),
    assignment_value(Assignment, call_route, CallRoute),
    call_route_reach(paragraphs_two_to_four, CallRoute, Reach),
    presentation_duty(CallingOffered, Reach, offer_required_free_for_reasonable_use, Result).
facility_result(anonymous_call_rejection, Assignment, Result) :-
    implements(eu_dir_2002_58_art_8_3),
    assignment_value(Assignment, calling_line_identification_presentation_offered, CallingOffered),
    assignment_value(Assignment, calling_line_identification_presented_before_call_established, PresentedBefore),
    both_true(CallingOffered, PresentedBefore, DutyTrigger),
    assignment_value(Assignment, call_route, CallRoute),
    call_route_reach(paragraphs_two_to_four, CallRoute, Reach),
    presentation_duty(DutyTrigger, Reach, offer_required, Result).
facility_result(connected_line_prevention, Assignment, Result) :-
    implements(eu_dir_2002_58_art_8_4),
    assignment_value(Assignment, connected_line_identification_presentation_offered, ConnectedOffered),
    assignment_value(Assignment, call_route, CallRoute),
    call_route_reach(paragraphs_two_to_four, CallRoute, Reach),
    presentation_duty(ConnectedOffered, Reach, offer_required_free_of_charge, Result).

public_information_result(true, _, public_information_required) :-
    implements(eu_dir_2002_58_art_8_6).
public_information_result(false, true, public_information_required) :-
    implements(eu_dir_2002_58_art_8_6).
public_information_result(false, false, not_required) :-
    implements(eu_dir_2002_58_art_8_6).

calling_party_prevention(Assignment, Result) :-
    implements(eu_dir_2002_58_art_8_1),
    assignment_value(Assignment, calling_line_identification_presentation_offered, CallingOffered),
    assignment_value(Assignment, call_route, CallRoute),
    call_route_reach(paragraph_one, CallRoute, Reach),
    presentation_duty(CallingOffered, Reach, offer_required_free_of_charge, Result).

call_route_reach(Paragraphs, CallRoute, Reach) :-
    implements(eu_dir_2002_58_art_8_5),
    route_reach(Paragraphs, CallRoute, Reach, cite(eu_dir_2002_58_art_8_5)).

presentation_duty(false, _, _, not_required) :-
    implements(eu_dir_2002_58_art_8_5).
presentation_duty(true, not_reached, _, not_required) :-
    implements(eu_dir_2002_58_art_8_5).
presentation_duty(true, reached, Offer, Offer) :-
    implements(eu_dir_2002_58_art_8_5).

override_ground_result(malicious_or_nuisance_call_tracing, Assignment, Result) :-
    implements(eu_dir_2002_58_art_10_a),
    implements(eu_dir_2002_58_art_2_c),
    assignment_value(Assignment, override_object, OverrideObject),
    override_object_tracing_truth(OverrideObject, ObjectReached, cite(eu_dir_2002_58_art_10_a)),
    assignment_value(Assignment, override_subscriber_applied_for_tracing, Applied),
    assignment_value(Assignment, override_calls_malicious_or_nuisance, Malicious),
    assignment_value(Assignment, override_on_temporary_basis, Temporary),
    both_true(ObjectReached, Applied, FirstPair),
    both_true(FirstPair, Malicious, FirstThree),
    both_true(FirstThree, Temporary, Conditions),
    override_result(Conditions, Result).
override_ground_result(emergency_call_response, Assignment, Result) :-
    implements(eu_dir_2002_58_art_10_b),
    implements(eu_dir_2002_58_art_2_c),
    implements(eu_dir_2002_58_art_2_f),
    assignment_value(Assignment, override_organisation_recognised_for_emergency_calls, Recognised),
    assignment_value(Assignment, override_for_responding_to_emergency_calls, Responding),
    assignment_value(Assignment, override_on_per_line_basis, PerLine),
    both_true(Recognised, Responding, FirstPair),
    both_true(FirstPair, PerLine, Conditions),
    override_result(Conditions, Result).
override_ground_result(other_ground, _, override_not_allowed) :-
    implements(eu_dir_2002_58_art_10).

override_result(true, override_allowed) :-
    implements(eu_dir_2002_58_art_10).
override_result(false, override_not_allowed) :-
    implements(eu_dir_2002_58_art_10).

forwarding_result(true, stop_possibility_required_free_of_charge) :-
    implements(eu_dir_2002_58_art_11).
forwarding_result(false, not_applicable) :-
    implements(eu_dir_2002_58_art_11).

directory_scope(Assignment, InScope) :-
    implements(eu_dir_2002_58_art_12_1),
    assignment_value(Assignment, subscriber_of_publicly_available_service, Subscriber),
    assignment_value(Assignment, public_directory_of_subscribers, PublicDirectory),
    both_true(Subscriber, PublicDirectory, InScope).

inclusion_for_subscriber(false, _, national_law_decides) :-
    implements(eu_dir_2002_58_art_12_4).
inclusion_for_subscriber(true, Assignment, Result) :-
    implements(eu_dir_2002_58_art_12_2),
    assignment_value(Assignment, directory_subscriber_informed_before_inclusion, Informed),
    assignment_value(Assignment, directory_subscriber_chose_inclusion_of_these_data, Chose),
    assignment_value(Assignment, directory_data_relevant_for_directory_purpose, Relevant),
    both_true(Informed, Chose, FirstPair),
    both_true(FirstPair, Relevant, Conditions),
    inclusion_conditions_result(Conditions, Assignment, Result).

inclusion_conditions_result(false, _, inclusion_not_permitted) :-
    implements(eu_dir_2002_58_art_12_2).
inclusion_conditions_result(true, Assignment, Result) :-
    implements(eu_dir_2002_58_art_12_3),
    assignment_value(Assignment, directory_purpose, Purpose),
    assignment_value(Assignment, directory_additional_consent_given, Consent),
    purpose_result(Purpose, Consent, Result).

purpose_result(contact_details_search_by_name, _, inclusion_permitted) :-
    implements(eu_dir_2002_58_art_12_3).
purpose_result(other_purpose, true, inclusion_permitted) :-
    implements(eu_dir_2002_58_art_12_3).
purpose_result(other_purpose, false, national_law_decides) :-
    implements(eu_dir_2002_58_art_12_3).

charge_for_subscriber(false, _, national_law_decides) :-
    implements(eu_dir_2002_58_art_12_4).
charge_for_subscriber(true, Assignment, Result) :-
    implements(eu_dir_2002_58_art_12_2),
    assignment_value(Assignment, directory_item, DirectoryItem),
    directory_item_charge(DirectoryItem, Result, _ItemCitation).

outcome_answer(Query, Assignment, answer(Result, Citations)) :-
    outcome(Query, Assignment, Result),
    result_citations(Query, Result, Citations).

non_itemised_billing_status(Profile, Result, Citations) :-
    resolve_query(non_itemised_billing_status, Profile, Result, Citations).

calling_line_identification_status(Profile, Result, Citations) :-
    resolve_query(calling_line_identification_status, Profile, Result, Citations).

line_identification_override_status(Profile, Result, Citations) :-
    resolve_query(line_identification_override_status, Profile, Result, Citations).

automatic_call_forwarding_status(Profile, Result, Citations) :-
    resolve_query(automatic_call_forwarding_status, Profile, Result, Citations).

directory_inclusion_status(Profile, Result, Citations) :-
    resolve_query(directory_inclusion_status, Profile, Result, Citations).

directory_charge_status(Profile, Result, Citations) :-
    resolve_query(directory_charge_status, Profile, Result, Citations).

resolve_query(Query, Profile, Result, Citations) :-
    eprivacy_subscriber_features_input_problems(Profile, Problems),
    resolve_checked(Problems, Query, Profile, Result, Citations).

resolve_checked([Problem|Problems], _, _, input_problems([Problem|Problems]), []).
resolve_checked([], Query, Profile, Result, Citations) :-
    query_keys(Query, KeyNames),
    maplist(key_slot(Profile), KeyNames, KeySlots),
    findall(Assignment - Answer, (maplist(slot_choice, KeySlots, Assignment), outcome_answer(Query, Assignment, Answer)), Completions),
    pairs_values(Completions, Answers),
    sort(Answers, DistinctAnswers),
    settle(DistinctAnswers, Query, KeySlots, Completions, Result, Citations).

key_slot(Profile, KeyName, KeySlot) :-
    findall(Value, profile_get(Profile, KeyName, Value), Values),
    slot_from_values(Values, KeyName, KeySlot).

slot_from_values([], KeyName, slot(KeyName, absent, Domain)) :-
    key_domain(KeyName, Domain).
slot_from_values([Value], KeyName, KeySlot) :-
    present_slot(Value, KeyName, KeySlot).

present_slot(unsure, KeyName, slot(KeyName, unsure, [true, false])).
present_slot(Value, KeyName, slot(KeyName, given, [Value])) :-
    dif(Value, unsure).

slot_choice(slot(KeyName, _, Values), KeyName - Value) :-
    member(Value, Values).

settle([answer(Result, Citations)], _, _, _, Result, Citations).
settle([_, _|_], Query, KeySlots, Completions, Result, Citations) :-
    first_mattering(KeySlots, absent, Completions, AbsentFound),
    unsettled(AbsentFound, Query, KeySlots, Completions, Result, Citations).

unsettled(found(KeyName), _, _, _, indeterminate([KeyName]), []).
unsettled(none, Query, KeySlots, Completions, Result, []) :-
    first_mattering(KeySlots, unsure, Completions, UnsureFound),
    referral(UnsureFound, Query, KeySlots, Result).

referral(found(KeyName), Query, KeySlots, needs_legal_review(open_textured(KeyName, Citation), [inputs_relied_on(KeyValuePairs)])) :-
    referral_citation(Query, KeyName, Citation),
    present_pairs(KeySlots, KeyValuePairs).

first_mattering([], _, _, none).
first_mattering([slot(KeyName, Presence, _)|KeySlots], Wanted, Completions, Found) :-
    Presence == Wanted,
    key_matters_t(KeyName, Completions, Matters),
    mattering_found(Matters, KeyName, KeySlots, Wanted, Completions, Found).
first_mattering([slot(_, Presence, _)|KeySlots], Wanted, Completions, Found) :-
    Presence \== Wanted,
    first_mattering(KeySlots, Wanted, Completions, Found).

mattering_found(true, KeyName, _, _, _, found(KeyName)).
mattering_found(false, _, KeySlots, Wanted, Completions, Found) :-
    first_mattering(KeySlots, Wanted, Completions, Found).

key_matters_t(KeyName, Completions, Matters) :-
    findall(Remainder - Answer, (member(Assignment - Answer, Completions), assignment_without(Assignment, KeyName, Remainder)), RemainderAnswers),
    sort(RemainderAnswers, SortedRemainders),
    shared_remainder_t(SortedRemainders, Matters).

assignment_without([], _, []).
assignment_without([PairKey - _|Pairs], KeyName, Remainder) :-
    PairKey == KeyName,
    assignment_without(Pairs, KeyName, Remainder).
assignment_without([PairKey - PairValue|Pairs], KeyName, [PairKey - PairValue|Remainder]) :-
    PairKey \== KeyName,
    assignment_without(Pairs, KeyName, Remainder).

shared_remainder_t([], false).
shared_remainder_t([_], false).
shared_remainder_t([First - _, Second - _SecondAnswer|_Later], true) :-
    First == Second.
shared_remainder_t([First - _, Second - SecondAnswer|Later], Matters) :-
    First \== Second,
    shared_remainder_t([Second - SecondAnswer|Later], Matters).

present_pairs([], []).
present_pairs([slot(KeyName, given, [Value])|KeySlots], [KeyName - Value|KeyValuePairs]) :-
    present_pairs(KeySlots, KeyValuePairs).
present_pairs([slot(KeyName, unsure, _)|KeySlots], [KeyName - unsure|KeyValuePairs]) :-
    present_pairs(KeySlots, KeyValuePairs).
present_pairs([slot(_, absent, _)|KeySlots], KeyValuePairs) :-
    present_pairs(KeySlots, KeyValuePairs).

contract_queries([non_itemised_billing_status, calling_line_identification_status, line_identification_override_status, automatic_call_forwarding_status, directory_inclusion_status, directory_charge_status]).

result_bearing(non_itemised_bills_right, met).
result_bearing(offer_required_free_of_charge, met).
result_bearing(offer_required_free_for_reasonable_use, met).
result_bearing(offer_required, met).
result_bearing(public_information_required, met).
result_bearing(override_allowed, met).
result_bearing(stop_possibility_required_free_of_charge, met).
result_bearing(inclusion_permitted, met).
result_bearing(free_of_charge_required, met).
result_bearing(not_applicable, unmet(not_applicable)).
result_bearing(not_required, unmet(not_required)).
result_bearing(override_not_allowed, unmet(override_not_allowed)).
result_bearing(inclusion_not_permitted, unmet(inclusion_not_permitted)).
result_bearing(national_law_decides, unmet(national_law_decides)).
result_bearing(charge_not_regulated, unmet(charge_not_regulated)).

status_of_result(Result, Status) :-
    atom(Result),
    result_bearing(Result, Status).
status_of_result(indeterminate([KeyName]), unknown([KeyName])).
status_of_result(needs_legal_review(open_textured(KeyName, _), _), unknown([KeyName])).
status_of_result(input_problems(_), unmet(input_problems)).

query_answer(non_itemised_billing_status, Profile, Result, Citations) :-
    non_itemised_billing_status(Profile, Result, Citations).
query_answer(calling_line_identification_status, Profile, Result, Citations) :-
    calling_line_identification_status(Profile, Result, Citations).
query_answer(line_identification_override_status, Profile, Result, Citations) :-
    line_identification_override_status(Profile, Result, Citations).
query_answer(automatic_call_forwarding_status, Profile, Result, Citations) :-
    automatic_call_forwarding_status(Profile, Result, Citations).
query_answer(directory_inclusion_status, Profile, Result, Citations) :-
    directory_inclusion_status(Profile, Result, Citations).
query_answer(directory_charge_status, Profile, Result, Citations) :-
    directory_charge_status(Profile, Result, Citations).

query_item(Profile, Query, item(Query, Status, Citations)) :-
    query_answer(Query, Profile, Result, Citations),
    status_of_result(Result, Status).

eprivacy_subscriber_features_checklist(Profile, ChecklistItems) :-
    contract_queries(Queries),
    maplist(query_item(Profile), Queries, ChecklistItems).

checklist_citations(ChecklistItems, Citations) :-
    findall(Citation, (member(item(_, _, ItemCitations), ChecklistItems), member(Citation, ItemCitations)), AllCitations),
    sort(AllCitations, Citations).

decide_eprivacy_subscriber_features(Profile, eprivacy_subscriber_features_verdict(rejected_input, [])) :-
    eprivacy_subscriber_features_input_problems(Profile, [_|_]).
decide_eprivacy_subscriber_features(Profile, eprivacy_subscriber_features_verdict(eligible, Citations)) :-
    eprivacy_subscriber_features_input_problems(Profile, []),
    eprivacy_subscriber_features_checklist(Profile, ChecklistItems),
    member_matching(item(_, met, _), ChecklistItems),
    checklist_citations(ChecklistItems, Citations).
decide_eprivacy_subscriber_features(Profile, eprivacy_subscriber_features_verdict(ineligible, Citations)) :-
    eprivacy_subscriber_features_input_problems(Profile, []),
    eprivacy_subscriber_features_checklist(Profile, ChecklistItems),
    not_member(item(_, met, _), ChecklistItems),
    not_member(item(_, unknown(_), _), ChecklistItems),
    checklist_citations(ChecklistItems, Citations).
decide_eprivacy_subscriber_features(Profile, eprivacy_subscriber_features_verdict(indeterminate, Citations)) :-
    eprivacy_subscriber_features_input_problems(Profile, []),
    eprivacy_subscriber_features_checklist(Profile, ChecklistItems),
    not_member(item(_, met, _), ChecklistItems),
    member_matching(item(_, unknown(_), _), ChecklistItems),
    checklist_citations(ChecklistItems, Citations).

eprivacy_subscriber_features_status(Profile, Status) :-
    decide_eprivacy_subscriber_features(Profile, eprivacy_subscriber_features_verdict(Status, _Citations)).

eprivacy_subscriber_features_decision_resolvable(Profile) :-
    decide_eprivacy_subscriber_features(Profile, _Verdict).

test(subscriber_has_non_itemised_bills_right) :-
    findall(Result - Citations, non_itemised_billing_status([attribute(subscriber_of_publicly_available_service, true)], Result, Citations), Answers),
    Answers == [non_itemised_bills_right - [cite(eu_dir_2002_58_art_7_1)]].
test(non_subscriber_is_not_applicable_for_bills) :-
    non_itemised_billing_status([attribute(subscriber_of_publicly_available_service, false)], not_applicable, [cite(eu_dir_2002_58_art_7_1)]).
test(absent_subscriber_is_indeterminate) :-
    findall(Result - Citations, non_itemised_billing_status([], Result, Citations), Answers),
    Answers == [indeterminate([subscriber_of_publicly_available_service]) - []].
test(unsure_subscriber_is_referred) :-
    non_itemised_billing_status([attribute(subscriber_of_publicly_available_service, unsure)], Result, []),
    Result == needs_legal_review(open_textured(subscriber_of_publicly_available_service, cite(eu_dir_2002_58_art_7_1)), [inputs_relied_on([subscriber_of_publicly_available_service - unsure])]).
test(unknown_key_is_an_input_problem) :-
    findall(Result - Citations, non_itemised_billing_status([attribute(colour, blue)], Result, Citations), Answers),
    Answers == [input_problems([unknown_key(colour)]) - []].
test(anonymous_rejection_on_incoming_route) :-
    calling_line_identification_status([attribute(line_identification_provider_of_publicly_available_service, true), attribute(line_identification_facility, anonymous_call_rejection), attribute(calling_line_identification_presentation_offered, true), attribute(call_route, incoming_from_third_country), attribute(calling_line_identification_presented_before_call_established, true)], offer_required, [cite(eu_dir_2002_58_art_8_3), cite(eu_dir_2002_58_art_8_5)]).
test(anonymous_rejection_not_required_on_outgoing_route) :-
    calling_line_identification_status([attribute(line_identification_provider_of_publicly_available_service, true), attribute(line_identification_facility, anonymous_call_rejection), attribute(calling_line_identification_presentation_offered, true), attribute(call_route, outgoing_to_third_country), attribute(calling_line_identification_presented_before_call_established, true)], not_required, _).
test(public_information_settled_by_connected_line) :-
    calling_line_identification_status([attribute(line_identification_provider_of_publicly_available_service, true), attribute(line_identification_facility, public_information), attribute(connected_line_identification_presentation_offered, true)], public_information_required, [cite(eu_dir_2002_58_art_8_6)]).
test(non_provider_settles_without_other_keys) :-
    calling_line_identification_status([attribute(line_identification_provider_of_publicly_available_service, false)], not_applicable, _).
test(per_call_asks_for_presentation_offered) :-
    calling_line_identification_status([attribute(line_identification_provider_of_publicly_available_service, true), attribute(line_identification_facility, per_call_prevention_by_calling_user)], indeterminate([calling_line_identification_presentation_offered]), []).
test(unsure_override_provider_on_other_ground_is_referred) :-
    line_identification_override_status([attribute(override_provider_of_public_network_or_service, unsure), attribute(override_ground, other_ground)], Result, []),
    Result == needs_legal_review(open_textured(override_provider_of_public_network_or_service, cite(eu_dir_2002_58_art_10)), [inputs_relied_on([override_provider_of_public_network_or_service - unsure, override_ground - other_ground])]).
test(tracing_override_allowed) :-
    line_identification_override_status([attribute(override_provider_of_public_network_or_service, true), attribute(override_ground, malicious_or_nuisance_call_tracing), attribute(override_object, calling_line_identification_elimination), attribute(override_subscriber_applied_for_tracing, true), attribute(override_calls_malicious_or_nuisance, true), attribute(override_on_temporary_basis, true)], override_allowed, _).
test(tracing_override_of_location_data_not_allowed) :-
    line_identification_override_status([attribute(override_provider_of_public_network_or_service, true), attribute(override_ground, malicious_or_nuisance_call_tracing), attribute(override_object, location_data_consent_denial_or_absence)], override_not_allowed, _).
test(emergency_unsure_purpose_is_referred) :-
    line_identification_override_status([attribute(override_provider_of_public_network_or_service, true), attribute(override_ground, emergency_call_response), attribute(override_organisation_recognised_for_emergency_calls, true), attribute(override_for_responding_to_emergency_calls, unsure), attribute(override_on_per_line_basis, true)], needs_legal_review(open_textured(override_for_responding_to_emergency_calls, cite(eu_dir_2002_58_art_10_b)), _), []).
test(forwarding_not_by_third_party_is_not_applicable) :-
    automatic_call_forwarding_status([attribute(subscriber_of_publicly_available_service, true), attribute(automatic_forwarding_by_third_party_to_subscriber_terminal, false)], not_applicable, [cite(eu_dir_2002_58_art_11)]).
test(forwarding_by_third_party_requires_stop) :-
    automatic_call_forwarding_status([attribute(subscriber_of_publicly_available_service, true), attribute(automatic_forwarding_by_third_party_to_subscriber_terminal, true)], stop_possibility_required_free_of_charge, _).
test(legal_person_directory_entry_left_to_national_law) :-
    directory_inclusion_status([attribute(subscriber_of_publicly_available_service, true), attribute(public_directory_of_subscribers, true), attribute(directory_subscriber_is_natural_person, false)], national_law_decides, [cite(eu_dir_2002_58_art_12_3), cite(eu_dir_2002_58_art_12_4)]).
test(uninformed_subscriber_not_included) :-
    directory_inclusion_status([attribute(subscriber_of_publicly_available_service, true), attribute(public_directory_of_subscribers, true), attribute(directory_subscriber_is_natural_person, true), attribute(directory_subscriber_informed_before_inclusion, false), attribute(directory_subscriber_chose_inclusion_of_these_data, true), attribute(directory_data_relevant_for_directory_purpose, true)], inclusion_not_permitted, _).
test(other_purpose_asks_for_additional_consent) :-
    directory_inclusion_status([attribute(subscriber_of_publicly_available_service, true), attribute(public_directory_of_subscribers, true), attribute(directory_subscriber_is_natural_person, true), attribute(directory_subscriber_informed_before_inclusion, true), attribute(directory_subscriber_chose_inclusion_of_these_data, true), attribute(directory_data_relevant_for_directory_purpose, true), attribute(directory_purpose, other_purpose)], indeterminate([directory_additional_consent_given]), []).
test(inclusion_charge_not_regulated) :-
    directory_charge_status([attribute(subscriber_of_publicly_available_service, true), attribute(public_directory_of_subscribers, true), attribute(directory_subscriber_is_natural_person, true), attribute(directory_item, inclusion)], charge_not_regulated, [cite(eu_dir_2002_58_art_12_2)]).
test(withdrawal_free_of_charge) :-
    directory_charge_status([attribute(subscriber_of_publicly_available_service, true), attribute(public_directory_of_subscribers, true), attribute(directory_subscriber_is_natural_person, true), attribute(directory_item, withdrawal)], free_of_charge_required, _).
test(legal_person_charge_cites_article_12_4_alone) :-
    directory_charge_status([attribute(subscriber_of_publicly_available_service, true), attribute(public_directory_of_subscribers, true), attribute(directory_subscriber_is_natural_person, false)], national_law_decides, [cite(eu_dir_2002_58_art_12_4)]).
test(subscriber_profile_is_eligible) :-
    eprivacy_subscriber_features_status([attribute(subscriber_of_publicly_available_service, true)], eligible).
test(bad_profile_is_rejected) :-
    eprivacy_subscriber_features_status(not_a_list, rejected_input).

test(non_subscriber_has_no_bills_right, fail) :-
    non_itemised_billing_status([attribute(subscriber_of_publicly_available_service, false)], non_itemised_bills_right, _).
test(anonymous_rejection_not_offered_on_outgoing_route, fail) :-
    calling_line_identification_status([attribute(line_identification_provider_of_publicly_available_service, true), attribute(line_identification_facility, anonymous_call_rejection), attribute(calling_line_identification_presentation_offered, true), attribute(call_route, outgoing_to_third_country), attribute(calling_line_identification_presented_before_call_established, true)], offer_required, _).
test(subscriber_profile_is_not_ineligible, fail) :-
    eprivacy_subscriber_features_status([attribute(subscriber_of_publicly_available_service, true)], ineligible).
