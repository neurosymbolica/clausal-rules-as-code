% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_incident_policy_and_detection_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_dora_rts_incident_policy_and_detection, [decide_dora_rts_incident_policy_and_detection/2, rts_incident_policy_and_detection_duties_required/3, rts_incident_policy_and_detection_duties_complete/3, rts_incident_policy_and_detection_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_kernel, [dora_rts_incident_policy_and_detection_input_problems/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_citations, [citation/2]).
:- use_module(m__eu_dora_rts_incident_policy_and_detection_fixtures, [dora_rts_incident_policy_and_detection_subject/1, dora_rts_incident_policy_and_detection_profile_for/2]).

query_name(rts_incident_policy_and_detection_duties_required).
query_name(rts_incident_policy_and_detection_duties_complete).
query_name(rts_incident_policy_and_detection_duties_outstanding).

subject_classifies(Subject) :-
    dora_rts_incident_policy_and_detection_subject(Subject),
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    decide_dora_rts_incident_policy_and_detection(Profile, _Verdict).

subject_answer(Subject, Query, Result, Citations) :-
    dora_rts_incident_policy_and_detection_subject(Subject),
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    query_name(Query),
    call(Query, Profile, Result, Citations).

answer_count(Subject, Query, Count) :-
    dora_rts_incident_policy_and_detection_subject(Subject),
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    query_name(Query),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, Count).

check_count(Subject, Count) :-
    dora_rts_incident_policy_and_detection_subject(Subject),
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    findall(Problems, dora_rts_incident_policy_and_detection_input_problems(Profile, Problems), Solutions),
    length(Solutions, Count).

status_compound(indeterminate(_)).
status_compound(needs_legal_review(_, _)).
status_compound(input_problems(_)).

recorded_citation(Key) :-
    citation(Key, _).

is_cite_term(cite(_)).

written_once(List) :-
    sort(List, Sorted),
    length(List, Length),
    length(Sorted, Length).

consistent(complete, none_outstanding).
consistent(incomplete, outstanding(_)).
consistent(incomplete, indeterminate(_)).
consistent(incomplete, needs_legal_review(_, _)).
consistent(simplified_framework_entity, simplified_framework_entity).
consistent(indeterminate(Keys), indeterminate(Keys)).
consistent(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
consistent(input_problems(Problems), input_problems(Problems)).

consistent_pair(CompleteResult - OutstandingResult) :-
    consistent(CompleteResult, OutstandingResult).

subject_result_pair(CompleteResult - OutstandingResult) :-
    dora_rts_incident_policy_and_detection_subject(Subject),
    dora_rts_incident_policy_and_detection_profile_for(Subject, Profile),
    rts_incident_policy_and_detection_duties_complete(Profile, CompleteResult, _),
    rts_incident_policy_and_detection_duties_outstanding(Profile, OutstandingResult, _).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_rts_incident_policy_and_detection_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_yields_exactly_one_answer) :-
    findall(Count, answer_count(_, _, Count), Counts),
    findall(Subject, dora_rts_incident_policy_and_detection_subject(Subject), Subjects),
    length(Subjects, SubjectCount),
    length(Counts, CountCount),
    CountCount =:= SubjectCount * 3,
    maplist(==(1), Counts).
test(determinism_the_input_check_yields_exactly_one_answer) :-
    findall(Count, check_count(_, Count), Counts),
    Counts = [_|_],
    maplist(==(1), Counts).
test(every_cited_key_is_recorded) :-
    findall(Key, (subject_answer(_, _, _, Citations), member(cite(Key), Citations)), Keys),
    Keys = [_|_],
    maplist(recorded_citation, Keys).
test(every_cited_term_is_a_cite_term) :-
    findall(Citation, (subject_answer(_, _, _, Citations), member(Citation, Citations)), CitationTerms),
    CitationTerms = [_|_],
    maplist(is_cite_term, CitationTerms).
test(every_status_compound_has_empty_citations) :-
    findall(Citations, (subject_answer(_, _, Result, Citations), status_compound(Result)), CitationLists),
    CitationLists = [_|_],
    maplist(==([]), CitationLists).
test(no_citation_is_written_twice) :-
    findall(Citations, subject_answer(_, _, _, Citations), CitationLists),
    CitationLists = [_|_],
    maplist(written_once, CitationLists).
test(complete_and_outstanding_agree_on_every_subject) :-
    findall(Pair, subject_result_pair(Pair), Pairs),
    Pairs = [_|_],
    maplist(consistent_pair, Pairs).
test(required_reads_the_gate_only) :-
    dora_rts_incident_policy_and_detection_profile_for(fully_performed_case, Performed),
    dora_rts_incident_policy_and_detection_profile_for(two_duties_failed_case, Failed),
    dora_rts_incident_policy_and_detection_profile_for(unsure_referral_case, Unsure),
    rts_incident_policy_and_detection_duties_required(Performed, PerformedResult, PerformedCitations),
    rts_incident_policy_and_detection_duties_required(Failed, FailedResult, FailedCitations),
    rts_incident_policy_and_detection_duties_required(Unsure, UnsureResult, UnsureCitations),
    PerformedResult = required(_),
    FailedResult == PerformedResult,
    UnsureResult == PerformedResult,
    FailedCitations == PerformedCitations,
    UnsureCitations == PerformedCitations.
test(settled_citations_do_not_vary_with_the_failing_duty) :-
    dora_rts_incident_policy_and_detection_profile_for(one_duty_failed_case, OneFailed),
    dora_rts_incident_policy_and_detection_profile_for(two_duties_failed_case, TwoFailed),
    dora_rts_incident_policy_and_detection_profile_for(false_and_absent_case, FalseAbsent),
    rts_incident_policy_and_detection_duties_complete(OneFailed, incomplete, OneCitations),
    rts_incident_policy_and_detection_duties_complete(TwoFailed, incomplete, TwoCitations),
    rts_incident_policy_and_detection_duties_complete(FalseAbsent, incomplete, FalseAbsentCitations),
    TwoCitations == OneCitations,
    FalseAbsentCitations == OneCitations.

cp_test_names([totality_every_subject_classifies, determinism_every_query_yields_exactly_one_answer, determinism_the_input_check_yields_exactly_one_answer, every_cited_key_is_recorded, every_cited_term_is_a_cite_term, every_status_compound_has_empty_citations, no_citation_is_written_twice, complete_and_outstanding_agree_on_every_subject, required_reads_the_gate_only, settled_citations_do_not_vary_with_the_failing_duty]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
