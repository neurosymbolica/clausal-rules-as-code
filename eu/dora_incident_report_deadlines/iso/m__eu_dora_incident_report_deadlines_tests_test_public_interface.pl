% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_checklist/2, dora_incident_report_deadlines_decision_resolvable/1, dora_incident_report_deadlines_status_values/1]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_subject/1, dora_incident_report_deadlines_profile_for/2, dora_incident_report_deadlines_assess/2]).

expected_result(initial_working_day_end, ends(period_end(date(2025, 3, 3), 16, 30))).
expected_result(initial_classification_at_day_limit, ends(period_end(date(2025, 3, 4), 10, 0))).
expected_result(initial_classification_one_minute_after_day_limit, ends(period_end(date(2025, 3, 4), 14, 1))).
expected_result(initial_friday_midnight_end, ends(period_end(date(2025, 3, 7), 24, 0))).
expected_result(initial_saturday_end_with_relief, ends(period_end(date(2025, 3, 10), 12, 0))).
expected_result(initial_saturday_end_excluded_entity, ends(period_end(date(2025, 3, 8), 0, 1))).
expected_result(initial_saturday_end_decision_notified, ends(period_end(date(2025, 3, 8), 0, 1))).
expected_result(initial_saturday_end_exclusion_unknown, indeterminate([entity_excluded_from_weekend_relief])).
expected_result(initial_saturday_end_decision_unknown, indeterminate([competent_authority_decision_notified])).
expected_result(initial_saturday_end_holidays_unknown, indeterminate([bank_holidays])).
expected_result(initial_saturday_end_monday_holiday, ends(period_end(date(2025, 3, 11), 12, 0))).
expected_result(initial_working_day_end_holidays_only, ends(period_end(date(2025, 3, 3), 14, 0))).
expected_result(initial_hour_out_of_range, input_problems([wrong_type(awareness_hour)])).
expected_result(initial_last_hour_of_the_day, ends(period_end(date(2025, 3, 4), 3, 0))).
expected_result(initial_end_in_the_year_ten_thousand_excluded_entity, ends(period_end(date(10000, 1, 1), 3, 0))).
expected_result(initial_end_in_the_year_ten_thousand_with_relief, ends(period_end(date(10000, 1, 3), 12, 0))).
expected_result(initial_submission_on_the_end, met).
expected_result(initial_submission_one_minute_late, not_met).
expected_result(initial_submission_within_twenty_four_hours_rounded_up, met).
expected_result(initial_submission_one_minute_past_twenty_four_hours, not_met).
expected_result(initial_submission_by_monday_noon, met).
expected_result(initial_submission_after_monday_noon, not_met).
expected_result(initial_submission_excluded_entity_on_the_end, met).
expected_result(initial_submission_excluded_entity_after_the_end, not_met).
expected_result(initial_submission_decision_notified_on_the_end, met).
expected_result(initial_submission_decision_notified_in_relief, not_met).
expected_result(initial_submission_holidays_unknown_by_first_weekday_noon, met).
expected_result(initial_submission_holidays_unknown_after_first_weekday_noon, indeterminate([bank_holidays])).
expected_result(initial_submission_exclusion_unknown_in_relief, indeterminate([entity_excluded_from_weekend_relief])).
expected_result(initial_submission_exclusion_unknown_after_noon, not_met).
expected_result(initial_submission_decision_unknown_in_relief, indeterminate([competent_authority_decision_notified])).
expected_result(initial_submission_decision_unknown_after_noon, not_met).
expected_result(initial_submission_minute_out_of_range, input_problems([wrong_type(initial_notification_minute)])).
expected_result(initial_submission_last_minute_of_the_hour, met).
expected_result(intermediate_weekday_end, ends(period_end(date(2025, 3, 6), 10, 0))).
expected_result(intermediate_friday_midnight_end, ends(period_end(date(2025, 3, 7), 24, 0))).
expected_result(intermediate_saturday_end_with_relief, ends(period_end(date(2025, 3, 10), 12, 0))).
expected_result(intermediate_saturday_end_excluded_entity, ends(period_end(date(2025, 3, 8), 0, 1))).
expected_result(intermediate_saturday_end_decision_notified, ends(period_end(date(2025, 3, 8), 0, 1))).
expected_result(intermediate_saturday_end_exclusion_unknown, indeterminate([entity_excluded_from_weekend_relief])).
expected_result(intermediate_saturday_end_holidays_unknown, indeterminate([bank_holidays])).
expected_result(intermediate_new_year_holiday, ends(period_end(date(2026, 1, 2), 12, 0))).
expected_result(intermediate_new_year_without_holiday, ends(period_end(date(2026, 1, 1), 23, 0))).
expected_result(intermediate_minute_out_of_range, input_problems([wrong_type(initial_notification_minute)])).
expected_result(intermediate_last_minute_of_the_hour, ends(period_end(date(2025, 3, 6), 10, 59))).
expected_result(intermediate_submission_on_the_end, met).
expected_result(intermediate_submission_one_minute_late, not_met).
expected_result(intermediate_submission_by_holiday_relief_noon, met).
expected_result(intermediate_submission_after_holiday_relief_noon, not_met).
expected_result(intermediate_submission_in_relief, met).
expected_result(intermediate_submission_excluded_entity_in_relief, not_met).
expected_result(final_same_day_number, ends(period_end(date(2025, 4, 15), 24, 0))).
expected_result(final_end_of_february, ends(period_end(date(2025, 2, 28), 24, 0))).
expected_result(final_end_of_leap_february, ends(period_end(date(2028, 2, 29), 24, 0))).
expected_result(final_bank_holiday_end, ends(period_end(date(2025, 4, 16), 12, 0))).
expected_result(final_sunday_end, ends(period_end(date(2025, 6, 2), 12, 0))).
expected_result(final_sunday_end_fact_keys_not_read, ends(period_end(date(2025, 6, 2), 12, 0))).
expected_result(final_holidays_unknown, indeterminate([bank_holidays])).
expected_result(final_real_date, ends(period_end(date(2025, 3, 28), 24, 0))).
expected_result(final_date_that_does_not_exist, input_problems([wrong_type(latest_intermediate_report_date)])).
expected_result(final_duplicate_holidays, input_problems([duplicate_key(bank_holidays)])).
expected_result(final_unknown_key, input_problems([unknown_key(colour)])).
expected_result(final_not_an_attribute_list, input_problems([wrong_type(profile)])).
expected_result(final_submission_last_minute_of_the_end_day, met).
expected_result(final_submission_at_midnight_after_the_end, met).
expected_result(final_submission_one_minute_after_midnight, not_met).
expected_result(final_submission_by_monday_noon, met).
expected_result(final_submission_after_monday_noon, not_met).
expected_result(final_submission_holidays_unknown_by_monday_noon, met).
expected_result(final_submission_holidays_unknown_after_monday_noon, indeterminate([bank_holidays])).

query_citations(initial_notification_period_end, [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).
query_citations(initial_notification_deadline_met, [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).
query_citations(intermediate_report_period_end, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).
query_citations(intermediate_report_deadline_met, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).
query_citations(final_report_period_end, [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]).
query_citations(final_report_deadline_met, [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]).

result_kind(met, final).
result_kind(not_met, final).
result_kind(ends(_), final).
result_kind(indeterminate(_), status).
result_kind(input_problems(_), status).

expected_citations(final, Case, Sorted) :-
    functor(Case, QueryName, _),
    query_citations(QueryName, Citations),
    sort(Citations, Sorted).
expected_citations(status, _, []).

status_compound(indeterminate).
status_compound(input_problems).

resolves_as_expected(Subject) :-
    expected_result(Subject, Expected),
    findall(Result, dora_incident_report_deadlines_assess(Subject, dora_incident_report_deadlines_verdict(Result, _)), Results),
    Results == [Expected].

has_expectation(Subject) :-
    expected_result(Subject, _).

has_one_solution(Subject) :-
    findall(Verdict, dora_incident_report_deadlines_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1).

carries_its_citations(Subject) :-
    dora_incident_report_deadlines_profile_for(Subject, Case),
    decide_dora_incident_report_deadlines(Case, dora_incident_report_deadlines_verdict(Result, Citations)),
    result_kind(Result, Kind),
    expected_citations(Kind, Case, Expected),
    sort(Citations, Sorted),
    Sorted == Expected.

status_is_in_the_vocabulary(Subject) :-
    dora_incident_report_deadlines_profile_for(Subject, Case),
    dora_incident_report_deadlines_status(Case, Status),
    dora_incident_report_deadlines_status_values(StatusValues),
    member(Status, StatusValues).

checklist_is_not_empty(Subject) :-
    dora_incident_report_deadlines_profile_for(Subject, Case),
    dora_incident_report_deadlines_checklist(Case, [_FirstItem|_OtherItems]).

resolvable_agrees(Subject) :-
    expected_result(Subject, Expected),
    result_kind(Expected, Kind),
    resolvable_as(Kind, Subject).

resolvable_as(final, Subject) :-
    dora_incident_report_deadlines_profile_for(Subject, Case),
    dora_incident_report_deadlines_decision_resolvable(Case).
resolvable_as(status, Subject) :-
    dora_incident_report_deadlines_profile_for(Subject, Case),
    dora_incident_report_deadlines_status(Case, Status),
    status_compound(Status).

all_subjects(Subjects) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects).

test(there_are_subjects) :-
    all_subjects([_|_]).
test(every_subject_has_an_expected_result) :-
    all_subjects(Subjects),
    maplist(has_expectation, Subjects).
test(every_subject_resolves_to_its_expected_result) :-
    all_subjects(Subjects),
    maplist(resolves_as_expected, Subjects).
test(every_subject_has_exactly_one_solution) :-
    all_subjects(Subjects),
    maplist(has_one_solution, Subjects).
test(every_subject_carries_the_fixed_citations_of_its_query) :-
    all_subjects(Subjects),
    maplist(carries_its_citations, Subjects).
test(every_status_is_in_the_verdict_vocabulary) :-
    all_subjects(Subjects),
    maplist(status_is_in_the_vocabulary, Subjects).
test(every_checklist_is_not_empty) :-
    all_subjects(Subjects),
    maplist(checklist_is_not_empty, Subjects).
test(resolvable_exactly_for_final_answers) :-
    all_subjects(Subjects),
    maplist(resolvable_agrees, Subjects).
test(initial_working_day_end) :-
    resolves_as_expected(initial_working_day_end).
test(initial_classification_at_day_limit) :-
    resolves_as_expected(initial_classification_at_day_limit).
test(initial_classification_one_minute_after_day_limit) :-
    resolves_as_expected(initial_classification_one_minute_after_day_limit).
test(initial_friday_midnight_end) :-
    resolves_as_expected(initial_friday_midnight_end).
test(initial_saturday_end_with_relief) :-
    resolves_as_expected(initial_saturday_end_with_relief).
test(initial_saturday_end_excluded_entity) :-
    resolves_as_expected(initial_saturday_end_excluded_entity).
test(initial_saturday_end_decision_notified) :-
    resolves_as_expected(initial_saturday_end_decision_notified).
test(initial_saturday_end_exclusion_unknown) :-
    resolves_as_expected(initial_saturday_end_exclusion_unknown).
test(initial_saturday_end_decision_unknown) :-
    resolves_as_expected(initial_saturday_end_decision_unknown).
test(initial_saturday_end_holidays_unknown) :-
    resolves_as_expected(initial_saturday_end_holidays_unknown).
test(initial_saturday_end_monday_holiday) :-
    resolves_as_expected(initial_saturday_end_monday_holiday).
test(initial_working_day_end_holidays_only) :-
    resolves_as_expected(initial_working_day_end_holidays_only).
test(initial_hour_out_of_range) :-
    resolves_as_expected(initial_hour_out_of_range).
test(initial_last_hour_of_the_day) :-
    resolves_as_expected(initial_last_hour_of_the_day).
test(initial_end_in_the_year_ten_thousand_excluded_entity) :-
    resolves_as_expected(initial_end_in_the_year_ten_thousand_excluded_entity).
test(initial_end_in_the_year_ten_thousand_with_relief) :-
    resolves_as_expected(initial_end_in_the_year_ten_thousand_with_relief).
test(initial_submission_on_the_end) :-
    resolves_as_expected(initial_submission_on_the_end).
test(initial_submission_one_minute_late) :-
    resolves_as_expected(initial_submission_one_minute_late).
test(initial_submission_within_twenty_four_hours_rounded_up) :-
    resolves_as_expected(initial_submission_within_twenty_four_hours_rounded_up).
test(initial_submission_one_minute_past_twenty_four_hours) :-
    resolves_as_expected(initial_submission_one_minute_past_twenty_four_hours).
test(initial_submission_by_monday_noon) :-
    resolves_as_expected(initial_submission_by_monday_noon).
test(initial_submission_after_monday_noon) :-
    resolves_as_expected(initial_submission_after_monday_noon).
test(initial_submission_excluded_entity_on_the_end) :-
    resolves_as_expected(initial_submission_excluded_entity_on_the_end).
test(initial_submission_excluded_entity_after_the_end) :-
    resolves_as_expected(initial_submission_excluded_entity_after_the_end).
test(initial_submission_decision_notified_on_the_end) :-
    resolves_as_expected(initial_submission_decision_notified_on_the_end).
test(initial_submission_decision_notified_in_relief) :-
    resolves_as_expected(initial_submission_decision_notified_in_relief).
test(initial_submission_holidays_unknown_by_first_weekday_noon) :-
    resolves_as_expected(initial_submission_holidays_unknown_by_first_weekday_noon).
test(initial_submission_holidays_unknown_after_first_weekday_noon) :-
    resolves_as_expected(initial_submission_holidays_unknown_after_first_weekday_noon).
test(initial_submission_exclusion_unknown_in_relief) :-
    resolves_as_expected(initial_submission_exclusion_unknown_in_relief).
test(initial_submission_exclusion_unknown_after_noon) :-
    resolves_as_expected(initial_submission_exclusion_unknown_after_noon).
test(initial_submission_decision_unknown_in_relief) :-
    resolves_as_expected(initial_submission_decision_unknown_in_relief).
test(initial_submission_decision_unknown_after_noon) :-
    resolves_as_expected(initial_submission_decision_unknown_after_noon).
test(initial_submission_minute_out_of_range) :-
    resolves_as_expected(initial_submission_minute_out_of_range).
test(initial_submission_last_minute_of_the_hour) :-
    resolves_as_expected(initial_submission_last_minute_of_the_hour).
test(intermediate_weekday_end) :-
    resolves_as_expected(intermediate_weekday_end).
test(intermediate_friday_midnight_end) :-
    resolves_as_expected(intermediate_friday_midnight_end).
test(intermediate_saturday_end_with_relief) :-
    resolves_as_expected(intermediate_saturday_end_with_relief).
test(intermediate_saturday_end_excluded_entity) :-
    resolves_as_expected(intermediate_saturday_end_excluded_entity).
test(intermediate_saturday_end_decision_notified) :-
    resolves_as_expected(intermediate_saturday_end_decision_notified).
test(intermediate_saturday_end_exclusion_unknown) :-
    resolves_as_expected(intermediate_saturday_end_exclusion_unknown).
test(intermediate_saturday_end_holidays_unknown) :-
    resolves_as_expected(intermediate_saturday_end_holidays_unknown).
test(intermediate_new_year_holiday) :-
    resolves_as_expected(intermediate_new_year_holiday).
test(intermediate_new_year_without_holiday) :-
    resolves_as_expected(intermediate_new_year_without_holiday).
test(intermediate_minute_out_of_range) :-
    resolves_as_expected(intermediate_minute_out_of_range).
test(intermediate_last_minute_of_the_hour) :-
    resolves_as_expected(intermediate_last_minute_of_the_hour).
test(intermediate_submission_on_the_end) :-
    resolves_as_expected(intermediate_submission_on_the_end).
test(intermediate_submission_one_minute_late) :-
    resolves_as_expected(intermediate_submission_one_minute_late).
test(intermediate_submission_by_holiday_relief_noon) :-
    resolves_as_expected(intermediate_submission_by_holiday_relief_noon).
test(intermediate_submission_after_holiday_relief_noon) :-
    resolves_as_expected(intermediate_submission_after_holiday_relief_noon).
test(intermediate_submission_in_relief) :-
    resolves_as_expected(intermediate_submission_in_relief).
test(intermediate_submission_excluded_entity_in_relief) :-
    resolves_as_expected(intermediate_submission_excluded_entity_in_relief).
test(final_same_day_number) :-
    resolves_as_expected(final_same_day_number).
test(final_end_of_february) :-
    resolves_as_expected(final_end_of_february).
test(final_end_of_leap_february) :-
    resolves_as_expected(final_end_of_leap_february).
test(final_bank_holiday_end) :-
    resolves_as_expected(final_bank_holiday_end).
test(final_sunday_end) :-
    resolves_as_expected(final_sunday_end).
test(final_sunday_end_fact_keys_not_read) :-
    resolves_as_expected(final_sunday_end_fact_keys_not_read).
test(final_holidays_unknown) :-
    resolves_as_expected(final_holidays_unknown).
test(final_real_date) :-
    resolves_as_expected(final_real_date).
test(final_date_that_does_not_exist) :-
    resolves_as_expected(final_date_that_does_not_exist).
test(final_duplicate_holidays) :-
    resolves_as_expected(final_duplicate_holidays).
test(final_unknown_key) :-
    resolves_as_expected(final_unknown_key).
test(final_not_an_attribute_list) :-
    resolves_as_expected(final_not_an_attribute_list).
test(final_submission_last_minute_of_the_end_day) :-
    resolves_as_expected(final_submission_last_minute_of_the_end_day).
test(final_submission_at_midnight_after_the_end) :-
    resolves_as_expected(final_submission_at_midnight_after_the_end).
test(final_submission_one_minute_after_midnight) :-
    resolves_as_expected(final_submission_one_minute_after_midnight).
test(final_submission_by_monday_noon) :-
    resolves_as_expected(final_submission_by_monday_noon).
test(final_submission_after_monday_noon) :-
    resolves_as_expected(final_submission_after_monday_noon).
test(final_submission_holidays_unknown_by_monday_noon) :-
    resolves_as_expected(final_submission_holidays_unknown_by_monday_noon).
test(final_submission_holidays_unknown_after_monday_noon) :-
    resolves_as_expected(final_submission_holidays_unknown_after_monday_noon).
test(an_indeterminate_answer_has_no_citations) :-
    dora_incident_report_deadlines_assess(final_holidays_unknown, dora_incident_report_deadlines_verdict(_, Citations)),
    Citations == [].
test(a_final_request_is_resolvable) :-
    dora_incident_report_deadlines_profile_for(final_same_day_number, Case),
    dora_incident_report_deadlines_decision_resolvable(Case).
test(the_status_projects_the_principal_functor) :-
    dora_incident_report_deadlines_profile_for(initial_submission_on_the_end, Case),
    dora_incident_report_deadlines_status(Case, Status),
    Status == met.

test(the_friday_midnight_end_gets_no_relief, fail) :-
    dora_incident_report_deadlines_assess(initial_friday_midnight_end, dora_incident_report_deadlines_verdict(ends(period_end(date(2025, 3, 10), 12, 0)), _)).
test(the_saturday_end_with_relief_is_not_the_saturday_end, fail) :-
    dora_incident_report_deadlines_assess(initial_saturday_end_with_relief, dora_incident_report_deadlines_verdict(ends(period_end(date(2025, 3, 8), 0, 1)), _)).
test(the_excluded_entity_gets_no_monday_noon, fail) :-
    dora_incident_report_deadlines_assess(initial_saturday_end_excluded_entity, dora_incident_report_deadlines_verdict(ends(period_end(date(2025, 3, 10), 12, 0)), _)).
test(initial_submission_one_minute_late_is_not_met_pair, fail) :-
    dora_incident_report_deadlines_assess(initial_submission_one_minute_late, dora_incident_report_deadlines_verdict(met, _)).
test(initial_submission_after_monday_noon_is_not_met_pair, fail) :-
    dora_incident_report_deadlines_assess(initial_submission_after_monday_noon, dora_incident_report_deadlines_verdict(met, _)).
test(intermediate_submission_excluded_entity_in_relief_is_not_met_pair, fail) :-
    dora_incident_report_deadlines_assess(intermediate_submission_excluded_entity_in_relief, dora_incident_report_deadlines_verdict(met, _)).
test(final_submission_holidays_unknown_after_monday_noon_is_not_not_met, fail) :-
    dora_incident_report_deadlines_assess(final_submission_holidays_unknown_after_monday_noon, dora_incident_report_deadlines_verdict(not_met, _)).
test(an_indeterminate_request_is_not_resolvable, fail) :-
    dora_incident_report_deadlines_profile_for(final_holidays_unknown, Case),
    dora_incident_report_deadlines_decision_resolvable(Case).

cp_test_names([there_are_subjects, every_subject_has_an_expected_result, every_subject_resolves_to_its_expected_result, every_subject_has_exactly_one_solution, every_subject_carries_the_fixed_citations_of_its_query, every_status_is_in_the_verdict_vocabulary, every_checklist_is_not_empty, resolvable_exactly_for_final_answers, initial_working_day_end, initial_classification_at_day_limit, initial_classification_one_minute_after_day_limit, initial_friday_midnight_end, initial_saturday_end_with_relief, initial_saturday_end_excluded_entity, initial_saturday_end_decision_notified, initial_saturday_end_exclusion_unknown, initial_saturday_end_decision_unknown, initial_saturday_end_holidays_unknown, initial_saturday_end_monday_holiday, initial_working_day_end_holidays_only, initial_hour_out_of_range, initial_last_hour_of_the_day, initial_end_in_the_year_ten_thousand_excluded_entity, initial_end_in_the_year_ten_thousand_with_relief, initial_submission_on_the_end, initial_submission_one_minute_late, initial_submission_within_twenty_four_hours_rounded_up, initial_submission_one_minute_past_twenty_four_hours, initial_submission_by_monday_noon, initial_submission_after_monday_noon, initial_submission_excluded_entity_on_the_end, initial_submission_excluded_entity_after_the_end, initial_submission_decision_notified_on_the_end, initial_submission_decision_notified_in_relief, initial_submission_holidays_unknown_by_first_weekday_noon, initial_submission_holidays_unknown_after_first_weekday_noon, initial_submission_exclusion_unknown_in_relief, initial_submission_exclusion_unknown_after_noon, initial_submission_decision_unknown_in_relief, initial_submission_decision_unknown_after_noon, initial_submission_minute_out_of_range, initial_submission_last_minute_of_the_hour, intermediate_weekday_end, intermediate_friday_midnight_end, intermediate_saturday_end_with_relief, intermediate_saturday_end_excluded_entity, intermediate_saturday_end_decision_notified, intermediate_saturday_end_exclusion_unknown, intermediate_saturday_end_holidays_unknown, intermediate_new_year_holiday, intermediate_new_year_without_holiday, intermediate_minute_out_of_range, intermediate_last_minute_of_the_hour, intermediate_submission_on_the_end, intermediate_submission_one_minute_late, intermediate_submission_by_holiday_relief_noon, intermediate_submission_after_holiday_relief_noon, intermediate_submission_in_relief, intermediate_submission_excluded_entity_in_relief, final_same_day_number, final_end_of_february, final_end_of_leap_february, final_bank_holiday_end, final_sunday_end, final_sunday_end_fact_keys_not_read, final_holidays_unknown, final_real_date, final_date_that_does_not_exist, final_duplicate_holidays, final_unknown_key, final_not_an_attribute_list, final_submission_last_minute_of_the_end_day, final_submission_at_midnight_after_the_end, final_submission_one_minute_after_midnight, final_submission_by_monday_noon, final_submission_after_monday_noon, final_submission_holidays_unknown_by_monday_noon, final_submission_holidays_unknown_after_monday_noon, an_indeterminate_answer_has_no_citations, a_final_request_is_resolvable, the_status_projects_the_principal_functor]).
cp_test_fail_names([the_friday_midnight_end_gets_no_relief, the_saturday_end_with_relief_is_not_the_saturday_end, the_excluded_entity_gets_no_monday_noon, initial_submission_one_minute_late_is_not_met_pair, initial_submission_after_monday_noon_is_not_met_pair, intermediate_submission_excluded_entity_in_relief_is_not_met_pair, final_submission_holidays_unknown_after_monday_noon_is_not_not_met, an_indeterminate_request_is_not_resolvable]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
