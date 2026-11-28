% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_projects_and_development_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_projects_and_development_dora_rts_projects_and_development, [ict_project_and_systems_development_duties_required/3, ict_project_and_systems_development_duties_complete/3, ict_project_and_systems_development_duties_outstanding/3, decide_dora_rts_projects_and_development/2]).
:- use_module(m__eu_dora_rts_projects_and_development_kernel, [dora_rts_projects_and_development_input_problems/2]).
:- use_module(m__eu_dora_rts_projects_and_development_queries, [dora_rts_projects_and_development_profile_keys/1, dora_rts_projects_and_development_what_if/4]).
:- use_module(m__eu_dora_rts_projects_and_development_fixtures, [dora_rts_projects_and_development_subject/1, dora_rts_projects_and_development_profile_for/2]).

subject_profile(Subject, Profile) :-
    dora_rts_projects_and_development_subject(Subject),
    dora_rts_projects_and_development_profile_for(Subject, Profile).

subject_classifies(Subject) :-
    subject_profile(Subject, Profile),
    decide_dora_rts_projects_and_development(Profile, _Verdict).

query_name(required).
query_name(complete).
query_name(outstanding).

query_answers(required, Profile, Answers) :-
    findall(Result - Citations, ict_project_and_systems_development_duties_required(Profile, Result, Citations), Answers).
query_answers(complete, Profile, Answers) :-
    findall(Result - Citations, ict_project_and_systems_development_duties_complete(Profile, Result, Citations), Answers).
query_answers(outstanding, Profile, Answers) :-
    findall(Result - Citations, ict_project_and_systems_development_duties_outstanding(Profile, Result, Citations), Answers).

subject_answer(Result, Citations) :-
    subject_profile(_, Profile),
    query_name(Query),
    query_answers(Query, Profile, Answers),
    member(Result - Citations, Answers).

status_result(indeterminate(_)).
status_result(needs_legal_review(_, _)).
status_result(input_problems(_)).

final_result(complete).
final_result(incomplete).
final_result(none_outstanding).
final_result(simplified_framework_entity).
final_result(required(_)).
final_result(outstanding(_)).

non_empty([_|_]).

vocabulary_key(eu_reg_2024_1774_art_15_1).
vocabulary_key(eu_reg_2024_1774_art_15_2).
vocabulary_key(eu_reg_2024_1774_art_15_3).
vocabulary_key(eu_reg_2024_1774_art_15_4).
vocabulary_key(eu_reg_2024_1774_art_15_5).
vocabulary_key(eu_reg_2024_1774_art_16_1).
vocabulary_key(eu_reg_2024_1774_art_16_2).
vocabulary_key(eu_reg_2024_1774_art_16_3).
vocabulary_key(eu_reg_2024_1774_art_16_4).
vocabulary_key(eu_reg_2024_1774_art_16_5).
vocabulary_key(eu_reg_2024_1774_art_16_6).
vocabulary_key(eu_reg_2024_1774_art_16_7).
vocabulary_key(eu_reg_2024_1774_art_16_8).
vocabulary_key(eu_reg_2024_1774_art_16_9).
vocabulary_key(eu_reg_2024_1774_art_15_3_a).
vocabulary_key(eu_reg_2024_1774_art_15_3_b).
vocabulary_key(eu_reg_2024_1774_art_15_3_c).
vocabulary_key(eu_reg_2024_1774_art_15_3_d).
vocabulary_key(eu_reg_2024_1774_art_15_3_e).
vocabulary_key(eu_reg_2024_1774_art_15_3_f).
vocabulary_key(eu_reg_2024_1774_art_15_3_g).
vocabulary_key(eu_reg_2024_1774_art_15_5_a).
vocabulary_key(eu_reg_2024_1774_art_15_5_b).
vocabulary_key(eu_reg_2024_1774_art_16_1_a).
vocabulary_key(eu_reg_2024_1774_art_16_1_b_i).
vocabulary_key(eu_reg_2024_1774_art_16_1_b_ii).
vocabulary_key(eu_reg_2024_1774_art_16_1_c).
vocabulary_key(eu_reg_2024_1774_art_16_3_a).
vocabulary_key(eu_reg_2024_1774_art_16_3_b).
vocabulary_key(eu_reg_2024_1774_art_16_3_c).
vocabulary_key(eu_reg_2024_1774_art_16_5_a).
vocabulary_key(eu_reg_2024_1774_art_16_5_b).
vocabulary_key(eu_reg_2022_2554_art_16_1).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_rts_projects_and_development_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_yields_exactly_one_answer_per_subject) :-
    findall(Count, (subject_profile(_, Profile), query_name(Query), query_answers(Query, Profile, Answers), length(Answers, Count)), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(determinism_the_input_check_yields_exactly_one_answer_per_subject) :-
    findall(Count, (subject_profile(_, Profile), findall(Problems, dora_rts_projects_and_development_input_problems(Profile, Problems), AllProblems), length(AllProblems, Count)), Counts),
    Counts = [_|_],
    sort(Counts, [1]).
test(every_status_answer_cites_nothing) :-
    findall(Citations, (subject_answer(Result, Citations), status_result(Result)), CitationLists),
    CitationLists = [_|_],
    sort(CitationLists, [[]]).
test(every_final_answer_cites_something) :-
    findall(Citations, (subject_answer(Result, Citations), final_result(Result)), CitationLists),
    CitationLists = [_|_],
    maplist(non_empty, CitationLists).
test(every_cited_key_is_a_vocabulary_key) :-
    findall(Key, (subject_answer(_, Citations), member(cite(Key), Citations)), Keys),
    sort(Keys, KeySet),
    KeySet = [_|_],
    maplist(vocabulary_key, KeySet).
test(every_citation_list_names_each_key_once) :-
    findall(Citations, subject_answer(_, Citations), CitationLists),
    maplist(sort_keeps_length, CitationLists).
test(the_gate_true_defeats_every_duty_for_every_well_formed_subject) :-
    findall(Result, (subject_profile(_, Profile), dora_rts_projects_and_development_what_if(Profile, financial_entity_is_article_16_1_entity, true, Result)), Results),
    findall(Result, (member(Result, Results), status_result(Result)), StatusResults),
    findall(Result, (member(Result, Results), final_result(Result)), FinalResults),
    sort(FinalResults, [simplified_framework_entity]),
    sort(StatusResults, [input_problems([duplicate_key(dora_entity_type)]), input_problems([unknown_key(colour)])]).
test(each_always_applying_duty_false_makes_the_baseline_incomplete) :-
    dora_rts_projects_and_development_profile_for(complete_credit_institution, Profile),
    dora_rts_projects_and_development_profile_keys([_, _, _|DutyKeys]),
    findall(Result, (member(Key, DutyKeys), dora_rts_projects_and_development_what_if(Profile, Key, false, Result)), Results),
    length(Results, 33),
    findall(incomplete, member(incomplete, Results), Incompletes),
    length(Incompletes, 30),
    findall(complete, member(complete, Results), Completes),
    length(Completes, 3).

sort_keeps_length(Citations) :-
    sort(Citations, Sorted),
    length(Citations, Length),
    length(Sorted, Length).

cp_test_names([totality_every_subject_classifies, determinism_every_query_yields_exactly_one_answer_per_subject, determinism_the_input_check_yields_exactly_one_answer_per_subject, every_status_answer_cites_nothing, every_final_answer_cites_something, every_cited_key_is_a_vocabulary_key, every_citation_list_names_each_key_once, the_gate_true_defeats_every_duty_for_every_well_formed_subject, each_always_applying_duty_false_makes_the_baseline_incomplete]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
