% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_policies_and_controls_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_kernel, [dora_rts_simplified_policies_and_controls_input_problems/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_dora_rts_simplified_policies_and_controls, [simplified_policies_and_controls_duties_required/3, simplified_policies_and_controls_duties_complete/3, simplified_policies_and_controls_duties_outstanding/3, dora_rts_simplified_policies_and_controls_status/2]).
:- use_module(m__eu_dora_rts_simplified_policies_and_controls_fixtures, [dora_rts_simplified_policies_and_controls_profile_for/2]).

status_of(Subject, Status) :-
    dora_rts_simplified_policies_and_controls_profile_for(Subject, Profile),
    dora_rts_simplified_policies_and_controls_status(Profile, Status).

test(complete_holds_bound) :-
    status_of(all_duties_performed, complete).
test(incomplete_holds_bound) :-
    status_of(one_duty_not_performed, incomplete).
test(gate_false_holds_bound_with_its_citation) :-
    dora_rts_simplified_policies_and_controls_profile_for(article_16_1_entity_false, Profile),
    simplified_policies_and_controls_duties_complete(Profile, not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(gate_absent_holds_bound) :-
    status_of(gate_not_stated, indeterminate([financial_entity_is_article_16_1_entity])).
test(duty_absent_holds_bound) :-
    status_of(one_duty_not_stated, indeterminate([user_accountability_ensured])).
test(referral_holds_bound) :-
    status_of(one_duty_unsure, needs_legal_review(open_textured(premises_and_data_centres_protected, cite(eu_reg_2024_1774_art_32_2)), [inputs_relied_on(_)])).
test(required_holds_bound) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    simplified_policies_and_controls_duties_required(Profile, required([internal_governance_and_control_framework|_]), _).
test(outstanding_holds_bound) :-
    dora_rts_simplified_policies_and_controls_profile_for(one_duty_not_performed, Profile),
    simplified_policies_and_controls_duties_outstanding(Profile, outstanding([teleworking_and_private_devices]), [cite(eu_reg_2024_1774_art_35)]).
test(none_outstanding_holds_bound) :-
    dora_rts_simplified_policies_and_controls_profile_for(all_duties_performed, Profile),
    simplified_policies_and_controls_duties_outstanding(Profile, none_outstanding, _).
test(unknown_key_refused_bound) :-
    status_of(microenterprise_key_given, input_problems([unknown_key(financial_entity_is_microenterprise)])).
test(duplicate_gate_refused_bound) :-
    status_of(gate_given_twice, input_problems([duplicate_key(financial_entity_is_article_16_1_entity)])).
test(unsure_gate_refused_bound) :-
    status_of(gate_unsure, input_problems([wrong_type(financial_entity_is_article_16_1_entity)])).
test(not_a_list_refused_bound) :-
    status_of(not_an_attribute_list, input_problems([wrong_type(profile)])).
test(an_empty_profile_has_no_problem) :-
    dora_rts_simplified_policies_and_controls_input_problems([], Problems),
    Problems == [].
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_rts_simplified_policies_and_controls_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(user_accountability_ensured, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(a_foreign_element_is_not_an_attribute_list) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(user_accountability_ensured, true), entity], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_key_is_named_as_given) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(FirstNamed), unknown_key(SecondNamed)],
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(Key, true), attribute(Key, false)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(an_integer_and_a_float_key_are_two_keys) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(7, true), attribute(7.0, true)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(an_unknown_key_value_is_never_checked) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(dora_entity_type, _)], Problems),
    Problems == [unknown_key(dora_entity_type)].
test(a_float_value_is_wrong_type) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(user_accountability_ensured, 1.0)], Problems),
    Problems == [wrong_type(user_accountability_ensured)].
test(an_unbound_value_is_wrong_type) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(user_accountability_ensured, _)], Problems),
    Problems == [wrong_type(user_accountability_ensured)].
test(a_judgement_key_accepts_unsure) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(user_accountability_ensured, unsure)], Problems),
    Problems == [].
test(a_duplicate_is_never_also_wrong_type) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(user_accountability_ensured, maybe), attribute(user_accountability_ensured, true)], Problems),
    Problems == [duplicate_key(user_accountability_ensured)].
test(problems_follow_contract_order_then_unknown_keys) :-
    dora_rts_simplified_policies_and_controls_input_problems([attribute(financial_entity_is_microenterprise, true), attribute(user_accountability_ensured, maybe), attribute(financial_entity_is_article_16_1_entity, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity), wrong_type(user_accountability_ensured), unknown_key(financial_entity_is_microenterprise)].
test(a_present_duty_key_is_checked_when_the_gate_is_false) :-
    simplified_policies_and_controls_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(user_accountability_ensured, yes)], Result, Citations),
    Result == input_problems([wrong_type(user_accountability_ensured)]),
    Citations == [].

test(complete_rejects_incomplete_bound, fail) :-
    status_of(all_duties_performed, incomplete).
test(incomplete_rejects_complete_bound, fail) :-
    status_of(one_duty_not_performed, complete).

cp_test_names([complete_holds_bound, incomplete_holds_bound, gate_false_holds_bound_with_its_citation, gate_absent_holds_bound, duty_absent_holds_bound, referral_holds_bound, required_holds_bound, outstanding_holds_bound, none_outstanding_holds_bound, unknown_key_refused_bound, duplicate_gate_refused_bound, unsure_gate_refused_bound, not_a_list_refused_bound, an_empty_profile_has_no_problem, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_foreign_element_is_not_an_attribute_list, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_integer_and_a_float_key_are_two_keys, an_unknown_key_value_is_never_checked, a_float_value_is_wrong_type, an_unbound_value_is_wrong_type, a_judgement_key_accepts_unsure, a_duplicate_is_never_also_wrong_type, problems_follow_contract_order_then_unknown_keys, a_present_duty_key_is_checked_when_the_gate_is_false]).
cp_test_fail_names([complete_rejects_incomplete_bound, incomplete_rejects_complete_bound]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
