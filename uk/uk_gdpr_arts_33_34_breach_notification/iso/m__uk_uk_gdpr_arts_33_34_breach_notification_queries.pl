% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_arts_33_34_breach_notification_queries, [uk_gdpr_arts_33_34_breach_notification_profile_keys/1, uk_gdpr_arts_33_34_breach_notification_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [exclude/3]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_kernel, [uk_gdpr_arts_33_34_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict_status/2]).

uk_gdpr_arts_33_34_breach_notification_profile_keys([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, supervisory_authority_decision_on_communication, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures]).

uk_gdpr_arts_33_34_breach_notification_what_if(Profile - HoursElapsed, OverriddenKey, NewValue, NewStatus) :-
    hypothesis(OverriddenKey, NewValue, Profile, HoursElapsed, Hypothesis),
    breach_notification_verdict_status(Hypothesis, NewStatus).

hypothesis(OverriddenKey, NewValue, Profile, _, Profile - NewValue) :-
    OverriddenKey == hours_elapsed.
hypothesis(OverriddenKey, NewValue, Profile, HoursElapsed, HypotheticalProfile - HoursElapsed) :-
    OverriddenKey \== hours_elapsed,
    exclude(attribute_with_key(OverriddenKey), Profile, OtherAttributes),
    append(OtherAttributes, [attribute(OverriddenKey, NewValue)], HypotheticalProfile).

attribute_with_key(Key, attribute(ElementKey, _)) :-
    ElementKey == Key.

test(the_key_schema_has_twenty_five_keys) :-
    uk_gdpr_arts_33_34_breach_notification_profile_keys(ProfileKeys),
    length(ProfileKeys, 25).
test(the_input_check_is_re_exported) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(party_role, controller)], Problems),
    Problems == [].
test(what_if_one_hour_later_crosses_the_seventy_two_hours) :-
    uk_gdpr_arts_33_34_breach_notification_what_if([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false)] - 72, hours_elapsed, 73, Status),
    Status == notification_requirement_not_met(reasons_for_delay).
test(what_if_at_the_boundary_stays_in_time) :-
    uk_gdpr_arts_33_34_breach_notification_what_if([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true), attribute(notification_accompanied_by_reasons_for_delay, false)] - 10, hours_elapsed, 72, Status),
    Status == eligible.
test(what_if_replaces_a_present_key) :-
    findall(Status, uk_gdpr_arts_33_34_breach_notification_what_if([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)] - 24, notification_made_without_undue_delay, false, Status), Statuses),
    Statuses == [notification_requirement_not_met(without_undue_delay)].
test(what_if_adds_an_absent_key) :-
    uk_gdpr_arts_33_34_breach_notification_what_if([attribute(notification_made_without_undue_delay, true)] - 24, breach_unlikely_to_result_in_risk, true, Status),
    Status == ineligible.

test(what_if_a_replaced_key_is_not_a_duplicate, fail) :-
    uk_gdpr_arts_33_34_breach_notification_what_if([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)] - 24, notification_made_without_undue_delay, false, input_problems(_)).
