% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_compensation_and_liability_tests_test_properties, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_gdpr_compensation_and_liability, [compensation_liability/4, decide_gdpr_compensation_and_liability/2, gdpr_compensation_and_liability_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_fixtures, [gdpr_compensation_and_liability_subject/1, gdpr_compensation_and_liability_profile_for/2]).

subject_classifies(Subject) :-
    gdpr_compensation_and_liability_subject(Subject),
    gdpr_compensation_and_liability_profile_for(Subject, Profile),
    decide_gdpr_compensation_and_liability(Profile, _Verdict).

subject_answer_count(Subject, Count) :-
    gdpr_compensation_and_liability_subject(Subject),
    gdpr_compensation_and_liability_profile_for(Subject, Profile),
    findall(Verdict, decide_gdpr_compensation_and_liability(Profile, Verdict), Verdicts),
    length(Verdicts, Count).

grid_profile(Profile) :-
    member(Role, [absent, controller, processor]),
    member(Involved, [absent, true, false]),
    member(Breached, [absent, true, false]),
    member(Acted, [absent, true, false]),
    member(Damage, [absent, true, false, unsure]),
    member(Statement, [absent, attested(true, attestation(host, moment, reason, none)), attested(false, attestation(host, moment, reason, none))]),
    present_attributes([party_role - Role, involved_in_the_processing - Involved, processor_breached_obligations_directed_to_processors - Breached, processor_acted_outside_or_contrary_to_lawful_instructions - Acted, damage_suffered - Damage, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true, not_in_any_way_responsible_for_the_event - Statement], Profile).

present_attributes([], []).
present_attributes([_ - absent|Pairs], Attributes) :-
    present_attributes(Pairs, Attributes).
present_attributes([Key - Value|Pairs], [attribute(Key, Value)|Attributes]) :-
    dif(Value, absent),
    present_attributes(Pairs, Attributes).

non_final(indeterminate(_)).
non_final(needs_legal_review(_, _)).
non_final(input_problems(_)).

test(totality_every_subject_classifies) :-
    findall(Subject, gdpr_compensation_and_liability_subject(Subject), Subjects),
    sort(Subjects, SubjectSet),
    findall(Subject, subject_classifies(Subject), ClassifiedSubjects),
    sort(ClassifiedSubjects, SubjectSet).
test(determinism_every_subject_has_exactly_one_verdict) :-
    findall(Count, subject_answer_count(_Subject, Count), Counts),
    sort(Counts, [1]).
test(every_grid_profile_has_exactly_one_answer) :-
    findall(Count, (grid_profile(Profile), findall(Result, compensation_liability(Profile, Result, _Basis, _Citations), Results), length(Results, Count)), Counts),
    length(Counts, 972),
    sort(Counts, [1]).
test(a_false_judgement_gives_right_not_established) :-
    findall(Result, (grid_profile(Profile), member(attribute(damage_suffered, false), Profile), compensation_liability(Profile, Result, _Basis, _Citations)), Results),
    sort(Results, [right_not_established]).
test(an_unsure_judgement_is_referred_somewhere_in_the_grid) :-
    grid_profile(Profile),
    member(attribute(damage_suffered, unsure), Profile),
    compensation_liability(Profile, needs_legal_review(open_textured(damage_suffered, cite(eu_reg_2016_679_art_82_1)), _Context), [], []).
test(a_missing_key_list_names_one_key) :-
    findall(Length, (grid_profile(Profile), compensation_liability(Profile, indeterminate(Keys), _Basis, _Citations), length(Keys, Length)), Lengths),
    sort(Lengths, [1]).
test(citations_are_the_three_canonical_keys) :-
    findall(Citation, (grid_profile(Profile), compensation_liability(Profile, _Result, _Basis, Citations), member(Citation, Citations)), AllCitations),
    sort(AllCitations, CitationSet),
    CitationSet == [cite(eu_reg_2016_679_art_82_1), cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)].
test(every_final_result_occurs_in_the_grid) :-
    findall(Result, (grid_profile(Profile), compensation_liability(Profile, Result, _Basis, _Citations), atom(Result)), Results),
    sort(Results, ResultSet),
    gdpr_compensation_and_liability_status_values(FinalResults),
    sort(FinalResults, ResultSet).

test(a_false_judgement_never_gives_another_answer, fail) :-
    grid_profile(Profile),
    member(attribute(damage_suffered, false), Profile),
    compensation_liability(Profile, Result, _Basis, _Citations),
    dif(Result, right_not_established).
test(a_final_answer_never_rests_on_an_unsure_judgement, fail) :-
    grid_profile(Profile),
    member(attribute(damage_suffered, unsure), Profile),
    compensation_liability(Profile, Result, _Basis, _Citations),
    gdpr_compensation_and_liability_status_values(FinalResults),
    member(Result, FinalResults).
test(the_outside_fact_is_never_a_missing_key, fail) :-
    grid_profile(Profile),
    compensation_liability(Profile, indeterminate(Keys), _Basis, _Citations),
    member(not_in_any_way_responsible_for_the_event, Keys).
test(a_basis_appears_only_with_the_exemption_answers, fail) :-
    grid_profile(Profile),
    compensation_liability(Profile, Result, [_|_], _Citations),
    dif(Result, exempt_from_liability),
    dif(Result, liable_for_damage).
test(non_final_answers_carry_no_citation, fail) :-
    grid_profile(Profile),
    compensation_liability(Profile, Result, _Basis, [_|_]),
    non_final(Result).

cp_test_names([totality_every_subject_classifies, determinism_every_subject_has_exactly_one_verdict, every_grid_profile_has_exactly_one_answer, a_false_judgement_gives_right_not_established, an_unsure_judgement_is_referred_somewhere_in_the_grid, a_missing_key_list_names_one_key, citations_are_the_three_canonical_keys, every_final_result_occurs_in_the_grid]).
cp_test_fail_names([a_false_judgement_never_gives_another_answer, a_final_answer_never_rests_on_an_unsure_judgement, the_outside_fact_is_never_a_missing_key, a_basis_appears_only_with_the_exemption_answers, non_final_answers_carry_no_citation]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
