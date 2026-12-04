% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_incident_report_deadlines_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_nis2_incident_report_deadlines, [report_period_end/6, report_deadline_met/8, notification_period_end_other_reading/7, decide_nis2_incident_report_deadlines/2, nis2_incident_report_deadlines_status/2, nis2_incident_report_deadlines_checklist/2, nis2_incident_report_deadlines_decision_resolvable/1, nis2_incident_report_deadlines_status_values/1]).
:- use_module(m__eu_nis2_incident_report_deadlines_kernel, [nis2_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_nis2_incident_report_deadlines_fixtures, [nis2_incident_report_deadlines_subject/1, nis2_incident_report_deadlines_profile_for/2, nis2_incident_report_deadlines_assess/2]).

expected_status(early_warning_period_ends_one_day_later, ends(period_end(date(2026, 12, 2), 10))).
expected_status(early_warning_in_the_last_hour_is_met, met).
expected_status(early_warning_in_the_hour_of_the_end_is_not_met, not_met).
expected_status(incident_notification_period_ends_after_seventy_two_hours, ends(period_end(date(2026, 12, 4), 10))).
expected_status(trust_service_notification_period_ends_after_twenty_four_hours, ends(period_end(date(2026, 12, 2), 10))).
expected_status(incident_notification_period_asks_for_the_trust_service_fact, indeterminate([trust_service_provider_incident_affects_trust_services])).
expected_status(incident_notification_period_for_the_last_hour_of_the_day, ends(period_end(date(2026, 12, 4), 23))).
expected_status(notification_within_twenty_four_hours_is_met_without_the_trust_service_fact, met).
expected_status(notification_after_twenty_four_hours_asks_for_the_trust_service_fact, indeterminate([trust_service_provider_incident_affects_trust_services])).
expected_status(notification_in_the_last_hour_of_seventy_two_is_met, met).
expected_status(notification_in_the_hour_of_the_seventy_two_hour_end_is_not_met, not_met).
expected_status(trust_service_notification_between_the_limits_is_not_met, not_met).
expected_status(other_entity_notification_between_the_limits_is_met, met).
expected_status(other_reading_ends_one_hour_later, ends(period_end(date(2026, 12, 4), 11))).
expected_status(other_reading_midnight_is_hour_zero_of_the_next_day, ends(period_end(date(2026, 12, 5), 0))).
expected_status(other_reading_of_a_month_step_equals_the_book_end, ends(period_end(date(2026, 3, 2), 24))).
expected_status(final_report_ending_on_a_saturday_moves_to_monday, ends(period_end(date(2026, 3, 2), 24))).
expected_status(progress_report_has_the_final_report_end, ends(period_end(date(2026, 3, 2), 24))).
expected_status(final_report_period_asks_for_public_holidays, indeterminate([public_holidays])).
expected_status(final_report_on_a_holiday_moves_past_the_weekend, ends(period_end(date(2024, 4, 2), 24))).
expected_status(final_report_without_holidays_ends_on_the_nominal_day, ends(period_end(date(2024, 3, 29), 24))).
expected_status(final_report_after_handling_crosses_the_year, ends(period_end(date(2027, 1, 4), 24))).
expected_status(final_report_on_the_earliest_last_day_is_met_without_holidays, met).
expected_status(final_report_after_the_earliest_last_day_asks_for_holidays, indeterminate([public_holidays])).
expected_status(final_report_moved_by_a_holiday_is_met, met).
expected_status(final_report_without_a_holiday_is_not_met, not_met).
expected_status(hour_end_after_the_year_9999, ends(period_end(date(10000, 1, 3), 23))).
expected_status(month_end_after_december_9999, ends(period_end(date(10000, 1, 17), 24))).
expected_status(submission_on_an_earlier_day_is_contradictory, input_problems([contradictory_inputs([anchor_date, action_date])])).
expected_status(submission_at_an_earlier_hour_is_contradictory, input_problems([contradictory_inputs([anchor_hour, action_hour])])).
expected_status(submission_at_its_anchor_is_answered, met).
expected_status(contradiction_follows_the_profile_problems, input_problems([unknown_key(extra_fact), contradictory_inputs([anchor_date, action_date])])).
expected_status(repeated_trust_service_key_is_a_duplicate, input_problems([duplicate_key(trust_service_provider_incident_affects_trust_services)])).
expected_status(key_outside_the_contract_is_unknown, input_problems([unknown_key(extra_fact)])).
expected_status(profile_that_is_not_an_attribute_list, input_problems([wrong_type(profile)])).
expected_status(twenty_ninth_february_of_a_common_year_is_wrong_type, input_problems([wrong_type(anchor_date)])).
expected_status(twenty_ninth_february_of_a_leap_year_is_answered, ends(period_end(date(2024, 3, 1), 10))).
expected_status(hour_twenty_four_is_wrong_type, input_problems([wrong_type(anchor_hour)])).
expected_status(hour_twenty_three_is_answered, ends(period_end(date(2026, 12, 2), 23))).

all_subjects(Subjects) :-
    findall(Subject, nis2_incident_report_deadlines_subject(Subject), Subjects).

each_has_one_verdict([]).
each_has_one_verdict([Subject|Subjects]) :-
    findall(Verdict, nis2_incident_report_deadlines_assess(Subject, Verdict), Verdicts),
    length(Verdicts, 1),
    each_has_one_verdict(Subjects).

each_has_its_checklist([]).
each_has_its_checklist([Subject|Subjects]) :-
    nis2_incident_report_deadlines_profile_for(Subject, Case),
    expected_status(Subject, ExpectedStatus),
    nis2_incident_report_deadlines_checklist(Case, [item(_, ItemStatus, _)|_]),
    ItemStatus == ExpectedStatus,
    nis2_incident_report_deadlines_decision_resolvable(Case),
    each_has_its_checklist(Subjects).

each_has_matching_citations([]).
each_has_matching_citations([Subject|Subjects]) :-
    nis2_incident_report_deadlines_assess(Subject, nis2_incident_report_deadlines_verdict(Status, Citations)),
    citations_match(Status, Citations),
    each_has_matching_citations(Subjects).

citations_match(met, [_|_]).
citations_match(not_met, [_|_]).
citations_match(ends(_), [_|_]).
citations_match(indeterminate(_), []).
citations_match(input_problems(_), []).

each_status_in_vocabulary([], _).
each_status_in_vocabulary([Subject|Subjects], StatusValues) :-
    nis2_incident_report_deadlines_assess(Subject, nis2_incident_report_deadlines_verdict(Status, _)),
    functor(Status, StatusName, _),
    member(StatusName, StatusValues),
    each_status_in_vocabulary(Subjects, StatusValues).

subject_status(Subject, Status) :-
    nis2_incident_report_deadlines_assess(Subject, nis2_incident_report_deadlines_verdict(Status, _)).

subject_citations(Subject, SortedCitations) :-
    nis2_incident_report_deadlines_assess(Subject, nis2_incident_report_deadlines_verdict(_, Citations)),
    clausal_msort(Citations, SortedCitations).

test(every_subject_resolves_to_its_expected_status) :-
    findall(Subject - Status, (nis2_incident_report_deadlines_subject(Subject), subject_status(Subject, Status)), ActualPairs),
    findall(Subject - Status, expected_status(Subject, Status), ExpectedPairs),
    clausal_msort(ActualPairs, SortedActualPairs),
    clausal_msort(ExpectedPairs, SortedExpectedPairs),
    SortedActualPairs == SortedExpectedPairs.
test(every_subject_has_exactly_one_verdict) :-
    all_subjects(Subjects),
    Subjects = [_|_],
    each_has_one_verdict(Subjects).
test(every_subject_has_a_non_empty_checklist_with_its_status) :-
    all_subjects(Subjects),
    each_has_its_checklist(Subjects).
test(final_statuses_cite_and_other_statuses_do_not) :-
    all_subjects(Subjects),
    each_has_matching_citations(Subjects).
test(every_status_is_in_the_status_vocabulary) :-
    all_subjects(Subjects),
    nis2_incident_report_deadlines_status_values(StatusValues),
    each_status_in_vocabulary(Subjects, StatusValues).
test(status_projection_agrees_with_the_verdict) :-
    nis2_incident_report_deadlines_profile_for(early_warning_in_the_last_hour_is_met, Case),
    nis2_incident_report_deadlines_status(Case, Status),
    Status == met.
test(checklist_and_resolvable_hold_on_the_baseline_fixture) :-
    nis2_incident_report_deadlines_profile_for(early_warning_period_ends_one_day_later, Case),
    nis2_incident_report_deadlines_checklist(Case, [item(_, ItemStatus, [_|_])]),
    ItemStatus == ends(period_end(date(2026, 12, 2), 10)),
    nis2_incident_report_deadlines_decision_resolvable(Case).
test(the_public_interface_resolves_on_the_baseline_fixture) :-
    nis2_incident_report_deadlines_profile_for(early_warning_in_the_last_hour_is_met, Case),
    findall(Verdict, decide_nis2_incident_report_deadlines(Case, Verdict), Verdicts),
    Verdicts == [nis2_incident_report_deadlines_verdict(met, [cite(eu_dir_2022_2555_art_23_4_a)])].
test(report_period_end_gives_an_hour_end) :-
    findall(Result - Citations, report_period_end([], early_warning, date(2026, 12, 1), 10, Result, Citations), Answers),
    Answers == [ends(period_end(date(2026, 12, 2), 10)) - [cite(eu_dir_2022_2555_art_23_4_a)]].
test(report_period_end_gives_the_seventy_two_hour_end) :-
    report_period_end([attribute(trust_service_provider_incident_affects_trust_services, false)], incident_notification, date(2026, 12, 1), 10, Result, Citations),
    Result == ends(period_end(date(2026, 12, 4), 10)),
    Citations == [cite(eu_dir_2022_2555_art_23_4_b)].
test(report_period_end_gives_a_month_end) :-
    report_period_end([attribute(public_holidays, [])], final_report, date(2026, 1, 31), 9, Result, Citations),
    Result == ends(period_end(date(2026, 3, 2), 24)),
    length(Citations, 9).
test(report_period_end_asks_for_the_trust_service_fact) :-
    report_period_end([], incident_notification, date(2026, 12, 1), 10, Result, Citations),
    Result == indeterminate([trust_service_provider_incident_affects_trust_services]),
    Citations == [].
test(report_period_end_asks_for_public_holidays) :-
    report_period_end([], final_report_after_handling, date(2026, 1, 31), 9, Result, Citations),
    Result == indeterminate([public_holidays]),
    Citations == [].
test(report_period_end_reports_input_problems) :-
    report_period_end(foo, bogus, date(2025, 2, 29), 24, Result, Citations),
    Result == input_problems([wrong_type(profile), wrong_type(step), wrong_type(anchor_date), wrong_type(anchor_hour)]),
    Citations == [].
test(report_deadline_met_gives_met) :-
    findall(Result - Citations, report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 9, Result, Citations), Answers),
    Answers == [met - [cite(eu_dir_2022_2555_art_23_4_a)]].
test(report_deadline_met_gives_not_met) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 10, Result, Citations),
    Result == not_met,
    Citations == [cite(eu_dir_2022_2555_art_23_4_a)].
test(report_deadline_met_asks_for_the_trust_service_fact) :-
    report_deadline_met([], incident_notification, date(2026, 12, 1), 10, date(2026, 12, 3), 10, Result, Citations),
    Result == indeterminate([trust_service_provider_incident_affects_trust_services]),
    Citations == [].
test(report_deadline_met_asks_for_public_holidays) :-
    report_deadline_met([], final_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0, Result, Citations),
    Result == indeterminate([public_holidays]),
    Citations == [].
test(report_deadline_met_month_step_is_met_with_a_holiday) :-
    report_deadline_met([attribute(public_holidays, [date(2026, 3, 2)])], progress_report, date(2026, 1, 31), 9, date(2026, 3, 3), 0, Result, Citations),
    Result == met,
    length(Citations, 10).
test(report_deadline_met_reports_an_argument_problem) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 24, Result, Citations),
    Result == input_problems([wrong_type(action_hour)]),
    Citations == [].
test(report_deadline_met_reports_a_submission_before_its_anchor) :-
    report_deadline_met([], final_report_after_handling, date(2026, 12, 1), 10, date(2026, 12, 1), 9, Result, Citations),
    Result == input_problems([contradictory_inputs([anchor_hour, action_hour])]),
    Citations == [].
test(other_reading_query_gives_an_end_one_hour_later) :-
    findall(Reading - Result - Citations, notification_period_end_other_reading([], early_warning, date(2026, 12, 1), 10, Reading, Result, Citations), Answers),
    Answers == [end_of_hour - ends(period_end(date(2026, 12, 2), 11)) - [cite(eu_dir_2022_2555_art_23_4_a), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_a)]].
test(other_reading_query_gives_the_trust_service_end) :-
    notification_period_end_other_reading([attribute(trust_service_provider_incident_affects_trust_services, true)], incident_notification, date(2026, 12, 1), 23, Reading, Result, _),
    Reading == end_of_hour,
    Result == ends(period_end(date(2026, 12, 3), 0)).
test(other_reading_query_gives_the_month_end_of_the_book) :-
    notification_period_end_other_reading([attribute(public_holidays, [])], final_report, date(2026, 12, 4), 9, Reading, Result, _),
    Reading == end_of_hour,
    Result == ends(period_end(date(2027, 1, 4), 24)).
test(other_reading_query_asks_for_the_trust_service_fact) :-
    notification_period_end_other_reading([], incident_notification, date(2026, 12, 1), 10, Reading, Result, Citations),
    Reading == end_of_hour,
    Result == indeterminate([trust_service_provider_incident_affects_trust_services]),
    Citations == [].
test(other_reading_query_asks_for_public_holidays) :-
    notification_period_end_other_reading([], progress_report, date(2026, 12, 1), 10, Reading, Result, Citations),
    Reading == end_of_hour,
    Result == indeterminate([public_holidays]),
    Citations == [].
test(other_reading_query_reports_input_problems) :-
    notification_period_end_other_reading([attribute(extra_fact, 1)], early_warning, date(2026, 12, 1), 24, Reading, Result, Citations),
    Reading == end_of_hour,
    Result == input_problems([unknown_key(extra_fact), wrong_type(anchor_hour)]),
    Citations == [].
test(the_input_check_accepts_a_well_formed_profile) :-
    nis2_incident_report_deadlines_input_problems([attribute(public_holidays, [date(2026, 12, 25)])], Problems),
    Problems == [].
test(the_input_check_names_a_wrong_type) :-
    nis2_incident_report_deadlines_input_problems([attribute(trust_service_provider_incident_affects_trust_services, yes)], Problems),
    Problems == [wrong_type(trust_service_provider_incident_affects_trust_services)].
test(early_warning_in_the_last_hour_is_met) :-
    subject_status(early_warning_in_the_last_hour_is_met, met).
test(early_warning_in_the_hour_of_the_end_is_not_met) :-
    subject_status(early_warning_in_the_hour_of_the_end_is_not_met, not_met).
test(notification_in_the_last_hour_of_seventy_two_is_met) :-
    subject_status(notification_in_the_last_hour_of_seventy_two_is_met, met).
test(notification_in_the_hour_of_the_seventy_two_hour_end_is_not_met) :-
    subject_status(notification_in_the_hour_of_the_seventy_two_hour_end_is_not_met, not_met).
test(notification_within_twenty_four_hours_needs_no_trust_service_fact) :-
    subject_status(notification_within_twenty_four_hours_is_met_without_the_trust_service_fact, met).
test(notification_one_hour_later_asks_for_the_trust_service_fact) :-
    subject_status(notification_after_twenty_four_hours_asks_for_the_trust_service_fact, indeterminate([trust_service_provider_incident_affects_trust_services])).
test(trust_service_provider_between_the_limits_is_not_met) :-
    subject_status(trust_service_notification_between_the_limits_is_not_met, not_met).
test(other_entity_between_the_limits_is_met) :-
    subject_status(other_entity_notification_between_the_limits_is_met, met).
test(notification_deadline_cites_both_provisions) :-
    subject_citations(other_entity_notification_between_the_limits_is_met, Citations),
    Citations == [cite(eu_dir_2022_2555_art_23_4), cite(eu_dir_2022_2555_art_23_4_b)].
test(trust_service_period_cites_the_last_sentence) :-
    subject_citations(trust_service_notification_period_ends_after_twenty_four_hours, Citations),
    Citations == [cite(eu_dir_2022_2555_art_23_4)].
test(seventy_two_hour_period_cites_point_b) :-
    subject_citations(incident_notification_period_ends_after_seventy_two_hours, Citations),
    Citations == [cite(eu_dir_2022_2555_art_23_4_b)].
test(other_reading_is_one_hour_after_the_book_end) :-
    subject_status(incident_notification_period_ends_after_seventy_two_hours, ends(period_end(BookDate, BookHour))),
    subject_status(other_reading_ends_one_hour_later, ends(period_end(OtherDate, OtherHour))),
    BookDate == OtherDate,
    OtherHour =:= BookHour + 1.
test(other_reading_cites_the_regulation) :-
    subject_citations(other_reading_ends_one_hour_later, Citations),
    Citations == [cite(eu_dir_2022_2555_art_23_4_b), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2), cite(eu_reg_1971_1182_art_3_2_a)].
test(other_reading_of_a_month_step_has_the_book_citations) :-
    subject_citations(other_reading_of_a_month_step_equals_the_book_end, OtherCitations),
    subject_citations(final_report_ending_on_a_saturday_moves_to_monday, BookCitations),
    OtherCitations == BookCitations.
test(final_report_on_the_earliest_last_day_needs_no_holidays) :-
    subject_status(final_report_on_the_earliest_last_day_is_met_without_holidays, met).
test(final_report_the_next_day_asks_for_holidays) :-
    subject_status(final_report_after_the_earliest_last_day_asks_for_holidays, indeterminate([public_holidays])).
test(final_report_moved_by_a_holiday_is_met) :-
    subject_status(final_report_moved_by_a_holiday_is_met, met).
test(final_report_without_a_holiday_is_not_met) :-
    subject_status(final_report_without_a_holiday_is_not_met, not_met).
test(holidays_move_the_month_end) :-
    subject_status(final_report_on_a_holiday_moves_past_the_weekend, ends(period_end(date(2024, 4, 2), 24))).
test(no_holidays_keep_the_nominal_day) :-
    subject_status(final_report_without_holidays_ends_on_the_nominal_day, ends(period_end(date(2024, 3, 29), 24))).
test(progress_report_cites_point_e_as_well_as_point_d) :-
    subject_citations(progress_report_has_the_final_report_end, Citations),
    member(cite(eu_dir_2022_2555_art_23_4_d), Citations),
    member(cite(eu_dir_2022_2555_art_23_4_e), Citations),
    length(Citations, 10).
test(final_report_after_handling_cites_point_e) :-
    subject_citations(final_report_after_handling_crosses_the_year, Citations),
    member(cite(eu_dir_2022_2555_art_23_4_e), Citations),
    length(Citations, 9).
test(an_hour_end_is_written_in_the_year_ten_thousand) :-
    subject_status(hour_end_after_the_year_9999, ends(period_end(date(10000, 1, 3), 23))).
test(a_month_end_is_written_in_the_year_ten_thousand) :-
    subject_status(month_end_after_december_9999, ends(period_end(date(10000, 1, 17), 24))).
test(a_submission_on_an_earlier_day_is_contradictory) :-
    subject_status(submission_on_an_earlier_day_is_contradictory, input_problems([contradictory_inputs([anchor_date, action_date])])).
test(a_submission_at_an_earlier_hour_is_contradictory) :-
    subject_status(submission_at_an_earlier_hour_is_contradictory, input_problems([contradictory_inputs([anchor_hour, action_hour])])).
test(a_submission_at_its_anchor_is_met) :-
    subject_status(submission_at_its_anchor_is_answered, met).
test(the_contradiction_comes_after_the_profile_problems) :-
    subject_status(contradiction_follows_the_profile_problems, input_problems([unknown_key(extra_fact), contradictory_inputs([anchor_date, action_date])])).
test(a_repeated_key_is_a_duplicate_only) :-
    subject_status(repeated_trust_service_key_is_a_duplicate, input_problems([duplicate_key(trust_service_provider_incident_affects_trust_services)])).
test(an_unknown_key_is_named) :-
    subject_status(key_outside_the_contract_is_unknown, input_problems([unknown_key(extra_fact)])).
test(a_profile_that_is_not_a_list_is_wrong_type) :-
    subject_status(profile_that_is_not_an_attribute_list, input_problems([wrong_type(profile)])).
test(twenty_ninth_february_2025_is_wrong_type) :-
    subject_status(twenty_ninth_february_of_a_common_year_is_wrong_type, input_problems([wrong_type(anchor_date)])).
test(twenty_ninth_february_2024_is_answered) :-
    subject_status(twenty_ninth_february_of_a_leap_year_is_answered, ends(period_end(date(2024, 3, 1), 10))).
test(hour_twenty_four_is_wrong_type) :-
    subject_status(hour_twenty_four_is_wrong_type, input_problems([wrong_type(anchor_hour)])).
test(hour_twenty_three_is_answered) :-
    subject_status(hour_twenty_three_is_answered, ends(period_end(date(2026, 12, 2), 23))).
test(the_facade_answers_a_period_case_directly) :-
    decide_nis2_incident_report_deadlines(period_end_case([], early_warning, date(2026, 12, 1), 10), nis2_incident_report_deadlines_verdict(Status, Citations)),
    Status == ends(period_end(date(2026, 12, 2), 10)),
    Citations == [cite(eu_dir_2022_2555_art_23_4_a)].

test(report_period_end_is_not_the_other_reading, fail) :-
    report_period_end([], early_warning, date(2026, 12, 1), 10, ends(period_end(date(2026, 12, 2), 11)), _).
test(report_deadline_met_one_hour_late_is_never_met, fail) :-
    report_deadline_met([], early_warning, date(2026, 12, 1), 10, date(2026, 12, 2), 10, met, _).
test(other_reading_query_is_not_the_book_end, fail) :-
    notification_period_end_other_reading([], early_warning, date(2026, 12, 1), 10, _, ends(period_end(date(2026, 12, 2), 10)), _).
test(early_warning_in_the_last_hour_is_not_not_met, fail) :-
    subject_status(early_warning_in_the_last_hour_is_met, not_met).
test(early_warning_in_the_hour_of_the_end_is_never_met, fail) :-
    subject_status(early_warning_in_the_hour_of_the_end_is_not_met, met).
test(notification_in_the_hour_of_the_seventy_two_hour_end_is_never_met, fail) :-
    subject_status(notification_in_the_hour_of_the_seventy_two_hour_end_is_not_met, met).
test(notification_one_hour_later_is_not_met_yet, fail) :-
    subject_status(notification_after_twenty_four_hours_asks_for_the_trust_service_fact, met).
test(other_entity_between_the_limits_is_never_not_met, fail) :-
    subject_status(other_entity_notification_between_the_limits_is_met, not_met).
test(other_reading_is_not_the_book_end, fail) :-
    subject_status(other_reading_ends_one_hour_later, ends(period_end(date(2026, 12, 4), 10))).
test(other_reading_midnight_is_never_hour_twenty_four, fail) :-
    subject_status(other_reading_midnight_is_hour_zero_of_the_next_day, ends(period_end(date(2026, 12, 4), 24))).
test(final_report_the_next_day_is_not_met_yet, fail) :-
    subject_status(final_report_after_the_earliest_last_day_asks_for_holidays, met).
test(final_report_without_a_holiday_is_never_met, fail) :-
    subject_status(final_report_without_a_holiday_is_not_met, met).
test(no_holidays_do_not_move_the_month_end, fail) :-
    subject_status(final_report_without_holidays_ends_on_the_nominal_day, ends(period_end(date(2024, 4, 2), 24))).
test(a_submission_at_an_earlier_hour_is_never_met, fail) :-
    subject_status(submission_at_an_earlier_hour_is_contradictory, met).
test(twenty_ninth_february_2024_is_not_wrong_type, fail) :-
    subject_status(twenty_ninth_february_of_a_leap_year_is_answered, input_problems(_)).
test(hour_twenty_three_is_not_wrong_type, fail) :-
    subject_status(hour_twenty_three_is_answered, input_problems(_)).

cp_test_names([every_subject_resolves_to_its_expected_status, every_subject_has_exactly_one_verdict, every_subject_has_a_non_empty_checklist_with_its_status, final_statuses_cite_and_other_statuses_do_not, every_status_is_in_the_status_vocabulary, status_projection_agrees_with_the_verdict, checklist_and_resolvable_hold_on_the_baseline_fixture, the_public_interface_resolves_on_the_baseline_fixture, report_period_end_gives_an_hour_end, report_period_end_gives_the_seventy_two_hour_end, report_period_end_gives_a_month_end, report_period_end_asks_for_the_trust_service_fact, report_period_end_asks_for_public_holidays, report_period_end_reports_input_problems, report_deadline_met_gives_met, report_deadline_met_gives_not_met, report_deadline_met_asks_for_the_trust_service_fact, report_deadline_met_asks_for_public_holidays, report_deadline_met_month_step_is_met_with_a_holiday, report_deadline_met_reports_an_argument_problem, report_deadline_met_reports_a_submission_before_its_anchor, other_reading_query_gives_an_end_one_hour_later, other_reading_query_gives_the_trust_service_end, other_reading_query_gives_the_month_end_of_the_book, other_reading_query_asks_for_the_trust_service_fact, other_reading_query_asks_for_public_holidays, other_reading_query_reports_input_problems, the_input_check_accepts_a_well_formed_profile, the_input_check_names_a_wrong_type, early_warning_in_the_last_hour_is_met, early_warning_in_the_hour_of_the_end_is_not_met, notification_in_the_last_hour_of_seventy_two_is_met, notification_in_the_hour_of_the_seventy_two_hour_end_is_not_met, notification_within_twenty_four_hours_needs_no_trust_service_fact, notification_one_hour_later_asks_for_the_trust_service_fact, trust_service_provider_between_the_limits_is_not_met, other_entity_between_the_limits_is_met, notification_deadline_cites_both_provisions, trust_service_period_cites_the_last_sentence, seventy_two_hour_period_cites_point_b, other_reading_is_one_hour_after_the_book_end, other_reading_cites_the_regulation, other_reading_of_a_month_step_has_the_book_citations, final_report_on_the_earliest_last_day_needs_no_holidays, final_report_the_next_day_asks_for_holidays, final_report_moved_by_a_holiday_is_met, final_report_without_a_holiday_is_not_met, holidays_move_the_month_end, no_holidays_keep_the_nominal_day, progress_report_cites_point_e_as_well_as_point_d, final_report_after_handling_cites_point_e, an_hour_end_is_written_in_the_year_ten_thousand, a_month_end_is_written_in_the_year_ten_thousand, a_submission_on_an_earlier_day_is_contradictory, a_submission_at_an_earlier_hour_is_contradictory, a_submission_at_its_anchor_is_met, the_contradiction_comes_after_the_profile_problems, a_repeated_key_is_a_duplicate_only, an_unknown_key_is_named, a_profile_that_is_not_a_list_is_wrong_type, twenty_ninth_february_2025_is_wrong_type, twenty_ninth_february_2024_is_answered, hour_twenty_four_is_wrong_type, hour_twenty_three_is_answered, the_facade_answers_a_period_case_directly]).
cp_test_fail_names([report_period_end_is_not_the_other_reading, report_deadline_met_one_hour_late_is_never_met, other_reading_query_is_not_the_book_end, early_warning_in_the_last_hour_is_not_not_met, early_warning_in_the_hour_of_the_end_is_never_met, notification_in_the_hour_of_the_seventy_two_hour_end_is_never_met, notification_one_hour_later_is_not_met_yet, other_entity_between_the_limits_is_never_not_met, other_reading_is_not_the_book_end, other_reading_midnight_is_never_hour_twenty_four, final_report_the_next_day_is_not_met_yet, final_report_without_a_holiday_is_never_met, no_holidays_do_not_move_the_month_end, a_submission_at_an_earlier_hour_is_never_met, twenty_ninth_february_2024_is_not_wrong_type, hour_twenty_three_is_not_wrong_type]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
