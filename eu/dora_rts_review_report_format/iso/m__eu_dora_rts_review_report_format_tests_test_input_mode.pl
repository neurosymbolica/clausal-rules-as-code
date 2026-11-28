% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dora_rts_review_report_format_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [clausal_msort/2]).
:- use_module(m__eu_dora_rts_review_report_format_kernel, [dora_rts_review_report_format_input_problems/2]).
:- use_module(m__eu_dora_rts_review_report_format_dora_rts_review_report_format, [ict_risk_framework_review_report_duties_required/3, ict_risk_framework_review_report_duties_complete/3, ict_risk_framework_review_report_duties_outstanding/3, dora_rts_review_report_format_status/2, dora_rts_review_report_format_status_values/1]).
:- use_module(m__eu_dora_rts_review_report_format_fixtures, [dora_rts_review_report_format_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    findall(Status, dora_rts_review_report_format_status(Profile, Status), [BaselineStatus]),
    dora_rts_review_report_format_status(Profile, BaselineStatus).
test(complete_holds_bound_with_the_fixed_citations) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, complete, Citations),
    clausal_msort(Citations, Sorted),
    Sorted == [cite(eu_reg_2024_1774_art_27_1), cite(eu_reg_2024_1774_art_27_2)].
test(incomplete_holds_bound) :-
    dora_rts_review_report_format_profile_for(incomplete_report_conclusions_missing, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, incomplete, _).
test(simplified_framework_entity_holds_bound_in_every_query) :-
    dora_rts_review_report_format_profile_for(simplified_framework_entity_report, Profile),
    ict_risk_framework_review_report_duties_required(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    ict_risk_framework_review_report_duties_complete(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]),
    ict_risk_framework_review_report_duties_outstanding(Profile, simplified_framework_entity, [cite(eu_reg_2022_2554_art_16_1)]).
test(not_requested_holds_bound_with_no_citation) :-
    dora_rts_review_report_format_profile_for(report_not_requested, Profile),
    ict_risk_framework_review_report_duties_required(Profile, framework_review_report_not_requested, []),
    ict_risk_framework_review_report_duties_outstanding(Profile, framework_review_report_not_requested, []).
test(gate_missing_holds_bound) :-
    ict_risk_framework_review_report_duties_outstanding([], indeterminate([financial_entity_is_article_16_1_entity]), []).
test(outstanding_list_holds_bound) :-
    dora_rts_review_report_format_profile_for(incomplete_report_conclusions_missing, Profile),
    ict_risk_framework_review_report_duties_outstanding(Profile, outstanding([report_states_conclusions]), [cite(eu_reg_2024_1774_art_27_2_j)]).
test(a_well_formed_profile_has_no_problem) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    findall(Problems, dora_rts_review_report_format_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(the_empty_profile_has_no_problem) :-
    dora_rts_review_report_format_input_problems([], []).
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, dora_rts_review_report_format_input_problems(colour, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Problems, dora_rts_review_report_format_input_problems(_Unbound, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_partial_list_is_wrong_type_profile) :-
    dora_rts_review_report_format_input_problems([attribute(financial_entity_is_article_16_1_entity, false)|_Tail], Problems),
    Problems == [wrong_type(profile)].
test(an_element_that_is_not_an_attribute_is_wrong_type_profile) :-
    dora_rts_review_report_format_input_problems([attribute(colour, blue), colour], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_element_is_wrong_type_profile) :-
    dora_rts_review_report_format_input_problems([_Element], Problems),
    Problems == [wrong_type(profile)].
test(a_repeated_contract_key_is_one_duplicate_key) :-
    dora_rts_review_report_format_input_problems([attribute(financial_entity_is_article_16_1_entity, maybe), attribute(financial_entity_is_article_16_1_entity, true), attribute(financial_entity_is_article_16_1_entity, true)], Problems),
    Problems == [duplicate_key(financial_entity_is_article_16_1_entity)].
test(unsure_for_a_fact_key_is_wrong_type) :-
    dora_rts_review_report_format_input_problems([attribute(financial_entity_is_microenterprise, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_microenterprise)].
test(unsure_for_a_judgement_key_is_well_formed) :-
    dora_rts_review_report_format_input_problems([attribute(review_report_describes_context, unsure)], []).
test(a_number_for_a_judgement_key_is_wrong_type) :-
    dora_rts_review_report_format_input_problems([attribute(review_report_describes_context, 1), attribute(review_report_states_conclusions, 1.0)], Problems),
    Problems == [wrong_type(review_report_describes_context), wrong_type(review_report_states_conclusions)].
test(an_unbound_value_of_a_contract_key_is_wrong_type) :-
    dora_rts_review_report_format_input_problems([attribute(authority_requested_framework_review_report, _Unbound)], Problems),
    Problems == [wrong_type(authority_requested_framework_review_report)].
test(an_unknown_key_value_is_not_checked) :-
    dora_rts_review_report_format_input_problems([attribute(colour, _Unbound), attribute(colour, 7)], Problems),
    Problems == [unknown_key(colour)].
test(contract_problems_come_before_unknown_keys) :-
    dora_rts_review_report_format_input_problems([attribute(colour, blue), attribute(review_report_uses_external_sources, maybe), attribute(financial_entity_is_article_16_1_entity, unsure)], Problems),
    Problems == [wrong_type(financial_entity_is_article_16_1_entity), wrong_type(review_report_uses_external_sources), unknown_key(colour)].
test(seven_and_seven_point_zero_are_two_keys) :-
    dora_rts_review_report_format_input_problems([attribute(7, true), attribute(7.0, true)], Problems),
    Problems == [unknown_key(7), unknown_key(7.0)].
test(two_distinct_unbound_keys_are_two_unknown_keys) :-
    dora_rts_review_report_format_input_problems([attribute(FirstKey, true), attribute(SecondKey, true)], Problems),
    Problems = [unknown_key(FirstReported), unknown_key(SecondReported)],
    FirstReported == FirstKey,
    SecondReported == SecondKey.
test(the_same_unbound_key_twice_is_one_unknown_key) :-
    dora_rts_review_report_format_input_problems([attribute(SameKey, true), attribute(SameKey, false)], Problems),
    Problems = [unknown_key(Reported)],
    Reported == SameKey.
test(a_present_duty_key_is_checked_in_the_required_query) :-
    findall(Result - Citations, ict_risk_framework_review_report_duties_required([attribute(financial_entity_is_article_16_1_entity, false), attribute(review_report_states_conclusions, maybe)], Result, Citations), Answers),
    Answers == [input_problems([wrong_type(review_report_states_conclusions)]) - []].
test(input_problems_come_before_the_gate) :-
    ict_risk_framework_review_report_duties_complete([attribute(financial_entity_is_article_16_1_entity, true), attribute(colour, blue)], Result, Citations),
    Result == input_problems([unknown_key(colour)]),
    Citations == [].

test(every_other_bound_status_is_rejected, fail) :-
    dora_rts_review_report_format_profile_for(complete_report_all_triggers, Profile),
    findall(Status, dora_rts_review_report_format_status(Profile, Status), [BaselineStatus]),
    dora_rts_review_report_format_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    dora_rts_review_report_format_status(Profile, Other).
test(complete_is_rejected_for_an_incomplete_report, fail) :-
    dora_rts_review_report_format_profile_for(incomplete_report_conclusions_missing, Profile),
    ict_risk_framework_review_report_duties_complete(Profile, complete, _).

cp_test_names([status_holds_with_the_verdict_bound, complete_holds_bound_with_the_fixed_citations, incomplete_holds_bound, simplified_framework_entity_holds_bound_in_every_query, not_requested_holds_bound_with_no_citation, gate_missing_holds_bound, outstanding_list_holds_bound, a_well_formed_profile_has_no_problem, the_empty_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_partial_list_is_wrong_type_profile, an_element_that_is_not_an_attribute_is_wrong_type_profile, an_unbound_element_is_wrong_type_profile, a_repeated_contract_key_is_one_duplicate_key, unsure_for_a_fact_key_is_wrong_type, unsure_for_a_judgement_key_is_well_formed, a_number_for_a_judgement_key_is_wrong_type, an_unbound_value_of_a_contract_key_is_wrong_type, an_unknown_key_value_is_not_checked, contract_problems_come_before_unknown_keys, seven_and_seven_point_zero_are_two_keys, two_distinct_unbound_keys_are_two_unknown_keys, the_same_unbound_key_twice_is_one_unknown_key, a_present_duty_key_is_checked_in_the_required_query, input_problems_come_before_the_gate]).
cp_test_fail_names([every_other_bound_status_is_rejected, complete_is_rejected_for_an_incomplete_report]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
