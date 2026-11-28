% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_asset_management_and_cryptography_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_kernel, [dora_rts_asset_management_and_cryptography_input_problems/2]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_citations, [citation/2, implements/1]).

test(the_complete_answers_are_distinct) :-
    dif(complete, incomplete),
    dif(complete, simplified_framework_entity),
    dif(incomplete, simplified_framework_entity).
test(the_outstanding_answers_are_distinct) :-
    dif(none_outstanding, simplified_framework_entity),
    dif(none_outstanding, complete).
test(the_judgement_value_unsure_is_not_a_boolean) :-
    dif(unsure, true),
    dif(unsure, false).
test(the_required_term_carries_its_duties) :-
    Result = required([ict_asset_management_policy, prompt_certificate_renewal]),
    Result = required(Duties),
    Duties == [ict_asset_management_policy, prompt_certificate_renewal].
test(the_outstanding_term_carries_its_duties) :-
    Result = outstanding([legacy_ict_system_risk_assessment_records]),
    Result = outstanding(Duties),
    Duties == [legacy_ict_system_risk_assessment_records].
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([financial_entity_is_article_16_1_entity]),
    Result = indeterminate([MissingKey]),
    MissingKey == financial_entity_is_article_16_1_entity.
test(the_referral_term_destructures) :-
    Result = needs_legal_review(open_textured(certificates_renewed_promptly_before_expiration, cite(eu_reg_2024_1774_art_7_5)), [inputs_relied_on([financial_entity_is_article_16_1_entity - false, certificates_renewed_promptly_before_expiration - unsure])]),
    Result = needs_legal_review(open_textured(Key, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    Key == certificates_renewed_promptly_before_expiration,
    CitationKey == eu_reg_2024_1774_art_7_5,
    Pairs == [financial_entity_is_article_16_1_entity - false, certificates_renewed_promptly_before_expiration - unsure].
test(an_empty_profile_has_no_problem) :-
    dora_rts_asset_management_and_cryptography_input_problems([], []).
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, true), attribute(ict_asset_management_policy_developed_documented_and_implemented, unsure)], []).
test(a_well_formed_profile_gives_exactly_one_answer) :-
    findall(Problems, dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_is_article_16_1_entity, false)], Problems), Answers),
    Answers == [[]].
test(unsure_on_a_fact_key_is_wrong_type) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_is_microenterprise, unsure)], [wrong_type(financial_entity_is_microenterprise)]).
test(a_repeated_contract_key_is_duplicate_key) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_article_16_1_entity, maybe)], [duplicate_key(financial_entity_is_article_16_1_entity)]).
test(an_unknown_key_comes_after_the_contract_key_problems) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(mystery_key, 7), attribute(financial_entity_is_microenterprise, 1)], [wrong_type(financial_entity_is_microenterprise), unknown_key(mystery_key)]).
test(a_term_that_is_not_an_attribute_list_is_wrong_type_profile) :-
    dora_rts_asset_management_and_cryptography_input_problems(not_a_list, [wrong_type(profile)]).
test(an_unbound_profile_is_wrong_type_profile) :-
    dora_rts_asset_management_and_cryptography_input_problems(_Profile, [wrong_type(profile)]).
test(the_gate_citation_is_recorded) :-
    citation(eu_reg_2022_2554_art_16_1, _Record).
test(the_first_fixed_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_4_1, [label - _Label, ref - _Reference, verbatim - _Verbatim]).
test(the_last_fixed_citation_is_recorded) :-
    citation(eu_reg_2024_1774_art_7_5, _Record).
test(the_provenance_marker_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2024_1774_art_6_2_d).

test(the_required_term_is_not_the_outstanding_term, fail) :-
    required([ict_asset_records]) = outstanding([ict_asset_records]).
test(unsure_on_a_fact_key_is_not_accepted, fail) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_is_microenterprise, unsure)], []).
test(the_provenance_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2024_1774_art_99).

cp_test_names([the_complete_answers_are_distinct, the_outstanding_answers_are_distinct, the_judgement_value_unsure_is_not_a_boolean, the_required_term_carries_its_duties, the_outstanding_term_carries_its_duties, the_indeterminate_term_names_one_key, the_referral_term_destructures, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_well_formed_profile_gives_exactly_one_answer, unsure_on_a_fact_key_is_wrong_type, a_repeated_contract_key_is_duplicate_key, an_unknown_key_comes_after_the_contract_key_problems, a_term_that_is_not_an_attribute_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, the_gate_citation_is_recorded, the_first_fixed_citation_is_recorded, the_last_fixed_citation_is_recorded, the_provenance_marker_succeeds_for_a_recorded_key]).
cp_test_fail_names([the_required_term_is_not_the_outstanding_term, unsure_on_a_fact_key_is_not_accepted, the_provenance_marker_fails_for_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
