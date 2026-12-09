% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_pecr_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_pecr_breach_notification_uk_pecr_breach_notification, [personal_data_breach_notification_status/3, breach_notification_verdict/4, authority_notification_content_check/3, subscriber_or_user_notification_check/3, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_position/3, uk_pecr_breach_notification_status/2, uk_pecr_breach_notification_status_values/1]).
:- use_module(m__uk_uk_pecr_breach_notification_kernel, [uk_pecr_breach_notification_input_problems/2]).
:- use_module(m__uk_uk_pecr_breach_notification_fixtures, [uk_pecr_breach_notification_profile_for/2]).

test(status_both_due_holds_with_the_result_bound) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    personal_data_breach_notification_status(Profile, authority_and_individual_notification_due, [cite(uk_si_2003_2426_reg_5a_2), cite(uk_si_2003_2426_reg_5a_3)]).
test(status_commission_only_holds_with_the_result_bound) :-
    uk_pecr_breach_notification_profile_for(fixture_protection_demonstrated, Profile),
    personal_data_breach_notification_status(Profile, authority_notification_due, [cite(uk_si_2003_2426_reg_5a_2)]).
test(status_not_applicable_holds_with_the_result_bound) :-
    uk_pecr_breach_notification_profile_for(fixture_no_breach, Profile),
    personal_data_breach_notification_status(Profile, not_applicable, [cite(uk_si_2003_2426_reg_5a_2)]).
test(projected_status_holds_with_the_status_bound) :-
    uk_pecr_breach_notification_profile_for(fixture_commission_required, Profile),
    uk_pecr_breach_notification_status(Profile, authority_and_individual_notification_due).
test(verdict_holds_with_hours_and_verdict_bound) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 72, eligible, [cite(uk_si_2003_2426_reg_5a_2)]).
test(late_verdict_holds_with_the_requirement_bound) :-
    uk_pecr_breach_notification_profile_for(fixture_late_with_unjustified_reasons, Profile),
    breach_notification_verdict(Profile, 73, notification_requirement_not_met(within_72_hours_where_feasible), [cite(uk_si_2003_2426_reg_5a_2)]).
test(content_check_holds_with_the_result_bound) :-
    uk_pecr_breach_notification_profile_for(fixture_content_missing_consequences, Profile),
    authority_notification_content_check(Profile, requirements_not_met([consequences_of_breach]), [cite(uk_si_2003_2426_reg_5a_4)]).
test(subscriber_check_holds_with_the_result_bound) :-
    uk_pecr_breach_notification_profile_for(fixture_subscriber_late_missing_contact, Profile),
    subscriber_or_user_notification_check(Profile, requirements_not_met([without_undue_delay, contact_point]), [cite(uk_si_2003_2426_reg_5a_3), cite(uk_si_2003_2426_reg_5a_5)]).
test(own_end_holds_with_the_end_bound) :-
    authority_notification_period_end(date(2026, 10, 2), 17, period_end(date(2026, 10, 5), 18)).
test(other_reading_holds_with_reading_and_end_bound) :-
    notification_period_end_other_reading(date(2026, 10, 2), 17, drafters_reading(start_of_hour), period_end(date(2026, 10, 5), 17)).
test(position_holds_with_the_position_bound) :-
    notification_position(40, within_72_hours, [cite(uk_si_2003_2426_reg_5a_2)]).
test(an_unknown_key_is_refused_by_the_status_query) :-
    uk_pecr_breach_notification_profile_for(fixture_unknown_key, Profile),
    personal_data_breach_notification_status(Profile, input_problems([unknown_key(incident_reference)]), []).
test(a_duplicate_key_is_refused_by_the_verdict_query) :-
    uk_pecr_breach_notification_profile_for(fixture_duplicate_key, Profile),
    breach_notification_verdict(Profile, 10, input_problems([duplicate_key(personal_data_breach_occurred)]), []).
test(the_contradictory_pair_is_refused_by_a_query_that_does_not_read_it) :-
    uk_pecr_breach_notification_profile_for(fixture_contradictory_pair, Profile),
    authority_notification_content_check(Profile, input_problems([contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]), []).
test(a_term_that_is_not_a_list_is_refused_by_the_subscriber_check) :-
    subscriber_or_user_notification_check(not_a_profile, input_problems([wrong_type(profile)]), []).
test(an_element_that_is_not_an_attribute_is_refused) :-
    personal_data_breach_notification_status([attribute(personal_data_breach_occurred, true), breach], input_problems([wrong_type(profile)]), []).
test(an_unbound_key_is_returned_as_given) :-
    personal_data_breach_notification_status([attribute(UnboundKey, anything)], Result, []),
    Result == input_problems([unknown_key(UnboundKey)]).
test(a_number_for_a_judgement_is_a_wrong_type) :-
    personal_data_breach_notification_status([attribute(personal_data_breach_occurred, 1)], input_problems([wrong_type(personal_data_breach_occurred)]), []).
test(unsure_for_a_boolean_is_a_wrong_type) :-
    personal_data_breach_notification_status([attribute(authority_required_individual_notification, unsure)], input_problems([wrong_type(authority_required_individual_notification)]), []).
test(the_input_check_reports_the_contradictory_pair) :-
    uk_pecr_breach_notification_profile_for(fixture_contradictory_pair, Profile),
    uk_pecr_breach_notification_input_problems(Profile, [contradictory_inputs([delay_justified_by_reasons, notification_accompanied_by_reasons_for_delay])]).
test(an_unbound_hour_count_is_refused_by_the_verdict) :-
    breach_notification_verdict([], _UnboundHours, input_problems([wrong_type(hours_elapsed)]), []).
test(an_atom_hour_count_is_refused_after_the_profile_problems) :-
    breach_notification_verdict([attribute(incident_reference, x)], soon, input_problems([unknown_key(incident_reference), wrong_type(hours_elapsed)]), []).
test(the_position_refuses_a_negative_count) :-
    notification_position(-1, input_problems([wrong_type(hours_elapsed)]), []).
test(the_position_refuses_a_float) :-
    notification_position(72.0, input_problems([wrong_type(hours_elapsed)]), []).
test(the_position_refuses_an_unbound_count) :-
    notification_position(_UnboundHours, input_problems([wrong_type(hours_elapsed)]), []).
test(the_own_end_refuses_an_hour_above_twenty_three) :-
    authority_notification_period_end(date(2026, 12, 1), 24, input_problems([wrong_type(awareness_hour)])).
test(the_own_end_refuses_a_list_for_a_date) :-
    authority_notification_period_end([2026, 12, 1], 10, input_problems([wrong_type(awareness_date)])).
test(the_own_end_refuses_a_thirty_first_of_april) :-
    authority_notification_period_end(date(2026, 4, 31), 10, input_problems([wrong_type(awareness_date)])).
test(the_other_reading_refuses_the_last_day_at_hour_zero_with_its_reading) :-
    notification_period_end_other_reading(date(9999, 12, 31), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(the_other_reading_refuses_both_arguments_in_order) :-
    notification_period_end_other_reading(date(2026, 13, 1), -1, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])).

test(every_other_bound_status_is_rejected, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_due_both, Profile),
    uk_pecr_breach_notification_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, authority_and_individual_notification_due),
    uk_pecr_breach_notification_status(Profile, Other).
test(verdict_with_a_wrong_bound_verdict_fails, fail) :-
    uk_pecr_breach_notification_profile_for(fixture_notified_without_undue_delay, Profile),
    breach_notification_verdict(Profile, 72, ineligible, _Cites).

cp_test_names([status_both_due_holds_with_the_result_bound, status_commission_only_holds_with_the_result_bound, status_not_applicable_holds_with_the_result_bound, projected_status_holds_with_the_status_bound, verdict_holds_with_hours_and_verdict_bound, late_verdict_holds_with_the_requirement_bound, content_check_holds_with_the_result_bound, subscriber_check_holds_with_the_result_bound, own_end_holds_with_the_end_bound, other_reading_holds_with_reading_and_end_bound, position_holds_with_the_position_bound, an_unknown_key_is_refused_by_the_status_query, a_duplicate_key_is_refused_by_the_verdict_query, the_contradictory_pair_is_refused_by_a_query_that_does_not_read_it, a_term_that_is_not_a_list_is_refused_by_the_subscriber_check, an_element_that_is_not_an_attribute_is_refused, an_unbound_key_is_returned_as_given, a_number_for_a_judgement_is_a_wrong_type, unsure_for_a_boolean_is_a_wrong_type, the_input_check_reports_the_contradictory_pair, an_unbound_hour_count_is_refused_by_the_verdict, an_atom_hour_count_is_refused_after_the_profile_problems, the_position_refuses_a_negative_count, the_position_refuses_a_float, the_position_refuses_an_unbound_count, the_own_end_refuses_an_hour_above_twenty_three, the_own_end_refuses_a_list_for_a_date, the_own_end_refuses_a_thirty_first_of_april, the_other_reading_refuses_the_last_day_at_hour_zero_with_its_reading, the_other_reading_refuses_both_arguments_in_order]).
cp_test_fail_names([every_other_bound_status_is_rejected, verdict_with_a_wrong_bound_verdict_fails]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
