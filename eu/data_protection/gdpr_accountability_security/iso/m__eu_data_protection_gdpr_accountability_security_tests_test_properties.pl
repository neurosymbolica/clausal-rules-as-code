% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_accountability_security_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_accountability_security_gdpr_accountability_security, [decide_gdpr_accountability_security/2, gdpr_accountability_security_checklist/2, duty_status/5, non_binding_items/3, joint_controller_arrangement/3, joint_controller_arrangement_content/4]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_fixtures, [gdpr_accountability_security_subject/1, gdpr_accountability_security_profile_for/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_kernel, [gdpr_accountability_security_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_citations, [citation/2]).

duty_atoms([accountability, controller_measures, data_protection_policies, data_protection_by_design, data_protection_by_default, security_of_processing, processing_on_instructions]).

subject_classifies(Subject) :-
    gdpr_accountability_security_subject(Subject),
    gdpr_accountability_security_profile_for(Subject, Profile),
    decide_gdpr_accountability_security(Profile, _Verdict).

recorded(CitationKey) :-
    citation(CitationKey, _).

non_empty_citations([_|_]).

refused_everywhere(Subject) :-
    gdpr_accountability_security_profile_for(Subject, Profile),
    duty_status(Profile, accountability, input_problems([_|_]), [], []),
    non_binding_items(Profile, security_measures, input_problems([_|_])),
    joint_controller_arrangement(Profile, input_problems([_|_]), []),
    joint_controller_arrangement_content(Profile, input_problems([_|_]), [], []).

test(totality_every_subject_classifies) :-
    findall(Subject, gdpr_accountability_security_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_one_verdict) :-
    findall(Count, (gdpr_accountability_security_subject(Subject), gdpr_accountability_security_profile_for(Subject, Profile), findall(Verdict, decide_gdpr_accountability_security(Profile, Verdict), Verdicts), length(Verdicts, Count)), Counts),
    sort(Counts, [1]).
test(determinism_every_duty_on_every_subject) :-
    duty_atoms(Duties),
    findall(Count, (gdpr_accountability_security_subject(Subject), gdpr_accountability_security_profile_for(Subject, Profile), member(Duty, Duties), findall(Result, duty_status(Profile, Duty, Result, _, _), Results), length(Results, Count)), Counts),
    sort(Counts, [1]).
test(determinism_every_topic_on_every_subject) :-
    findall(Count, (gdpr_accountability_security_subject(Subject), gdpr_accountability_security_profile_for(Subject, Profile), member(Topic, [accountability_principles, security_measures]), findall(Items, non_binding_items(Profile, Topic, Items), Answers), length(Answers, Count)), Counts),
    sort(Counts, [1]).
test(determinism_joint_queries_on_every_subject) :-
    findall(ArrangementCount - ContentCount, (gdpr_accountability_security_subject(Subject), gdpr_accountability_security_profile_for(Subject, Profile), findall(Result, joint_controller_arrangement(Profile, Result, _), Results), length(Results, ArrangementCount), findall(Content, joint_controller_arrangement_content(Profile, Content, _, _), Contents), length(Contents, ContentCount)), Counts),
    sort(Counts, [1 - 1]).
test(determinism_input_check_on_every_subject) :-
    findall(Count, (gdpr_accountability_security_subject(Subject), gdpr_accountability_security_profile_for(Subject, Profile), findall(Problems, gdpr_accountability_security_input_problems(Profile, Problems), Answers), length(Answers, Count)), Counts),
    sort(Counts, [1]).
test(every_verdict_citation_is_recorded) :-
    findall(CitationKey, (gdpr_accountability_security_subject(Subject), gdpr_accountability_security_profile_for(Subject, Profile), decide_gdpr_accountability_security(Profile, gdpr_accountability_security_verdict(_, Citations)), member(cite(CitationKey), Citations)), CitationKeys),
    sort(CitationKeys, CitationKeySet),
    CitationKeySet = [_|_],
    maplist(recorded, CitationKeySet).
test(every_non_binding_item_citation_is_recorded) :-
    findall(CitationKey, (member(Topic, [accountability_principles, security_measures]), non_binding_items([], Topic, Items), member(non_binding_item(_, cite(CitationKey)), Items)), CitationKeys),
    length(CitationKeys, 10),
    maplist(recorded, CitationKeys).
test(every_checklist_row_is_cited) :-
    findall(ItemCitations, (gdpr_accountability_security_subject(Subject), gdpr_accountability_security_profile_for(Subject, Profile), gdpr_accountability_security_input_problems(Profile, []), gdpr_accountability_security_checklist(Profile, Items), member(item(_, _, ItemCitations), Items)), AllItemCitations),
    AllItemCitations = [_|_],
    maplist(non_empty_citations, AllItemCitations).
test(non_binding_lists_do_not_depend_on_the_profile) :-
    findall(Items, (gdpr_accountability_security_subject(Subject), gdpr_accountability_security_profile_for(Subject, Profile), gdpr_accountability_security_input_problems(Profile, []), non_binding_items(Profile, security_measures, Items)), AllItems),
    sort(AllItems, [_]).
test(cut_keys_reach_only_data_protection_by_default) :-
    gdpr_accountability_security_profile_for(by_default_amount_aspect_false, Profile),
    findall(Duty - Result, (member(Duty, [accountability, controller_measures, data_protection_policies, data_protection_by_design, security_of_processing, processing_on_instructions]), duty_status(Profile, Duty, Result, _, _)), Answers),
    findall(Result, member(_ - Result, Answers), Results),
    sort(Results, [met]).
test(input_problem_subjects_are_refused_everywhere) :-
    findall(Subject, (gdpr_accountability_security_subject(Subject), gdpr_accountability_security_profile_for(Subject, Profile), gdpr_accountability_security_input_problems(Profile, [_|_])), Refused),
    sort(Refused, RefusedSet),
    RefusedSet == [crisp_key_given_unsure, duplicate_key_profile, unbound_attestation_part, unknown_key_profile],
    maplist(refused_everywhere, RefusedSet).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_one_verdict, determinism_every_duty_on_every_subject, determinism_every_topic_on_every_subject, determinism_joint_queries_on_every_subject, determinism_input_check_on_every_subject, every_verdict_citation_is_recorded, every_non_binding_item_citation_is_recorded, every_checklist_row_is_cited, non_binding_lists_do_not_depend_on_the_profile, cut_keys_reach_only_data_protection_by_default, input_problem_subjects_are_refused_everywhere]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
