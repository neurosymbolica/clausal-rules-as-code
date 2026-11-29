% SPDX-License-Identifier: EUPL-1.2
:- module(m__de_cybersecurity_bsig_entities_and_registration_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_bsig_entities_and_registration, [decide_bsig_entities_and_registration/2, bsig_entity_class/3, bsig_registration_duty/3, bsig_registration_deadline/5, bsig_registration_change_deadline/5, bsig_registration_content/4, bsig_entities_and_registration_status_values/1]).
:- use_module(m__de_cybersecurity_bsig_entities_and_registration_fixtures, [bsig_entities_and_registration_subject/1, bsig_entities_and_registration_profile_for/2]).

all_subjects(SubjectSet) :-
    findall(Subject, bsig_entities_and_registration_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    bsig_entities_and_registration_subject(Subject),
    bsig_entities_and_registration_profile_for(Subject, Profile),
    decide_bsig_entities_and_registration(Profile, _Verdict).

exactly_one(Answers) :-
    length(Answers, 1).

subject_answers_once(Subject) :-
    bsig_entities_and_registration_subject(Subject),
    bsig_entities_and_registration_profile_for(Subject, Profile),
    findall(Result - Citations, bsig_entity_class(Profile, Result, Citations), ClassAnswers),
    exactly_one(ClassAnswers),
    findall(Result - Citations, bsig_registration_duty(Profile, Result, Citations), DutyAnswers),
    exactly_one(DutyAnswers),
    findall(Result - Citations, bsig_registration_deadline(Profile, section_33, date(2026, 1, 15), Result, Citations), DeadlineAnswers),
    exactly_one(DeadlineAnswers),
    findall(Result - Citations, bsig_registration_deadline(Profile, section_34, date(2026, 1, 15), Result, Citations), SpecialDeadlineAnswers),
    exactly_one(SpecialDeadlineAnswers),
    findall(Result - Citations, bsig_registration_change_deadline(Profile, section_33, date(2026, 12, 25), Result, Citations), ChangeAnswers),
    exactly_one(ChangeAnswers),
    findall(Result - Citations, bsig_registration_change_deadline(Profile, section_34, date(2026, 11, 30), Result, Citations), SpecialChangeAnswers),
    exactly_one(SpecialChangeAnswers),
    findall(Result - Citations, bsig_registration_content(Profile, section_33, Result, Citations), ContentAnswers),
    exactly_one(ContentAnswers),
    findall(Result - Citations, bsig_registration_content(Profile, section_34, Result, Citations), SpecialContentAnswers),
    exactly_one(SpecialContentAnswers).

class_citation_vocabulary([cite(de_bsig_28_1_1), cite(de_bsig_28_1_2), cite(de_bsig_28_2_1), cite(de_bsig_28_2_2), cite(de_bsig_28_3_1), cite(de_bsig_28_8_1), cite(de_bsig_29_1_1)]).

class_citations_consistent(Result, [FirstCitation|OtherCitations]) :-
    bsig_entities_and_registration_status_values(StatusValues),
    member(Result, StatusValues),
    class_citation_vocabulary(Vocabulary),
    subtract([FirstCitation|OtherCitations], Vocabulary, Leftover),
    Leftover == [].
class_citations_consistent(indeterminate([_MissingKey]), []).
class_citations_consistent(needs_legal_review(open_textured(_Judgement, _Citation), [inputs_relied_on(_Pairs)]), []).
class_citations_consistent(input_problems([_|_]), []).

subject_citations_consistent(Subject) :-
    bsig_entities_and_registration_subject(Subject),
    bsig_entities_and_registration_profile_for(Subject, Profile),
    bsig_entity_class(Profile, Result, Citations),
    class_citations_consistent(Result, Citations).

registering_class(besonders_wichtige_einrichtung).
registering_class(wichtige_einrichtung).

section_33_duty(registration_duty_section_33).
section_33_duty(registration_duty_sections_33_and_34).

registering_subject(Subject) :-
    bsig_entities_and_registration_subject(Subject),
    bsig_entities_and_registration_profile_for(Subject, Profile),
    bsig_entity_class(Profile, ClassResult, _),
    registering_class(ClassResult).

registering_subject_with_duty(Subject) :-
    registering_subject(Subject),
    bsig_entities_and_registration_profile_for(Subject, Profile),
    bsig_registration_duty(Profile, DutyResult, _),
    section_33_duty(DutyResult).

test(totality_every_subject_classifies) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_once_for_every_subject) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_answers_once(Subject), OnceSubjects),
    sort(OnceSubjects, SubjectSet).
test(citations_are_consistent_for_every_subject) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_citations_consistent(Subject), ConsistentSubjects),
    sort(ConsistentSubjects, SubjectSet).
test(every_besonders_wichtige_or_wichtige_einrichtung_registers_under_section_33) :-
    findall(Subject, registering_subject(Subject), Registering),
    sort(Registering, RegisteringSet),
    RegisteringSet = [_|_],
    findall(Subject, registering_subject_with_duty(Subject), WithDuty),
    sort(WithDuty, RegisteringSet).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_once_for_every_subject, citations_are_consistent_for_every_subject, every_besonders_wichtige_or_wichtige_einrichtung_registers_under_section_33]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
