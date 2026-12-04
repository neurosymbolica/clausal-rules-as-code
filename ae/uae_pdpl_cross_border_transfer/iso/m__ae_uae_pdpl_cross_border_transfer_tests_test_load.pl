% SPDX-License-Identifier: EUPL-1.2
:- module(m__ae_uae_pdpl_cross_border_transfer_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_kernel, [uae_pdpl_cross_border_transfer_input_problems/2]).
:- use_module(m__ae_uae_pdpl_cross_border_transfer_citations, [citation/2, implements/1]).

test(the_routes_open_term_carries_its_routes) :-
    Result = routes_open([destination_protection_legislation, explicit_consent]),
    Result = routes_open(Routes),
    Routes == [destination_protection_legislation, explicit_consent].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([transfer_date]),
    Result = indeterminate([MissingKey]),
    MissingKey == transfer_date.
test(the_open_textured_review_term_destructures) :-
    Result = needs_legal_review(open_textured(destination_has_personal_data_protection_legislation, cite(uae_pdpl_art_22_1)), [inputs_relied_on([destination_has_personal_data_protection_legislation - unsure])]),
    Result = needs_legal_review(Reason, [inputs_relied_on(Pairs)]),
    Reason = open_textured(ReferredKey, cite(ReferralCitation)),
    ReferredKey == destination_has_personal_data_protection_legislation,
    ReferralCitation == uae_pdpl_art_22_1,
    Pairs == [destination_has_personal_data_protection_legislation - unsure].
test(the_not_governed_here_review_term_destructures) :-
    Result = needs_legal_review(not_governed_here([cite(uae_pdpl_art_2_2), cite(uae_pdpl_art_2_2_g)]), [inputs_relied_on([free_zone_company_or_establishment_with_own_data_protection_legislation - true])]),
    Result = needs_legal_review(not_governed_here(Cites), [inputs_relied_on(Pairs)]),
    Cites == [cite(uae_pdpl_art_2_2), cite(uae_pdpl_art_2_2_g)],
    Pairs == [free_zone_company_or_establishment_with_own_data_protection_legislation - true].
test(the_input_problems_term_destructures) :-
    Result = input_problems([wrong_type(profile)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(profile)].
test(the_final_atoms_are_distinct) :-
    dif(none_open, not_in_force).
test(the_route_atoms_are_distinct) :-
    dif(destination_protection_legislation, data_protection_agreement),
    dif(data_protection_agreement, contract_with_decree_law_measures),
    dif(contract_with_decree_law_measures, explicit_consent),
    dif(explicit_consent, judicial_obligations_and_rights),
    dif(judicial_obligations_and_rights, contract_with_or_for_data_subject),
    dif(contract_with_or_for_data_subject, international_judicial_cooperation),
    dif(international_judicial_cooperation, public_interest).
test(the_judgement_value_unsure_is_not_a_boolean) :-
    dif(unsure, true),
    dif(unsure, false).
test(the_article_twenty_two_citation_is_recorded) :-
    citation(uae_pdpl_art_22, _Record).
test(the_commencement_citation_has_label_and_reference) :-
    citation(uae_pdpl_art_31, Record),
    member(label - _, Record),
    member(ref - Ref, Record),
    atom_concat('https://uaelegislation.gov.ae/en/legislations/1972/download', _, Ref).
test(a_route_citation_is_implemented) :-
    implements(uae_pdpl_art_23_1_a).
test(an_empty_profile_has_no_problem) :-
    findall(Problems, uae_pdpl_cross_border_transfer_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(transfer_date, date(2023, 6, 1)), attribute(free_zone_company_or_establishment_with_own_data_protection_legislation, false), attribute(bureau_approved_agreement_case, true)], []).
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    uae_pdpl_cross_border_transfer_input_problems(profile, [wrong_type(profile)]).
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Problems, uae_pdpl_cross_border_transfer_input_problems(_Profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unsure_crisp_key_then_an_unknown_key) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(stray_key, 1), attribute(bureau_approved_agreement_case, unsure)], [wrong_type(bureau_approved_agreement_case), unknown_key(stray_key)]).
test(a_repeated_contract_key_is_a_duplicate_only) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(transfer_necessary_to_protect_public_interest, true), attribute(transfer_necessary_to_protect_public_interest, maybe)], [duplicate_key(transfer_necessary_to_protect_public_interest)]).
test(an_unsure_judgement_is_well_formed) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(destination_has_no_data_protection_laws, unsure)], []).

test(an_invented_citation_is_not_recorded, fail) :-
    citation(uae_pdpl_article_22, _Record).
test(an_unsure_crisp_key_is_not_well_formed, fail) :-
    uae_pdpl_cross_border_transfer_input_problems([attribute(bureau_approved_agreement_case, unsure)], []).

cp_test_names([the_routes_open_term_carries_its_routes, the_indeterminate_term_names_one_key, the_open_textured_review_term_destructures, the_not_governed_here_review_term_destructures, the_input_problems_term_destructures, the_final_atoms_are_distinct, the_route_atoms_are_distinct, the_judgement_value_unsure_is_not_a_boolean, the_article_twenty_two_citation_is_recorded, the_commencement_citation_has_label_and_reference, a_route_citation_is_implemented, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, an_unsure_crisp_key_then_an_unknown_key, a_repeated_contract_key_is_a_duplicate_only, an_unsure_judgement_is_well_formed]).
cp_test_fail_names([an_invented_citation_is_not_recorded, an_unsure_crisp_key_is_not_well_formed]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
