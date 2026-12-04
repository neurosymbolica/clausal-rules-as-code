% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2, initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_period_end/4, final_report_deadline_met/7, notification_period_end_other_reading/10, notification_period_end_other_reading/7, initial_notification_delay_notice_period_end/9, intermediate_report_delay_notice_deadline_met/9, final_report_delay_notice_period_end/4, final_report_delay_notice_deadline_met/7, delay_notice_duty_content/3]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_profile_for/2]).

test(the_ordinary_entity_yields_exactly_one_status) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Status, dora_incident_report_deadlines_status(Profile, Status), Statuses),
    Statuses == [weekend_relief_applies].
test(the_verdict_carries_a_citation) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Verdict, decide_dora_incident_report_deadlines(Profile, Verdict), Verdicts),
    Verdicts == [dora_incident_report_deadlines_verdict(weekend_relief_applies, [cite(eu_reg_2025_301_art_5_4)])].
test(a_status_compound_carries_no_citation) :-
    dora_incident_report_deadlines_profile_for(entity_exclusion_unstated, Profile),
    findall(Verdict, decide_dora_incident_report_deadlines(Profile, Verdict), Verdicts),
    Verdicts == [dora_incident_report_deadlines_verdict(indeterminate([entity_excluded_from_weekend_relief]), [])].
test(a_classification_at_the_twenty_four_hour_mark_leaves_no_time) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result, initial_notification_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 2), 10, 0, Result, _Citations), Results),
    Results = [ends(period_end(date(2025, 12, 2), 10, 0))].
test(a_classification_one_minute_later_keeps_four_hours) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result, initial_notification_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 2), 10, 1, Result, _Citations), Results),
    Results = [ends(period_end(date(2025, 12, 2), 14, 1))].
test(twenty_three_hours_fifty_minutes_counts_as_twenty_four) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result, initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 2), 8, 0, date(2025, 12, 2), 9, 50, Result, _Citations), Results),
    Results = [met].
test(twenty_four_hours_one_minute_counts_as_twenty_five) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result, initial_notification_deadline_met(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 2), 8, 0, date(2025, 12, 2), 10, 1, Result, _Citations), Results),
    Results = [not_met].
test(a_midnight_end_and_the_next_midnight_are_one_instant) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result, initial_notification_period_end(Profile, date(2025, 12, 5), 0, 0, date(2025, 12, 5), 20, 0, Result, _EndCitations), EndResults),
    EndResults = [ends(period_end(date(2025, 12, 5), 24, 0))],
    findall(Result, initial_notification_deadline_met(Profile, date(2025, 12, 5), 0, 0, date(2025, 12, 5), 20, 0, date(2025, 12, 6), 0, 0, Result, _AtCitations), AtResults),
    AtResults = [met],
    findall(Result, initial_notification_deadline_met(Profile, date(2025, 12, 5), 0, 0, date(2025, 12, 5), 20, 0, date(2025, 12, 6), 0, 1, Result, _LateCitations), LateResults),
    LateResults = [not_met].
test(the_other_reading_of_the_initial_notification_rounds_down) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result, initial_notification_period_end(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, Result, _OwnCitations), OwnResults),
    OwnResults = [ends(period_end(date(2025, 12, 1), 16, 45))],
    findall(Reading - Result, notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 20, date(2025, 12, 1), 12, 45, Reading, Result, _OtherCitations), OtherAnswers),
    OtherAnswers = [drafters_reading(start_of_hour) - ends(period_end(date(2025, 12, 1), 16, 0))].
test(each_relief_state_gives_one_intermediate_end) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_italy_december, ItalyProfile),
    findall(Result - Citations, intermediate_report_period_end(ItalyProfile, date(2025, 12, 3), 9, 15, Result, Citations), ItalyAnswers),
    ItalyAnswers = [ends(period_end(date(2025, 12, 9), 12, 0)) - [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]],
    dora_incident_report_deadlines_profile_for(credit_institution, CreditProfile),
    findall(Result, intermediate_report_period_end(CreditProfile, date(2025, 12, 3), 9, 15, Result, _CreditCitations), CreditResults),
    CreditResults = [ends(period_end(date(2025, 12, 6), 9, 15))],
    dora_incident_report_deadlines_profile_for(ordinary_entity_holidays_unstated, UnstatedProfile),
    findall(Result - Citations, intermediate_report_period_end(UnstatedProfile, date(2025, 12, 3), 9, 15, Result, Citations), UnstatedAnswers),
    UnstatedAnswers = [indeterminate([bank_holidays]) - []].
test(the_missing_decision_is_named_on_a_weekend_end) :-
    dora_incident_report_deadlines_profile_for(entity_decision_unstated, Profile),
    findall(Result, intermediate_report_period_end(Profile, date(2025, 12, 3), 9, 15, Result, _Citations), Results),
    Results = [indeterminate([competent_authority_decision_notified])].
test(a_weekday_end_needs_no_exclusion_key) :-
    dora_incident_report_deadlines_profile_for(entity_exclusion_unstated, Profile),
    findall(Result, intermediate_report_period_end(Profile, date(2025, 12, 1), 10, 30, Result, _Citations), Results),
    Results = [ends(period_end(date(2025, 12, 4), 10, 30))].
test(an_intermediate_report_at_noon_and_one_minute_later) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_italy_december, Profile),
    findall(Result, intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 9), 12, 0, Result, _NoonCitations), NoonResults),
    NoonResults = [met],
    findall(Result, intermediate_report_deadline_met(Profile, date(2025, 12, 3), 9, 15, date(2025, 12, 9), 12, 1, Result, _LateCitations), LateResults),
    LateResults = [not_met].
test(the_one_month_ends_on_the_same_date_or_the_last_day) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result - Citations, final_report_period_end(Profile, date(2025, 1, 31), Result, Citations), JanuaryAnswers),
    JanuaryAnswers = [ends(period_end(date(2025, 2, 28), 24, 0)) - [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]],
    findall(Result, final_report_period_end(Profile, date(2028, 1, 31), Result, _LeapCitations), LeapResults),
    LeapResults = [ends(period_end(date(2028, 2, 29), 24, 0))].
test(a_bank_holiday_final_end_moves_to_monday_noon) :-
    findall(Result, final_report_period_end([attribute(bank_holidays, [date(2025, 2, 28)])], date(2025, 1, 31), Result, _Citations), Results),
    Results = [ends(period_end(date(2025, 3, 3), 12, 0))].
test(a_final_report_around_monday_noon_without_holidays) :-
    findall(Result, final_report_deadline_met([], date(2025, 10, 1), date(2025, 11, 3), 12, 0, Result, _NoonCitations), NoonResults),
    NoonResults = [met],
    findall(Result - Citations, final_report_deadline_met([], date(2025, 10, 1), date(2025, 11, 3), 12, 1, Result, Citations), LateAnswers),
    LateAnswers = [indeterminate([bank_holidays]) - []].
test(the_initial_notice_end_adds_article_5_3) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result - Citations, initial_notification_delay_notice_period_end(Profile, date(2025, 12, 1), 10, 0, date(2025, 12, 1), 12, 30, Result, Citations), Answers),
    Answers = [ends(period_end(date(2025, 12, 1), 16, 30)) - [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]].
test(the_final_notice_end_is_the_relieved_end) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result - Citations, final_report_delay_notice_period_end(Profile, date(2025, 10, 1), Result, Citations), Answers),
    Answers = [ends(period_end(date(2025, 11, 3), 12, 0)) - [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]].
test(a_final_notice_around_monday_noon) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result, final_report_delay_notice_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 0, Result, _NoonCitations), NoonResults),
    NoonResults = [met],
    findall(Result, final_report_delay_notice_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 1, Result, _LateCitations), LateResults),
    LateResults = [not_met].
test(an_intermediate_notice_around_its_end) :-
    dora_incident_report_deadlines_profile_for(ordinary_entity_no_holidays, Profile),
    findall(Result, intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 4), 10, 30, Result, _AtCitations), AtResults),
    AtResults = [met],
    findall(Result, intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 4), 10, 31, Result, _LateCitations), LateResults),
    LateResults = [not_met].
test(the_duty_is_read_out_once) :-
    dora_incident_report_deadlines_profile_for(credit_institution, Profile),
    findall(Result - Citations, delay_notice_duty_content(Profile, Result, Citations), Answers),
    Answers = [duties([inform_competent_authority_of_inability, explain_reasons_for_delay]) - [cite(eu_reg_2025_301_art_5_3)]].
test(the_problems_come_profile_first_then_arguments_in_order) :-
    findall(Result - Citations, initial_notification_period_end(wrong, date(2025, 2, 29), 24, 0, date(2025, 12, 1), 12, 60, Result, Citations), Answers),
    Answers = [input_problems([wrong_type(profile), wrong_type(awareness_date), wrong_type(awareness_hour), wrong_type(classification_minute)]) - []].
test(a_notification_before_awareness_names_awareness_first) :-
    findall(Result, initial_notification_deadline_met([], date(2025, 12, 1), 10, 30, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 10, 0, Result, _Citations), Results),
    Results = [input_problems([contradictory_inputs([awareness_minute, initial_notification_minute])])].
test(the_reading_is_given_with_input_problems) :-
    findall(Reading - Result, notification_period_end_other_reading(wrong, date(2025, 12, 1), 10, 30, Reading, Result, _Citations), Answers),
    Answers = [drafters_reading(start_of_hour) - input_problems([wrong_type(profile)])].

cp_test_names([the_ordinary_entity_yields_exactly_one_status, the_verdict_carries_a_citation, a_status_compound_carries_no_citation, a_classification_at_the_twenty_four_hour_mark_leaves_no_time, a_classification_one_minute_later_keeps_four_hours, twenty_three_hours_fifty_minutes_counts_as_twenty_four, twenty_four_hours_one_minute_counts_as_twenty_five, a_midnight_end_and_the_next_midnight_are_one_instant, the_other_reading_of_the_initial_notification_rounds_down, each_relief_state_gives_one_intermediate_end, the_missing_decision_is_named_on_a_weekend_end, a_weekday_end_needs_no_exclusion_key, an_intermediate_report_at_noon_and_one_minute_later, the_one_month_ends_on_the_same_date_or_the_last_day, a_bank_holiday_final_end_moves_to_monday_noon, a_final_report_around_monday_noon_without_holidays, the_initial_notice_end_adds_article_5_3, the_final_notice_end_is_the_relieved_end, a_final_notice_around_monday_noon, an_intermediate_notice_around_its_end, the_duty_is_read_out_once, the_problems_come_profile_first_then_arguments_in_order, a_notification_before_awareness_names_awareness_first, the_reading_is_given_with_input_problems]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
