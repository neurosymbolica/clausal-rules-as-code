% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_espd_articles_59_60_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_espd_articles_59_60_kernel, [espd_articles_59_60_input_problems/2]).
:- use_module(m__eu_procurement_espd_articles_59_60_citations, [citation/2, implements/1]).

test(the_espd_verdict_atoms_are_distinct) :-
    dif(espd_complete, espd_incomplete).
test(the_item_result_atoms_are_distinct) :-
    dif(contained, not_contained),
    dif(contained, not_applicable),
    dif(not_contained, not_applicable).
test(the_supporting_documents_atoms_are_distinct) :-
    dif(shall_be_required, may_be_requested),
    dif(shall_be_required, shall_not_be_required),
    dif(may_be_requested, shall_not_be_required).
test(the_means_of_proof_atoms_are_distinct) :-
    dif(shall_be_accepted_as_sufficient, acceptable_proof),
    dif(acceptable_proof, listed_means),
    dif(listed_means, not_a_means_under_article_60),
    dif(not_a_means_under_article_60, no_rule_in_article_60).
test(the_permission_atoms_are_distinct) :-
    dif(may_require, shall_not_require),
    dif(may_require, no_rule_in_article_60).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = espd_articles_59_60_verdict(espd_incomplete, [cite(eu_dir_2014_24_art_59_2)]),
    Verdict = espd_articles_59_60_verdict(Status, Citations),
    Status == espd_incomplete,
    Citations == [cite(eu_dir_2014_24_art_59_2)].
test(the_checklist_row_destructures) :-
    Row = row(standard_form, contained, [item_contained], [cite(eu_dir_2014_24_art_59_2)]),
    Row = row(Item, Result, Basis, Citations),
    Item == standard_form,
    Result == contained,
    Basis == [item_contained],
    Citations == [cite(eu_dir_2014_24_art_59_2)].
test(the_indeterminate_compound_names_one_key) :-
    Status = indeterminate([espd_uses_standard_form]),
    Status = indeterminate([Key]),
    Key == espd_uses_standard_form.
test(the_referral_compound_destructures) :-
    Status = needs_legal_review(open_textured(valid_reason_unable_to_provide_references, cite(eu_dir_2014_24_art_60_3)), [inputs_relied_on([valid_reason_unable_to_provide_references - unsure])]),
    Status = needs_legal_review(open_textured(Input, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Input == valid_reason_unable_to_provide_references,
    CitationKey == eu_dir_2014_24_art_60_3,
    Pairs == [valid_reason_unable_to_provide_references - unsure].
test(an_empty_profile_has_no_problem) :-
    espd_articles_59_60_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    espd_articles_59_60_input_problems([attribute(espd_uses_standard_form, true), attribute(valid_reason_unable_to_provide_references, unsure)], Problems),
    Problems == [].
test(a_non_list_is_not_a_profile) :-
    espd_articles_59_60_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_a_profile) :-
    espd_articles_59_60_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    espd_articles_59_60_input_problems([attribute(espd_in_electronic_form, unsure)], Problems),
    Problems == [wrong_type(espd_in_electronic_form)].
test(an_unknown_key_is_named) :-
    espd_articles_59_60_input_problems([attribute(no_such_key, true)], Problems),
    Problems == [unknown_key(no_such_key)].
test(a_repeated_key_is_a_duplicate_only) :-
    espd_articles_59_60_input_problems([attribute(espd_in_electronic_form, true), attribute(espd_in_electronic_form, unsure)], Problems),
    Problems == [duplicate_key(espd_in_electronic_form)].
test(the_article_59_1_citation_is_recorded) :-
    citation(eu_dir_2014_24_art_59_1, _Record).
test(the_article_60_3_citation_is_recorded) :-
    citation(eu_dir_2014_24_art_60_3, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_provenance_marker_holds_for_a_recorded_key) :-
    implements(eu_dir_2014_24_annex_12_part_2).

test(the_indeterminate_compound_is_not_a_referral, fail) :-
    indeterminate([espd_uses_standard_form]) = needs_legal_review(_, _).
test(a_judgement_given_unsure_is_not_a_problem, fail) :-
    espd_articles_59_60_input_problems([attribute(authority_considers_document_appropriate, unsure)], [_|_]).
test(the_provenance_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_todo_primary_source).

cp_test_names([the_espd_verdict_atoms_are_distinct, the_item_result_atoms_are_distinct, the_supporting_documents_atoms_are_distinct, the_means_of_proof_atoms_are_distinct, the_permission_atoms_are_distinct, the_verdict_term_carries_status_and_citations, the_checklist_row_destructures, the_indeterminate_compound_names_one_key, the_referral_compound_destructures, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_non_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_crisp_key_given_unsure_is_wrong_type, an_unknown_key_is_named, a_repeated_key_is_a_duplicate_only, the_article_59_1_citation_is_recorded, the_article_60_3_citation_is_recorded, the_provenance_marker_holds_for_a_recorded_key]).
cp_test_fail_names([the_indeterminate_compound_is_not_a_referral, a_judgement_given_unsure_is_not_a_problem, the_provenance_marker_fails_for_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
