% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [report_period_end/6, report_deadline_met/8, notification_period_end_other_reading/7, decide_nis2_incident_report_deadlines/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_fixtures, [nis2_incident_report_deadlines_profile_for/2]).

expected_result(early_warning_period_ends_one_day_later, ends(period_end(date(2026, 12, 2), 10))).
expected_result(early_warning_in_the_last_hour_is_met, met).
expected_result(early_warning_in_the_hour_of_the_end_is_not_met, not_met).
expected_result(incident_notification_period_ends_after_seventy_two_hours, ends(period_end(date(2026, 12, 4), 10))).
expected_result(trust_service_notification_period_ends_after_twenty_four_hours, ends(period_end(date(2026, 12, 2), 10))).
expected_result(incident_notification_period_asks_for_the_trust_service_fact, indeterminate([trust_service_provider_incident_affects_trust_services])).
expected_result(incident_notification_period_for_the_last_hour_of_the_day, ends(period_end(date(2026, 12, 4), 23))).
expected_result(notification_within_twenty_four_hours_is_met_without_the_trust_service_fact, met).
expected_result(notification_after_twenty_four_hours_asks_for_the_trust_service_fact, indeterminate([trust_service_provider_incident_affects_trust_services])).
expected_result(notification_in_the_last_hour_of_seventy_two_is_met, met).
expected_result(notification_in_the_hour_of_the_seventy_two_hour_end_is_not_met, not_met).
expected_result(trust_service_notification_between_the_limits_is_not_met, not_met).
expected_result(other_entity_notification_between_the_limits_is_met, met).
expected_result(other_reading_ends_one_hour_later, ends(period_end(date(2026, 12, 4), 11))).
expected_result(other_reading_midnight_is_hour_zero_of_the_next_day, ends(period_end(date(2026, 12, 5), 0))).
expected_result(other_reading_of_a_month_step_equals_the_book_end, ends(period_end(date(2026, 3, 2), 24))).
expected_result(final_report_ending_on_a_saturday_moves_to_monday, ends(period_end(date(2026, 3, 2), 24))).
expected_result(progress_report_has_the_final_report_end, ends(period_end(date(2026, 3, 2), 24))).
expected_result(final_report_period_asks_for_public_holidays, indeterminate([public_holidays])).
expected_result(final_report_on_a_holiday_moves_past_the_weekend, ends(period_end(date(2024, 4, 2), 24))).
expected_result(final_report_without_holidays_ends_on_the_nominal_day, ends(period_end(date(2024, 3, 29), 24))).
expected_result(final_report_after_handling_crosses_the_year, ends(period_end(date(2027, 1, 4), 24))).
expected_result(final_report_on_the_earliest_last_day_is_met_without_holidays, met).
expected_result(final_report_after_the_earliest_last_day_asks_for_holidays, indeterminate([public_holidays])).
expected_result(final_report_moved_by_a_holiday_is_met, met).
expected_result(final_report_without_a_holiday_is_not_met, not_met).
expected_result(hour_end_after_the_year_9999, ends(period_end(date(10000, 1, 3), 23))).
expected_result(month_end_after_december_9999, ends(period_end(date(10000, 1, 17), 24))).
expected_result(submission_on_an_earlier_day_is_contradictory, input_problems([contradictory_inputs([anchor_date, action_date])])).
expected_result(submission_at_an_earlier_hour_is_contradictory, input_problems([contradictory_inputs([anchor_hour, action_hour])])).
expected_result(submission_at_its_anchor_is_answered, met).
expected_result(contradiction_follows_the_profile_problems, input_problems([unknown_key(extra_fact), contradictory_inputs([anchor_date, action_date])])).
expected_result(repeated_trust_service_key_is_a_duplicate, input_problems([duplicate_key(trust_service_provider_incident_affects_trust_services)])).
expected_result(key_outside_the_contract_is_unknown, input_problems([unknown_key(extra_fact)])).
expected_result(profile_that_is_not_an_attribute_list, input_problems([wrong_type(profile)])).
expected_result(twenty_ninth_february_of_a_common_year_is_wrong_type, input_problems([wrong_type(anchor_date)])).
expected_result(twenty_ninth_february_of_a_leap_year_is_answered, ends(period_end(date(2024, 3, 1), 10))).
expected_result(hour_twenty_four_is_wrong_type, input_problems([wrong_type(anchor_hour)])).
expected_result(hour_twenty_three_is_answered, ends(period_end(date(2026, 12, 2), 23))).

subject_gives_its_expected_result(Subject - Expected) :-
    nis2_incident_report_deadlines_profile_for(Subject, Case),
    findall(Result, decide_nis2_incident_report_deadlines(Case, nis2_incident_report_deadlines_verdict(Result, _)), Results),
    Results == [Expected].

test(every_fixture_reads_out_its_expected_result) :-
    findall(Subject - Expected, expected_result(Subject, Expected), Pairs),
    Pairs = [_|_],
    maplist(subject_gives_its_expected_result, Pairs).
test(period_end_reads_out_one_end_and_its_citations) :-
    findall(Result - Citations, report_period_end([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1), 10, Result, Citations), Answers),
    Answers == [ends(period_end(date(2026, 12, 2), 10)) - [cite(eu_dir_2022_2555_art_23_4)]].
test(deadline_met_reads_out_one_answer) :-
    findall(Result - Citations, report_deadline_met([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 4), 10, Result, Citations), Answers),
    Answers == [not_met - [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b)]].
test(other_reading_reads_out_its_reading_and_one_end) :-
    findall(Reading - Result, notification_period_end_other_reading([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1), 10, Reading, Result, _), Answers),
    Answers == [end_of_hour - ends(period_end(date(2026, 12, 2), 11))].
test(month_citations_of_the_progress_report_are_read_out) :-
    report_period_end([attribute(public_holidays, [])], progress_report, date(2026, 1, 31), 9, _, Citations),
    clausal_msort(Citations, Sorted),
    clausal_msort([cite(eu_dir_2022_2555_art_23_4_d), cite(eu_dir_2022_2555_art_23_4_e), cite(eu_reg_1971_1182_art_2_1), cite(eu_reg_1971_1182_art_2_2), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_1971_1182_art_3_3), cite(eu_reg_1971_1182_art_3_4), cite(eu_reg_1971_1182_art_3_5)], Sorted).
test(the_verdict_of_a_final_answer_carries_a_citation) :-
    nis2_incident_report_deadlines_profile_for(early_warning_period_ends_one_day_later, Case),
    decide_nis2_incident_report_deadlines(Case, nis2_incident_report_deadlines_verdict(_Status, [_FirstCitation|_OtherCitations])).
test(the_verdict_of_a_status_carries_no_citation) :-
    nis2_incident_report_deadlines_profile_for(final_report_period_asks_for_public_holidays, Case),
    decide_nis2_incident_report_deadlines(Case, nis2_incident_report_deadlines_verdict(_Status, [])).

cp_test_names([every_fixture_reads_out_its_expected_result, period_end_reads_out_one_end_and_its_citations, deadline_met_reads_out_one_answer, other_reading_reads_out_its_reading_and_one_end, month_citations_of_the_progress_report_are_read_out, the_verdict_of_a_final_answer_carries_a_citation, the_verdict_of_a_status_carries_no_citation]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
