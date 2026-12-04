% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_incident_report_deadlines_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_incident_report_deadlines_kernel, [end_rounded_down_to_hour/2]).
:- use_module(m__eu_dora_incident_report_deadlines_dora_incident_report_deadlines, [decide_dora_incident_report_deadlines/2, dora_incident_report_deadlines_status/2, intermediate_report_deadline_met/9]).
:- use_module(m__eu_dora_incident_report_deadlines_fixtures, [dora_incident_report_deadlines_subject/1, dora_incident_report_deadlines_request_for/2, dora_incident_report_deadlines_expected_status/2]).

relief_open_profile([attribute(entity_excluded_from_weekend_relief, false), attribute(competent_authority_decision_notified, false), attribute(bank_holidays, [])]).

subject_set(SubjectSet) :-
    findall(Subject, dora_incident_report_deadlines_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    dora_incident_report_deadlines_subject(Subject),
    dora_incident_report_deadlines_request_for(Subject, Request),
    decide_dora_incident_report_deadlines(Request, _Verdict).

subject_is_deterministic(Subject) :-
    dora_incident_report_deadlines_subject(Subject),
    dora_incident_report_deadlines_request_for(Subject, Request),
    findall(Verdict, decide_dora_incident_report_deadlines(Request, Verdict), [_]).

subject_cites_consistently(Subject) :-
    dora_incident_report_deadlines_subject(Subject),
    dora_incident_report_deadlines_request_for(Subject, Request),
    decide_dora_incident_report_deadlines(Request, dora_incident_report_deadlines_verdict(Status, Citations)),
    citations_fit_status(Status, Citations).

subject_matches_expected(Subject) :-
    dora_incident_report_deadlines_subject(Subject),
    dora_incident_report_deadlines_request_for(Subject, Request),
    dora_incident_report_deadlines_expected_status(Subject, Expected),
    dora_incident_report_deadlines_status(Request, Status),
    Status == Expected.

citations_fit_status(ends(_PeriodEnd), [Citation|Citations]) :-
    maplist(citation_term, [Citation|Citations]).
citations_fit_status(met, [Citation|Citations]) :-
    maplist(citation_term, [Citation|Citations]).
citations_fit_status(not_met, [Citation|Citations]) :-
    maplist(citation_term, [Citation|Citations]).
citations_fit_status(duties(_DutyList), [Citation|Citations]) :-
    maplist(citation_term, [Citation|Citations]).
citations_fit_status(indeterminate([MissingKey]), []) :-
    atom(MissingKey).
citations_fit_status(input_problems([_|_]), []).

citation_term(cite(CitationKey)) :-
    atom(CitationKey).

rounded_relation(ends(OwnEnd), ends(OtherEnd)) :-
    end_rounded_down_to_hour(OwnEnd, OtherEnd).
rounded_relation(indeterminate(MissingKeys), indeterminate(MissingKeys)).
rounded_relation(input_problems(Problems), input_problems(Problems)).

own_query_of(7, initial_notification_period_end).
own_query_of(4, intermediate_report_period_end).

other_reading_subject(Subject) :-
    dora_incident_report_deadlines_subject(Subject),
    dora_incident_report_deadlines_request_for(Subject, Request),
    functor(Request, notification_period_end_other_reading, _InputCount).

other_reading_relation_holds(Subject) :-
    other_reading_subject(Subject),
    dora_incident_report_deadlines_request_for(Subject, Request),
    Request =.. [notification_period_end_other_reading|Inputs],
    length(Inputs, InputCount),
    own_query_of(InputCount, OwnQueryName),
    OwnRequest =.. [OwnQueryName|Inputs],
    dora_incident_report_deadlines_status(OwnRequest, OwnStatus),
    dora_incident_report_deadlines_status(Request, OtherStatus),
    rounded_relation(OwnStatus, OtherStatus).

grid_pair(intermediate_report_period_end(Profile, date(2025, 12, DayOfMonth), ClockHour, ClockMinute), notification_period_end_other_reading(Profile, date(2025, 12, DayOfMonth), ClockHour, ClockMinute)) :-
    relief_open_profile(Profile),
    member(DayOfMonth, [2, 3, 5]),
    member(ClockHour, [0, 10, 23]),
    member(ClockMinute, [0, 1, 30, 59]).

grid_relation_holds(OwnRequest, OtherRequest) :-
    grid_pair(OwnRequest, OtherRequest),
    findall(OwnStatus, dora_incident_report_deadlines_status(OwnRequest, OwnStatus), [OwnStatus]),
    findall(OtherStatus, dora_incident_report_deadlines_status(OtherRequest, OtherStatus), [OtherStatus]),
    rounded_relation(OwnStatus, OtherStatus).

test(the_subject_set_is_not_empty) :-
    subject_set([_|_]).
test(totality_every_subject_classifies) :-
    subject_set(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_yields_one_verdict) :-
    subject_set(SubjectSet),
    findall(Subject, subject_is_deterministic(Subject), DeterministicSubjects),
    sort(DeterministicSubjects, SubjectSet).
test(citation_completeness_on_every_subject) :-
    subject_set(SubjectSet),
    findall(Subject, subject_cites_consistently(Subject), CitingSubjects),
    sort(CitingSubjects, SubjectSet).
test(every_subject_gets_its_expected_result) :-
    subject_set(SubjectSet),
    findall(Subject, subject_matches_expected(Subject), MatchingSubjects),
    sort(MatchingSubjects, SubjectSet).
test(the_other_reading_is_the_own_end_rounded_down_on_the_subjects) :-
    findall(Subject, other_reading_subject(Subject), OtherSubjects),
    sort(OtherSubjects, OtherSubjectSet),
    OtherSubjectSet = [_|_],
    findall(Subject, other_reading_relation_holds(Subject), HoldingSubjects),
    sort(HoldingSubjects, OtherSubjectSet).
test(the_other_reading_is_the_own_end_rounded_down_on_the_grid) :-
    findall(OwnRequest - OtherRequest, grid_pair(OwnRequest, OtherRequest), Pairs),
    length(Pairs, PairCount),
    PairCount > 0,
    findall(OwnRequest - OtherRequest, grid_relation_holds(OwnRequest, OtherRequest), HoldingPairs),
    length(HoldingPairs, PairCount).
test(deadline_met_is_monotone_in_the_submission_moment) :-
    relief_open_profile(Profile),
    findall(Result, (member(moment(SubmissionDate, SubmissionHour, SubmissionMinute), [moment(date(2025, 12, 6), 10, 0), moment(date(2025, 12, 6), 10, 1), moment(date(2025, 12, 8), 12, 0), moment(date(2025, 12, 8), 12, 1), moment(date(2025, 12, 9), 0, 0)]), intermediate_report_deadline_met(Profile, date(2025, 12, 3), 10, 0, SubmissionDate, SubmissionHour, SubmissionMinute, Result, _Citations)), Results),
    Results == [met, met, met, not_met, not_met].

cp_test_names([the_subject_set_is_not_empty, totality_every_subject_classifies, determinism_every_subject_yields_one_verdict, citation_completeness_on_every_subject, every_subject_gets_its_expected_result, the_other_reading_is_the_own_end_rounded_down_on_the_subjects, the_other_reading_is_the_own_end_rounded_down_on_the_grid, deadline_met_is_monotone_in_the_submission_moment]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
