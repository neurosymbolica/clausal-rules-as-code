% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [report_period_end/6, report_deadline_met/8, nis2_incident_report_deadlines_status/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2]).

test(a_bound_early_warning_end_holds) :-
    report_period_end([], early_warning, date(2025, 3, 14), 10, ends(period_end(date(2025, 3, 15), 10)), [cite(eu_dir_2022_2555_art_23_4_a)]).
test(a_bound_month_end_holds) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2025, 3, 14), 10, ends(period_end(date(2025, 4, 14), 24)), Citations),
    sort(Citations, CitationSet),
    length(CitationSet, 9).
test(a_bound_met_holds) :-
    report_deadline_met([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 9, met, [cite(eu_dir_2022_2555_art_23_4_a)]).
test(a_bound_not_met_holds) :-
    report_deadline_met([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 10, not_met, [cite(eu_dir_2022_2555_art_23_4_a)]).
test(a_bound_missing_key_holds) :-
    report_deadline_met([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 16), 10, indeterminate([trust_service_provider_incident_affects_trust_services]), []).
test(the_status_holds_with_the_verdict_bound) :-
    nis2_incident_report_deadlines_status(deadline_case([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 16), 10), met).
test(an_unbound_profile_is_wrong_type) :-
    findall(Result - Citations, report_period_end(_, early_warning, date(2025, 3, 14), 10, Result, Citations), Answers),
    Answers == [input_problems([wrong_type(profile)]) - []].
test(a_partial_list_profile_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, [])|_], Problems),
    Problems == [wrong_type(profile)].
test(a_profile_with_an_unbound_element_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, []), _], Problems),
    Problems == [wrong_type(profile)].
test(a_profile_with_a_non_attribute_element_is_wrong_type_alone) :-
    nis2_incident_report_deadlines_input_problems([attribute(colour, red), colour], Problems),
    Problems == [wrong_type(profile)].
test(a_number_key_is_an_unknown_key) :-
    nis2_incident_report_deadlines_input_problems([attribute(42, true)], Problems),
    Problems == [unknown_key(42)].
test(a_compound_key_is_an_unknown_key_as_given) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays(2025), [])], Problems),
    Problems == [unknown_key(public_holidays(2025))].
test(two_unbound_keys_are_two_unknown_keys) :-
    nis2_incident_report_deadlines_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    nis2_incident_report_deadlines_input_problems([attribute(SameKey, true), attribute(SameKey, false)], Problems),
    Problems == [unknown_key(SameKey)].
test(an_unbound_contract_value_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, _)], Problems),
    Problems == [wrong_type(public_holidays)].
test(a_holiday_with_an_unbound_part_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, [date(2025, 4, _)])], Problems),
    Problems == [wrong_type(public_holidays)].
test(an_improper_holiday_list_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, [date(2025, 4, 14)|tail])], Problems),
    Problems == [wrong_type(public_holidays)].
test(a_repeated_holiday_is_not_a_problem) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, [date(2025, 4, 14), date(2025, 4, 14)])], []).
test(a_crisp_key_given_a_non_boolean_is_wrong_type) :-
    nis2_incident_report_deadlines_input_problems([attribute(trust_service_provider_incident_affects_trust_services, yes)], [wrong_type(trust_service_provider_incident_affects_trust_services)]).
test(profile_problems_come_in_contract_order_then_unknown_keys) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, none), attribute(colour, red), attribute(trust_service_provider_incident_affects_trust_services, yes), attribute(colour, blue)], Problems),
    Problems == [wrong_type(trust_service_provider_incident_affects_trust_services), wrong_type(public_holidays), unknown_key(colour)].
test(a_duplicate_key_reads_none_of_its_values) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, []), attribute(public_holidays, none), attribute(colour, _)], Problems),
    Problems == [duplicate_key(public_holidays), unknown_key(colour)].
test(the_input_check_has_one_answer_for_an_odd_term) :-
    findall(Problems, nis2_incident_report_deadlines_input_problems(date(2025, 3, 14), Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_float_hour_is_wrong_type) :-
    report_period_end([], early_warning, date(2025, 3, 14), 10.0, input_problems([wrong_type(anchor_hour)]), []).
test(a_negative_hour_is_wrong_type) :-
    report_period_end([], early_warning, date(2025, 3, 14), -1, input_problems([wrong_type(anchor_hour)]), []).
test(hour_24_is_wrong_type_for_an_anchor) :-
    report_period_end([], early_warning, date(2025, 3, 14), 24, input_problems([wrong_type(anchor_hour)]), []).
test(a_day_that_does_not_exist_is_wrong_type) :-
    report_period_end([], final_report, date(2025, 2, 29), 0, input_problems([wrong_type(anchor_date)]), []).
test(a_year_after_9999_is_wrong_type_for_an_input) :-
    report_period_end([], early_warning, date(10000, 1, 1), 0, input_problems([wrong_type(anchor_date)]), []).
test(year_zero_is_wrong_type) :-
    report_period_end([], early_warning, date(0, 1, 1), 0, input_problems([wrong_type(anchor_date)]), []).
test(a_float_year_is_wrong_type) :-
    report_period_end([], early_warning, date(2025.0, 3, 14), 0, input_problems([wrong_type(anchor_date)]), []).
test(every_problem_is_named_in_its_order) :-
    report_deadline_met(profile, annual_report, nodate, 99, nodate, ten, input_problems([wrong_type(profile), wrong_type(step), wrong_type(anchor_date), wrong_type(anchor_hour), wrong_type(action_date), wrong_type(action_hour)]), []).
test(a_profile_problem_comes_before_an_argument_problem) :-
    report_period_end([attribute(trust_service_provider_incident_affects_trust_services, maybe)], annual_report, date(2025, 3, 14), 10, input_problems([wrong_type(trust_service_provider_incident_affects_trust_services), wrong_type(step)]), []).
test(an_unbound_action_date_is_wrong_type) :-
    report_deadline_met([], early_warning, date(2025, 3, 14), 10, _, 9, input_problems([wrong_type(action_date)]), []).

test(a_bound_early_warning_end_one_hour_off_is_rejected, fail) :-
    report_period_end([], early_warning, date(2025, 3, 14), 10, ends(period_end(date(2025, 3, 15), 11)), _).
test(a_month_end_is_never_written_as_hour_zero_of_the_next_day, fail) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2025, 3, 14), 10, ends(period_end(date(2025, 4, 15), 0)), _).
test(a_bound_not_met_is_rejected_for_a_timely_submission, fail) :-
    report_deadline_met([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 9, not_met, _).
test(a_bound_met_is_rejected_for_a_late_submission, fail) :-
    report_deadline_met([], early_warning, date(2025, 3, 14), 10, date(2025, 3, 15), 10, met, _).
test(a_missing_key_never_carries_citations, fail) :-
    report_deadline_met([], incident_notification, date(2025, 3, 14), 10, date(2025, 3, 16), 10, indeterminate(_), [_|_]).
test(an_input_problem_gives_no_other_answer, fail) :-
    report_period_end([], annual_report, date(2025, 3, 14), 10, ends(_), _).

cp_test_names([a_bound_early_warning_end_holds, a_bound_month_end_holds, a_bound_met_holds, a_bound_not_met_holds, a_bound_missing_key_holds, the_status_holds_with_the_verdict_bound, an_unbound_profile_is_wrong_type, a_partial_list_profile_is_wrong_type, a_profile_with_an_unbound_element_is_wrong_type, a_profile_with_a_non_attribute_element_is_wrong_type_alone, a_number_key_is_an_unknown_key, a_compound_key_is_an_unknown_key_as_given, two_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, an_unbound_contract_value_is_wrong_type, a_holiday_with_an_unbound_part_is_wrong_type, an_improper_holiday_list_is_wrong_type, a_repeated_holiday_is_not_a_problem, a_crisp_key_given_a_non_boolean_is_wrong_type, profile_problems_come_in_contract_order_then_unknown_keys, a_duplicate_key_reads_none_of_its_values, the_input_check_has_one_answer_for_an_odd_term, a_float_hour_is_wrong_type, a_negative_hour_is_wrong_type, hour_24_is_wrong_type_for_an_anchor, a_day_that_does_not_exist_is_wrong_type, a_year_after_9999_is_wrong_type_for_an_input, year_zero_is_wrong_type, a_float_year_is_wrong_type, every_problem_is_named_in_its_order, a_profile_problem_comes_before_an_argument_problem, an_unbound_action_date_is_wrong_type]).
cp_test_fail_names([a_bound_early_warning_end_one_hour_off_is_rejected, a_month_end_is_never_written_as_hour_zero_of_the_next_day, a_bound_not_met_is_rejected_for_a_timely_submission, a_bound_met_is_rejected_for_a_late_submission, a_missing_key_never_carries_citations, an_input_problem_gives_no_other_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
