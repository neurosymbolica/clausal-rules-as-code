% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_tlpt_identification_and_organisation_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3, clausal_msort/2]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_dora_tlpt_identification_and_organisation, [tlpt_identification_status/3, tlpt_organisation_duties_required/3, tlpt_organisation_duties_complete/3, tlpt_organisation_duties_outstanding/3, tlpt_provider_selection_status/3, tlpt_authority_reference/3, decide_dora_tlpt_identification_and_organisation/2, dora_tlpt_identification_and_organisation_checklist/2]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_kernel, [dora_tlpt_identification_and_organisation_input_problems/2]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_citations, [citation/2]).
:- use_module(m__eu_dora_tlpt_identification_and_organisation_fixtures, [dora_tlpt_identification_and_organisation_subject/1, dora_tlpt_identification_and_organisation_profile_for/2]).

subject_classifies(Subject) :-
    dora_tlpt_identification_and_organisation_subject(Subject),
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile),
    decide_dora_tlpt_identification_and_organisation(Profile, _Verdict).

test(totality_every_subject_classifies) :-
    findall(Subject, dora_tlpt_identification_and_organisation_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_query_answers_each_subject_exactly_once) :-
    findall(Subject - QueryName, (dora_tlpt_identification_and_organisation_subject(Subject), query_name(QueryName)), Cases),
    Cases = [_|_],
    maplist(answers_once, Cases).
test(determinism_the_input_check_answers_each_subject_once) :-
    findall(Subject, dora_tlpt_identification_and_organisation_subject(Subject), Subjects),
    maplist(check_answers_once, Subjects).
test(every_answer_has_a_known_kind) :-
    findall(Result, subject_answer(_, _, Result, _), Results),
    Results = [_|_],
    maplist(has_kind, Results).
test(every_cited_key_is_recorded) :-
    findall(CitedKey, (subject_answer(_, _, _, Citations), member(cite(CitedKey), Citations)), CitedKeys),
    sort(CitedKeys, DistinctKeys),
    DistinctKeys = [_|_],
    maplist(recorded_key, DistinctKeys).
test(justification_every_checklist_item_carries_citations) :-
    dora_tlpt_identification_and_organisation_profile_for(central_counterparty_fully_compliant, Profile),
    dora_tlpt_identification_and_organisation_checklist(Profile, Items),
    length(Items, 4),
    maplist(item_cited, Items).
test(complete_and_none_outstanding_agree_somewhere) :-
    duty_pair(individual_test_all_duties_performed, complete, none_outstanding).
test(an_outstanding_duty_is_a_required_duty_somewhere) :-
    dora_tlpt_identification_and_organisation_profile_for(joint_test_not_decided_otherwise_step_not_followed, Profile),
    tlpt_organisation_duties_outstanding(Profile, outstanding(Outstanding), _),
    tlpt_organisation_duties_required(Profile, required(Required), _),
    subtract(Outstanding, Required, []).

query_name(tlpt_identification_status).
query_name(tlpt_organisation_duties_required).
query_name(tlpt_organisation_duties_complete).
query_name(tlpt_organisation_duties_outstanding).
query_name(tlpt_provider_selection_status).
query_name(tlpt_authority_reference).

query_answer(tlpt_identification_status, Profile, Result, Citations) :-
    tlpt_identification_status(Profile, Result, Citations).
query_answer(tlpt_organisation_duties_required, Profile, Result, Citations) :-
    tlpt_organisation_duties_required(Profile, Result, Citations).
query_answer(tlpt_organisation_duties_complete, Profile, Result, Citations) :-
    tlpt_organisation_duties_complete(Profile, Result, Citations).
query_answer(tlpt_organisation_duties_outstanding, Profile, Result, Citations) :-
    tlpt_organisation_duties_outstanding(Profile, Result, Citations).
query_answer(tlpt_provider_selection_status, Profile, Result, Citations) :-
    tlpt_provider_selection_status(Profile, Result, Citations).
query_answer(tlpt_authority_reference, Profile, Result, Citations) :-
    tlpt_authority_reference(Profile, Result, Citations).

subject_answer(Subject, QueryName, Result, Citations) :-
    dora_tlpt_identification_and_organisation_subject(Subject),
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile),
    query_name(QueryName),
    query_answer(QueryName, Profile, Result, Citations).

answers_once(Subject - QueryName) :-
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile),
    findall(Result - Citations, query_answer(QueryName, Profile, Result, Citations), Answers),
    length(Answers, 1).

check_answers_once(Subject) :-
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile),
    findall(Problems, dora_tlpt_identification_and_organisation_input_problems(Profile, Problems), Answers),
    length(Answers, 1).

result_kind(indeterminate(_), status).
result_kind(needs_legal_review(_, _), status).
result_kind(input_problems(_), status).
result_kind(shall_be_required_to_perform_tlpt(_), final).
result_kind(tlpt_not_justified_on_assessment, final).
result_kind(individual_requirement_not_relevant, final).
result_kind(individual_requirement_awaits_decision, final).
result_kind(left_to_assessment_under_article_2_1, final).
result_kind(required(_), final).
result_kind(complete, final).
result_kind(incomplete, final).
result_kind(none_outstanding, final).
result_kind(outstanding(_), final).
result_kind(selection_requirements_met, final).
result_kind(contracting_permitted_by_exception(_), final).
result_kind(selection_requirements_not_met(_), final).
result_kind(lead_tlpt_authority, final).
result_kind(tlpt_authority_of_the_financial_entity, final).

has_kind(Result) :-
    result_kind(Result, _).

citations_misfit(status, [_|_]).
citations_misfit(final, []).

test(no_answer_breaks_the_citation_rule, fail) :-
    subject_answer(_, _, Result, Citations),
    result_kind(Result, ResultKind),
    citations_misfit(ResultKind, Citations).
test(no_citation_is_written_twice, fail) :-
    subject_answer(_, _, _, Citations),
    clausal_msort(Citations, AllSorted),
    sort(Citations, Deduplicated),
    length(AllSorted, AllLength),
    length(Deduplicated, DistinctLength),
    AllLength > DistinctLength.
test(complete_and_outstanding_never_contradict, fail) :-
    duty_pair(_, CompleteResult, OutstandingResult),
    contradiction(CompleteResult, OutstandingResult).
test(no_outstanding_duty_lies_outside_the_required_list, fail) :-
    dora_tlpt_identification_and_organisation_subject(Subject),
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile),
    tlpt_organisation_duties_outstanding(Profile, outstanding(Outstanding), _),
    tlpt_organisation_duties_required(Profile, required(Required), _),
    subtract(Outstanding, Required, [_|_]).

recorded_key(CitedKey) :-
    citation(CitedKey, _).

item_cited(item(_, _, [_|_])).

duty_pair(Subject, CompleteResult, OutstandingResult) :-
    dora_tlpt_identification_and_organisation_subject(Subject),
    dora_tlpt_identification_and_organisation_profile_for(Subject, Profile),
    tlpt_organisation_duties_complete(Profile, CompleteResult, _),
    tlpt_organisation_duties_outstanding(Profile, OutstandingResult, _).

contradiction(complete, outstanding(_)).
contradiction(incomplete, none_outstanding).

cp_test_names([totality_every_subject_classifies, determinism_every_query_answers_each_subject_exactly_once, determinism_the_input_check_answers_each_subject_once, every_answer_has_a_known_kind, every_cited_key_is_recorded, justification_every_checklist_item_carries_citations, complete_and_none_outstanding_agree_somewhere, an_outstanding_duty_is_a_required_duty_somewhere]).
cp_test_fail_names([no_answer_breaks_the_citation_rule, no_citation_is_written_twice, complete_and_outstanding_never_contradict, no_outstanding_duty_lies_outside_the_required_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
