% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_cra_art14_manufacturer_reporting_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_cra_art14_manufacturer_reporting_cra_art14_manufacturer_reporting, [cra_art14_manufacturer_reporting_status/2, cra_art14_manufacturer_reporting_status_values/1, severe_incident_status/3, manufacturer_reporting_steps/4, manufacturer_reporting_step_timeliness/5]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_kernel, [cra_art14_manufacturer_reporting_input_problems/2]).
:- use_module(m__eu_cra_art14_manufacturer_reporting_fixtures, [cra_art14_manufacturer_reporting_profile_for/2]).

test(severe_holds_with_the_verdict_bound) :-
    cra_art14_manufacturer_reporting_profile_for(severe_by_limb_a, Profile),
    cra_art14_manufacturer_reporting_status(Profile, severe).
test(not_severe_holds_with_the_verdict_bound) :-
    cra_art14_manufacturer_reporting_profile_for(not_severe_both_limbs, Profile),
    cra_art14_manufacturer_reporting_status(Profile, not_severe).
test(not_severe_citations_hold_when_bound) :-
    cra_art14_manufacturer_reporting_profile_for(not_severe_both_limbs, Profile),
    severe_incident_status(Profile, not_severe, [cite(eu_reg_2024_2847_art_14_5_a), cite(eu_reg_2024_2847_art_14_5_b)]).
test(missing_limb_b_holds_when_bound) :-
    cra_art14_manufacturer_reporting_profile_for(severity_limb_b_missing, Profile),
    severe_incident_status(Profile, indeterminate([leads_to_malicious_code_in_product_or_user_systems]), []).
test(importer_not_bound_holds_when_bound) :-
    cra_art14_manufacturer_reporting_profile_for(importer_not_bound, Profile),
    manufacturer_reporting_steps(Profile, actively_exploited_vulnerability, date(2027, 1, 5), not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_3_16), cite(eu_reg_2024_2847_art_19), cite(eu_reg_2024_2847_art_21)])).
test(no_step_before_application_holds_when_bound) :-
    cra_art14_manufacturer_reporting_profile_for(importer_not_bound, Profile),
    manufacturer_reporting_steps(Profile, actively_exploited_vulnerability, date(2026, 9, 10), []).
test(on_time_holds_when_bound) :-
    cra_art14_manufacturer_reporting_profile_for(early_warning_without_delay, Profile),
    manufacturer_reporting_step_timeliness(Profile, incident_impacting_product_security, early_warning, 24, on_time).
test(late_without_undue_delay_holds_when_bound) :-
    cra_art14_manufacturer_reporting_profile_for(early_warning_with_delay, Profile),
    manufacturer_reporting_step_timeliness(Profile, actively_exploited_vulnerability, early_warning, 3, late(without_undue_delay)).
test(an_unbound_profile_is_not_an_attribute_list) :-
    cra_art14_manufacturer_reporting_input_problems(_UnboundProfile, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(early_warning_without_undue_delay, true)|_Rest], [wrong_type(profile)]).
test(a_list_with_a_foreign_element_is_not_an_attribute_list) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(early_warning_without_undue_delay, true), colour], [wrong_type(profile)]).
test(an_atom_is_not_an_attribute_list) :-
    severe_incident_status(nothing, input_problems([wrong_type(profile)]), []).
test(an_unbound_value_is_a_wrong_type) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(notification_without_undue_delay, _UnboundValue)], [wrong_type(notification_without_undue_delay)]).
test(a_number_key_is_an_unknown_key) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(42, true)], [unknown_key(42)]).
test(a_wrong_role_value_is_a_wrong_type) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(economic_operator_role, vendor)], [wrong_type(economic_operator_role)]).
test(a_string_judgement_is_a_wrong_type) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(affects_protection_of_sensitive_or_important_data_or_functions, yes)], [wrong_type(affects_protection_of_sensitive_or_important_data_or_functions)]).
test(a_duplicate_key_comes_before_an_unknown_key) :-
    cra_art14_manufacturer_reporting_profile_for(malformed_profile, Profile),
    cra_art14_manufacturer_reporting_input_problems(Profile, [duplicate_key(early_warning_without_undue_delay), unknown_key(colour)]).
test(an_unknown_key_repeated_is_named_once) :-
    cra_art14_manufacturer_reporting_input_problems([attribute(colour, red), attribute(colour, blue)], [unknown_key(colour)]).
test(an_empty_profile_has_no_problem) :-
    cra_art14_manufacturer_reporting_input_problems([], []).
test(a_wrong_event_is_an_argument_problem) :-
    manufacturer_reporting_steps([], data_breach, date(2027, 1, 5), input_problems([wrong_type(event)])).
test(an_unbound_event_is_an_argument_problem) :-
    manufacturer_reporting_steps([], _UnboundEvent, date(2027, 1, 5), input_problems([wrong_type(event)])).
test(month_thirteen_is_a_wrong_date) :-
    manufacturer_reporting_steps([], actively_exploited_vulnerability, date(2027, 13, 1), input_problems([wrong_type(awareness_date)])).
test(the_twenty_ninth_of_february_1900_is_a_wrong_date) :-
    manufacturer_reporting_steps([], actively_exploited_vulnerability, date(1900, 2, 29), input_problems([wrong_type(awareness_date)])).
test(the_twenty_ninth_of_february_2000_is_a_real_date) :-
    manufacturer_reporting_steps([], actively_exploited_vulnerability, date(2000, 2, 29), []).
test(an_unbound_hour_count_is_a_wrong_type) :-
    manufacturer_reporting_step_timeliness([], actively_exploited_vulnerability, early_warning, _UnboundHours, input_problems([wrong_type(hours_elapsed)])).
test(a_fractional_hour_count_is_a_wrong_type) :-
    manufacturer_reporting_step_timeliness([], actively_exploited_vulnerability, early_warning, 24.5, input_problems([wrong_type(hours_elapsed)])).
test(the_argument_problems_follow_the_profile_problem_in_order) :-
    manufacturer_reporting_step_timeliness(nothing, data_breach, final_report, -3, input_problems([wrong_type(profile), wrong_type(event), wrong_type(step), wrong_type(hours_elapsed)])).

test(not_severe_is_rejected_for_a_severe_profile, fail) :-
    cra_art14_manufacturer_reporting_profile_for(severe_by_limb_a, Profile),
    cra_art14_manufacturer_reporting_status(Profile, not_severe).
test(every_other_bound_status_is_rejected, fail) :-
    cra_art14_manufacturer_reporting_profile_for(not_severe_both_limbs, Profile),
    cra_art14_manufacturer_reporting_status_values(StatusValues),
    member(OtherStatus, StatusValues),
    dif(OtherStatus, not_severe),
    cra_art14_manufacturer_reporting_status(Profile, OtherStatus).
test(importer_citations_in_another_order_are_rejected, fail) :-
    cra_art14_manufacturer_reporting_profile_for(importer_not_bound, Profile),
    manufacturer_reporting_steps(Profile, actively_exploited_vulnerability, date(2027, 1, 5), not_a_reporting_manufacturer([cite(eu_reg_2024_2847_art_21), cite(eu_reg_2024_2847_art_19), cite(eu_reg_2024_2847_art_3_16)])).

cp_test_names([severe_holds_with_the_verdict_bound, not_severe_holds_with_the_verdict_bound, not_severe_citations_hold_when_bound, missing_limb_b_holds_when_bound, importer_not_bound_holds_when_bound, no_step_before_application_holds_when_bound, on_time_holds_when_bound, late_without_undue_delay_holds_when_bound, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_list_with_a_foreign_element_is_not_an_attribute_list, an_atom_is_not_an_attribute_list, an_unbound_value_is_a_wrong_type, a_number_key_is_an_unknown_key, a_wrong_role_value_is_a_wrong_type, a_string_judgement_is_a_wrong_type, a_duplicate_key_comes_before_an_unknown_key, an_unknown_key_repeated_is_named_once, an_empty_profile_has_no_problem, a_wrong_event_is_an_argument_problem, an_unbound_event_is_an_argument_problem, month_thirteen_is_a_wrong_date, the_twenty_ninth_of_february_1900_is_a_wrong_date, the_twenty_ninth_of_february_2000_is_a_real_date, an_unbound_hour_count_is_a_wrong_type, a_fractional_hour_count_is_a_wrong_type, the_argument_problems_follow_the_profile_problem_in_order]).
cp_test_fail_names([not_severe_is_rejected_for_a_severe_profile, every_other_bound_status_is_rejected, importer_citations_in_another_order_are_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
