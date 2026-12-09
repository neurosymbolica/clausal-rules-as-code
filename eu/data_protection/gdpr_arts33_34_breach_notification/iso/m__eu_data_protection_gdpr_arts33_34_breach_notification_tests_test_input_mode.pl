% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_arts33_34_breach_notification_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_breach_notification_verdict, [breach_notification_verdict/4, breach_notification_verdict_status/2, breach_notification_verdict_status_values/1, notification_obligation/2, reporting_obligation/2, authority_notification_deadline/3, authority_notification_period_end/3, notification_period_end_other_reading/4, notification_timing/5, authority_notification_content_check/2, data_subject_communication_check/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_fixtures, [gdpr_arts33_34_breach_notification_assess/2]).
:- use_module(m__eu_data_protection_gdpr_arts33_34_breach_notification_kernel, [gdpr_arts33_34_breach_notification_input_problems/2]).

test(eligible_holds_with_the_verdict_bound) :-
    gdpr_arts33_34_breach_notification_assess(timely_notification_without_undue_delay, breach_notification_verdict_verdict(eligible, [cite(eu_reg_2016_679_art_33_1)])).
test(ineligible_holds_with_the_verdict_bound) :-
    breach_notification_verdict([attribute(breach_unlikely_to_result_in_risk, true)], 500, ineligible, [cite(eu_reg_2016_679_art_33_1)]).
test(not_a_personal_data_breach_holds_with_the_verdict_bound) :-
    gdpr_arts33_34_breach_notification_assess(incident_not_a_personal_data_breach, breach_notification_verdict_verdict(not_a_personal_data_breach, [cite(eu_reg_2016_679_art_4_12)])).
test(undue_delay_holds_with_the_verdict_bound) :-
    gdpr_arts33_34_breach_notification_assess(timely_notification_unduly_delayed, breach_notification_verdict_verdict(notification_requirement_not_met(without_undue_delay), [cite(eu_reg_2016_679_art_33_1)])).
test(missing_reasons_holds_with_the_verdict_bound) :-
    gdpr_arts33_34_breach_notification_assess(late_notification_without_reasons, breach_notification_verdict_verdict(notification_requirement_not_met(reasons_for_delay), [cite(eu_reg_2016_679_art_33_1)])).
test(a_missing_key_holds_with_the_status_bound) :-
    gdpr_arts33_34_breach_notification_assess(one_hour_past_the_period_without_reasons_key, breach_notification_verdict_verdict(indeterminate([notification_accompanied_by_reasons_for_delay]), [])).
test(the_timely_case_has_the_status_eligible) :-
    breach_notification_verdict_status(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 72), eligible).
test(a_processor_list_holds_bound) :-
    notification_obligation([attribute(party_role, processor)], [notify_controller(cite(eu_reg_2016_679_art_33_2))]).
test(the_reporting_list_holds_bound) :-
    reporting_obligation([attribute(party_role, controller), attribute(breach_unlikely_to_result_in_risk, true)], [no_notification_required(cite(eu_reg_2016_679_art_33_1)), document_breach(cite(eu_reg_2016_679_art_33_5))]).
test(an_unbound_profile_is_refused_by_the_verdict) :-
    breach_notification_verdict(_, 10, input_problems([wrong_type(profile)]), []).
test(a_non_list_profile_and_a_negative_hour_are_both_named) :-
    breach_notification_verdict(profile, -3, input_problems([wrong_type(profile), wrong_type(hours_elapsed)]), []).
test(an_unbound_hours_elapsed_is_wrong_type) :-
    breach_notification_verdict([], _, input_problems([wrong_type(hours_elapsed)]), []).
test(a_key_outside_the_contract_is_unknown) :-
    notification_obligation([attribute(colour, red)], input_problems([unknown_key(colour)])).
test(a_number_key_is_unknown_as_given) :-
    notification_obligation([attribute(42, anything)], Obligation),
    Obligation == input_problems([unknown_key(42)]).
test(a_repeated_key_is_a_duplicate_for_the_reporting_query) :-
    reporting_obligation([attribute(party_role, controller), attribute(party_role, processor)], input_problems([duplicate_key(party_role)])).
test(a_malformed_value_comes_before_a_false_breach_key) :-
    authority_notification_content_check([attribute(personal_data_breach_occurred, false), attribute(notification_describes_nature_of_breach, maybe)], input_problems([wrong_type(notification_describes_nature_of_breach)])).
test(a_contradictory_pair_is_refused_by_the_communication_check) :-
    data_subject_communication_check([attribute(breach_unlikely_to_result_in_risk, true), attribute(breach_likely_to_result_in_high_risk, true)], input_problems([contradictory_inputs([breach_unlikely_to_result_in_risk, breach_likely_to_result_in_high_risk])])).
test(the_input_check_names_a_wrong_role) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, auditor)], [wrong_type(party_role)]).
test(an_absent_breach_key_is_no_problem) :-
    gdpr_arts33_34_breach_notification_input_problems([attribute(party_role, controller)], []).
test(a_day_that_does_not_exist_is_wrong_type) :-
    authority_notification_deadline(date(2025, 2, 29), input_problems([wrong_type(awareness_date)]), 72).
test(an_unbound_awareness_date_is_wrong_type) :-
    authority_notification_deadline(_, input_problems([wrong_type(awareness_date)]), 72).
test(both_period_arguments_at_fault_are_named) :-
    authority_notification_period_end(date(2025, 13, 1), 24, input_problems([wrong_type(awareness_date), wrong_type(awareness_hour)])).
test(the_other_reading_refuses_the_last_days_of_9999) :-
    notification_period_end_other_reading(date(9999, 12, 30), 0, drafters_reading(start_of_hour), input_problems([wrong_type(awareness_date)])).
test(a_send_on_the_last_day_of_9999_is_accepted) :-
    notification_timing(date(9999, 12, 28), 5, date(9999, 12, 31), 23, timing_position(after_period, same_on_other_reading)).
test(a_send_hour_of_24_is_wrong_type) :-
    notification_timing(date(2026, 1, 10), 10, date(2026, 1, 12), 24, input_problems([wrong_type(sent_hour)])).

test(every_other_bound_status_is_rejected, fail) :-
    breach_notification_verdict_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, eligible),
    breach_notification_verdict_status(case([attribute(breach_unlikely_to_result_in_risk, false), attribute(notification_made_without_undue_delay, true)], 72), Other).
test(a_processor_is_not_told_to_notify_the_authority, fail) :-
    notification_obligation([attribute(party_role, processor)], [notify_supervisory_authority(_)|_]).

cp_test_names([eligible_holds_with_the_verdict_bound, ineligible_holds_with_the_verdict_bound, not_a_personal_data_breach_holds_with_the_verdict_bound, undue_delay_holds_with_the_verdict_bound, missing_reasons_holds_with_the_verdict_bound, a_missing_key_holds_with_the_status_bound, the_timely_case_has_the_status_eligible, a_processor_list_holds_bound, the_reporting_list_holds_bound, an_unbound_profile_is_refused_by_the_verdict, a_non_list_profile_and_a_negative_hour_are_both_named, an_unbound_hours_elapsed_is_wrong_type, a_key_outside_the_contract_is_unknown, a_number_key_is_unknown_as_given, a_repeated_key_is_a_duplicate_for_the_reporting_query, a_malformed_value_comes_before_a_false_breach_key, a_contradictory_pair_is_refused_by_the_communication_check, the_input_check_names_a_wrong_role, an_absent_breach_key_is_no_problem, a_day_that_does_not_exist_is_wrong_type, an_unbound_awareness_date_is_wrong_type, both_period_arguments_at_fault_are_named, the_other_reading_refuses_the_last_days_of_9999, a_send_on_the_last_day_of_9999_is_accepted, a_send_hour_of_24_is_wrong_type]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_processor_is_not_told_to_notify_the_authority]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
