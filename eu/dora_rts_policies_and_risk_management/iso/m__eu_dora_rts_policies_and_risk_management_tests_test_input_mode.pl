% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_policies_and_risk_management_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_dora_rts_policies_and_risk_management, [dora_rts_policies_and_risk_management_status/2, dora_rts_policies_and_risk_management_status_values/1, rts_policies_and_risk_management_duties_required/3, rts_policies_and_risk_management_duties_complete/3, rts_policies_and_risk_management_duties_outstanding/3]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_kernel, [dora_rts_policies_and_risk_management_input_problems/2]).
:- use_module(m__eu_dora_rts_policies_and_risk_management_fixtures, [dora_rts_policies_and_risk_management_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_status(Profile, complete).
test(bound_incomplete_with_fixed_citations) :-
    dora_rts_policies_and_risk_management_profile_for(one_failing_network_security, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, incomplete, Citations),
    clausal_msort(Citations, [cite(eu_reg_2024_1774_art_1), cite(eu_reg_2024_1774_art_2_1), cite(eu_reg_2024_1774_art_2_2), cite(eu_reg_2024_1774_art_3)]).
test(bound_simplified_framework_entity_in_every_query) :-
    dora_rts_policies_and_risk_management_profile_for(article_16_1_entity, Profile),
    rts_policies_and_risk_management_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_policies_and_risk_management_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    rts_policies_and_risk_management_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(bound_gate_absent_in_every_query) :-
    dora_rts_policies_and_risk_management_profile_for(gate_absent, Profile),
    rts_policies_and_risk_management_duties_required(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_policies_and_risk_management_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []),
    rts_policies_and_risk_management_duties_outstanding(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(bound_absent_duty_key) :-
    dora_rts_policies_and_risk_management_profile_for(one_duty_absent, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, indeterminate([risk_treatment_procedure_ensures_assessment_of_corrective_actions]), []),
    rts_policies_and_risk_management_duties_outstanding(Profile, indeterminate([risk_treatment_procedure_ensures_assessment_of_corrective_actions]), []).
test(bound_referral_with_its_citation) :-
    dora_rts_policies_and_risk_management_profile_for(unsure_review, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, needs_legal_review(open_textured(security_policies_reviewed_in_accordance_with_article_6_5, cite(eu_reg_2024_1774_art_2_2_j)), [inputs_relied_on(_Pairs)]), []).
test(bound_none_outstanding) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    rts_policies_and_risk_management_duties_outstanding(Profile, none_outstanding, _Citations).
test(bound_outstanding_second_paragraph_duty) :-
    dora_rts_policies_and_risk_management_profile_for(second_paragraph_failing, Profile),
    rts_policies_and_risk_management_duties_outstanding(Profile, outstanding([assessment_of_corrective_actions]), [cite(eu_reg_2024_1774_art_3_c_run2)]).
test(bound_input_problems_for_an_unsure_gate) :-
    dora_rts_policies_and_risk_management_profile_for(unsure_gate, Profile),
    rts_policies_and_risk_management_duties_required(Profile, input_problems([wrong_type(financial_entity_is_article_16_1_entity)]), []).
test(bound_input_problems_for_duplicate_and_unknown_keys) :-
    dora_rts_policies_and_risk_management_profile_for(duplicate_and_unknown_keys, Profile),
    rts_policies_and_risk_management_duties_outstanding(Profile, input_problems([duplicate_key(security_policies_ensure_security_of_networks), unknown_key(entity_type)]), []).
test(bound_input_problems_for_a_list_that_is_not_attributes) :-
    dora_rts_policies_and_risk_management_profile_for(not_an_attribute_list, Profile),
    rts_policies_and_risk_management_duties_complete(Profile, input_problems([wrong_type(profile)]), []).
test(an_empty_profile_has_no_problem) :-
    dora_rts_policies_and_risk_management_input_problems([], []).
test(an_unbound_profile_is_wrong_type) :-
    dora_rts_policies_and_risk_management_input_problems(_Profile, [wrong_type(profile)]).
test(a_partial_list_is_wrong_type) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(financial_entity_is_article_16_1_entity, false)|_Tail], [wrong_type(profile)]).
test(an_unbound_element_is_wrong_type) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(financial_entity_is_article_16_1_entity, false), _Element], [wrong_type(profile)]).
test(an_atom_profile_is_wrong_type) :-
    dora_rts_policies_and_risk_management_input_problems(profile, [wrong_type(profile)]).
test(an_unbound_key_is_named_as_given) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(ProfileKey, true)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == ProfileKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(ProfileKey, true), attribute(ProfileKey, false)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == ProfileKey.
test(an_integer_key_and_a_float_key_are_two_keys) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(7, true), attribute(7.0, true)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(an_unknown_key_value_is_never_checked) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(entity_type, _Value)], [unknown_key(entity_type)]).
test(an_unbound_contract_value_is_wrong_type) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(security_policies_ensure_security_of_networks, _Value)], [wrong_type(security_policies_ensure_security_of_networks)]).
test(a_number_value_is_wrong_type) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(security_policies_ensure_security_of_networks, 1)], [wrong_type(security_policies_ensure_security_of_networks)]).
test(unsure_is_a_judgement_value) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(security_policies_ensure_security_of_networks, unsure)], []).
test(a_duplicate_key_is_never_also_wrong_type) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(security_policies_ensure_security_of_networks, maybe), attribute(security_policies_ensure_security_of_networks, true)], [duplicate_key(security_policies_ensure_security_of_networks)]).
test(contract_problems_come_in_contract_order_before_unknown_keys) :-
    dora_rts_policies_and_risk_management_input_problems([attribute(entity_type, bank), attribute(security_policies_ensure_security_of_networks, 1), attribute(financial_entity_is_article_16_1_entity, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity), wrong_type(security_policies_ensure_security_of_networks), unknown_key(entity_type)].
test(the_input_check_answers_once) :-
    findall(Problems, dora_rts_policies_and_risk_management_input_problems([attribute(entity_type, bank), attribute(entity_type, bank)], Problems), AllProblems),
    AllProblems == [[unknown_key(entity_type)]].

test(every_other_bound_status_is_rejected, fail) :-
    dora_rts_policies_and_risk_management_profile_for(all_performed, Profile),
    dora_rts_policies_and_risk_management_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_policies_and_risk_management_status(Profile, Other).

cp_test_names([status_holds_with_the_verdict_bound, bound_incomplete_with_fixed_citations, bound_simplified_framework_entity_in_every_query, bound_gate_absent_in_every_query, bound_absent_duty_key, bound_referral_with_its_citation, bound_none_outstanding, bound_outstanding_second_paragraph_duty, bound_input_problems_for_an_unsure_gate, bound_input_problems_for_duplicate_and_unknown_keys, bound_input_problems_for_a_list_that_is_not_attributes, an_empty_profile_has_no_problem, an_unbound_profile_is_wrong_type, a_partial_list_is_wrong_type, an_unbound_element_is_wrong_type, an_atom_profile_is_wrong_type, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_integer_key_and_a_float_key_are_two_keys, an_unknown_key_value_is_never_checked, an_unbound_contract_value_is_wrong_type, a_number_value_is_wrong_type, unsure_is_a_judgement_value, a_duplicate_key_is_never_also_wrong_type, contract_problems_come_in_contract_order_before_unknown_keys, the_input_check_answers_once]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
