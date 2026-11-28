% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_hof, [include/3]).
:- use_module(m__eu_procurement_espd_articles_59_60_espd_articles_59_60, [decide_espd_articles_59_60/2, espd_articles_59_60_status_values/1, espd_item_status/5, espd_verdict/4, espd_checklist/2, supporting_documents_position/5, means_of_proof_status/6, requested_means_permission/5]).
:- use_module(m__eu_procurement_espd_articles_59_60_fixtures, [espd_articles_59_60_subject/1, espd_articles_59_60_profile_for/2]).

item_atom(updated_self_declaration).
item_atom(no_article_57_situation_declared).
item_atom(selection_criteria_declared).
item_atom(article_65_rules_declared).
item_atom(relied_on_entity_information).
item_atom(information_required_by_authority).
item_atom(issuing_authority_identified).
item_atom(availability_statement).
item_atom(database_access_information).
item_atom(reuse_confirmed).
item_atom(standard_form).
item_atom(electronic_form).

stage_atom(during_procedure).
stage_atom(before_award).

purpose_atom(no_article_57_1_ground).
purpose_atom(no_article_57_2_or_57_4_b_ground).
purpose_atom(no_other_article_57_4_ground).
purpose_atom(suitability_to_pursue_professional_activity).
purpose_atom(economic_and_financial_standing).
purpose_atom(technical_and_professional_ability).

means_atom(extract_from_relevant_register).
means_atom(equivalent_document_from_competent_authority).
means_atom(certificate_from_competent_authority).
means_atom(declaration_on_oath).
means_atom(solemn_declaration).
means_atom(annex_xii_part_i_reference).
means_atom(other_document_considered_appropriate).
means_atom(annex_xii_part_ii_means).
means_atom(article_62_certificate).
means_atom(other_means).

subject_profile(Subject, Profile) :-
    espd_articles_59_60_subject(Subject),
    espd_articles_59_60_profile_for(Subject, Profile).

subject_classifies(Subject) :-
    subject_profile(Subject, Profile),
    decide_espd_articles_59_60(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, espd_articles_59_60_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_verdict) :-
    findall(Count, verdict_count(Count), Counts),
    sort(Counts, [1]).
test(determinism_item_status) :-
    findall(Count, item_count(Count), Counts),
    sort(Counts, [1]).
test(determinism_checklist) :-
    findall(Count, checklist_count(Count), Counts),
    sort(Counts, [1]).
test(determinism_supporting_documents) :-
    findall(Count, documents_count(Count), Counts),
    sort(Counts, [1]).
test(determinism_means_of_proof) :-
    findall(Count, means_count(Count), Counts),
    sort(Counts, [1]).
test(determinism_permission) :-
    findall(Count, permission_count(Count), Counts),
    sort(Counts, [1]).
test(item_answers_are_well_shaped) :-
    findall(Result - Basis - Citations, (subject_profile(_, Profile), item_atom(ItemName), espd_item_status(Profile, ItemName, Result, Basis, Citations)), Answers),
    all_well_shaped(Answers).
test(documents_answers_are_well_shaped) :-
    findall(Result - Basis - Citations, (subject_profile(_, Profile), stage_atom(Stage), supporting_documents_position(Profile, Stage, Result, Basis, Citations)), Answers),
    all_well_shaped(Answers).
test(means_answers_are_well_shaped) :-
    findall(Result - Basis - Citations, (subject_profile(_, Profile), purpose_atom(Purpose), means_atom(Means), means_of_proof_status(Profile, Purpose, Means, Result, Basis, Citations)), Answers),
    all_well_shaped(Answers).
test(permission_answers_are_well_shaped) :-
    findall(Result - Basis - Citations, (purpose_atom(Purpose), means_atom(Means), requested_means_permission(Purpose, Means, Result, Basis, Citations)), Answers),
    all_well_shaped(Answers).
test(verdicts_are_table_atoms_or_compounds) :-
    findall(Verdict, (subject_profile(_, Profile), espd_verdict(Profile, Verdict, _, _)), Verdicts),
    include(verdict_in_vocabulary, Verdicts, Good),
    length(Verdicts, Total),
    length(Good, Total).
test(checklist_agrees_with_item_status) :-
    findall(Subject, espd_articles_59_60_subject(Subject), Subjects),
    findall(Subject, checklist_matches(Subject), Matching),
    Subjects == Matching.
test(deciding_item_of_an_incomplete_espd_is_not_contained) :-
    findall(Subject, incomplete_subject(Subject), Incomplete),
    Incomplete = [_|_],
    findall(Subject, incomplete_subject_deciding_not_contained(Subject), Confirmed),
    Incomplete == Confirmed.

verdict_count(Count) :-
    subject_profile(_, Profile),
    findall(Verdict, espd_verdict(Profile, Verdict, _, _), Verdicts),
    length(Verdicts, Count).

item_count(Count) :-
    subject_profile(_, Profile),
    item_atom(ItemName),
    findall(Result, espd_item_status(Profile, ItemName, Result, _, _), Results),
    length(Results, Count).

checklist_count(Count) :-
    subject_profile(_, Profile),
    findall(Rows, espd_checklist(Profile, Rows), Answers),
    length(Answers, Count).

documents_count(Count) :-
    subject_profile(_, Profile),
    stage_atom(Stage),
    findall(Result, supporting_documents_position(Profile, Stage, Result, _, _), Results),
    length(Results, Count).

means_count(Count) :-
    subject_profile(_, Profile),
    purpose_atom(Purpose),
    means_atom(Means),
    findall(Result, means_of_proof_status(Profile, Purpose, Means, Result, _, _), Results),
    length(Results, Count).

permission_count(Count) :-
    purpose_atom(Purpose),
    means_atom(Means),
    findall(Result, requested_means_permission(Purpose, Means, Result, _, _), Results),
    length(Results, Count).

shape_ok(Result, [BasisAtom], [_|_]) :-
    atom(Result),
    atom(BasisAtom).
shape_ok(Result, [], []) :-
    compound(Result).

well_shaped(Result - Basis - Citations) :-
    shape_ok(Result, Basis, Citations).

all_well_shaped(Answers) :-
    include(well_shaped, Answers, Good),
    length(Answers, Total),
    length(Good, Total).

verdict_in_vocabulary(Verdict) :-
    atom(Verdict),
    espd_articles_59_60_status_values(StatusValues),
    member(Verdict, StatusValues).
verdict_in_vocabulary(Verdict) :-
    compound(Verdict).

checklist_matches(Subject) :-
    subject_profile(Subject, Profile),
    espd_checklist(Profile, Rows),
    findall(row(ItemName, Result, Basis, Citations), (item_atom(ItemName), espd_item_status(Profile, ItemName, Result, Basis, Citations)), Expected),
    Rows == Expected.

incomplete_subject(Subject) :-
    subject_profile(Subject, Profile),
    espd_verdict(Profile, espd_incomplete, _, _).

incomplete_subject_deciding_not_contained(Subject) :-
    subject_profile(Subject, Profile),
    espd_verdict(Profile, espd_incomplete, Deciding, _),
    espd_item_status(Profile, Deciding, not_contained, _, _).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_verdict, determinism_item_status, determinism_checklist, determinism_supporting_documents, determinism_means_of_proof, determinism_permission, item_answers_are_well_shaped, documents_answers_are_well_shaped, means_answers_are_well_shaped, permission_answers_are_well_shaped, verdicts_are_table_atoms_or_compounds, checklist_agrees_with_item_status, deciding_item_of_an_incomplete_espd_is_not_contained]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
