% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_scope_entity_class_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_scope_entity_class_nis2_scope_entity_class, [decide_nis2_scope_entity_class/2, size_class/3, scope_decision/3, entity_class/3, nis2_scope_entity_class_checklist/2]).
:- use_module(m__eu_nis2_scope_entity_class_fixtures, [nis2_scope_entity_class_subject/1, nis2_scope_entity_class_profile_for/2]).
:- use_module(formalize_lib, [not_member/2]).

subject_classifies(Subject) :-
    nis2_scope_entity_class_subject(Subject),
    nis2_scope_entity_class_profile_for(Subject, Profile),
    decide_nis2_scope_entity_class(Profile, _Verdict).

subject_profile(Subject, Profile) :-
    nis2_scope_entity_class_subject(Subject),
    nis2_scope_entity_class_profile_for(Subject, Profile).

answer_of(Profile, Answer, Citations) :-
    size_class(Profile, Answer, Citations).
answer_of(Profile, Answer, Citations) :-
    scope_decision(Profile, Answer, Citations).
answer_of(Profile, Answer, Citations) :-
    entity_class(Profile, Answer, Citations).

one_answer_each(Subject) :-
    nis2_scope_entity_class_profile_for(Subject, Profile),
    findall(Size, size_class(Profile, Size, _), [_]),
    findall(Result, scope_decision(Profile, Result, _), [_]),
    findall(Class, entity_class(Profile, Class, _), [_]),
    findall(Items, nis2_scope_entity_class_checklist(Profile, Items), [_]).

class_citation_vocabulary([eu_dir_2022_2555_art_2_1, eu_dir_2022_2555_art_2_2, eu_dir_2022_2555_art_2_2_a_i, eu_dir_2022_2555_art_2_2_a_ii, eu_dir_2022_2555_art_2_2_a_iii, eu_dir_2022_2555_art_2_2_b, eu_dir_2022_2555_art_2_2_c, eu_dir_2022_2555_art_2_2_d, eu_dir_2022_2555_art_2_2_e, eu_dir_2022_2555_art_2_2_f_i, eu_dir_2022_2555_art_2_2_f_ii, eu_dir_2022_2555_art_2_3, eu_dir_2022_2555_art_2_4, eu_dir_2022_2555_art_2_7, eu_dir_2022_2555_art_2_9, eu_dir_2022_2555_art_2_10, eu_dir_2022_2555_art_3_1_a, eu_dir_2022_2555_art_3_1_b, eu_dir_2022_2555_art_3_1_c, eu_dir_2022_2555_art_3_1_d, eu_dir_2022_2555_art_3_1_e, eu_dir_2022_2555_art_3_1_f, eu_dir_2022_2555_art_3_1_g, eu_dir_2022_2555_art_3_2]).

test(totality_every_subject_classifies) :-
    findall(Subject, nis2_scope_entity_class_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_gives_exactly_one_answer_per_subject) :-
    findall(Subject, nis2_scope_entity_class_subject(Subject), Subjects),
    Subjects = [_|_],
    maplist(one_answer_each, Subjects).
test(a_classified_entity_is_in_scope) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    entity_class(Profile, essential_entity, _),
    scope_decision(Profile, in_scope, _).
test(an_entity_out_of_scope_has_no_class) :-
    nis2_scope_entity_class_profile_for(baseline_micro_entity_outside_the_annexes, Profile),
    entity_class(Profile, out_of_scope, _),
    scope_decision(Profile, out_of_scope, _).
test(the_answers_cite_vocabulary_keys) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    entity_class(Profile, essential_entity, [cite(Key)]),
    class_citation_vocabulary(Vocabulary),
    member(Key, Vocabulary).
test(a_final_answer_carries_a_citation) :-
    nis2_scope_entity_class_profile_for(regional_administration_entity, Profile),
    entity_class(Profile, important_entity, [_|_]).
test(a_status_compound_carries_no_citation) :-
    nis2_scope_entity_class_profile_for(missing_critical_entity_key, Profile),
    scope_decision(Profile, indeterminate([_]), []).
test(an_important_entity_cites_article_3_2) :-
    nis2_scope_entity_class_profile_for(sole_provider_of_an_essential_service, Profile),
    entity_class(Profile, important_entity, [cite(eu_dir_2022_2555_art_3_2)]).
test(the_size_category_rises_with_the_headcount) :-
    findall(Size, headcount_size(Size), Sizes),
    Sizes == [microenterprise, small_enterprise, small_enterprise, medium_sized_enterprise, medium_sized_enterprise, large_enterprise].
test(a_checklist_item_carries_a_cite) :-
    nis2_scope_entity_class_profile_for(critical_entity, Profile),
    nis2_scope_entity_class_checklist(Profile, Items),
    member(item(scope_critical_entity, met, cite(eu_dir_2022_2555_art_2_3)), Items).

test(an_entity_with_a_class_is_never_out_of_scope, fail) :-
    subject_profile(_Subject, Profile),
    entity_class(Profile, Class, _),
    member(Class, [essential_entity, important_entity]),
    scope_decision(Profile, out_of_scope, _).
test(an_entity_in_scope_is_never_classed_out_of_scope, fail) :-
    subject_profile(_Subject, Profile),
    entity_class(Profile, out_of_scope, _),
    scope_decision(Profile, in_scope, _).
test(every_cited_key_is_in_the_citation_vocabulary, fail) :-
    class_citation_vocabulary(Vocabulary),
    subject_profile(_Subject, Profile),
    answer_of(Profile, _Answer, Citations),
    member(cite(Key), Citations),
    not_member(Key, Vocabulary).
test(a_final_answer_never_has_an_empty_citation_list, fail) :-
    subject_profile(_Subject, Profile),
    answer_of(Profile, Answer, Citations),
    member(Answer, [microenterprise, small_enterprise, medium_sized_enterprise, large_enterprise, in_scope, out_of_scope, essential_entity, important_entity]),
    Citations == [].
test(a_status_compound_never_carries_a_citation, fail) :-
    subject_profile(_Subject, Profile),
    answer_of(Profile, Answer, Citations),
    member(Answer, [indeterminate(_), needs_legal_review(_, _), input_problems(_)]),
    Citations = [_|_].
test(an_important_entity_cites_article_3_2_alone, fail) :-
    subject_profile(_Subject, Profile),
    entity_class(Profile, important_entity, Citations),
    dif(Citations, [cite(eu_dir_2022_2555_art_3_2)]).
test(every_checklist_item_carries_a_cite, fail) :-
    subject_profile(_Subject, Profile),
    nis2_scope_entity_class_checklist(Profile, Items),
    member(item(_, _, Citation), Items),
    functor(Citation, Name, _),
    dif(Name, cite).

headcount_size(Size) :-
    member(Persons, [9, 10, 49, 50, 249, 250]),
    size_class([attribute(staff_headcount, Persons), attribute(annual_turnover_eur, 1000000), attribute(annual_balance_sheet_total_eur, 1000000)], Size, _).

cp_test_names([totality_every_subject_classifies, determinism_every_query_gives_exactly_one_answer_per_subject, a_classified_entity_is_in_scope, an_entity_out_of_scope_has_no_class, the_answers_cite_vocabulary_keys, a_final_answer_carries_a_citation, a_status_compound_carries_no_citation, an_important_entity_cites_article_3_2, the_size_category_rises_with_the_headcount, a_checklist_item_carries_a_cite]).
cp_test_fail_names([an_entity_with_a_class_is_never_out_of_scope, an_entity_in_scope_is_never_classed_out_of_scope, every_cited_key_is_in_the_citation_vocabulary, a_final_answer_never_has_an_empty_citation_list, a_status_compound_never_carries_a_citation, an_important_entity_cites_article_3_2_alone, every_checklist_item_carries_a_cite]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
