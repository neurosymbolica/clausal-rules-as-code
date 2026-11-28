% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_citations, [citation/2, implements/1]).

test(the_required_term_carries_its_duties) :-
    Result = required([physical_and_environmental_security_policy, physical_security_policy_design_basis]),
    Result = required(Duties),
    Duties == [physical_and_environmental_security_policy, physical_security_policy_design_basis].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([clear_screen_policy]),
    Result = outstanding(Duties),
    Duties == [clear_screen_policy].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([Key]),
    Key == financial_entity_is_article_16_1_entity.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(access_control_policy_contains_segregation_of_duties, cite(eu_reg_2024_1774_art_21_b)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == access_control_policy_contains_segregation_of_duties,
    CitationKey == eu_reg_2024_1774_art_21_b,
    Pairs == [financial_entity_is_article_16_1_entity - false].
test(the_input_problems_term_destructures) :-
    Result = input_problems([unknown_key(colour)]),
    Result = input_problems([unknown_key(Key)]),
    Key == colour.
test(the_final_atoms_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, none_outstanding),
    dif(complete, simplified_framework_entity),
    dif(incomplete, none_outstanding),
    dif(incomplete, simplified_framework_entity),
    dif(none_outstanding, simplified_framework_entity).
test(the_judgement_values_are_distinct) :-
    dif(true, unsure),
    dif(false, unsure),
    dif(true, false).
test(the_problem_terms_are_distinct) :-
    dif(unknown_key(colour), wrong_type(colour)),
    dif(wrong_type(colour), duplicate_key(colour)).
test(the_gate_citation_resolves) :-
    citation(eu_reg_2022_2554_art_16_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(a_fixed_citation_resolves) :-
    citation(eu_reg_2024_1774_art_21, _Record).
test(the_provenance_marker_holds_for_a_point_key) :-
    implements(eu_reg_2024_1774_art_18_2_e_ii).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, dora_rts_physical_hr_identity_and_access_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(access_control_policy_contains_segregation_of_duties, unsure)], Problems),
    Problems == [].
test(unsure_is_wrong_type_for_the_gate) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity)].
test(an_unknown_key_is_named) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour)].
test(a_repeated_key_is_a_duplicate) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, 7)], Problems),
    Problems == [duplicate_key(financial_entity_is_article_16_1_entity)].
test(an_atom_is_not_a_profile) :-
    dora_rts_physical_hr_identity_and_access_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].

test(an_unrecorded_key_has_no_citation, fail) :-
    citation(eu_todo_primary_source, _Record).

cp_test_names([the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_names_one_key, the_referral_term_destructures, the_input_problems_term_destructures, the_final_atoms_are_distinct, the_judgement_values_are_distinct, the_problem_terms_are_distinct, the_gate_citation_resolves, a_fixed_citation_resolves, the_provenance_marker_holds_for_a_point_key, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, unsure_is_wrong_type_for_the_gate, an_unknown_key_is_named, a_repeated_key_is_a_duplicate, an_atom_is_not_a_profile]).
cp_test_fail_names([an_unrecorded_key_has_no_citation]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
