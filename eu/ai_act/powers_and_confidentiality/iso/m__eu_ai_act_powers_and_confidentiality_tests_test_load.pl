% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_kernel, [powers_and_confidentiality_input_problems/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, powers_and_confidentiality_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(high_risk_classification, high_risk_under_annex_iii), attribute(annex_iii_area, annex_iii_point_6), attribute(access_necessary_to_fulfil_the_tasks, unsure), attribute(supervised_operator_is_the_provider_or_in_the_providers_undertaking, true), attribute(part_of_a_designated_very_large_online_platform_or_search_engine, attested(true, attestation(host, date(2026, 11, 23), designation_listed, none)))],
    findall(Problems, powers_and_confidentiality_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(a_value_outside_its_enumeration_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(high_risk_classification, maybe)], Problems),
    Problems == [wrong_type(high_risk_classification)].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, unsure)], Problems),
    Problems == [wrong_type(informed_of_a_serious_incident)].
test(an_outside_fact_given_a_bare_boolean_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(member_state_designated_another_authority_under_article_74_3, true)], Problems),
    Problems == [wrong_type(member_state_designated_another_authority_under_article_74_3)].
test(a_key_outside_the_contract_is_unknown) :-
    powers_and_confidentiality_input_problems([attribute(turnover, 5)], Problems),
    Problems == [unknown_key(turnover)].
test(a_repeated_contract_key_is_a_duplicate) :-
    powers_and_confidentiality_input_problems([attribute(decision_indicates_the_grounds, true), attribute(decision_indicates_the_grounds, true)], Problems),
    Problems == [duplicate_key(decision_indicates_the_grounds)].
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    powers_and_confidentiality_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(the_verdict_term_carries_status_result_basis_and_citations) :-
    Verdict = powers_and_confidentiality_verdict(competence_allocated, ai_office_exclusively_competent_under_article_75_1_a, [], [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a)]),
    Verdict = powers_and_confidentiality_verdict(Status, Result, Basis, Citations),
    Status == competence_allocated,
    Result == ai_office_exclusively_competent_under_article_75_1_a,
    Basis == [],
    Citations == [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a)].
test(the_basis_term_copies_the_attested_statement_whole) :-
    Attested = attested(true, attestation(host, date(2026, 11, 23), designation_listed, none)),
    Basis = [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, Attested)],
    Basis = [outside_fact(Key, Copied)],
    Key == part_of_a_designated_very_large_online_platform_or_search_engine,
    Copied == Attested.
test(the_cross_reference_referral_destructures) :-
    Result = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_74_7), cite(member_state_identification_of_a_market_surveillance_authority_under_article_74_7)), [resolution(cite(member_state_identification_of_a_market_surveillance_authority_under_article_74_7), not_attempted), inputs_relied_on([in_direct_connection_with_the_provision_of_financial_services - true, member_state_identified_another_authority_under_article_74_7 - absent])]),
    Result = needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), Status), inputs_relied_on(Pairs)]),
    Citation == eu_reg_2024_1689_art_74_7,
    Status == not_attempted,
    Pairs = [_ - true, _ - absent],
    citation(Target, _TargetRecord).
test(the_open_textured_referral_destructures) :-
    Result = needs_legal_review(open_textured(access_necessary_to_fulfil_the_tasks, cite(eu_reg_2024_1689_art_74_12)), [inputs_relied_on([access_necessary_to_fulfil_the_tasks - unsure])]),
    Result = needs_legal_review(open_textured(Judgement, cite(Citation)), [inputs_relied_on(Pairs)]),
    Judgement == access_necessary_to_fulfil_the_tasks,
    Pairs == [access_necessary_to_fulfil_the_tasks - unsure],
    citation(Citation, _Record).
test(indeterminate_holds_exactly_one_bare_key) :-
    Result = indeterminate([high_risk_classification]),
    Result = indeterminate([MissingKey]),
    atom(MissingKey).
test(the_ai_office_atoms_are_distinct) :-
    dif(ai_office_exclusively_competent_under_article_75_1_a, ai_office_exclusively_competent_under_article_75_1_b),
    dif(ai_office_not_exclusively_competent, ai_office_not_competent_for_this_deployer),
    dif(not_applicable_on_date, ai_office_not_exclusively_competent).
test(the_market_surveillance_atoms_are_distinct) :-
    dif(national_financial_supervisory_authority, authority_identified_by_the_member_state_under_article_74_7),
    dif(sectoral_market_surveillance_authority_under_annex_i_section_a, authority_designated_by_the_member_state_under_article_74_3),
    dif(european_data_protection_supervisor, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity),
    dif(national_market_surveillance_authority, data_protection_supervisory_authority_or_authority_under_articles_41_to_44_of_directive_2016_680).
test(the_access_and_confidentiality_atoms_are_distinct) :-
    dif(full_access_to_be_granted_by_the_provider, no_access_right_under_article_74_12),
    dif(source_code_access_to_be_granted, no_source_code_access_under_article_74_13),
    dif(access_to_be_granted_by_the_market_surveillance_authority, no_access_right_under_article_77_1),
    dif(testing_to_be_organised_by_the_market_surveillance_authority, no_testing_duty_under_article_77_3),
    dif(bound_to_respect_confidentiality_under_article_78_1, not_bound_by_article_78_1),
    dif(prior_consultation_of_the_originating_authority_and_the_deployer_required, no_prior_consultation_required_under_article_78_3).
test(the_testing_atoms_are_distinct) :-
    dif(may_suspend_terminate_or_require_modification, no_measure_under_article_76_3),
    dif(meets_article_76_4, does_not_indicate_how_to_challenge_it),
    dif(does_not_indicate_the_grounds, indicates_neither_the_grounds_nor_how_to_challenge_it).
test(the_ai_office_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_75_1, Record),
    Record = [label - _, ref - _].
test(the_dating_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_113_c_i, _Record).
test(implements_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2024_1689_art_78_3).

test(a_well_formed_profile_is_not_reported_as_a_problem, fail) :-
    powers_and_confidentiality_input_problems([attribute(high_risk_classification, not_high_risk)], [_|_]).
test(implements_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2024_1689_art_78).
test(the_placeholder_citation_is_gone, fail) :-
    citation(eu_todo_primary_source, _Record).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_value_outside_its_enumeration_is_wrong_type, a_crisp_key_given_unsure_is_wrong_type, an_outside_fact_given_a_bare_boolean_is_wrong_type, a_key_outside_the_contract_is_unknown, a_repeated_contract_key_is_a_duplicate, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, the_verdict_term_carries_status_result_basis_and_citations, the_basis_term_copies_the_attested_statement_whole, the_cross_reference_referral_destructures, the_open_textured_referral_destructures, indeterminate_holds_exactly_one_bare_key, the_ai_office_atoms_are_distinct, the_market_surveillance_atoms_are_distinct, the_access_and_confidentiality_atoms_are_distinct, the_testing_atoms_are_distinct, the_ai_office_citation_is_recorded, the_dating_citation_is_recorded, implements_succeeds_for_a_recorded_key]).
cp_test_fail_names([a_well_formed_profile_is_not_reported_as_a_problem, implements_fails_for_an_unrecorded_key, the_placeholder_citation_is_gone]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
