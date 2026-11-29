% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_queries, [gdpr_arts33_34_breach_notification_profile_keys/1, gdpr_arts33_34_breach_notification_what_if/4]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [decide_breach_notification_verdict/2]).

gdpr_arts33_34_breach_notification_profile_keys([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, supervisory_authority_decision_on_communication, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures]).

gdpr_arts33_34_breach_notification_what_if(notification(Profile, HoursElapsed), OverriddenKey, NewValue, Result) :-
    proper_list_t(Profile, IsList),
    hypothesis_profile(IsList, Profile, OverriddenKey, NewValue, Hypothesis),
    decide_breach_notification_verdict(notification(Hypothesis, HoursElapsed), Result).

hypothesis_profile(false, Profile, _, _, Profile).
hypothesis_profile(true, Profile, OverriddenKey, NewValue, Hypothesis) :-
    without_key(Profile, OverriddenKey, Kept),
    append(Kept, [attribute(OverriddenKey, NewValue)], Hypothesis).

proper_list_t(Term, false) :-
    var(Term).
proper_list_t(Term, true) :-
    Term == [].
proper_list_t(Term, Truth) :-
    nonvar(Term),
    Term = [_|Rest],
    proper_list_t(Rest, Truth).
proper_list_t(Term, false) :-
    nonvar(Term),
    Term \== [],
    Term \= [_|_].

without_key([], _, []).
without_key([Element|Elements], Key, Kept) :-
    carries_key_t(Element, Key, Carries),
    keep_element(Carries, Element, Elements, Key, Kept).

keep_element(true, _, Elements, Key, Kept) :-
    without_key(Elements, Key, Kept).
keep_element(false, Element, Elements, Key, [Element|Kept]) :-
    without_key(Elements, Key, Kept).

carries_key_t(Element, _, false) :-
    var(Element).
carries_key_t(Element, Key, true) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey == Key.
carries_key_t(Element, Key, false) :-
    nonvar(Element),
    Element = attribute(ElementKey, _),
    ElementKey \== Key.
carries_key_t(Element, _, false) :-
    nonvar(Element),
    Element \= attribute(_, _).

test(what_if_the_risk_is_unlikely_the_verdict_is_ineligible) :-
    gdpr_arts33_34_breach_notification_what_if(notification([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), breach_unlikely_to_result_in_risk, true, Result),
    Result == breach_notification_verdict_verdict(ineligible, [cite(eu_reg_2016_679_art_33_1)]).
test(the_unchanged_case_is_eligible) :-
    gdpr_arts33_34_breach_notification_what_if(notification([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), notification_made_without_undue_delay, true, Result),
    Result == breach_notification_verdict_verdict(eligible, [cite(eu_reg_2016_679_art_33_1)]).
test(what_if_the_notification_was_unduly_delayed) :-
    gdpr_arts33_34_breach_notification_what_if(notification([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 10), notification_made_without_undue_delay, false, Result),
    Result == breach_notification_verdict_verdict(notification_requirement_not_met(without_undue_delay), [cite(eu_reg_2016_679_art_33_1)]).
test(a_repeated_key_becomes_one_key) :-
    gdpr_arts33_34_breach_notification_what_if(notification([attribute(breach_unlikely_to_result_in_risk, false), attribute(breach_unlikely_to_result_in_risk, true)], 10), breach_unlikely_to_result_in_risk, true, Result),
    Result == breach_notification_verdict_verdict(ineligible, [cite(eu_reg_2016_679_art_33_1)]).
test(a_profile_that_is_not_a_list_keeps_its_problem) :-
    gdpr_arts33_34_breach_notification_what_if(notification(not_a_profile, 10), breach_unlikely_to_result_in_risk, true, Result),
    Result == breach_notification_verdict_verdict(input_problems([wrong_type(profile)]), []).
test(what_if_has_one_answer) :-
    findall(Result, gdpr_arts33_34_breach_notification_what_if(notification([attribute(breach_unlikely_to_result_in_risk, false)], 10), notification_made_without_undue_delay, true, Result), Results),
    length(Results, 1).
test(the_key_schema_has_twenty_five_keys) :-
    gdpr_arts33_34_breach_notification_profile_keys(Keys),
    length(Keys, 25).
