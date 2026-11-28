% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_lawful_bases_consent_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_lawful_bases_consent_kernel, [pipl_lawful_bases_consent_input_problems/2]).
:- use_module(m__cn_pipl_lawful_bases_consent_citations, [citation/2, implements/1]).

test(the_indeterminate_status_names_one_key) :-
    Result = indeterminate([pinned_text_in_force_at_processing]),
    Result = indeterminate([MissingKey]),
    MissingKey == pinned_text_in_force_at_processing.
test(the_legal_review_status_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(separate_consent_obtained, cite(cn_pipl_art_29_p1)), [inputs_relied_on([separate_consent_obtained - unsure])]),
    Result = needs_legal_review(open_textured(Input, Citation), [inputs_relied_on(Pairs)]),
    Input == separate_consent_obtained,
    Citation == cite(cn_pipl_art_29_p1),
    Pairs == [separate_consent_obtained - unsure].
test(the_input_problems_status_carries_its_list) :-
    Result = input_problems([wrong_type(consent_obtained), wrong_type(item)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(consent_obtained), wrong_type(item)].
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = pipl_lawful_bases_consent_verdict(checklist_satisfied, [cite(cn_pipl_art_31_p2)]),
    Verdict = pipl_lawful_bases_consent_verdict(Status, Citations),
    Status == checklist_satisfied,
    Citations == [cite(cn_pipl_art_31_p2)].
test(the_lawful_basis_atoms_are_distinct) :-
    dif(basis_met, basis_not_met),
    dif(basis_met, pinned_text_not_applicable),
    dif(basis_not_met, pinned_text_not_applicable).
test(the_consent_atoms_are_distinct) :-
    dif(consent_valid, consent_not_valid),
    dif(consent_valid, renewed_consent_required),
    dif(consent_not_valid, renewed_consent_required),
    dif(not_required, consent_valid).
test(the_requirement_atoms_are_distinct) :-
    dif(requirement_met, requirement_not_met),
    dif(requirement_met, not_required),
    dif(requirement_not_met, not_required).
test(the_refusal_atoms_are_distinct) :-
    dif(no_refusal, refusal_permitted),
    dif(no_refusal, refusal_prohibited),
    dif(refusal_permitted, refusal_prohibited).
test(the_notice_and_sensitivity_atoms_are_distinct) :-
    dif(notice_not_required, notice_after_emergency_ends),
    dif(not_sensitive, conditions_met),
    dif(conditions_met, conditions_not_met),
    dif(not_sensitive, conditions_not_met).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, pipl_lawful_bases_consent_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    pipl_lawful_bases_consent_input_problems([attribute(pinned_text_in_force_at_processing, true), attribute(separate_consent_obtained, unsure)], []).
test(a_term_that_is_not_a_list_is_a_wrong_profile) :-
    pipl_lawful_bases_consent_input_problems(not_a_profile, [wrong_type(profile)]).
test(a_crisp_key_given_unsure_is_a_wrong_type) :-
    pipl_lawful_bases_consent_input_problems([attribute(consent_obtained, unsure)], [wrong_type(consent_obtained)]).
test(a_key_outside_the_contract_is_unknown) :-
    pipl_lawful_bases_consent_input_problems([attribute(favourite_colour, red)], [unknown_key(favourite_colour)]).
test(a_repeated_key_is_a_duplicate) :-
    pipl_lawful_bases_consent_input_problems([attribute(individual_under_fourteen, true), attribute(individual_under_fourteen, true)], [duplicate_key(individual_under_fourteen)]).
test(the_separate_consent_citation_is_recorded) :-
    citation(cn_pipl_art_29_p1, _Record).
test(the_lawful_basis_lead_in_is_implemented) :-
    implements(cn_pipl_art_13_p1).

test(a_wrong_type_profile_has_some_problem, fail) :-
    pipl_lawful_bases_consent_input_problems([attribute(consent_obtained, unsure)], []).
test(a_shortened_citation_is_not_recorded, fail) :-
    citation(pipl_art_29, _Record).

cp_test_names([the_indeterminate_status_names_one_key, the_legal_review_status_carries_reason_and_context, the_input_problems_status_carries_its_list, the_verdict_term_carries_status_and_citations, the_lawful_basis_atoms_are_distinct, the_consent_atoms_are_distinct, the_requirement_atoms_are_distinct, the_refusal_atoms_are_distinct, the_notice_and_sensitivity_atoms_are_distinct, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_a_wrong_profile, a_crisp_key_given_unsure_is_a_wrong_type, a_key_outside_the_contract_is_unknown, a_repeated_key_is_a_duplicate, the_separate_consent_citation_is_recorded, the_lawful_basis_lead_in_is_implemented]).
cp_test_fail_names([a_wrong_type_profile_has_some_problem, a_shortened_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
