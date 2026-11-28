% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_powers_and_confidentiality_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_powers_and_confidentiality_kernel, [powers_and_confidentiality_input_problems/2]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_powers_and_confidentiality, [ai_office_competence/5, market_surveillance_authority/5, provider_material_access/5, fundamental_rights_body_access/5, real_world_testing_measure/4, testing_decision_statement/4, confidentiality_duty/4, confidential_disclosure_consultation/4, powers_and_confidentiality_status/2, powers_and_confidentiality_status_values/1]).
:- use_module(m__eu_ai_act_powers_and_confidentiality_fixtures, [powers_and_confidentiality_profile_for/2]).

statement(Value, attested(Value, attestation(host_service, recorded_moment, statement_supplied, none))).

test(status_holds_with_the_verdict_bound) :-
    powers_and_confidentiality_profile_for(todo_baseline_subject, Request),
    powers_and_confidentiality_status(Request, required).
test(confidentiality_with_the_result_bound) :-
    confidentiality_duty([attribute(involved_in_the_application_of_this_regulation, true), attribute(obtained_in_carrying_out_its_tasks_and_activities, true)], date(2025, 8, 2), bound_to_respect_confidentiality_under_article_78_1, [cite(eu_reg_2024_1689_art_78_1)]).
test(material_access_with_the_result_bound) :-
    provider_material_access([attribute(high_risk_classification, high_risk_under_annex_iii), attribute(access_necessary_to_fulfil_the_tasks, true)], documentation_and_data_sets, date(2028, 1, 1), full_access_to_be_granted_by_the_provider, [cite(eu_reg_2024_1689_art_74_12)]).
test(testing_measure_with_the_result_bound) :-
    real_world_testing_measure([attribute(informed_of_a_serious_incident, true)], date(2026, 9, 1), may_suspend_terminate_or_require_modification, _).
test(authority_with_the_result_and_basis_bound) :-
    market_surveillance_authority([attribute(union_institution_status, union_institution_body_office_or_agency)], date(2026, 9, 1), european_data_protection_supervisor, [], [cite(eu_reg_2024_1689_art_74_9)]).
test(an_empty_profile_has_no_problem) :-
    powers_and_confidentiality_input_problems([], Problems),
    Problems == [].
test(a_profile_of_every_type_has_no_problem) :-
    statement(true, Designation),
    statement(false, Platform),
    powers_and_confidentiality_input_problems([attribute(union_institution_status, not_a_union_institution_body_office_or_agency), attribute(part_of_a_designated_very_large_online_platform_or_search_engine, Platform), attribute(high_risk_classification, high_risk_under_annex_iii), attribute(member_state_designated_another_authority_under_article_74_3, Designation), attribute(access_necessary_to_fulfil_the_tasks, unsure), attribute(informed_of_a_serious_incident, false)], Problems),
    Problems == [].
test(an_attestation_with_url_evidence_is_accepted) :-
    powers_and_confidentiality_input_problems([attribute(member_state_identified_another_authority_under_article_74_7, attested(true, attestation(host_service, recorded_moment, gazette_entry, url(official_journal_page, retrieved_moment))))], Problems),
    Problems == [].
test(an_unbound_profile_is_not_an_attribute_list) :-
    powers_and_confidentiality_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_a_stray_element_is_not_an_attribute_list) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, true), colour], Problems),
    Problems == [wrong_type(profile)].
test(a_list_with_an_unbound_element_is_not_an_attribute_list) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, true), _], Problems),
    Problems == [wrong_type(profile)].
test(an_atom_is_not_an_attribute_list) :-
    powers_and_confidentiality_input_problems(profile, Problems),
    Problems == [wrong_type(profile)].
test(an_unknown_key_is_named_and_its_value_never_read) :-
    powers_and_confidentiality_input_problems([attribute(colour, _)], Problems),
    Problems == [unknown_key(colour)].
test(an_unknown_key_repeated_is_named_once) :-
    powers_and_confidentiality_input_problems([attribute(colour, blue), attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(a_number_key_is_unknown) :-
    powers_and_confidentiality_input_problems([attribute(42, true)], Problems),
    Problems == [unknown_key(42)].
test(an_unbound_key_is_unknown_as_given) :-
    powers_and_confidentiality_input_problems([attribute(GivenKey, true)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == GivenKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    powers_and_confidentiality_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    powers_and_confidentiality_input_problems([attribute(SharedKey, true), attribute(SharedKey, false)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == SharedKey.
test(a_duplicate_key_with_equal_values) :-
    powers_and_confidentiality_input_problems([attribute(decision_indicates_the_grounds, true), attribute(decision_indicates_the_grounds, true)], Problems),
    Problems == [duplicate_key(decision_indicates_the_grounds)].
test(a_duplicate_key_is_never_also_a_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(decision_indicates_the_grounds, maybe), attribute(decision_indicates_the_grounds, 7)], Problems),
    Problems == [duplicate_key(decision_indicates_the_grounds)].
test(a_crisp_key_given_unsure_is_a_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, unsure)], Problems),
    Problems == [wrong_type(informed_of_a_serious_incident)].
test(a_judgement_given_another_atom_is_a_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(grounds_that_the_testing_conditions_are_not_met, perhaps)], Problems),
    Problems == [wrong_type(grounds_that_the_testing_conditions_are_not_met)].
test(an_enumeration_given_another_atom_is_a_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(annex_iii_area, annex_iii_point_9)], Problems),
    Problems == [wrong_type(annex_iii_area)].
test(a_quoted_string_is_a_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(decision_indicates_the_grounds, 'True')], Problems),
    Problems == [wrong_type(decision_indicates_the_grounds)].
test(an_outside_fact_given_bare_true_is_a_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(part_of_a_designated_very_large_online_platform_or_search_engine, true)], Problems),
    Problems == [wrong_type(part_of_a_designated_very_large_online_platform_or_search_engine)].
test(an_outside_fact_with_three_attestation_fields_is_a_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(member_state_designated_another_authority_under_article_74_3, attested(true, attestation(host_service, recorded_moment, none)))], Problems),
    Problems == [wrong_type(member_state_designated_another_authority_under_article_74_3)].
test(an_outside_fact_with_an_unbound_reason_is_a_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(member_state_designated_another_authority_under_article_74_3, attested(true, attestation(host_service, recorded_moment, _, none)))], Problems),
    Problems == [wrong_type(member_state_designated_another_authority_under_article_74_3)].
test(an_outside_fact_with_a_value_not_boolean_is_a_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(member_state_identified_another_authority_under_article_74_7, attested(unsure, attestation(host_service, recorded_moment, statement_supplied, none)))], Problems),
    Problems == [wrong_type(member_state_identified_another_authority_under_article_74_7)].
test(an_attested_term_on_a_crisp_key_is_a_wrong_type) :-
    statement(true, Attested),
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, Attested)], Problems),
    Problems == [wrong_type(informed_of_a_serious_incident)].
test(an_unbound_value_of_a_contract_key_is_a_wrong_type) :-
    powers_and_confidentiality_input_problems([attribute(informed_of_a_serious_incident, _)], Problems),
    Problems == [wrong_type(informed_of_a_serious_incident)].
test(problems_come_in_contract_order_then_unknown_keys) :-
    powers_and_confidentiality_input_problems([attribute(colour, blue), attribute(high_risk_classification, maybe), attribute(union_institution_status, nobody), attribute(shade, red)], Problems),
    Problems == [wrong_type(union_institution_status), wrong_type(high_risk_classification), unknown_key(colour), unknown_key(shade)].
test(query_problems_profile_then_item_then_date) :-
    provider_material_access([attribute(colour, blue)], drawings, date(2026, 2, 30), Result, Citations),
    Result == input_problems([unknown_key(colour), wrong_type(item), wrong_type(assessment_date)]),
    Citations == [].
test(an_unbound_item_is_a_wrong_type) :-
    provider_material_access([], _, date(2026, 9, 1), Result, _),
    Result == input_problems([wrong_type(item)]).
test(a_wrong_request_is_a_wrong_type) :-
    fundamental_rights_body_access([], complaint, date(2026, 9, 1), Result, Citations),
    Result == input_problems([wrong_type(request)]),
    Citations == [].
test(an_input_problem_answer_has_empty_basis) :-
    ai_office_competence(profile, date(2026, 9, 1), Result, Basis, Citations),
    Result == input_problems([wrong_type(profile)]),
    Basis == [],
    Citations == [].
test(an_unbound_date_is_a_wrong_type) :-
    testing_decision_statement([], _, Result, _),
    Result == input_problems([wrong_type(assessment_date)]).
test(a_float_day_is_a_wrong_type) :-
    confidentiality_duty([], date(2026, 9, 1.0), Result, _),
    Result == input_problems([wrong_type(assessment_date)]).
test(a_year_beyond_9999_is_a_wrong_type) :-
    confidentiality_duty([], date(10000, 1, 1), Result, _),
    Result == input_problems([wrong_type(assessment_date)]).
test(month_thirteen_is_a_wrong_type) :-
    market_surveillance_authority([], date(2027, 13, 1), Result, Basis, _),
    Result == input_problems([wrong_type(assessment_date)]),
    Basis == [].
test(april_has_thirty_days) :-
    real_world_testing_measure([], date(2027, 4, 31), Result, _),
    Result == input_problems([wrong_type(assessment_date)]).
test(the_year_1900_has_no_leap_day) :-
    confidentiality_duty([], date(1900, 2, 29), Result, _),
    Result == input_problems([wrong_type(assessment_date)]).
test(the_year_2000_has_a_leap_day) :-
    confidentiality_duty([], date(2000, 2, 29), Result, Citations),
    Result == not_applicable_on_date,
    sort(Citations, CitationSet),
    sort([cite(eu_reg_2024_1689_art_113), cite(eu_reg_2024_1689_art_113_b)], CitationSet).
test(a_date_of_wrong_arity_is_a_wrong_type) :-
    confidential_disclosure_consultation([], date(2026, 9), Result, _),
    Result == input_problems([wrong_type(assessment_date)]).
test(an_absent_key_asks_for_itself) :-
    testing_decision_statement([], date(2026, 9, 1), Result, Citations),
    Result == indeterminate([decision_indicates_the_grounds]),
    Citations == [].

test(every_other_bound_status_is_rejected, fail) :-
    powers_and_confidentiality_profile_for(todo_baseline_subject, Request),
    powers_and_confidentiality_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, required),
    powers_and_confidentiality_status(Request, Other).
test(confidentiality_with_a_wrong_result_bound, fail) :-
    confidentiality_duty([attribute(involved_in_the_application_of_this_regulation, true), attribute(obtained_in_carrying_out_its_tasks_and_activities, true)], date(2025, 8, 2), not_bound_by_article_78_1, _).
test(disclosure_with_a_wrong_result_bound, fail) :-
    confidential_disclosure_consultation([attribute(exchanged_on_a_confidential_basis_between_competent_authorities, false), attribute(high_risk_classification, not_high_risk)], date(2026, 9, 1), prior_consultation_of_the_originating_authority_and_the_deployer_required, _).

cp_test_names([status_holds_with_the_verdict_bound, confidentiality_with_the_result_bound, material_access_with_the_result_bound, testing_measure_with_the_result_bound, authority_with_the_result_and_basis_bound, an_empty_profile_has_no_problem, a_profile_of_every_type_has_no_problem, an_attestation_with_url_evidence_is_accepted, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_list_with_a_stray_element_is_not_an_attribute_list, a_list_with_an_unbound_element_is_not_an_attribute_list, an_atom_is_not_an_attribute_list, an_unknown_key_is_named_and_its_value_never_read, an_unknown_key_repeated_is_named_once, a_number_key_is_unknown, an_unbound_key_is_unknown_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, a_duplicate_key_with_equal_values, a_duplicate_key_is_never_also_a_wrong_type, a_crisp_key_given_unsure_is_a_wrong_type, a_judgement_given_another_atom_is_a_wrong_type, an_enumeration_given_another_atom_is_a_wrong_type, a_quoted_string_is_a_wrong_type, an_outside_fact_given_bare_true_is_a_wrong_type, an_outside_fact_with_three_attestation_fields_is_a_wrong_type, an_outside_fact_with_an_unbound_reason_is_a_wrong_type, an_outside_fact_with_a_value_not_boolean_is_a_wrong_type, an_attested_term_on_a_crisp_key_is_a_wrong_type, an_unbound_value_of_a_contract_key_is_a_wrong_type, problems_come_in_contract_order_then_unknown_keys, query_problems_profile_then_item_then_date, an_unbound_item_is_a_wrong_type, a_wrong_request_is_a_wrong_type, an_input_problem_answer_has_empty_basis, an_unbound_date_is_a_wrong_type, a_float_day_is_a_wrong_type, a_year_beyond_9999_is_a_wrong_type, month_thirteen_is_a_wrong_type, april_has_thirty_days, the_year_1900_has_no_leap_day, the_year_2000_has_a_leap_day, a_date_of_wrong_arity_is_a_wrong_type, an_absent_key_asks_for_itself]).
cp_test_fail_names([every_other_bound_status_is_rejected, confidentiality_with_a_wrong_result_bound, disclosure_with_a_wrong_result_bound]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
