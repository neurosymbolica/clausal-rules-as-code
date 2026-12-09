% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_queries, [gg_data_protection_law_2017_s_42_breach_notification_profile_keys/1, gg_data_protection_law_2017_s_42_breach_notification_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [gg_data_protection_law_2017_s_42_breach_notification_status/2]).

gg_data_protection_law_2017_s_42_breach_notification_profile_keys([personal_data_breach_occurred, personal_data_breach, party_role, breach_unlikely_to_result_in_any_risk_to_significant_interests, breach_likely_to_pose_high_risk_to_significant_interests, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_given_in_writing, notification_made_as_soon_as_practicable, hours_from_awareness_to_notification, notification_within_72_hours_practicable, notification_describes_nature_of_breach, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_explains_reasons_for_delay]).

gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    clausal_is_list(Profile),
    attribute_override(Profile, OverriddenKey, NewValue, Hypothesis),
    gg_data_protection_law_2017_s_42_breach_notification_status(Hypothesis, NewStatus).

attribute_override([], OverriddenKey, NewValue, [attribute(OverriddenKey, NewValue)]).
attribute_override([Element|Elements], OverriddenKey, NewValue, Hypothesis) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == OverriddenKey,
    attribute_override(Elements, OverriddenKey, NewValue, Hypothesis).
attribute_override([Element|Elements], OverriddenKey, NewValue, [Element|Hypothesis]) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== OverriddenKey,
    attribute_override(Elements, OverriddenKey, NewValue, Hypothesis).

test(what_if_a_breach_makes_the_processor_notify) :-
    gg_data_protection_law_2017_s_42_breach_notification_what_if([attribute(personal_data_breach, false), attribute(party_role, processor)], personal_data_breach, true, required).
test(what_if_no_breach_needs_nothing) :-
    gg_data_protection_law_2017_s_42_breach_notification_what_if([attribute(personal_data_breach, true), attribute(party_role, processor)], personal_data_breach, false, not_required).
test(what_if_has_one_answer) :-
    findall(NewStatus, gg_data_protection_law_2017_s_42_breach_notification_what_if([attribute(personal_data_breach, true), attribute(party_role, processor)], party_role, controller, NewStatus), Statuses),
    Statuses == [indeterminate].
test(what_if_a_wrong_value_is_an_input_problem) :-
    gg_data_protection_law_2017_s_42_breach_notification_what_if([attribute(personal_data_breach, true), attribute(party_role, processor)], party_role, unsure, input_problems).
test(the_schema_has_seventeen_keys) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_keys(ProfileKeys),
    length(ProfileKeys, 17).
