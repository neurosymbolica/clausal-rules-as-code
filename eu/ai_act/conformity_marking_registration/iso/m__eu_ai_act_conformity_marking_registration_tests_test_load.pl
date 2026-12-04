% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_conformity_marking_registration_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_conformity_marking_registration_kernel, [conformity_marking_registration_input_problems/2]).
:- use_module(m__eu_ai_act_conformity_marking_registration_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    conformity_marking_registration_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    conformity_marking_registration_input_problems([attribute(annex_iii_point, annex_iii_point_1), attribute(provider_concluded_under_article_6_3_that_the_system_is_not_high_risk, false), attribute(substantial_modification, unsure), attribute(provided_digitally, true)], Problems),
    Problems == [].
test(a_profile_that_is_not_a_list_is_wrong_type_profile) :-
    conformity_marking_registration_input_problems(not_a_profile, Problems),
    Problems == [wrong_type(profile)].
test(a_list_holding_a_foreign_element_is_wrong_type_profile) :-
    conformity_marking_registration_input_problems([provided_digitally - true], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_wrong_type_profile) :-
    conformity_marking_registration_input_problems(_Unbound, Problems),
    Problems == [wrong_type(profile)].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    conformity_marking_registration_input_problems([attribute(provided_digitally, unsure)], Problems),
    Problems == [wrong_type(provided_digitally)].
test(an_enumeration_key_outside_its_atoms_is_wrong_type) :-
    conformity_marking_registration_input_problems([attribute(annex_iii_point, annex_iii_point_9)], Problems),
    Problems == [wrong_type(annex_iii_point)].
test(a_repeated_key_is_a_duplicate_and_never_wrong_type) :-
    conformity_marking_registration_input_problems([attribute(provided_digitally, true), attribute(provided_digitally, maybe)], Problems),
    Problems == [duplicate_key(provided_digitally)].
test(a_key_outside_the_contract_is_unknown) :-
    conformity_marking_registration_input_problems([attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(contract_problems_come_before_unknown_keys) :-
    conformity_marking_registration_input_problems([attribute(colour, red), attribute(provided_digitally, maybe), attribute(colour, blue)], Problems),
    Problems == [wrong_type(provided_digitally), unknown_key(colour)].
test(the_input_check_gives_exactly_one_answer) :-
    findall(Problems, conformity_marking_registration_input_problems([attribute(provided_digitally, maybe), attribute(colour, red)], Problems), Answers),
    length(Answers, 1).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = conformity_marking_registration_verdict(internal_control_under_annex_vi, [cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_annex_vi)]),
    Verdict = conformity_marking_registration_verdict(Status, Citations),
    Status == internal_control_under_annex_vi,
    Citations == [cite(eu_reg_2024_1689_art_43_2), cite(eu_reg_2024_1689_annex_vi)].
test(the_indeterminate_status_holds_one_key) :-
    Status = indeterminate([annex_iii_point]),
    Status = indeterminate([Key]),
    Key == annex_iii_point.
test(the_referral_status_builds_and_destructures) :-
    Status = needs_legal_review(open_textured(substantial_modification, cite(eu_reg_2024_1689_art_3_23)), [inputs_relied_on([substantial_modification - unsure])]),
    Status = needs_legal_review(open_textured(Input, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Input == substantial_modification,
    CitationKey == eu_reg_2024_1689_art_3_23,
    Pairs == [substantial_modification - unsure].
test(the_input_problems_status_builds_and_destructures) :-
    Status = input_problems([wrong_type(assessment_date)]),
    Status = input_problems(Problems),
    Problems == [wrong_type(assessment_date)].
test(a_date_term_orders_by_its_fields) :-
    date(2027, 12, 2) @< date(2028, 8, 2).
test(the_procedure_atoms_are_distinct) :-
    dif(internal_control_under_annex_vi, notified_body_procedure_under_annex_vii).
test(the_registration_atoms_are_distinct) :-
    dif(registration_in_the_eu_database, registration_in_the_secure_non_public_section_of_the_eu_database),
    dif(registration_in_the_eu_database, registration_at_national_level),
    dif(no_registration_duty, registration_at_national_level).
test(the_keeping_atoms_are_distinct) :-
    dif(declaration_to_be_kept, keeping_period_ended).
test(the_marking_atoms_are_distinct) :-
    dif(marking_element_required, marking_element_not_required).
test(the_article_43_1_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_43_1, Record),
    Record = [label - _Label, ref - _Reference].
test(the_keeping_period_citation_is_implemented) :-
    implements(eu_reg_2024_1689_art_47_1).
test(the_secure_section_citation_is_implemented) :-
    implements(eu_reg_2024_1689_art_49_4_b).

test(a_well_formed_profile_is_not_reported_as_wrong_type, fail) :-
    conformity_marking_registration_input_problems([attribute(provided_digitally, true)], [wrong_type(provided_digitally)]).
test(two_different_verdict_atoms_do_not_unify, fail) :-
    declaration_to_be_kept = keeping_period_ended.
test(the_placeholder_citation_is_gone, fail) :-
    citation(eu_todo_primary_source, _Record).
test(a_misspelt_citation_key_is_not_implemented, fail) :-
    implements(eu_reg_2024_1689_article_43_1).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_profile_that_is_not_a_list_is_wrong_type_profile, a_list_holding_a_foreign_element_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_crisp_key_given_unsure_is_wrong_type, an_enumeration_key_outside_its_atoms_is_wrong_type, a_repeated_key_is_a_duplicate_and_never_wrong_type, a_key_outside_the_contract_is_unknown, contract_problems_come_before_unknown_keys, the_input_check_gives_exactly_one_answer, the_verdict_term_carries_status_and_citations, the_indeterminate_status_holds_one_key, the_referral_status_builds_and_destructures, the_input_problems_status_builds_and_destructures, a_date_term_orders_by_its_fields, the_procedure_atoms_are_distinct, the_registration_atoms_are_distinct, the_keeping_atoms_are_distinct, the_marking_atoms_are_distinct, the_article_43_1_citation_is_recorded, the_keeping_period_citation_is_implemented, the_secure_section_citation_is_implemented]).
cp_test_fail_names([a_well_formed_profile_is_not_reported_as_wrong_type, two_different_verdict_atoms_do_not_unify, the_placeholder_citation_is_gone, a_misspelt_citation_key_is_not_implemented]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
