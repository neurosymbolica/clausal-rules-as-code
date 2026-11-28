% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_rts_review_report_format_kernel, [dora_rts_review_report_format_input_problems/2]).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_complete/3, ict_risk_framework_review_report_duties_outstanding/3, decide_dora_rts_review_report_format/2]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_subject/1, dora_rts_review_report_format_profile_for/2]).

all_subjects(SubjectSet) :-
    findall(Subject, dora_rts_review_report_format_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    dora_rts_review_report_format_subject(Subject),
    dora_rts_review_report_format_profile_for(Subject, Profile),
    decide_dora_rts_review_report_format(Profile, _Verdict).

one_required_answer(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_required(Profile, Result, Citations), [_]).

one_complete_answer(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_complete(Profile, Result, Citations), [_]).

one_outstanding_answer(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations), [_]).

one_input_check_answer(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    findall(Problems, dora_rts_review_report_format_input_problems(Profile, Problems), [_]).

citations_fit(indeterminate([_]), []).
citations_fit(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)]), []).
citations_fit(input_problems([_|_]), []).
citations_fit(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
citations_fit(framework_review_report_not_requested, []).
citations_fit(complete, Citations) :-
    clausal_msort(Citations, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).
citations_fit(incomplete, Citations) :-
    clausal_msort(Citations, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).

complete_citations_fit(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, Result, Citations),
    citations_fit(Result, Citations).

outstanding_within_required(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, OutstandingResult, _),
    ict_risk_framework_review_report_duties_required(Profile, RequiredResult, _),
    outstanding_fits(OutstandingResult, RequiredResult).

outstanding_fits(outstanding(Duties), required(RequiredDuties)) :-
    maplist(duty_among(RequiredDuties), Duties).
outstanding_fits(none_outstanding, required(_)).
outstanding_fits(indeterminate(_), _).
outstanding_fits(needs_legal_review(_, _), _).
outstanding_fits(input_problems(_), _).
outstanding_fits(simplified_framework_entity, simplified_framework_entity).
outstanding_fits(framework_review_report_not_requested, framework_review_report_not_requested).

duty_among(RequiredDuties, Duty) :-
    member(Duty, RequiredDuties).

completeness_agrees(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, CompleteResult, _),
    ict_risk_framework_review_report_duties_outstanding(Profile, OutstandingResult, _),
    agreeing(CompleteResult, OutstandingResult).

agreeing(complete, none_outstanding).
agreeing(incomplete, outstanding([_|_])).
agreeing(simplified_framework_entity, simplified_framework_entity).
agreeing(framework_review_report_not_requested, framework_review_report_not_requested).
agreeing(indeterminate([_]), indeterminate([_])).
agreeing(needs_legal_review(Reason, _), needs_legal_review(Reason, _)).
agreeing(input_problems(Problems), input_problems(Problems)).

test(totality_every_subject_classifies) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_required_query) :-
    all_subjects(SubjectSet),
    maplist(one_required_answer, SubjectSet).
test(determinism_complete_query) :-
    all_subjects(SubjectSet),
    maplist(one_complete_answer, SubjectSet).
test(determinism_outstanding_query) :-
    all_subjects(SubjectSet),
    maplist(one_outstanding_answer, SubjectSet).
test(determinism_input_check) :-
    all_subjects(SubjectSet),
    maplist(one_input_check_answer, SubjectSet).
test(citations_are_fixed_for_each_result_form) :-
    all_subjects(SubjectSet),
    maplist(complete_citations_fit, SubjectSet).
test(outstanding_duties_are_required_duties) :-
    all_subjects(SubjectSet),
    maplist(outstanding_within_required, SubjectSet).
test(completeness_agrees_with_the_outstanding_list) :-
    all_subjects(SubjectSet),
    maplist(completeness_agrees, SubjectSet).

test(the_agreement_property_rejects_a_mismatch, fail) :-
    agreeing(complete, outstanding([report_states_conclusions])).
test(the_citation_property_rejects_an_empty_citation_list, fail) :-
    citations_fit(complete, []).

cp_test_names([totality_every_subject_classifies, determinism_required_query, determinism_complete_query, determinism_outstanding_query, determinism_input_check, citations_are_fixed_for_each_result_form, outstanding_duties_are_required_duties, completeness_agrees_with_the_outstanding_list]).
cp_test_fail_names([the_agreement_property_rejects_a_mismatch, the_citation_property_rejects_an_empty_citation_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
