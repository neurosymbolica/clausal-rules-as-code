% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_corrective_powers_named_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_gdpr_corrective_powers_named, [decide_gdpr_corrective_powers_named/2, corrective_powers_named/3, corrective_power_named/4]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_kernel, [gdpr_corrective_powers_named_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_fixtures, [gdpr_corrective_powers_named_subject/1, gdpr_corrective_powers_named_profile_for/2]).

ten_measures([warning, reprimand, order_to_comply_with_data_subject_requests, order_to_bring_processing_into_compliance, order_to_communicate_personal_data_breach, limitation_or_ban_on_processing, order_of_rectification_erasure_or_restriction, withdrawal_or_refusal_of_certification, administrative_fine, suspension_of_data_flows]).

subject_set(SubjectSet) :-
    findall(Subject, gdpr_corrective_powers_named_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    gdpr_corrective_powers_named_subject(Subject),
    gdpr_corrective_powers_named_profile_for(Subject, Profile),
    decide_gdpr_corrective_powers_named(Profile, _Verdict).

list_answer_count(Subject, Count) :-
    gdpr_corrective_powers_named_profile_for(Subject, Profile),
    findall(Result - Citations, corrective_powers_named(Profile, Result, Citations), Answers),
    length(Answers, Count).

single_answer_count(Subject, Measure, Count) :-
    gdpr_corrective_powers_named_profile_for(Subject, Profile),
    findall(Result - Citations, corrective_power_named(Profile, Measure, Result, Citations), Answers),
    length(Answers, Count).

check_answer_count(Subject, Count) :-
    gdpr_corrective_powers_named_profile_for(Subject, Profile),
    findall(Problems, gdpr_corrective_powers_named_input_problems(Profile, Problems), Answers),
    length(Answers, Count).

count_is_one(_ - 1).

answer_citations_fit(powers_named(_, authority_discretion), Citations) :-
    sort(Citations, Sorted),
    length(Sorted, 11).
answer_citations_fit(indeterminate([_]), []).
answer_citations_fit(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)]), []).
answer_citations_fit(input_problems([_|_]), []).

expected_single([Addressees], named(Addressees, authority_discretion)).
expected_single([], not_named).

single_agrees_with_list(Profile, Powers, Measure) :-
    findall(Addressees, member(power(Measure, Addressees), Powers), Found),
    expected_single(Found, Expected),
    corrective_power_named(Profile, Measure, Expected, _).

listed_subject(Subject) :-
    gdpr_corrective_powers_named_subject(Subject),
    gdpr_corrective_powers_named_profile_for(Subject, Profile),
    corrective_powers_named(Profile, powers_named(_, _), _).

agreeing_subject(Subject) :-
    gdpr_corrective_powers_named_subject(Subject),
    gdpr_corrective_powers_named_profile_for(Subject, Profile),
    corrective_powers_named(Profile, powers_named(Powers, _), _),
    ten_measures(Measures),
    maplist(single_agrees_with_list(Profile, Powers), Measures).

test(totality_every_subject_classifies) :-
    subject_set(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_the_list_query_answers_once_per_subject) :-
    findall(Subject - Count, (gdpr_corrective_powers_named_subject(Subject), list_answer_count(Subject, Count)), Rows),
    Rows = [_|_],
    maplist(count_is_one, Rows).
test(determinism_the_single_query_answers_once_per_subject_and_measure) :-
    ten_measures(Measures),
    findall(Subject/Measure - Count, (gdpr_corrective_powers_named_subject(Subject), member(Measure, Measures), single_answer_count(Subject, Measure, Count)), Rows),
    Rows = [_|_],
    maplist(count_is_one, Rows).
test(determinism_the_input_check_answers_once_per_subject) :-
    findall(Subject - Count, (gdpr_corrective_powers_named_subject(Subject), check_answer_count(Subject, Count)), Rows),
    Rows = [_|_],
    maplist(count_is_one, Rows).
test(every_answer_carries_the_citations_of_its_kind) :-
    subject_set(SubjectSet),
    findall(Subject, (gdpr_corrective_powers_named_subject(Subject), gdpr_corrective_powers_named_profile_for(Subject, Profile), corrective_powers_named(Profile, Result, Citations), answer_citations_fit(Result, Citations)), FittingSubjects),
    sort(FittingSubjects, SubjectSet).
test(every_final_list_carries_authority_discretion) :-
    findall(Marker, (gdpr_corrective_powers_named_subject(Subject), gdpr_corrective_powers_named_profile_for(Subject, Profile), corrective_powers_named(Profile, powers_named(_, Marker), _)), Markers),
    Markers = [_|_],
    sort(Markers, [authority_discretion]).
test(the_list_and_the_single_query_agree) :-
    findall(Subject, listed_subject(Subject), ListedSubjects),
    ListedSubjects = [_|_],
    sort(ListedSubjects, ListedSet),
    findall(Subject, agreeing_subject(Subject), AgreeingSubjects),
    sort(AgreeingSubjects, ListedSet).
test(a_key_the_point_does_not_read_does_not_change_its_answer) :-
    gdpr_corrective_powers_named_profile_for(likely_infringement_warning, Profile),
    corrective_power_named(Profile, warning, FullResult, FullCitations),
    corrective_power_named([attribute(intended_processing_likely_to_infringe, true)], warning, BareResult, BareCitations),
    FullResult == BareResult,
    FullCitations == BareCitations.
test(an_infringement_does_not_make_the_processing_not_in_compliance) :-
    corrective_power_named([attribute(processing_has_infringed, true), attribute(processing_not_in_compliance, false)], order_to_bring_processing_into_compliance, Result, _),
    Result == not_named.

cp_test_names([totality_every_subject_classifies, determinism_the_list_query_answers_once_per_subject, determinism_the_single_query_answers_once_per_subject_and_measure, determinism_the_input_check_answers_once_per_subject, every_answer_carries_the_citations_of_its_kind, every_final_list_carries_authority_discretion, the_list_and_the_single_query_agree, a_key_the_point_does_not_read_does_not_change_its_answer, an_infringement_does_not_make_the_processing_not_in_compliance]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
