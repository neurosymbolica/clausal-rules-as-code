% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_dora_ict_third_party_contract_policy_assessment_and_exit, [ict_third_party_contract_policy_assessment_and_exit_duties_required/3, ict_third_party_contract_policy_assessment_and_exit_duties_complete/3, ict_third_party_contract_policy_assessment_and_exit_duties_outstanding/3]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_assessment_and_exit_fixtures, [dora_ict_third_party_contract_policy_assessment_and_exit_profile_for/2]).

run(required, Profile, Result) :-
    ict_third_party_contract_policy_assessment_and_exit_duties_required(Profile, Result, _).
run(complete, Profile, Result) :-
    ict_third_party_contract_policy_assessment_and_exit_duties_complete(Profile, Result, _).
run(outstanding, Profile, Result) :-
    ict_third_party_contract_policy_assessment_and_exit_duties_outstanding(Profile, Result, _).

answer(Query, Subject, Result) :-
    dora_ict_third_party_contract_policy_assessment_and_exit_profile_for(Subject, Profile),
    run(Query, Profile, Result).

test(an_exempt_microenterprise_needs_no_policy) :-
    answer(complete, exempt_microenterprise, policy_not_required).
test(the_same_entity_outside_the_exemption_is_complete) :-
    answer(complete, all_performed_with_intra_group, complete).
test(an_absent_article_16_key_is_asked) :-
    answer(required, article_16_1_absent, indeterminate([financial_entity_is_article_16_1_entity])).
test(an_absent_article_16_key_beside_a_true_microenterprise_is_exempt) :-
    answer(required, article_16_1_absent_microenterprise_true, policy_not_required).
test(an_absent_microenterprise_key_is_asked) :-
    answer(complete, microenterprise_absent, indeterminate([financial_entity_is_microenterprise])).
test(an_absent_trigger_is_asked_by_the_required_query) :-
    answer(required, trigger_absent_all_performed, indeterminate([ict_services_provided_by_intra_group_service_providers])).
test(a_stated_trigger_gives_the_list) :-
    answer(required, all_performed_with_intra_group, required(_)).
test(a_true_trigger_lists_the_intra_group_duty) :-
    answer(required, all_performed_with_intra_group, required(Duties)),
    member(objective_intra_group_conditions, Duties).
test(a_duty_not_performed_is_incomplete) :-
    answer(complete, renewal_process_not_performed, incomplete).
test(the_same_duty_performed_is_complete) :-
    answer(complete, all_performed_without_intra_group, complete).
test(a_false_duty_beside_absent_duties_is_incomplete) :-
    answer(complete, one_duty_false_others_absent, incomplete).
test(a_true_duty_beside_absent_duties_asks_the_first) :-
    answer(complete, one_duty_true_others_absent, indeterminate([policy_requires_business_needs_defined_before_arrangement])).
test(the_outstanding_query_still_asks_after_a_false_duty) :-
    answer(outstanding, one_duty_false_others_absent, indeterminate([policy_requires_business_needs_defined_before_arrangement])).
test(a_false_intra_group_duty_under_the_trigger_is_outstanding) :-
    answer(outstanding, several_outstanding, outstanding(Duties)),
    member(objective_intra_group_conditions, Duties).
test(a_false_intra_group_duty_without_the_trigger_is_complete) :-
    answer(complete, intra_group_duty_false_trigger_false, complete).
test(the_trigger_waits_behind_an_absent_applying_duty) :-
    answer(complete, trigger_behind_absent_renewal, indeterminate([policy_specifies_renewal_process])).
test(a_false_intra_group_duty_brings_the_trigger_forward) :-
    answer(complete, intra_group_duty_false_trigger_absent, indeterminate([ict_services_provided_by_intra_group_service_providers])).
test(the_outstanding_query_names_the_trigger_first) :-
    answer(outstanding, trigger_behind_absent_renewal, indeterminate([ict_services_provided_by_intra_group_service_providers])).
test(an_unsure_duty_alone_is_referred) :-
    answer(complete, unsure_exit_plan_circumstances, needs_legal_review(open_textured(exit_plan_takes_into_account_listed_circumstances, cite(eu_reg_2024_1773_art_10)), _)).
test(an_unsure_duty_beside_a_false_one_is_incomplete) :-
    answer(complete, unsure_beside_false, incomplete).
test(an_unsure_duty_beside_an_absent_one_asks_the_absent_key) :-
    answer(complete, unsure_beside_absent, indeterminate([policy_specifies_renewal_process])).
test(an_unsure_point_duty_is_referred_with_its_point) :-
    answer(outstanding, unsure_point_duty, needs_legal_review(open_textured(policy_ensures_provider_reports, cite(eu_reg_2024_1773_art_9_2_a)), _)).
test(a_duty_not_performed_is_outstanding) :-
    answer(outstanding, renewal_process_not_performed, outstanding([renewal_process])).
test(every_duty_performed_leaves_none_outstanding) :-
    answer(outstanding, all_performed_without_intra_group, none_outstanding).
test(unsure_for_the_microenterprise_key_is_refused) :-
    answer(required, microenterprise_unsure_is_wrong_type, input_problems([wrong_type(financial_entity_is_microenterprise)])).
test(the_same_keys_well_typed_go_on_to_the_trigger) :-
    ict_third_party_contract_policy_assessment_and_exit_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false)], indeterminate([ict_services_provided_by_intra_group_service_providers]), []).

test(the_same_entity_outside_the_exemption_is_not_exempt, fail) :-
    answer(complete, all_performed_with_intra_group, policy_not_required).
test(an_absent_article_16_key_beside_a_true_microenterprise_is_not_asked, fail) :-
    answer(required, article_16_1_absent_microenterprise_true, indeterminate(_)).
test(a_stated_microenterprise_key_is_not_asked, fail) :-
    answer(complete, all_performed_with_intra_group, indeterminate(_)).
test(a_stated_trigger_is_not_asked, fail) :-
    answer(required, all_performed_with_intra_group, indeterminate(_)).
test(a_false_trigger_leaves_the_intra_group_duty_out, fail) :-
    answer(required, all_performed_without_intra_group, required(Duties)),
    member(objective_intra_group_conditions, Duties).
test(the_same_duty_performed_is_not_incomplete, fail) :-
    answer(complete, all_performed_without_intra_group, incomplete).
test(a_true_duty_beside_absent_duties_is_not_incomplete, fail) :-
    answer(complete, one_duty_true_others_absent, incomplete).
test(the_outstanding_query_gives_no_list_while_a_duty_is_absent, fail) :-
    answer(outstanding, one_duty_false_others_absent, outstanding(_)).
test(a_false_intra_group_duty_without_the_trigger_is_not_incomplete, fail) :-
    answer(complete, intra_group_duty_false_trigger_false, incomplete).
test(the_trigger_behind_an_absent_duty_is_not_named_by_complete, fail) :-
    answer(complete, trigger_behind_absent_renewal, indeterminate([ict_services_provided_by_intra_group_service_providers])).
test(an_unsure_duty_beside_a_false_one_is_not_referred_by_complete, fail) :-
    answer(complete, unsure_beside_false, needs_legal_review(_, _)).
test(an_unsure_duty_beside_an_absent_one_is_not_referred, fail) :-
    answer(complete, unsure_beside_absent, needs_legal_review(_, _)).
test(an_unsure_point_duty_is_not_referred_with_its_paragraph, fail) :-
    answer(outstanding, unsure_point_duty, needs_legal_review(open_textured(policy_ensures_provider_reports, cite(eu_reg_2024_1773_art_9_2)), _)).
test(a_duty_not_performed_does_not_leave_none_outstanding, fail) :-
    answer(outstanding, renewal_process_not_performed, none_outstanding).
test(the_same_keys_well_typed_are_not_refused, fail) :-
    ict_third_party_contract_policy_assessment_and_exit_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(financial_entity_is_microenterprise, false)], input_problems(_), _).

cp_test_names([an_exempt_microenterprise_needs_no_policy, the_same_entity_outside_the_exemption_is_complete, an_absent_article_16_key_is_asked, an_absent_article_16_key_beside_a_true_microenterprise_is_exempt, an_absent_microenterprise_key_is_asked, an_absent_trigger_is_asked_by_the_required_query, a_stated_trigger_gives_the_list, a_true_trigger_lists_the_intra_group_duty, a_duty_not_performed_is_incomplete, the_same_duty_performed_is_complete, a_false_duty_beside_absent_duties_is_incomplete, a_true_duty_beside_absent_duties_asks_the_first, the_outstanding_query_still_asks_after_a_false_duty, a_false_intra_group_duty_under_the_trigger_is_outstanding, a_false_intra_group_duty_without_the_trigger_is_complete, the_trigger_waits_behind_an_absent_applying_duty, a_false_intra_group_duty_brings_the_trigger_forward, the_outstanding_query_names_the_trigger_first, an_unsure_duty_alone_is_referred, an_unsure_duty_beside_a_false_one_is_incomplete, an_unsure_duty_beside_an_absent_one_asks_the_absent_key, an_unsure_point_duty_is_referred_with_its_point, a_duty_not_performed_is_outstanding, every_duty_performed_leaves_none_outstanding, unsure_for_the_microenterprise_key_is_refused, the_same_keys_well_typed_go_on_to_the_trigger]).
cp_test_fail_names([the_same_entity_outside_the_exemption_is_not_exempt, an_absent_article_16_key_beside_a_true_microenterprise_is_not_asked, a_stated_microenterprise_key_is_not_asked, a_stated_trigger_is_not_asked, a_false_trigger_leaves_the_intra_group_duty_out, the_same_duty_performed_is_not_incomplete, a_true_duty_beside_absent_duties_is_not_incomplete, the_outstanding_query_gives_no_list_while_a_duty_is_absent, a_false_intra_group_duty_without_the_trigger_is_not_incomplete, the_trigger_behind_an_absent_duty_is_not_named_by_complete, an_unsure_duty_beside_a_false_one_is_not_referred_by_complete, an_unsure_duty_beside_an_absent_one_is_not_referred, an_unsure_point_duty_is_not_referred_with_its_paragraph, a_duty_not_performed_does_not_leave_none_outstanding, the_same_keys_well_typed_are_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
