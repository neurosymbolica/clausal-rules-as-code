% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_nis2_scope_entity_class_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_nis2_scope_entity_class_kernel, [nis2_scope_entity_class_input_problems/2]).
:- use_module(m__eu_nis2_scope_entity_class_citations, [citation/2, implements/1]).

test(the_kernel_input_check_accepts_an_empty_profile) :-
    nis2_scope_entity_class_input_problems([], Problems),
    Problems == [].
test(the_kernel_input_check_gives_one_answer) :-
    findall(Problems, nis2_scope_entity_class_input_problems([attribute(annex_i_type, true)], Problems), Answers),
    Answers == [[]].
test(the_kernel_input_check_names_an_unknown_key) :-
    nis2_scope_entity_class_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(the_size_atoms_are_distinct) :-
    dif(microenterprise, small_enterprise),
    dif(microenterprise, medium_sized_enterprise),
    dif(microenterprise, large_enterprise),
    dif(small_enterprise, medium_sized_enterprise),
    dif(small_enterprise, large_enterprise),
    dif(medium_sized_enterprise, large_enterprise).
test(the_scope_atoms_are_distinct) :-
    dif(in_scope, out_of_scope).
test(the_class_atoms_are_distinct) :-
    dif(essential_entity, important_entity),
    dif(essential_entity, out_of_scope),
    dif(important_entity, out_of_scope).
test(the_verdict_term_carries_class_and_citations) :-
    Verdict = nis2_scope_entity_class_verdict(essential_entity, [cite(eu_dir_2022_2555_art_3_1_b)]),
    Verdict = nis2_scope_entity_class_verdict(Class, Citations),
    Class == essential_entity,
    Citations == [cite(eu_dir_2022_2555_art_3_1_b)].
test(the_indeterminate_status_names_one_key) :-
    Status = indeterminate([staff_headcount]),
    Status = indeterminate(MissingKeys),
    MissingKeys == [staff_headcount].
test(the_legal_review_status_destructures) :-
    Status = needs_legal_review(open_textured(annex_i_type, cite(eu_dir_2022_2555_art_2_1)), [inputs_relied_on([annex_i_type - unsure])]),
    Status = needs_legal_review(open_textured(JudgementKey, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    JudgementKey == annex_i_type,
    CitationKey == eu_dir_2022_2555_art_2_1,
    Pairs == [annex_i_type - unsure].
test(the_input_problems_status_destructures) :-
    Status = input_problems([wrong_type(tld_name_registry)]),
    Status = input_problems(Problems),
    Problems == [wrong_type(tld_name_registry)].
test(the_size_rule_citation_is_recorded) :-
    citation(eu_dir_2022_2555_art_2_1, _Record).
test(the_important_entity_citation_is_recorded) :-
    citation(eu_dir_2022_2555_art_3_2, _Record).
test(the_exclusion_citation_implements) :-
    implements(eu_dir_2022_2555_art_2_7).

test(an_unknown_key_profile_is_not_well_formed, fail) :-
    nis2_scope_entity_class_input_problems([attribute(colour, red)], []).
test(the_indeterminate_status_is_not_the_bare_atom, fail) :-
    indeterminate([staff_headcount]) = indeterminate.
test(a_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).

cp_test_names([the_kernel_input_check_accepts_an_empty_profile, the_kernel_input_check_gives_one_answer, the_kernel_input_check_names_an_unknown_key, the_size_atoms_are_distinct, the_scope_atoms_are_distinct, the_class_atoms_are_distinct, the_verdict_term_carries_class_and_citations, the_indeterminate_status_names_one_key, the_legal_review_status_destructures, the_input_problems_status_destructures, the_size_rule_citation_is_recorded, the_important_entity_citation_is_recorded, the_exclusion_citation_implements]).
cp_test_fail_names([an_unknown_key_profile_is_not_well_formed, the_indeterminate_status_is_not_the_bare_atom, a_placeholder_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
