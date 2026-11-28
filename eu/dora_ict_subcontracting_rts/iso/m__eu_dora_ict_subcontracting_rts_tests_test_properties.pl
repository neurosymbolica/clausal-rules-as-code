% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_subcontracting_rts_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__eu_dora_ict_subcontracting_rts_dora_ict_subcontracting_rts, [ict_subcontracting_duties_required/3, ict_subcontracting_duties_complete/3, ict_subcontracting_duties_outstanding/3, decide_dora_ict_subcontracting_rts/2]).
:- use_module(m__eu_dora_ict_subcontracting_rts_fixtures, [dora_ict_subcontracting_rts_subject/1, dora_ict_subcontracting_rts_profile_for/2]).

subject_classifies(Subject) :-
    dora_ict_subcontracting_rts_subject(Subject),
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    decide_dora_ict_subcontracting_rts(Profile, _Verdict).

all_subjects(Subjects) :-
    findall(Subject, dora_ict_subcontracting_rts_subject(Subject), Subjects).

query_name(ict_subcontracting_duties_required).
query_name(ict_subcontracting_duties_complete).
query_name(ict_subcontracting_duties_outstanding).

single_fitting_answer(Subject, Query) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    Answers = [OnlyResult - OnlyCitations],
    citations_fit(OnlyResult, OnlyCitations).

subject_is_determinate(Subject) :-
    findall(Query, query_name(Query), Queries),
    maplist(single_fitting_answer(Subject), Queries).

fixed_citation_set(Citations) :-
    sort(Citations, Sorted),
    sort([cite(eu_reg_2025_532_art_1), cite(eu_reg_2025_532_art_2), cite(eu_reg_2025_532_art_3_1), cite(eu_reg_2025_532_art_3_2), cite(eu_reg_2025_532_art_4_1), cite(eu_reg_2025_532_art_4_2), cite(eu_reg_2025_532_art_5_1), cite(eu_reg_2025_532_art_5_2), cite(eu_reg_2025_532_art_5_4)], Sorted).

citations_fit(complete, Citations) :-
    fixed_citation_set(Citations).
citations_fit(incomplete, Citations) :-
    fixed_citation_set(Citations).
citations_fit(none_outstanding, Citations) :-
    fixed_citation_set(Citations).
citations_fit(no_critical_or_important_function_supported, [cite(eu_reg_2022_2554_art_30_5)]).
citations_fit(required([_|_]), [_|_]).
citations_fit(outstanding([_|_]), [_|_]).
citations_fit(indeterminate([_]), []).
citations_fit(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)]), []).
citations_fit(input_problems([_|_]), []).

agrees(complete, none_outstanding).
agrees(incomplete, outstanding(_)).
agrees(incomplete, indeterminate(_)).
agrees(incomplete, needs_legal_review(_, _)).
agrees(no_critical_or_important_function_supported, no_critical_or_important_function_supported).
agrees(indeterminate(_), _).
agrees(needs_legal_review(_, _), _).
agrees(input_problems(Problems), input_problems(Problems)).

subject_agrees(Subject) :-
    dora_ict_subcontracting_rts_profile_for(Subject, Profile),
    ict_subcontracting_duties_complete(Profile, CompleteResult, _),
    ict_subcontracting_duties_outstanding(Profile, OutstandingResult, _),
    agrees(CompleteResult, OutstandingResult).

test(totality_every_subject_classifies) :-
    all_subjects(Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_once_with_fitting_citations) :-
    all_subjects(Subjects),
    maplist(subject_is_determinate, Subjects).
test(complete_agrees_with_outstanding_on_every_subject) :-
    all_subjects(Subjects),
    maplist(subject_agrees, Subjects).
test(more_triggers_never_require_fewer_duties) :-
    dora_ict_subcontracting_rts_profile_for(minimal_all_performed, MinimalProfile),
    dora_ict_subcontracting_rts_profile_for(full_all_performed, FullProfile),
    ict_subcontracting_duties_required(MinimalProfile, required(MinimalDuties), _),
    ict_subcontracting_duties_required(FullProfile, required(FullDuties), _),
    subtract(MinimalDuties, FullDuties, Missing),
    Missing == [].

test(a_final_answer_without_citations_does_not_fit, fail) :-
    citations_fit(complete, []).
test(a_status_with_citations_does_not_fit, fail) :-
    citations_fit(indeterminate([supports_critical_or_important_function]), [cite(eu_reg_2025_532_art_1)]).
test(complete_and_outstanding_duties_do_not_agree, fail) :-
    agrees(complete, outstanding([periodic_risk_assessment])).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_once_with_fitting_citations, complete_agrees_with_outstanding_on_every_subject, more_triggers_never_require_fewer_duties]).
cp_test_fail_names([a_final_answer_without_citations_does_not_fit, a_status_with_citations_does_not_fit, complete_and_outstanding_duties_do_not_agree]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
