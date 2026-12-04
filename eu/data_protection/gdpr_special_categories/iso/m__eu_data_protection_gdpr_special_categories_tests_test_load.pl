% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_special_categories_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_special_categories_kernel, [gdpr_special_categories_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_special_categories_citations, [citation/2, implements/1]).

test(the_verdict_atoms_are_distinct) :-
    dif(eligible, ineligible).
test(the_compound_statuses_are_distinct_from_the_bare_atoms) :-
    dif(indeterminate([concerns_health]), eligible),
    dif(indeterminate([concerns_health]), ineligible),
    dif(needs_legal_review(open_textured(concerns_health, cite(eu_reg_2016_679_art_4_15)), []), eligible),
    dif(input_problems([wrong_type(profile)]), ineligible).
test(the_verdict_term_builds_and_destructures) :-
    Verdict = special_category_verdict(eligible, [art9_2_a], [explicit_consent, specified_purposes, consent_definition, no_legal_bar], [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_a)]),
    Verdict = special_category_verdict(Status, Bases, Conditions, Citations),
    Status == eligible,
    Bases == [art9_2_a],
    Conditions == [explicit_consent, specified_purposes, consent_definition, no_legal_bar],
    Citations == [cite(eu_reg_2016_679_art_9_1), cite(eu_reg_2016_679_art_9_2_a)].
test(the_ineligible_verdict_term_builds_and_destructures) :-
    Verdict = special_category_verdict(ineligible, [], [], [cite(eu_reg_2016_679_art_9_1)]),
    Verdict = special_category_verdict(Status, Bases, Conditions, Citations),
    Status == ineligible,
    Bases == [],
    Conditions == [],
    Citations == [cite(eu_reg_2016_679_art_9_1)].
test(the_cross_reference_referral_term_destructures) :-
    Status = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_9_2_h), cite(eu_reg_2016_679_art_9_2_h)), [resolution(cite(eu_reg_2016_679_art_9_2_h), not_attempted), inputs_relied_on([exception_claimed - art9_2_h, health_care_law_basis_exists - absent, processing_necessary - true])]),
    Status = needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Resolved), Resolution), inputs_relied_on(Pairs)]),
    Citation == eu_reg_2016_679_art_9_2_h,
    Target == eu_reg_2016_679_art_9_2_h,
    Resolved == eu_reg_2016_679_art_9_2_h,
    Resolution == not_attempted,
    Pairs = [exception_claimed - Claimed|_],
    Claimed == art9_2_h.
test(the_primary_citation_record_resolves) :-
    citation(eu_reg_2016_679_art_9_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_article_10_citation_record_resolves) :-
    citation(eu_reg_2016_679_art_10, _).
test(the_provenance_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2016_679_art_9_2_e).
test(the_input_check_loads_and_accepts_an_empty_profile) :-
    gdpr_special_categories_input_problems([], []).
test(the_input_check_rejects_a_non_list) :-
    gdpr_special_categories_input_problems(profile, [wrong_type(profile)]).
test(the_input_check_has_exactly_one_answer) :-
    findall(Problems, gdpr_special_categories_input_problems([attribute(genetic_data_present, true)], Problems), Answers),
    Answers == [[]].

test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _).

cp_test_names([the_verdict_atoms_are_distinct, the_compound_statuses_are_distinct_from_the_bare_atoms, the_verdict_term_builds_and_destructures, the_ineligible_verdict_term_builds_and_destructures, the_cross_reference_referral_term_destructures, the_primary_citation_record_resolves, the_article_10_citation_record_resolves, the_provenance_marker_holds_for_a_recorded_key, the_input_check_loads_and_accepts_an_empty_profile, the_input_check_rejects_a_non_list, the_input_check_has_exactly_one_answer]).
cp_test_fail_names([the_placeholder_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
