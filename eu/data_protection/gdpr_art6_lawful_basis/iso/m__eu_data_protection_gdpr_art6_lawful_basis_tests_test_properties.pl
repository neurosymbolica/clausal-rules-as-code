% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_art6_lawful_basis_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(formalize_lib, [profile_lacks/2]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_gdpr_art6_lawful_basis, [lawful_basis_status/4, purpose_compatibility/4, decide_gdpr_art6_lawful_basis/2]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_kernel, [gdpr_art6_lawful_basis_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_art6_lawful_basis_fixtures, [gdpr_art6_lawful_basis_subject/1, gdpr_art6_lawful_basis_profile_for/2]).

statement(Value, attested(Value, attestation(controller_host, stated_on_2026_11_30, stated_reason, none))).

subject_set(SubjectSet) :-
    findall(Subject, gdpr_art6_lawful_basis_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    gdpr_art6_lawful_basis_subject(Subject),
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    decide_gdpr_art6_lawful_basis(Profile, _Verdict).

lawful_answer_term(Profile, answer(Result, Basis, Citations)) :-
    lawful_basis_status(Profile, Result, Basis, Citations).

purpose_answer_term(Profile, answer(Result, Basis, Citations)) :-
    purpose_compatibility(Profile, Result, Basis, Citations).

lawful_deterministic(Subject) :-
    gdpr_art6_lawful_basis_subject(Subject),
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    findall(Answer, lawful_answer_term(Profile, Answer), [_]).

purpose_deterministic(Subject) :-
    gdpr_art6_lawful_basis_subject(Subject),
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    findall(Answer, purpose_answer_term(Profile, Answer), [_]).

input_check_deterministic(Subject) :-
    gdpr_art6_lawful_basis_subject(Subject),
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    findall(Problems, gdpr_art6_lawful_basis_input_problems(Profile, Problems), [_]).

lawful_citation(cite(Key)) :-
    member(Key, [eu_reg_2016_679_art_6_1, eu_reg_2016_679_art_6_1_a, eu_reg_2016_679_art_6_1_b, eu_reg_2016_679_art_6_1_c, eu_reg_2016_679_art_6_1_d, eu_reg_2016_679_art_6_1_e, eu_reg_2016_679_art_6_1_f, eu_reg_2016_679_art_6_1_second_subpara, eu_reg_2016_679_art_6_3]).

purpose_citation(cite(Key)) :-
    member(Key, [eu_reg_2016_679_art_6_4, eu_reg_2016_679_art_6_4_a, eu_reg_2016_679_art_6_4_b, eu_reg_2016_679_art_6_4_c, eu_reg_2016_679_art_6_4_d, eu_reg_2016_679_art_6_4_e]).

eligible_basis_item(outside_fact(_, attested(true, _))).
eligible_basis_item(flagged(_, attested(true, _))).

ineligible_basis_item(outside_fact(_, attested(false, _))).

lawful_shape(eligible, Basis, Citations) :-
    member(cite(eu_reg_2016_679_art_6_1), Citations),
    maplist(lawful_citation, Citations),
    maplist(eligible_basis_item, Basis).
lawful_shape(ineligible, Basis, Citations) :-
    member(cite(eu_reg_2016_679_art_6_1), Citations),
    maplist(lawful_citation, Citations),
    maplist(ineligible_basis_item, Basis).
lawful_shape(indeterminate([_]), [], []).
lawful_shape(needs_legal_review(_, _), [], []).
lawful_shape(input_problems([_|_]), [], []).

purpose_shape(compatibility_test_not_engaged, [], [cite(eu_reg_2016_679_art_6_4)]).
purpose_shape(purpose_compatible, [], [cite(eu_reg_2016_679_art_6_4)]).
purpose_shape(purpose_not_compatible, [], [cite(eu_reg_2016_679_art_6_4)]).
purpose_shape(compatibility_not_ascertained, [], Citations) :-
    length(Citations, 6),
    maplist(purpose_citation, Citations).
purpose_shape(indeterminate([_]), [], []).
purpose_shape(needs_legal_review(_, _), [], []).
purpose_shape(input_problems([_|_]), [], []).

lawful_well_shaped(Subject) :-
    gdpr_art6_lawful_basis_subject(Subject),
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    lawful_basis_status(Profile, Result, Basis, Citations),
    lawful_shape(Result, Basis, Citations).

purpose_well_shaped(Subject) :-
    gdpr_art6_lawful_basis_subject(Subject),
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    purpose_compatibility(Profile, Result, Basis, Citations),
    purpose_shape(Result, Basis, Citations).

lacks_key(Key, Subject) :-
    gdpr_art6_lawful_basis_subject(Subject),
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    profile_lacks(Profile, Key).

special_category_changes_nothing(Subject) :-
    gdpr_art6_lawful_basis_subject(Subject),
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    profile_lacks(Profile, special_category),
    statement(true, Special),
    lawful_basis_status(Profile, Result, _, Citations),
    lawful_basis_status([attribute(special_category, Special)|Profile], Result, _, Citations).

child_changes_nothing(Subject) :-
    gdpr_art6_lawful_basis_subject(Subject),
    gdpr_art6_lawful_basis_profile_for(Subject, Profile),
    profile_lacks(Profile, child_data_subject),
    statement(true, Child),
    lawful_basis_status(Profile, Result, _, Citations),
    lawful_basis_status([attribute(child_data_subject, Child)|Profile], ChildResult, _, Citations),
    functor(Result, Name, Arity),
    functor(ChildResult, Name, Arity).

test(totality_every_subject_classifies) :-
    subject_set(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_lawful_basis_status_answers_once) :-
    subject_set(SubjectSet),
    findall(Subject, lawful_deterministic(Subject), Deterministic),
    sort(Deterministic, SubjectSet).
test(determinism_purpose_compatibility_answers_once) :-
    subject_set(SubjectSet),
    findall(Subject, purpose_deterministic(Subject), Deterministic),
    sort(Deterministic, SubjectSet).
test(determinism_the_input_check_answers_once) :-
    subject_set(SubjectSet),
    findall(Subject, input_check_deterministic(Subject), Deterministic),
    sort(Deterministic, SubjectSet).
test(every_lawful_basis_answer_has_its_shape) :-
    subject_set(SubjectSet),
    findall(Subject, lawful_well_shaped(Subject), Shaped),
    sort(Shaped, SubjectSet).
test(every_purpose_compatibility_answer_has_its_shape) :-
    subject_set(SubjectSet),
    findall(Subject, purpose_well_shaped(Subject), Shaped),
    sort(Shaped, SubjectSet).
test(a_special_category_never_changes_result_or_citations) :-
    findall(Subject, lacks_key(special_category, Subject), Lacking),
    sort(Lacking, LackingSet),
    LackingSet = [_|_],
    findall(Subject, special_category_changes_nothing(Subject), Unchanged),
    sort(Unchanged, LackingSet).
test(a_child_never_changes_the_kind_of_result_or_citations) :-
    findall(Subject, lacks_key(child_data_subject, Subject), Lacking),
    sort(Lacking, LackingSet),
    LackingSet = [_|_],
    findall(Subject, child_changes_nothing(Subject), Unchanged),
    sort(Unchanged, LackingSet).
test(the_input_check_answers_once_for_odd_terms) :-
    findall(Problems, gdpr_art6_lawful_basis_input_problems(_, Problems), [[wrong_type(profile)]]),
    findall(Problems, gdpr_art6_lawful_basis_input_problems([attribute(_, _)|_], Problems), [[wrong_type(profile)]]),
    findall(Problems, gdpr_art6_lawful_basis_input_problems(42, Problems), [[wrong_type(profile)]]).

cp_test_names([totality_every_subject_classifies, determinism_lawful_basis_status_answers_once, determinism_purpose_compatibility_answers_once, determinism_the_input_check_answers_once, every_lawful_basis_answer_has_its_shape, every_purpose_compatibility_answer_has_its_shape, a_special_category_never_changes_result_or_citations, a_child_never_changes_the_kind_of_result_or_citations, the_input_check_answers_once_for_odd_terms]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
