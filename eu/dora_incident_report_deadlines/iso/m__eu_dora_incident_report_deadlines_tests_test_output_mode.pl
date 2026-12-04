% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2, dora_incident_report_deadlines_checklist/2, dora_incident_report_deadlines_decision_resolvable/1, initial_notification_period_end/9, final_report_period_end/4, final_report_delay_notice_period_end/4, notification_period_end_other_reading/10, notification_period_end_other_reading/7, delay_notice_duty_content/3]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_subject/1, dora_incident_report_deadlines_request_for/2, dora_incident_report_deadlines_expected_status/2]).

relief_open_profile([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).

subject_yields_expected_once(Subject) :-
    dora_incident_report_deadlines_subject(Subject),
    dora_incident_report_deadlines_request_for(Subject, Request),
    dora_incident_report_deadlines_expected_status(Subject, Expected),
    findall(Status, dora_incident_report_deadlines_status(Request, Status), Statuses),
    Statuses == [Expected].

test(every_subject_yields_exactly_its_expected_result_once) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    SubjectSet = [_|_],
    findall(Subject, subject_yields_expected_once(Subject), MatchingSubjects),
    sort(MatchingSubjects, SubjectSet).
test(the_final_report_end_reads_out_with_its_citations) :-
    findall(Result - Citations, final_report_period_end([attribute(bank_holidays, [])], date(2025, 1, 31), Result, Citations), Answers),
    Answers == [ends(period_end(date(2025, 2, 28), 24, 0)) - [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4)]].
test(the_final_delay_notice_end_adds_article_5_3) :-
    findall(Citations, final_report_delay_notice_period_end([attribute(bank_holidays, [])], date(2025, 1, 31), _Result, Citations), [Citations]),
    clausal_msort(Citations, SortedCitations),
    clausal_msort([cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_4), cite(eu_reg_2025_301_art_5_3)], SortedCitations).
test(an_indeterminate_status_reads_out_one_key_and_no_citation) :-
    findall(Result - Citations, initial_notification_period_end([], date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, Result, Citations), Answers),
    Answers == [indeterminate([entity_excluded_from_weekend_relief]) - []].
test(the_other_reading_reads_out_its_reading_on_every_call) :-
    relief_open_profile(Profile),
    findall(Reading, (notification_period_end_other_reading(Profile, date(2025, 12, 1), 10, 30, Reading, _FirstResult, _FirstCitations) ; notification_period_end_other_reading([], date(2025, 12, 3), 10, 0, Reading, _SecondResult, _SecondCitations) ; notification_period_end_other_reading(not_a_list, date(2025, 12, 1), 9, 0, date(2025, 12, 1), 9, 0, Reading, _ThirdResult, _ThirdCitations)), Readings),
    Readings == [drafters_reading(start_of_hour), drafters_reading(start_of_hour), drafters_reading(start_of_hour)].
test(the_other_reading_of_the_initial_notification_reads_out_on_the_hour) :-
    relief_open_profile(Profile),
    findall(Result, notification_period_end_other_reading(Profile, date(2025, 12, 1), 8, 0, date(2025, 12, 1), 10, 20, _Reading, Result, _Citations), Results),
    Results == [ends(period_end(date(2025, 12, 1), 14, 0))].
test(the_duty_reads_out_in_the_order_of_the_unit) :-
    findall(Result, delay_notice_duty_content([], Result, _Citations), Results),
    Results == [duties([inform_competent_authority_of_inability, explain_reasons_for_delay])].
test(the_facade_reads_out_one_verdict) :-
    findall(Verdict, decide_dora_incident_report_deadlines(final_report_period_end([], date(2025, 1, 31)), Verdict), Verdicts),
    Verdicts == [dora_incident_report_deadlines_verdict(indeterminate([bank_holidays]), [])].
test(the_checklist_enumerates_one_row_for_the_routed_query) :-
    dora_incident_report_deadlines_checklist(final_report_period_end([attribute(bank_holidays, [])], date(2025, 1, 31)), [item(final_report_period_end, ends(period_end(date(2025, 2, 28), 24, 0)), _Citations)]).
test(a_final_answer_is_resolvable) :-
    dora_incident_report_deadlines_decision_resolvable(final_report_period_end([attribute(bank_holidays, [])], date(2025, 1, 31))).

test(an_indeterminate_answer_is_not_resolvable, fail) :-
    dora_incident_report_deadlines_decision_resolvable(final_report_period_end([], date(2025, 1, 31))).

cp_test_names([every_subject_yields_exactly_its_expected_result_once, the_final_report_end_reads_out_with_its_citations, the_final_delay_notice_end_adds_article_5_3, an_indeterminate_status_reads_out_one_key_and_no_citation, the_other_reading_reads_out_its_reading_on_every_call, the_other_reading_of_the_initial_notification_reads_out_on_the_hour, the_duty_reads_out_in_the_order_of_the_unit, the_facade_reads_out_one_verdict, the_checklist_enumerates_one_row_for_the_routed_query, a_final_answer_is_resolvable]).
cp_test_fail_names([an_indeterminate_answer_is_not_resolvable]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
