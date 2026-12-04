% SPDX-License-Identifier: EUPL-1.2
:- module(m__si_zdijz_request_deadlines_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__si_zdijz_request_deadlines_zdijz_request_deadlines, [decide_zdijz_request_deadlines/2, request_period_end/3, deemed_refusal_date/3]).
:- use_module(m__si_zdijz_request_deadlines_queries, [zdijz_request_deadlines_lookup/3]).
:- use_module(m__si_zdijz_request_deadlines_kernel, [zdijz_request_deadlines_input_problems/2, zdijz_request_deadlines_next_day/2]).
:- use_module(m__si_zdijz_request_deadlines_citations, [citation/2]).
:- use_module(m__si_zdijz_request_deadlines_fixtures, [zdijz_request_deadlines_subject/1, zdijz_request_deadlines_profile_for/2]).

query_names([request_period_end, extension_resolution_deadline, extension_limit_end, extension_check, deemed_refusal_date, appeal_window, supplement_period_minimum, working_day_offset]).

subject_classifies(Subject) :-
    zdijz_request_deadlines_subject(Subject),
    zdijz_request_deadlines_profile_for(Subject, Profile),
    decide_zdijz_request_deadlines(Profile, _Verdict).

subject_answer(Subject, Query, Result, Citations) :-
    zdijz_request_deadlines_subject(Subject),
    zdijz_request_deadlines_profile_for(Subject, Profile),
    query_names(Queries),
    member(Query, Queries),
    zdijz_request_deadlines_lookup(Profile, Query, answer(Result, Citations)).

answer_count(Subject, Query, Count) :-
    zdijz_request_deadlines_profile_for(Subject, Profile),
    findall(Result - Citations, zdijz_request_deadlines_lookup(Profile, Query, answer(Result, Citations)), Answers),
    length(Answers, Count).

status_result(indeterminate(_)).
status_result(input_problems(_)).
status_result(needs_legal_review(_, _)).

empty_citations(Citations) :-
    Citations == [].

recorded_key(Key) :-
    citation(Key, _).

citation_term(cite(Key)) :-
    atom(Key).

is_citation_set(Citations) :-
    sort(Citations, CitationSet),
    CitationSet == Citations,
    maplist(citation_term, Citations).

day_after_pair(End - RefusalDay) :-
    zdijz_request_deadlines_next_day(End, stepped(NextDay)),
    NextDay == RefusalDay.

test(totality_every_subject_classifies) :-
    findall(Subject, zdijz_request_deadlines_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_has_exactly_one_answer_on_every_subject) :-
    query_names(Queries),
    findall(Count, (zdijz_request_deadlines_subject(Subject), member(Query, Queries), answer_count(Subject, Query, Count)), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(determinism_the_input_check_has_exactly_one_answer_on_every_subject) :-
    findall(Count, (zdijz_request_deadlines_subject(Subject), zdijz_request_deadlines_profile_for(Subject, Profile), findall(Problems, zdijz_request_deadlines_input_problems(Profile, Problems), ProblemLists), length(ProblemLists, Count)), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(every_status_has_empty_citations) :-
    findall(Citations, (subject_answer(_, _, Result, Citations), status_result(Result)), CitationLists),
    CitationLists = [_|_],
    maplist(empty_citations, CitationLists).
test(every_citation_key_is_recorded) :-
    findall(Key, (subject_answer(_, _, _, Citations), member(cite(Key), Citations)), Keys),
    sort(Keys, KeySet),
    KeySet = [_|_],
    maplist(recorded_key, KeySet).
test(every_citation_list_is_a_set_of_cite_terms) :-
    findall(Citations, subject_answer(_, _, _, Citations), CitationLists),
    CitationLists = [_|_],
    maplist(is_citation_set, CitationLists).
test(the_day_of_refusal_is_the_day_after_the_unextended_end) :-
    findall(End - RefusalDay, (zdijz_request_deadlines_subject(Subject), zdijz_request_deadlines_profile_for(Subject, Profile), member(attribute(extension_adopted, false), Profile), deemed_refusal_date(Profile, deemed_refused(RefusalDay), _), request_period_end(Profile, ends(End), _)), Pairs),
    Pairs = [_|_],
    maplist(day_after_pair, Pairs).

cp_test_names([totality_every_subject_classifies, determinism_every_query_has_exactly_one_answer_on_every_subject, determinism_the_input_check_has_exactly_one_answer_on_every_subject, every_status_has_empty_citations, every_citation_key_is_recorded, every_citation_list_is_a_set_of_cite_terms, the_day_of_refusal_is_the_day_after_the_unextended_end]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
