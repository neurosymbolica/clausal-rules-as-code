% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_queries, [je_data_protection_law_2018_art_20_breach_notification_profile_keys/1, je_data_protection_law_2018_art_20_breach_notification_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict_status/2]).

je_data_protection_law_2018_art_20_breach_notification_profile_keys([personal_data_breach_occurred, breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, notification_made_in_writing, supervisory_authority_decision_on_communication, proportionate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures]).

je_data_protection_law_2018_art_20_breach_notification_what_if(request(Profile, HoursElapsed), OverriddenKey, NewValue, NewStatus) :-
    clausal_is_list(Profile),
    attribute_override(Profile, OverriddenKey, NewValue, Hypothesis),
    breach_notification_verdict_status(request(Hypothesis, HoursElapsed), NewStatus).

attribute_override([], Key, Value, [attribute(Key, Value)]).
attribute_override([attribute(ElementKey, _)|Elements], Key, Value, Overridden) :-
    ElementKey == Key,
    attribute_override(Elements, Key, Value, Overridden).
attribute_override([attribute(ElementKey, ElementValue)|Elements], Key, Value, [attribute(ElementKey, ElementValue)|Overridden]) :-
    ElementKey \== Key,
    attribute_override(Elements, Key, Value, Overridden).

test(the_schema_holds_twenty_seven_keys) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_keys(Keys),
    length(Keys, 27).
test(the_override_replaces_the_key) :-
    attribute_override([attribute(party_role, processor), attribute(notification_made_in_writing, true)], party_role, controller, Overridden),
    Overridden == [attribute(notification_made_in_writing, true), attribute(party_role, controller)].
test(the_what_if_changes_the_verdict) :-
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(request([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true), attribute(notification_made_without_undue_delay, true)], 72), notification_made_in_writing, false, Status), Statuses),
    Statuses == [notification_requirement_not_met(in_writing)].
