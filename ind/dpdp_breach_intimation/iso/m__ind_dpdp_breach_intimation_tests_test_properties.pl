% SPDX-License-Identifier: EUPL-1.2
:- module(m__ind_dpdp_breach_intimation_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__ind_dpdp_breach_intimation_dpdp_breach_intimation, [decide_dpdp_breach_intimation/2, dpdp_breach_intimation_status_values/1, data_principal_intimation/3, board_intimation/3, board_report_period_end/2, intimation_contents/2]).
:- use_module(m__ind_dpdp_breach_intimation_kernel, [dpdp_breach_intimation_input_problems/2]).
:- use_module(m__ind_dpdp_breach_intimation_fixtures, [dpdp_breach_intimation_subject/1, dpdp_breach_intimation_profile_for/2]).

subject_classifies(Subject) :-
    dpdp_breach_intimation_subject(Subject),
    dpdp_breach_intimation_profile_for(Subject, Profile),
    decide_dpdp_breach_intimation(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, dpdp_breach_intimation_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_once_per_subject) :-
    findall(Subject, dpdp_breach_intimation_subject(Subject), Subjects),
    findall(Counts, (dpdp_breach_intimation_subject(Subject), subject_answer_counts(Subject, Counts)), AllCounts),
    same_length(Subjects, AllCounts),
    maplist(==([1, 1, 1, 1]), AllCounts).
test(citation_completeness_of_every_verdict) :-
    findall(Shape, (dpdp_breach_intimation_subject(Subject), dpdp_breach_intimation_profile_for(Subject, Profile), decide_dpdp_breach_intimation(Profile, Verdict), verdict_citation_shape(Verdict, Shape)), Shapes),
    findall(Subject, dpdp_breach_intimation_subject(Subject), Subjects),
    same_length(Subjects, Shapes),
    maplist(acceptable_shape, Shapes).
test(final_results_are_cited_and_statuses_are_not) :-
    findall(Subject - Recipient, (dpdp_breach_intimation_subject(Subject), recipient_answer(Subject, Recipient, Result, Citations), result_kind(Result, Kind), kind_citations(Kind, Citations)), WellShaped),
    findall(Subject - Recipient, (dpdp_breach_intimation_subject(Subject), recipient_answer(Subject, Recipient, _, _)), AllAnswers),
    WellShaped == AllAnswers.
test(citations_are_set_like) :-
    findall(Citations, (dpdp_breach_intimation_subject(Subject), recipient_answer(Subject, _, _, Citations)), CitationLists),
    maplist(set_like, CitationLists).
test(board_follows_every_principal_stop) :-
    findall(Subject, (dpdp_breach_intimation_subject(Subject), recipient_answer(Subject, principal, PrincipalResult, _), shared_stop(PrincipalResult, _)), StoppedSubjects),
    findall(Subject, (dpdp_breach_intimation_subject(Subject), recipient_answer(Subject, principal, PrincipalResult, _), shared_stop(PrincipalResult, Expected), recipient_answer(Subject, board, Expected, _)), AgreeingSubjects),
    StoppedSubjects == AgreeingSubjects.
test(input_check_on_an_unbound_term) :-
    check_answers(_, Answers),
    Answers == [[wrong_type(profile)]].
test(input_check_on_a_number) :-
    check_answers(42, Answers),
    Answers == [[wrong_type(profile)]].
test(input_check_on_a_list_with_an_unbound_element) :-
    check_answers([attribute(section_8_6_in_force_when_aware, true), _], Answers),
    Answers == [[wrong_type(profile)]].
test(input_check_on_a_partial_list) :-
    check_answers([attribute(section_8_6_in_force_when_aware, true)|_], Answers),
    Answers == [[wrong_type(profile)]].
test(input_check_on_the_empty_list) :-
    check_answers([], Answers),
    Answers == [[]].
test(input_check_on_a_compound_key) :-
    check_answers([attribute(key(one), true)], Answers),
    Answers == [[unknown_key(key(one))]].
test(each_topic_answers_once) :-
    findall(Count, (member(Topic, [data_principal, board_initial, board_report]), findall(Items, intimation_contents(Topic, Items), Answers), length(Answers, Count)), Counts),
    Counts == [1, 1, 1].
test(no_two_content_items_share_a_name) :-
    findall(Name, (intimation_contents(_, Items), member(content_item(Name, _), Items)), Names),
    length(Names, 12),
    sort(Names, Distinct),
    length(Distinct, 12).
test(period_end_answers_once_across_a_year) :-
    findall(Count, (member(Month, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]), findall(End, board_report_period_end(date(2027, Month, 28), End), Ends), length(Ends, Count)), Counts),
    Counts == [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1].

subject_answer_counts(Subject, [VerdictCount, PrincipalCount, BoardCount, CheckCount]) :-
    dpdp_breach_intimation_profile_for(Subject, Profile),
    findall(Verdict, decide_dpdp_breach_intimation(Profile, Verdict), Verdicts),
    length(Verdicts, VerdictCount),
    findall(Result - Citations, data_principal_intimation(Profile, Result, Citations), PrincipalAnswers),
    length(PrincipalAnswers, PrincipalCount),
    findall(Result - Citations, board_intimation(Profile, Result, Citations), BoardAnswers),
    length(BoardAnswers, BoardCount),
    findall(Problems, dpdp_breach_intimation_input_problems(Profile, Problems), CheckAnswers),
    length(CheckAnswers, CheckCount).

verdict_citation_shape(dpdp_breach_intimation_verdict(Status, Citations), Shape) :-
    dpdp_breach_intimation_status_values(Values),
    memberd_t(Status, Values, IsFinal),
    final_citation_shape(IsFinal, Citations, Shape).

final_citation_shape(true, [_|_], cited_final).
final_citation_shape(true, [], uncited_final).
final_citation_shape(false, [], uncited_status).
final_citation_shape(false, [_|_], cited_status).

acceptable_shape(cited_final).
acceptable_shape(uncited_status).

result_kind(indeterminate(_), status).
result_kind(needs_legal_review(_, _), status).
result_kind(input_problems(_), status).
result_kind(Result, final) :-
    atom(Result).

kind_citations(status, []).
kind_citations(final, [cite(_)|_]).

recipient_answer(Subject, principal, Result, Citations) :-
    dpdp_breach_intimation_profile_for(Subject, Profile),
    data_principal_intimation(Profile, Result, Citations).
recipient_answer(Subject, board, Result, Citations) :-
    dpdp_breach_intimation_profile_for(Subject, Profile),
    board_intimation(Profile, Result, Citations).

set_like(Citations) :-
    clausal_msort(Citations, Sorted),
    sort(Citations, Deduplicated),
    Sorted == Deduplicated.

shared_stop(indeterminate(Keys), indeterminate(Keys)).
shared_stop(needs_legal_review(Reason, Context), needs_legal_review(Reason, Context)).
shared_stop(input_problems(Problems), input_problems(Problems)).
shared_stop(not_in_force, not_in_force).
shared_stop(not_required, not_required).

check_answers(Term, Answers) :-
    findall(Problems, dpdp_breach_intimation_input_problems(Term, Problems), Answers).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_once_per_subject, citation_completeness_of_every_verdict, final_results_are_cited_and_statuses_are_not, citations_are_set_like, board_follows_every_principal_stop, input_check_on_an_unbound_term, input_check_on_a_number, input_check_on_a_list_with_an_unbound_element, input_check_on_a_partial_list, input_check_on_the_empty_list, input_check_on_a_compound_key, each_topic_answers_once, no_two_content_items_share_a_name, period_end_answers_once_across_a_year]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
