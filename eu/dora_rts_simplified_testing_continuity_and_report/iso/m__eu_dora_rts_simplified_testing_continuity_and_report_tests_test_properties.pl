% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_testing_continuity_and_report_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_dora_rts_simplified_testing_continuity_and_report, [decide_dora_rts_simplified_testing_continuity_and_report/2, simplified_testing_continuity_and_report_duties_required/3, simplified_testing_continuity_and_report_duties_complete/3, simplified_testing_continuity_and_report_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_fixtures, [dora_rts_simplified_testing_continuity_and_report_subject/1, dora_rts_simplified_testing_continuity_and_report_profile_for/2]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_kernel, [dora_rts_simplified_testing_continuity_and_report_input_problems/2]).

query_name(required).
query_name(complete).
query_name(outstanding).

query_answer(required, Profile, Result, Citations) :-
    simplified_testing_continuity_and_report_duties_required(Profile, Result, Citations).
query_answer(complete, Profile, Result, Citations) :-
    simplified_testing_continuity_and_report_duties_complete(Profile, Result, Citations).
query_answer(outstanding, Profile, Result, Citations) :-
    simplified_testing_continuity_and_report_duties_outstanding(Profile, Result, Citations).

subject_profile(Subject, Profile) :-
    dora_rts_simplified_testing_continuity_and_report_subject(Subject),
    dora_rts_simplified_testing_continuity_and_report_profile_for(Subject, Profile).

subject_answer(Query, Subject, Result, Citations) :-
    subject_profile(Subject, Profile),
    query_name(Query),
    query_answer(Query, Profile, Result, Citations).

answer_count(Query, Profile, AnswerCount) :-
    findall(Result - Citations, query_answer(Query, Profile, Result, Citations), Answers),
    length(Answers, AnswerCount).

result_kind(indeterminate(_), status).
result_kind(needs_legal_review(_, _), status).
result_kind(input_problems(_), status).
result_kind(complete, final).
result_kind(incomplete, final).
result_kind(none_outstanding, final).
result_kind(not_article_16_1_entity, final).
result_kind(required(_), final).
result_kind(outstanding(_), final).

subject_classifies(Subject) :-
    subject_profile(Subject, Profile),
    decide_dora_rts_simplified_testing_continuity_and_report(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_rts_simplified_testing_continuity_and_report_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_exactly_once) :-
    findall(AnswerCount, (subject_profile(_, Profile), query_name(Query), answer_count(Query, Profile, AnswerCount)), AnswerCounts),
    sort(AnswerCounts, [1]).
test(determinism_the_facade_answers_exactly_once) :-
    findall(VerdictCount, (subject_profile(_, Profile), findall(Verdict, decide_dora_rts_simplified_testing_continuity_and_report(Profile, Verdict), Verdicts), length(Verdicts, VerdictCount)), VerdictCounts),
    sort(VerdictCounts, [1]).
test(determinism_the_input_check_answers_exactly_once) :-
    findall(ProblemCount, (subject_profile(_, Profile), findall(Problems, dora_rts_simplified_testing_continuity_and_report_input_problems(Profile, Problems), ProblemLists), length(ProblemLists, ProblemCount)), ProblemCounts),
    sort(ProblemCounts, [1]).
test(every_result_has_a_known_form) :-
    findall(ResultKind, (subject_answer(_, _, Result, _), result_kind(Result, ResultKind)), ResultKinds),
    findall(Result, subject_answer(_, _, Result, _), Results),
    length(ResultKinds, KindCount),
    length(Results, KindCount).
test(some_status_and_some_final_answer_occur) :-
    subject_profile(gate_true_alone, StatusProfile),
    query_answer(required, StatusProfile, StatusResult, _),
    result_kind(StatusResult, status),
    subject_profile(gate_false_entity, FinalProfile),
    query_answer(required, FinalProfile, FinalResult, _),
    result_kind(FinalResult, final).
test(some_subject_is_none_outstanding_and_complete) :-
    subject_profile(_, Profile),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, none_outstanding, _),
    simplified_testing_continuity_and_report_duties_complete(Profile, complete, _).
test(some_subject_has_an_outstanding_list_and_is_incomplete) :-
    subject_profile(_, Profile),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, outstanding(_), _),
    simplified_testing_continuity_and_report_duties_complete(Profile, incomplete, _).

test(no_status_carries_citations, fail) :-
    subject_answer(_, _, Result, Citations),
    result_kind(Result, status),
    dif(Citations, []).
test(no_final_answer_lacks_citations, fail) :-
    subject_answer(_, _, Result, []),
    result_kind(Result, final).
test(no_duty_is_listed_twice, fail) :-
    subject_answer(required, _, required(Duties), _),
    sort(Duties, DutySet),
    length(Duties, DutyCount),
    length(DutySet, DistinctCount),
    dif(DutyCount, DistinctCount).
test(none_outstanding_implies_complete, fail) :-
    subject_profile(_, Profile),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, none_outstanding, _),
    simplified_testing_continuity_and_report_duties_complete(Profile, Result, _),
    dif(Result, complete).
test(an_outstanding_list_implies_incomplete, fail) :-
    subject_profile(_, Profile),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, outstanding(_), _),
    simplified_testing_continuity_and_report_duties_complete(Profile, Result, _),
    dif(Result, incomplete).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_exactly_once, determinism_the_facade_answers_exactly_once, determinism_the_input_check_answers_exactly_once, every_result_has_a_known_form, some_status_and_some_final_answer_occur, some_subject_is_none_outstanding_and_complete, some_subject_has_an_outstanding_list_and_is_incomplete]).
cp_test_fail_names([no_status_carries_citations, no_final_answer_lacks_citations, no_duty_is_listed_twice, none_outstanding_implies_complete, an_outstanding_list_implies_incomplete]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
