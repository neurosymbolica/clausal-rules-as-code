% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_change_management_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_change_management_dora_rts_change_management, [decide_dora_rts_change_management/2, ict_change_management_duties_required/3, ict_change_management_duties_complete/3, ict_change_management_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_change_management_kernel, [dora_rts_change_management_input_problems/2]).
:- use_module(m__eu_dora_rts_change_management_fixtures, [dora_rts_change_management_subject/1, dora_rts_change_management_profile_for/2]).

subject_classifies(Subject) :-
    dora_rts_change_management_subject(Subject),
    dora_rts_change_management_profile_for(Subject, Profile),
    decide_dora_rts_change_management(Profile, _Verdict).

one_answer_each(Subject) :-
    dora_rts_change_management_profile_for(Subject, Profile),
    findall(RequiredResult - RequiredCitations, ict_change_management_duties_required(Profile, RequiredResult, RequiredCitations), [_]),
    findall(CompleteResult - CompleteCitations, ict_change_management_duties_complete(Profile, CompleteResult, CompleteCitations), [_]),
    findall(OutstandingResult - OutstandingCitations, ict_change_management_duties_outstanding(Profile, OutstandingResult, OutstandingCitations), [_]),
    findall(Problems, dora_rts_change_management_input_problems(Profile, Problems), [_]).

citation_shape(complete, [_|_]).
citation_shape(incomplete, [_|_]).
citation_shape(none_outstanding, [_|_]).
citation_shape(outstanding([_|_]), [_|_]).
citation_shape(required([_|_]), [_|_]).
citation_shape(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
citation_shape(indeterminate([_]), []).
citation_shape(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on([_|_])]), []).
citation_shape(input_problems([_|_]), []).

known_citation(cite(eu_reg_2024_1774_art_17_1)).
known_citation(cite(eu_reg_2024_1774_art_17_2)).
known_citation(cite(eu_reg_2022_2554_art_16_1)).

well_cited(Result, Citations) :-
    citation_shape(Result, Citations),
    maplist(known_citation, Citations),
    sort(Citations, Distinct),
    same_length(Distinct, Citations).

subject_well_cited(Subject) :-
    dora_rts_change_management_profile_for(Subject, Profile),
    ict_change_management_duties_required(Profile, RequiredResult, RequiredCitations),
    well_cited(RequiredResult, RequiredCitations),
    ict_change_management_duties_complete(Profile, CompleteResult, CompleteCitations),
    well_cited(CompleteResult, CompleteCitations),
    ict_change_management_duties_outstanding(Profile, OutstandingResult, OutstandingCitations),
    well_cited(OutstandingResult, OutstandingCitations).

agree(complete, none_outstanding).
agree(incomplete, outstanding(_)).
agree(incomplete, indeterminate(_)).
agree(incomplete, needs_legal_review(_, _)).
agree(simplified_framework_entity, simplified_framework_entity).
agree(indeterminate(_), indeterminate(_)).
agree(needs_legal_review(_, _), needs_legal_review(_, _)).
agree(needs_legal_review(_, _), indeterminate(_)).
agree(input_problems(Problems), input_problems(Problems)).

subject_consistent(Subject) :-
    dora_rts_change_management_profile_for(Subject, Profile),
    ict_change_management_duties_complete(Profile, CompleteResult, _),
    ict_change_management_duties_outstanding(Profile, OutstandingResult, _),
    agree(CompleteResult, OutstandingResult).

all_subjects(Subjects) :-
    findall(Subject, dora_rts_change_management_subject(Subject), Found),
    sort(Found, Subjects).

test(totality_every_subject_classifies) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_exactly_once) :-
    all_subjects(Subjects),
    maplist(one_answer_each, Subjects).
test(citations_are_from_the_vocabulary_and_fit_the_answer) :-
    all_subjects(Subjects),
    maplist(subject_well_cited, Subjects).
test(complete_and_outstanding_never_contradict) :-
    all_subjects(Subjects),
    maplist(subject_consistent, Subjects).
test(the_subject_set_is_not_empty) :-
    all_subjects([_, _|_]).

test(a_status_with_a_citation_is_not_well_cited, fail) :-
    well_cited(indeterminate([dora_entity_type]), [cite(eu_reg_2024_1774_art_17_1)]).
test(complete_with_outstanding_duties_does_not_agree, fail) :-
    agree(complete, outstanding([verification_of_ict_security_requirements])).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_exactly_once, citations_are_from_the_vocabulary_and_fit_the_answer, complete_and_outstanding_never_contradict, the_subject_set_is_not_empty]).
cp_test_fail_names([a_status_with_a_citation_is_not_well_cited, complete_with_outstanding_duties_does_not_agree]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
