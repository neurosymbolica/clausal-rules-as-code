% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_processor_contract_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_processor_contract_processor_contract_status, [decide_processor_contract/2, decide_processor_contract_status/2, processor_contract_status/2, contract_missing_stipulations/2, contract_checklist/2, processor_contract_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_citations, [citation/2]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_fixtures, [gdpr_processor_contract_subject/1, gdpr_processor_contract_profile_for/2]).

all_subjects(Subjects) :-
    findall(Subject, gdpr_processor_contract_subject(Subject), Subjects).

subject_classifies(Subject) :-
    gdpr_processor_contract_subject(Subject),
    gdpr_processor_contract_profile_for(Subject, Profile),
    decide_processor_contract_status(Profile, _Verdict).

one_answer_each(Subject) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    findall(Verdict, decide_processor_contract(Profile, Verdict), [_]),
    findall(Status, processor_contract_status(Profile, Status), [_]),
    findall(Missing, contract_missing_stipulations(Profile, Missing), [_]),
    findall(Items, contract_checklist(Profile, Items), [_]),
    findall(OutsideFacts, processor_contract_outside_facts(Profile, OutsideFacts), [_]).

status_shape(eligible).
status_shape(ineligible).
status_shape(not_applicable).
status_shape(indeterminate([_|_])).
status_shape(needs_legal_review(_, [_|_])).
status_shape(input_problems([_|_])).

status_in_vocabulary(Subject) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    processor_contract_status(Profile, Status),
    status_shape(Status).

missing_shape(ineligible, [_|_]).
missing_shape(Status, []) :-
    dif(Status, ineligible).

verdict_fields_consistent(Subject) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    decide_processor_contract(Profile, processor_contract_verdict(Status, Missing, Citations)),
    missing_shape(Status, Missing),
    same_length_or_free(Status, Missing, Citations).

same_length_or_free(ineligible, Missing, Citations) :-
    same_length(Missing, Citations).
same_length_or_free(Status, _, _) :-
    dif(Status, ineligible).

citation_recorded(cite(CitationKey)) :-
    citation(CitationKey, _).

item_citation_recorded(checklist_item(_, Citation, _)) :-
    citation_recorded(Citation).

verdict_citations_recorded(Subject) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    decide_processor_contract(Profile, processor_contract_verdict(_, _, Citations)),
    maplist(citation_recorded, Citations).

checklist_citations_recorded(Subject) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    contract_checklist(Profile, Items),
    maplist(item_citation_recorded, Items).

test(totality_every_subject_classifies) :-
    all_subjects(Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_relation_answers_exactly_once) :-
    all_subjects(Subjects),
    maplist(one_answer_each, Subjects).
test(every_status_is_in_the_vocabulary) :-
    all_subjects(Subjects),
    maplist(status_in_vocabulary, Subjects).
test(missing_is_non_empty_exactly_when_ineligible) :-
    all_subjects(Subjects),
    maplist(verdict_fields_consistent, Subjects).
test(every_verdict_citation_is_recorded) :-
    all_subjects(Subjects),
    maplist(verdict_citations_recorded, Subjects).
test(every_checklist_citation_is_recorded) :-
    all_subjects(Subjects),
    maplist(checklist_citations_recorded, Subjects).
test(an_article_29_subject_is_eligible) :-
    gdpr_processor_contract_profile_for(eligible_article_29_law_requires, Profile),
    processor_contract_status(Profile, eligible).
test(the_conduct_key_stated_true_answers_as_absent) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, BaselineProfile),
    gdpr_processor_contract_profile_for(eligible_article_29_true, ConductProfile),
    decide_processor_contract(BaselineProfile, Expected),
    decide_processor_contract(ConductProfile, Verdict),
    Verdict == Expected.
test(standard_clauses_never_change_the_verdict) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, BaselineProfile),
    gdpr_processor_contract_profile_for(eligible_with_standard_clauses, ClausesProfile),
    decide_processor_contract(BaselineProfile, Expected),
    decide_processor_contract(ClausesProfile, Verdict),
    Verdict == Expected.

test(the_bare_indeterminate_is_never_written, fail) :-
    gdpr_processor_contract_subject(Subject),
    gdpr_processor_contract_profile_for(Subject, Profile),
    processor_contract_status(Profile, indeterminate).
test(eligible_never_cites_article_29, fail) :-
    gdpr_processor_contract_subject(Subject),
    gdpr_processor_contract_profile_for(Subject, Profile),
    decide_processor_contract(Profile, processor_contract_verdict(eligible, _, Citations)),
    member(cite(eu_reg_2016_679_art_29), Citations).
test(eligible_never_cites_a_role_gate, fail) :-
    gdpr_processor_contract_subject(Subject),
    gdpr_processor_contract_profile_for(Subject, Profile),
    decide_processor_contract(Profile, processor_contract_verdict(eligible, _, Citations)),
    member(cite(eu_reg_2016_679_art_28_10), Citations).

cp_test_names([totality_every_subject_classifies, determinism_every_relation_answers_exactly_once, every_status_is_in_the_vocabulary, missing_is_non_empty_exactly_when_ineligible, every_verdict_citation_is_recorded, every_checklist_citation_is_recorded, an_article_29_subject_is_eligible, the_conduct_key_stated_true_answers_as_absent, standard_clauses_never_change_the_verdict]).
cp_test_fail_names([the_bare_indeterminate_is_never_written, eligible_never_cites_article_29, eligible_never_cites_a_role_gate]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
