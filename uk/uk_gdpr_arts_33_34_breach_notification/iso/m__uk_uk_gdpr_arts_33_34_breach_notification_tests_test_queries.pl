% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_arts_33_34_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_queries, [uk_gdpr_arts_33_34_breach_notification_profile_keys/1, uk_gdpr_arts_33_34_breach_notification_what_if/4]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_kernel, [uk_gdpr_arts_33_34_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_gdpr_arts_33_34_breach_notification_fixtures, [uk_gdpr_arts_33_34_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    uk_gdpr_arts_33_34_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk, delay_justified_by_reasons, party_role, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, supervisory_authority_decision_on_communication, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_describes_nature_of_breach, notification_gives_categories_and_approximate_numbers, categories_and_approximate_numbers_possible, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_describes_mitigation_measures, mitigation_measures_appropriate, information_not_possible_to_provide_at_the_same_time, communication_made_without_undue_delay, communication_describes_nature_in_clear_and_plain_language, communication_gives_contact_point, communication_describes_likely_consequences, communication_describes_measures_taken_or_proposed, communication_describes_mitigation_measures].
test(profile_keys_are_distinct) :-
    uk_gdpr_arts_33_34_breach_notification_profile_keys(ProfileKeys),
    sort(ProfileKeys, SortedKeys),
    length(SortedKeys, 25).
test(the_input_check_accepts_a_well_formed_profile) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(party_role, processor), attribute(breach_unlikely_to_result_in_risk, unsure)], Problems),
    Problems == [].
test(the_input_check_refuses_a_term_that_is_not_a_list) :-
    uk_gdpr_arts_33_34_breach_notification_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(the_input_check_has_one_answer) :-
    findall(Problems, uk_gdpr_arts_33_34_breach_notification_input_problems([attribute(extra_key, 1), attribute(party_role, nobody)], Problems), Answers),
    Answers == [[wrong_type(party_role), unknown_key(extra_key)]].
test(what_if_one_hour_later_misses_the_period) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(in_time_at_the_seventy_two_hour_boundary, Request),
    uk_gdpr_arts_33_34_breach_notification_what_if(Request, hours_elapsed, 73, Status),
    Status == notification_requirement_not_met(reasons_for_delay).
test(what_if_one_hour_earlier_is_in_time) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(one_hour_past_the_boundary_without_reasons, Request),
    uk_gdpr_arts_33_34_breach_notification_what_if(Request, hours_elapsed, 72, Status),
    Status == eligible.
test(what_if_scan_flips_at_the_seventy_third_hour) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(in_time_at_the_seventy_two_hour_boundary, Request),
    findall(HoursElapsed - Status, (between(70, 75, HoursElapsed), uk_gdpr_arts_33_34_breach_notification_what_if(Request, hours_elapsed, HoursElapsed, Status)), Scan),
    Scan == [70 - eligible, 71 - eligible, 72 - eligible, 73 - notification_requirement_not_met(reasons_for_delay), 74 - notification_requirement_not_met(reasons_for_delay), 75 - notification_requirement_not_met(reasons_for_delay)].
test(what_if_negative_hours_is_an_input_problem) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(zero_hours_elapsed, Request),
    uk_gdpr_arts_33_34_breach_notification_what_if(Request, hours_elapsed, -1, Status),
    Status == input_problems([wrong_type(hours_elapsed)]).
test(what_if_the_risk_turns_unlikely_lateness_is_irrelevant) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(one_hour_past_the_boundary_without_reasons, Request),
    uk_gdpr_arts_33_34_breach_notification_what_if(Request, breach_unlikely_to_result_in_risk, true, Status),
    Status == ineligible.
test(what_if_reasons_are_given_and_justified) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(late_with_unjustifying_reasons, Request),
    uk_gdpr_arts_33_34_breach_notification_what_if(Request, delay_justified_by_reasons, true, Status),
    Status == eligible.
test(what_if_a_contradiction_is_refused) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(consistent_risk_judgements, Request),
    uk_gdpr_arts_33_34_breach_notification_what_if(Request, breach_likely_to_result_in_high_risk, true, Status),
    Status == input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])]).
test(what_if_an_unknown_key_is_reported) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(promptly_notified_inside_the_period, Request),
    uk_gdpr_arts_33_34_breach_notification_what_if(Request, extra_key, true, Status),
    Status == input_problems([unknown_key(extra_key)]).
test(what_if_yields_one_status) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(unduly_delayed_inside_the_period, Request),
    findall(Status, uk_gdpr_arts_33_34_breach_notification_what_if(Request, notification_made_without_undue_delay, true, Status), Statuses),
    Statuses == [eligible].

test(what_if_replacing_a_key_makes_no_duplicate, fail) :-
    uk_gdpr_arts_33_34_breach_notification_profile_for(unduly_delayed_inside_the_period, Request),
    uk_gdpr_arts_33_34_breach_notification_what_if(Request, notification_made_without_undue_delay, true, input_problems(_Problems)).

cp_test_names([profile_keys_are_the_contract_keys, profile_keys_are_distinct, the_input_check_accepts_a_well_formed_profile, the_input_check_refuses_a_term_that_is_not_a_list, the_input_check_has_one_answer, what_if_one_hour_later_misses_the_period, what_if_one_hour_earlier_is_in_time, what_if_scan_flips_at_the_seventy_third_hour, what_if_negative_hours_is_an_input_problem, what_if_the_risk_turns_unlikely_lateness_is_irrelevant, what_if_reasons_are_given_and_justified, what_if_a_contradiction_is_refused, what_if_an_unknown_key_is_reported, what_if_yields_one_status]).
cp_test_fail_names([what_if_replacing_a_key_makes_no_duplicate]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
