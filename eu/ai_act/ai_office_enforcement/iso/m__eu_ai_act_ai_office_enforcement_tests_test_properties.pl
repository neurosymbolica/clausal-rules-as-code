% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_ai_office_enforcement_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(library(reif), [memberd_t/3]).
:- use_module(m__eu_ai_act_ai_office_enforcement_ai_office_enforcement, [decide_ai_office_enforcement/2, ai_office_enforcement_status_values/1]).
:- use_module(m__eu_ai_act_ai_office_enforcement_kernel, [ai_office_enforcement_input_problems/2]).
:- use_module(m__eu_ai_act_ai_office_enforcement_citations, [citation/2]).
:- use_module(m__eu_ai_act_ai_office_enforcement_fixtures, [ai_office_enforcement_subject/1, ai_office_enforcement_profile_for/2]).

listed_query(information_request_content).
listed_query(inspection_information).
listed_query(inspection_power).
listed_query(investigation_step).
listed_query(commitments_decision).
listed_query(commitment_proceedings_reopening).
listed_query(non_compliance_procedure).
listed_query(measures_description_duty).
listed_query(fine_tier).
listed_query(periodic_penalty_payment).
listed_query(limitation_period_start).
listed_query(file_access).
listed_query(decision_publication).

subject_verdict(Subject, Verdict) :-
    ai_office_enforcement_subject(Subject),
    ai_office_enforcement_profile_for(Subject, Request),
    decide_ai_office_enforcement(Request, Verdict).

verdict_shape_ok(ai_office_enforcement_verdict(_, Result, Citations)) :-
    ai_office_enforcement_status_values(Values),
    memberd_t(Result, Values, IsFinal),
    citations_shape(IsFinal, Result, Citations).

citations_shape(true, _, [Citation|Citations]) :-
    maplist(recorded_citation, [Citation|Citations]).
citations_shape(false, Result, []) :-
    status_compound(Result).

status_compound(indeterminate([_])).
status_compound(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)])).
status_compound(input_problems([_|_])).

recorded_citation(cite(Key)) :-
    citation(Key, _).

test(totality_every_subject_classifies) :-
    findall(Subject, ai_office_enforcement_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_verdict(Subject, _), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject, subject_verdict(Subject, _), ClassifiedSubjects),
    clausal_msort(ClassifiedSubjects, Sorted),
    sort(ClassifiedSubjects, Sorted).
test(every_verdict_is_well_formed) :-
    findall(Verdict, subject_verdict(_, Verdict), Verdicts),
    Verdicts = [_|_],
    maplist(verdict_shape_ok, Verdicts).
test(before_the_date_every_query_is_not_applicable) :-
    findall(Result, dated_before_answer(_, Result), Results),
    Results = [_|_],
    sort(Results, [not_applicable_on_date]).
test(an_empty_profile_asks_one_key_in_every_query) :-
    findall(Query - Result, empty_profile_answer(Query, Result), Answers),
    length(Answers, 13),
    maplist(indeterminate_answer, Answers).
test(an_input_problem_wins_in_every_query) :-
    findall(Result, input_problem_answer(Result), Results),
    length(Results, 13),
    sort(Results, [input_problems([unknown_key(foo)])]).

test(a_final_answer_without_citations_is_malformed, fail) :-
    verdict_shape_ok(ai_office_enforcement_verdict(inspection_power, officials_may_seal, [])).
test(an_unrecorded_citation_is_malformed, fail) :-
    verdict_shape_ok(ai_office_enforcement_verdict(inspection_power, officials_may_seal, [cite(art_75a_4_e)])).
test(a_status_compound_with_citations_is_malformed, fail) :-
    verdict_shape_ok(ai_office_enforcement_verdict(fine_tier, indeterminate([conduct_to_be_fined]), [cite(eu_reg_2024_1689_art_75c_4)])).

dated_before_answer(Query, Result) :-
    ai_office_enforcement_subject(Subject),
    ai_office_enforcement_profile_for(Subject, ai_office_enforcement_request(_, Profile, _)),
    ai_office_enforcement_input_problems(Profile, []),
    listed_query(Query),
    decide_ai_office_enforcement(ai_office_enforcement_request(Query, Profile, date(2026, 8, 1)), ai_office_enforcement_verdict(Query, Result, _)).

empty_profile_answer(Query, Result) :-
    listed_query(Query),
    decide_ai_office_enforcement(ai_office_enforcement_request(Query, [], date(2026, 9, 1)), ai_office_enforcement_verdict(Query, Result, _)).

indeterminate_answer(_ - indeterminate([_])).

input_problem_answer(Result) :-
    listed_query(Query),
    decide_ai_office_enforcement(ai_office_enforcement_request(Query, [attribute(foo, true)], date(2026, 9, 1)), ai_office_enforcement_verdict(Query, Result, _)).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, every_verdict_is_well_formed, before_the_date_every_query_is_not_applicable, an_empty_profile_asks_one_key_in_every_query, an_input_problem_wins_in_every_query]).
cp_test_fail_names([a_final_answer_without_citations_is_malformed, an_unrecorded_citation_is_malformed, a_status_compound_with_citations_is_malformed]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
