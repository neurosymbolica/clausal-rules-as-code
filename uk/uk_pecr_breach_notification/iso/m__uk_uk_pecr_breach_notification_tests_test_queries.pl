% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_queries, [uk_pecr_breach_notification_profile_keys/1, uk_pecr_breach_notification_what_if/4]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [personal_data_breach_notification_status/3, breach_notification_verdict/4]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    uk_pecr_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, authority_required_individual_notification, breach_likely_to_adversely_affect_subscriber_or_user, protection_measures_demonstrated_to_authority, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, delay_justified_by_reasons, notification_describes_nature_of_breach, notification_describes_consequences_of_breach, notification_describes_measures_taken_or_proposed, communication_made_without_undue_delay, communication_describes_nature_of_breach, communication_gives_contact_point, communication_recommends_mitigation_measures].
test(eligibility_verdict_with_its_citation) :-
    uk_pecr_breach_notification_profile_for(breach_confirmed_at_10_hours, case(Profile, HoursElapsed)),
    findall(Verdict - Cites, breach_notification_verdict(Profile, HoursElapsed, Verdict, Cites), Solutions),
    Solutions == [eligible - [cite(uk_si_2003_2426_reg_5a_2)]].
test(obligation_surfacing_names_both_notifications) :-
    uk_pecr_breach_notification_profile_for(adverse_effect_without_protection, case(Profile, _)),
    findall(Result - Citations, personal_data_breach_notification_status(Profile, Result, Citations), Solutions),
    Solutions == [authority_and_individual_notification_due - [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]].
test(deadline_72_is_the_last_hour_in_time) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, case(Profile, _)),
    breach_notification_verdict(Profile, 72, InTimeVerdict, _),
    breach_notification_verdict(Profile, 73, LateVerdict, LateCites),
    InTimeVerdict == eligible,
    LateVerdict == notification_requirement_not_met(reasons_for_delay),
    LateCites == [cite(uk_si_2003_2426_reg_5a_3a)].
test(what_if_protection_is_not_demonstrated) :-
    uk_pecr_breach_notification_profile_for(adverse_effect_with_demonstrated_protection, case(Profile, _)),
    uk_pecr_breach_notification_what_if(Profile, protection_measures_demonstrated_to_authority, false, Result),
    Result == authority_and_individual_notification_due.
test(what_if_keeping_the_value_keeps_the_answer) :-
    uk_pecr_breach_notification_profile_for(adverse_effect_with_demonstrated_protection, case(Profile, _)),
    uk_pecr_breach_notification_what_if(Profile, protection_measures_demonstrated_to_authority, true, Result),
    Result == authority_notification_due.
test(what_if_gives_exactly_one_answer) :-
    uk_pecr_breach_notification_profile_for(no_adverse_effect_commission_only, case(Profile, _)),
    findall(Result, uk_pecr_breach_notification_what_if(Profile, authority_required_individual_notification, true, Result), Results),
    Results == [authority_and_individual_notification_due].
test(what_if_clears_a_duplicated_key) :-
    uk_pecr_breach_notification_profile_for(duplicate_breach_key, case(Profile, _)),
    uk_pecr_breach_notification_what_if(Profile, personal_data_breach_occurred, true, Result),
    Result == indeterminate([authority_required_individual_notification]).
test(what_if_with_a_value_outside_its_type_is_refused) :-
    uk_pecr_breach_notification_what_if([], protection_measures_demonstrated_to_authority, unsure, Result),
    Result == input_problems([wrong_type(protection_measures_demonstrated_to_authority)]).
test(the_input_check_through_the_query_layer) :-
    uk_pecr_breach_notification_input_problems([attribute(authority_required_individual_notification, unsure), attribute(stray, 1)], Problems),
    Problems == [wrong_type(authority_required_individual_notification), unknown_key(stray)].
test(the_input_check_of_a_good_profile_is_empty) :-
    uk_pecr_breach_notification_profile_for(in_time_at_72_hours, case(Profile, _)),
    uk_pecr_breach_notification_input_problems(Profile, Problems),
    Problems == [].

cp_test_names([profile_keys_are_the_contract_keys, eligibility_verdict_with_its_citation, obligation_surfacing_names_both_notifications, deadline_72_is_the_last_hour_in_time, what_if_protection_is_not_demonstrated, what_if_keeping_the_value_keeps_the_answer, what_if_gives_exactly_one_answer, what_if_clears_a_duplicated_key, what_if_with_a_value_outside_its_type_is_refused, the_input_check_through_the_query_layer, the_input_check_of_a_good_profile_is_empty]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
