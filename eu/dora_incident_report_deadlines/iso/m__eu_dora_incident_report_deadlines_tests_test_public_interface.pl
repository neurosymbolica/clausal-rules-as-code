% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_checklist/2, dora_incident_report_deadlines_decision_resolvable/1, dora_incident_report_deadlines_status_values/1]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_subject/1, dora_incident_report_deadlines_profile_for/2, dora_incident_report_deadlines_assess/2]).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [initial_notification_period_end/9, initial_notification_deadline_met/12, intermediate_report_period_end/6, intermediate_report_deadline_met/9, final_report_period_end/4, final_report_deadline_met/7, notification_period_end_other_reading/10, notification_period_end_other_reading/7, initial_notification_delay_notice_period_end/9, initial_notification_delay_notice_deadline_met/12, intermediate_report_delay_notice_period_end/6, intermediate_report_delay_notice_deadline_met/9, final_report_delay_notice_period_end/4, final_report_delay_notice_deadline_met/7, delay_notice_duty_content/3]).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [dora_incident_report_deadlines_input_problems/2]).
:- use_module(m__eu_dora_incident_report_deadlines_queries, [dora_incident_report_deadlines_what_if/4]).

initial_citations([cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).

intermediate_citations([cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).

final_citations([cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]).

initial_notice_citations([cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).

intermediate_notice_citations([cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).

final_notice_citations([cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)]).

subject_status(Subject, Status) :-
    dora_incident_report_deadlines_assess(Subject, dora_incident_report_deadlines_verdict(Status, _Citations)).

subject_profile(Subject, Profile) :-
    dora_incident_report_deadlines_profile_for(Subject, Profile).

test(the_status_values_are_the_two_standings) :-
    dora_incident_report_deadlines_status_values([weekend_relief_applies, weekend_relief_excluded]).
test(the_ordinary_entity_has_the_relief) :-
    subject_status(ordinary_entity_no_holidays, weekend_relief_applies).
test(the_ordinary_entity_with_italian_holidays_has_the_relief) :-
    subject_status(ordinary_entity_italy_december, weekend_relief_applies).
test(the_ordinary_entity_without_holidays_given_has_the_relief) :-
    subject_status(ordinary_entity_holidays_unstated, weekend_relief_applies).
test(the_credit_institution_is_excluded) :-
    subject_status(credit_institution, weekend_relief_excluded).
test(the_systemic_entity_with_a_decision_is_excluded) :-
    subject_status(systemic_entity_with_decision, weekend_relief_excluded).
test(an_unstated_exclusion_is_named) :-
    dora_incident_report_deadlines_assess(entity_exclusion_unstated, dora_incident_report_deadlines_verdict(indeterminate([entity_excluded_from_weekend_relief]), [])).
test(an_unstated_decision_is_named) :-
    dora_incident_report_deadlines_assess(entity_decision_unstated, dora_incident_report_deadlines_verdict(indeterminate([competent_authority_decision_notified]), [])).
test(a_duplicate_list_and_an_unknown_key_are_refused) :-
    dora_incident_report_deadlines_assess(profile_with_duplicate_holidays, dora_incident_report_deadlines_verdict(input_problems([duplicate_key(bank_holidays), unknown_key(member_state)]), [])).
test(an_unreal_holiday_is_refused) :-
    subject_status(holiday_list_with_unreal_day, input_problems([wrong_type(bank_holidays)])).
test(a_leap_day_holiday_is_accepted) :-
    subject_status(holiday_list_with_leap_day, weekend_relief_applies).
test(every_subject_gets_exactly_one_verdict) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    findall(Subject, (dora_incident_report_deadlines_subject(Subject), dora_incident_report_deadlines_assess(Subject, _Verdict)), AnsweredSubjects),
    Subjects == AnsweredSubjects.
test(every_subject_has_a_checklist_and_resolves) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    findall(Subject, (dora_incident_report_deadlines_subject(Subject), subject_profile(Subject, Profile), dora_incident_report_deadlines_decision_resolvable(Profile), dora_incident_report_deadlines_checklist(Profile, [_FirstItem|_OtherItems])), CheckedSubjects),
    Subjects == CheckedSubjects.
test(the_ordinary_checklist_is_met_on_both_grounds) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    dora_incident_report_deadlines_checklist(Profile, [item(entity_not_excluded_under_article_5_5, met, cite(eu_reg_2025_301_art_5_4)), item(no_competent_authority_decision_under_article_5_6, met, cite(eu_reg_2025_301_art_5_4))]).
test(the_credit_institution_checklist_is_unmet_on_the_exclusion) :-
    subject_profile(credit_institution, Profile),
    dora_incident_report_deadlines_checklist(Profile, [item(entity_not_excluded_under_article_5_5, unmet(weekend_relief_excluded), cite(eu_reg_2025_301_art_5_4)), item(no_competent_authority_decision_under_article_5_6, met, cite(eu_reg_2025_301_art_5_4))]).
test(the_status_projection_agrees_with_the_verdict) :-
    subject_profile(credit_institution, Profile),
    dora_incident_report_deadlines_status(Profile, weekend_relief_excluded),
    decide_dora_incident_report_deadlines(Profile, dora_incident_report_deadlines_verdict(weekend_relief_excluded, _Citations)).
test(the_input_check_reads_the_profile_only) :-
    subject_profile(profile_with_duplicate_holidays, Profile),
    dora_incident_report_deadlines_input_problems(Profile, [duplicate_key(bank_holidays), unknown_key(member_state)]).
test(what_if_the_ordinary_entity_were_excluded) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    dora_incident_report_deadlines_what_if(Profile, entity_excluded_from_weekend_relief, true, weekend_relief_excluded).
test(what_if_the_credit_institution_were_not_excluded) :-
    subject_profile(credit_institution, Profile),
    dora_incident_report_deadlines_what_if(Profile, entity_excluded_from_weekend_relief, false, weekend_relief_applies).
test(the_initial_notification_ends_four_hours_after_classification) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    initial_citations(Citations),
    findall(Result - ResultCitations, initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, Result, ResultCitations), Answers),
    Answers == [ends(period_end(date(2025, 12, 2), 0, 30)) - Citations].
test(a_classification_at_twenty_four_hours_leaves_no_time) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 2), 9, 0, ends(period_end(date(2025, 12, 2), 9, 0)), _Citations).
test(a_classification_one_minute_later_keeps_only_the_four_hours) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    initial_notification_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 2), 9, 1, ends(period_end(date(2025, 12, 2), 13, 1)), _Citations).
test(the_other_reading_of_the_initial_notification_counts_whole_hours) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    initial_citations(Citations),
    findall(Reading - Result - ResultCitations, notification_period_end_other_reading(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, Reading, Result, ResultCitations), Answers),
    Answers == [drafters_reading(start_of_hour) - ends(period_end(date(2025, 12, 1), 24, 0)) - Citations].
test(an_initial_notification_at_its_end_is_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    initial_citations(Citations),
    initial_notification_deadline_met(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, date(2025, 12, 2), 0, 30, met, Citations).
test(an_initial_notification_one_minute_late_is_not_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    findall(Result, initial_notification_deadline_met(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, date(2025, 12, 2), 0, 31, Result, _Citations), Results),
    Results == [not_met].
test(a_late_notification_on_a_working_day_is_settled_without_the_decision) :-
    subject_profile(entity_decision_unstated, Profile),
    initial_notification_deadline_met(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, date(2025, 12, 2), 0, 31, not_met, _Citations).
test(a_notification_before_awareness_names_the_minutes) :-
    initial_notification_deadline_met([], date(2025, 12, 1), 9, 30, date(2025, 12, 1), 20, 30, date(2025, 12, 1), 9, 29, input_problems([contradictory_inputs([awareness_minute, initial_notification_minute])]), []).
test(a_notification_before_classification_names_the_hours) :-
    initial_notification_deadline_met([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, date(2025, 12, 1), 19, 45, input_problems([contradictory_inputs([classification_hour, initial_notification_hour])]), []).
test(a_saturday_end_moves_to_monday_noon) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_citations(Citations),
    findall(Result - ResultCitations, intermediate_report_period_end(Profile, date(2025, 12, 3), 14, 0, Result, ResultCitations), Answers),
    Answers == [ends(period_end(date(2025, 12, 8), 12, 0)) - Citations].
test(a_monday_bank_holiday_moves_the_end_to_tuesday_noon) :-
    subject_profile(ordinary_entity_italy_december, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 14, 0, ends(period_end(date(2025, 12, 9), 12, 0)), _Citations).
test(the_credit_institution_keeps_the_saturday_end) :-
    subject_profile(credit_institution, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 14, 0, ends(period_end(date(2025, 12, 6), 14, 0)), _Citations).
test(the_systemic_entity_with_a_decision_keeps_the_saturday_end) :-
    subject_profile(systemic_entity_with_decision, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 14, 0, ends(period_end(date(2025, 12, 6), 14, 0)), _Citations).
test(a_friday_end_is_not_moved) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 2), 14, 0, ends(period_end(date(2025, 12, 5), 14, 0)), _Citations).
test(a_friday_midnight_end_falls_on_friday) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 0, 0, ends(period_end(date(2025, 12, 5), 24, 0)), _Citations).
test(one_minute_after_friday_midnight_moves_to_monday_noon) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 0, 1, ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(a_saturday_end_with_the_exclusion_unstated_names_it) :-
    subject_profile(entity_exclusion_unstated, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 14, 0, indeterminate([entity_excluded_from_weekend_relief]), []).
test(a_friday_end_with_the_exclusion_unstated_is_settled) :-
    subject_profile(entity_exclusion_unstated, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 2), 14, 0, ends(period_end(date(2025, 12, 5), 14, 0)), _Citations).
test(a_saturday_end_with_the_decision_unstated_names_it) :-
    subject_profile(entity_decision_unstated, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 14, 0, indeterminate([competent_authority_decision_notified]), []).
test(a_saturday_end_without_holidays_names_them) :-
    subject_profile(ordinary_entity_holidays_unstated, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 14, 0, indeterminate([bank_holidays]), []).
test(the_other_reading_of_the_intermediate_report_rounds_down) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 1), 10, 30, ends(period_end(date(2025, 12, 4), 10, 30)), _OwnCitations),
    intermediate_citations(Citations),
    findall(Reading - Result - ResultCitations, notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 30, Reading, Result, ResultCitations), Answers),
    Answers == [drafters_reading(start_of_hour) - ends(period_end(date(2025, 12, 4), 10, 0)) - Citations].
test(the_other_reading_keeps_a_status_and_its_label) :-
    notification_period_end_other_reading([], date(2025, 12, 1), 10, 30, drafters_reading(start_of_hour), indeterminate([entity_excluded_from_weekend_relief]), []).
test(an_intermediate_report_by_monday_noon_is_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 14, 0, date(2025, 12, 8), 12, 0, met, _Citations).
test(an_intermediate_report_one_minute_after_monday_noon_is_not_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 14, 0, date(2025, 12, 8), 12, 1, not_met, _Citations).
test(the_credit_institution_at_its_saturday_end_is_met) :-
    subject_profile(credit_institution, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 14, 0, date(2025, 12, 6), 14, 0, met, _Citations).
test(the_credit_institution_one_minute_later_is_not_met) :-
    subject_profile(credit_institution, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 14, 0, date(2025, 12, 6), 14, 1, not_met, _Citations).
test(by_monday_noon_without_holidays_is_met) :-
    subject_profile(ordinary_entity_holidays_unstated, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 14, 0, date(2025, 12, 8), 12, 0, met, _Citations).
test(after_monday_noon_without_holidays_needs_them) :-
    subject_profile(ordinary_entity_holidays_unstated, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 14, 0, date(2025, 12, 8), 12, 1, indeterminate([bank_holidays]), []).
test(a_late_saturday_report_with_the_exclusion_unstated_names_it) :-
    subject_profile(entity_exclusion_unstated, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 14, 0, date(2025, 12, 6), 14, 1, indeterminate([entity_excluded_from_weekend_relief]), []).
test(a_report_past_noon_is_late_whatever_the_exclusion) :-
    subject_profile(entity_exclusion_unstated, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 14, 0, date(2025, 12, 8), 12, 1, not_met, _Citations).
test(an_intermediate_report_before_its_start_follows_the_profile_problems) :-
    subject_profile(profile_with_duplicate_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 1), 10, 29, input_problems([duplicate_key(bank_holidays), unknown_key(member_state), contradictory_inputs([initial_notification_minute, intermediate_report_minute])]), []).
test(an_intermediate_report_at_its_start_minute_is_answered) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 1), 10, 30, met, _Citations).
test(an_hour_of_twenty_four_is_refused) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 2), 24, 0, input_problems([wrong_type(intermediate_report_hour)]), []).
test(the_final_report_month_ends_on_the_last_day_of_february) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    final_citations(Citations),
    findall(Result - ResultCitations, final_report_period_end(Profile, date(2025, 1, 31), Result, ResultCitations), Answers),
    Answers == [ends(period_end(date(2025, 2, 28), 24, 0)) - Citations].
test(the_final_report_month_ends_on_a_leap_day) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    final_report_period_end(Profile, date(2028, 1, 31), ends(period_end(date(2028, 2, 29), 24, 0)), _Citations).
test(a_saturday_final_end_moves_to_monday_noon_even_for_a_credit_institution) :-
    subject_profile(credit_institution, Profile),
    final_report_period_end(Profile, date(2025, 10, 1), ends(period_end(date(2025, 11, 3), 12, 0)), _Citations).
test(the_final_report_names_only_the_holidays) :-
    subject_profile(ordinary_entity_holidays_unstated, Profile),
    final_report_period_end(Profile, date(2025, 1, 31), indeterminate([bank_holidays]), []).
test(a_final_report_by_monday_noon_is_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    final_report_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 0, met, _Citations).
test(a_final_report_one_minute_after_monday_noon_is_not_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    final_report_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 1, not_met, _Citations).
test(a_final_report_on_an_earlier_day_is_refused) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    final_report_deadline_met(Profile, date(2025, 10, 1), date(2025, 9, 30), 23, 59, input_problems([contradictory_inputs([latest_intermediate_report_date, final_report_date])]), []).
test(a_final_report_on_the_same_day_is_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    final_report_deadline_met(Profile, date(2025, 10, 1), date(2025, 10, 1), 0, 0, met, _Citations).
test(the_duty_has_its_two_parts_in_order) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    findall(Result - Citations, delay_notice_duty_content(Profile, Result, Citations), Answers),
    Answers == [duties([inform_competent_authority_of_inability, explain_reasons_for_delay]) - [cite(eu_reg_2025_301_art_5_3)]].
test(the_duty_refuses_a_profile_with_problems) :-
    subject_profile(profile_with_duplicate_holidays, Profile),
    delay_notice_duty_content(Profile, input_problems([duplicate_key(bank_holidays), unknown_key(member_state)]), []).
test(the_initial_notice_end_is_the_initial_notification_end) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    initial_notice_citations(Citations),
    initial_notification_delay_notice_period_end(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, ends(period_end(date(2025, 12, 2), 0, 30)), Citations).
test(an_initial_notice_at_the_end_is_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    initial_notification_delay_notice_deadline_met(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, date(2025, 12, 2), 0, 30, met, _Citations).
test(an_initial_notice_one_minute_late_is_not_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    initial_notification_delay_notice_deadline_met(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, date(2025, 12, 2), 0, 31, not_met, _Citations).
test(an_initial_notice_before_awareness_is_refused) :-
    initial_notification_delay_notice_deadline_met([], date(2025, 12, 1), 9, 30, date(2025, 12, 1), 20, 30, date(2025, 12, 1), 9, 29, input_problems([contradictory_inputs([awareness_minute, delay_notice_minute])]), []).
test(the_intermediate_notice_end_is_the_intermediate_report_end) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_notice_citations(Citations),
    intermediate_report_delay_notice_period_end(Profile, date(2025, 12, 1), 10, 30, ends(period_end(date(2025, 12, 4), 10, 30)), Citations).
test(the_intermediate_notice_end_follows_the_relief) :-
    subject_profile(ordinary_entity_italy_december, Profile),
    intermediate_report_delay_notice_period_end(Profile, date(2025, 12, 3), 14, 0, ends(period_end(date(2025, 12, 9), 12, 0)), _Citations).
test(an_intermediate_notice_at_the_end_is_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 4), 10, 30, met, _Citations).
test(an_intermediate_notice_one_minute_late_is_not_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_notice_citations(Citations),
    intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 4), 10, 31, not_met, Citations).
test(the_final_notice_end_is_the_final_report_end) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    final_notice_citations(Citations),
    final_report_delay_notice_period_end(Profile, date(2025, 10, 1), ends(period_end(date(2025, 11, 3), 12, 0)), Citations).
test(a_final_notice_by_monday_noon_is_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    final_report_delay_notice_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 0, met, _Citations).
test(a_final_notice_after_monday_noon_is_not_met) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    final_report_delay_notice_deadline_met(Profile, date(2025, 10, 1), date(2025, 11, 3), 12, 1, not_met, _Citations).
test(a_final_notice_on_an_earlier_day_is_refused) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    final_report_delay_notice_deadline_met(Profile, date(2025, 10, 1), date(2025, 9, 30), 12, 0, input_problems([contradictory_inputs([latest_intermediate_report_date, delay_notice_date])]), []).
test(each_query_answers_once_on_a_holiday_listed_twice) :-
    Profile = [attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [date(2025, 12, 6), date(2025, 12, 8), date(2025, 12, 8)])],
    findall(Result, intermediate_report_period_end(Profile, date(2025, 12, 3), 14, 0, Result, _Citations), Results),
    Results == [ends(period_end(date(2025, 12, 9), 12, 0))],
    findall(DeadlineResult, intermediate_report_deadline_met(Profile, date(2025, 12, 3), 14, 0, date(2025, 12, 9), 12, 0, DeadlineResult, _DeadlineCitations), DeadlineResults),
    DeadlineResults == [met].

test(the_credit_institution_is_not_given_the_relief, fail) :-
    subject_status(credit_institution, weekend_relief_applies).
test(the_systemic_entity_with_a_decision_is_not_given_the_relief, fail) :-
    subject_status(systemic_entity_with_decision, weekend_relief_applies).
test(a_leap_day_holiday_is_not_refused, fail) :-
    subject_status(holiday_list_with_leap_day, input_problems(_Problems)).
test(an_initial_notification_one_minute_late_is_never_met, fail) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    initial_notification_deadline_met(Profile, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 20, 30, date(2025, 12, 2), 0, 31, met, _Citations).
test(the_credit_institution_does_not_move_to_noon, fail) :-
    subject_profile(credit_institution, Profile),
    intermediate_report_period_end(Profile, date(2025, 12, 3), 14, 0, ends(period_end(date(2025, 12, 8), 12, 0)), _Citations).
test(an_intermediate_report_after_monday_noon_is_never_met, fail) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_report_deadline_met(Profile, date(2025, 12, 3), 14, 0, date(2025, 12, 8), 12, 1, met, _Citations).
test(an_intermediate_notice_one_minute_late_is_never_met, fail) :-
    subject_profile(ordinary_entity_no_holidays, Profile),
    intermediate_report_delay_notice_deadline_met(Profile, date(2025, 12, 1), 10, 30, date(2025, 12, 4), 10, 31, met, _Citations).

cp_test_names([the_status_values_are_the_two_standings, the_ordinary_entity_has_the_relief, the_ordinary_entity_with_italian_holidays_has_the_relief, the_ordinary_entity_without_holidays_given_has_the_relief, the_credit_institution_is_excluded, the_systemic_entity_with_a_decision_is_excluded, an_unstated_exclusion_is_named, an_unstated_decision_is_named, a_duplicate_list_and_an_unknown_key_are_refused, an_unreal_holiday_is_refused, a_leap_day_holiday_is_accepted, every_subject_gets_exactly_one_verdict, every_subject_has_a_checklist_and_resolves, the_ordinary_checklist_is_met_on_both_grounds, the_credit_institution_checklist_is_unmet_on_the_exclusion, the_status_projection_agrees_with_the_verdict, the_input_check_reads_the_profile_only, what_if_the_ordinary_entity_were_excluded, what_if_the_credit_institution_were_not_excluded, the_initial_notification_ends_four_hours_after_classification, a_classification_at_twenty_four_hours_leaves_no_time, a_classification_one_minute_later_keeps_only_the_four_hours, the_other_reading_of_the_initial_notification_counts_whole_hours, an_initial_notification_at_its_end_is_met, an_initial_notification_one_minute_late_is_not_met, a_late_notification_on_a_working_day_is_settled_without_the_decision, a_notification_before_awareness_names_the_minutes, a_notification_before_classification_names_the_hours, a_saturday_end_moves_to_monday_noon, a_monday_bank_holiday_moves_the_end_to_tuesday_noon, the_credit_institution_keeps_the_saturday_end, the_systemic_entity_with_a_decision_keeps_the_saturday_end, a_friday_end_is_not_moved, a_friday_midnight_end_falls_on_friday, one_minute_after_friday_midnight_moves_to_monday_noon, a_saturday_end_with_the_exclusion_unstated_names_it, a_friday_end_with_the_exclusion_unstated_is_settled, a_saturday_end_with_the_decision_unstated_names_it, a_saturday_end_without_holidays_names_them, the_other_reading_of_the_intermediate_report_rounds_down, the_other_reading_keeps_a_status_and_its_label, an_intermediate_report_by_monday_noon_is_met, an_intermediate_report_one_minute_after_monday_noon_is_not_met, the_credit_institution_at_its_saturday_end_is_met, the_credit_institution_one_minute_later_is_not_met, by_monday_noon_without_holidays_is_met, after_monday_noon_without_holidays_needs_them, a_late_saturday_report_with_the_exclusion_unstated_names_it, a_report_past_noon_is_late_whatever_the_exclusion, an_intermediate_report_before_its_start_follows_the_profile_problems, an_intermediate_report_at_its_start_minute_is_answered, an_hour_of_twenty_four_is_refused, the_final_report_month_ends_on_the_last_day_of_february, the_final_report_month_ends_on_a_leap_day, a_saturday_final_end_moves_to_monday_noon_even_for_a_credit_institution, the_final_report_names_only_the_holidays, a_final_report_by_monday_noon_is_met, a_final_report_one_minute_after_monday_noon_is_not_met, a_final_report_on_an_earlier_day_is_refused, a_final_report_on_the_same_day_is_met, the_duty_has_its_two_parts_in_order, the_duty_refuses_a_profile_with_problems, the_initial_notice_end_is_the_initial_notification_end, an_initial_notice_at_the_end_is_met, an_initial_notice_one_minute_late_is_not_met, an_initial_notice_before_awareness_is_refused, the_intermediate_notice_end_is_the_intermediate_report_end, the_intermediate_notice_end_follows_the_relief, an_intermediate_notice_at_the_end_is_met, an_intermediate_notice_one_minute_late_is_not_met, the_final_notice_end_is_the_final_report_end, a_final_notice_by_monday_noon_is_met, a_final_notice_after_monday_noon_is_not_met, a_final_notice_on_an_earlier_day_is_refused, each_query_answers_once_on_a_holiday_listed_twice]).
cp_test_fail_names([the_credit_institution_is_not_given_the_relief, the_systemic_entity_with_a_decision_is_not_given_the_relief, a_leap_day_holiday_is_not_refused, an_initial_notification_one_minute_late_is_never_met, the_credit_institution_does_not_move_to_noon, an_intermediate_report_after_monday_noon_is_never_met, an_intermediate_notice_one_minute_late_is_never_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
