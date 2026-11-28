% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_25_26_interface_and_ads_order_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_kernel, [dsa_arts_25_26_interface_and_ads_order_input_problems/2]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, dsa_arts_25_26_interface_and_ads_order_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(advertisements_presented_to_recipient_on_interface, true), attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, unsure), attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(designated_as_very_large_online_platform, attested(false, attestation(by, at, reason, none)))],
    findall(Problems, dsa_arts_25_26_interface_and_ads_order_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    findall(Problems, dsa_arts_25_26_interface_and_ads_order_input_problems(not_a_profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    findall(Problems, dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(advertisements_presented_to_recipient_on_interface, unsure)], Problems), Answers),
    Answers == [[wrong_type(advertisements_presented_to_recipient_on_interface)]].
test(a_key_outside_the_contract_is_unknown_key) :-
    findall(Problems, dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(stray_key, true)], Problems), Answers),
    Answers == [[unknown_key(stray_key)]].
test(a_repeated_contract_key_is_duplicate_key) :-
    findall(Problems, dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(provider_qualifies_as_micro_or_small_enterprise, true)], Problems), Answers),
    Answers == [[duplicate_key(provider_qualifies_as_micro_or_small_enterprise)]].
test(the_section_3_result_atoms_are_distinct) :-
    dif(section_3_applies, section_3_not_applicable).
test(the_article_25_result_atoms_are_distinct) :-
    dif(art_25_1_interface_design_prohibited, art_25_1_interface_design_not_prohibited).
test(the_article_26_1_result_atoms_are_distinct) :-
    dif(art_26_1_transparency_compliant, art_26_1_transparency_not_compliant),
    dif(art_26_1_transparency_compliant, art_26_1_transparency_not_required),
    dif(art_26_1_transparency_not_compliant, art_26_1_transparency_not_required).
test(the_article_26_2_result_atoms_are_distinct) :-
    dif(art_26_2_declaration_duties_compliant, art_26_2_declaration_duties_not_compliant),
    dif(art_26_2_declaration_duties_compliant, art_26_2_declaration_duties_not_required),
    dif(art_26_2_declaration_duties_not_compliant, art_26_2_declaration_duties_not_required).
test(the_article_26_3_result_atoms_are_distinct) :-
    dif(art_26_3_presentation_prohibited, art_26_3_presentation_not_prohibited).
test(the_indeterminate_term_carries_one_key) :-
    Result = indeterminate([provider_qualifies_as_micro_or_small_enterprise]),
    Result = indeterminate([MissingKey]),
    MissingKey == provider_qualifies_as_micro_or_small_enterprise.
test(the_cross_reference_referral_destructures) :-
    Result = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([designated_as_very_large_online_platform - absent])]),
    Result = needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), Resolution), inputs_relied_on(Pairs)]),
    Citation == eu_reg_2022_2065_art_19_2,
    Target == commission_vlop_designation_decision,
    Resolution == not_attempted,
    Pairs == [designated_as_very_large_online_platform - absent].
test(the_open_textured_referral_destructures) :-
    Result = needs_legal_review(open_textured(advertisements_based_on_profiling_using_special_categories_of_personal_data, cite(eu_reg_2022_2065_art_26_3)), [inputs_relied_on([advertisements_based_on_profiling_using_special_categories_of_personal_data - unsure])]),
    Result = needs_legal_review(open_textured(InputKey, cite(Citation)), [inputs_relied_on(Pairs)]),
    InputKey == advertisements_based_on_profiling_using_special_categories_of_personal_data,
    Citation == eu_reg_2022_2065_art_26_3,
    Pairs == [advertisements_based_on_profiling_using_special_categories_of_personal_data - unsure].
test(the_outside_fact_basis_destructures) :-
    Basis = [outside_fact(designated_as_very_large_online_platform, attested(false, attestation(by, at, reason, none)))],
    Basis = [outside_fact(Key, attested(Value, attestation(_, _, _, Evidence)))],
    Key == designated_as_very_large_online_platform,
    Value == false,
    Evidence == none.
test(article_19_paragraph_1_record_resolves) :-
    citation(eu_reg_2022_2065_art_19_1, Record),
    Record = [label - _, ref - _, verbatim - _].
test(article_26_paragraph_3_is_implemented) :-
    implements(eu_reg_2022_2065_art_26_3).
test(the_designation_target_record_resolves) :-
    citation(commission_vlop_designation_decision, _Record).

test(a_malformed_profile_does_not_have_an_empty_problem_list, fail) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems(not_a_profile, []).
test(the_placeholder_citation_is_gone, fail) :-
    citation(eu_todo_primary_source, _Record).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, a_crisp_key_given_unsure_is_wrong_type, a_key_outside_the_contract_is_unknown_key, a_repeated_contract_key_is_duplicate_key, the_section_3_result_atoms_are_distinct, the_article_25_result_atoms_are_distinct, the_article_26_1_result_atoms_are_distinct, the_article_26_2_result_atoms_are_distinct, the_article_26_3_result_atoms_are_distinct, the_indeterminate_term_carries_one_key, the_cross_reference_referral_destructures, the_open_textured_referral_destructures, the_outside_fact_basis_destructures, article_19_paragraph_1_record_resolves, article_26_paragraph_3_is_implemented, the_designation_target_record_resolves]).
cp_test_fail_names([a_malformed_profile_does_not_have_an_empty_problem_list, the_placeholder_citation_is_gone]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
