% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_international_transfers_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_international_transfers_uk_gdpr_international_transfers, [uk_appropriate_safeguards/3, uk_transfer_condition/3, uk_transfer_permitted/3, uk_approval_regulations_power/3, decide_uk_gdpr_international_transfers/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_fixtures, [uk_gdpr_international_transfers_subject/1, uk_gdpr_international_transfers_profile_for/2]).

subject_classifies(Subject) :-
    uk_gdpr_international_transfers_subject(Subject),
    uk_gdpr_international_transfers_profile_for(Subject, Profile),
    decide_uk_gdpr_international_transfers(Profile, _Verdict).

query_name(appropriate_safeguards).
query_name(transfer_condition).
query_name(transfer_permitted).
query_name(approval_regulations_power).

query_call(appropriate_safeguards, Profile, Result, Citations) :-
    uk_appropriate_safeguards(Profile, Result, Citations).
query_call(transfer_condition, Profile, Result, Citations) :-
    uk_transfer_condition(Profile, Result, Citations).
query_call(transfer_permitted, Profile, Result, Citations) :-
    uk_transfer_permitted(Profile, Result, Citations).
query_call(approval_regulations_power, Profile, Result, Citations) :-
    uk_approval_regulations_power(Profile, Result, Citations).

subject_query_count(Count) :-
    uk_gdpr_international_transfers_subject(Subject),
    uk_gdpr_international_transfers_profile_for(Subject, Profile),
    query_name(Query),
    findall(Result - Citations, query_call(Query, Profile, Result, Citations), Answers),
    length(Answers, Count).

fixture_answer(Result, Citations) :-
    uk_gdpr_international_transfers_subject(Subject),
    uk_gdpr_international_transfers_profile_for(Subject, Profile),
    query_name(Query),
    query_call(Query, Profile, Result, Citations).

answer_shape(Result, [Citation|Citations], final) :-
    atom(Result),
    Citation = cite(_),
    length(Citations, _).
answer_shape(Result, [], not_final) :-
    compound(Result).

citations_are_a_set(Citations) :-
    sort(Citations, Sorted),
    length(Citations, Count),
    length(Sorted, Count).

condition_met_atom(condition_met_by_approval_regulations).
condition_met_atom(condition_met_by_appropriate_safeguards).
condition_met_atom(condition_met_by_derogation).

permitted_subject(Subject) :-
    uk_gdpr_international_transfers_subject(Subject),
    uk_gdpr_international_transfers_profile_for(Subject, Profile),
    uk_transfer_permitted(Profile, transfer_permitted, _Citations).

permitted_subject_with_condition_met(Subject) :-
    permitted_subject(Subject),
    uk_gdpr_international_transfers_profile_for(Subject, Profile),
    uk_transfer_condition(Profile, Condition, _Citations),
    condition_met_atom(Condition).

safeguards_point_subject(Subject) :-
    uk_gdpr_international_transfers_subject(Subject),
    uk_gdpr_international_transfers_profile_for(Subject, Profile),
    uk_transfer_condition(Profile, condition_met_by_appropriate_safeguards, _Citations).

safeguards_point_subject_with_safeguards(Subject) :-
    safeguards_point_subject(Subject),
    uk_gdpr_international_transfers_profile_for(Subject, Profile),
    uk_appropriate_safeguards(Profile, subject_to_appropriate_safeguards, _Citations).

test(totality_every_subject_classifies) :-
    findall(Subject, uk_gdpr_international_transfers_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_yields_one_answer_per_fixture) :-
    findall(Count, subject_query_count(Count), Counts),
    sort(Counts, [1]).
test(citations_are_present_exactly_for_final_answers) :-
    findall(Result - Citations, fixture_answer(Result, Citations), Answers),
    length(Answers, AnswerCount),
    AnswerCount > 0,
    findall(Shape, (member(AnswerResult - AnswerCitations, Answers), answer_shape(AnswerResult, AnswerCitations, Shape)), Shapes),
    length(Shapes, AnswerCount).
test(citations_have_no_repeats) :-
    findall(Citations, fixture_answer(_, Citations), CitationLists),
    length(CitationLists, Count),
    findall(Lists, (member(Lists, CitationLists), citations_are_a_set(Lists)), SetLists),
    length(SetLists, Count).
test(permission_implies_the_condition_is_met) :-
    findall(Subject, permitted_subject(Subject), Permitted),
    Permitted = [_|_],
    findall(Subject, permitted_subject_with_condition_met(Subject), WithCondition),
    WithCondition == Permitted.
test(safeguards_point_implies_appropriate_safeguards) :-
    findall(Subject, safeguards_point_subject(Subject), PointSubjects),
    PointSubjects = [_|_],
    findall(Subject, safeguards_point_subject_with_safeguards(Subject), WithSafeguards),
    WithSafeguards == PointSubjects.

test(permission_without_the_condition_never_happens, fail) :-
    uk_gdpr_international_transfers_subject(Subject),
    uk_gdpr_international_transfers_profile_for(Subject, Profile),
    uk_transfer_permitted(Profile, transfer_permitted, _PermittedCitations),
    uk_transfer_condition(Profile, condition_not_met, _ConditionCitations).

cp_test_names([totality_every_subject_classifies, determinism_every_query_yields_one_answer_per_fixture, citations_are_present_exactly_for_final_answers, citations_have_no_repeats, permission_implies_the_condition_is_met, safeguards_point_implies_appropriate_safeguards]).
cp_test_fail_names([permission_without_the_condition_never_happens]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
