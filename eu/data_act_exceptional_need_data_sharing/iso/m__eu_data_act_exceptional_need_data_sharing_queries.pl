% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_exceptional_need_data_sharing_queries, [data_act_exceptional_need_data_sharing_profile_keys/1, data_act_exceptional_need_data_sharing_what_if/4, input_problems/1, wrong_type/1, duplicate_key/1, indeterminate/1, needs_legal_review/2, open_textured/2, inputs_relied_on/1, provenance/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_kernel, [data_act_exceptional_need_data_sharing_input_problems/2]).
:- use_module(m__eu_data_act_exceptional_need_data_sharing_data_act_exceptional_need_data_sharing, [data_act_exceptional_need_data_sharing_status/2]).

data_act_exceptional_need_data_sharing_profile_keys([requester_kind, request_serves_law_enforcement_customs_or_taxation, data_holder_is_legal_person_not_public_sector_body, need_limited_in_time_and_scope, public_emergency_exists, data_necessary_to_respond_to_public_emergency, data_not_obtainable_by_alternative_means_in_time, data_requested_include_personal_data, data_holder_is_micro_or_small_enterprise, specific_task_and_data_gap_identified, purchase_on_market_exhausted, task_is_official_statistics, purchase_not_allowed_by_national_law, other_means_exhausted, request_duly_reasoned, request_meets_article_17_requirements, data_holder_has_control_over_requested_data, earlier_similar_request_not_erased, request_made_under, request_specifies_data_and_metadata, request_demonstrates_exceptional_need, request_explains_purpose_use_and_duration, request_specifies_expected_erasure_if_possible, request_justifies_choice_of_data_holder, request_specifies_bodies_and_third_parties_to_share_with, request_specifies_personal_data_measures, request_states_legal_provision_allocating_task, request_specifies_both_deadlines, request_makes_best_efforts_against_data_holder_liability, request_in_writing_clear_and_plain, request_specific_and_within_data_holder_control, request_proportionate_and_duly_justified, request_respects_data_holder_legitimate_aims, non_personal_data_shown_insufficient, personal_data_requested_pseudonymised_with_measures, request_informs_of_penalties, request_transmitted_to_data_coordinator, request_made_available_online, request_notified_to_supervisory_authority, working_days_from_receipt_to_decline, decline_without_undue_delay, disclosure_of_personal_data_required, received_data_act_kind, act_serves_competing_product, use_compatible_with_request_purpose, exchange_for_article_15_tasks_and_specified_in_request, delegation_by_publicly_available_agreement, research_compatible_with_request_purpose, research_recipient_not_for_profit_or_public_interest_mission, research_recipient_under_significant_commercial_influence, data_no_longer_necessary_for_stated_purpose, archiving_required_by_public_access_law, data_holder_established_in_other_member_state]).

data_act_exceptional_need_data_sharing_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    data_act_exceptional_need_data_sharing_status(Hypothesis, NewStatus).

override_attribute(Profile, Key, Value, Hypothesis) :-
    attributes_without_key(Profile, Key, Kept),
    append(Kept, [attribute(Key, Value)], Hypothesis).

attributes_without_key([], _, []).
attributes_without_key([attribute(PresentKey, _)|Attributes], Key, Kept) :-
    PresentKey == Key,
    attributes_without_key(Attributes, Key, Kept).
attributes_without_key([attribute(PresentKey, PresentValue)|Attributes], Key, [attribute(PresentKey, PresentValue)|Kept]) :-
    PresentKey \== Key,
    attributes_without_key(Attributes, Key, Kept).

input_problems(Problems) :-
    clausal_is_list(Problems).

wrong_type(Key) :-
    atom(Key).

duplicate_key(Key) :-
    atom(Key).

indeterminate([Key]) :-
    atom(Key).

needs_legal_review(open_textured(_Key, _Citation), [inputs_relied_on(_Pairs)|_Provenance]).

open_textured(Key, cite(CitationKey)) :-
    atom(Key),
    atom(CitationKey).

inputs_relied_on(Pairs) :-
    clausal_is_list(Pairs).

provenance(_Clause, Citations) :-
    clausal_is_list(Citations).
