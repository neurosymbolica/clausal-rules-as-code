% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [decide_dora_rts_continuity_policy_components/2, rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_subject/1, dora_rts_continuity_policy_components_profile_for/2]).

query_name(required).
query_name(complete).
query_name(outstanding).

answer(required, Profile, Result, Citations) :-
    rts_continuity_policy_components_duties_required(Profile, Result, Citations).
answer(complete, Profile, Result, Citations) :-
    rts_continuity_policy_components_duties_complete(Profile, Result, Citations).
answer(outstanding, Profile, Result, Citations) :-
    rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations).

subject_query_count(Subject, Query, Count) :-
    dora_rts_continuity_policy_components_profile_for(Subject, Profile),
    findall(Result - Citations, answer(Query, Profile, Result, Citations), Answers),
    length(Answers, Count).

citation_shape(indeterminate(_), []).
citation_shape(needs_legal_review(_, _), []).
citation_shape(input_problems(_), []).
citation_shape(complete, [_|_]).
citation_shape(incomplete, [_|_]).
citation_shape(none_outstanding, [_|_]).
citation_shape(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
citation_shape(required(_), [_|_]).
citation_shape(outstanding(_), [_|_]).

row_shape(Result - Citations) :-
    citation_shape(Result, Citations).

consistent(none_outstanding, complete).
consistent(outstanding(_), incomplete).
consistent(simplified_framework_entity, simplified_framework_entity).
consistent(indeterminate(_), _).
consistent(needs_legal_review(_, _), _).
consistent(input_problems(Problems), input_problems(Problems)).

subject_pair(OutstandingResult - CompleteResult) :-
    dora_rts_continuity_policy_components_subject(Subject),
    dora_rts_continuity_policy_components_profile_for(Subject, Profile),
    rts_continuity_policy_components_duties_outstanding(Profile, OutstandingResult, _),
    rts_continuity_policy_components_duties_complete(Profile, CompleteResult, _).

pair_consistent(OutstandingResult - CompleteResult) :-
    consistent(OutstandingResult, CompleteResult).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_rts_continuity_policy_components_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, (dora_rts_continuity_policy_components_subject(Subject), dora_rts_continuity_policy_components_profile_for(Subject, Profile), decide_dora_rts_continuity_policy_components(Profile, _)), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_answers_each_query_once) :-
    findall(Count, (dora_rts_continuity_policy_components_subject(Subject), query_name(Query), subject_query_count(Subject, Query, Count)), Counts),
    length(Counts, 42),
    sort(Counts, [1]).
test(every_answer_has_its_citation_shape) :-
    findall(Result - Citations, (dora_rts_continuity_policy_components_subject(Subject), dora_rts_continuity_policy_components_profile_for(Subject, Profile), query_name(Query), answer(Query, Profile, Result, Citations)), Rows),
    length(Rows, 42),
    maplist(row_shape, Rows).
test(complete_agrees_with_none_outstanding) :-
    findall(Pair, subject_pair(Pair), Pairs),
    length(Pairs, 14),
    maplist(pair_consistent, Pairs).

test(the_consistency_check_rejects_a_disagreement, fail) :-
    consistent(none_outstanding, incomplete).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_answers_each_query_once, every_answer_has_its_citation_shape, complete_agrees_with_none_outstanding]).
cp_test_fail_names([the_consistency_check_rejects_a_disagreement]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
