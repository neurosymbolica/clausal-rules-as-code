% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_kernel, [powers_and_confidentiality_input_problems/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_citations, [citation/2, implements/1]).

test(the_market_surveillance_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_74_9, _Record).
test(the_ai_office_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_75_1_a, _Record).
test(the_confidentiality_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_78_1, _Record).
test(the_date_citation_is_recorded) :-
    citation(eu_reg_2024_1689_art_113_c_i, _Record).
test(an_outside_fact_target_is_recorded) :-
    citation(member_state_identification_of_a_market_surveillance_authority_under_article_74_7, _Record).
test(implements_holds_for_a_recorded_key) :-
    implements(eu_reg_2024_1689_art_76_3).
test(the_ai_office_verdict_atoms_are_distinct) :-
    dif(ai_office_exclusively_competent_under_article_75_1_a, ai_office_exclusively_competent_under_article_75_1_b),
    dif(ai_office_not_exclusively_competent, ai_office_not_competent_for_this_deployer),
    dif(not_applicable_on_date, ai_office_not_exclusively_competent).
test(the_authority_verdict_atoms_are_distinct) :-
    dif(national_market_surveillance_authority, national_financial_supervisory_authority),
    dif(authority_designated_by_the_member_state_under_article_74_3, authority_identified_by_the_member_state_under_article_74_7),
    dif(european_data_protection_supervisor, no_market_surveillance_authority_for_the_court_of_justice_in_its_judicial_capacity).
test(the_confidentiality_verdict_atoms_are_distinct) :-
    dif(bound_to_respect_confidentiality_under_article_78_1, not_bound_by_article_78_1),
    dif(no_prior_consultation_required_under_article_78_3, prior_consultation_of_the_originating_authority_and_the_deployer_required).
test(the_verdict_term_carries_status_and_citations) :-
    Verdict = powers_and_confidentiality_verdict(national_market_surveillance_authority, [cite(eu_reg_2024_1689_art_74_1)]),
    Verdict = powers_and_confidentiality_verdict(Status, Citations),
    Status == national_market_surveillance_authority,
    Citations == [cite(eu_reg_2024_1689_art_74_1)].
test(the_indeterminate_status_holds_one_key) :-
    Status = indeterminate([high_risk_classification]),
    Status = indeterminate(MissingKeys),
    MissingKeys == [high_risk_classification].
test(the_open_textured_referral_destructures) :-
    Status = needs_legal_review(open_textured(access_necessary_to_fulfil_the_tasks, cite(eu_reg_2024_1689_art_74_12)), [inputs_relied_on([access_necessary_to_fulfil_the_tasks - unsure])]),
    Status = needs_legal_review(open_textured(Key, cite(Citation)), [inputs_relied_on(Pairs)]),
    Key == access_necessary_to_fulfil_the_tasks,
    Citation == eu_reg_2024_1689_art_74_12,
    citation(Citation, _Record),
    Pairs == [access_necessary_to_fulfil_the_tasks - unsure].
test(the_cross_reference_referral_destructures) :-
    Status = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2024_1689_art_74_3), cite(member_state_designation_of_a_market_surveillance_authority_under_article_74_3)), [resolution(cite(member_state_designation_of_a_market_surveillance_authority_under_article_74_3), not_attempted), inputs_relied_on([member_state_designated_another_authority_under_article_74_3 - absent])]),
    Status = needs_legal_review(cross_reference_unresolved(cite(Citation), cite(Target)), [resolution(cite(Target), Resolution), inputs_relied_on(Pairs)]),
    Citation == eu_reg_2024_1689_art_74_3,
    Resolution == not_attempted,
    citation(Target, _Record),
    Pairs == [member_state_designated_another_authority_under_article_74_3 - absent].
test(the_basis_term_carries_the_attested_value) :-
    Basis = [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, attested(true, attestation(host, date(2026, 11, 1), designation_seen, none)))],
    Basis = [outside_fact(Key, attested(Value, attestation(_By, _At, _Reason, Evidence)))],
    Key == part_of_a_designated_very_large_online_platform_or_search_engine,
    Value == true,
    Evidence == none.
test(an_empty_profile_has_no_problem) :-
    powers_and_confidentiality_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    powers_and_confidentiality_input_problems([attribute(union_institution_status, not_a_union_institution_body_office_or_agency), attribute(high_risk_classification, high_risk_under_annex_iii), attribute(annex_iii_area, annex_iii_point_6), attribute(in_direct_connection_with_the_provision_of_financial_services, unsure), attribute(informed_of_a_serious_incident, false), attribute(member_state_designated_another_authority_under_article_74_3, attested(false, attestation(host, date(2026, 11, 1), no_designation, none)))], Problems),
    Problems == [].
test(a_wrong_value_then_an_unknown_key) :-
    powers_and_confidentiality_input_problems([attribute(colour, red), attribute(high_risk_classification, maybe)], Problems),
    Problems == [wrong_type(high_risk_classification), unknown_key(colour)].
test(a_repeated_key_is_a_duplicate_only) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, true), attribute(informed_of_a_serious_incident, wrong)], Problems),
    Problems == [duplicate_key(informed_of_a_serious_incident)].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(decision_indicates_the_grounds, unsure)], Problems),
    Problems == [wrong_type(decision_indicates_the_grounds)].
test(an_outside_fact_given_a_bare_boolean_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(part_of_a_designated_very_large_online_platform_or_search_engine, true)], Problems),
    Problems == [wrong_type(part_of_a_designated_very_large_online_platform_or_search_engine)].
test(an_attestation_with_an_unbound_reason_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(member_state_identified_another_authority_under_article_74_7, attested(true, attestation(host, date(2026, 11, 1), _Reason, none)))], Problems),
    Problems == [wrong_type(member_state_identified_another_authority_under_article_74_7)].
test(an_attested_value_on_a_plain_key_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(access_necessary_to_fulfil_the_tasks, attested(true, attestation(host, at, reason, none)))], Problems),
    Problems == [wrong_type(access_necessary_to_fulfil_the_tasks)].
test(a_list_of_non_attributes_is_not_a_profile) :-
    powers_and_confidentiality_input_problems([colour], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_a_profile) :-
    powers_and_confidentiality_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(a_number_key_is_unknown) :-
    powers_and_confidentiality_input_problems([attribute(7, true)], Problems),
    Problems == [unknown_key(7)].

test(implements_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2024_1689_art_76_99).
test(the_placeholder_citation_is_gone, fail) :-
    citation(eu_todo_primary_source, _Record).
test(a_well_formed_profile_is_not_a_problem_profile, fail) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, true)], [_|_]).

cp_test_names([the_market_surveillance_citation_is_recorded, the_ai_office_citation_is_recorded, the_confidentiality_citation_is_recorded, the_date_citation_is_recorded, an_outside_fact_target_is_recorded, implements_holds_for_a_recorded_key, the_ai_office_verdict_atoms_are_distinct, the_authority_verdict_atoms_are_distinct, the_confidentiality_verdict_atoms_are_distinct, the_verdict_term_carries_status_and_citations, the_indeterminate_status_holds_one_key, the_open_textured_referral_destructures, the_cross_reference_referral_destructures, the_basis_term_carries_the_attested_value, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_wrong_value_then_an_unknown_key, a_repeated_key_is_a_duplicate_only, a_crisp_key_given_unsure_is_wrong_type, an_outside_fact_given_a_bare_boolean_is_wrong_type, an_attestation_with_an_unbound_reason_is_wrong_type, an_attested_value_on_a_plain_key_is_wrong_type, a_list_of_non_attributes_is_not_a_profile, an_unbound_profile_is_not_a_profile, a_number_key_is_unknown]).
cp_test_fail_names([implements_fails_for_an_unrecorded_key, the_placeholder_citation_is_gone, a_well_formed_profile_is_not_a_problem_profile]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
