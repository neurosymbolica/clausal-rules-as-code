% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_market_surveillance_procedures_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_market_surveillance_procedures, [market_surveillance_procedures_status_values/1]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_fixtures, [market_surveillance_procedures_subject/1, market_surveillance_procedures_assess/2]).

subject_set(SubjectSet) :-
    findall(Subject, market_surveillance_procedures_subject(Subject), Subjects),
    sort(Subjects, SubjectSet).

verdict_count(Subject, Subject - Count) :-
    findall(Verdict, market_surveillance_procedures_assess(Subject, Verdict), Verdicts),
    length(Verdicts, Count).

count_is_one(_ - 1).

all_verdicts(Verdicts) :-
    subject_set(SubjectSet),
    findall(Verdict, (member(Subject, SubjectSet), market_surveillance_procedures_assess(Subject, Verdict)), Verdicts).

vocabulary_keys([eu_reg_2024_1689_art_113, eu_reg_2024_1689_art_113_c, eu_reg_2024_1689_art_113_c_i, eu_reg_2024_1689_art_113_c_ii, eu_reg_2024_1689_art_79_1, eu_reg_2024_1689_art_79_2, eu_reg_2024_1689_art_79_4, eu_reg_2024_1689_art_79_5, eu_reg_2024_1689_art_79_8, eu_reg_2024_1689_art_80_1, eu_reg_2024_1689_art_80_2, eu_reg_2024_1689_art_80_4, eu_reg_2024_1689_art_80_5, eu_reg_2024_1689_art_80_6, eu_reg_2024_1689_art_80_7, eu_reg_2024_1689_art_81_1, eu_reg_2024_1689_art_82_1, eu_reg_2024_1689_art_82_2, eu_reg_2024_1689_art_83_1, eu_reg_2024_1689_art_83_1_a, eu_reg_2024_1689_art_83_1_b, eu_reg_2024_1689_art_83_1_c, eu_reg_2024_1689_art_83_1_d, eu_reg_2024_1689_art_83_1_e, eu_reg_2024_1689_art_83_1_f, eu_reg_2024_1689_art_83_1_g, eu_reg_2024_1689_art_83_2]).

citation_in_vocabulary(cite(Key)) :-
    vocabulary_keys(Keys),
    member(Key, Keys).

set_like(Citations) :-
    sort(Citations, Sorted),
    length(Citations, Length),
    length(Sorted, Length).

basis_item(outside_fact(Key, attested(Value, attestation(_Attestor, _Moment, _Reason, _Evidence)))) :-
    atom(Key),
    member(Value, [true, false]).

well_shaped(market_surveillance_procedures_verdict(Result, Basis, Citations)) :-
    atom(Result),
    market_surveillance_procedures_status_values(StatusValues),
    member(Result, StatusValues),
    Citations = [_|_],
    set_like(Citations),
    maplist(citation_in_vocabulary, Citations),
    maplist(basis_item, Basis).
well_shaped(market_surveillance_procedures_verdict(Result, [], [])) :-
    compound(Result),
    not_final(Result).

not_final(indeterminate([Key])) :-
    atom(Key).
not_final(needs_legal_review(_Reason, [_|_])).
not_final(input_problems([_|_])).

test(totality_and_determinism_every_subject_has_one_verdict) :-
    subject_set(SubjectSet),
    maplist(verdict_count, SubjectSet, Counts),
    maplist(count_is_one, Counts).
test(the_subject_set_is_not_vacuous) :-
    subject_set(SubjectSet),
    length(SubjectSet, Count),
    Count >= 50.
test(every_verdict_is_well_shaped) :-
    all_verdicts(Verdicts),
    maplist(well_shaped, Verdicts).
test(every_final_route_atom_is_reached_by_some_subject) :-
    all_verdicts(Verdicts),
    findall(Result, (member(market_surveillance_procedures_verdict(Result, _, _), Verdicts), atom(Result)), Results),
    sort(Results, Reached),
    market_surveillance_procedures_status_values(StatusValues),
    clausal_msort(StatusValues, Sorted),
    Reached == Sorted.

test(a_malformed_verdict_is_not_well_shaped, fail) :-
    well_shaped(market_surveillance_procedures_verdict(indeterminate, [], [])).
test(a_not_final_answer_with_citations_is_not_well_shaped, fail) :-
    well_shaped(market_surveillance_procedures_verdict(indeterminate([high_risk_classification]), [], [cite(eu_reg_2024_1689_art_82_1)])).
test(a_shortened_citation_is_outside_the_vocabulary, fail) :-
    citation_in_vocabulary(cite(art_79_2)).

cp_test_names([totality_and_determinism_every_subject_has_one_verdict, the_subject_set_is_not_vacuous, every_verdict_is_well_shaped, every_final_route_atom_is_reached_by_some_subject]).
cp_test_fail_names([a_malformed_verdict_is_not_well_shaped, a_not_final_answer_with_citations_is_not_well_shaped, a_shortened_citation_is_outside_the_vocabulary]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
