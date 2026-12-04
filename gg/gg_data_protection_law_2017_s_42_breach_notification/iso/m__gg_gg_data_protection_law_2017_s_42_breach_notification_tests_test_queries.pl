% SPDX-License-Identifier: EUPL-1.2
:- module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_queries, [gg_data_protection_law_2017_s_42_breach_notification_profile_keys/1, gg_data_protection_law_2017_s_42_breach_notification_what_if/4, none_required/0, complete/0, start_of_hour/0]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_kernel, [gg_data_protection_law_2017_s_42_breach_notification_input_problems/2]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_gg_data_protection_law_2017_s_42_breach_notification, [gg_data_protection_law_2017_s_42_breach_notification_status/2, gg_data_protection_law_2017_s_42_breach_notification_checklist/2, gg_breach_authority_notice_period_end/3, gg_breach_authority_notice_time_and_form/3]).
:- use_module(m__gg_gg_data_protection_law_2017_s_42_breach_notification_fixtures, [gg_data_protection_law_2017_s_42_breach_notification_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_keys(ProfileKeys),
    ProfileKeys == [personal_data_breach_occurred, personal_data_breach, party_role, breach_unlikely_to_result_in_any_risk_to_significant_interests, breach_likely_to_pose_high_risk_to_significant_interests, appropriate_protection_measures_applied_to_affected_data, subsequent_measures_ensure_high_risk_no_longer_likely, communication_would_involve_disproportionate_effort, notification_given_in_writing, notification_made_as_soon_as_practicable, hours_from_awareness_to_notification, notification_within_72_hours_practicable, notification_describes_nature_of_breach, notification_gives_contact_point, notification_describes_likely_consequences, notification_describes_measures_taken_or_proposed, notification_explains_reasons_for_delay].
test(a_well_formed_fixture_has_no_problem) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_at_72_hours, Profile),
    findall(Problems, gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_badly_formed_fixture_has_its_problem) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(notice_hours_above_upper_bound, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_input_problems(Profile, [wrong_type(hours_from_awareness_to_notification)]).
test(the_eligibility_status_of_a_processor) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    findall(Status, gg_data_protection_law_2017_s_42_breach_notification_status(Profile, Status), Statuses),
    Statuses == [notification_duties_arise].
test(every_checklist_item_is_cited) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_no_exception, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_checklist(Profile, Items),
    length(Items, 5),
    maplist(cited_item, Items),
    member(item(controller_notifies_data_subject, met, cite(gg_dp_law_2017_s_43_p_1)), Items),
    member(item(processor_notifies_controller, unmet(not_due), cite(gg_dp_law_2017_s_42_p_1)), Items).
test(the_deadline_is_the_end_of_the_72_hours) :-
    gg_breach_authority_notice_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(missing_the_deadline_when_practicable_fails_the_notice) :-
    gg_breach_authority_notice_time_and_form([attribute(notification_given_in_writing, true), attribute(notification_made_as_soon_as_practicable, true), attribute(hours_from_awareness_to_notification, 73), attribute(notification_within_72_hours_practicable, true)], notice_requirements_not_met([later_than_72_hours_although_practicable]), _).
test(what_if_the_shared_key_goes_unsure) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_high_risk_no_exception, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, personal_data_breach_occurred, unsure, referred_to_lawyer).
test(what_if_the_risk_is_stated) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(controller_risk_not_stated, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, breach_unlikely_to_result_in_any_risk_to_significant_interests, true, notification_duties_arise).
test(what_if_overrides_a_present_key) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, personal_data_breach, false, no_notification_duty).
test(what_if_never_duplicates_the_key) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_no_breach, Profile),
    findall(Status, gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, personal_data_breach, true, Status), Statuses),
    Statuses == [notification_duties_arise].
test(what_if_rejects_a_bad_value) :-
    gg_data_protection_law_2017_s_42_breach_notification_profile_for(processor_aware_of_breach, Profile),
    gg_data_protection_law_2017_s_42_breach_notification_what_if(Profile, breach_likely_to_pose_high_risk_to_significant_interests, maybe, input_rejected).
test(the_result_vocabulary_is_reachable) :-
    none_required,
    complete,
    start_of_hour.

cited_item(item(_Duty, _Status, cite(_CitationKey))).

cp_test_names([profile_keys_are_the_contract_keys, a_well_formed_fixture_has_no_problem, a_badly_formed_fixture_has_its_problem, the_eligibility_status_of_a_processor, every_checklist_item_is_cited, the_deadline_is_the_end_of_the_72_hours, missing_the_deadline_when_practicable_fails_the_notice, what_if_the_shared_key_goes_unsure, what_if_the_risk_is_stated, what_if_overrides_a_present_key, what_if_never_duplicates_the_key, what_if_rejects_a_bad_value, the_result_vocabulary_is_reachable]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
