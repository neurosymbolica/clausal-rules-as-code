% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_market_surveillance_procedures_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_market_surveillance_procedures_kernel, [market_surveillance_procedures_input_problems/2]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_citations, [citation/2, implements/1]).

test(the_article_79_2_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_79_2, _Record).
test(the_article_113_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_113, _Record).
test(the_article_83_1_g_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_83_1_g, _Record).
test(the_record_carries_label_ref_and_verbatim) :-
    citation(eu_reg_2024_1689_art_80_7, [label - _Label, ref - _Reference, verbatim - _Verbatim]).
test(implements_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2024_1689_art_81_1).
test(the_risk_procedure_atoms_are_distinct) :-
    dif(evaluation_required, relevant_operator_must_take_corrective_action),
    dif(relevant_operator_must_take_corrective_action, provisional_measures_required),
    dif(no_duty_under_article_79, not_applicable_on_date).
test(the_classification_atoms_are_distinct) :-
    dif(classification_evaluation_required, provider_must_bring_the_system_into_compliance),
    dif(provider_must_bring_the_system_into_compliance, article_79_5_to_9_apply),
    dif(no_duty_under_article_80, no_duty_under_article_79).
test(the_fine_atoms_are_distinct) :-
    dif(subject_to_fines_under_article_80_4_and_article_80_7, subject_to_fines_under_article_80_7),
    dif(subject_to_fines_under_article_80_7, subject_to_fines_under_article_80_4),
    dif(subject_to_fines_under_article_80_4, not_subject_to_fines_under_article_80).
test(the_provisional_measure_atoms_are_distinct) :-
    dif(union_safeguard_procedure, measure_deemed_justified),
    dif(measure_deemed_justified, objection_period_running).
test(the_time_limit_atoms_are_distinct) :-
    dif(thirty_days_from_receipt_of_the_notification, three_months_from_receipt_of_the_notification),
    dif(sixty_days_from_the_notification, six_months_from_the_notification).
test(the_verdict_term_carries_result_basis_and_citations) :-
    Attested = attested(true, attestation(host, date(2026, 11, 1), stated_by_the_authority, none)),
    Verdict = market_surveillance_procedures_verdict(evaluation_required, [outside_fact(authority_has_sufficient_reason_to_consider_a_risk, Attested)], [cite(eu_reg_2024_1689_art_79_1), cite(eu_reg_2024_1689_art_79_2)]),
    Verdict = market_surveillance_procedures_verdict(Result, Basis, Citations),
    Result == evaluation_required,
    Basis = [outside_fact(Key, Copied)],
    Key == authority_has_sufficient_reason_to_consider_a_risk,
    Copied == Attested,
    Citations == [cite(eu_reg_2024_1689_art_79_1), cite(eu_reg_2024_1689_art_79_2)].
test(the_indeterminate_status_holds_one_key) :-
    Result = indeterminate([authority_found_non_compliance]),
    Result = indeterminate([Key]),
    Key == authority_found_non_compliance.
test(the_referral_status_destructures) :-
    Result = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_79_8), cite(objection_to_a_provisional_measure)), [resolution(cite(objection_to_a_provisional_measure), not_attempted), inputs_relied_on([objection_raised_within_the_period - absent])]),
    Result = needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), Status), inputs_relied_on(Pairs)]),
    Citation == eu_reg_2024_1689_art_79_8,
    Status == not_attempted,
    Pairs == [objection_raised_within_the_period - absent].
test(an_empty_profile_has_no_problem) :-
    market_surveillance_procedures_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    market_surveillance_procedures_input_problems([attribute(authority_has_sufficient_reason_to_consider_a_risk, attested(true, attestation(host, date(2026, 11, 1), stated, none))), attribute(corrective_action_under_article_79_adequate_and_in_time, unsure), attribute(high_risk_classification, classified_under_annex_iii), attribute(ce_marking_state, not_affixed), attribute(registration_in_the_eu_database_carried_out, true)], Problems),
    Problems == [].
test(a_term_that_is_not_a_list_is_not_a_profile) :-
    market_surveillance_procedures_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_a_profile) :-
    market_surveillance_procedures_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_a_profile) :-
    market_surveillance_procedures_input_problems([attribute(ce_marking_state, not_affixed)|_Rest], Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_a_non_attribute_is_not_a_profile) :-
    market_surveillance_procedures_input_problems([attribute(ce_marking_state, not_affixed), ce_marking_state], Problems),
    Problems == [wrong_type(profile)].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    market_surveillance_procedures_input_problems([attribute(technical_documentation_available, unsure)], Problems),
    Problems == [wrong_type(technical_documentation_available)].
test(an_outside_fact_given_a_bare_boolean_is_wrong_type) :-
    market_surveillance_procedures_input_problems([attribute(objection_raised_within_the_period, true)], Problems),
    Problems == [wrong_type(objection_raised_within_the_period)].
test(an_attestation_with_an_unbound_argument_is_wrong_type) :-
    market_surveillance_procedures_input_problems([attribute(authority_found_non_compliance, attested(true, attestation(host, _At, stated, none)))], Problems),
    Problems == [wrong_type(authority_found_non_compliance)].
test(an_attested_term_on_a_plain_key_is_wrong_type) :-
    market_surveillance_procedures_input_problems([attribute(non_compliance_persists_after_the_period, attested(true, attestation(host, at, stated, none)))], Problems),
    Problems == [wrong_type(non_compliance_persists_after_the_period)].
test(an_enumeration_key_outside_its_atoms_is_wrong_type) :-
    market_surveillance_procedures_input_problems([attribute(eu_declaration_of_conformity_state, missing)], Problems),
    Problems == [wrong_type(eu_declaration_of_conformity_state)].
test(a_repeated_key_is_a_duplicate_and_not_wrong_type) :-
    market_surveillance_procedures_input_problems([attribute(ce_marking_state, not_affixed), attribute(ce_marking_state, nonsense)], Problems),
    Problems == [duplicate_key(ce_marking_state)].
test(contract_problems_come_before_unknown_keys) :-
    market_surveillance_procedures_input_problems([attribute(surplus_key, 1), attribute(registration_in_the_eu_database_carried_out, unsure), attribute(surplus_key, 2)], Problems),
    Problems == [wrong_type(registration_in_the_eu_database_carried_out), unknown_key(surplus_key)].
test(contract_problems_follow_the_contract_order) :-
    market_surveillance_procedures_input_problems([attribute(non_compliance_with_the_article_5_prohibition, maybe), attribute(classified_by_the_provider_as_non_high_risk_under_article_6_3, maybe)], Problems),
    Problems == [wrong_type(classified_by_the_provider_as_non_high_risk_under_article_6_3), wrong_type(non_compliance_with_the_article_5_prohibition)].
test(a_compound_key_is_an_unknown_key_as_given) :-
    market_surveillance_procedures_input_problems([attribute(surplus(key), true)], Problems),
    Problems == [unknown_key(surplus(key))].
test(the_input_check_yields_one_solution) :-
    findall(Problems, market_surveillance_procedures_input_problems([attribute(ce_marking_state, not_affixed)], Problems), Solutions),
    Solutions == [[]].

test(implements_fails_for_an_unrecorded_key, fail) :-
    implements(eu_todo_primary_source).
test(the_placeholder_citation_is_not_recorded, fail) :-
    citation(eu_todo_primary_source, _Record).
test(a_well_formed_profile_is_not_reported_as_a_problem, fail) :-
    market_surveillance_procedures_input_problems([attribute(ce_marking_state, not_affixed)], [_|_]).

cp_test_names([the_article_79_2_citation_is_recorded, the_article_113_citation_is_recorded, the_article_83_1_g_citation_is_recorded, the_record_carries_label_ref_and_verbatim, implements_succeeds_for_a_recorded_key, the_risk_procedure_atoms_are_distinct, the_classification_atoms_are_distinct, the_fine_atoms_are_distinct, the_provisional_measure_atoms_are_distinct, the_time_limit_atoms_are_distinct, the_verdict_term_carries_result_basis_and_citations, the_indeterminate_status_holds_one_key, the_referral_status_destructures, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_partial_list_is_not_a_profile, a_list_with_a_non_attribute_is_not_a_profile, a_crisp_key_given_unsure_is_wrong_type, an_outside_fact_given_a_bare_boolean_is_wrong_type, an_attestation_with_an_unbound_argument_is_wrong_type, an_attested_term_on_a_plain_key_is_wrong_type, an_enumeration_key_outside_its_atoms_is_wrong_type, a_repeated_key_is_a_duplicate_and_not_wrong_type, contract_problems_come_before_unknown_keys, contract_problems_follow_the_contract_order, a_compound_key_is_an_unknown_key_as_given, the_input_check_yields_one_solution]).
cp_test_fail_names([implements_fails_for_an_unrecorded_key, the_placeholder_citation_is_not_recorded, a_well_formed_profile_is_not_reported_as_a_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
