% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [decide_powers_and_confidentiality/2, powers_and_confidentiality_status_values/1, powers_and_confidentiality_checklist/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_subject/1, powers_and_confidentiality_profile_for/2, powers_and_confidentiality_assess/2]).

subject_classifies(Subject) :-
    powers_and_confidentiality_subject(Subject),
    powers_and_confidentiality_profile_for(Subject, Request),
    decide_powers_and_confidentiality(Request, _Verdict).

not_final(indeterminate(_)).
not_final(needs_legal_review(_, _)).
not_final(input_problems(_)).

basis_bearing_results([ai_office_exclusively_competent_under_article_75_1_b, authority_identified_by_the_member_state_under_article_74_7, authority_designated_by_the_member_state_under_article_74_3]).

single_outside_fact([outside_fact(ProfileKey, attested(_, attestation(_, _, _, _)))]) :-
    atom(ProfileKey).

is_citation(cite(CitationKey)) :-
    atom(CitationKey).

is_checklist_row(item(_, _, cite(CitationKey))) :-
    atom(CitationKey).

test(totality_every_subject_classifies) :-
    findall(Subject, powers_and_confidentiality_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(the_subject_registry_is_not_empty) :-
    powers_and_confidentiality_subject(_).
test(determinism_each_subject_has_one_verdict) :-
    findall(Subject, powers_and_confidentiality_subject(Subject), Subjects),
    findall(Subject, (powers_and_confidentiality_subject(Subject), powers_and_confidentiality_profile_for(Subject, Request), findall(Verdict, decide_powers_and_confidentiality(Request, Verdict), [_])), SingleSubjects),
    length(Subjects, SubjectCount),
    length(SingleSubjects, SingleCount),
    SubjectCount == SingleCount.
test(basis_bearing_answers_hold_one_statement) :-
    basis_bearing_results(BearingResults),
    findall(Basis, (powers_and_confidentiality_assess(_, powers_and_confidentiality_verdict(_, Result, Basis, _)), memberd_t(Result, BearingResults, true)), Bases),
    Bases = [_|_],
    maplist(single_outside_fact, Bases).
test(every_citation_is_a_cite_term) :-
    findall(Citation, (powers_and_confidentiality_assess(_, powers_and_confidentiality_verdict(_, _, _, Citations)), member(Citation, Citations)), AllCitations),
    AllCitations = [_|_],
    maplist(is_citation, AllCitations).
test(every_checklist_row_carries_a_cite) :-
    findall(Row, (powers_and_confidentiality_subject(Subject), powers_and_confidentiality_profile_for(Subject, Request), powers_and_confidentiality_checklist(Request, Checklist), member(Row, Checklist)), Rows),
    Rows = [_|_],
    maplist(is_checklist_row, Rows).

test(determinism_no_subject_has_two_verdicts, fail) :-
    powers_and_confidentiality_subject(Subject),
    powers_and_confidentiality_profile_for(Subject, Request),
    findall(Verdict, decide_powers_and_confidentiality(Request, Verdict), Verdicts),
    Verdicts = [_, _|_].
test(a_not_final_answer_has_no_citations, fail) :-
    powers_and_confidentiality_assess(_, powers_and_confidentiality_verdict(_, Result, _, [_|_])),
    not_final(Result).
test(a_not_final_answer_has_no_basis, fail) :-
    powers_and_confidentiality_assess(_, powers_and_confidentiality_verdict(_, Result, [_|_], _)),
    not_final(Result).
test(a_final_answer_always_cites, fail) :-
    powers_and_confidentiality_assess(_, powers_and_confidentiality_verdict(_, Result, _, [])),
    atom(Result).
test(basis_only_on_the_three_answers, fail) :-
    powers_and_confidentiality_assess(_, powers_and_confidentiality_verdict(_, Result, [_|_], _)),
    basis_bearing_results(BearingResults),
    memberd_t(Result, BearingResults, false).
test(every_status_is_in_the_status_table, fail) :-
    powers_and_confidentiality_assess(_, powers_and_confidentiality_verdict(Status, _, _, _)),
    powers_and_confidentiality_status_values(StatusValues),
    memberd_t(Status, StatusValues, false).
test(citations_are_set_like, fail) :-
    powers_and_confidentiality_assess(_, powers_and_confidentiality_verdict(_, _, _, Citations)),
    sort(Citations, CitationSet),
    length(Citations, CitationCount),
    length(CitationSet, DistinctCount),
    dif(CitationCount, DistinctCount).
test(no_subject_has_an_empty_checklist, fail) :-
    powers_and_confidentiality_subject(Subject),
    powers_and_confidentiality_profile_for(Subject, Request),
    powers_and_confidentiality_checklist(Request, []).

cp_test_names([totality_every_subject_classifies, the_subject_registry_is_not_empty, determinism_each_subject_has_one_verdict, basis_bearing_answers_hold_one_statement, every_citation_is_a_cite_term, every_checklist_row_carries_a_cite]).
cp_test_fail_names([determinism_no_subject_has_two_verdicts, a_not_final_answer_has_no_citations, a_not_final_answer_has_no_basis, a_final_answer_always_cites, basis_only_on_the_three_answers, every_status_is_in_the_status_table, citations_are_set_like, no_subject_has_an_empty_checklist]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
