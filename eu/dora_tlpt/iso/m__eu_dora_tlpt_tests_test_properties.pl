% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_tlpt_dora_tlpt, [decide_dora_tlpt/2, tlpt_identification_basis/3, tlpt_duty/3, tlpt_tester_requirements_required/3, tlpt_tester_requirements_complete/3, tlpt_tester_requirements_outstanding/3]).
:- use_module(m__eu_dora_tlpt_fixtures, [dora_tlpt_subject/1, dora_tlpt_profile_for/2]).

query_name(tlpt_identification_basis).
query_name(tlpt_duty).
query_name(tlpt_tester_requirements_required).
query_name(tlpt_tester_requirements_complete).
query_name(tlpt_tester_requirements_outstanding).

subject_classifies(Subject) :-
    dora_tlpt_subject(Subject),
    dora_tlpt_profile_for(Subject, Profile),
    decide_dora_tlpt(Profile, _Verdict).

solution_count(Query, Subject, Count) :-
    dora_tlpt_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Solutions),
    length(Solutions, Count).

subject_answer(Subject, Query, Result, Citations) :-
    dora_tlpt_subject(Subject),
    dora_tlpt_profile_for(Subject, Profile),
    query_name(Query),
    call(Query, Profile, Result, Citations).

status_result(indeterminate(_)).
status_result(input_problems(_)).
status_result(needs_legal_review(_, _)).

final_result(excluded_from_tlpt(_)).
final_result(listed_for_tlpt(_)).
final_result(not_listed_for_tlpt).
final_result(no_tlpt_duty(_)).
final_result(tlpt_required(_)).
final_result(required(_)).
final_result(complete).
final_result(incomplete).
final_result(none_outstanding).
final_result(outstanding(_)).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_tlpt_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(a_subject_has_exactly_one_answer) :-
    solution_count(tlpt_duty, identified_entity, 1).
test(a_final_answer_is_recognised) :-
    subject_answer(identified_entity, tlpt_duty, Result, _),
    final_result(Result).
test(a_status_answer_is_recognised) :-
    subject_answer(empty_profile, tlpt_duty, Result, _),
    status_result(Result).
test(a_status_compound_has_no_citation) :-
    subject_answer(empty_profile, tlpt_identification_basis, Result, Citations),
    status_result(Result),
    Citations == [].
test(a_final_answer_has_citations) :-
    subject_answer(central_counterparty, tlpt_identification_basis, Result, [_|_]),
    final_result(Result).
test(a_carve_out_excludes_in_both_queries) :-
    dora_tlpt_profile_for(article_16_entity, Profile),
    tlpt_identification_basis(Profile, excluded_from_tlpt(article_16_1_entity), _),
    tlpt_duty(Profile, no_tlpt_duty(article_16_1_entity), _).
test(the_tester_queries_answer_the_same_without_entity_keys) :-
    findall(Query - Result, tester_answer_on_entity_keys(Query, Result), WithEntityKeys),
    findall(Query - Result, (query_name(Query), dif(Query, tlpt_identification_basis), dif(Query, tlpt_duty), call(Query, [], Result, _)), WithoutEntityKeys),
    WithEntityKeys == WithoutEntityKeys.

test(no_subject_has_other_than_one_answer_to_any_query, fail) :-
    dora_tlpt_subject(Subject),
    query_name(Query),
    solution_count(Query, Subject, Count),
    Count =\= 1.
test(no_status_compound_carries_citations, fail) :-
    subject_answer(_, _, Result, [_|_]),
    status_result(Result).
test(no_final_answer_lacks_citations, fail) :-
    subject_answer(_, _, Result, []),
    final_result(Result).
test(no_citation_is_outside_cite, fail) :-
    subject_answer(_, _, _, Citations),
    member(Citation, Citations),
    Citation \= cite(_).
test(no_citation_is_written_twice, fail) :-
    subject_answer(_, _, _, Citations),
    clausal_msort(Citations, Sorted),
    sort(Citations, Set),
    Sorted \== Set.
test(no_carve_out_disagrees_across_the_two_first_queries, fail) :-
    carve_out_disagreement(_).

carve_out_disagreement(Subject) :-
    dora_tlpt_subject(Subject),
    dora_tlpt_profile_for(Subject, Profile),
    tlpt_identification_basis(Profile, excluded_from_tlpt(Ground), _),
    tlpt_duty(Profile, DutyResult, _),
    dif(DutyResult, no_tlpt_duty(Ground)).

tester_answer_on_entity_keys(Query, Result) :-
    dora_tlpt_profile_for(credit_institution_systemic, Profile),
    query_name(Query),
    dif(Query, tlpt_identification_basis),
    dif(Query, tlpt_duty),
    call(Query, Profile, Result, _).

cp_test_names([totality_every_subject_classifies, a_subject_has_exactly_one_answer, a_final_answer_is_recognised, a_status_answer_is_recognised, a_status_compound_has_no_citation, a_final_answer_has_citations, a_carve_out_excludes_in_both_queries, the_tester_queries_answer_the_same_without_entity_keys]).
cp_test_fail_names([no_subject_has_other_than_one_answer_to_any_query, no_status_compound_carries_citations, no_final_answer_lacks_citations, no_citation_is_outside_cite, no_citation_is_written_twice, no_carve_out_disagrees_across_the_two_first_queries]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
