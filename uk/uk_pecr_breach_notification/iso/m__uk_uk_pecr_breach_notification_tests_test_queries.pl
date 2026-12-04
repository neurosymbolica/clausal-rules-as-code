% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_queries, [uk_pecr_breach_notification_profile_keys/1, uk_pecr_breach_notification_what_if/4]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_period_end/3]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    uk_pecr_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, authority_required_individual_notification, breach_likely_to_adversely_affect_subscriber_or_user, protection_measures_demonstrated_to_authority, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, delay_justified_by_reasons, notification_describes_nature_of_breach, notification_describes_consequences_of_breach, notification_describes_measures_taken_or_proposed, communication_made_without_undue_delay, communication_describes_nature_of_breach, communication_gives_contact_point, communication_recommends_mitigation_measures].
test(eligibility_query_answers_once) :-
    uk_pecr_breach_notification_profile_for(late_reasons_not_justified, Profile),
    findall(Verdict, breach_notification_verdict(Profile, 90, Verdict, _), Verdicts),
    Verdicts == [notification_requirement_not_met(within_72_hours_where_feasible)].
test(obligation_query_answers_once) :-
    uk_pecr_breach_notification_profile_for(commission_required, Profile),
    findall(Result, personal_data_breach_notification_status(Profile, Result, _), Results),
    Results == [authority_and_individual_notification_due].
test(deadline_query_answers_once) :-
    findall(PeriodEnd, authority_notification_period_end(date(2027, 2, 27), 22, PeriodEnd), PeriodEnds),
    PeriodEnds == [period_end(date(2027, 3, 2), 23)].
test(what_if_withdraws_the_commission_requirement) :-
    uk_pecr_breach_notification_profile_for(commission_required, Profile),
    findall(Status, uk_pecr_breach_notification_what_if(Profile, authority_required_individual_notification, false, Status), Statuses),
    Statuses == [authority_notification_due].
test(what_if_makes_the_person_a_provider) :-
    uk_pecr_breach_notification_profile_for(not_a_service_provider, Profile),
    findall(Status, uk_pecr_breach_notification_what_if(Profile, breach_provider_of_public_electronic_communications_service, true, Status), Statuses),
    Statuses == [authority_and_individual_notification_due].
test(what_if_to_unsure_refers) :-
    uk_pecr_breach_notification_profile_for(commission_required, Profile),
    findall(Status, uk_pecr_breach_notification_what_if(Profile, personal_data_breach_occurred, unsure, Status), Statuses),
    Statuses = [needs_legal_review(open_textured(personal_data_breach_occurred, cite(uk_si_2003_2426_reg_2_1)), _)].
test(what_if_to_a_wrong_value_is_refused) :-
    uk_pecr_breach_notification_profile_for(commission_required, Profile),
    findall(Status, uk_pecr_breach_notification_what_if(Profile, authority_required_individual_notification, unsure, Status), Statuses),
    Statuses == [input_problems([wrong_type(authority_required_individual_notification)])].
test(input_check_well_formed) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    uk_pecr_breach_notification_input_problems(Profile, []).
test(input_check_orders_its_problems) :-
    findall(Problems, uk_pecr_breach_notification_input_problems([attribute(color, red), attribute(personal_data_breach_occurred, true), attribute(personal_data_breach_occurred, true), attribute(breach_provider_of_public_electronic_communications_service, maybe), attribute(color, blue)], Problems), Answers),
    Answers == [[wrong_type(breach_provider_of_public_electronic_communications_service), duplicate_key(personal_data_breach_occurred), unknown_key(color)]].
test(input_check_non_attribute_element) :-
    uk_pecr_breach_notification_input_problems([attribute(personal_data_breach_occurred, true), personal_data_breach_occurred], [wrong_type(profile)]).
test(input_check_unbound_key_is_unknown) :-
    uk_pecr_breach_notification_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(ReportedKey)],
    ReportedKey == UnboundKey.

cp_test_names([profile_keys_are_the_contract_keys, eligibility_query_answers_once, obligation_query_answers_once, deadline_query_answers_once, what_if_withdraws_the_commission_requirement, what_if_makes_the_person_a_provider, what_if_to_unsure_refers, what_if_to_a_wrong_value_is_refused, input_check_well_formed, input_check_orders_its_problems, input_check_non_attribute_element, input_check_unbound_key_is_unknown]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
