% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_queries, [uk_pecr_breach_notification_profile_keys/1, uk_pecr_breach_notification_what_if/4]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    uk_pecr_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [breach_provider_of_public_electronic_communications_service, personal_data_breach_occurred, authority_required_individual_notification, breach_likely_to_adversely_affect_subscriber_or_user, protection_measures_demonstrated_to_authority, notification_made_without_undue_delay, notification_accompanied_by_reasons_for_delay, delay_justified_by_reasons, notification_describes_nature_of_breach, notification_describes_consequences_of_breach, notification_describes_measures_taken_or_proposed, communication_made_without_undue_delay, communication_describes_nature_of_breach, communication_gives_contact_point, communication_recommends_mitigation_measures].
test(the_input_check_accepts_a_fixture) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    uk_pecr_breach_notification_input_problems(Profile, []).
test(the_input_check_names_a_duplicate) :-
    uk_pecr_breach_notification_profile_for(fixture_duplicate_key, Profile),
    uk_pecr_breach_notification_input_problems(Profile, [duplicate_key(personal_data_breach_occurred)]).
test(what_if_demonstrated_protection_owes_the_commission_only) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    uk_pecr_breach_notification_what_if(Profile, protection_measures_demonstrated_to_authority, true, authority_notification_due).
test(what_if_the_commission_requires_it_owes_both) :-
    uk_pecr_breach_notification_profile_for(fixture_protection_demonstrated, Profile),
    uk_pecr_breach_notification_what_if(Profile, authority_required_individual_notification, true, authority_and_individual_notification_due).
test(what_if_not_a_provider_is_not_applicable) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    uk_pecr_breach_notification_what_if(Profile, breach_provider_of_public_electronic_communications_service, false, not_applicable).
test(what_if_an_unsure_provider_is_referred) :-
    uk_pecr_breach_notification_profile_for(fixture_provider_no_effect, Profile),
    uk_pecr_breach_notification_what_if(Profile, breach_provider_of_public_electronic_communications_service, unsure, needs_legal_review(open_textured(breach_provider_of_public_electronic_communications_service, cite(uk_si_2003_2426_reg_5a_1)), _Context)).
test(what_if_a_value_outside_the_type_is_refused) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    uk_pecr_breach_notification_what_if(Profile, protection_measures_demonstrated_to_authority, unsure, input_problems([wrong_type(protection_measures_demonstrated_to_authority)])).
test(what_if_clears_a_duplicate_key) :-
    uk_pecr_breach_notification_profile_for(fixture_duplicate_key, Profile),
    uk_pecr_breach_notification_what_if(Profile, personal_data_breach_occurred, false, not_applicable).
test(what_if_has_exactly_one_answer) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    findall(NewStatus, uk_pecr_breach_notification_what_if(Profile, authority_required_individual_notification, true, NewStatus), Answers),
    Answers == [authority_and_individual_notification_due].

test(what_if_demonstrated_protection_does_not_owe_both, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    uk_pecr_breach_notification_what_if(Profile, protection_measures_demonstrated_to_authority, true, authority_and_individual_notification_due).

cp_test_names([profile_keys_are_the_contract_keys, the_input_check_accepts_a_fixture, the_input_check_names_a_duplicate, what_if_demonstrated_protection_owes_the_commission_only, what_if_the_commission_requires_it_owes_both, what_if_not_a_provider_is_not_applicable, what_if_an_unsure_provider_is_referred, what_if_a_value_outside_the_type_is_refused, what_if_clears_a_duplicate_key, what_if_has_exactly_one_answer]).
cp_test_fail_names([what_if_demonstrated_protection_does_not_owe_both]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
