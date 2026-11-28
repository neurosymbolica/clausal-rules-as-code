% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_eprivacy_scope_confidentiality_restrictions_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [include/3]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_eprivacy_scope_confidentiality_restrictions, [services_concerned_status/3, communication_confidentiality_status/3, article_15_1_restriction_status/3, decide_eprivacy_scope_confidentiality_restrictions/2]).
:- use_module(m__eu_eprivacy_scope_confidentiality_restrictions_fixtures, [eprivacy_scope_confidentiality_restrictions_subject/1, eprivacy_scope_confidentiality_restrictions_profile_for/2]).

query_name(services_concerned_status).
query_name(communication_confidentiality_status).
query_name(article_15_1_restriction_status).

subject_classifies(Subject) :-
    eprivacy_scope_confidentiality_restrictions_subject(Subject),
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    decide_eprivacy_scope_confidentiality_restrictions(Profile, _Verdict).

answer_count(QueryName, Subject, Count) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    findall(Result - Citations, call(QueryName, Profile, Result, Citations), Answers),
    length(Answers, Count).

subject_answer(Result, Citations) :-
    eprivacy_scope_confidentiality_restrictions_subject(Subject),
    eprivacy_scope_confidentiality_restrictions_profile_for(Subject, Profile),
    query_name(QueryName),
    call(QueryName, Profile, Result, Citations).

answer_shape(in_scope, [cite(eu_dir_2002_58_art_3)]).
answer_shape(out_of_scope, [cite(eu_dir_2002_58_art_3)]).
answer_shape(not_applicable, [cite(eu_dir_2002_58_art_5_1)]).
answer_shape(prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
answer_shape(not_prohibited, [cite(eu_dir_2002_58_art_5_1), cite(eu_dir_2002_58_art_5_2), cite(eu_dir_2002_58_art_15_1)]).
answer_shape(restriction_within_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
answer_shape(restriction_outside_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
answer_shape(indeterminate([_MissingKey]), []).
answer_shape(needs_legal_review(open_textured(_Judgement, cite(_Citation)), [inputs_relied_on(_Pairs)]), []).
answer_shape(input_problems([_Problem|_Problems]), []).

test(totality_every_subject_classifies) :-
    findall(Subject, eprivacy_scope_confidentiality_restrictions_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_one_answer_per_query) :-
    findall(Subject, eprivacy_scope_confidentiality_restrictions_subject(Subject), Subjects),
    length(Subjects, SubjectCount),
    findall(Subject - QueryName, (eprivacy_scope_confidentiality_restrictions_subject(Subject), query_name(QueryName), answer_count(QueryName, Subject, 1)), SingleAnswers),
    length(SingleAnswers, SingleCount),
    SingleCount =:= SubjectCount * 3.
test(every_answer_has_its_fixed_citations) :-
    findall(Result - Citations, subject_answer(Result, Citations), Answers),
    findall(Result - Citations, (member(Result - Citations, Answers), answer_shape(Result, Citations)), Shaped),
    length(Answers, Total),
    length(Shaped, Total).
test(every_fixture_answer_is_ground) :-
    findall(Result - Citations, subject_answer(Result, Citations), Answers),
    include(ground, Answers, GroundAnswers),
    length(Answers, Total),
    length(GroundAnswers, Total).
test(services_ignores_keys_of_other_queries) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(services_in_scope, Profile),
    append(Profile, [attribute(restricted_provision, other_provision), attribute(confidentiality_communication_over_public_network_and_service, false)], Extended),
    services_concerned_status(Extended, in_scope, [cite(eu_dir_2002_58_art_3)]).
test(confidentiality_ignores_keys_of_other_queries) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(confidentiality_listening_prohibited, Profile),
    append(Profile, [attribute(scope_network_in_the_community, false), attribute(restriction_by_legislative_measure, false)], Extended),
    communication_confidentiality_status(Extended, prohibited, _Citations).
test(restriction_ignores_keys_of_other_queries) :-
    eprivacy_scope_confidentiality_restrictions_profile_for(restriction_within, Profile),
    append(Profile, [attribute(confidentiality_act_by_user_concerned, true), attribute(scope_processing_of_personal_data, false)], Extended),
    article_15_1_restriction_status(Extended, restriction_within_article_15_1, _Citations).
test(settled_value_decides_despite_absent_keys) :-
    article_15_1_restriction_status([attribute(restriction_by_legislative_measure, false)], restriction_outside_article_15_1, [cite(eu_dir_2002_58_art_15_1)]).
test(settled_value_decides_despite_unsure_judgement) :-
    communication_confidentiality_status([attribute(confidentiality_communication_over_public_network_and_service, true), attribute(confidentiality_act_by_user_concerned, unsure), attribute(confidentiality_consent_of_all_users_concerned, true)], not_prohibited, _Citations).
test(unsure_settled_by_another_false_condition) :-
    services_concerned_status([attribute(scope_processing_of_personal_data, unsure), attribute(scope_in_public_communications_network, false)], out_of_scope, [cite(eu_dir_2002_58_art_3)]).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_one_answer_per_query, every_answer_has_its_fixed_citations, every_fixture_answer_is_ground, services_ignores_keys_of_other_queries, confidentiality_ignores_keys_of_other_queries, restriction_ignores_keys_of_other_queries, settled_value_decides_despite_absent_keys, settled_value_decides_despite_unsure_judgement, unsure_settled_by_another_false_condition]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
