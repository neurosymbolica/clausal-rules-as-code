% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_policies_and_risk_management_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_policies_and_risk_management_dora_rts_policies_and_risk_management, [decide_dora_rts_policies_and_risk_management/2, rts_policies_and_risk_management_duties_required/3, rts_policies_and_risk_management_duties_complete/3, rts_policies_and_risk_management_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_fixtures, [dora_rts_policies_and_risk_management_subject/1, dora_rts_policies_and_risk_management_profile_for/2]).

subject_classifies(Subject) :-
    dora_rts_policies_and_risk_management_subject(Subject),
    dora_rts_policies_and_risk_management_profile_for(Subject, Profile),
    decide_dora_rts_policies_and_risk_management(Profile, _Verdict).

query_name(required).
query_name(complete).
query_name(outstanding).

query_answer(required, Profile, Result, Citations) :-
    rts_policies_and_risk_management_duties_required(Profile, Result, Citations).
query_answer(complete, Profile, Result, Citations) :-
    rts_policies_and_risk_management_duties_complete(Profile, Result, Citations).
query_answer(outstanding, Profile, Result, Citations) :-
    rts_policies_and_risk_management_duties_outstanding(Profile, Result, Citations).

subject_query(Subject - QueryName) :-
    dora_rts_policies_and_risk_management_subject(Subject),
    query_name(QueryName).

subject_answer(Subject, QueryName, Result, Citations) :-
    dora_rts_policies_and_risk_management_profile_for(Subject, Profile),
    query_answer(QueryName, Profile, Result, Citations).

result_kind(complete, final).
result_kind(incomplete, final).
result_kind(none_outstanding, final).
result_kind(simplified_framework_entity, final).
result_kind(required(_), final).
result_kind(outstanding(_), final).
result_kind(indeterminate(_), status).
result_kind(needs_legal_review(_, _), status).
result_kind(input_problems(_), status).

citation_shape(final, [_|_]).
citation_shape(status, []).

allowed_citation_keys([eu_reg_2024_1774_art_1, eu_reg_2024_1774_art_2_1, eu_reg_2024_1774_art_2_2, eu_reg_2024_1774_art_3, eu_reg_2024_1774_art_2_1_a, eu_reg_2024_1774_art_2_1_b, eu_reg_2024_1774_art_2_1_c, eu_reg_2024_1774_art_2_1_d, eu_reg_2024_1774_art_2_2_a, eu_reg_2024_1774_art_2_2_b, eu_reg_2024_1774_art_2_2_c, eu_reg_2024_1774_art_2_2_d, eu_reg_2024_1774_art_2_2_e, eu_reg_2024_1774_art_2_2_f, eu_reg_2024_1774_art_2_2_g, eu_reg_2024_1774_art_2_2_h, eu_reg_2024_1774_art_2_2_i, eu_reg_2024_1774_art_2_2_j, eu_reg_2024_1774_art_2_2_k, eu_reg_2024_1774_art_3_a, eu_reg_2024_1774_art_3_b, eu_reg_2024_1774_art_3_c, eu_reg_2024_1774_art_3_d, eu_reg_2024_1774_art_3_e, eu_reg_2024_1774_art_3_f, eu_reg_2024_1774_art_3_a_run2, eu_reg_2024_1774_art_3_b_run2, eu_reg_2024_1774_art_3_c_run2, eu_reg_2022_2554_art_16_1]).

citation_allowed(cite(CitationKey)) :-
    allowed_citation_keys(AllowedKeys),
    member(CitationKey, AllowedKeys).

answers_once(Subject - QueryName) :-
    subject_query(Subject - QueryName),
    findall(Result - Citations, subject_answer(Subject, QueryName, Result, Citations), Answers),
    length(Answers, 1).

well_shaped(Subject - QueryName) :-
    subject_query(Subject - QueryName),
    subject_answer(Subject, QueryName, Result, Citations),
    result_kind(Result, Kind),
    citation_shape(Kind, Citations).

cites_vocabulary(Subject - QueryName) :-
    subject_query(Subject - QueryName),
    subject_answer(Subject, QueryName, _Result, Citations),
    maplist(citation_allowed, Citations),
    sort(Citations, CitationSet),
    length(Citations, CitationCount),
    length(CitationSet, CitationCount).

all_subject_queries(PairSet) :-
    findall(Pair, subject_query(Pair), Pairs),
    sort(Pairs, PairSet).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_rts_policies_and_risk_management_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_each_subject_once) :-
    all_subject_queries(PairSet),
    findall(Pair, answers_once(Pair), OncePairs),
    sort(OncePairs, PairSet).
test(final_answers_cite_and_statuses_carry_no_citation) :-
    all_subject_queries(PairSet),
    findall(Pair, well_shaped(Pair), ShapedPairs),
    sort(ShapedPairs, PairSet).
test(citations_come_from_the_vocabulary_each_once) :-
    all_subject_queries(PairSet),
    findall(Pair, cites_vocabulary(Pair), CitingPairs),
    sort(CitingPairs, PairSet).
test(complete_and_outstanding_agree_on_settled_profiles) :-
    findall(Subject, (member(Subject, [all_performed, one_failing_network_security, second_paragraph_failing]), settled_agreement(Subject)), Agreeing),
    Agreeing == [all_performed, one_failing_network_security, second_paragraph_failing].
test(the_gate_true_decides_every_query) :-
    findall(Subject, (member(Subject, [article_16_1_entity, gate_true_with_failing_duty]), gate_decides_alone(Subject)), Decided),
    Decided == [article_16_1_entity, gate_true_with_failing_duty].

consistent_answers(complete, none_outstanding).
consistent_answers(incomplete, outstanding(_)).

settled_agreement(Subject) :-
    dora_rts_policies_and_risk_management_profile_for(Subject, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, CompleteResult, _CompleteCitations),
    rts_policies_and_risk_management_duties_outstanding(Profile, OutstandingResult, _OutstandingCitations),
    consistent_answers(CompleteResult, OutstandingResult).

gate_decides_alone(Subject) :-
    dora_rts_policies_and_risk_management_profile_for(Subject, Profile),
    rts_policies_and_risk_management_duties_required(Profile, simplified_framework_entity, _RequiredCitations),
    rts_policies_and_risk_management_duties_complete(Profile, simplified_framework_entity, _CompleteCitations),
    rts_policies_and_risk_management_duties_outstanding(Profile, simplified_framework_entity, _OutstandingCitations).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_each_subject_once, final_answers_cite_and_statuses_carry_no_citation, citations_come_from_the_vocabulary_each_once, complete_and_outstanding_agree_on_settled_profiles, the_gate_true_decides_every_query]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
