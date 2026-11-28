% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_art27_representative_queries, [uk_gdpr_art27_representative_profile_keys/1, uk_gdpr_art27_representative_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_art27_representative_kernel, [uk_gdpr_art27_representative_input_problems/2]).
:- use_module(m__uk_uk_gdpr_art27_representative_uk_gdpr_art27_representative, [uk_gdpr_art27_representative_status/2]).

uk_gdpr_art27_representative_profile_keys([established_in_united_kingdom, processing_in_context_of_establishment_activities, relevant_processing_of_personal_data, data_subjects_in_united_kingdom, offering_goods_or_services_to_data_subjects_in_united_kingdom, monitoring_behaviour_of_data_subjects_in_united_kingdom, party_role, domestic_law_applies_by_public_international_law, public_authority_or_body, occasional_processing, special_or_criminal_data_on_large_scale, unlikely_to_result_in_risk, representative_designated, representative_designated_in_writing, representative_in_united_kingdom, representative_mandated_to_be_addressed_by_commission_and_data_subjects, mandate_covers_all_issues_related_to_processing]).

uk_gdpr_art27_representative_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    uk_gdpr_art27_representative_status(Hypothesis, NewStatus).

override_attribute([], Key, Value, [attribute(Key, Value)]).
override_attribute([attribute(OtherKey, _)|Attributes], Key, Value, Hypothesis) :-
    OtherKey == Key,
    override_attribute(Attributes, Key, Value, Hypothesis).
override_attribute([attribute(OtherKey, OtherValue)|Attributes], Key, Value, [attribute(OtherKey, OtherValue)|Hypothesis]) :-
    OtherKey \== Key,
    override_attribute(Attributes, Key, Value, Hypothesis).

test(the_schema_holds_the_seventeen_contract_keys) :-
    uk_gdpr_art27_representative_profile_keys(Keys),
    length(Keys, 17).
test(the_schema_starts_with_establishment) :-
    uk_gdpr_art27_representative_profile_keys([established_in_united_kingdom|_]).
test(the_re_exported_input_check_accepts_an_empty_profile) :-
    uk_gdpr_art27_representative_input_problems([], []).
test(the_override_replaces_the_key_once) :-
    override_attribute([attribute(party_role, controller), attribute(public_authority_or_body, false)], public_authority_or_body, true, Hypothesis),
    Hypothesis == [attribute(party_role, controller), attribute(public_authority_or_body, true)].
test(what_if_a_public_body_is_exempt) :-
    uk_gdpr_art27_representative_what_if([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, true), attribute(data_subjects_in_united_kingdom, true), attribute(monitoring_behaviour_of_data_subjects_in_united_kingdom, true), attribute(public_authority_or_body, false), attribute(occasional_processing, false)], public_authority_or_body, true, exempt_art27_2_b).

test(the_schema_does_not_start_with_party_role, fail) :-
    uk_gdpr_art27_representative_profile_keys([party_role|_]).
test(what_if_a_public_body_is_not_required, fail) :-
    uk_gdpr_art27_representative_what_if([attribute(established_in_united_kingdom, false), attribute(relevant_processing_of_personal_data, true), attribute(data_subjects_in_united_kingdom, true), attribute(monitoring_behaviour_of_data_subjects_in_united_kingdom, true), attribute(public_authority_or_body, false), attribute(occasional_processing, false)], public_authority_or_body, true, required).
