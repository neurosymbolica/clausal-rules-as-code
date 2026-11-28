% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_kernel, [dsa_arts_20_21_complaints_and_out_of_court_order_input_problems/2]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_dsa_arts_20_21_complaints_and_out_of_court_order, [dsa_arts_20_21_complaints_and_out_of_court_order_status/2, dsa_arts_20_21_complaints_and_out_of_court_order_status_values/1, section_3_application_status/4, art_20_1_complaint_access_status/4, art_20_4_complaint_handling_status/4, art_21_2_out_of_court_engagement_status/4, art_21_5_out_of_court_fees_status/4]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_fixtures, [dsa_arts_20_21_complaints_and_out_of_court_order_profile_for/2]).

subject_profile(Subject, Profile) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile).

test(the_baseline_status_holds_bound) :-
    subject_profile(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, provider_compliant).
test(a_failed_duty_holds_bound_as_not_compliant) :-
    subject_profile(large_provider_information_not_clear, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, provider_not_compliant).
test(an_exempt_provider_holds_bound_as_no_duty) :-
    subject_profile(micro_enterprise_not_designated, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, no_provider_duty_applies).
test(an_open_profile_holds_bound_as_undetermined) :-
    subject_profile(empty_profile, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, compliance_undetermined).
test(a_malformed_profile_holds_bound_as_rejected) :-
    subject_profile(profile_wrong_type, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, profile_rejected).
test(section_3_applies_with_everything_bound) :-
    subject_profile(large_provider_fully_compliant, Profile),
    section_3_application_status(Profile, section_3_applies, [], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]).
test(complaint_access_compliant_with_everything_bound) :-
    subject_profile(large_provider_fully_compliant, Profile),
    art_20_1_complaint_access_status(Profile, art_20_1_complaint_access_compliant, [], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_1), cite(eu_reg_2022_2065_art_20_1_a), cite(eu_reg_2022_2065_art_20_1_b), cite(eu_reg_2022_2065_art_20_1_c), cite(eu_reg_2022_2065_art_20_1_d), cite(eu_reg_2022_2065_art_20_2), cite(eu_reg_2022_2065_art_20_3)]).
test(complaint_handling_compliant_with_everything_bound) :-
    subject_profile(reversal_grounds_reversed, Profile),
    art_20_4_complaint_handling_status(Profile, art_20_4_complaint_handling_compliant, [], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_4)]).
test(engagement_compliant_with_everything_bound) :-
    subject_profile(large_provider_fully_compliant, Profile),
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_compliant, [outside_fact(selected_out_of_court_body_certified, attested(true, attestation(host_service, recorded_moment, stated_reason, none)))], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_1), cite(eu_reg_2022_2065_art_20_1_a), cite(eu_reg_2022_2065_art_20_1_b), cite(eu_reg_2022_2065_art_20_1_c), cite(eu_reg_2022_2065_art_20_1_d), cite(eu_reg_2022_2065_art_21_1), cite(eu_reg_2022_2065_art_21_2)]).
test(fees_recipient_prevails_with_everything_bound) :-
    subject_profile(large_provider_fully_compliant, Profile),
    art_21_5_out_of_court_fees_status(Profile, art_21_5_provider_bears_fees_and_reimburses_expenses, [outside_fact(selected_out_of_court_body_certified, attested(true, attestation(host_service, recorded_moment, stated_reason, none)))], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_1), cite(eu_reg_2022_2065_art_20_1_a), cite(eu_reg_2022_2065_art_20_1_b), cite(eu_reg_2022_2065_art_20_1_c), cite(eu_reg_2022_2065_art_20_1_d), cite(eu_reg_2022_2065_art_21_1), cite(eu_reg_2022_2065_art_21_5)]).
test(fee_rule_not_applicable_with_everything_bound) :-
    subject_profile(outcome_not_decided, Profile),
    art_21_5_out_of_court_fees_status(Profile, art_21_5_fee_rule_not_applicable, [], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2), cite(eu_reg_2022_2065_art_20_1), cite(eu_reg_2022_2065_art_20_1_a), cite(eu_reg_2022_2065_art_20_1_b), cite(eu_reg_2022_2065_art_20_1_c), cite(eu_reg_2022_2065_art_20_1_d), cite(eu_reg_2022_2065_art_21_1), cite(eu_reg_2022_2065_art_21_5)]).
test(a_well_formed_profile_has_no_problem) :-
    subject_profile(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(Profile, []).
test(an_empty_profile_has_no_problem) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([], []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    findall(Problems, dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_partial_list_is_not_an_attribute_list) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(complaint_submitted_through_system, true)|_], Problems),
    Problems == [wrong_type(profile)].
test(a_foreign_element_makes_the_profile_wrong) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(complaint_submitted_through_system, true), complaint_submitted_through_system - true], Problems),
    Problems == [wrong_type(profile)].
test(an_atom_is_not_an_attribute_list) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems(profile, [wrong_type(profile)]).
test(a_crisp_key_given_unsure_is_wrong_type) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(complaint_submitted_through_system, unsure)], Problems),
    Problems == [wrong_type(complaint_submitted_through_system)].
test(a_judgement_key_accepts_unsure) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(complaint_system_effective, unsure)], []).
test(an_unknown_outcome_value_is_wrong_type) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(out_of_court_decision_outcome, partly_decided)], Problems),
    Problems == [wrong_type(out_of_court_decision_outcome)].
test(an_unbound_value_is_wrong_type) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(complaint_system_effective, _)], Problems),
    Problems == [wrong_type(complaint_system_effective)].
test(a_plain_boolean_outside_fact_is_wrong_type) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(designated_as_very_large_online_platform, true)], Problems),
    Problems == [wrong_type(designated_as_very_large_online_platform)].
test(an_attestation_holding_an_unbound_argument_is_wrong_type) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(selected_out_of_court_body_certified, attested(true, attestation(host_service, recorded_moment, _, none)))], Problems),
    Problems == [wrong_type(selected_out_of_court_body_certified)].
test(an_unbound_key_is_an_unknown_key_as_given) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(GivenKey, true)], Problems),
    Problems == [unknown_key(GivenKey)].
test(a_repeated_unknown_key_is_named_once) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(colour, red), attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour)].
test(a_duplicate_contract_key_is_never_also_wrong_type) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(complaint_system_effective, maybe), attribute(complaint_system_effective, true)], Problems),
    Problems == [duplicate_key(complaint_system_effective)].
test(contract_problems_come_before_unknown_keys) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_input_problems([attribute(colour, red), attribute(same_dispute_already_resolved, maybe), attribute(complaint_system_effective, maybe)], Problems),
    Problems == [wrong_type(complaint_system_effective), wrong_type(same_dispute_already_resolved), unknown_key(colour)].
test(every_query_answers_input_problems_first) :-
    section_3_application_status([attribute(colour, red)], input_problems([unknown_key(colour)]), [], []),
    art_20_4_complaint_handling_status([attribute(colour, red)], input_problems([unknown_key(colour)]), [], []).

test(every_other_bound_status_is_rejected_for_the_baseline, fail) :-
    subject_profile(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, provider_compliant),
    dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, Other).
test(engagement_compliant_rejects_an_empty_basis, fail) :-
    subject_profile(large_provider_fully_compliant, Profile),
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_compliant, [], _).

cp_test_names([the_baseline_status_holds_bound, a_failed_duty_holds_bound_as_not_compliant, an_exempt_provider_holds_bound_as_no_duty, an_open_profile_holds_bound_as_undetermined, a_malformed_profile_holds_bound_as_rejected, section_3_applies_with_everything_bound, complaint_access_compliant_with_everything_bound, complaint_handling_compliant_with_everything_bound, engagement_compliant_with_everything_bound, fees_recipient_prevails_with_everything_bound, fee_rule_not_applicable_with_everything_bound, a_well_formed_profile_has_no_problem, an_empty_profile_has_no_problem, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_foreign_element_makes_the_profile_wrong, an_atom_is_not_an_attribute_list, a_crisp_key_given_unsure_is_wrong_type, a_judgement_key_accepts_unsure, an_unknown_outcome_value_is_wrong_type, an_unbound_value_is_wrong_type, a_plain_boolean_outside_fact_is_wrong_type, an_attestation_holding_an_unbound_argument_is_wrong_type, an_unbound_key_is_an_unknown_key_as_given, a_repeated_unknown_key_is_named_once, a_duplicate_contract_key_is_never_also_wrong_type, contract_problems_come_before_unknown_keys, every_query_answers_input_problems_first]).
cp_test_fail_names([every_other_bound_status_is_rejected_for_the_baseline, engagement_compliant_rejects_an_empty_basis]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
