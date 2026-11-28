% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_ict_operations_and_capacity_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(formalize_lib, [not_member/2]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_dora_rts_ict_operations_and_capacity, [decide_dora_rts_ict_operations_and_capacity/2, rts_ict_operations_and_capacity_duties_required/3, rts_ict_operations_and_capacity_duties_complete/3, rts_ict_operations_and_capacity_duties_outstanding/3, dora_rts_ict_operations_and_capacity_checklist/2]).
:- use_module(m__eu_dora_rts_ict_operations_and_capacity_fixtures, [dora_rts_ict_operations_and_capacity_subject/1, dora_rts_ict_operations_and_capacity_profile_for/2]).

subject_profile(Subject, Profile) :-
    dora_rts_ict_operations_and_capacity_subject(Subject),
    dora_rts_ict_operations_and_capacity_profile_for(Subject, Profile).

subject_classifies(Subject) :-
    subject_profile(Subject, Profile),
    decide_dora_rts_ict_operations_and_capacity(Profile, _Verdict).

query_name(required_query).
query_name(complete_query).
query_name(outstanding_query).

query_answer(required_query, Profile, Result, Citations) :-
    rts_ict_operations_and_capacity_duties_required(Profile, Result, Citations).
query_answer(complete_query, Profile, Result, Citations) :-
    rts_ict_operations_and_capacity_duties_complete(Profile, Result, Citations).
query_answer(outstanding_query, Profile, Result, Citations) :-
    rts_ict_operations_and_capacity_duties_outstanding(Profile, Result, Citations).

answer_count(Subject, QueryName, Count) :-
    subject_profile(Subject, Profile),
    findall(Result - Citations, query_answer(QueryName, Profile, Result, Citations), Answers),
    length(Answers, Count).

status_compound(indeterminate(_)).
status_compound(needs_legal_review(_, _)).
status_compound(input_problems(_)).

final_answer(complete).
final_answer(incomplete).
final_answer(none_outstanding).
final_answer(simplified_framework_entity).
final_answer(required(_)).
final_answer(outstanding(_)).

citation_vocabulary([eu_reg_2024_1774_art_8_1, eu_reg_2024_1774_art_8_2, eu_reg_2024_1774_art_9_1, eu_reg_2024_1774_art_9_2, eu_reg_2024_1774_art_8_2_a_i, eu_reg_2024_1774_art_8_2_a_ii, eu_reg_2024_1774_art_8_2_a_iii, eu_reg_2024_1774_art_8_2_b_i, eu_reg_2024_1774_art_8_2_b_ii, eu_reg_2024_1774_art_8_2_b_iii, eu_reg_2024_1774_art_8_2_b_iv, eu_reg_2024_1774_art_8_2_b_v, eu_reg_2024_1774_art_8_2_b_vi, eu_reg_2024_1774_art_8_2_b_vii, eu_reg_2024_1774_art_8_2_c_i, eu_reg_2024_1774_art_8_2_c_ii, eu_reg_2024_1774_art_8_2_c_iii, eu_reg_2024_1774_art_9_1_a, eu_reg_2024_1774_art_9_1_b, eu_reg_2024_1774_art_9_1_c_i, eu_reg_2024_1774_art_9_1_c_ii, eu_reg_2024_1774_art_9_1_c_iii, eu_reg_2022_2554_art_16_1]).

subsequence([], _).
subsequence([Item|Items], [Item|Others]) :-
    subsequence(Items, Others).
subsequence([Item|Items], [Other|Others]) :-
    dif(Item, Other),
    subsequence([Item|Items], Others).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_rts_ict_operations_and_capacity_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_a_witness_answers_each_query_once) :-
    answer_count(legacy_systems_unsure, required_query, 1),
    answer_count(legacy_systems_unsure, complete_query, 1),
    answer_count(legacy_systems_unsure, outstanding_query, 1).
test(a_status_compound_with_empty_citations_exists) :-
    subject_profile(gate_absent, Profile),
    query_answer(complete_query, Profile, Result, []),
    status_compound(Result).
test(a_final_answer_with_citations_exists) :-
    subject_profile(backup_not_performed, Profile),
    query_answer(outstanding_query, Profile, Result, [_|_]),
    final_answer(Result).
test(a_returned_citation_is_in_the_vocabulary) :-
    citation_vocabulary(Vocabulary),
    subject_profile(backup_not_performed, Profile),
    query_answer(outstanding_query, Profile, _, [cite(CitationKey)]),
    member(CitationKey, Vocabulary).
test(the_checklist_cites_every_duty_row) :-
    subject_profile(all_performed_no_production_testing, Profile),
    dora_rts_ict_operations_and_capacity_checklist(Profile, Items),
    length(Items, 25),
    member(item(backup_and_restore_requirements, met, [cite(eu_reg_2024_1774_art_8_2_b_i)]), Items).
test(outstanding_and_incomplete_agree_on_a_witness) :-
    subject_profile(backup_not_performed, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, outstanding(_), _),
    rts_ict_operations_and_capacity_duties_complete(Profile, incomplete, _).
test(outstanding_keeps_duty_order) :-
    findall(Subject, (subject_profile(Subject, Profile), rts_ict_operations_and_capacity_duties_outstanding(Profile, outstanding(_), _)), OutstandingSubjects),
    findall(Subject, (subject_profile(Subject, Profile), rts_ict_operations_and_capacity_duties_outstanding(Profile, outstanding(OutstandingDuties), _), rts_ict_operations_and_capacity_duties_required(Profile, required(RequiredDuties), _), subsequence(OutstandingDuties, RequiredDuties)), OrderedSubjects),
    sort(OutstandingSubjects, OutstandingSet),
    sort(OrderedSubjects, OrderedSet),
    OutstandingSet = [_|_],
    OrderedSet == OutstandingSet.

test(determinism_no_subject_answers_a_query_other_than_once, fail) :-
    dora_rts_ict_operations_and_capacity_subject(Subject),
    query_name(QueryName),
    answer_count(Subject, QueryName, Count),
    dif(Count, 1).
test(no_status_compound_carries_a_citation, fail) :-
    subject_profile(_, Profile),
    query_name(QueryName),
    query_answer(QueryName, Profile, Result, [_|_]),
    status_compound(Result).
test(no_final_answer_lacks_a_citation, fail) :-
    subject_profile(_, Profile),
    query_name(QueryName),
    query_answer(QueryName, Profile, Result, []),
    final_answer(Result).
test(no_returned_citation_is_outside_the_vocabulary, fail) :-
    citation_vocabulary(Vocabulary),
    subject_profile(_, Profile),
    query_name(QueryName),
    query_answer(QueryName, Profile, _, Citations),
    member(cite(CitationKey), Citations),
    not_member(CitationKey, Vocabulary).
test(no_checklist_duty_row_lacks_a_citation, fail) :-
    subject_profile(_, Profile),
    dora_rts_ict_operations_and_capacity_checklist(Profile, Items),
    member(item(ItemName, _, []), Items),
    dif(ItemName, input_check).
test(outstanding_implies_incomplete, fail) :-
    subject_profile(_, Profile),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, outstanding(_), _),
    rts_ict_operations_and_capacity_duties_complete(Profile, CompleteResult, _),
    dif(CompleteResult, incomplete).
test(complete_never_meets_an_outstanding_list, fail) :-
    subject_profile(_, Profile),
    rts_ict_operations_and_capacity_duties_complete(Profile, complete, _),
    rts_ict_operations_and_capacity_duties_outstanding(Profile, outstanding(_), _).

cp_test_names([totality_every_subject_classifies, determinism_a_witness_answers_each_query_once, a_status_compound_with_empty_citations_exists, a_final_answer_with_citations_exists, a_returned_citation_is_in_the_vocabulary, the_checklist_cites_every_duty_row, outstanding_and_incomplete_agree_on_a_witness, outstanding_keeps_duty_order]).
cp_test_fail_names([determinism_no_subject_answers_a_query_other_than_once, no_status_compound_carries_a_citation, no_final_answer_lacks_a_citation, no_returned_citation_is_outside_the_vocabulary, no_checklist_duty_row_lacks_a_citation, outstanding_implies_incomplete, complete_never_meets_an_outstanding_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
