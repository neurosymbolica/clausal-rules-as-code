% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_ict_third_party_contract_policy_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_dora_ict_third_party_contract_policy, [ict_third_party_contract_policy_duties_required/3, ict_third_party_contract_policy_duties_complete/3, ict_third_party_contract_policy_duties_outstanding/3, decide_dora_ict_third_party_contract_policy/2, dora_ict_third_party_contract_policy_status/2]).
:- use_module(m__eu_dora_ict_third_party_contract_policy_fixtures, [dora_ict_third_party_contract_policy_profile_for/2]).

fixed_citation_list([cite(eu_reg_2022_2554_art_28_2), cite(eu_reg_2024_1773_art_1), cite(eu_reg_2024_1773_art_2), cite(eu_reg_2024_1773_art_3_1), cite(eu_reg_2024_1773_art_3_2), cite(eu_reg_2024_1773_art_3_3), cite(eu_reg_2024_1773_art_3_4), cite(eu_reg_2024_1773_art_3_5), cite(eu_reg_2024_1773_art_3_6), cite(eu_reg_2024_1773_art_3_7), cite(eu_reg_2024_1773_art_3_8), cite(eu_reg_2024_1773_art_4)]).

same_citations(Citations, Expected) :-
    clausal_msort(Citations, Sorted),
    clausal_msort(Expected, Sorted).

complete_answers(Subject, Answers) :-
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_duties_complete(Profile, Result, Citations), Answers).

outstanding_answers(Subject, Answers) :-
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_duties_outstanding(Profile, Result, Citations), Answers).

required_answers(Subject, Answers) :-
    dora_ict_third_party_contract_policy_profile_for(Subject, Profile),
    findall(Result - Citations, ict_third_party_contract_policy_duties_required(Profile, Result, Citations), Answers).

test(complete_when_all_performed) :-
    complete_answers(all_duties_performed_not_parent, [complete - Citations]),
    fixed_citation_list(Expected),
    same_citations(Citations, Expected).
test(incomplete_cites_the_fixed_twelve) :-
    complete_answers(one_duty_not_performed, [incomplete - Citations]),
    fixed_citation_list(Expected),
    same_citations(Citations, Expected).
test(exempt_microenterprise_is_policy_not_required) :-
    complete_answers(exempt_microenterprise, [policy_not_required - [cite(eu_reg_2022_2554_art_28_2)]]).
test(exempt_article_16_entity_is_policy_not_required) :-
    complete_answers(exempt_article_16_1_entity, [policy_not_required - [cite(eu_reg_2022_2554_art_28_2)]]).
test(nothing_stated_asks_article_16_first) :-
    complete_answers(nothing_stated, [indeterminate([financial_entity_is_article_16_1_entity]) - []]).
test(microenterprise_asked_second) :-
    complete_answers(microenterprise_not_stated, [indeterminate([financial_entity_is_microenterprise]) - []]).
test(absent_duty_key_named) :-
    complete_answers(one_duty_not_stated, [indeterminate([policy_sets_out_reporting_frequency]) - []]).
test(trigger_named_when_group_duty_false) :-
    complete_answers(parent_status_not_stated_group_duty_not_performed, [indeterminate([financial_entity_is_responsible_parent_undertaking]) - []]).
test(trigger_absent_group_performed_is_complete) :-
    complete_answers(parent_status_not_stated_group_duty_performed, [complete - _Citations]).
test(group_duty_false_for_parent_is_incomplete) :-
    complete_answers(group_duty_not_performed_parent_undertaking, [incomplete - _Citations]).
test(group_duty_false_for_non_parent_is_complete) :-
    complete_answers(group_duty_not_performed_not_parent, [complete - _Citations]).
test(unsure_duty_is_referred_with_all_pairs) :-
    complete_answers(one_duty_unsure, [needs_legal_review(open_textured(policy_requires_assessment_of_provider_sufficient_resources, cite(eu_reg_2024_1773_art_3_4)), [inputs_relied_on(Pairs)]) - []]),
    length(Pairs, 36),
    Pairs = [financial_entity_is_article_16_1_entity - false, financial_entity_is_microenterprise - false, financial_entity_is_responsible_parent_undertaking - false|_],
    member(policy_requires_assessment_of_provider_sufficient_resources - unsure, Pairs).
test(duplicate_key_is_an_input_problem) :-
    complete_answers(duty_key_given_twice, [input_problems([duplicate_key(policy_sets_out_reporting_frequency)]) - []]).
test(unknown_key_is_an_input_problem) :-
    complete_answers(unknown_key_given, [input_problems([unknown_key(dora_entity_type)]) - []]).
test(none_outstanding_cites_the_fixed_twelve) :-
    outstanding_answers(all_duties_performed_parent_undertaking, [none_outstanding - Citations]),
    fixed_citation_list(Expected),
    same_citations(Citations, Expected).
test(outstanding_lists_failing_duty) :-
    outstanding_answers(one_duty_not_performed, [outstanding([reporting_frequency]) - [cite(eu_reg_2024_1773_art_3_5)]]).
test(outstanding_lists_group_duty_for_parent) :-
    outstanding_answers(group_duty_not_performed_parent_undertaking, [outstanding([group_application_of_policy]) - [cite(eu_reg_2024_1773_art_2)]]).
test(outstanding_ignores_group_duty_for_non_parent) :-
    outstanding_answers(group_duty_not_performed_not_parent, [none_outstanding - _Citations]).
test(outstanding_names_absent_duty_key) :-
    outstanding_answers(one_duty_not_stated, [indeterminate([policy_sets_out_reporting_frequency]) - []]).
test(outstanding_names_trigger) :-
    outstanding_answers(parent_status_not_stated_group_duty_not_performed, [indeterminate([financial_entity_is_responsible_parent_undertaking]) - []]).
test(outstanding_refers_unsure) :-
    outstanding_answers(one_duty_unsure, [needs_legal_review(open_textured(policy_requires_assessment_of_provider_sufficient_resources, cite(eu_reg_2024_1773_art_3_4)), [inputs_relied_on(_Pairs)]) - []]).
test(outstanding_exempt) :-
    outstanding_answers(exempt_article_16_1_entity, [policy_not_required - [cite(eu_reg_2022_2554_art_28_2)]]).
test(required_for_non_parent_lists_thirty_two_duties) :-
    required_answers(all_duties_performed_not_parent, [required(Duties) - Citations]),
    length(Duties, 32),
    Duties = [strategy_on_ict_third_party_risk, policy_included_in_strategy, basis_of_application_of_strategy, management_body_review_of_contractual_arrangement_risks, size_risk_profile_and_complexity_taken_into_account, management_body_review_of_policy|_],
    last(Duties, lifecycle_exit_strategies_and_termination_processes),
    same_citations(Citations, [cite(eu_reg_2022_2554_art_28_2), cite(eu_reg_2024_1773_art_1), cite(eu_reg_2024_1773_art_3_1), cite(eu_reg_2024_1773_art_3_2), cite(eu_reg_2024_1773_art_3_3), cite(eu_reg_2024_1773_art_3_4), cite(eu_reg_2024_1773_art_3_5), cite(eu_reg_2024_1773_art_3_6), cite(eu_reg_2024_1773_art_3_7), cite(eu_reg_2024_1773_art_3_8), cite(eu_reg_2024_1773_art_4)]).
test(required_for_parent_puts_group_duty_sixth) :-
    required_answers(all_duties_performed_parent_undertaking, [required(Duties) - Citations]),
    length(Duties, 33),
    nth1(6, Duties, group_application_of_policy),
    fixed_citation_list(Expected),
    same_citations(Citations, Expected).
test(required_reads_no_judgement) :-
    required_answers(one_duty_unsure, [required(Duties) - _Citations]),
    length(Duties, 32).
test(required_asks_trigger) :-
    required_answers(parent_status_not_stated_group_duty_performed, [indeterminate([financial_entity_is_responsible_parent_undertaking]) - []]).
test(required_exempt) :-
    required_answers(exempt_microenterprise, [policy_not_required - [cite(eu_reg_2022_2554_art_28_2)]]).
test(the_baseline_profile_yields_exactly_one_status) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    findall(Status, dora_ict_third_party_contract_policy_status(Profile, Status), [complete]).
test(the_verdict_carries_a_citation) :-
    dora_ict_third_party_contract_policy_profile_for(all_duties_performed_not_parent, Profile),
    decide_dora_ict_third_party_contract_policy(Profile, dora_ict_third_party_contract_policy_verdict(complete, [_FirstCitation|_OtherCitations])).

cp_test_names([complete_when_all_performed, incomplete_cites_the_fixed_twelve, exempt_microenterprise_is_policy_not_required, exempt_article_16_entity_is_policy_not_required, nothing_stated_asks_article_16_first, microenterprise_asked_second, absent_duty_key_named, trigger_named_when_group_duty_false, trigger_absent_group_performed_is_complete, group_duty_false_for_parent_is_incomplete, group_duty_false_for_non_parent_is_complete, unsure_duty_is_referred_with_all_pairs, duplicate_key_is_an_input_problem, unknown_key_is_an_input_problem, none_outstanding_cites_the_fixed_twelve, outstanding_lists_failing_duty, outstanding_lists_group_duty_for_parent, outstanding_ignores_group_duty_for_non_parent, outstanding_names_absent_duty_key, outstanding_names_trigger, outstanding_refers_unsure, outstanding_exempt, required_for_non_parent_lists_thirty_two_duties, required_for_parent_puts_group_duty_sixth, required_reads_no_judgement, required_asks_trigger, required_exempt, the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
