% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_dora_ict_third_party_contract_policy_assessment_and_exit, [ict_third_party_contract_policy_assessment_and_exit_duties_required/3, ict_third_party_contract_policy_assessment_and_exit_duties_complete/3, ict_third_party_contract_policy_assessment_and_exit_duties_outstanding/3]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_kernel, [dora_ict_third_party_contract_policy_assessment_and_exit_input_problems/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_fixtures, [dora_ict_third_party_contract_policy_assessment_and_exit_profile_for/2, dora_ict_third_party_contract_policy_assessment_and_exit_expected/3]).

test(an_exempt_microenterprise_answers_policy_not_required_bound) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(exempt_microenterprise, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]),
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
test(an_absent_article_16_key_is_named_bound) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(article_16_1_absent, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(an_absent_microenterprise_key_is_named_bound) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(microenterprise_absent, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, indeterminate([financial_entity_is_microenterprise]), []).
test(an_absent_trigger_is_named_by_the_required_query_bound) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(trigger_absent_all_performed, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, indeterminate([ict_services_provided_by_intra_group_service_providers]), []).
test(the_required_list_holds_bound) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_without_intra_group, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_expected(all_performed_without_intra_group, required, Expected),
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, Expected, _).
test(complete_holds_bound) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_with_intra_group, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, complete, Citations),
    length(Citations, 17).
test(incomplete_holds_bound) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(renewal_process_not_performed, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, incomplete, Citations),
    length(Citations, 17).
test(an_outstanding_list_holds_bound) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(renewal_process_not_performed, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, outstanding([renewal_process]), [cite(eu_reg_2024_1773_art_8_4)]).
test(none_outstanding_holds_bound) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(all_performed_without_intra_group, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, none_outstanding, Citations),
    length(Citations, 17).
test(a_referral_holds_bound) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(unsure_point_duty, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_expected(unsure_point_duty, complete, Referral),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, Referral, []).
test(a_malformed_profile_lists_its_problems_in_order) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(malformed_profile, Profile),
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(Profile, [duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(financial_entity_is_microenterprise), wrong_type(policy_specifies_renewal_process), unknown_key(dora_entity_type)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(financial_entity_is_microenterprise, false)|_], [wrong_type(profile)]).
test(an_unbound_element_is_not_an_attribute) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(financial_entity_is_microenterprise, false), _], [wrong_type(profile)]).
test(a_foreign_element_is_not_an_attribute) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(financial_entity_is_microenterprise, false), stray_element], [wrong_type(profile)]).
test(an_unbound_key_is_reported_as_given) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(GivenKey, true)], Problems),
    Problems = [unknown_key(ReportedKey)],
    ReportedKey == GivenKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems = [unknown_key(FirstReported), unknown_key(SecondReported)],
    FirstReported == FirstKey,
    SecondReported == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(SharedKey, true), attribute(SharedKey, false)], Problems),
    Problems = [unknown_key(Reported)],
    Reported == SharedKey.
test(an_integer_and_a_float_key_are_two_keys) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(7, true), attribute(7.0, true)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(a_compound_key_is_unknown) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(entity(type), bank)], [unknown_key(entity(type))]).
test(an_unknown_key_with_an_unbound_value_has_no_other_problem) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(dora_entity_type, _)], [unknown_key(dora_entity_type)]).
test(a_repeated_unknown_key_is_named_once) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(dora_entity_type, bank), attribute(dora_entity_type, insurer)], [unknown_key(dora_entity_type)]).
test(a_duplicate_with_equal_values_is_a_duplicate) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_article_16_1_entity, false)], [duplicate_key(financial_entity_is_article_16_1_entity)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(policy_specifies_renewal_process, _)], [wrong_type(policy_specifies_renewal_process)]).
test(a_float_value_is_wrong_type) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(financial_entity_is_microenterprise, 1.0)], [wrong_type(financial_entity_is_microenterprise)]).
test(unsure_is_wrong_type_for_a_fact_key) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(ict_services_provided_by_intra_group_service_providers, unsure)], [wrong_type(ict_services_provided_by_intra_group_service_providers)]).
test(unsure_is_well_typed_for_a_judgement_key) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(policy_specifies_renewal_process, unsure)], []).
test(two_true_exemptions_are_no_problem) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_microenterprise, true)], []).
test(a_problem_profile_gets_input_problems_from_every_query) :-
    ict_third_party_contract_policy_assessment_and_exit_duties_required(no_profile_given, input_problems([wrong_type(profile)]), []),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(no_profile_given, input_problems([wrong_type(profile)]), []),
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(no_profile_given, input_problems([wrong_type(profile)]), []).
test(a_present_duty_key_is_checked_by_the_required_query) :-
    ict_third_party_contract_policy_assessment_and_exit_duties_required([attribute(financial_entity_is_article_16_1_entity, true), attribute(policy_specifies_renewal_process, 7)], input_problems([wrong_type(policy_specifies_renewal_process)]), []).

test(an_exempt_microenterprise_is_not_complete_when_bound, fail) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(exempt_microenterprise, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, complete, _).
test(an_absent_article_16_key_never_names_the_microenterprise_key, fail) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(article_16_1_absent, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, indeterminate([financial_entity_is_microenterprise]), _).
test(a_referral_with_the_paragraph_citation_is_rejected, fail) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(unsure_point_duty, Profile),
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, needs_legal_review(open_textured(policy_ensures_provider_reports, cite(eu_reg_2024_1773_art_9_2)), _), _).

cp_test_names([an_exempt_microenterprise_answers_policy_not_required_bound, an_absent_article_16_key_is_named_bound, an_absent_microenterprise_key_is_named_bound, an_absent_trigger_is_named_by_the_required_query_bound, the_required_list_holds_bound, complete_holds_bound, incomplete_holds_bound, an_outstanding_list_holds_bound, none_outstanding_holds_bound, a_referral_holds_bound, a_malformed_profile_lists_its_problems_in_order, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_unbound_element_is_not_an_attribute, a_foreign_element_is_not_an_attribute, an_unbound_key_is_reported_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_integer_and_a_float_key_are_two_keys, a_compound_key_is_unknown, an_unknown_key_with_an_unbound_value_has_no_other_problem, a_repeated_unknown_key_is_named_once, a_duplicate_with_equal_values_is_a_duplicate, an_unbound_value_of_a_contract_key_is_wrong_type, a_float_value_is_wrong_type, unsure_is_wrong_type_for_a_fact_key, unsure_is_well_typed_for_a_judgement_key, two_true_exemptions_are_no_problem, a_problem_profile_gets_input_problems_from_every_query, a_present_duty_key_is_checked_by_the_required_query]).
cp_test_fail_names([an_exempt_microenterprise_is_not_complete_when_bound, an_absent_article_16_key_never_names_the_microenterprise_key, a_referral_with_the_paragraph_citation_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
