% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_simplified_testing_continuity_and_report_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_dora_rts_simplified_testing_continuity_and_report, [simplified_testing_continuity_and_report_duties_required/3, simplified_testing_continuity_and_report_duties_complete/3, simplified_testing_continuity_and_report_duties_outstanding/3, dora_rts_simplified_testing_continuity_and_report_status/2, dora_rts_simplified_testing_continuity_and_report_status_values/1]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_fixtures, [dora_rts_simplified_testing_continuity_and_report_profile_for/2]).
:- use_module(m__eu_dora_rts_simplified_testing_continuity_and_report_kernel, [dora_rts_simplified_testing_continuity_and_report_input_problems/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    findall(Status, dora_rts_simplified_testing_continuity_and_report_status(Profile, Status), [BaselineStatus]),
    BaselineStatus == complete,
    dora_rts_simplified_testing_continuity_and_report_status(Profile, complete).
test(complete_holds_bound) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, complete, _).
test(incomplete_holds_bound) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(one_base_duty_not_performed, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, incomplete, _).
test(the_gate_answer_holds_bound_with_its_citation) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(gate_false_entity, Profile),
    simplified_testing_continuity_and_report_duties_required(Profile, not_article_16_1_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(the_missing_gate_holds_bound) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(gate_absent_empty_profile, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(the_referral_holds_bound) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(unsure_base_duty, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, needs_legal_review(open_textured(continuity_plans_allocate_sufficient_resources, cite(eu_reg_2024_1774_art_39_2)), [inputs_relied_on(_)]), []).
test(the_outstanding_list_holds_bound) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(several_duties_outstanding, Profile),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, outstanding([ict_security_testing_plan, backup_procedures, continuity_test_results_and_deficiencies]), _).
test(a_duplicate_key_holds_bound) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(duplicate_gate_key, Profile),
    dora_rts_simplified_testing_continuity_and_report_input_problems(Profile, [duplicate_key(financial_entity_is_article_16_1_entity)]).
test(a_duplicate_key_is_never_also_wrong_type) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, seven)], Problems),
    Problems == [duplicate_key(financial_entity_is_article_16_1_entity)].
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems(_, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(financial_entity_is_article_16_1_entity, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_element_is_not_an_attribute) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(financial_entity_is_article_16_1_entity, true), _], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_key_is_named_as_given) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(GivenKey, true)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == GivenKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(GivenKey, true), attribute(GivenKey, false)], Problems),
    Problems == [unknown_key(GivenKey)].
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(financial_entity_is_article_16_1_entity, _)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity)].
test(the_value_of_an_unknown_key_is_never_checked) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(dora_entity_type, _)], Problems),
    Problems == [unknown_key(dora_entity_type)].
test(a_number_is_wrong_type) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(ict_change_management_procedure_in_place, 1.0)], Problems),
    Problems == [wrong_type(ict_change_management_procedure_in_place)].
test(unsure_is_wrong_type_for_a_trigger) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(authority_requested_framework_review_report, unsure)], Problems),
    Problems == [wrong_type(authority_requested_framework_review_report)].
test(unsure_is_a_judgement_value) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(review_report_states_review_period, unsure)], []).
test(problems_follow_contract_order_then_unknown_keys) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(zeta_key, 1), attribute(authority_requested_framework_review_report, unsure), attribute(financial_entity_is_article_16_1_entity, 1.0), attribute(zeta_key, 2)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity), wrong_type(authority_requested_framework_review_report), unknown_key(zeta_key)].
test(a_contradictory_looking_profile_has_no_problem) :-
    dora_rts_simplified_testing_continuity_and_report_input_problems([attribute(financial_entity_is_article_16_1_entity, false), attribute(authority_requested_framework_review_report, false), attribute(framework_review_initiated_following_supervisory_instructions, true), attribute(review_report_describes_context, false)], []).

test(every_other_bound_status_is_rejected, fail) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    dora_rts_simplified_testing_continuity_and_report_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_simplified_testing_continuity_and_report_status(Profile, Other).
test(incomplete_is_rejected_where_complete, fail) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(all_performed_no_request, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, incomplete, _).
test(another_missing_key_is_rejected_bound, fail) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(gate_absent_empty_profile, Profile),
    simplified_testing_continuity_and_report_duties_complete(Profile, indeterminate([authority_requested_framework_review_report]), _).
test(a_wrong_order_of_outstanding_duties_is_rejected, fail) :-
    dora_rts_simplified_testing_continuity_and_report_profile_for(several_duties_outstanding, Profile),
    simplified_testing_continuity_and_report_duties_outstanding(Profile, outstanding([backup_procedures, ict_security_testing_plan, continuity_test_results_and_deficiencies]), _).

cp_test_names([status_holds_with_the_verdict_bound, complete_holds_bound, incomplete_holds_bound, the_gate_answer_holds_bound_with_its_citation, the_missing_gate_holds_bound, the_referral_holds_bound, the_outstanding_list_holds_bound, a_duplicate_key_holds_bound, a_duplicate_key_is_never_also_wrong_type, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_unbound_element_is_not_an_attribute, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_unbound_value_of_a_contract_key_is_wrong_type, the_value_of_an_unknown_key_is_never_checked, a_number_is_wrong_type, unsure_is_wrong_type_for_a_trigger, unsure_is_a_judgement_value, problems_follow_contract_order_then_unknown_keys, a_contradictory_looking_profile_has_no_problem]).
cp_test_fail_names([every_other_bound_status_is_rejected, incomplete_is_rejected_where_complete, another_missing_key_is_rejected_bound, a_wrong_order_of_outstanding_duties_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
