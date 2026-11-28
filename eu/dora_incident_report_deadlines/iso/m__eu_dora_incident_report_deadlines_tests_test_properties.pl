% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, intermediate_report_deadline_met/9, final_report_period_end/4]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_subject/1, dora_incident_report_deadlines_profile_for/2]).

subject_classifies(Subject) :-
    dora_incident_report_deadlines_subject(Subject),
    dora_incident_report_deadlines_profile_for(Subject, Case),
    decide_dora_incident_report_deadlines(Case, _Verdict).

single_answer_subject(Subject) :-
    dora_incident_report_deadlines_subject(Subject),
    dora_incident_report_deadlines_profile_for(Subject, Case),
    findall(Verdict, decide_dora_incident_report_deadlines(Case, Verdict), Verdicts),
    Verdicts = [_].

test(totality_every_subject_classifies) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    findall(Subject, single_answer_subject(Subject), SingleSubjects),
    SingleSubjects == Subjects.
test(every_answer_has_its_contract_shape_and_citations) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    findall(Subject, well_shaped_subject(Subject), ShapedSubjects),
    ShapedSubjects == Subjects.
test(friday_twenty_four_hundred_is_well_formed) :-
    well_formed_end(period_end(date(2025, 3, 7), 24, 0)).
test(the_intermediate_answer_flips_once_at_monday_noon) :-
    findall(Result, (member(Submission, [moment(date(2025, 3, 4), 9, 0), moment(date(2025, 3, 8), 0, 1), moment(date(2025, 3, 8), 0, 2), moment(date(2025, 3, 9), 18, 0), moment(date(2025, 3, 10), 12, 0), moment(date(2025, 3, 10), 12, 1), moment(date(2025, 3, 11), 9, 0)]), intermediate_submission_result(Submission, Result)), Results),
    Results == [met, met, met, met, met, not_met, not_met].
test(the_final_report_ignores_the_fact_keys) :-
    final_results([attribute(bank_holidays, [])], Plain),
    final_results([attribute(entity_excluded_from_weekend_relief, true), attribute(competent_authority_decision_notified, true), attribute(bank_holidays, [])], Excluded),
    Plain == Excluded,
    length(Plain, 4).

period_end_query(initial_notification_period_end).
period_end_query(intermediate_report_period_end).
period_end_query(final_report_period_end).

deadline_query(initial_notification_deadline_met).
deadline_query(intermediate_report_deadline_met).
deadline_query(final_report_deadline_met).

contract_key(entity_excluded_from_weekend_relief).
contract_key(competent_authority_decision_notified).
contract_key(bank_holidays).

expected_citations(initial_notification_period_end, [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).
expected_citations(initial_notification_deadline_met, [cite(eu_reg_2025_301_art_5_1_a), cite(eu_reg_2025_301_art_5_2), cite(eu_reg_2025_301_art_5_4)]).
expected_citations(intermediate_report_period_end, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).
expected_citations(intermediate_report_deadline_met, [cite(eu_reg_2025_301_art_5_1_b), cite(eu_reg_2025_301_art_5_4)]).
expected_citations(final_report_period_end, [cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_2025_301_art_5_4)]).
expected_citations(final_report_deadline_met, [cite(eu_reg_1971_1182_art_3_1), cite(eu_reg_1971_1182_art_3_2_c), cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_2025_301_art_5_4)]).

fixed_citations(QueryName, Citations) :-
    expected_citations(QueryName, Expected),
    sort(Citations, Sorted),
    Sorted == Expected,
    length(Citations, CitationCount),
    length(Expected, CitationCount).

well_formed_end(period_end(date(CalendarYear, MonthNumber, DayNumber), 24, 0)) :-
    integer(CalendarYear),
    integer(MonthNumber),
    integer(DayNumber).
well_formed_end(period_end(date(CalendarYear, MonthNumber, DayNumber), HourOfDay, MinuteOfHour)) :-
    integer(CalendarYear),
    integer(MonthNumber),
    integer(DayNumber),
    integer(HourOfDay),
    integer(MinuteOfHour),
    HourOfDay >= 0,
    HourOfDay =< 23,
    MinuteOfHour >= 0,
    MinuteOfHour =< 59,
    HourOfDay * 60 + MinuteOfHour >= 1.

well_shaped(ends(PeriodEnd), QueryName, Citations) :-
    period_end_query(QueryName),
    well_formed_end(PeriodEnd),
    fixed_citations(QueryName, Citations).
well_shaped(met, QueryName, Citations) :-
    deadline_query(QueryName),
    fixed_citations(QueryName, Citations).
well_shaped(not_met, QueryName, Citations) :-
    deadline_query(QueryName),
    fixed_citations(QueryName, Citations).
well_shaped(indeterminate([KeyName]), _, []) :-
    contract_key(KeyName).
well_shaped(input_problems([_|_]), _, []).

well_shaped_subject(Subject) :-
    dora_incident_report_deadlines_subject(Subject),
    dora_incident_report_deadlines_profile_for(Subject, Case),
    decide_dora_incident_report_deadlines(Case, dora_incident_report_deadlines_verdict(Result, Citations)),
    functor(Case, QueryName, _),
    well_shaped(Result, QueryName, Citations).

test(midnight_written_as_zero_is_not_well_formed, fail) :-
    well_formed_end(period_end(date(2025, 3, 8), 0, 0)).
test(hour_twenty_four_with_minutes_is_not_well_formed, fail) :-
    well_formed_end(period_end(date(2025, 3, 7), 24, 1)).
test(a_shortened_citation_list_is_not_the_fixed_set, fail) :-
    fixed_citations(final_report_period_end, [cite(eu_reg_2025_301_art_5_1_c), cite(eu_reg_2025_301_art_5_4)]).

intermediate_submission_result(Submission, Result) :-
    Submission = moment(SubmissionDate, SubmissionHour, SubmissionMinute),
    intermediate_report_deadline_met([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])], date(2025, 3, 5), 0, 1, SubmissionDate, SubmissionHour, SubmissionMinute, Result, _).

final_results(Profile, Results) :-
    findall(Result, (member(LatestDate, [date(2025, 5, 1), date(2025, 3, 15), date(2025, 1, 31), date(2025, 12, 31)]), final_report_period_end(Profile, LatestDate, Result, _)), Results).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, every_answer_has_its_contract_shape_and_citations, friday_twenty_four_hundred_is_well_formed, the_intermediate_answer_flips_once_at_monday_noon, the_final_report_ignores_the_fact_keys]).
cp_test_fail_names([midnight_written_as_zero_is_not_well_formed, hour_twenty_four_with_minutes_is_not_well_formed, a_shortened_citation_list_is_not_the_fixed_set]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
