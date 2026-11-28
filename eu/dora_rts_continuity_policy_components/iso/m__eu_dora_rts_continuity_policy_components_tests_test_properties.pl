% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_continuity_policy_components_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_continuity_policy_components_dora_rts_continuity_policy_components, [rts_continuity_policy_components_duties_required/3, rts_continuity_policy_components_duties_complete/3, rts_continuity_policy_components_duties_outstanding/3, decide_dora_rts_continuity_policy_components/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_citations, [citation/2]).
:- use_module(m__eu_dora_rts_continuity_policy_components_queries, [dora_rts_continuity_policy_components_what_if/4]).
:- use_module(m__eu_dora_rts_continuity_policy_components_fixtures, [dora_rts_continuity_policy_components_subject/1, dora_rts_continuity_policy_components_profile_for/2]).

all_subjects(Subjects) :-
    findall(Subject, dora_rts_continuity_policy_components_subject(Subject), Subjects).

subject_classifies(Subject) :-
    dora_rts_continuity_policy_components_subject(Subject),
    dora_rts_continuity_policy_components_profile_for(Subject, Profile),
    decide_dora_rts_continuity_policy_components(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    all_subjects(Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_answers_each_query_once) :-
    all_subjects(Subjects),
    maplist(subject_answers_each_query_once, Subjects).
test(citations_are_recorded_written_once_and_empty_for_every_status) :-
    all_subjects(Subjects),
    maplist(subject_citations_well_formed, Subjects).
test(the_gate_true_defeats_every_duty_on_every_well_formed_subject) :-
    maplist(gate_defeats, [credit_institution_all_duties_performed, credit_institution_crisis_plans_not_in_place, credit_institution_objectives_unsure, central_counterparty_end_of_day_not_completed, central_securities_depository_recovery_time_objective_unsure, trading_venue_data_loss_not_close_to_zero, always_duty_absent_type_absent, type_absent_with_trading_venue_key_false, third_party_service_provider_all_duties_performed]).
test(complete_agrees_with_none_outstanding) :-
    maplist(complete_agrees, [credit_institution_all_duties_performed, central_counterparty_all_duties_performed, central_securities_depository_all_duties_performed, trading_venue_all_duties_performed, third_party_service_provider_all_duties_performed]).
test(incomplete_agrees_with_an_outstanding_list) :-
    maplist(incomplete_agrees, [credit_institution_crisis_plans_not_in_place, central_counterparty_end_of_day_not_completed, trading_venue_data_loss_not_close_to_zero]).

subject_answers_each_query_once(Subject) :-
    dora_rts_continuity_policy_components_profile_for(Subject, Profile),
    findall(Result - Citations, rts_continuity_policy_components_duties_required(Profile, Result, Citations), [_]),
    findall(Result - Citations, rts_continuity_policy_components_duties_complete(Profile, Result, Citations), [_]),
    findall(Result - Citations, rts_continuity_policy_components_duties_outstanding(Profile, Result, Citations), [_]).

recorded_cite(cite(CitationKey)) :-
    citation(CitationKey, _).

citation_shape(indeterminate([_]), []).
citation_shape(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)|_]), []).
citation_shape(input_problems([_|_]), []).
citation_shape(simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
citation_shape(complete, [_|_]).
citation_shape(incomplete, [_|_]).
citation_shape(none_outstanding, [_|_]).
citation_shape(required([_|_]), [_|_]).
citation_shape(outstanding([_|_]), [_|_]).

subject_citations_well_formed(Subject) :-
    dora_rts_continuity_policy_components_profile_for(Subject, Profile),
    rts_continuity_policy_components_duties_required(Profile, RequiredResult, RequiredCitations),
    rts_continuity_policy_components_duties_complete(Profile, CompleteResult, CompleteCitations),
    rts_continuity_policy_components_duties_outstanding(Profile, OutstandingResult, OutstandingCitations),
    citation_shape(RequiredResult, RequiredCitations),
    citation_shape(CompleteResult, CompleteCitations),
    citation_shape(OutstandingResult, OutstandingCitations),
    maplist(recorded_cite, RequiredCitations),
    maplist(recorded_cite, CompleteCitations),
    maplist(recorded_cite, OutstandingCitations),
    sort(RequiredCitations, RequiredSet),
    length(RequiredCitations, RequiredCount),
    length(RequiredSet, RequiredCount),
    sort(OutstandingCitations, OutstandingSet),
    length(OutstandingCitations, OutstandingCount),
    length(OutstandingSet, OutstandingCount).

gate_defeats(Subject) :-
    dora_rts_continuity_policy_components_profile_for(Subject, Profile),
    dora_rts_continuity_policy_components_what_if(Profile, financial_entity_is_article_16_1_entity, true, simplified_framework_entity).

complete_agrees(Subject) :-
    dora_rts_continuity_policy_components_profile_for(Subject, Profile),
    rts_continuity_policy_components_duties_complete(Profile, complete, _),
    rts_continuity_policy_components_duties_outstanding(Profile, none_outstanding, _).

incomplete_agrees(Subject) :-
    dora_rts_continuity_policy_components_profile_for(Subject, Profile),
    rts_continuity_policy_components_duties_complete(Profile, incomplete, _),
    rts_continuity_policy_components_duties_outstanding(Profile, outstanding([_|_]), _).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_answers_each_query_once, citations_are_recorded_written_once_and_empty_for_every_status, the_gate_true_defeats_every_duty_on_every_well_formed_subject, complete_agrees_with_none_outstanding, incomplete_agrees_with_an_outstanding_list]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
