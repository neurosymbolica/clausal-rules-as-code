% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_risk_and_reporting_duties_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [min_list/2]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_bsig_risk_and_reporting_duties, [decide_bsig_risk_and_reporting_duties/2, risk_management_measures_duty/4, critical_facility_operator_duties/4, incident_significance/4, incident_reporting_steps/3, reporting_step_timeliness/5, final_report_period_end/4, final_report_deadline_met/5, incident_recipient_information_duty/4, cyber_threat_information_duty/4, management_duties/4, management_liability/3]).
:- use_module(m__de_cybersecurity_bsig_risk_and_reporting_duties_fixtures, [bsig_risk_and_reporting_duties_subject/1, bsig_risk_and_reporting_duties_profile_for/2]).

subject_classifies(Subject) :-
    bsig_risk_and_reporting_duties_subject(Subject),
    bsig_risk_and_reporting_duties_profile_for(Subject, Profile),
    decide_bsig_risk_and_reporting_duties(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, bsig_risk_and_reporting_duties_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_of_the_facade) :-
    findall(Count, facade_count(Count), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(determinism_every_profile_query_on_every_subject) :-
    findall(Count, subject_query_count(Count), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(determinism_of_timeliness_over_a_grid) :-
    findall(Count, timeliness_count(Count), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(determinism_of_the_period_end_over_a_grid) :-
    findall(Count, period_count(Count), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(determinism_of_the_deadline_check) :-
    findall(Count, deadline_count(Count), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(status_answers_have_empty_basis_and_citations) :-
    findall(Outputs, kind_outputs(status, Outputs), OutputList),
    OutputList = [_|_],
    sort(OutputList, [[] - []]).
test(final_answers_always_cite) :-
    findall(CitationCount, final_citation_length(CitationCount), CitationCounts),
    CitationCounts = [_|_],
    min_list(CitationCounts, Smallest),
    Smallest >= 2.
test(within_the_hours_a_prompt_report_is_on_time) :-
    findall(Result, (between(0, 24, Hours), early_prompt_result(Hours, Result)), Results),
    length(Results, 25),
    sort(Results, [on_time]).
test(past_the_hours_every_report_is_late) :-
    findall(Result, (between(25, 48, Hours), early_prompt_result(Hours, Result)), Results),
    length(Results, 24),
    sort(Results, [late(hour_limit)]).
test(january_ends_fall_on_the_same_day_or_february_end) :-
    findall(Pair, january_end(Pair), Pairs),
    length(Pairs, 31),
    maplist(capped_at_february, Pairs).

facade_count(Count) :-
    bsig_risk_and_reporting_duties_subject(Subject),
    bsig_risk_and_reporting_duties_profile_for(Subject, Profile),
    findall(Verdict, decide_bsig_risk_and_reporting_duties(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

profile_query(risk_management_measures_duty).
profile_query(critical_facility_operator_duties).
profile_query(incident_significance).
profile_query(incident_reporting_steps).
profile_query(incident_recipient_information_duty).
profile_query(cyber_threat_information_duty).
profile_query(management_duties).
profile_query(management_liability).

query_outputs(Profile, risk_management_measures_duty, Result, Basis, Citations) :-
    risk_management_measures_duty(Profile, Result, Basis, Citations).
query_outputs(Profile, critical_facility_operator_duties, Result, Basis, Citations) :-
    critical_facility_operator_duties(Profile, Result, Basis, Citations).
query_outputs(Profile, incident_significance, Result, Basis, Citations) :-
    incident_significance(Profile, Result, Basis, Citations).
query_outputs(Profile, incident_reporting_steps, Result, [], Citations) :-
    incident_reporting_steps(Profile, Result, Citations).
query_outputs(Profile, incident_recipient_information_duty, Result, Basis, Citations) :-
    incident_recipient_information_duty(Profile, Result, Basis, Citations).
query_outputs(Profile, cyber_threat_information_duty, Result, Basis, Citations) :-
    cyber_threat_information_duty(Profile, Result, Basis, Citations).
query_outputs(Profile, management_duties, Result, Basis, Citations) :-
    management_duties(Profile, Result, Basis, Citations).
query_outputs(Profile, management_liability, Result, [], Citations) :-
    management_liability(Profile, Result, Citations).

subject_query_count(Count) :-
    bsig_risk_and_reporting_duties_subject(Subject),
    bsig_risk_and_reporting_duties_profile_for(Subject, Profile),
    profile_query(Query),
    findall(Result, query_outputs(Profile, Query, Result, _, _), Results),
    length(Results, Count).

timeliness_count(Count) :-
    member(Subject, [timeliness_both_reports_prompt, timeliness_incident_report_delayed, final_report_dates]),
    bsig_risk_and_reporting_duties_profile_for(Subject, Profile),
    member(ReportStep, [early_initial_report, incident_report, other_report]),
    member(Hours, [0, 23, 24, 25, 71, 72, 73, 1000, -1]),
    findall(Result, reporting_step_timeliness(Profile, ReportStep, Hours, Result, _), Results),
    length(Results, Count).

period_count(Count) :-
    member(YearNumber, [2027, 2028, 2100, 9999]),
    between(1, 12, MonthNumber),
    member(DayNumber, [1, 15, 28, 29, 30, 31, 32]),
    findall(Result, final_report_period_end([], date(YearNumber, MonthNumber, DayNumber), Result, _), Results),
    length(Results, Count).

deadline_count(Count) :-
    member(ActionDay, [1, 27, 28]),
    member(ActionMonth, [2, 3]),
    findall(Result, final_report_deadline_met([], date(2027, 1, 31), date(2027, ActionMonth, ActionDay), Result, _), Results),
    length(Results, Count).

result_kind(Result, ResultKind) :-
    functor(Result, FunctorName, Arity),
    functor_kind(FunctorName/Arity, ResultKind).

functor_kind(indeterminate/1, status).
functor_kind(needs_legal_review/2, status).
functor_kind(input_problems/1, status).
functor_kind(Indicator, final) :-
    dif(Indicator, indeterminate/1),
    dif(Indicator, needs_legal_review/2),
    dif(Indicator, input_problems/1).

kind_outputs(ResultKind, Basis - Citations) :-
    bsig_risk_and_reporting_duties_subject(Subject),
    bsig_risk_and_reporting_duties_profile_for(Subject, Profile),
    profile_query(Query),
    query_outputs(Profile, Query, Result, Basis, Citations),
    result_kind(Result, ResultKind).

final_citation_length(CitationCount) :-
    kind_outputs(final, _ - Citations),
    length(Citations, CitationCount).

early_prompt_result(Hours, Result) :-
    bsig_risk_and_reporting_duties_profile_for(timeliness_both_reports_prompt, Profile),
    reporting_step_timeliness(Profile, early_initial_report, Hours, Result, _).

january_end(DayNumber - EndDay) :-
    between(1, 31, DayNumber),
    final_report_period_end([], date(2027, 1, DayNumber), ends(date(2027, 2, EndDay)), _).

capped_at_february(DayNumber - EndDay) :-
    EndDay =:= min(DayNumber, 28).

cp_test_names([totality_every_subject_classifies, determinism_of_the_facade, determinism_every_profile_query_on_every_subject, determinism_of_timeliness_over_a_grid, determinism_of_the_period_end_over_a_grid, determinism_of_the_deadline_check, status_answers_have_empty_basis_and_citations, final_answers_always_cite, within_the_hours_a_prompt_report_is_on_time, past_the_hours_every_report_is_late, january_ends_fall_on_the_same_day_or_february_end]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
