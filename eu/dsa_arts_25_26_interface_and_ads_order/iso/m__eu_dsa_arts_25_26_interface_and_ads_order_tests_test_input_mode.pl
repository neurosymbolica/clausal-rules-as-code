% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_25_26_interface_and_ads_order_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_dsa_arts_25_26_interface_and_ads_order, [dsa_arts_25_26_interface_and_ads_order_status/2, dsa_arts_25_26_interface_and_ads_order_status_values/1, section_3_application_status/4, art_25_interface_design_status/4, art_26_1_advertisement_transparency_status/4, art_26_2_commercial_communications_status/4, art_26_3_profiling_advertising_status/4]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_kernel, [dsa_arts_25_26_interface_and_ads_order_input_problems/2]).
:- use_module(m__eu_dsa_arts_25_26_interface_and_ads_order_fixtures, [dsa_arts_25_26_interface_and_ads_order_profile_for/2]).

status_query(section_3_application_status).
status_query(art_25_interface_design_status).
status_query(art_26_1_advertisement_transparency_status).
status_query(art_26_2_commercial_communications_status).
status_query(art_26_3_profiling_advertising_status).

test(status_holds_with_the_verdict_bound) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    dsa_arts_25_26_interface_and_ads_order_status(Profile, compliant).
test(bound_not_applicable_for_an_excluded_micro_enterprise) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(micro_enterprise_not_designated, Profile),
    dsa_arts_25_26_interface_and_ads_order_status(Profile, not_applicable).
test(bound_not_compliant_for_a_deceptive_interface) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(deceptive_interface_not_covered, Profile),
    dsa_arts_25_26_interface_and_ads_order_status(Profile, not_compliant).
test(bound_unresolved_for_a_missing_designation) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(micro_enterprise_designation_absent, Profile),
    dsa_arts_25_26_interface_and_ads_order_status(Profile, unresolved).
test(bound_section_3_applies_with_its_citations) :-
    section_3_application_status([attribute(provider_qualifies_as_micro_or_small_enterprise, false), attribute(provider_within_12_months_after_losing_micro_or_small_status, false)], section_3_applies, [], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]).
test(bound_article_26_3_prohibited) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(sensitive_profiling_advertisement, Profile),
    art_26_3_profiling_advertising_status(Profile, art_26_3_presentation_prohibited, [], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_26_3)]).
test(a_well_formed_profile_has_no_problem) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    dsa_arts_25_26_interface_and_ads_order_input_problems(Profile, []).
test(the_empty_profile_has_no_problem) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([], []).
test(a_malformed_value_answers_every_query_with_input_problems) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(malformed_value, Profile),
    findall(Query - Result - Basis - Citations, (status_query(Query), call(Query, Profile, Result, Basis, Citations)), Answers),
    Answers == [section_3_application_status - input_problems([wrong_type(advertisements_presented_to_recipient_on_interface)]) - [] - [], art_25_interface_design_status - input_problems([wrong_type(advertisements_presented_to_recipient_on_interface)]) - [] - [], art_26_1_advertisement_transparency_status - input_problems([wrong_type(advertisements_presented_to_recipient_on_interface)]) - [] - [], art_26_2_commercial_communications_status - input_problems([wrong_type(advertisements_presented_to_recipient_on_interface)]) - [] - [], art_26_3_profiling_advertising_status - input_problems([wrong_type(advertisements_presented_to_recipient_on_interface)]) - [] - []].
test(a_judgement_given_outside_its_values_is_wrong_type) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, maybe)], [wrong_type(interface_deceives_manipulates_or_impairs_free_and_informed_decisions)]).
test(an_unsure_judgement_is_well_formed) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(interface_deceives_manipulates_or_impairs_free_and_informed_decisions, unsure)], []).
test(an_unbound_key_is_an_unknown_key_as_given) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == UnboundKey.
test(a_number_key_is_an_unknown_key) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(42, true)], [unknown_key(42)]).
test(an_unbound_value_is_wrong_type) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(provider_qualifies_as_micro_or_small_enterprise, _)], [wrong_type(provider_qualifies_as_micro_or_small_enterprise)]).
test(a_repeated_contract_key_is_a_duplicate_only) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(provider_qualifies_as_micro_or_small_enterprise, true), attribute(provider_qualifies_as_micro_or_small_enterprise, wrong)], [duplicate_key(provider_qualifies_as_micro_or_small_enterprise)]).
test(unknown_keys_follow_contract_problems_in_first_occurrence_order) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(zeta_key, true), attribute(provider_qualifies_as_micro_or_small_enterprise, unsure), attribute(alpha_key, true), attribute(zeta_key, false)], [wrong_type(provider_qualifies_as_micro_or_small_enterprise), unknown_key(zeta_key), unknown_key(alpha_key)]).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems(_, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(provider_qualifies_as_micro_or_small_enterprise, true)|_], [wrong_type(profile)]).
test(a_foreign_element_is_not_an_attribute_list) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(provider_qualifies_as_micro_or_small_enterprise, true), provider_qualifies_as_micro_or_small_enterprise - true], [wrong_type(profile)]).
test(a_well_formed_attestation_is_accepted) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(designated_as_very_large_online_platform, attested(true, attestation(host_operator, attestation_time, commission_designation_list_checked, url(designation_address, retrieval_time))))], []).
test(an_attestation_with_an_unbound_argument_is_wrong_type) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(designated_as_very_large_online_platform, attested(true, attestation(host_operator, attestation_time, _, none)))], [wrong_type(designated_as_very_large_online_platform)]).
test(a_plain_boolean_designation_is_wrong_type) :-
    dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(designated_as_very_large_online_platform, true)], [wrong_type(designated_as_very_large_online_platform)]).
test(the_input_check_answers_once) :-
    findall(Problems, dsa_arts_25_26_interface_and_ads_order_input_problems([attribute(made_up_key, true), attribute(made_up_key, true)], Problems), AllProblems),
    AllProblems == [[unknown_key(made_up_key)]].

test(every_other_bound_status_is_rejected, fail) :-
    dsa_arts_25_26_interface_and_ads_order_profile_for(large_platform_all_duties_met, Profile),
    dsa_arts_25_26_interface_and_ads_order_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, compliant),
    dsa_arts_25_26_interface_and_ads_order_status(Profile, Other).

cp_test_names([status_holds_with_the_verdict_bound, bound_not_applicable_for_an_excluded_micro_enterprise, bound_not_compliant_for_a_deceptive_interface, bound_unresolved_for_a_missing_designation, bound_section_3_applies_with_its_citations, bound_article_26_3_prohibited, a_well_formed_profile_has_no_problem, the_empty_profile_has_no_problem, a_malformed_value_answers_every_query_with_input_problems, a_judgement_given_outside_its_values_is_wrong_type, an_unsure_judgement_is_well_formed, an_unbound_key_is_an_unknown_key_as_given, a_number_key_is_an_unknown_key, an_unbound_value_is_wrong_type, a_repeated_contract_key_is_a_duplicate_only, unknown_keys_follow_contract_problems_in_first_occurrence_order, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_foreign_element_is_not_an_attribute_list, a_well_formed_attestation_is_accepted, an_attestation_with_an_unbound_argument_is_wrong_type, a_plain_boolean_designation_is_wrong_type, the_input_check_answers_once]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
