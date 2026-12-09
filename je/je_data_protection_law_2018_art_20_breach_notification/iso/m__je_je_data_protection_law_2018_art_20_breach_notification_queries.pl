% SPDX-License-Identifier: EUPL-1.2
:- module(m__je_je_data_protection_law_2018_art_20_breach_notification_queries, [je_data_protection_law_2018_art_20_breach_notification_profile_keys/1, je_data_protection_law_2018_art_20_breach_notification_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_kernel, [je_data_protection_law_2018_art_20_breach_notification_input_problems/2]).
:- use_module(m__je_je_data_protection_law_2018_art_20_breach_notification_breach_notification_verdict, [breach_notification_verdict_status/2]).

je_data_protection_law_2018_art_20_breach_notification_profile_keys([personal_data_breach_occurred, breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, notification_made_in_writing, supervisory_authority_decision_on_communication, proportionate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures]).

je_data_protection_law_2018_art_20_breach_notification_what_if(case(Profile, HoursElapsed), OverriddenKey, NewValue, NewStatus) :-
    override_attribute(Profile, OverriddenKey, NewValue, Hypothesis),
    breach_notification_verdict_status(case(Hypothesis, HoursElapsed), NewStatus).

override_attribute([], KeyName, Value, [attribute(KeyName, Value)]).
override_attribute([attribute(ElementKey, ElementValue)|Elements], KeyName, Value, [attribute(ElementKey, ElementValue)|Remaining]) :-
    ElementKey \== KeyName,
    override_attribute(Elements, KeyName, Value, Remaining).
override_attribute([attribute(ElementKey, _)|Elements], KeyName, Value, Remaining) :-
    ElementKey == KeyName,
    override_attribute(Elements, KeyName, Value, Remaining).

test(there_are_twenty_seven_profile_keys) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_keys(KeyNames),
    length(KeyNames, 27).
test(the_breach_key_comes_first) :-
    je_data_protection_law_2018_art_20_breach_notification_profile_keys([personal_data_breach_occurred|_]).
test(the_what_if_supplies_a_missing_timing_judgement) :-
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true)], 10), notification_made_without_undue_delay, true, Status), Statuses),
    Statuses == [eligible].
test(the_what_if_replaces_a_present_value) :-
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true)], 10), notification_made_in_writing, false, Status), Statuses),
    Statuses == [notification_requirement_not_met(in_writing)].
test(the_what_if_of_a_false_breach_key_gives_no_duty) :-
    findall(Status, je_data_protection_law_2018_art_20_breach_notification_what_if(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_in_writing, true)], 10), personal_data_breach_occurred, false, Status), Statuses),
    Statuses == [not_a_personal_data_breach].
test(the_reexported_input_check_reports_a_wrong_type) :-
    je_data_protection_law_2018_art_20_breach_notification_input_problems([attribute(party_role, banana)], Problems),
    Problems == [wrong_type(party_role)].
