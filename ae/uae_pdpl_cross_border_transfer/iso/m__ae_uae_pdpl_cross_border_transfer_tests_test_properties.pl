% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_cross_border_transfer_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(library(pairs), [pairs_values/2]).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_uae_pdpl_cross_border_transfer, [decide_uae_pdpl_cross_border_transfer/2, pdpl_transfer_route_available/3, uae_pdpl_cross_border_transfer_status_values/1]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_fixtures, [uae_pdpl_cross_border_transfer_subject/1, uae_pdpl_cross_border_transfer_profile_for/2]).

subject_classifies(Subject) :-
    uae_pdpl_cross_border_transfer_subject(Subject),
    uae_pdpl_cross_border_transfer_profile_for(Subject, Profile),
    decide_uae_pdpl_cross_border_transfer(Profile, _Verdict).

subject_answer_count(Subject, Count) :-
    uae_pdpl_cross_border_transfer_profile_for(Subject, Profile),
    findall(Verdict, decide_uae_pdpl_cross_border_transfer(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

subject_result(Subject, Result, Citations) :-
    uae_pdpl_cross_border_transfer_subject(Subject),
    uae_pdpl_cross_border_transfer_profile_for(Subject, Profile),
    pdpl_transfer_route_available(Profile, Result, Citations).

result_kind(routes_open(_), final).
result_kind(none_open, final).
result_kind(not_in_force, final).
result_kind(indeterminate(_), not_final).
result_kind(needs_legal_review(_, _), not_final).
result_kind(input_problems(_), not_final).

vocabulary_citation(cite(uae_pdpl_art_22)).
vocabulary_citation(cite(uae_pdpl_art_22_1)).
vocabulary_citation(cite(uae_pdpl_art_22_2)).
vocabulary_citation(cite(uae_pdpl_art_23_1)).
vocabulary_citation(cite(uae_pdpl_art_23_1_a)).
vocabulary_citation(cite(uae_pdpl_art_23_1_b)).
vocabulary_citation(cite(uae_pdpl_art_23_1_c)).
vocabulary_citation(cite(uae_pdpl_art_23_1_d)).
vocabulary_citation(cite(uae_pdpl_art_23_1_e)).
vocabulary_citation(cite(uae_pdpl_art_23_1_f)).
vocabulary_citation(cite(uae_pdpl_art_2_2)).
vocabulary_citation(cite(uae_pdpl_art_2_2_g)).
vocabulary_citation(cite(uae_pdpl_art_31)).

route_rank(destination_protection_legislation, 1).
route_rank(data_protection_agreement, 2).
route_rank(contract_with_decree_law_measures, 3).
route_rank(explicit_consent, 4).
route_rank(judicial_obligations_and_rights, 5).
route_rank(contract_with_or_for_data_subject, 6).
route_rank(international_judicial_cooperation, 7).
route_rank(public_interest, 8).

non_empty_list([_|_]).

citations_written_once(Citations) :-
    clausal_msort(Citations, Ordered),
    sort(Citations, Ordered).

strictly_increasing([]).
strictly_increasing([_]).
strictly_increasing([First, Second|Rest]) :-
    First < Second,
    strictly_increasing([Second|Rest]).

routes_in_text_order([Route|Routes]) :-
    maplist(route_rank, [Route|Routes], Ranks),
    strictly_increasing(Ranks).

result_status_name(Result, Name) :-
    functor(Result, Name, _).

status_in_table(StatusValues, Name) :-
    member(Name, StatusValues).

test(totality_every_subject_classifies) :-
    findall(Subject, uae_pdpl_cross_border_transfer_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    SubjectSet = [_|_],
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Subject - Count, (uae_pdpl_cross_border_transfer_subject(Subject), subject_answer_count(Subject, Count)), Pairs),
    Pairs = [_|_],
    pairs_values(Pairs, Counts),
    sort(Counts, [1]).
test(non_final_results_carry_no_citations) :-
    findall(Citations, (subject_result(_, Result, Citations), result_kind(Result, not_final)), CitationLists),
    sort(CitationLists, [[]]).
test(final_results_carry_vocabulary_citations_each_once) :-
    findall(Citations, (subject_result(_, Result, Citations), result_kind(Result, final)), CitationLists),
    CitationLists = [_|_],
    maplist(non_empty_list, CitationLists),
    maplist(citations_written_once, CitationLists),
    append(CitationLists, AllCitations),
    maplist(vocabulary_citation, AllCitations).
test(open_routes_are_listed_once_in_text_order) :-
    findall(Routes, subject_result(_, routes_open(Routes), _), RouteLists),
    RouteLists = [_|_],
    maplist(routes_in_text_order, RouteLists).
test(every_result_status_is_in_the_status_table) :-
    uae_pdpl_cross_border_transfer_status_values(StatusValues),
    findall(Name, (subject_result(_, Result, _), result_status_name(Result, Name)), Names),
    Names = [_|_],
    sort(Names, NameSet),
    maplist(status_in_table(StatusValues), NameSet).
test(opening_a_second_route_keeps_the_first) :-
    subject_result(destination_legislation_route_open, routes_open([First]), _),
    subject_result(public_interest_route_open, routes_open([Second]), _),
    subject_result(destination_legislation_and_public_interest_routes_open, routes_open(Both), _),
    Both == [First, Second].

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, non_final_results_carry_no_citations, final_results_carry_vocabulary_citations_each_once, open_routes_are_listed_once_in_text_order, every_result_status_is_in_the_status_table, opening_a_second_route_keeps_the_first]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
