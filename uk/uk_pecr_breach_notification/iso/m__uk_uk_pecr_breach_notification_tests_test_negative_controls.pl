% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_status_values/1, personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    uk_pecr_breach_notification_status_values(StatusValues),
    StatusValues = [_, _|_].
test(the_status_atoms_are_the_order_atoms) :-
    uk_pecr_breach_notification_status_values(StatusValues),
    StatusValues == [authority_and_individual_notification_due, authority_notification_due, not_applicable].
test(the_baseline_profile_yields_exactly_one_status) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    findall(Status, uk_pecr_breach_notification_status(Profile, Status), [_]).
test(likely_unprotected_both_due) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    uk_pecr_breach_notification_status(Profile, authority_and_individual_notification_due).
test(likely_protected_authority_only) :-
    uk_pecr_breach_notification_profile_for(likely_harm_protected, Profile),
    uk_pecr_breach_notification_status(Profile, authority_notification_due).
test(commission_required_both_due) :-
    uk_pecr_breach_notification_profile_for(commission_required, Profile),
    uk_pecr_breach_notification_status(Profile, authority_and_individual_notification_due).
test(no_commission_requirement_authority_only) :-
    uk_pecr_breach_notification_profile_for(no_commission_requirement, Profile),
    uk_pecr_breach_notification_status(Profile, authority_notification_due).
test(not_a_provider_not_applicable) :-
    uk_pecr_breach_notification_profile_for(not_a_service_provider, Profile),
    uk_pecr_breach_notification_status(Profile, not_applicable).
test(no_breach_not_applicable) :-
    uk_pecr_breach_notification_profile_for(no_personal_data_breach, Profile),
    personal_data_breach_notification_status(Profile, not_applicable, _).
test(not_a_provider_ineligible) :-
    uk_pecr_breach_notification_profile_for(not_a_service_provider, Profile),
    breach_notification_verdict(Profile, 10, ineligible, _).
test(seventy_two_hours_eligible) :-
    uk_pecr_breach_notification_profile_for(late_without_reasons, Profile),
    breach_notification_verdict(Profile, 72, eligible, _).
test(seventy_three_hours_reasons_for_delay) :-
    uk_pecr_breach_notification_profile_for(late_without_reasons, Profile),
    breach_notification_verdict(Profile, 73, notification_requirement_not_met(reasons_for_delay), _).
test(unduly_delayed_in_time_fails_undue_delay) :-
    uk_pecr_breach_notification_profile_for(unduly_delayed_in_time, Profile),
    breach_notification_verdict(Profile, 72, notification_requirement_not_met(without_undue_delay), _).
test(unjustified_reasons_fail_where_feasible) :-
    uk_pecr_breach_notification_profile_for(late_reasons_not_justified, Profile),
    breach_notification_verdict(Profile, 73, notification_requirement_not_met(within_72_hours_where_feasible), _).
test(justified_reasons_eligible) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    breach_notification_verdict(Profile, 73, eligible, _).
test(content_complete_all_met) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    authority_notification_content_check(Profile, all_requirements_met, _).
test(content_missing_consequences_listed) :-
    uk_pecr_breach_notification_profile_for(content_missing_consequences, Profile),
    authority_notification_content_check(Profile, requirements_not_met([consequences_of_breach]), _).
test(subscriber_complete_all_met) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    subscriber_or_user_notification_check(Profile, all_requirements_met, _).
test(subscriber_late_items_listed) :-
    uk_pecr_breach_notification_profile_for(communication_late_without_contact, Profile),
    subscriber_or_user_notification_check(Profile, requirements_not_met([without_undue_delay, contact_point]), _).
test(own_end_is_the_next_hour) :-
    authority_notification_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 11)).
test(other_end_is_the_hour_of_awareness) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 10)).
test(no_extension_for_a_weekend) :-
    authority_notification_period_end(date(2026, 12, 4), 18, period_end(date(2026, 12, 7), 19)).
test(twenty_eight_december_9999_is_answered) :-
    authority_notification_period_end(date(9999, 12, 28), 23, period_end(date(9999, 12, 31), 24)).
test(twenty_nine_december_9999_is_refused) :-
    authority_notification_period_end(date(9999, 12, 29), 0, input_problems([wrong_type(awareness_date)])).
test(contradictory_pair_is_a_problem) :-
    uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, false)], [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
test(consistent_pair_is_no_problem) :-
    uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, true)], []).

test(the_baseline_profile_yields_no_other_table_status, fail) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    findall(Status, uk_pecr_breach_notification_status(Profile, Status), [BaselineStatus]),
    uk_pecr_breach_notification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uk_pecr_breach_notification_status(Profile, Other).
test(likely_protected_is_not_both_due, fail) :-
    uk_pecr_breach_notification_profile_for(likely_harm_protected, Profile),
    uk_pecr_breach_notification_status(Profile, authority_and_individual_notification_due).
test(no_commission_requirement_is_not_both_due, fail) :-
    uk_pecr_breach_notification_profile_for(no_commission_requirement, Profile),
    uk_pecr_breach_notification_status(Profile, authority_and_individual_notification_due).
test(a_provider_with_a_breach_is_applicable, fail) :-
    uk_pecr_breach_notification_profile_for(commission_required, Profile),
    uk_pecr_breach_notification_status(Profile, not_applicable).
test(no_breach_is_not_authority_due, fail) :-
    uk_pecr_breach_notification_profile_for(no_personal_data_breach, Profile),
    personal_data_breach_notification_status(Profile, authority_notification_due, _).
test(a_provider_in_time_is_not_ineligible, fail) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    breach_notification_verdict(Profile, 10, ineligible, _).
test(seventy_three_hours_not_eligible, fail) :-
    uk_pecr_breach_notification_profile_for(late_without_reasons, Profile),
    breach_notification_verdict(Profile, 73, eligible, _).
test(prompt_notification_does_not_fail_undue_delay, fail) :-
    uk_pecr_breach_notification_profile_for(late_without_reasons, Profile),
    breach_notification_verdict(Profile, 72, notification_requirement_not_met(without_undue_delay), _).
test(justified_reasons_do_not_fail_where_feasible, fail) :-
    uk_pecr_breach_notification_profile_for(likely_harm_unprotected, Profile),
    breach_notification_verdict(Profile, 73, notification_requirement_not_met(within_72_hours_where_feasible), _).
test(content_missing_consequences_not_all_met, fail) :-
    uk_pecr_breach_notification_profile_for(content_missing_consequences, Profile),
    authority_notification_content_check(Profile, all_requirements_met, _).
test(subscriber_late_not_all_met, fail) :-
    uk_pecr_breach_notification_profile_for(communication_late_without_contact, Profile),
    subscriber_or_user_notification_check(Profile, all_requirements_met, _).
test(own_end_is_not_the_hour_of_awareness, fail) :-
    authority_notification_period_end(date(2026, 12, 1), 10, period_end(date(2026, 12, 4), 10)).
test(other_end_is_not_the_next_hour, fail) :-
    notification_period_end_other_reading(date(2026, 12, 1), 10, drafters_reading(start_of_hour), period_end(date(2026, 12, 4), 11)).
test(a_weekend_does_not_move_the_end, fail) :-
    authority_notification_period_end(date(2026, 12, 4), 18, period_end(date(2026, 12, 8), 19)).
test(consistent_pair_is_not_contradictory, fail) :-
    uk_pecr_breach_notification_input_problems([attribute(delay_justified_by_reasons, true), attribute(notification_accompanied_by_reasons_for_delay, true)], [contradictory_inputs(_)]).

cp_test_names([the_status_table_has_a_near_miss_atom, the_status_atoms_are_the_order_atoms, the_baseline_profile_yields_exactly_one_status, likely_unprotected_both_due, likely_protected_authority_only, commission_required_both_due, no_commission_requirement_authority_only, not_a_provider_not_applicable, no_breach_not_applicable, not_a_provider_ineligible, seventy_two_hours_eligible, seventy_three_hours_reasons_for_delay, unduly_delayed_in_time_fails_undue_delay, unjustified_reasons_fail_where_feasible, justified_reasons_eligible, content_complete_all_met, content_missing_consequences_listed, subscriber_complete_all_met, subscriber_late_items_listed, own_end_is_the_next_hour, other_end_is_the_hour_of_awareness, no_extension_for_a_weekend, twenty_eight_december_9999_is_answered, twenty_nine_december_9999_is_refused, contradictory_pair_is_a_problem, consistent_pair_is_no_problem]).
cp_test_fail_names([the_baseline_profile_yields_no_other_table_status, likely_protected_is_not_both_due, no_commission_requirement_is_not_both_due, a_provider_with_a_breach_is_applicable, no_breach_is_not_authority_due, a_provider_in_time_is_not_ineligible, seventy_three_hours_not_eligible, prompt_notification_does_not_fail_undue_delay, justified_reasons_do_not_fail_where_feasible, content_missing_consequences_not_all_met, subscriber_late_not_all_met, own_end_is_not_the_hour_of_awareness, other_end_is_not_the_next_hour, a_weekend_does_not_move_the_end, consistent_pair_is_not_contradictory]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
