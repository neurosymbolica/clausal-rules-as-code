% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_ai_act_market_surveillance_procedures_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_ai_act_market_surveillance_procedures_market_surveillance_procedures, [risk_procedure_status/5, classification_procedure_status/5, classification_fine_status/5, compliant_risk_procedure_status/5, formal_non_compliance_status/5, provisional_measure_status/6, safeguard_time_limit/5]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_kernel, [market_surveillance_procedures_input_problems/2]).
:- use_module(m__eu_ai_act_market_surveillance_procedures_fixtures, [market_surveillance_procedures_profile_for/2, market_surveillance_procedures_assess/2]).

stated(Value, attested(Value, attestation(host, recorded_at, stated_reason, none))).

result_of(Subject, Result) :-
    market_surveillance_procedures_assess(Subject, market_surveillance_procedures_verdict(Result, _Basis, _Citations)).

test(bound_provisional_measures_holds) :-
    result_of(risk_provisional_measures, provisional_measures_required).
test(bound_article_79_5_to_9_holds) :-
    result_of(classification_article_79_applies, article_79_5_to_9_apply).
test(bound_both_fine_grounds_holds) :-
    result_of(fine_both_grounds, subject_to_fines_under_article_80_4_and_article_80_7).
test(bound_remove_the_risk_holds) :-
    result_of(compliant_risk_annex_three_on_its_date, relevant_operator_must_remove_the_risk).
test(bound_restrictive_measures_holds) :-
    result_of(formal_non_compliance_persists, restrictive_measures_required).
test(bound_deemed_justified_holds) :-
    result_of(provisional_day_after_period_end, measure_deemed_justified).
test(bound_thirty_days_holds) :-
    result_of(safeguard_objection_period_article_5, thirty_days_from_receipt_of_the_notification).
test(bound_result_basis_and_citations_hold_in_the_query) :-
    market_surveillance_procedures_profile_for(risk_evaluation_required, Profile),
    stated(true, ReasonFact),
    risk_procedure_status(Profile, date(2026, 9, 1), evaluation_required, [outside_fact(authority_has_sufficient_reason_to_consider_a_risk, ReasonFact)], _Citations).
test(bound_fine_query_holds) :-
    market_surveillance_procedures_profile_for(fine_misclassification_only, Profile),
    classification_fine_status(Profile, date(2027, 12, 2), subject_to_fines_under_article_80_7, _Basis, [cite(eu_reg_2024_1689_art_80_7)]).
test(bound_classification_query_holds) :-
    market_surveillance_procedures_profile_for(classification_without_reason, Profile),
    classification_procedure_status(Profile, date(2027, 12, 2), no_duty_under_article_80, [], [cite(eu_reg_2024_1689_art_80_1)]).
test(bound_compliant_query_holds) :-
    market_surveillance_procedures_profile_for(compliant_risk_without_finding, Profile),
    compliant_risk_procedure_status(Profile, date(2028, 1, 1), no_duty_under_article_82, [], [cite(eu_reg_2024_1689_art_82_1)]).
test(bound_formal_query_holds) :-
    market_surveillance_procedures_profile_for(formal_conforming_system, Profile),
    formal_non_compliance_status(Profile, date(2027, 12, 2), no_formal_non_compliance, [], _Citations).
test(a_term_that_is_not_a_list_is_a_wrong_profile) :-
    findall(Problems, market_surveillance_procedures_input_problems(not_a_list, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_a_wrong_profile) :-
    findall(Problems, market_surveillance_procedures_input_problems(_Unbound, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_partial_list_is_a_wrong_profile) :-
    findall(Problems, market_surveillance_procedures_input_problems([attribute(ce_marking_state, not_affixed)|_Tail], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_non_attribute_element_is_a_wrong_profile) :-
    market_surveillance_procedures_input_problems([attribute(ce_marking_state, not_affixed), colour], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_element_is_a_wrong_profile) :-
    market_surveillance_procedures_input_problems([_Element], Problems),
    Problems == [wrong_type(profile)].
test(an_empty_profile_has_no_problem) :-
    market_surveillance_procedures_input_problems([], Problems),
    Problems == [].
test(a_well_formed_profile_has_no_problem) :-
    market_surveillance_procedures_profile_for(formal_conforming_system, Profile),
    market_surveillance_procedures_input_problems(Profile, Problems),
    Problems == [].
test(a_duplicate_key_is_named_once_and_not_typed) :-
    market_surveillance_procedures_input_problems([attribute(technical_documentation_available, true), attribute(technical_documentation_available, maybe)], Problems),
    Problems == [duplicate_key(technical_documentation_available)].
test(a_crisp_key_given_unsure_is_a_wrong_type) :-
    market_surveillance_procedures_input_problems([attribute(classified_by_the_provider_as_non_high_risk_under_article_6_3, unsure)], Problems),
    Problems == [wrong_type(classified_by_the_provider_as_non_high_risk_under_article_6_3)].
test(a_judgement_given_unsure_is_well_typed) :-
    market_surveillance_procedures_input_problems([attribute(corrective_action_under_article_80_adequate_and_in_time, unsure)], Problems),
    Problems == [].
test(an_outside_fact_given_a_bare_boolean_is_a_wrong_type) :-
    market_surveillance_procedures_input_problems([attribute(authority_found_non_compliance, true)], Problems),
    Problems == [wrong_type(authority_found_non_compliance)].
test(an_attestation_with_an_unbound_field_is_a_wrong_type) :-
    market_surveillance_procedures_input_problems([attribute(authority_found_non_compliance, attested(true, attestation(host, _Moment, stated_reason, none)))], Problems),
    Problems == [wrong_type(authority_found_non_compliance)].
test(an_attested_value_on_a_crisp_key_is_a_wrong_type) :-
    stated(true, Fact),
    market_surveillance_procedures_input_problems([attribute(technical_documentation_available, Fact)], Problems),
    Problems == [wrong_type(technical_documentation_available)].
test(an_unbound_value_is_a_wrong_type) :-
    market_surveillance_procedures_input_problems([attribute(high_risk_classification, _Value)], Problems),
    Problems == [wrong_type(high_risk_classification)].
test(contract_problems_come_before_unknown_keys) :-
    market_surveillance_procedures_input_problems([attribute(colour, red), attribute(ce_marking_state, purple), attribute(colour, blue), attribute(shape, round)], Problems),
    Problems == [wrong_type(ce_marking_state), unknown_key(colour), unknown_key(shape)].
test(a_compound_key_is_named_as_given) :-
    market_surveillance_procedures_input_problems([attribute(shade(red), red)], Problems),
    Problems == [unknown_key(shade(red))].
test(a_number_key_is_unknown) :-
    market_surveillance_procedures_input_problems([attribute(7, red)], Problems),
    Problems == [unknown_key(7)].
test(a_query_answers_profile_problems_first) :-
    provisional_measure_status([attribute(colour, red)], not_a_date, date(2027, 13, 1), Result, Basis, Citations),
    Result == input_problems([unknown_key(colour), wrong_type(period_end), wrong_type(assessment_date)]),
    Basis == [],
    Citations == [].
test(the_period_problem_comes_before_the_date_problem) :-
    safeguard_time_limit([], weekly, date(2100, 2, 29), Result, Citations),
    Result == input_problems([wrong_type(period), wrong_type(assessment_date)]),
    Citations == [].
test(a_leap_day_is_a_real_day) :-
    risk_procedure_status([], date(2028, 2, 29), Result, _Basis, _Citations),
    Result == indeterminate([corrective_action_under_article_79_adequate_and_in_time]).
test(a_year_beyond_9999_is_a_wrong_date) :-
    compliant_risk_procedure_status([], date(10000, 1, 1), Result, _Basis, _Citations),
    Result == input_problems([wrong_type(assessment_date)]).
test(an_unbound_date_is_a_wrong_date) :-
    formal_non_compliance_status([], _Date, Result, _Basis, _Citations),
    Result == input_problems([wrong_type(assessment_date)]).
test(a_malformed_profile_wins_over_every_route) :-
    classification_fine_status(not_a_list, date(2028, 1, 1), Result, Basis, Citations),
    Result == input_problems([wrong_type(profile)]),
    Basis == [],
    Citations == [].

test(bound_corrective_action_on_provisional_profile_fails, fail) :-
    result_of(risk_provisional_measures, relevant_operator_must_take_corrective_action).
test(bound_wrong_basis_fails, fail) :-
    market_surveillance_procedures_profile_for(risk_evaluation_required, Profile),
    risk_procedure_status(Profile, date(2026, 9, 1), evaluation_required, [], _Citations).

cp_test_names([bound_provisional_measures_holds, bound_article_79_5_to_9_holds, bound_both_fine_grounds_holds, bound_remove_the_risk_holds, bound_restrictive_measures_holds, bound_deemed_justified_holds, bound_thirty_days_holds, bound_result_basis_and_citations_hold_in_the_query, bound_fine_query_holds, bound_classification_query_holds, bound_compliant_query_holds, bound_formal_query_holds, a_term_that_is_not_a_list_is_a_wrong_profile, an_unbound_profile_is_a_wrong_profile, a_partial_list_is_a_wrong_profile, a_non_attribute_element_is_a_wrong_profile, an_unbound_element_is_a_wrong_profile, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_duplicate_key_is_named_once_and_not_typed, a_crisp_key_given_unsure_is_a_wrong_type, a_judgement_given_unsure_is_well_typed, an_outside_fact_given_a_bare_boolean_is_a_wrong_type, an_attestation_with_an_unbound_field_is_a_wrong_type, an_attested_value_on_a_crisp_key_is_a_wrong_type, an_unbound_value_is_a_wrong_type, contract_problems_come_before_unknown_keys, a_compound_key_is_named_as_given, a_number_key_is_unknown, a_query_answers_profile_problems_first, the_period_problem_comes_before_the_date_problem, a_leap_day_is_a_real_day, a_year_beyond_9999_is_a_wrong_date, an_unbound_date_is_a_wrong_date, a_malformed_profile_wins_over_every_route]).
cp_test_fail_names([bound_corrective_action_on_provisional_profile_fails, bound_wrong_basis_fails]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
