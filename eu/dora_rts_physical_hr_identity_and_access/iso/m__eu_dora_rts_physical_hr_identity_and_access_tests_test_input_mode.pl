% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_physical_hr_identity_and_access_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_dora_rts_physical_hr_identity_and_access, [physical_hr_identity_and_access_duties_required/3, physical_hr_identity_and_access_duties_complete/3, physical_hr_identity_and_access_duties_outstanding/3, dora_rts_physical_hr_identity_and_access_status/2, dora_rts_physical_hr_identity_and_access_status_values/1]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_kernel, [dora_rts_physical_hr_identity_and_access_input_problems/2]).
:- use_module(m__eu_dora_rts_physical_hr_identity_and_access_fixtures, [dora_rts_physical_hr_identity_and_access_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, complete).
test(incomplete_holds_with_the_verdict_bound) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, incomplete).
test(simplified_framework_entity_holds_with_the_verdict_bound) :-
    dora_rts_physical_hr_identity_and_access_profile_for(article_16_1_entity, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, simplified_framework_entity).
test(required_holds_with_the_result_bound) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    physical_hr_identity_and_access_duties_required(Profile, required([physical_and_environmental_security_policy|_]), [_|_]).
test(required_holds_with_the_gate_answer_bound) :-
    dora_rts_physical_hr_identity_and_access_profile_for(article_16_1_entity, Profile),
    physical_hr_identity_and_access_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(outstanding_holds_with_the_result_bound) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    physical_hr_identity_and_access_duties_outstanding(Profile, outstanding([protection_of_premises_data_centres_and_sensitive_areas]), [cite(eu_reg_2024_1774_art_18_2_b)]).
test(gate_question_holds_with_the_result_bound) :-
    dora_rts_physical_hr_identity_and_access_profile_for(gate_absent, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, indeterminate([financial_entity_is_article_16_1_entity]), []).
test(referral_holds_with_the_reason_bound) :-
    dora_rts_physical_hr_identity_and_access_profile_for(unsure_without_failure, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, needs_legal_review(open_textured(physical_security_policy_contains_measures_protecting_premises_data_centres_and_sensitive_areas, cite(eu_reg_2024_1774_art_18_2_b)), [inputs_relied_on(_)]), []).
test(an_empty_profile_has_no_problem) :-
    dora_rts_physical_hr_identity_and_access_input_problems([], []).
test(the_gate_true_with_duty_keys_present_is_no_problem) :-
    dora_rts_physical_hr_identity_and_access_profile_for(article_16_1_entity, Profile),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    dora_rts_physical_hr_identity_and_access_input_problems(_UnboundProfile, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, false)|_Remaining], [wrong_type(profile)]).
test(an_unbound_element_is_not_an_attribute) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, false), _UnboundElement], [wrong_type(profile)]).
test(a_foreign_element_gives_the_profile_problem_alone) :-
    dora_rts_physical_hr_identity_and_access_profile_for(not_an_attribute_list, Profile),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, [wrong_type(profile)]).
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, _UnboundValue)], [wrong_type(financial_entity_is_article_16_1_entity)]).
test(a_float_value_is_wrong_type) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, 1.0)], [wrong_type(financial_entity_is_article_16_1_entity)]).
test(unsure_for_the_gate_is_wrong_type) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, unsure)], [wrong_type(financial_entity_is_article_16_1_entity)]).
test(unsure_for_a_judgement_is_no_problem) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(access_control_policy_contains_segregation_of_duties, unsure)], []).
test(an_unbound_key_is_named_as_given) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(ReportedKey)],
    ReportedKey == UnboundKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems = [unknown_key(FirstReported), unknown_key(SecondReported)],
    FirstReported == FirstKey,
    SecondReported == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(SharedKey, true), attribute(SharedKey, false)], Problems),
    Problems = [unknown_key(ReportedKey)],
    ReportedKey == SharedKey.
test(an_integer_and_a_float_key_are_two_keys) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(7, true), attribute(7.0, true)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(a_compound_key_is_unknown) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(entity(bank), true)], [unknown_key(entity(bank))]).
test(an_unknown_key_value_is_not_checked) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(turnover_band, _AnyValue)], [unknown_key(turnover_band)]).
test(a_repeated_unknown_key_is_named_once) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(turnover_band, small), attribute(turnover_band, large)], [unknown_key(turnover_band)]).
test(a_duplicate_with_different_values_is_only_duplicate) :-
    dora_rts_physical_hr_identity_and_access_input_problems([attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, unsure)], [duplicate_key(financial_entity_is_article_16_1_entity)]).
test(wrong_type_comes_before_an_earlier_unknown_key) :-
    dora_rts_physical_hr_identity_and_access_profile_for(wrong_type_and_unknown_key, Profile),
    dora_rts_physical_hr_identity_and_access_input_problems(Profile, [wrong_type(access_control_policy_contains_segregation_of_duties), unknown_key(turnover_band)]).
test(a_present_duty_key_is_checked_even_by_required) :-
    dora_rts_physical_hr_identity_and_access_profile_for(wrong_type_and_unknown_key, Profile),
    physical_hr_identity_and_access_duties_required(Profile, input_problems([wrong_type(access_control_policy_contains_segregation_of_duties), unknown_key(turnover_band)]), []).
test(a_query_on_an_unbound_profile_reports_the_profile) :-
    physical_hr_identity_and_access_duties_outstanding(_UnboundProfile, input_problems([wrong_type(profile)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(all_duties_performed, Profile),
    dora_rts_physical_hr_identity_and_access_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, complete),
    dora_rts_physical_hr_identity_and_access_status(Profile, Other).
test(complete_is_rejected_for_a_failed_duty, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(one_point_duty_failed, Profile),
    dora_rts_physical_hr_identity_and_access_status(Profile, complete).
test(referral_rejects_the_paragraph_citation, fail) :-
    dora_rts_physical_hr_identity_and_access_profile_for(unsure_without_failure, Profile),
    physical_hr_identity_and_access_duties_complete(Profile, needs_legal_review(open_textured(_, cite(eu_reg_2024_1774_art_18_2)), _), _).

cp_test_names([status_holds_with_the_verdict_bound, incomplete_holds_with_the_verdict_bound, simplified_framework_entity_holds_with_the_verdict_bound, required_holds_with_the_result_bound, required_holds_with_the_gate_answer_bound, outstanding_holds_with_the_result_bound, gate_question_holds_with_the_result_bound, referral_holds_with_the_reason_bound, an_empty_profile_has_no_problem, the_gate_true_with_duty_keys_present_is_no_problem, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_unbound_element_is_not_an_attribute, a_foreign_element_gives_the_profile_problem_alone, an_unbound_value_of_a_contract_key_is_wrong_type, a_float_value_is_wrong_type, unsure_for_the_gate_is_wrong_type, unsure_for_a_judgement_is_no_problem, an_unbound_key_is_named_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, an_integer_and_a_float_key_are_two_keys, a_compound_key_is_unknown, an_unknown_key_value_is_not_checked, a_repeated_unknown_key_is_named_once, a_duplicate_with_different_values_is_only_duplicate, wrong_type_comes_before_an_earlier_unknown_key, a_present_duty_key_is_checked_even_by_required, a_query_on_an_unbound_profile_reports_the_profile]).
cp_test_fail_names([every_other_bound_status_is_rejected, complete_is_rejected_for_a_failed_duty, referral_rejects_the_paragraph_citation]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
