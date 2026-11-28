% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_procurement_selection_criteria_article_58_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_procurement_selection_criteria_article_58_kernel, [selection_criteria_article_58_input_problems/2]).
:- use_module(m__eu_procurement_selection_criteria_article_58_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, selection_criteria_article_58_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(indicated_in_contract_notice_or_invitation, true), attribute(appropriate_to_ensure_capacity, unsure), attribute(required_minimum_yearly_turnover_euro_cents, 200000000), attribute(operator_meets_requirement, false)],
    findall(Problems, selection_criteria_article_58_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    selection_criteria_article_58_input_problems([attribute(services_procurement_procedure, unsure)], Problems),
    Problems == [wrong_type(services_procurement_procedure)].
test(a_negative_turnover_is_wrong_type) :-
    selection_criteria_article_58_input_problems([attribute(turnover_reference_value_euro_cents, -1)], Problems),
    Problems == [wrong_type(turnover_reference_value_euro_cents)].
test(a_repeated_key_is_a_duplicate_only) :-
    Profile = [attribute(conflicting_interests_established, true), attribute(conflicting_interests_established, maybe)],
    selection_criteria_article_58_input_problems(Profile, Problems),
    Problems == [duplicate_key(conflicting_interests_established)].
test(a_key_outside_the_contract_is_unknown_once) :-
    Profile = [attribute(estimated_contract_value, 1), attribute(estimated_contract_value, 2)],
    selection_criteria_article_58_input_problems(Profile, Problems),
    Problems == [unknown_key(estimated_contract_value)].
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    selection_criteria_article_58_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type_profile) :-
    selection_criteria_article_58_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(the_indeterminate_status_carries_one_key) :-
    Result = indeterminate([indicated_in_contract_notice_or_invitation]),
    Result = indeterminate([MissingKey]),
    MissingKey == indicated_in_contract_notice_or_invitation.
test(the_referral_status_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(appropriate_to_ensure_capacity, cite(eu_dir_2014_24_art_58_1)), [inputs_relied_on([appropriate_to_ensure_capacity - unsure])]),
    Result = needs_legal_review(open_textured(Judgement, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Judgement == appropriate_to_ensure_capacity,
    citation(CitationKey, _Record),
    Pairs == [appropriate_to_ensure_capacity - unsure].
test(the_checklist_row_carries_three_answers) :-
    Citations = [cite(eu_dir_2014_24_art_58_1)],
    Row = row(1, outside_paragraphs_2_to_4, answer(not_permitted, [criterion_outside_paragraphs_2_to_4], Citations), answer(met, [requirement_found_met], Citations), answer(not_permitted, [criterion_outside_paragraphs_2_to_4], Citations)),
    Row = row(Position, Kind, answer(Permission, _, _), answer(Fulfilment, _, _), answer(Standing, _, _)),
    Position == 1,
    Kind == outside_paragraphs_2_to_4,
    Permission == not_permitted,
    Fulfilment == met,
    Standing == not_permitted.
test(the_deciding_term_names_position_and_kind) :-
    Deciding = requirement_at(2, minimum_yearly_turnover),
    Deciding = requirement_at(Position, Kind),
    Position == 2,
    Kind == minimum_yearly_turnover.
test(the_permission_atoms_are_distinct) :-
    dif(permitted, not_permitted).
test(the_fulfilment_atoms_are_distinct) :-
    dif(met, not_met),
    dif(met, may_be_found_not_met),
    dif(not_met, may_be_found_not_met).
test(the_qualification_atoms_are_distinct) :-
    dif(qualified, not_qualified),
    dif(qualified, may_be_found_not_qualified),
    dif(qualified, depends_on_requirement_not_permitted),
    dif(not_qualified, may_be_found_not_qualified),
    dif(not_qualified, depends_on_requirement_not_permitted),
    dif(may_be_found_not_qualified, depends_on_requirement_not_permitted).
test(the_general_limits_citation_is_recorded) :-
    citation(eu_dir_2014_24_art_58_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(the_turnover_ceiling_citation_implements) :-
    implements(eu_dir_2014_24_art_58_3).

test(a_well_formed_profile_does_not_report_a_problem, fail) :-
    selection_criteria_article_58_input_problems([attribute(operator_meets_requirement, true)], [_|_]).
test(the_permitted_atom_is_not_the_qualified_atom, fail) :-
    permitted == qualified.
test(a_shortened_citation_is_not_recorded, fail) :-
    citation(art_58_1, _Record).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_crisp_key_given_unsure_is_wrong_type, a_negative_turnover_is_wrong_type, a_repeated_key_is_a_duplicate_only, a_key_outside_the_contract_is_unknown_once, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, the_indeterminate_status_carries_one_key, the_referral_status_carries_reason_and_context, the_checklist_row_carries_three_answers, the_deciding_term_names_position_and_kind, the_permission_atoms_are_distinct, the_fulfilment_atoms_are_distinct, the_qualification_atoms_are_distinct, the_general_limits_citation_is_recorded, the_turnover_ceiling_citation_implements]).
cp_test_fail_names([a_well_formed_profile_does_not_report_a_problem, the_permitted_atom_is_not_the_qualified_atom, a_shortened_citation_is_not_recorded]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
