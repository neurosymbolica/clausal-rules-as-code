% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_third_party_contract_policy_dora_ict_third_party_contract_policy, [ict_third_party_contract_policy_duties_required/3, ict_third_party_contract_policy_duties_complete/3, ict_third_party_contract_policy_duties_outstanding/3, dora_ict_third_party_contract_policy_status/2, dora_ict_third_party_contract_policy_status_values/1]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_queries, [dora_ict_third_party_contract_policy_eligibility/3, dora_ict_third_party_contract_policy_compliance_check/3]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_fixtures, [dora_ict_third_party_contract_policy_profile_for/2]).

status_of(Subject, Status) :-
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile),
    dora_ict_third_party_contract_policy_status(Profile, Status).

test(every_named_status_is_in_the_table) :-
    dora_ict_third_party_contract_policy_status_values(StatusValues),
    member(complete, StatusValues),
    member(incomplete, StatusValues),
    member(policy_not_required, StatusValues),
    member(indeterminate, StatusValues),
    member(needs_legal_review, StatusValues),
    member(input_problems, StatusValues).
test(all_performed_is_complete) :-
    status_of(all_duties_performed_not_parent, complete).
test(one_duty_false_is_incomplete) :-
    status_of(one_duty_not_performed, incomplete).
test(microenterprise_is_policy_not_required) :-
    status_of(exempt_microenterprise, policy_not_required).
test(article_16_entity_is_policy_not_required) :-
    status_of(exempt_article_16_1_entity, policy_not_required).
test(article_16_exemption_beats_a_failing_duty) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_not_performed, BaseProfile),
    exclude_key(BaseProfile, financial_entity_is_article_16_1_entity, Remaining),
    ict_third_party_contract_policy_duties_complete([attribute(financial_entity_is_article_16_1_entity, true)|Remaining], policy_not_required, [cite(eu_reg_2022_2554_art_28_2)]).
test(group_duty_false_for_parent_is_incomplete) :-
    status_of(group_duty_not_performed_parent_undertaking, incomplete).
test(group_duty_false_for_non_parent_is_complete) :-
    status_of(group_duty_not_performed_not_parent, complete).
test(required_for_parent_lists_group_duty) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_parent_undertaking, Profile),
    ict_third_party_contract_policy_duties_required(Profile, required(Duties), _),
    member(group_application_of_policy, Duties).
test(absent_duty_key_is_indeterminate) :-
    status_of(one_duty_not_stated, indeterminate).
test(trigger_absent_group_false_is_indeterminate) :-
    status_of(parent_status_not_stated_group_duty_not_performed, indeterminate).
test(trigger_absent_group_true_is_complete) :-
    status_of(parent_status_not_stated_group_duty_performed, complete).
test(empty_profile_asks_article_16) :-
    ict_third_party_contract_policy_duties_complete([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(unsure_duty_is_referred) :-
    status_of(one_duty_unsure, needs_legal_review).
test(failing_duty_beats_unsure_in_complete) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_unsure, BaseProfile),
    exclude_key(BaseProfile, policy_sets_out_reporting_frequency, Remaining),
    ict_third_party_contract_policy_duties_complete([attribute(policy_sets_out_reporting_frequency, false)|Remaining], incomplete, _).
test(failing_duty_does_not_end_outstanding) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_unsure, BaseProfile),
    exclude_key(BaseProfile, policy_sets_out_reporting_frequency, Remaining),
    ict_third_party_contract_policy_duties_outstanding([attribute(policy_sets_out_reporting_frequency, false)|Remaining], needs_legal_review(_Reason, _Context), []).
test(failing_duty_is_outstanding) :-
    dora_ict_third_party_contract_policy_profile_for(one_duty_not_performed, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, outstanding([reporting_frequency]), _).
test(performed_duties_are_none_outstanding) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, none_outstanding, _).
test(unknown_key_is_input_problems) :-
    status_of(unknown_key_given, input_problems).
test(non_exempt_is_eligible) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, eligible, _).
test(exempt_is_ineligible) :-
    dora_ict_third_party_contract_policy_profile_for(exempt_microenterprise, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, ineligible, _).
test(group_duty_obligatory_for_parent) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_parent_undertaking, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, group_application_of_policy, obligatory).
test(group_duty_not_obligatory_for_non_parent) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, group_application_of_policy, not_obligatory).

test(one_duty_false_is_not_complete, fail) :-
    status_of(one_duty_not_performed, complete).
test(all_performed_is_not_incomplete, fail) :-
    status_of(all_duties_performed_not_parent, incomplete).
test(non_microenterprise_is_not_policy_not_required, fail) :-
    status_of(all_duties_performed_not_parent, policy_not_required).
test(article_16_false_with_failing_duty_is_not_policy_not_required, fail) :-
    status_of(one_duty_not_performed, policy_not_required).
test(group_duty_false_for_non_parent_is_not_incomplete, fail) :-
    status_of(group_duty_not_performed_not_parent, incomplete).
test(required_for_non_parent_omits_group_duty, fail) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    ict_third_party_contract_policy_duties_required(Profile, required(Duties), _),
    member(group_application_of_policy, Duties).
test(stated_duty_key_is_not_indeterminate, fail) :-
    status_of(all_duties_performed_not_parent, indeterminate).
test(trigger_absent_group_true_is_not_indeterminate, fail) :-
    status_of(parent_status_not_stated_group_duty_performed, indeterminate).
test(empty_profile_does_not_ask_microenterprise_first, fail) :-
    ict_third_party_contract_policy_duties_complete([], indeterminate([financial_entity_is_microenterprise]), _).
test(unsure_duty_is_not_complete, fail) :-
    status_of(one_duty_unsure, complete).
test(performed_duties_are_not_outstanding, fail) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    ict_third_party_contract_policy_duties_outstanding(Profile, outstanding(_Duties), _).
test(clean_profile_is_not_input_problems, fail) :-
    status_of(all_duties_performed_not_parent, input_problems).
test(non_exempt_is_not_ineligible, fail) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    dora_ict_third_party_contract_policy_eligibility(Profile, ineligible, _).
test(group_duty_not_obligatory_for_parent, fail) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_parent_undertaking, Profile),
    dora_ict_third_party_contract_policy_compliance_check(Profile, group_application_of_policy, not_obligatory).

exclude_key(Profile, ProfileKey, Remaining) :-
    findall(attribute(OtherKey, Value), (member(attribute(OtherKey, Value), Profile), dif(OtherKey, ProfileKey)), Remaining).

cp_test_names([every_named_status_is_in_the_table, all_performed_is_complete, one_duty_false_is_incomplete, microenterprise_is_policy_not_required, article_16_entity_is_policy_not_required, article_16_exemption_beats_a_failing_duty, group_duty_false_for_parent_is_incomplete, group_duty_false_for_non_parent_is_complete, required_for_parent_lists_group_duty, absent_duty_key_is_indeterminate, trigger_absent_group_false_is_indeterminate, trigger_absent_group_true_is_complete, empty_profile_asks_article_16, unsure_duty_is_referred, failing_duty_beats_unsure_in_complete, failing_duty_does_not_end_outstanding, failing_duty_is_outstanding, performed_duties_are_none_outstanding, unknown_key_is_input_problems, non_exempt_is_eligible, exempt_is_ineligible, group_duty_obligatory_for_parent, group_duty_not_obligatory_for_non_parent]).
cp_test_fail_names([one_duty_false_is_not_complete, all_performed_is_not_incomplete, non_microenterprise_is_not_policy_not_required, article_16_false_with_failing_duty_is_not_policy_not_required, group_duty_false_for_non_parent_is_not_incomplete, required_for_non_parent_omits_group_duty, stated_duty_key_is_not_indeterminate, trigger_absent_group_true_is_not_indeterminate, empty_profile_does_not_ask_microenterprise_first, unsure_duty_is_not_complete, performed_duties_are_not_outstanding, clean_profile_is_not_input_problems, non_exempt_is_not_ineligible, group_duty_not_obligatory_for_parent]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
