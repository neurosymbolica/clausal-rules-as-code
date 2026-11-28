% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_asset_management_and_cryptography_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_dora_rts_asset_management_and_cryptography, [decide_dora_rts_asset_management_and_cryptography/2, dora_rts_asset_management_and_cryptography_status_values/1, rts_asset_management_and_cryptography_duties_required/3, rts_asset_management_and_cryptography_duties_complete/3, rts_asset_management_and_cryptography_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_fixtures, [dora_rts_asset_management_and_cryptography_subject/1, dora_rts_asset_management_and_cryptography_profile_for/2]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_queries, [dora_rts_asset_management_and_cryptography_profile_keys/1, dora_rts_asset_management_and_cryptography_what_if/4]).

citation_vocabulary([eu_reg_2024_1774_art_4_1, eu_reg_2024_1774_art_4_2, eu_reg_2024_1774_art_5_1, eu_reg_2024_1774_art_5_2, eu_reg_2024_1774_art_6_1, eu_reg_2024_1774_art_6_2, eu_reg_2024_1774_art_6_3, eu_reg_2024_1774_art_6_4, eu_reg_2024_1774_art_6_5, eu_reg_2024_1774_art_7_1, eu_reg_2024_1774_art_7_2, eu_reg_2024_1774_art_7_3, eu_reg_2024_1774_art_7_4, eu_reg_2024_1774_art_7_5, eu_reg_2024_1774_art_4_2_a, eu_reg_2024_1774_art_4_2_b, eu_reg_2024_1774_art_4_2_c, eu_reg_2024_1774_art_6_2_a, eu_reg_2024_1774_art_6_2_b, eu_reg_2024_1774_art_6_2_c, eu_reg_2024_1774_art_6_2_d, eu_reg_2022_2554_art_16_1]).

query_answer(required, Profile, Result, Citations) :-
    rts_asset_management_and_cryptography_duties_required(Profile, Result, Citations).
query_answer(complete, Profile, Result, Citations) :-
    rts_asset_management_and_cryptography_duties_complete(Profile, Result, Citations).
query_answer(outstanding, Profile, Result, Citations) :-
    rts_asset_management_and_cryptography_duties_outstanding(Profile, Result, Citations).

all_subjects(Subjects) :-
    findall(Subject, dora_rts_asset_management_and_cryptography_subject(Subject), Subjects).

subject_classifies(Subject) :-
    dora_rts_asset_management_and_cryptography_subject(Subject),
    dora_rts_asset_management_and_cryptography_profile_for(Subject, Profile),
    decide_dora_rts_asset_management_and_cryptography(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    all_subjects(Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_exactly_once) :-
    all_subjects(Subjects),
    maplist(subject_answers_once, Subjects).
test(every_complete_answer_is_in_the_status_vocabulary) :-
    all_subjects(Subjects),
    maplist(subject_status_in_vocabulary, Subjects).
test(citations_follow_the_result_kind_and_the_vocabulary) :-
    all_subjects(Subjects),
    maplist(subject_citations_well_formed, Subjects).
test(any_duty_judged_not_performed_is_incomplete_for_a_non_microenterprise) :-
    duty_keys(DutyKeys),
    length(DutyKeys, 24),
    maplist(duty_key_false_makes_incomplete, DutyKeys).
test(any_duty_judged_unsure_is_referred_citing_its_own_provision) :-
    duty_keys(DutyKeys),
    maplist(duty_key_unsure_is_referred, DutyKeys).
test(the_gate_decides_whatever_the_duties_are) :-
    dora_rts_asset_management_and_cryptography_profile_for(not_article_16_1_entity_all_false, Profile),
    dora_rts_asset_management_and_cryptography_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).

query_answers_once(Profile, QueryName) :-
    findall(Result - Citations, query_answer(QueryName, Profile, Result, Citations), [_]).

subject_answers_once(Subject) :-
    dora_rts_asset_management_and_cryptography_profile_for(Subject, Profile),
    maplist(query_answers_once(Profile), [required, complete, outstanding]).

subject_status_in_vocabulary(Subject) :-
    dora_rts_asset_management_and_cryptography_profile_for(Subject, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, Result, _),
    functor(Result, Name, _),
    dora_rts_asset_management_and_cryptography_status_values(StatusValues),
    memberd_t(Name, StatusValues, true).

citation_in_vocabulary(cite(Key)) :-
    citation_vocabulary(Keys),
    memberd_t(Key, Keys, true).

result_kind(complete, fixed).
result_kind(incomplete, fixed).
result_kind(none_outstanding, fixed).
result_kind(required(_), fixed).
result_kind(simplified_framework_entity, gate).
result_kind(outstanding(_), own).
result_kind(indeterminate(_), status).
result_kind(needs_legal_review(_, _), status).
result_kind(input_problems(_), status).

kind_citations(fixed, Citations) :-
    length(Citations, 14),
    sort(Citations, Distinct),
    length(Distinct, 14).
kind_citations(gate, [cite(eu_reg_2022_2554_art_16_1)]).
kind_citations(own, [_|_]).
kind_citations(status, []).

query_citations_well_formed(Profile, QueryName) :-
    query_answer(QueryName, Profile, Result, Citations),
    result_kind(Result, Kind),
    kind_citations(Kind, Citations),
    maplist(citation_in_vocabulary, Citations).

subject_citations_well_formed(Subject) :-
    dora_rts_asset_management_and_cryptography_profile_for(Subject, Profile),
    maplist(query_citations_well_formed(Profile), [required, complete, outstanding]).

duty_keys(DutyKeys) :-
    dora_rts_asset_management_and_cryptography_profile_keys([_Gate, _Trigger|DutyKeys]).

duty_key_false_makes_incomplete(Key) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile),
    dora_rts_asset_management_and_cryptography_what_if(Profile, Key, false, incomplete).

duty_key_unsure_is_referred(Key) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile),
    dora_rts_asset_management_and_cryptography_what_if(Profile, Key, unsure, needs_legal_review(open_textured(Named, cite(CitationKey)), [inputs_relied_on(_Pairs)])),
    Named == Key,
    citation_in_vocabulary(cite(CitationKey)).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_exactly_once, every_complete_answer_is_in_the_status_vocabulary, citations_follow_the_result_kind_and_the_vocabulary, any_duty_judged_not_performed_is_incomplete_for_a_non_microenterprise, any_duty_judged_unsure_is_referred_citing_its_own_provision, the_gate_decides_whatever_the_duties_are]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
