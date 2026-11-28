% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_25_26_interface_and_ads_order_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [subtract/3, clausal_msort/2]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_dsa_arts_25_26_interface_and_ads_order, [decide_dsa_arts_25_26_interface_and_ads_order/2, dsa_arts_25_26_interface_and_ads_order_status_values/1, section_3_application_status/4, art_25_interface_design_status/4, art_26_1_advertisement_transparency_status/4, art_26_2_commercial_communications_status/4, art_26_3_profiling_advertising_status/4]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_fixtures, [dsa_arts_25_26_interface_and_ads_order_subject/1, dsa_arts_25_26_interface_and_ads_order_profile_for/2]).

status_query(section_3_application_status).
status_query(art_25_interface_design_status).
status_query(art_26_1_advertisement_transparency_status).
status_query(art_26_2_commercial_communications_status).
status_query(art_26_3_profiling_advertising_status).

subject_classifies(Subject) :-
    dsa_arts_25_26_interface_and_ads_order_subject(Subject),
    dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile),
    decide_dsa_arts_25_26_interface_and_ads_order(Profile, _Verdict).

subject_verdict_count(Subject, Count) :-
    dsa_arts_25_26_interface_and_ads_order_subject(Subject),
    dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile),
    findall(Verdict, decide_dsa_arts_25_26_interface_and_ads_order(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

query_answer_count(Subject, Query, Count) :-
    dsa_arts_25_26_interface_and_ads_order_subject(Subject),
    dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile),
    status_query(Query),
    findall(Result - Basis - Citations, call(Query, Profile, Result, Basis, Citations), Answers),
    length(Answers, Count).

subject_answer(Subject, Query, Result, Basis, Citations) :-
    dsa_arts_25_26_interface_and_ads_order_subject(Subject),
    dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile),
    status_query(Query),
    call(Query, Profile, Result, Basis, Citations).

final_result_citations(Result, SortedCitations) :-
    subject_answer(_, _, Result, _, Citations),
    atom(Result),
    clausal_msort(Citations, SortedCitations).

test(totality_every_subject_classifies) :-
    findall(Subject, dsa_arts_25_26_interface_and_ads_order_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject - Count, subject_verdict_count(Subject, Count), Counts),
    findall(Subject - 1, dsa_arts_25_26_interface_and_ads_order_subject(Subject), Expected),
    Counts == Expected.
test(determinism_every_query_answers_each_subject_once) :-
    findall(Subject - Query - Count, query_answer_count(Subject, Query, Count), Counts),
    findall(Subject - Query - 1, (dsa_arts_25_26_interface_and_ads_order_subject(Subject), status_query(Query)), Expected),
    Counts == Expected.
test(section_3_not_applicable_names_the_outside_fact) :-
    subject_answer(micro_enterprise_not_designated, section_3_application_status, section_3_not_applicable, [outside_fact(designated_as_very_large_online_platform, attested(false, _))], _).
test(a_present_designation_read_elsewhere_leaves_basis_empty) :-
    subject_answer(micro_enterprise_designated, section_3_application_status, section_3_applies, [], _).
test(a_final_answer_cites) :-
    subject_answer(large_platform_all_duties_met, art_26_3_profiling_advertising_status, art_26_3_presentation_not_prohibited, _, [_|_]).
test(several_routes_reach_the_same_final_result) :-
    findall(Subject, subject_answer(Subject, art_26_1_advertisement_transparency_status, art_26_1_transparency_not_required, _, _), Subjects),
    Subjects = [_, _|_].
test(every_verdict_is_in_the_status_table) :-
    findall(Status, (dsa_arts_25_26_interface_and_ads_order_subject(Subject), dsa_arts_25_26_interface_and_ads_order_profile_for(Subject, Profile), decide_dsa_arts_25_26_interface_and_ads_order(Profile, dsa_arts_25_26_interface_and_ads_order_verdict(Status, _))), Statuses),
    sort(Statuses, DistinctStatuses),
    dsa_arts_25_26_interface_and_ads_order_status_values(StatusValues),
    subtract(DistinctStatuses, StatusValues, Outside),
    Outside == [],
    sort(StatusValues, DistinctStatuses).

test(basis_names_the_outside_fact_only_for_section_3_not_applicable, fail) :-
    subject_answer(_, _, Result, [_|_], _),
    dif(Result, section_3_not_applicable).
test(a_final_answer_always_cites, fail) :-
    subject_answer(_, _, Result, _, []),
    atom(Result).
test(an_answer_that_is_not_final_cites_nothing, fail) :-
    subject_answer(_, _, Result, _, [_|_]),
    compound(Result).
test(an_answer_that_is_not_final_has_an_empty_basis, fail) :-
    subject_answer(_, _, Result, [_|_], _),
    compound(Result).
test(each_final_result_keeps_one_citation_set, fail) :-
    findall(Result - Citations, final_result_citations(Result, Citations), Pairs),
    member(Result - FirstCitations, Pairs),
    member(Result - SecondCitations, Pairs),
    dif(FirstCitations, SecondCitations).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, determinism_every_query_answers_each_subject_once, section_3_not_applicable_names_the_outside_fact, a_present_designation_read_elsewhere_leaves_basis_empty, a_final_answer_cites, several_routes_reach_the_same_final_result, every_verdict_is_in_the_status_table]).
cp_test_fail_names([basis_names_the_outside_fact_only_for_section_3_not_applicable, a_final_answer_always_cites, an_answer_that_is_not_final_cites_nothing, an_answer_that_is_not_final_has_an_empty_basis, each_final_result_keeps_one_citation_set]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
