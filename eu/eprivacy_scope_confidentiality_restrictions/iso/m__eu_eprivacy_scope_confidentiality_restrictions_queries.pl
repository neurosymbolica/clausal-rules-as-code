% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_scope_confidentiality_restrictions_queries, [eprivacy_scope_confidentiality_restrictions_profile_keys/1, eprivacy_scope_confidentiality_restrictions_what_if/4, eprivacy_scope_confidentiality_restrictions_eligibility/3, input_problems/1, wrong_type/1, duplicate_key/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_kernel, [eprivacy_scope_confidentiality_restrictions_input_problems/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_citations, [implements/1]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_eprivacy_scope_confidentiality_restrictions, [eprivacy_scope_confidentiality_restrictions_status/2, eprivacy_scope_confidentiality_restrictions_checklist/2]).

eprivacy_scope_confidentiality_restrictions_profile_keys([scope_processing_of_personal_data, scope_in_connection_with_publicly_available_electronic_communications_service, scope_in_public_communications_network, scope_network_in_the_community, confidentiality_communication_over_public_network_and_service, confidentiality_act_by_user_concerned, confidentiality_consent_of_all_users_concerned, confidentiality_authorised_by_national_legislative_measure, confidentiality_measure_within_article_15_1, confidentiality_act_kind, confidentiality_technical_storage_necessary_for_conveyance, recording_legally_authorised, recording_in_lawful_business_practice_for_evidence, restriction_by_legislative_measure, restricted_provision, restriction_objective, restriction_necessary_appropriate_proportionate_in_democratic_society, restriction_in_accordance_with_general_principles_of_community_law, restriction_provides_for_data_retention, retention_for_limited_period_justified_on_these_grounds]).

input_problems(Problems) :-
    clausal_is_list(Problems).

wrong_type(KeyName) :-
    atom(KeyName).

duplicate_key(KeyName) :-
    atom(KeyName).

indeterminate(MissingKeys) :-
    clausal_is_list(MissingKeys).

needs_legal_review(open_textured(_KeyName, cite(_Citation)), Context) :-
    clausal_is_list(Context).

open_textured(KeyName, cite(Citation)) :-
    atom(KeyName),
    atom(Citation).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(_Clause, Citations) :-
    clausal_is_list(Citations).

eprivacy_scope_confidentiality_restrictions_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    profile_with_value(Profile, OverriddenKey, NewValue, Hypothesis),
    eprivacy_scope_confidentiality_restrictions_status(Hypothesis, NewStatus).

profile_with_value(Profile, Key, Value, Hypothesis) :-
    profile_without_key(Profile, Key, Remaining),
    append(Remaining, [attribute(Key, Value)], Hypothesis).

profile_without_key([], _, []).
profile_without_key([attribute(ItemKey, _)|Items], Key, Remaining) :-
    ItemKey == Key,
    profile_without_key(Items, Key, Remaining).
profile_without_key([attribute(ItemKey, ItemValue)|Items], Key, [attribute(ItemKey, ItemValue)|Remaining]) :-
    ItemKey \== Key,
    profile_without_key(Items, Key, Remaining).

eprivacy_scope_confidentiality_restrictions_eligibility(Profile, Label, Items) :-
    implements(eu_dir_2002_58_art_5_1),
    eprivacy_scope_confidentiality_restrictions_checklist(Profile, Items),
    maplist(item_class, Items, Classes),
    memberd_t(unmet, Classes, SomeUnmet),
    memberd_t(unknown, Classes, SomeUnknown),
    eligibility_label(SomeUnmet, SomeUnknown, Label).

item_class(item(_, met, _), met).
item_class(item(_, unmet(_), _), unmet).
item_class(item(_, unknown(_), _), unknown).

eligibility_label(true, _, ineligible).
eligibility_label(false, true, undetermined).
eligibility_label(false, false, eligible).

test(twenty_profile_keys) :-
    eprivacy_scope_confidentiality_restrictions_profile_keys(Keys),
    length(Keys, 20).
test(what_if_user_concerned_lifts_prohibition) :-
    eprivacy_scope_confidentiality_restrictions_what_if([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, false), attribute(confidentiality_consent_of_all_users_concerned, false), attribute(confidentiality_authorised_by_national_legislative_measure, false), attribute(confidentiality_act_kind, listening)], confidentiality_act_by_user_concerned, true, not_prohibited).
test(what_if_unchanged_key_keeps_prohibition) :-
    eprivacy_scope_confidentiality_restrictions_what_if([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, false), attribute(confidentiality_consent_of_all_users_concerned, false), attribute(confidentiality_authorised_by_national_legislative_measure, false), attribute(confidentiality_act_kind, listening)], confidentiality_act_by_user_concerned, false, prohibited).
test(empty_profile_is_undetermined) :-
    eprivacy_scope_confidentiality_restrictions_eligibility([], undetermined, [_|_]).
test(constructor_shapes_hold) :-
    input_problems([wrong_type(profile)]),
    indeterminate([confidentiality_act_kind]),
    needs_legal_review(open_textured(recording_legally_authorised, cite(eu_dir_2002_58_art_5_2)), [inputs_relied_on([])]).

test(empty_profile_is_not_eligible, fail) :-
    eprivacy_scope_confidentiality_restrictions_eligibility([], eligible, _).
