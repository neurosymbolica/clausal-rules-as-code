% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_conformity_marking_registration_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_ai_act_conformity_marking_registration_conformity_marking_registration, [decide_conformity_marking_registration/2, conformity_marking_registration_status/2, conformity_marking_registration_status_values/1, listed_items/3]).
:- use_module(m__eu_ai_act_conformity_marking_registration_fixtures, [conformity_marking_registration_subject/1, conformity_marking_registration_profile_for/2]).
:- use_module(m__eu_ai_act_conformity_marking_registration_citations, [citation/2]).

subject_classifies(Subject) :-
    conformity_marking_registration_subject(Subject),
    conformity_marking_registration_profile_for(Subject, Request),
    decide_conformity_marking_registration(Request, _Verdict).

all_subjects(SubjectSet) :-
    findall(Subject, conformity_marking_registration_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

test(totality_every_subject_classifies) :-
    all_subjects(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    all_subjects(SubjectSet),
    maplist(one_verdict, SubjectSet).
test(every_verdict_has_its_shape) :-
    all_subjects(SubjectSet),
    maplist(subject_well_shaped, SubjectSet).
test(citation_completeness_every_cited_key_is_recorded) :-
    all_subjects(SubjectSet),
    maplist(subject_citations_recorded, SubjectSet).
test(every_citation_list_is_set_like) :-
    all_subjects(SubjectSet),
    maplist(subject_citations_distinct, SubjectSet).
test(every_status_query_waits_for_the_classification_day) :-
    findall(EarlyRequest, (conformity_marking_registration_subject(Subject), conformity_marking_registration_profile_for(Subject, Request), early_request(Request, EarlyRequest)), EarlyRequests),
    EarlyRequests = [_, _|_],
    maplist(early_status_of, EarlyRequests).
test(every_secure_section_list_keeps_the_annex_order) :-
    findall(SecureList - FullList, secure_list_of(SecureList, FullList), ListPairs),
    length(ListPairs, 4),
    maplist(secure_list_within, ListPairs).
test(no_list_names_an_item_twice) :-
    maplist(items_distinct, [annex_vi_internal_control, annex_vii_quality_management_system_application, annex_vii_technical_documentation_application, annex_viii_section_a, annex_viii_section_b, annex_viii_section_c, annex_ix, annex_viii_section_a_secure_section, annex_viii_section_b_secure_section, annex_viii_section_c_secure_section, annex_ix_secure_section]).

one_verdict(Subject) :-
    conformity_marking_registration_profile_for(Subject, Request),
    findall(Verdict, decide_conformity_marking_registration(Request, Verdict), Verdicts),
    length(Verdicts, 1).

well_shaped(Status, [_|_]) :-
    atom(Status),
    conformity_marking_registration_status_values(StatusValues),
    member(Status, StatusValues).
well_shaped([FirstItem|Items], [_|_]) :-
    clausal_is_list([FirstItem|Items]).
well_shaped(indeterminate([MissingKey]), []) :-
    atom(MissingKey).
well_shaped(needs_legal_review(open_textured(Judgement, cite(Referral)), [inputs_relied_on(Pairs)]), []) :-
    atom(Judgement),
    atom(Referral),
    clausal_is_list(Pairs).
well_shaped(input_problems([FirstProblem|Problems]), []) :-
    clausal_is_list([FirstProblem|Problems]).

subject_well_shaped(Subject) :-
    conformity_marking_registration_profile_for(Subject, Request),
    decide_conformity_marking_registration(Request, conformity_marking_registration_verdict(Status, Citations)),
    well_shaped(Status, Citations).

recorded_citation(cite(CitationKey)) :-
    citation(CitationKey, _).

subject_citations_recorded(Subject) :-
    conformity_marking_registration_profile_for(Subject, Request),
    decide_conformity_marking_registration(Request, conformity_marking_registration_verdict(_, Citations)),
    maplist(recorded_citation, Citations).

subject_citations_distinct(Subject) :-
    conformity_marking_registration_profile_for(Subject, Request),
    decide_conformity_marking_registration(Request, conformity_marking_registration_verdict(_, Citations)),
    sort(Citations, CitationSet),
    length(Citations, CitationCount),
    length(CitationSet, CitationCount).

early_request(conformity_assessment_procedure(Profile, _), conformity_assessment_procedure(Profile, date(2027, 12, 1))).
early_request(annex_vii_notified_body(Profile, _), annex_vii_notified_body(Profile, date(2027, 12, 1))).
early_request(new_conformity_assessment_status(Profile, _), new_conformity_assessment_status(Profile, date(2027, 12, 1))).
early_request(declaration_of_conformity_status(Profile, _), declaration_of_conformity_status(Profile, date(2027, 12, 1))).
early_request(ce_marking_status(Profile, Element, _), ce_marking_status(Profile, Element, date(2027, 12, 1))).
early_request(registration_status(Profile, Registrant, _), registration_status(Profile, Registrant, date(2027, 12, 1))).

early_status_allowed(not_applicable_on_date).
early_status_allowed(input_problems([_|_])).

early_status_of(EarlyRequest) :-
    conformity_marking_registration_status(EarlyRequest, Status),
    early_status_allowed(Status).

subsequence([], _).
subsequence([Element|Elements], [Element|Others]) :-
    subsequence(Elements, Others).
subsequence([Element|Elements], [Other|Others]) :-
    dif(Element, Other),
    subsequence([Element|Elements], Others).

secure_list_of(annex_viii_section_a_secure_section, annex_viii_section_a).
secure_list_of(annex_viii_section_b_secure_section, annex_viii_section_b).
secure_list_of(annex_viii_section_c_secure_section, annex_viii_section_c).
secure_list_of(annex_ix_secure_section, annex_ix).

secure_list_within(SecureList - FullList) :-
    listed_items(SecureList, SecureItems, _),
    listed_items(FullList, FullItems, _),
    subsequence(SecureItems, FullItems).

items_distinct(ItemList) :-
    listed_items(ItemList, Items, _),
    sort(Items, ItemSet),
    length(Items, ItemCount),
    length(ItemSet, ItemCount).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, every_verdict_has_its_shape, citation_completeness_every_cited_key_is_recorded, every_citation_list_is_set_like, every_status_query_waits_for_the_classification_day, every_secure_section_list_keeps_the_annex_order, no_list_names_an_item_twice]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
