% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(clausal_lists_extra, [clausal_is_list/1]).
:- use_module(m__eu_procurement_selection_criteria_article_58_selection_criteria_article_58, [decide_selection_criteria_article_58/2, requirement_permission/5, requirement_fulfilment/5, requirement_standing/5, selection_permission_verdict/4, selection_qualification_verdict/4, selection_checklist/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_fixtures, [selection_criteria_article_58_subject/1, selection_criteria_article_58_profile_for/2]).

subject_classifies(Subject) :-
    selection_criteria_article_58_subject(Subject),
    selection_criteria_article_58_profile_for(Subject, Requirements),
    decide_selection_criteria_article_58(Requirements, _Verdict).

fixture_instance(Subject, Position, RequirementKind, Profile) :-
    selection_criteria_article_58_subject(Subject),
    selection_criteria_article_58_profile_for(Subject, Requirements),
    nth1(Position, Requirements, requirement(RequirementKind, Profile)).

query_answer(permission, Profile, RequirementKind, Result, Basis, Citations) :-
    requirement_permission(Profile, RequirementKind, Result, Basis, Citations).
query_answer(fulfilment, Profile, RequirementKind, Result, Basis, Citations) :-
    requirement_fulfilment(Profile, RequirementKind, Result, Basis, Citations).
query_answer(standing, Profile, RequirementKind, Result, Basis, Citations) :-
    requirement_standing(Profile, RequirementKind, Result, Basis, Citations).

instance_answer_count(Query, Count) :-
    member(Query, [permission, fulfilment, standing]),
    fixture_instance(_, _, RequirementKind, Profile),
    findall(Result - Basis - Citations, query_answer(Query, Profile, RequirementKind, Result, Basis, Citations), Answers),
    length(Answers, Count).

subject_answer_count(Count) :-
    selection_criteria_article_58_subject(Subject),
    selection_criteria_article_58_profile_for(Subject, Requirements),
    subject_query_count(Requirements, Count).

subject_query_count(Requirements, Count) :-
    findall(Verdict, decide_selection_criteria_article_58(Requirements, Verdict), Verdicts),
    length(Verdicts, Count).
subject_query_count(Requirements, Count) :-
    findall(Verdict - Deciding - Citations, selection_permission_verdict(Requirements, Verdict, Deciding, Citations), Answers),
    length(Answers, Count).
subject_query_count(Requirements, Count) :-
    findall(Verdict - Deciding - Citations, selection_qualification_verdict(Requirements, Verdict, Deciding, Citations), Answers),
    length(Answers, Count).
subject_query_count(Requirements, Count) :-
    findall(ChecklistRows, selection_checklist(Requirements, ChecklistRows), Answers),
    length(Answers, Count).

turnover_result(RequiredEuroCents, Result) :-
    requirement_permission([attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, true), attribute(related_and_proportionate_to_subject_matter, true), attribute(required_minimum_yearly_turnover_euro_cents, RequiredEuroCents), attribute(turnover_reference_value_euro_cents, 100), attribute(turnover_excess_duly_justified, false), attribute(turnover_main_reasons_indicated, false)], minimum_yearly_turnover, Result, _, _).

test(totality_every_subject_classifies) :-
    findall(Subject, selection_criteria_article_58_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_query_has_exactly_one_answer) :-
    findall(Count, subject_answer_count(Count), Counts),
    sort(Counts, [1]).
test(determinism_every_instance_query_has_exactly_one_answer) :-
    findall(Query - Count, instance_answer_count(Query, Count), Pairs),
    pairs_values(Pairs, Counts),
    sort(Counts, [1]).
test(some_final_answer_carries_its_kind_citations) :-
    fixture_instance(register_met, 1, RequirementKind, Profile),
    query_answer(permission, Profile, RequirementKind, permitted, [all_conditions_met], [_|_]).
test(some_status_answer_carries_no_citation) :-
    fixture_instance(register_notice_absent, 1, RequirementKind, Profile),
    query_answer(permission, Profile, RequirementKind, indeterminate(_), [], []).
test(a_refused_permission_gives_a_refused_standing) :-
    fixture_instance(services_authorisation_not_needed, 1, RequirementKind, Profile),
    requirement_standing(Profile, RequirementKind, not_permitted, [outside_services_authorisation_rule], _).
test(the_checklist_has_a_row_per_instance) :-
    selection_criteria_article_58_profile_for(ranked_not_met_first, Requirements),
    selection_checklist(Requirements, ChecklistRows),
    length(ChecklistRows, 2).
test(monotone_within_the_ceiling) :-
    findall(Result, (between(0, 200, RequiredEuroCents), turnover_result(RequiredEuroCents, Result)), Results),
    length(Results, 201),
    sort(Results, [permitted]).
test(monotone_over_the_ceiling) :-
    findall(Result, (between(201, 260, RequiredEuroCents), turnover_result(RequiredEuroCents, Result)), Results),
    length(Results, 60),
    sort(Results, [not_permitted]).

test(no_final_answer_lacks_citations, fail) :-
    member(Query, [permission, fulfilment, standing]),
    fixture_instance(_, _, RequirementKind, Profile),
    query_answer(Query, Profile, RequirementKind, _, [_], []).
test(no_status_answer_carries_citations, fail) :-
    member(Query, [permission, fulfilment, standing]),
    fixture_instance(_, _, RequirementKind, Profile),
    query_answer(Query, Profile, RequirementKind, _, [], [_|_]).
test(no_refused_permission_gives_another_standing, fail) :-
    fixture_instance(_, _, RequirementKind, Profile),
    requirement_permission(Profile, RequirementKind, not_permitted, _, _),
    requirement_standing(Profile, RequirementKind, Standing, _, _),
    dif(Standing, not_permitted).
test(no_checklist_row_count_differs_from_the_list, fail) :-
    selection_criteria_article_58_subject(Subject),
    selection_criteria_article_58_profile_for(Subject, Requirements),
    selection_checklist(Requirements, ChecklistRows),
    clausal_is_list(ChecklistRows),
    length(ChecklistRows, RowCount),
    length(Requirements, RequirementCount),
    RowCount =\= RequirementCount.

cp_test_names([totality_every_subject_classifies, determinism_every_subject_query_has_exactly_one_answer, determinism_every_instance_query_has_exactly_one_answer, some_final_answer_carries_its_kind_citations, some_status_answer_carries_no_citation, a_refused_permission_gives_a_refused_standing, the_checklist_has_a_row_per_instance, monotone_within_the_ceiling, monotone_over_the_ceiling]).
cp_test_fail_names([no_final_answer_lacks_citations, no_status_answer_carries_citations, no_refused_permission_gives_another_standing, no_checklist_row_count_differs_from_the_list]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
