% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [decide_dora_rts_review_report_format/2, ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_complete/3, ict_risk_framework_review_report_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_subject/1, dora_rts_review_report_format_profile_for/2]).

subject_classifies(Subject) :-
    dora_rts_review_report_format_subject(Subject),
    dora_rts_review_report_format_profile_for(Subject, Profile),
    decide_dora_rts_review_report_format(Profile, _Verdict).

all_subjects(Subjects) :-
    findall(Subject, dora_rts_review_report_format_subject(Subject), Subjects).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_rts_review_report_format_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_answer_per_query) :-
    all_subjects(Subjects),
    findall(Subject, (dora_rts_review_report_format_subject(Subject), one_answer_each(Subject)), Deterministic),
    Deterministic == Subjects.
test(every_answer_has_the_contract_shape) :-
    all_subjects(Subjects),
    findall(Subject, (dora_rts_review_report_format_subject(Subject), well_formed_subject(Subject)), WellFormed),
    WellFormed == Subjects.
test(every_cited_key_is_in_the_vocabulary) :-
    findall(Key, cited_key(Key), Keys),
    sort(Keys, KeySet),
    KeySet = [_|_],
    citation_vocabulary(Vocabulary),
    maplist(in_vocabulary(Vocabulary), KeySet).
test(completeness_and_outstanding_agree_on_every_subject) :-
    all_subjects(Subjects),
    findall(Subject, (dora_rts_review_report_format_subject(Subject), queries_agree(Subject)), Agreeing),
    Agreeing == Subjects.

one_answer_each(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    findall(Result - Citations, ict_risk_framework_review_report_duties_required(Profile, Result, Citations), [_]),
    findall(Result - Citations, ict_risk_framework_review_report_duties_complete(Profile, Result, Citations), [_]),
    findall(Result - Citations, ict_risk_framework_review_report_duties_outstanding(Profile, Result, Citations), [_]).

fixed_citations_given(Citations) :-
    sort(Citations, Sorted),
    Sorted == [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)].

distinct_citations(Citations) :-
    sort(Citations, Sorted),
    length(Citations, Count),
    length(Sorted, Count).

answer_shape(complete, Citations) :-
    fixed_citations_given(Citations).
answer_shape(incomplete, Citations) :-
    fixed_citations_given(Citations).
answer_shape(none_outstanding, Citations) :-
    fixed_citations_given(Citations).
answer_shape(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
answer_shape(framework_review_report_not_requested, []).
answer_shape(required([_|_]), [_|_]).
answer_shape(outstanding([_|_]), [_|_]).
answer_shape(indeterminate([Key]), []) :-
    atom(Key).
answer_shape(needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]), []) :-
    atom(Key),
    atom(CitationKey),
    clausal_is_list(Pairs).
answer_shape(input_problems([_|_]), []).

well_formed_subject(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_required(Profile, RequiredResult, RequiredCitations),
    answer_shape(RequiredResult, RequiredCitations),
    distinct_citations(RequiredCitations),
    ict_risk_framework_review_report_duties_complete(Profile, CompleteResult, CompleteCitations),
    answer_shape(CompleteResult, CompleteCitations),
    distinct_citations(CompleteCitations),
    ict_risk_framework_review_report_duties_outstanding(Profile, OutstandingResult, OutstandingCitations),
    answer_shape(OutstandingResult, OutstandingCitations),
    distinct_citations(OutstandingCitations).

citation_vocabulary([eu_reg_2024_1774_art_27_1, eu_reg_2024_1774_art_27_2_a_i, eu_reg_2024_1774_art_27_2_a_ii, eu_reg_2024_1774_art_27_2_a_iii, eu_reg_2024_1774_art_27_2_a_iv, eu_reg_2024_1774_art_27_2_b, eu_reg_2024_1774_art_27_2_c, eu_reg_2024_1774_art_27_2, eu_reg_2024_1774_art_27_2_d, eu_reg_2024_1774_art_27_2_e, eu_reg_2024_1774_art_27_2_f, eu_reg_2024_1774_art_27_2_g, eu_reg_2024_1774_art_27_2_h_i, eu_reg_2024_1774_art_27_2_h_ii, eu_reg_2024_1774_art_27_2_h_iii, eu_reg_2024_1774_art_27_2_h_iv, eu_reg_2024_1774_art_27_2_h_v, eu_reg_2024_1774_art_27_2_h_vi, eu_reg_2024_1774_art_27_2_i, eu_reg_2024_1774_art_27_2_j, eu_reg_2024_1774_art_27_2_k_i, eu_reg_2024_1774_art_27_2_k_ii, eu_reg_2024_1774_art_27_2_k_iii, eu_reg_2024_1774_art_27_2_l_i, eu_reg_2024_1774_art_27_2_l_ii, eu_reg_2024_1774_art_27_2_l_iii, eu_reg_2024_1774_art_27_2_l_iv, eu_reg_2022_2554_art_16_1]).

query_citations(Profile, Citations) :-
    ict_risk_framework_review_report_duties_required(Profile, _, Citations).
query_citations(Profile, Citations) :-
    ict_risk_framework_review_report_duties_complete(Profile, _, Citations).
query_citations(Profile, Citations) :-
    ict_risk_framework_review_report_duties_outstanding(Profile, _, Citations).

cited_key(Key) :-
    dora_rts_review_report_format_subject(Subject),
    dora_rts_review_report_format_profile_for(Subject, Profile),
    query_citations(Profile, Citations),
    member(cite(Key), Citations).

in_vocabulary(Vocabulary, Key) :-
    member(Key, Vocabulary).

outstanding_kind(none_outstanding, final_none).
outstanding_kind(outstanding(_), final_some).
outstanding_kind(indeterminate(_), open).
outstanding_kind(needs_legal_review(_, _), open).
outstanding_kind(input_problems(_), refused).
outstanding_kind(simplified_framework_entity, gate).
outstanding_kind(framework_review_report_not_requested, request).

agrees_kind(final_none, complete).
agrees_kind(final_some, incomplete).
agrees_kind(open, _).
agrees_kind(refused, input_problems(_)).
agrees_kind(gate, simplified_framework_entity).
agrees_kind(request, framework_review_report_not_requested).

queries_agree(Subject) :-
    dora_rts_review_report_format_profile_for(Subject, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, OutstandingResult, _),
    ict_risk_framework_review_report_duties_complete(Profile, CompleteResult, _),
    outstanding_kind(OutstandingResult, Kind),
    agrees_kind(Kind, CompleteResult).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_answer_per_query, every_answer_has_the_contract_shape, every_cited_key_is_in_the_vocabulary, completeness_and_outstanding_agree_on_every_subject]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
