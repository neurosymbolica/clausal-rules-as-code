% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_queries, [gg_data_protection_law_2017_s_42_breach_notification_profile_keys/1, gg_data_protection_law_2017_s_42_breach_notification_what_if/4, none_required/0, not_a_personal_data_breach/0, processor_notifies_controller/0, controller_notifies_authority/0, controller_keeps_written_record/0, controller_notifies_data_subject/0, controller_publishes_notice_or_equivalent_step/0, within_72_hours/0, later_than_72_hours_not_practicable/0, not_in_writing/0, not_as_soon_as_practicable/0, later_than_72_hours_although_practicable/0, complete/0, item_a_nature_of_breach/0, item_b_contact_point/0, item_c_likely_consequences/0, item_d_measures_taken_or_proposed/0, item_e_reasons_for_delay/0, start_of_hour/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [gg_data_protection_law_2017_s_42_breach_notification_status/2]).

gg_data_protection_law_2017_s_42_breach_notification_profile_keys([personal_data_breach_occurred, personal_data_breach, party_role, breach_unlikely_to_result_in_any_risk_to_significant_interests, breach_likely_to_pose_high_risk_to_significant_interests, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_given_in_writing, notification_made_as_soon_as_practicable, hours_from_awareness_to_notification, notification_within_72_hours_practicable, notification_describes_nature_of_breach, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_explains_reasons_for_delay]).

gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    gg_data_protection_law_2017_s_42_breach_notification_status(Hypothesis, NewStatus).

override_attribute(Profile, _, _, Profile) :-
    var(Profile).
override_attribute([], Key, Value, [attribute(Key, Value)]).
override_attribute([Element|Elements], Key, Value, [Element|Hypothesis]) :-
    kept_element(Element, Key),
    override_attribute(Elements, Key, Value, Hypothesis).
override_attribute([Element|Elements], Key, Value, Hypothesis) :-
    overridden_element(Element, Key),
    override_attribute(Elements, Key, Value, Hypothesis).
override_attribute(Profile, _, _, Profile) :-
    nonvar(Profile),
    Profile \== [],
    Profile \= [_|_].

kept_element(Element, _) :-
    var(Element).
kept_element(Element, Key) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== Key.
kept_element(Element, _) :-
    nonvar(Element),
    Element \= attribute(_, _).

overridden_element(Element, Key) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == Key.

none_required.

not_a_personal_data_breach.

complete.

processor_notifies_controller.

controller_notifies_authority.

controller_keeps_written_record.

controller_notifies_data_subject.

controller_publishes_notice_or_equivalent_step.

within_72_hours.

later_than_72_hours_not_practicable.

not_in_writing.

not_as_soon_as_practicable.

later_than_72_hours_although_practicable.

item_a_nature_of_breach.

item_b_contact_point.

item_c_likely_consequences.

item_d_measures_taken_or_proposed.

item_e_reasons_for_delay.

start_of_hour.

test(the_schema_has_seventeen_keys) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_keys(Keys),
    length(Keys, 17).
test(a_processor_turned_controller_needs_the_risk_fact) :-
    gg_data_protection_law_2017_s_42_breach_notification_what_if([attribute(personal_data_breach, true), attribute(party_role, processor)], party_role, controller, facts_missing).
test(a_processor_keeps_its_duty_without_the_override) :-
    gg_data_protection_law_2017_s_42_breach_notification_status([attribute(personal_data_breach, true), attribute(party_role, processor)], notification_duties_arise).
test(no_breach_by_hypothesis_needs_no_duty) :-
    gg_data_protection_law_2017_s_42_breach_notification_what_if([attribute(personal_data_breach, true), attribute(party_role, processor)], personal_data_breach, false, no_notification_duty).
test(an_added_key_is_read) :-
    gg_data_protection_law_2017_s_42_breach_notification_what_if([attribute(party_role, processor)], personal_data_breach_occurred, false, not_a_personal_data_breach).
test(a_bad_override_value_is_rejected) :-
    gg_data_protection_law_2017_s_42_breach_notification_what_if([attribute(personal_data_breach, true), attribute(party_role, processor)], party_role, banana, input_rejected).
test(a_profile_that_is_not_a_list_is_rejected) :-
    gg_data_protection_law_2017_s_42_breach_notification_what_if(not_a_profile, party_role, controller, input_rejected).
test(the_what_if_has_one_answer) :-
    findall(Status, gg_data_protection_law_2017_s_42_breach_notification_what_if([attribute(personal_data_breach, true), attribute(party_role, processor)], party_role, controller, Status), Statuses),
    Statuses == [facts_missing].
test(the_result_vocabulary_is_defined) :-
    none_required,
    not_a_personal_data_breach,
    complete,
    start_of_hour.
