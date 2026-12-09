% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [decide_dora_ict_subcontracting_rts/2, ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3, ict_subcontracting_termination_grounds/3, ict_subcontracting_termination_cases_occurred/3]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_subject/1, dora_ict_subcontracting_rts_profile_for/2]).

contract_query(ict_subcontracting_duties_required).
contract_query(ict_subcontracting_duties_complete).
contract_query(ict_subcontracting_duties_outstanding).
contract_query(ict_subcontracting_termination_grounds).
contract_query(ict_subcontracting_termination_cases_occurred).

subject_classifies(Subject) :-
    dora_ict_subcontracting_rts_subject(Subject),
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    decide_dora_ict_subcontracting_rts(Profile, _Verdict).

subject_query(Subject - Query) :-
    dora_ict_subcontracting_rts_subject(Subject),
    contract_query(Query).

single_answer(Subject - Query) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, 1).

single_verdict(Subject) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    findall(Verdict, decide_dora_ict_subcontracting_rts(Profile, Verdict), Verdicts),
    length(Verdicts, 1).

answer(Subject, Query, Result, Citations) :-
    dora_ict_subcontracting_rts_subject(Subject),
    contract_query(Query),
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    call(Query, Profile, Result, Citations).

status_result(indeterminate(_)).
status_result(needs_legal_review(_, _)).
status_result(input_problems(_)).

final_result(required(_)).
final_result(complete).
final_result(incomplete).
final_result(none_outstanding).
final_result(outstanding(_)).
final_result(no_critical_or_important_function_supported).
final_result(permitted_termination_grounds(_)).
final_result(cases_occurred(_)).
final_result(no_case_occurred).

result_classified(Result) :-
    status_result(Result).
result_classified(Result) :-
    final_result(Result).

canonical_citation(cite(Key)) :-
    atom(Key),
    sub_atom(Key, 0, _, _, eu_reg_).

one_bare_key([Key]) :-
    atom(Key).

nonempty_citation_list([_|_]).

none_outstanding_for(Subject) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_duties_outstanding(Profile, none_outstanding, _Citations).

permitted_grounds_for(Subject) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_termination_grounds(Profile, Result, _Citations),
    Result == permitted_termination_grounds([material_changes_implemented_despite_objection, material_changes_implemented_before_end_of_notice_period_without_approval, subcontracting_of_service_not_explicitly_permitted]).

record_subject(record_points_a_and_b).
record_subject(record_point_a_only).
record_subject(record_nothing_implemented).
record_subject(record_point_c_only).
record_subject(record_materiality_unsure).
record_subject(record_objection_not_stated).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_ict_subcontracting_rts_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_the_facade_yields_one_verdict_per_subject) :-
    findall(Subject, dora_ict_subcontracting_rts_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(single_verdict, Subjects).
test(determinism_every_query_yields_one_answer_per_subject) :-
    findall(Case, subject_query(Case), Cases),
    length(Cases, CaseCount),
    CaseCount == 100,
    maplist(single_answer, Cases).
test(every_answer_is_a_final_answer_or_a_status) :-
    findall(Result, answer(_, _, Result, _), Results),
    Results = [_|_],
    maplist(result_classified, Results).
test(a_status_carries_no_citation) :-
    findall(Citations, (answer(_, _, Result, Citations), status_result(Result)), CitationLists),
    CitationLists = [_|_],
    maplist(==([]), CitationLists).
test(a_final_answer_carries_a_citation) :-
    findall(Citations, (answer(_, _, Result, Citations), final_result(Result)), CitationLists),
    CitationLists = [_|_],
    maplist(nonempty_citation_list, CitationLists).
test(every_citation_is_a_canonical_cite_term) :-
    findall(Citation, (answer(_, _, _, Citations), member(Citation, Citations)), AllCitations),
    AllCitations = [_|_],
    maplist(canonical_citation, AllCitations).
test(every_citation_list_names_each_key_once) :-
    findall(Citations, answer(_, _, _, Citations), CitationLists),
    maplist(without_repeats, CitationLists).
test(indeterminate_names_exactly_one_bare_key) :-
    findall(Keys, answer(_, _, indeterminate(Keys), _), KeyLists),
    KeyLists = [_|_],
    maplist(one_bare_key, KeyLists).
test(complete_implies_none_outstanding) :-
    findall(Subject, answer(Subject, ict_subcontracting_duties_complete, complete, _), CompleteSubjects),
    CompleteSubjects = [_|_],
    maplist(none_outstanding_for, CompleteSubjects).
test(termination_grounds_read_no_record_key) :-
    findall(Subject, record_subject(Subject), Subjects),
    maplist(permitted_grounds_for, Subjects).
test(required_reads_no_duty_key) :-
    dora_ict_subcontracting_rts_profile_for(full_arrangement_all_duties_performed, PerformedProfile),
    dora_ict_subcontracting_rts_profile_for(full_arrangement_objection_not_made, FailedProfile),
    ict_subcontracting_duties_required(PerformedProfile, PerformedResult, PerformedCitations),
    ict_subcontracting_duties_required(FailedProfile, FailedResult, FailedCitations),
    PerformedResult == FailedResult,
    PerformedCitations == FailedCitations.

without_repeats(Citations) :-
    clausal_msort(Citations, Sorted),
    sort(Citations, Sorted).

cp_test_names([totality_every_subject_classifies, determinism_the_facade_yields_one_verdict_per_subject, determinism_every_query_yields_one_answer_per_subject, every_answer_is_a_final_answer_or_a_status, a_status_carries_no_citation, a_final_answer_carries_a_citation, every_citation_is_a_canonical_cite_term, every_citation_list_names_each_key_once, indeterminate_names_exactly_one_bare_key, complete_implies_none_outstanding, termination_grounds_read_no_record_key, required_reads_no_duty_key]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
