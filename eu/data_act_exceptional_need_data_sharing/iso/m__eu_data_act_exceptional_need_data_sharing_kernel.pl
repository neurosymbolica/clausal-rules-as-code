% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_exceptional_need_data_sharing_kernel, [data_act_exceptional_need_data_sharing_input_problems/2]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).

data_act_exceptional_need_data_sharing_input_problems(Profile, Problems) :-
    attribute_list_t(Profile, IsAttributeList),
    profile_problems(IsAttributeList, Profile, Problems).

profile_problems(false, _, [wrong_type(profile)]).
profile_problems(true, Profile, Problems) :-
    Keys = [requester_kind, request_serves_law_enforcement_customs_or_taxation, data_holder_is_legal_person_not_public_sector_body, need_limited_in_time_and_scope, public_emergency_exists, data_necessary_to_respond_to_public_emergency, data_not_obtainable_by_alternative_means_in_time, data_requested_include_personal_data, data_holder_is_micro_or_small_enterprise, specific_task_and_data_gap_identified, purchase_on_market_exhausted, task_is_official_statistics, purchase_not_allowed_by_national_law, other_means_exhausted, request_duly_reasoned, request_meets_article_17_requirements, data_holder_has_control_over_requested_data, earlier_similar_request_not_erased, request_made_under, request_specifies_data_and_metadata, request_demonstrates_exceptional_need, request_explains_purpose_use_and_duration, request_specifies_expected_erasure_if_possible, request_justifies_choice_of_data_holder, request_specifies_bodies_and_third_parties_to_share_with, request_specifies_personal_data_measures, request_states_legal_provision_allocating_task, request_specifies_both_deadlines, request_makes_best_efforts_against_data_holder_liability, request_in_writing_clear_and_plain, request_specific_and_within_data_holder_control, request_proportionate_and_duly_justified, request_respects_data_holder_legitimate_aims, non_personal_data_shown_insufficient, personal_data_requested_pseudonymised_with_measures, request_informs_of_penalties, request_transmitted_to_data_coordinator, request_made_available_online, request_notified_to_supervisory_authority, working_days_from_receipt_to_decline, decline_without_undue_delay, disclosure_of_personal_data_required, received_data_act_kind, act_serves_competing_product, use_compatible_with_request_purpose, exchange_for_article_15_tasks_and_specified_in_request, delegation_by_publicly_available_agreement, research_compatible_with_request_purpose, research_recipient_not_for_profit_or_public_interest_mission, research_recipient_under_significant_commercial_influence, data_no_longer_necessary_for_stated_purpose, archiving_required_by_public_access_law, data_holder_established_in_other_member_state],
    unknown_keys(Profile, Keys, UnknownKeyProblems),
    key_problems(Keys, Profile, UnknownKeyProblems, Problems).

key_type(requester_kind, requester_kind).
key_type(request_serves_law_enforcement_customs_or_taxation, judgement).
key_type(data_holder_is_legal_person_not_public_sector_body, boolean).
key_type(need_limited_in_time_and_scope, judgement).
key_type(public_emergency_exists, judgement).
key_type(data_necessary_to_respond_to_public_emergency, judgement).
key_type(data_not_obtainable_by_alternative_means_in_time, judgement).
key_type(data_requested_include_personal_data, boolean).
key_type(data_holder_is_micro_or_small_enterprise, judgement).
key_type(specific_task_and_data_gap_identified, judgement).
key_type(purchase_on_market_exhausted, judgement).
key_type(task_is_official_statistics, boolean).
key_type(purchase_not_allowed_by_national_law, boolean).
key_type(other_means_exhausted, judgement).
key_type(request_duly_reasoned, judgement).
key_type(request_meets_article_17_requirements, judgement).
key_type(data_holder_has_control_over_requested_data, judgement).
key_type(earlier_similar_request_not_erased, judgement).
key_type(request_made_under, request_made_under).
key_type(request_specifies_data_and_metadata, judgement).
key_type(request_demonstrates_exceptional_need, judgement).
key_type(request_explains_purpose_use_and_duration, judgement).
key_type(request_specifies_expected_erasure_if_possible, judgement).
key_type(request_justifies_choice_of_data_holder, judgement).
key_type(request_specifies_bodies_and_third_parties_to_share_with, judgement).
key_type(request_specifies_personal_data_measures, judgement).
key_type(request_states_legal_provision_allocating_task, boolean).
key_type(request_specifies_both_deadlines, boolean).
key_type(request_makes_best_efforts_against_data_holder_liability, judgement).
key_type(request_in_writing_clear_and_plain, judgement).
key_type(request_specific_and_within_data_holder_control, judgement).
key_type(request_proportionate_and_duly_justified, judgement).
key_type(request_respects_data_holder_legitimate_aims, judgement).
key_type(non_personal_data_shown_insufficient, judgement).
key_type(personal_data_requested_pseudonymised_with_measures, judgement).
key_type(request_informs_of_penalties, boolean).
key_type(request_transmitted_to_data_coordinator, boolean).
key_type(request_made_available_online, judgement).
key_type(request_notified_to_supervisory_authority, judgement).
key_type(working_days_from_receipt_to_decline, non_negative_integer).
key_type(decline_without_undue_delay, judgement).
key_type(disclosure_of_personal_data_required, judgement).
key_type(received_data_act_kind, received_data_act_kind).
key_type(act_serves_competing_product, judgement).
key_type(use_compatible_with_request_purpose, judgement).
key_type(exchange_for_article_15_tasks_and_specified_in_request, judgement).
key_type(delegation_by_publicly_available_agreement, boolean).
key_type(research_compatible_with_request_purpose, judgement).
key_type(research_recipient_not_for_profit_or_public_interest_mission, judgement).
key_type(research_recipient_under_significant_commercial_influence, judgement).
key_type(data_no_longer_necessary_for_stated_purpose, judgement).
key_type(archiving_required_by_public_access_law, boolean).
key_type(data_holder_established_in_other_member_state, boolean).

attribute_list_t(Term, false) :-
    var(Term).
attribute_list_t(Term, true) :-
    Term == [].
attribute_list_t(Term, T) :-
    nonvar(Term),
    Term = [Element|Elements],
    attribute_t(Element, ElementIsAttribute),
    attribute_list_t(Elements, ElementsAreAttributes),
    truth_and(ElementIsAttribute, ElementsAreAttributes, T).
attribute_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

attribute_t(Element, false) :-
    var(Element).
attribute_t(Element, true) :-
    nonvar(Element),
    Element = attribute(_, _).
attribute_t(Element, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

unknown_keys([], _, []).
unknown_keys([attribute(Key, _)|Elements], Known, Problems) :-
    known_t(Key, Known, IsKnown),
    name_unknown_key(IsKnown, Key, Known, Elements, Problems).

known_t(_, [], false).
known_t(Key, [Known|_], true) :-
    Known == Key.
known_t(Key, [Known|Knowns], T) :-
    Known \== Key,
    known_t(Key, Knowns, T).

name_unknown_key(true, _, Known, Elements, Problems) :-
    unknown_keys(Elements, Known, Problems).
name_unknown_key(false, Key, Known, Elements, [unknown_key(Key)|Problems]) :-
    unknown_keys(Elements, [Key|Known], Problems).

key_problems([], _, Problems, Problems).
key_problems([Key|Keys], Profile, LaterProblems, Problems) :-
    key_type(Key, Type),
    key_occurrences(Profile, Key, Occurrences),
    key_problems(Keys, Profile, LaterProblems, KeyProblems),
    name_key_problem(Occurrences, Key, Type, Profile, KeyProblems, Problems).

key_occurrences([], _, none).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey == Key,
    key_occurrences(Elements, Key, RestOccurrences),
    one_more_occurrence(RestOccurrences, Occurrences).
key_occurrences([attribute(ElementKey, _)|Elements], Key, Occurrences) :-
    ElementKey \== Key,
    key_occurrences(Elements, Key, Occurrences).

one_more_occurrence(none, one).
one_more_occurrence(one, many).
one_more_occurrence(many, many).

name_key_problem(none, _, _, _, Problems, Problems).
name_key_problem(many, Key, _, _, Problems, [duplicate_key(Key)|Problems]).
name_key_problem(one, Key, Type, Profile, KeyProblems, Problems) :-
    values_in_type_t(Profile, Key, Type, InType),
    name_wrong_type(InType, Key, KeyProblems, Problems).

name_wrong_type(true, _, Problems, Problems).
name_wrong_type(false, Key, Problems, [wrong_type(Key)|Problems]).

values_in_type_t([], _, _, true).
values_in_type_t([attribute(ElementKey, Value)|Elements], Key, Type, T) :-
    ElementKey == Key,
    value_in_type_t(Type, Value, ValueInType),
    values_in_type_t(Elements, Key, Type, RestInType),
    truth_and(ValueInType, RestInType, T).
values_in_type_t([attribute(ElementKey, _)|Elements], Key, Type, T) :-
    ElementKey \== Key,
    values_in_type_t(Elements, Key, Type, T).

value_in_type_t(Type, Value, T) :-
    term_variables(Value, Variables),
    ground_value_in_type_t(Variables, Type, Value, T).

ground_value_in_type_t([_|_], _, _, false).
ground_value_in_type_t([], Type, Value, T) :-
    in_type_t(Type, Value, T).

in_type_t(requester_kind, Value, T) :-
    in_type_t(enum([public_sector_body, commission, european_central_bank, union_body, other_requester]), Value, T).
in_type_t(judgement, Value, T) :-
    in_type_t(one_of([boolean, enum([unsure])]), Value, T).
in_type_t(request_made_under, Value, T) :-
    in_type_t(enum([article_15_1_a, article_15_1_b]), Value, T).
in_type_t(received_data_act_kind, Value, T) :-
    in_type_t(enum([own_use, making_available_for_reuse, exchange_with_public_body, making_available_to_delegated_third_party, sharing_for_research, sharing_with_statistical_institute_or_eurostat, sharing_with_other_third_party]), Value, T).
in_type_t(boolean, Value, T) :-
    memberd_t(Value, [true, false], T).
in_type_t(enum(Values), Value, T) :-
    memberd_t(Value, Values, T).
in_type_t(one_of(Types), Value, T) :-
    in_some_type_t(Types, Value, T).
in_type_t(non_negative_integer, Value, T) :-
    non_negative_integer_t(Value, T).

truth_and(true, T, T).
truth_and(false, _, false).

in_some_type_t([], _, false).
in_some_type_t([Type|Types], Value, T) :-
    in_type_t(Type, Value, InType),
    in_some_type_t(Types, Value, InAnother),
    truth_or(InType, InAnother, T).

truth_or(true, _, true).
truth_or(false, T, T).

integer_t(Value, true) :-
    integer(Value).
integer_t(Value, false) :-
    float(Value).
integer_t(Value, false) :-
    atom(Value).
integer_t(Value, false) :-
    compound(Value).

non_negative_integer_t(Value, T) :-
    integer_t(Value, IsInteger),
    not_below_zero_t(IsInteger, Value, T).

not_below_zero_t(false, _, false).
not_below_zero_t(true, Value, true) :-
    Value >= 0.
not_below_zero_t(true, Value, false) :-
    Value < 0.
