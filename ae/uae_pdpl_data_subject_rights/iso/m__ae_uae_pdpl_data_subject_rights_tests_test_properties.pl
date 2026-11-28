% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_data_subject_rights_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_data_subject_rights_uae_pdpl_data_subject_rights, [decide_uae_pdpl_data_subject_rights/2, uae_pdpl_data_subject_rights_status/2, pdpl_right_to_information/3, pdpl_prior_information_duty/3, pdpl_right_portability_available/3, pdpl_right_transfer_to_controller/3, pdpl_right_correction_available/3, pdpl_right_erasure_available/3, pdpl_right_restriction_available/3, pdpl_right_retention_for_claims/3, pdpl_right_to_object/3, pdpl_right_automated_decision_objection/3]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_kernel, [uae_pdpl_data_subject_rights_input_problems/2]).
:- use_module(m__ae_uae_pdpl_data_subject_rights_fixtures, [uae_pdpl_data_subject_rights_subject/1, uae_pdpl_data_subject_rights_profile_for/2]).

query_names([pdpl_right_to_information, pdpl_prior_information_duty, pdpl_right_portability_available, pdpl_right_transfer_to_controller, pdpl_right_correction_available, pdpl_right_erasure_available, pdpl_right_restriction_available, pdpl_right_retention_for_claims, pdpl_right_to_object, pdpl_right_automated_decision_objection]).

subject_profile(Subject, Profile) :-
    uae_pdpl_data_subject_rights_subject(Subject),
    uae_pdpl_data_subject_rights_profile_for(Subject, Profile).

answer_count(Profile, Query, Count) :-
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, Count).

non_final(indeterminate(_)).
non_final(needs_legal_review(_, _)).
non_final(input_problems(_)).

subject_classifies(Subject) :-
    subject_profile(Subject, Profile),
    decide_uae_pdpl_data_subject_rights(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, uae_pdpl_data_subject_rights_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_status) :-
    findall(Count, (subject_profile(_, Profile), findall(Status, uae_pdpl_data_subject_rights_status(Profile, Status), Statuses), length(Statuses, Count)), Counts),
    sort(Counts, [1]).
test(determinism_every_query_answers_once_for_every_subject) :-
    query_names(Queries),
    findall(Count, (subject_profile(_, Profile), member(Query, Queries), answer_count(Profile, Query, Count)), Counts),
    sort(Counts, [1]).
test(the_input_check_answers_once_for_every_term) :-
    findall(Count, (member(Term, [nothing, 7, [], [request_date], [attribute(request_date)], [attribute(request_date, date(2023, 13, 1))], [attribute(request_date, date(2023, 2, 29))], [attribute(request_date, date(2023, 2, day))], [_], [attribute(_, _)], _]), findall(Problems, uae_pdpl_data_subject_rights_input_problems(Term, Problems), ProblemLists), length(ProblemLists, Count)), Counts),
    sort(Counts, [1]).
test(a_result_that_is_not_final_has_no_citations) :-
    query_names(Queries),
    findall(Citations, (subject_profile(_, Profile), member(Query, Queries), call(Query, Profile, Result, Citations), non_final(Result)), CitationLists),
    sort(CitationLists, [[]]).
test(not_in_force_always_cites_article_31) :-
    query_names(Queries),
    findall(Citations, (subject_profile(_, Profile), member(Query, Queries), call(Query, Profile, not_in_force, Citations)), CitationLists),
    sort(CitationLists, [[cite(uae_pdpl_art_31)]]).
test(every_citation_is_a_cite_of_an_atom) :-
    query_names(Queries),
    findall(Shape, (subject_profile(_, Profile), member(Query, Queries), call(Query, Profile, _, Citations), member(Citation, Citations), citation_shape(Citation, Shape)), Shapes),
    sort(Shapes, [cite_of_atom]).
test(an_unknown_key_always_gives_input_problems) :-
    query_names(Queries),
    findall(Name, (subject_profile(_, Profile), append(Profile, [attribute(no_such_key, true)], Extended), member(Query, Queries), call(Query, Extended, Result, _), functor(Result, Name, _)), Names),
    sort(Names, [input_problems]).
test(a_key_the_transfer_query_does_not_read_never_changes_its_answer) :-
    uae_pdpl_data_subject_rights_profile_for(transfer_technically_feasible_request, Profile),
    append(Profile, [attribute(processing_start_date, date(2021, 1, 1))], Extended),
    findall(Result - Citations, pdpl_right_transfer_to_controller(Profile, Result, Citations), Before),
    findall(Result - Citations, pdpl_right_transfer_to_controller(Extended, Result, Citations), After),
    Before == After.
test(the_request_date_never_changes_the_prior_information_answer) :-
    uae_pdpl_data_subject_rights_profile_for(prior_information_all_given, Profile),
    append(Profile, [attribute(request_date, date(2021, 1, 1))], Extended),
    findall(Result - Citations, pdpl_prior_information_duty(Profile, Result, Citations), Before),
    findall(Result - Citations, pdpl_prior_information_duty(Extended, Result, Citations), After),
    Before == After.

citation_shape(cite(Key), cite_of_atom) :-
    atom(Key).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_status, determinism_every_query_answers_once_for_every_subject, the_input_check_answers_once_for_every_term, a_result_that_is_not_final_has_no_citations, not_in_force_always_cites_article_31, every_citation_is_a_cite_of_an_atom, an_unknown_key_always_gives_input_problems, a_key_the_transfer_query_does_not_read_never_changes_its_answer, the_request_date_never_changes_the_prior_information_answer]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
