% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_policies_and_controls_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_dora_rts_simplified_policies_and_controls, [simplified_policies_and_controls_duties_required/3, simplified_policies_and_controls_duties_complete/3, simplified_policies_and_controls_duties_outstanding/3, decide_dora_rts_simplified_policies_and_controls/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_fixtures, [dora_rts_simplified_policies_and_controls_subject/1, dora_rts_simplified_policies_and_controls_profile_for/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_citations, [citation/2]).

query_answer(required, Profile, Result, Citations) :-
    simplified_policies_and_controls_duties_required(Profile, Result, Citations).
query_answer(complete, Profile, Result, Citations) :-
    simplified_policies_and_controls_duties_complete(Profile, Result, Citations).
query_answer(outstanding, Profile, Result, Citations) :-
    simplified_policies_and_controls_duties_outstanding(Profile, Result, Citations).

query_name(required).
query_name(complete).
query_name(outstanding).

status_result(indeterminate(_)).
status_result(needs_legal_review(_, _)).
status_result(input_problems(_)).

subject_classifies(Subject) :-
    dora_rts_simplified_policies_and_controls_subject(Subject),
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    decide_dora_rts_simplified_policies_and_controls(Profile, _Verdict).

subject_deterministic(Subject) :-
    dora_rts_simplified_policies_and_controls_subject(Subject),
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    findall(Query, query_name(Query), Queries),
    maplist(single_answer(Profile), Queries).

single_answer(Profile, Query) :-
    findall(Result - Citations, query_answer(Query, Profile, Result, Citations), [_]).

recorded_citation_key(Key) :-
    citation(Key, _).

subject_set(SubjectSet) :-
    findall(Subject, dora_rts_simplified_policies_and_controls_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

test(totality_every_subject_classifies) :-
    subject_set(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_once_for_every_subject) :-
    subject_set(SubjectSet),
    findall(Subject, subject_deterministic(Subject), DeterministicSubjects),
    sort(DeterministicSubjects, SubjectSet),
    length(DeterministicSubjects, Count),
    length(SubjectSet, Count).
test(citation_completeness_every_cited_key_is_recorded) :-
    findall(Key, (dora_rts_simplified_policies_and_controls_subject(Subject), dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile), query_name(Query), query_answer(Query, Profile, _, Citations), member(cite(Key), Citations)), Keys),
    sort(Keys, KeySet),
    length(KeySet, 20),
    maplist(recorded_citation_key, KeySet).
test(status_compounds_carry_no_citation) :-
    findall(Citations, (dora_rts_simplified_policies_and_controls_subject(Subject), dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile), query_name(Query), query_answer(Query, Profile, Result, Citations), status_result(Result)), CitationLists),
    sort(CitationLists, [[]]).
test(complete_and_none_outstanding_hold_for_the_same_subjects) :-
    findall(Subject, (dora_rts_simplified_policies_and_controls_subject(Subject), dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile), simplified_policies_and_controls_duties_complete(Profile, complete, _)), CompleteSubjects),
    findall(Subject, (dora_rts_simplified_policies_and_controls_subject(Subject), dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile), simplified_policies_and_controls_duties_outstanding(Profile, none_outstanding, _)), NoneOutstandingSubjects),
    sort(CompleteSubjects, SubjectSet),
    sort(NoneOutstandingSubjects, SubjectSet),
    SubjectSet = [_|_].
test(every_outstanding_subject_is_incomplete) :-
    findall(Subject, (dora_rts_simplified_policies_and_controls_subject(Subject), dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile), simplified_policies_and_controls_duties_outstanding(Profile, outstanding(_), _)), OutstandingSubjects),
    findall(Subject, (member(Subject, OutstandingSubjects), dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile), simplified_policies_and_controls_duties_complete(Profile, incomplete, _)), IncompleteSubjects),
    OutstandingSubjects = [_|_],
    IncompleteSubjects == OutstandingSubjects.

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_once_for_every_subject, citation_completeness_every_cited_key_is_recorded, status_compounds_carry_no_citation, complete_and_none_outstanding_hold_for_the_same_subjects, every_outstanding_subject_is_incomplete]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
