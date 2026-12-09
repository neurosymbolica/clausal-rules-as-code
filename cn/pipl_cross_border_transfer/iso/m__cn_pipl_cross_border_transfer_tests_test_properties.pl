% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [include/3]).
:- use_module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [decide_pipl_cross_border_transfer/2, pipl_cross_border_transfer_status/2, pipl_cross_border_transfer_status_values/1, pipl_cross_border_scope/3, transfer_condition/3, localisation_duty/3, notice_and_separate_consent/3, recipient_protection_measures/3, foreign_authority_provision/3, restriction_list_status/3]).
:- use_module(m__cn_pipl_cross_border_transfer_citations, [citation/2]).
:- use_module(m__cn_pipl_cross_border_transfer_fixtures, [pipl_cross_border_transfer_subject/1, pipl_cross_border_transfer_profile_for/2]).

query_names([pipl_cross_border_scope, transfer_condition, localisation_duty, notice_and_separate_consent, recipient_protection_measures, foreign_authority_provision, restriction_list_status]).

all_subjects(Subjects) :-
    findall(Subject, pipl_cross_border_transfer_subject(Subject), Subjects).

subject_classifies(Subject) :-
    pipl_cross_border_transfer_subject(Subject),
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    decide_pipl_cross_border_transfer(Profile, _Verdict).

single_verdict(Subject) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    findall(Verdict, decide_pipl_cross_border_transfer(Profile, Verdict), Verdicts),
    length(Verdicts, 1).

single_answer(Profile, Query) :-
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, 1).

every_query_single(Subject) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    query_names(Queries),
    maplist(single_answer(Profile), Queries).

well_cited(Profile, Query) :-
    call(Query, Profile, Result, Citations),
    citations_consistent(Result, Citations).

every_query_well_cited(Subject) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    query_names(Queries),
    maplist(well_cited(Profile), Queries).

citations_consistent(input_problems([_|_]), []).
citations_consistent(indeterminate([MissingKey]), []) :-
    atom(MissingKey).
citations_consistent(needs_legal_review(open_textured(Input, cite(CitationKey)), [inputs_relied_on(_)]), []) :-
    atom(Input),
    citation(CitationKey, _).
citations_consistent(pinned_text_not_applicable, []).
citations_consistent(Result, [Citation|Citations]) :-
    atom(Result),
    dif(Result, pinned_text_not_applicable),
    maplist(recorded_citation, [Citation|Citations]),
    sort([Citation|Citations], UniqueCitations),
    same_length(UniqueCitations, [Citation|Citations]).

recorded_citation(cite(CitationKey)) :-
    citation(CitationKey, _).

status_in_vocabulary(Subject) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    pipl_cross_border_transfer_status(Profile, Status),
    pipl_cross_border_transfer_status_values(StatusValues),
    member(Status, StatusValues).

not_applicable_answer(Profile, Query) :-
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    Answers == [pinned_text_not_applicable - []].

input_problem_answer(Profile, Query) :-
    call(Query, Profile, input_problems([_|_]), []).

unknown_key_refused(Subject) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    append(Profile, [attribute(recipient_country, usa)], Widened),
    query_names(Queries),
    maplist(input_problem_answer(Widened), Queries).

test(totality_every_subject_classifies) :-
    all_subjects(Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    all_subjects(Subjects),
    include(single_verdict, Subjects, Deterministic),
    Deterministic == Subjects.
test(determinism_every_query_has_exactly_one_answer_per_subject) :-
    all_subjects(Subjects),
    include(every_query_single, Subjects, Deterministic),
    Deterministic == Subjects.
test(citations_are_consistent_with_every_answer) :-
    all_subjects(Subjects),
    include(every_query_well_cited, Subjects, WellCited),
    WellCited == Subjects.
test(every_verdict_status_is_in_the_vocabulary) :-
    all_subjects(Subjects),
    include(status_in_vocabulary, Subjects, InVocabulary),
    InVocabulary == Subjects.
test(a_superseded_pinned_text_is_not_applicable_in_every_query) :-
    pipl_cross_border_transfer_profile_for(pinned_text_superseded, Profile),
    query_names(Queries),
    maplist(not_applicable_answer(Profile), Queries).
test(an_unknown_key_is_refused_by_every_query_for_every_subject) :-
    all_subjects(Subjects),
    include(unknown_key_refused, Subjects, Refused),
    Refused == Subjects.
test(the_empty_profile_names_the_pinned_text_in_every_query) :-
    query_names(Queries),
    maplist(call_names_pinned_text, Queries).

call_names_pinned_text(Query) :-
    findall(Result - Citations, call(Query, [], Result, Citations), Answers),
    Answers == [indeterminate([pinned_text_in_force_at_provision]) - []].

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, determinism_every_query_has_exactly_one_answer_per_subject, citations_are_consistent_with_every_answer, every_verdict_status_is_in_the_vocabulary, a_superseded_pinned_text_is_not_applicable_in_every_query, an_unknown_key_is_refused_by_every_query_for_every_subject, the_empty_profile_names_the_pinned_text_in_every_query]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
