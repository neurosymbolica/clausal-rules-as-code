% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_gdpr_representative_in_the_union, [decide_gdpr_representative_in_the_union/2, representative_establishment_check/3, representative_mandate_check/3, representative_addressable_by/3]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_kernel, [gdpr_representative_in_the_union_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_citations, [citation/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_fixtures, [gdpr_representative_in_the_union_subject/1, gdpr_representative_in_the_union_profile_for/2]).

query_name(representative_establishment_check).
query_name(representative_mandate_check).
query_name(representative_addressable_by).

subject_query_answer(Subject, QueryName, Result, Citations) :-
    gdpr_representative_in_the_union_subject(Subject),
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    query_name(QueryName),
    call(QueryName, Profile, Result, Citations).

subject_query_count(Subject, QueryName, Count) :-
    gdpr_representative_in_the_union_subject(Subject),
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    query_name(QueryName),
    findall(Result - Citations, call(QueryName, Profile, Result, Citations), Answers),
    length(Answers, Count).

subject_classifies(Subject) :-
    gdpr_representative_in_the_union_subject(Subject),
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    decide_gdpr_representative_in_the_union(Profile, _Verdict).

status_result(indeterminate(_)).
status_result(needs_legal_review(_, _)).
status_result(input_problems(_)).

recorded_key(Key) :-
    citation(Key, _).

answer_of(QueryName, Subject, Result - Citations) :-
    gdpr_representative_in_the_union_profile_for(Subject, Profile),
    call(QueryName, Profile, Result, Citations).

test(totality_every_subject_classifies) :-
    findall(Subject, gdpr_representative_in_the_union_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_once_per_subject) :-
    findall(Subject - QueryName - Count, subject_query_count(Subject, QueryName, Count), Rows),
    length(Rows, 45),
    findall(Count, member(_ - _ - Count, Rows), Counts),
    sort(Counts, [1]).
test(determinism_the_verdict_is_given_once_per_subject) :-
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    length(ClassifiedSubjects, 15).
test(an_answer_before_designation_is_reachable_without_citations) :-
    subject_query_answer(_, _, representative_result(_, article_27_5_not_reached), []).
test(an_answer_after_designation_is_reachable_with_two_citations) :-
    subject_query_answer(_, _, representative_result(_, legal_action_not_barred), [_, _]).
test(every_answer_after_designation_cites_article_27_5) :-
    findall(Citations, subject_query_answer(_, _, representative_result(_, legal_action_not_barred), Citations), CitationLists),
    length(CitationLists, Count),
    findall(Citations, (member(Citations, CitationLists), member(cite(eu_reg_2016_679_art_27_5), Citations)), CitedLists),
    length(CitedLists, Count).
test(a_status_answer_is_reachable_without_citations) :-
    subject_query_answer(_, _, indeterminate(_), []).
test(a_missing_key_is_reachable) :-
    subject_query_answer(_, _, indeterminate([_]), []).
test(the_addresser_does_not_change_the_establishment_answer) :-
    answer_of(representative_establishment_check, representative_meeting_article_27, Answer),
    answer_of(representative_establishment_check, other_addresser_on_a_processing_issue, Answer).
test(the_member_state_does_not_change_the_mandate_answer) :-
    answer_of(representative_mandate_check, representative_meeting_article_27, Answer),
    answer_of(representative_mandate_check, representative_outside_the_data_subject_states, Answer).
test(the_mandate_does_not_change_the_addresser_answer) :-
    answer_of(representative_addressable_by, representative_meeting_article_27, Answer),
    answer_of(representative_addressable_by, mandate_without_data_subjects, Answer).
test(order_and_repeats_of_the_data_subject_list_change_nothing) :-
    representative_establishment_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [france, ireland])], FirstResult, FirstCitations),
    representative_establishment_check([attribute(representative_requirement, required), attribute(representative_designated, true), attribute(representative_member_state, ireland), attribute(data_subject_member_states, [ireland, france, ireland])], SecondResult, SecondCitations),
    FirstResult == SecondResult,
    FirstCitations == SecondCitations.
test(only_the_unsure_designation_fixture_has_input_problems) :-
    findall(Subject, (gdpr_representative_in_the_union_subject(Subject), gdpr_representative_in_the_union_profile_for(Subject, Profile), gdpr_representative_in_the_union_input_problems(Profile, [_|_])), Subjects),
    Subjects == [designation_stated_as_unsure].
test(every_returned_citation_is_recorded) :-
    findall(Key, (subject_query_answer(_, _, _, Citations), member(cite(Key), Citations)), Keys),
    sort(Keys, KeySet),
    KeySet = [_|_],
    maplist(recorded_key, KeySet).

test(no_answer_before_designation_carries_a_citation, fail) :-
    subject_query_answer(_, _, representative_result(_, article_27_5_not_reached), [_|_]).
test(no_answer_after_designation_lacks_its_citations, fail) :-
    subject_query_answer(_, _, representative_result(_, legal_action_not_barred), []).
test(no_status_answer_carries_a_citation, fail) :-
    subject_query_answer(_, _, Result, [_|_]),
    status_result(Result).
test(no_answer_names_two_missing_keys, fail) :-
    subject_query_answer(_, _, indeterminate([_, _|_]), _).
test(the_member_state_does_change_the_establishment_answer, fail) :-
    answer_of(representative_establishment_check, representative_meeting_article_27, Answer),
    answer_of(representative_establishment_check, representative_outside_the_data_subject_states, Answer).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_once_per_subject, determinism_the_verdict_is_given_once_per_subject, an_answer_before_designation_is_reachable_without_citations, an_answer_after_designation_is_reachable_with_two_citations, every_answer_after_designation_cites_article_27_5, a_status_answer_is_reachable_without_citations, a_missing_key_is_reachable, the_addresser_does_not_change_the_establishment_answer, the_member_state_does_not_change_the_mandate_answer, the_mandate_does_not_change_the_addresser_answer, order_and_repeats_of_the_data_subject_list_change_nothing, only_the_unsure_designation_fixture_has_input_problems, every_returned_citation_is_recorded]).
cp_test_fail_names([no_answer_before_designation_carries_a_citation, no_answer_after_designation_lacks_its_citations, no_status_answer_carries_a_citation, no_answer_names_two_missing_keys, the_member_state_does_change_the_establishment_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
