% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [ai_office_competence/5, market_surveillance_authority/5, provider_material_access/5, fundamental_rights_body_access/5, confidentiality_duty/4, powers_and_confidentiality_status/2, powers_and_confidentiality_status_values/1]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_kernel, [powers_and_confidentiality_input_problems/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_profile_for/2]).

bound_request(query(confidentiality_duty, Profile, none, date(2025, 8, 2))) :-
    powers_and_confidentiality_profile_for(confidentiality_bound_on_application_day, Profile).

confidentiality_profile(Profile) :-
    powers_and_confidentiality_profile_for(confidentiality_bound_on_application_day, Profile).

test(status_holds_with_the_verdict_bound) :-
    bound_request(Request),
    powers_and_confidentiality_status(Request, bound_to_respect_confidentiality_under_article_78_1).
test(ai_office_answer_holds_with_every_output_bound) :-
    powers_and_confidentiality_profile_for(ai_office_point_a_on_application_day, Profile),
    ai_office_competence(Profile, date(2026, 8, 2), ai_office_exclusively_competent_under_article_75_1_a, [], [cite(eu_reg_2024_1689_art_75_1), cite(eu_reg_2024_1689_art_75_1_a)]).
test(market_basis_holds_the_attested_term_as_supplied) :-
    powers_and_confidentiality_profile_for(market_financial_identified, Profile),
    market_surveillance_authority(Profile, date(2027, 12, 2), authority_identified_by_the_member_state_under_article_74_7, [outside_fact(member_state_identified_another_authority_under_article_74_7, attested(true, attestation(host, attested_at, attested_reason, none)))], _).
test(an_empty_profile_has_no_problem) :-
    powers_and_confidentiality_input_problems([], []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    powers_and_confidentiality_input_problems(_Unbound, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, true)|_Rest], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_element_is_not_an_attribute) :-
    powers_and_confidentiality_input_problems([_Element], Problems),
    Problems == [wrong_type(profile)].
test(a_pair_element_is_not_an_attribute) :-
    powers_and_confidentiality_input_problems([informed_of_a_serious_incident - true], [wrong_type(profile)]).
test(an_atom_is_not_an_attribute_list) :-
    powers_and_confidentiality_input_problems(not_a_list, [wrong_type(profile)]).
test(an_unknown_key_is_named) :-
    powers_and_confidentiality_input_problems([attribute(an_unlisted_key, some_value)], [unknown_key(an_unlisted_key)]).
test(a_numeric_key_is_an_unknown_key) :-
    powers_and_confidentiality_input_problems([attribute(42, some_value)], [unknown_key(42)]).
test(an_unbound_key_is_named_as_given) :-
    powers_and_confidentiality_input_problems([attribute(Key, some_value)], Problems),
    Problems == [unknown_key(Key)].
test(two_distinct_unbound_keys_are_two_keys) :-
    powers_and_confidentiality_input_problems([attribute(FirstKey, 1), attribute(SecondKey, 2)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(one_unbound_key_used_twice_is_one_key) :-
    powers_and_confidentiality_input_problems([attribute(Key, 1), attribute(Key, 2)], Problems),
    Problems == [unknown_key(Key)].
test(a_repeated_unknown_key_is_named_once) :-
    powers_and_confidentiality_input_problems([attribute(an_unlisted_key, 1), attribute(an_unlisted_key, 2)], [unknown_key(an_unlisted_key)]).
test(a_duplicate_contract_key_reads_none_of_its_values) :-
    powers_and_confidentiality_input_problems([attribute(involved_in_the_application_of_this_regulation, perhaps), attribute(involved_in_the_application_of_this_regulation, never)], [duplicate_key(involved_in_the_application_of_this_regulation)]).
test(a_crisp_key_given_unsure_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, unsure)], [wrong_type(informed_of_a_serious_incident)]).
test(a_judgement_given_unsure_is_well_formed) :-
    powers_and_confidentiality_input_problems([attribute(grounds_that_the_testing_conditions_are_not_met, unsure)], []).
test(an_enumeration_key_given_another_atom_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(annex_iii_area, annex_iii_point_9)], [wrong_type(annex_iii_area)]).
test(a_string_boolean_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, "true")], [wrong_type(informed_of_a_serious_incident)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, _Value)], [wrong_type(informed_of_a_serious_incident)]).
test(an_attested_outside_fact_is_well_formed) :-
    powers_and_confidentiality_input_problems([attribute(member_state_designated_another_authority_under_article_74_3, attested(true, attestation(host, attested_at, attested_reason, url('https://example.org/designation', retrieved_at))))], []).
test(a_bare_boolean_outside_fact_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(part_of_a_designated_very_large_online_platform_or_search_engine, true)], [wrong_type(part_of_a_designated_very_large_online_platform_or_search_engine)]).
test(an_attested_value_outside_true_and_false_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(part_of_a_designated_very_large_online_platform_or_search_engine, attested(unsure, attestation(host, attested_at, attested_reason, none)))], [wrong_type(part_of_a_designated_very_large_online_platform_or_search_engine)]).
test(an_attestation_with_an_unbound_reason_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(member_state_identified_another_authority_under_article_74_7, attested(true, attestation(host, attested_at, _Reason, none)))], [wrong_type(member_state_identified_another_authority_under_article_74_7)]).
test(an_attestation_of_three_fields_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(member_state_identified_another_authority_under_article_74_7, attested(true, attestation(host, attested_at, none)))], [wrong_type(member_state_identified_another_authority_under_article_74_7)]).
test(an_attested_term_on_a_crisp_key_is_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, attested(true, attestation(host, attested_at, attested_reason, none)))], [wrong_type(informed_of_a_serious_incident)]).
test(problems_follow_the_contract_order_then_the_unknown_keys) :-
    powers_and_confidentiality_input_problems([attribute(an_unlisted_key, 1), attribute(disclosure_would_jeopardise_public_and_national_security_interests, perhaps), attribute(union_institution_status, a_member_state), attribute(decision_indicates_the_grounds, true), attribute(decision_indicates_the_grounds, false)], [wrong_type(union_institution_status), duplicate_key(decision_indicates_the_grounds), wrong_type(disclosure_would_jeopardise_public_and_national_security_interests), unknown_key(an_unlisted_key)]).
test(the_input_check_yields_one_solution_for_an_unbound_profile) :-
    findall(Problems, powers_and_confidentiality_input_problems(_Unbound, Problems), Solutions),
    length(Solutions, 1).
test(a_query_answers_input_problems_with_empty_basis_and_citations) :-
    ai_office_competence(not_a_list, date(2026, 9, 1), Result, Basis, Citations),
    Result == input_problems([wrong_type(profile)]),
    Basis == [],
    Citations == [].
test(an_impossible_day_is_a_date_problem) :-
    confidentiality_profile(Profile),
    confidentiality_duty(Profile, date(2026, 4, 31), input_problems([wrong_type(assessment_date)]), []).
test(the_twenty_ninth_of_february_in_a_common_year_is_a_date_problem) :-
    confidentiality_profile(Profile),
    confidentiality_duty(Profile, date(2027, 2, 29), input_problems([wrong_type(assessment_date)]), []).
test(the_twenty_ninth_of_february_in_a_leap_year_is_a_day) :-
    confidentiality_profile(Profile),
    confidentiality_duty(Profile, date(2028, 2, 29), bound_to_respect_confidentiality_under_article_78_1, _).
test(a_century_year_not_divisible_by_four_hundred_is_common) :-
    confidentiality_profile(Profile),
    confidentiality_duty(Profile, date(2100, 2, 29), input_problems([wrong_type(assessment_date)]), []).
test(a_century_year_divisible_by_four_hundred_is_leap) :-
    confidentiality_profile(Profile),
    confidentiality_duty(Profile, date(2400, 2, 29), bound_to_respect_confidentiality_under_article_78_1, _).
test(year_ten_thousand_is_a_date_problem) :-
    confidentiality_profile(Profile),
    confidentiality_duty(Profile, date(10000, 1, 1), input_problems([wrong_type(assessment_date)]), []).
test(year_one_is_a_day) :-
    confidentiality_profile(Profile),
    confidentiality_duty(Profile, date(1, 1, 1), not_applicable_on_date, _).
test(an_unbound_date_is_a_date_problem) :-
    confidentiality_profile(Profile),
    confidentiality_duty(Profile, _Date, Result, []),
    Result == input_problems([wrong_type(assessment_date)]).
test(a_date_of_atoms_is_a_date_problem) :-
    confidentiality_profile(Profile),
    confidentiality_duty(Profile, date('2026', 1, 1), input_problems([wrong_type(assessment_date)]), []).
test(an_unknown_item_is_an_argument_problem) :-
    powers_and_confidentiality_profile_for(material_documentation_on_classification_day, Profile),
    provider_material_access(Profile, training_data, date(2028, 1, 1), input_problems([wrong_type(item)]), []).
test(an_unbound_item_is_an_argument_problem) :-
    powers_and_confidentiality_profile_for(material_documentation_on_classification_day, Profile),
    provider_material_access(Profile, _Item, date(2028, 1, 1), Result, []),
    Result == input_problems([wrong_type(item)]).
test(an_unknown_request_is_an_argument_problem) :-
    powers_and_confidentiality_profile_for(rights_information_on_application_day, Profile),
    fundamental_rights_body_access(Profile, interview_of_the_provider, date(2026, 9, 1), input_problems([wrong_type(request)]), []).
test(problems_come_profile_first_then_item_then_date) :-
    provider_material_access([attribute(an_unlisted_key, 1)], training_data, date(2026, 2, 30), Result, []),
    Result == input_problems([unknown_key(an_unlisted_key), wrong_type(item), wrong_type(assessment_date)]).
test(an_unread_key_is_still_checked) :-
    powers_and_confidentiality_profile_for(confidentiality_bound_on_application_day, Profile),
    confidentiality_duty([attribute(annex_i_product, annex_i_section_c)|Profile], date(2026, 1, 1), input_problems([wrong_type(annex_i_product)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    bound_request(Request),
    powers_and_confidentiality_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, bound_to_respect_confidentiality_under_article_78_1),
    powers_and_confidentiality_status(Request, Other).
test(ai_office_point_a_carries_no_platform_basis, fail) :-
    powers_and_confidentiality_profile_for(ai_office_both_points_label_a, Profile),
    ai_office_competence(Profile, date(2026, 9, 1), _, [outside_fact(part_of_a_designated_very_large_online_platform_or_search_engine, _)], _).

cp_test_names([status_holds_with_the_verdict_bound, ai_office_answer_holds_with_every_output_bound, market_basis_holds_the_attested_term_as_supplied, an_empty_profile_has_no_problem, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_unbound_element_is_not_an_attribute, a_pair_element_is_not_an_attribute, an_atom_is_not_an_attribute_list, an_unknown_key_is_named, a_numeric_key_is_an_unknown_key, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, one_unbound_key_used_twice_is_one_key, a_repeated_unknown_key_is_named_once, a_duplicate_contract_key_reads_none_of_its_values, a_crisp_key_given_unsure_is_wrong_type, a_judgement_given_unsure_is_well_formed, an_enumeration_key_given_another_atom_is_wrong_type, a_string_boolean_is_wrong_type, an_unbound_value_of_a_contract_key_is_wrong_type, an_attested_outside_fact_is_well_formed, a_bare_boolean_outside_fact_is_wrong_type, an_attested_value_outside_true_and_false_is_wrong_type, an_attestation_with_an_unbound_reason_is_wrong_type, an_attestation_of_three_fields_is_wrong_type, an_attested_term_on_a_crisp_key_is_wrong_type, problems_follow_the_contract_order_then_the_unknown_keys, the_input_check_yields_one_solution_for_an_unbound_profile, a_query_answers_input_problems_with_empty_basis_and_citations, an_impossible_day_is_a_date_problem, the_twenty_ninth_of_february_in_a_common_year_is_a_date_problem, the_twenty_ninth_of_february_in_a_leap_year_is_a_day, a_century_year_not_divisible_by_four_hundred_is_common, a_century_year_divisible_by_four_hundred_is_leap, year_ten_thousand_is_a_date_problem, year_one_is_a_day, an_unbound_date_is_a_date_problem, a_date_of_atoms_is_a_date_problem, an_unknown_item_is_an_argument_problem, an_unbound_item_is_an_argument_problem, an_unknown_request_is_an_argument_problem, problems_come_profile_first_then_item_then_date, an_unread_key_is_still_checked]).
cp_test_fail_names([every_other_bound_status_is_rejected, ai_office_point_a_carries_no_platform_basis]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
