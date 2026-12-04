% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_special_categories_processing_permitted, [decide_processing_permitted/2, decide_special_category_processing/2, processing_permitted/2, processing_permitted_checklist/2, special_category_scope/2, special_category_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_permitted_bases, [permitted_bases/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_fixtures, [gdpr_special_categories_subject/1, gdpr_special_categories_profile_for/2]).

all_subjects(Subjects) :-
    findall(Subject, gdpr_special_categories_subject(Subject), Subjects).

subject_classifies(Subject) :-
    gdpr_special_categories_subject(Subject),
    gdpr_special_categories_profile_for(Subject, Profile),
    decide_processing_permitted(Profile, _Verdict).

verdict_of(Subject, Verdict) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    decide_special_category_processing(Profile, Verdict).

answers_once(Subject) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    findall(Verdict, decide_special_category_processing(Profile, Verdict), [_]),
    findall(Status, processing_permitted(Profile, Status), [_]),
    findall(Bases, permitted_bases(Profile, Bases), [_]),
    findall(Scope, special_category_scope(Profile, Scope), [_]),
    findall(OutsideFacts, special_category_outside_facts(Profile, OutsideFacts), [_]),
    findall(Checklist, processing_permitted_checklist(Profile, Checklist), [_]).

fields_agree(special_category_verdict(eligible, [_|_], _, [_|_])).
fields_agree(special_category_verdict(ineligible, [], [], [_|_])).
fields_agree(special_category_verdict(indeterminate([_|_]), [], [], [])).
fields_agree(special_category_verdict(needs_legal_review(_, [_|_]), [], [], [])).
fields_agree(special_category_verdict(input_problems([_|_]), [], [], [])).

verdict_fields_agree(Subject) :-
    verdict_of(Subject, Verdict),
    fields_agree(Verdict).

citations_distinct(Subject) :-
    verdict_of(Subject, special_category_verdict(_, _, _, Citations)),
    sort(Citations, DistinctCitations),
    same_length(Citations, DistinctCitations).

status_projection_agrees(Subject) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    decide_special_category_processing(Profile, special_category_verdict(Status, _, _, _)),
    processing_permitted(Profile, Status).

expected_bases(eligible, VerdictBases, VerdictBases).
expected_bases(Status, _, []) :-
    dif(Status, eligible).

bases_projection_agrees(Subject) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    decide_special_category_processing(Profile, special_category_verdict(Status, VerdictBases, _, _)),
    expected_bases(Status, VerdictBases, Expected),
    permitted_bases(Profile, Expected).

outside_facts_shape(input_problems([_|_])).
outside_facts_shape([First|Others]) :-
    length([First|Others], 8).

outside_facts_complete(Subject) :-
    gdpr_special_categories_profile_for(Subject, Profile),
    special_category_outside_facts(Profile, OutsideFacts),
    outside_facts_shape(OutsideFacts).

definition_key(eu_reg_2016_679_art_4_11).
definition_key(eu_reg_2016_679_art_4_13).
definition_key(eu_reg_2016_679_art_4_14).
definition_key(eu_reg_2016_679_art_4_15).

test(totality_every_subject_classifies) :-
    all_subjects(Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_once_per_subject) :-
    all_subjects(Subjects),
    maplist(answers_once, Subjects).
test(the_verdict_fields_agree_with_the_status) :-
    all_subjects(Subjects),
    maplist(verdict_fields_agree, Subjects).
test(no_citation_is_written_twice) :-
    all_subjects(Subjects),
    maplist(citations_distinct, Subjects).
test(the_status_projection_agrees) :-
    all_subjects(Subjects),
    maplist(status_projection_agrees, Subjects).
test(the_bases_projection_agrees) :-
    all_subjects(Subjects),
    maplist(bases_projection_agrees, Subjects).
test(the_outside_facts_name_all_eight_keys) :-
    all_subjects(Subjects),
    maplist(outside_facts_complete, Subjects).
test(some_verdict_cites_article_9_1) :-
    verdict_of(health_no_claim_ineligible, special_category_verdict(_, _, _, Citations)),
    member(cite(eu_reg_2016_679_art_9_1), Citations).

test(no_verdict_cites_a_definition, fail) :-
    gdpr_special_categories_subject(Subject),
    verdict_of(Subject, special_category_verdict(_, _, _, Citations)),
    member(cite(Definition), Citations),
    definition_key(Definition).
test(the_bare_indeterminate_atom_is_never_a_status, fail) :-
    gdpr_special_categories_subject(Subject),
    verdict_of(Subject, special_category_verdict(indeterminate, _, _, _)).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_once_per_subject, the_verdict_fields_agree_with_the_status, no_citation_is_written_twice, the_status_projection_agrees, the_bases_projection_agrees, the_outside_facts_name_all_eight_keys, some_verdict_cites_article_9_1]).
cp_test_fail_names([no_verdict_cites_a_definition, the_bare_indeterminate_atom_is_never_a_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
