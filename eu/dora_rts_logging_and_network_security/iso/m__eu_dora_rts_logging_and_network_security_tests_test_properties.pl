% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_logging_and_network_security_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_logging_and_network_security_dora_rts_logging_and_network_security, [decide_dora_rts_logging_and_network_security/2, rts_logging_and_network_security_duties_required/3, rts_logging_and_network_security_duties_complete/3, rts_logging_and_network_security_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_logging_and_network_security_fixtures, [dora_rts_logging_and_network_security_subject/1, dora_rts_logging_and_network_security_profile_for/2]).

subject_classifies(Subject) :-
    dora_rts_logging_and_network_security_subject(Subject),
    dora_rts_logging_and_network_security_profile_for(Subject, Profile),
    decide_dora_rts_logging_and_network_security(Profile, _Verdict).

answer_count(required, Subject, Count) :-
    dora_rts_logging_and_network_security_profile_for(Subject, Profile),
    findall(Result - Citations, rts_logging_and_network_security_duties_required(Profile, Result, Citations), Answers),
    length(Answers, Count).
answer_count(complete, Subject, Count) :-
    dora_rts_logging_and_network_security_profile_for(Subject, Profile),
    findall(Result - Citations, rts_logging_and_network_security_duties_complete(Profile, Result, Citations), Answers),
    length(Answers, Count).
answer_count(outstanding, Subject, Count) :-
    dora_rts_logging_and_network_security_profile_for(Subject, Profile),
    findall(Result - Citations, rts_logging_and_network_security_duties_outstanding(Profile, Result, Citations), Answers),
    length(Answers, Count).

determinism_holds(Query) :-
    findall(Subject - Count, (dora_rts_logging_and_network_security_subject(Subject), answer_count(Query, Subject, Count)), Counts),
    findall(Subject - 1, dora_rts_logging_and_network_security_subject(Subject), Expected),
    Counts == Expected.

settled_completeness(complete).
settled_completeness(incomplete).

status_compound(indeterminate(_)).
status_compound(needs_legal_review(_, _)).
status_compound(input_problems(_)).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_rts_logging_and_network_security_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_of_the_required_query) :-
    determinism_holds(required).
test(determinism_of_the_completeness_query) :-
    determinism_holds(complete).
test(determinism_of_the_outstanding_query) :-
    determinism_holds(outstanding).
test(complete_and_incomplete_cite_the_thirty_five_keys) :-
    findall(Count, (dora_rts_logging_and_network_security_subject(Subject), dora_rts_logging_and_network_security_profile_for(Subject, Profile), rts_logging_and_network_security_duties_complete(Profile, Result, Citations), settled_completeness(Result), length(Citations, Count)), Counts),
    Counts = [_|_],
    sort(Counts, [35]).
test(status_compounds_cite_nothing) :-
    findall(Citations, (dora_rts_logging_and_network_security_subject(Subject), dora_rts_logging_and_network_security_profile_for(Subject, Profile), rts_logging_and_network_security_duties_complete(Profile, Result, Citations), status_compound(Result)), AllCitations),
    AllCitations = [_|_],
    sort(AllCitations, [[]]).
test(complete_agrees_with_none_outstanding) :-
    findall(Subject, (dora_rts_logging_and_network_security_profile_for(Subject, Profile), rts_logging_and_network_security_duties_complete(Profile, complete, _)), CompleteSubjects),
    findall(Subject, (dora_rts_logging_and_network_security_profile_for(Subject, Profile), rts_logging_and_network_security_duties_outstanding(Profile, none_outstanding, _)), NoneOutstandingSubjects),
    CompleteSubjects = [_|_],
    CompleteSubjects == NoneOutstandingSubjects.
test(required_lists_are_never_empty) :-
    findall(Duties, (dora_rts_logging_and_network_security_profile_for(_, Profile), rts_logging_and_network_security_duties_required(Profile, required(Duties), _)), DutyLists),
    findall(Shape, (member(Duties, DutyLists), duties_shape(Duties, Shape)), Shapes),
    length(DutyLists, ListCount),
    length(Shapes, ListCount),
    DutyLists = [_|_].
test(the_gate_answers_alike_in_every_query) :-
    dora_rts_logging_and_network_security_profile_for(article_16_1_entity_with_duties_unperformed, Profile),
    findall(Result - Citations, rts_logging_and_network_security_duties_required(Profile, Result, Citations), Required),
    findall(Result - Citations, rts_logging_and_network_security_duties_complete(Profile, Result, Citations), Complete),
    findall(Result - Citations, rts_logging_and_network_security_duties_outstanding(Profile, Result, Citations), Outstanding),
    Required == [simplified_framework_entity - [cite(eu_reg_2022_2554_art_16_1)]],
    Complete == Required,
    Outstanding == Required.

duties_shape([_|_], nonempty).

cp_test_names([totality_every_subject_classifies, determinism_of_the_required_query, determinism_of_the_completeness_query, determinism_of_the_outstanding_query, complete_and_incomplete_cite_the_thirty_five_keys, status_compounds_cite_nothing, complete_agrees_with_none_outstanding, required_lists_are_never_empty, the_gate_answers_alike_in_every_query]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
