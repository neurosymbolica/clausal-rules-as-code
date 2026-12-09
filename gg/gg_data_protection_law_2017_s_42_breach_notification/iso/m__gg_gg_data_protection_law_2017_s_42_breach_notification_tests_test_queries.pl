% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_queries, [gg_data_protection_law_2017_s_42_breach_notification_profile_keys/1, gg_data_protection_law_2017_s_42_breach_notification_what_if/4]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [personal_data_breach_occurred, personal_data_breach, party_role, breach_unlikely_to_result_in_any_risk_to_significant_interests, breach_likely_to_pose_high_risk_to_significant_interests, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_given_in_writing, notification_made_as_soon_as_practicable, hours_from_awareness_to_notification, notification_within_72_hours_practicable, notification_describes_nature_of_breach, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_explains_reasons_for_delay].
test(every_schema_key_alone_is_well_formed_when_true) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_keys(ProfileKeys),
    findall(ProfileKey, (member(ProfileKey, ProfileKeys), gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(ProfileKey, true)], [])), WellFormedKeys),
    length(WellFormedKeys, 15).
test(the_reexported_check_finds_an_unknown_key) :-
    gg_data_protection_law_2017_s_42_breach_notification_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(what_if_stating_high_risk_false_settles_the_answer) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_not_stated, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, breach_likely_to_pose_high_risk_to_significant_interests, false, required).
test(what_if_the_shared_key_is_false) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, personal_data_breach_occurred, false, not_a_personal_data_breach).
test(what_if_the_breach_is_unsure) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_unlikely_any_risk, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, personal_data_breach, unsure, needs_legal_review).
test(what_if_repairs_a_duplicate_key) :-
    gg_data_protection_law_2017_s_42_breach_notification_what_if([attribute(personal_data_breach, true), attribute(party_role, controller), attribute(party_role, processor)], party_role, processor, required).
test(what_if_has_exactly_one_answer) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_role_typed_unsure, Profile),
    findall(NewStatus, gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, party_role, controller, NewStatus), Statuses),
    Statuses == [required].

test(what_if_does_not_answer_for_a_non_list, fail) :-
    gg_data_protection_law_2017_s_42_breach_notification_what_if(not_a_profile, party_role, controller, _).

cp_test_names([profile_keys_are_the_contract_keys, every_schema_key_alone_is_well_formed_when_true, the_reexported_check_finds_an_unknown_key, what_if_stating_high_risk_false_settles_the_answer, what_if_the_shared_key_is_false, what_if_the_breach_is_unsure, what_if_repairs_a_duplicate_key, what_if_has_exactly_one_answer]).
cp_test_fail_names([what_if_does_not_answer_for_a_non_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
