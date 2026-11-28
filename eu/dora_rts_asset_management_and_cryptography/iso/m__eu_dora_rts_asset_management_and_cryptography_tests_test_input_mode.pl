% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_asset_management_and_cryptography_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_dora_rts_asset_management_and_cryptography, [dora_rts_asset_management_and_cryptography_status/2, dora_rts_asset_management_and_cryptography_status_values/1, rts_asset_management_and_cryptography_duties_required/3, rts_asset_management_and_cryptography_duties_complete/3, rts_asset_management_and_cryptography_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_kernel, [dora_rts_asset_management_and_cryptography_input_problems/2]).
:- use_module(m__eu_dora_rts_asset_management_and_cryptography_fixtures, [dora_rts_asset_management_and_cryptography_profile_for/2]).

fixed_citation_list([cite(eu_reg_2024_1774_art_4_1), cite(eu_reg_2024_1774_art_4_2), cite(eu_reg_2024_1774_art_5_1), cite(eu_reg_2024_1774_art_5_2), cite(eu_reg_2024_1774_art_6_1), cite(eu_reg_2024_1774_art_6_2), cite(eu_reg_2024_1774_art_6_3), cite(eu_reg_2024_1774_art_6_4), cite(eu_reg_2024_1774_art_6_5), cite(eu_reg_2024_1774_art_7_1), cite(eu_reg_2024_1774_art_7_2), cite(eu_reg_2024_1774_art_7_3), cite(eu_reg_2024_1774_art_7_4), cite(eu_reg_2024_1774_art_7_5)]).

microenterprise_duties([ict_asset_management_policy, ict_asset_lifecycle_monitoring_and_management, ict_asset_records, ict_asset_management_procedure, criticality_assessment_criteria, encryption_and_cryptographic_controls_policy, encryption_policy_design_basis, rules_for_encryption_of_data_at_rest_and_in_transit, rules_for_encryption_of_data_in_use, rules_for_encryption_of_network_connections_and_external_traffic, rules_for_cryptographic_key_management, protection_of_data_in_use_where_encryption_not_possible, cryptographic_technique_selection_criteria, mitigation_where_leading_practices_not_followed, cryptographic_technology_update_provisions, mitigation_where_cryptographic_technology_not_updated, recording_of_mitigation_and_monitoring_measures, cryptographic_key_lifecycle_requirements, cryptographic_key_protection_controls, key_protection_controls_design_basis, cryptographic_key_replacement_methods, certificate_register, prompt_certificate_renewal]).

test(status_holds_with_the_verdict_bound) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile),
    dora_rts_asset_management_and_cryptography_status(Profile, complete).
test(complete_holds_with_result_and_citations_bound) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile),
    fixed_citation_list(Citations),
    rts_asset_management_and_cryptography_duties_complete(Profile, complete, Citations).
test(required_holds_with_the_microenterprise_duties_bound) :-
    dora_rts_asset_management_and_cryptography_profile_for(microenterprise_all_performed, Profile),
    microenterprise_duties(Duties),
    fixed_citation_list(Citations),
    rts_asset_management_and_cryptography_duties_required(Profile, required(Duties), Citations).
test(outstanding_holds_with_the_list_and_citations_bound) :-
    dora_rts_asset_management_and_cryptography_profile_for(several_duties_outstanding, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, outstanding([cryptographic_technique_selection_criteria, mitigation_where_leading_practices_not_followed, certificate_register]), [cite(eu_reg_2024_1774_art_6_3), cite(eu_reg_2024_1774_art_7_4)]).
test(referral_holds_with_the_reason_bound) :-
    dora_rts_asset_management_and_cryptography_profile_for(unsure_certificate_renewal, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, needs_legal_review(open_textured(certificates_renewed_promptly_before_expiration, cite(eu_reg_2024_1774_art_7_5)), [inputs_relied_on(_Pairs)]), []).
test(gate_answer_holds_with_the_citation_bound) :-
    dora_rts_asset_management_and_cryptography_profile_for(article_16_1_entity, Profile),
    rts_asset_management_and_cryptography_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(an_unbound_profile_is_wrong_type_profile) :-
    dora_rts_asset_management_and_cryptography_input_problems(_Profile, [wrong_type(profile)]).
test(an_unbound_profile_gets_input_problems_from_every_query) :-
    rts_asset_management_and_cryptography_duties_required(_FirstProfile, input_problems([wrong_type(profile)]), []),
    rts_asset_management_and_cryptography_duties_complete(_SecondProfile, input_problems([wrong_type(profile)]), []),
    rts_asset_management_and_cryptography_duties_outstanding(_ThirdProfile, input_problems([wrong_type(profile)]), []).
test(a_partial_list_is_wrong_type_profile) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_is_article_16_1_entity, false)|_Rest], [wrong_type(profile)]).
test(a_non_attribute_element_is_wrong_type_profile) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_is_article_16_1_entity, false), something_else], [wrong_type(profile)]).
test(a_non_list_profile_is_wrong_type_profile) :-
    dora_rts_asset_management_and_cryptography_input_problems(not_a_profile, [wrong_type(profile)]).
test(an_empty_profile_has_no_problem) :-
    dora_rts_asset_management_and_cryptography_input_problems([], []).
test(an_unbound_key_is_named_as_given) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(an_unknown_key_repeated_is_named_once) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_type, one), attribute(financial_entity_type, two)], [unknown_key(financial_entity_type)]).
test(an_unknown_key_value_is_not_checked) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_type, _Value)], [unknown_key(financial_entity_type)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(certificate_register_created_maintained_and_kept_up_to_date, _Value)], [wrong_type(certificate_register_created_maintained_and_kept_up_to_date)]).
test(unsure_is_wrong_type_for_a_fact_key) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], [wrong_type(financial_entity_is_article_16_1_entity)]).
test(unsure_is_allowed_for_a_judgement_key) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(certificate_register_created_maintained_and_kept_up_to_date, unsure)], []).
test(a_number_is_wrong_type) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_is_microenterprise, 1.0)], [wrong_type(financial_entity_is_microenterprise)]).
test(a_duplicate_key_is_never_also_wrong_type) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_is_microenterprise, maybe), attribute(financial_entity_is_microenterprise, true)], [duplicate_key(financial_entity_is_microenterprise)]).
test(problems_follow_contract_order_then_unknown_keys) :-
    dora_rts_asset_management_and_cryptography_input_problems([attribute(financial_entity_type, credit_institution), attribute(certificates_renewed_promptly_before_expiration, yes), attribute(financial_entity_is_article_16_1_entity, 7), attribute(financial_entity_is_article_16_1_entity, false)], [duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(certificates_renewed_promptly_before_expiration), unknown_key(financial_entity_type)]).

test(every_other_bound_status_is_rejected, fail) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile),
    dora_rts_asset_management_and_cryptography_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_asset_management_and_cryptography_status(Profile, Other).
test(incomplete_is_rejected_when_bound_on_a_complete_profile, fail) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile),
    rts_asset_management_and_cryptography_duties_complete(Profile, incomplete, _).
test(required_rejects_the_microenterprise_list_for_a_non_microenterprise, fail) :-
    dora_rts_asset_management_and_cryptography_profile_for(non_microenterprise_all_performed, Profile),
    microenterprise_duties(Duties),
    rts_asset_management_and_cryptography_duties_required(Profile, required(Duties), _).

cp_test_names([status_holds_with_the_verdict_bound, complete_holds_with_result_and_citations_bound, required_holds_with_the_microenterprise_duties_bound, outstanding_holds_with_the_list_and_citations_bound, referral_holds_with_the_reason_bound, gate_answer_holds_with_the_citation_bound, an_unbound_profile_is_wrong_type_profile, an_unbound_profile_gets_input_problems_from_every_query, a_partial_list_is_wrong_type_profile, a_non_attribute_element_is_wrong_type_profile, a_non_list_profile_is_wrong_type_profile, an_empty_profile_has_no_problem, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_unknown_keys, an_unknown_key_repeated_is_named_once, an_unknown_key_value_is_not_checked, an_unbound_value_of_a_contract_key_is_wrong_type, unsure_is_wrong_type_for_a_fact_key, unsure_is_allowed_for_a_judgement_key, a_number_is_wrong_type, a_duplicate_key_is_never_also_wrong_type, problems_follow_contract_order_then_unknown_keys]).
cp_test_fail_names([every_other_bound_status_is_rejected, incomplete_is_rejected_when_bound_on_a_complete_profile, required_rejects_the_microenterprise_list_for_a_non_microenterprise]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
