% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_queries, [gdpr_arts33_34_breach_notification_profile_keys/1, gdpr_arts33_34_breach_notification_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict_status/2]).

gdpr_arts33_34_breach_notification_profile_keys([personal_data_breach_occurred, breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, supervisory_authority_decision_on_communication, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures]).

gdpr_arts33_34_breach_notification_what_if(case(Profile, _), hours_elapsed, NewHoursElapsed, NewStatus) :-
    breach_notification_verdict_status(case(Profile, NewHoursElapsed), NewStatus).
gdpr_arts33_34_breach_notification_what_if(case(Profile, HoursElapsed), OverriddenKey, NewValue, NewStatus) :-
    dif(OverriddenKey, hours_elapsed),
    profile_with_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    breach_notification_verdict_status(case(Hypothesis, HoursElapsed), NewStatus).

profile_with_attribute(Profile, Key, Value, Hypothesis) :-
    attribute_list_shape(Profile, Shape),
    hypothesis_profile(Shape, Profile, Key, Value, Hypothesis).

hypothesis_profile(malformed, Profile, _, _, Profile).
hypothesis_profile(attribute_list, Profile, Key, Value, Hypothesis) :-
    attributes_without_key(Profile, Key, Kept),
    append(Kept, [attribute(Key, Value)], Hypothesis).

attribute_list_shape(Term, malformed) :-
    var(Term).
attribute_list_shape(Term, attribute_list) :-
    Term == [].
attribute_list_shape(Term, Shape) :-
    nonvar(Term),
    Term = [Element|Elements],
    element_shape(Element, ElementShape),
    attribute_list_shape(Elements, RestShape),
    combine_shape(ElementShape, RestShape, Shape).
attribute_list_shape(Term, malformed) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

element_shape(Element, malformed) :-
    var(Element).
element_shape(Element, attribute_list) :-
    nonvar(Element),
    Element = attribute(_, _).
element_shape(Element, malformed) :-
    nonvar(Element),
    Element \= attribute(_, _).

combine_shape(attribute_list, Shape, Shape).
combine_shape(malformed, _, malformed).

attributes_without_key([], _, []).
attributes_without_key([attribute(ElementKey, _)|Elements], Key, Kept) :-
    ElementKey == Key,
    attributes_without_key(Elements, Key, Kept).
attributes_without_key([attribute(ElementKey, Value)|Elements], Key, [attribute(ElementKey, Value)|Kept]) :-
    ElementKey \== Key,
    attributes_without_key(Elements, Key, Kept).

test(the_key_schema_has_twenty_six_keys) :-
    gdpr_arts33_34_breach_notification_profile_keys(Keys),
    length(Keys, 26).
test(one_more_hour_moves_a_timely_notification_past_the_period) :-
    gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 72), hours_elapsed, 73, Status),
    Status == indeterminate([notification_accompanied_by_reasons_for_delay]).
test(the_hours_at_the_end_of_the_period_stay_eligible) :-
    gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), hours_elapsed, 72, eligible).
test(overriding_the_breach_key_to_false) :-
    gdpr_arts33_34_breach_notification_what_if(case([attribute(personal_data_breach_occurred, true), attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), personal_data_breach_occurred, false, not_a_personal_data_breach).
test(overriding_a_key_replaces_it_without_a_duplicate) :-
    gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), breach_unlikely_to_result_in_risk, true, ineligible).
test(overriding_an_absent_key_adds_it) :-
    gdpr_arts33_34_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false)], 10), notification_made_without_undue_delay, false, notification_requirement_not_met(without_undue_delay)).
test(a_malformed_profile_stays_refused) :-
    gdpr_arts33_34_breach_notification_what_if(case(profile, 10), breach_unlikely_to_result_in_risk, true, input_problems([wrong_type(profile)])).
