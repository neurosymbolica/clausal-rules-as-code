% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ctpp_designation_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ctpp_designation_dora_ctpp_designation, [decide_dora_ctpp_designation/2, ctpp_designation_criteria_status/3, ctpp_step_1_indicators/3, ctpp_lead_overseer/3, ctpp_designated_provider_duties/3]).
:- use_module(m__eu_dora_ctpp_designation_kernel, [dora_ctpp_designation_input_problems/2]).
:- use_module(m__eu_dora_ctpp_designation_fixtures, [dora_ctpp_designation_subject/1, dora_ctpp_designation_profile_for/2]).

subject_set(SubjectSet) :-
    findall(Subject, dora_ctpp_designation_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

subject_classifies(Subject) :-
    dora_ctpp_designation_subject(Subject),
    dora_ctpp_designation_profile_for(Subject, Profile),
    decide_dora_ctpp_designation(Profile, _Verdict).

single_answer_subject(Query, Subject) :-
    dora_ctpp_designation_subject(Subject),
    dora_ctpp_designation_profile_for(Subject, Profile),
    findall(Result - Citations, call(Query, Profile, Result, Citations), Answers),
    length(Answers, 1).

single_problem_list_subject(Subject) :-
    dora_ctpp_designation_subject(Subject),
    dora_ctpp_designation_profile_for(Subject, Profile),
    findall(Problems, dora_ctpp_designation_input_problems(Profile, Problems), Answers),
    length(Answers, 1).

final_answer(designation_not_applicable(_)).
final_answer(not_an_ict_third_party_service_provider).
final_answer(step_1_sub_criteria_not_fulfilled).
final_answer(step_1_sub_criteria_fulfilled).
final_answer(step_1_indicators(_)).
final_answer(lead_overseer(_)).
final_answer(lead_overseer_tied(_)).
final_answer(not_designated_as_critical).
final_answer(required([_|_])).

answer_shape(indeterminate([MissingKey]), []) :-
    atom(MissingKey).
answer_shape(input_problems([_|_]), []).
answer_shape(Result, [_|_]) :-
    final_answer(Result).

well_shaped_subject(Query, Subject) :-
    dora_ctpp_designation_subject(Subject),
    dora_ctpp_designation_profile_for(Subject, Profile),
    call(Query, Profile, Result, Citations),
    answer_shape(Result, Citations).

distinct_citations_subject(Query, Subject) :-
    dora_ctpp_designation_subject(Subject),
    dora_ctpp_designation_profile_for(Subject, Profile),
    call(Query, Profile, _Result, Citations),
    sort(Citations, DistinctCitations),
    length(Citations, CitationCount),
    length(DistinctCitations, DistinctCount),
    CitationCount =:= DistinctCount.

query_holds_for_every_subject(Property, Query) :-
    subject_set(SubjectSet),
    findall(Subject, call(Property, Query, Subject), Subjects),
    sort(Subjects, SubjectSet).

test(totality_every_subject_classifies) :-
    subject_set(SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_of_the_criteria_status) :-
    query_holds_for_every_subject(single_answer_subject, ctpp_designation_criteria_status).
test(determinism_of_the_indicators) :-
    query_holds_for_every_subject(single_answer_subject, ctpp_step_1_indicators).
test(determinism_of_the_lead_overseer) :-
    query_holds_for_every_subject(single_answer_subject, ctpp_lead_overseer).
test(determinism_of_the_duties) :-
    query_holds_for_every_subject(single_answer_subject, ctpp_designated_provider_duties).
test(determinism_of_the_input_check) :-
    subject_set(SubjectSet),
    findall(Subject, single_problem_list_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).
test(criteria_answers_are_well_shaped) :-
    query_holds_for_every_subject(well_shaped_subject, ctpp_designation_criteria_status).
test(indicator_answers_are_well_shaped) :-
    query_holds_for_every_subject(well_shaped_subject, ctpp_step_1_indicators).
test(lead_overseer_answers_are_well_shaped) :-
    query_holds_for_every_subject(well_shaped_subject, ctpp_lead_overseer).
test(duty_answers_are_well_shaped) :-
    query_holds_for_every_subject(well_shaped_subject, ctpp_designated_provider_duties).
test(criteria_citations_are_written_once) :-
    query_holds_for_every_subject(distinct_citations_subject, ctpp_designation_criteria_status).
test(indicator_citations_are_written_once) :-
    query_holds_for_every_subject(distinct_citations_subject, ctpp_step_1_indicators).
test(the_indicators_do_not_read_the_type) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, BaseProfile),
    dora_ctpp_designation_profile_for(financial_entity_provider, ExcludedProfile),
    ctpp_step_1_indicators(BaseProfile, BaseResult, _BaseCitations),
    ctpp_step_1_indicators(ExcludedProfile, ExcludedResult, _ExcludedCitations),
    BaseResult == ExcludedResult.
test(the_indicators_do_not_read_the_exclusions) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, BaseProfile),
    dora_ctpp_designation_profile_for(single_member_state_provider, ExcludedProfile),
    ctpp_step_1_indicators(BaseProfile, BaseResult, _BaseCitations),
    ctpp_step_1_indicators(ExcludedProfile, ExcludedResult, _ExcludedCitations),
    BaseResult == ExcludedResult.
test(the_lead_overseer_reads_only_the_three_sums) :-
    dora_ctpp_designation_profile_for(fulfilling_provider, BaseProfile),
    dora_ctpp_designation_profile_for(not_an_ict_provider, OtherProfile),
    ctpp_lead_overseer(BaseProfile, BaseResult, _BaseCitations),
    ctpp_lead_overseer(OtherProfile, OtherResult, _OtherCitations),
    BaseResult == OtherResult.

cp_test_names([totality_every_subject_classifies, determinism_of_the_criteria_status, determinism_of_the_indicators, determinism_of_the_lead_overseer, determinism_of_the_duties, determinism_of_the_input_check, criteria_answers_are_well_shaped, indicator_answers_are_well_shaped, lead_overseer_answers_are_well_shaped, duty_answers_are_well_shaped, criteria_citations_are_written_once, indicator_citations_are_written_once, the_indicators_do_not_read_the_type, the_indicators_do_not_read_the_exclusions, the_lead_overseer_reads_only_the_three_sums]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
