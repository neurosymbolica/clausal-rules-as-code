% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [dora_rts_review_report_format_status/2, dora_rts_review_report_format_status_values/1, ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_complete/3, ict_risk_framework_review_report_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_review_report_format_kernel, [dora_rts_review_report_format_input_problems/2]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    dora_rts_review_report_format_status(Profile, complete).
test(bound_complete_with_the_fixed_citations) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, complete, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).
test(bound_incomplete_with_the_fixed_citations) :-
    dora_rts_review_report_format_profile_for(approval_date_missing, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, incomplete, [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)]).
test(bound_simplified_framework_entity) :-
    dora_rts_review_report_format_profile_for(article_16_1_entity, Profile),
    ict_risk_framework_review_report_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(bound_not_requested) :-
    dora_rts_review_report_format_profile_for(report_not_requested, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, framework_review_report_not_requested, []).
test(bound_gate_question) :-
    dora_rts_review_report_format_profile_for(article_16_1_status_not_stated, Profile),
    ict_risk_framework_review_report_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(bound_request_question) :-
    dora_rts_review_report_format_profile_for(request_not_stated, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, indeterminate([authority_requested_framework_review_report]), []).
test(bound_outstanding_list) :-
    dora_rts_review_report_format_profile_for(approval_date_and_external_sources_missing, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, outstanding([report_states_approval_date, report_uses_external_sources]), [cite(eu_reg_2024_1774_art_27_2_b), cite(eu_reg_2024_1774_art_27_2_l_iv)]).
test(an_empty_profile_has_no_problem) :-
    dora_rts_review_report_format_input_problems([], []).
test(an_empty_profile_asks_the_gate) :-
    ict_risk_framework_review_report_duties_complete([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_rts_review_report_format_input_problems(_Profile, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    dora_rts_review_report_format_input_problems([attribute(financial_entity_is_microenterprise, true)|_Rest], [wrong_type(profile)]).
test(a_stray_element_makes_the_profile_wrong) :-
    dora_rts_review_report_format_input_problems([attribute(financial_entity_is_microenterprise, true), stray], [wrong_type(profile)]).
test(an_atom_is_not_a_profile) :-
    ict_risk_framework_review_report_duties_outstanding(foo, input_problems([wrong_type(profile)]), []).
test(an_unbound_key_is_named_as_given) :-
    dora_rts_review_report_format_input_problems([attribute(Key, true)], [unknown_key(Named)]),
    Named == Key.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_review_report_format_input_problems([attribute(Key, true), attribute(Key, false)], [unknown_key(Named)]),
    Named == Key.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_review_report_format_input_problems([attribute(First, true), attribute(Second, true)], [unknown_key(NamedFirst), unknown_key(NamedSecond)]),
    NamedFirst == First,
    NamedSecond == Second.
test(an_integer_and_a_float_key_are_two_keys) :-
    dora_rts_review_report_format_input_problems([attribute(7, yes), attribute(7.0, yes)], [unknown_key(7), unknown_key(7.0)]).
test(an_unknown_key_value_is_not_checked) :-
    dora_rts_review_report_format_input_problems([attribute(foo, _Anything)], [unknown_key(foo)]).
test(an_unbound_value_of_a_contract_key_is_a_wrong_type) :-
    dora_rts_review_report_format_input_problems([attribute(review_report_states_conclusions, _Value)], [wrong_type(review_report_states_conclusions)]).
test(a_number_for_a_fact_key_is_a_wrong_type) :-
    dora_rts_review_report_format_input_problems([attribute(financial_entity_is_microenterprise, 1)], [wrong_type(financial_entity_is_microenterprise)]).
test(unsure_for_a_judgement_key_is_well_formed) :-
    dora_rts_review_report_format_input_problems([attribute(review_report_states_conclusions, unsure)], []).
test(problems_come_in_the_fixed_order) :-
    dora_rts_review_report_format_input_problems([attribute(review_report_uses_external_sources, maybe), attribute(bar, 1), attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, true)], [duplicate_key(financial_entity_is_article_16_1_entity), wrong_type(review_report_uses_external_sources), unknown_key(bar)]).
test(a_present_duty_key_is_checked_even_in_the_required_query) :-
    ict_risk_framework_review_report_duties_required([attribute(financial_entity_is_article_16_1_entity, true), attribute(review_report_states_conclusions, maybe)], input_problems([wrong_type(review_report_states_conclusions)]), []).
test(unread_keys_beside_a_true_gate_are_no_problem) :-
    ict_risk_framework_review_report_duties_complete([attribute(financial_entity_is_article_16_1_entity, true), attribute(authority_requested_framework_review_report, false)], simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).

test(every_other_bound_status_is_rejected, fail) :-
    dora_rts_review_report_format_profile_for(complete_report_non_microenterprise, Profile),
    findall(Status, dora_rts_review_report_format_status(Profile, Status), [BaselineStatus]),
    dora_rts_review_report_format_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    dora_rts_review_report_format_status(Profile, Other).
test(bound_complete_is_rejected_for_a_missing_item, fail) :-
    dora_rts_review_report_format_profile_for(approval_date_missing, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, complete, _).
test(bound_outstanding_order_is_scored, fail) :-
    dora_rts_review_report_format_profile_for(approval_date_and_external_sources_missing, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, outstanding([report_uses_external_sources, report_states_approval_date]), _).

cp_test_names([status_holds_with_the_verdict_bound, bound_complete_with_the_fixed_citations, bound_incomplete_with_the_fixed_citations, bound_simplified_framework_entity, bound_not_requested, bound_gate_question, bound_request_question, bound_outstanding_list, an_empty_profile_has_no_problem, an_empty_profile_asks_the_gate, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_stray_element_makes_the_profile_wrong, an_atom_is_not_a_profile, an_unbound_key_is_named_as_given, the_same_unbound_key_twice_is_one_key, two_distinct_unbound_keys_are_two_keys, an_integer_and_a_float_key_are_two_keys, an_unknown_key_value_is_not_checked, an_unbound_value_of_a_contract_key_is_a_wrong_type, a_number_for_a_fact_key_is_a_wrong_type, unsure_for_a_judgement_key_is_well_formed, problems_come_in_the_fixed_order, a_present_duty_key_is_checked_even_in_the_required_query, unread_keys_beside_a_true_gate_are_no_problem]).
cp_test_fail_names([every_other_bound_status_is_rejected, bound_complete_is_rejected_for_a_missing_item, bound_outstanding_order_is_scored]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
