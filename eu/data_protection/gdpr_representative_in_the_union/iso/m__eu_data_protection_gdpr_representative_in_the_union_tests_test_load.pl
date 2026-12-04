% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_representative_in_the_union_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_kernel, [gdpr_representative_in_the_union_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_representative_in_the_union_citations, [citation/2, implements/1]).

test(the_kernel_input_check_answers_an_empty_profile) :-
    gdpr_representative_in_the_union_input_problems([], []).
test(the_kernel_input_check_answers_one_solution) :-
    findall(Problems, gdpr_representative_in_the_union_input_problems([attribute(representative_requirement, required), attribute(representative_designated, true)], Problems), Answers),
    Answers == [[]].
test(the_kernel_input_check_names_a_wrong_type) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, banana)], [wrong_type(addresser)]).
test(the_final_answer_term_carries_outcome_and_legal_action) :-
    Result = representative_result(established_in_a_member_state_of_the_data_subjects, legal_action_not_barred),
    Result = representative_result(Outcome, LegalAction),
    Outcome == established_in_a_member_state_of_the_data_subjects,
    LegalAction == legal_action_not_barred.
test(the_early_answer_term_carries_article_27_5_not_reached) :-
    Result = representative_result(scope_not_settled, article_27_5_not_reached),
    Result = representative_result(Outcome, LegalAction),
    Outcome == scope_not_settled,
    LegalAction == article_27_5_not_reached.
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([representative_designated]),
    Result = indeterminate([MissingKey]),
    MissingKey == representative_designated.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(issue_related_to_processing, cite(eu_reg_2016_679_art_27_4)), [inputs_relied_on([representative_requirement - required, representative_designated - true, issue_related_to_processing - unsure, addresser - data_subject])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == issue_related_to_processing,
    CitationKey == eu_reg_2016_679_art_27_4,
    length(Pairs, 4).
test(the_input_problems_term_destructures) :-
    Result = input_problems([duplicate_key(addresser), unknown_key(colour)]),
    Result = input_problems([First, Second]),
    First == duplicate_key(addresser),
    Second == unknown_key(colour).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = gdpr_representative_in_the_union_verdict(representative_answers(representative_result(no_representative_duty, article_27_5_not_reached), representative_result(no_representative_duty, article_27_5_not_reached), representative_result(no_representative_duty, article_27_5_not_reached)), []),
    Verdict = gdpr_representative_in_the_union_verdict(Status, Citations),
    Status = representative_answers(EstablishmentResult, _, _),
    EstablishmentResult == representative_result(no_representative_duty, article_27_5_not_reached),
    Citations == [].
test(the_shared_outcome_atoms_are_distinct) :-
    dif(scope_not_settled, no_representative_duty),
    dif(scope_not_settled, no_representative_designated),
    dif(no_representative_duty, no_representative_designated).
test(the_establishment_outcome_atoms_are_distinct) :-
    dif(not_established_in_a_member_state, established_in_a_member_state_of_the_data_subjects),
    dif(not_established_in_a_member_state, not_established_in_a_member_state_of_the_data_subjects),
    dif(established_in_a_member_state_of_the_data_subjects, not_established_in_a_member_state_of_the_data_subjects).
test(the_mandate_outcome_atoms_are_distinct) :-
    dif(mandate_does_not_meet_article_27_4, mandate_meets_article_27_4).
test(the_addresser_outcome_atoms_are_distinct) :-
    dif(outside_article_27_4, named_in_article_27_4),
    dif(outside_article_27_4, not_named_not_excluded),
    dif(named_in_article_27_4, not_named_not_excluded).
test(the_legal_action_atoms_are_distinct) :-
    dif(legal_action_not_barred, article_27_5_not_reached).
test(the_establishment_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_27_3, _Record).
test(the_mandate_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_27_4, _Record).
test(the_legal_action_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_27_5, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_provenance_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2016_679_art_27_1).

test(a_wrong_type_is_not_a_clean_profile, fail) :-
    gdpr_representative_in_the_union_input_problems([attribute(addresser, banana)], []).
test(the_legal_action_atoms_do_not_unify, fail) :-
    legal_action_not_barred = article_27_5_not_reached.
test(a_shortened_citation_key_is_not_recorded, fail) :-
    citation(gdpr_art_27_4, _).

cp_test_names([the_kernel_input_check_answers_an_empty_profile, the_kernel_input_check_answers_one_solution, the_kernel_input_check_names_a_wrong_type, the_final_answer_term_carries_outcome_and_legal_action, the_early_answer_term_carries_article_27_5_not_reached, the_indeterminate_term_names_one_key, the_referral_term_destructures, the_input_problems_term_destructures, the_verdict_term_carries_status_and_citations, the_shared_outcome_atoms_are_distinct, the_establishment_outcome_atoms_are_distinct, the_mandate_outcome_atoms_are_distinct, the_addresser_outcome_atoms_are_distinct, the_legal_action_atoms_are_distinct, the_establishment_citation_is_recorded, the_mandate_citation_is_recorded, the_legal_action_citation_is_recorded, the_provenance_marker_holds_for_a_recorded_key]).
cp_test_fail_names([a_wrong_type_is_not_a_clean_profile, the_legal_action_atoms_do_not_unify, a_shortened_citation_key_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
