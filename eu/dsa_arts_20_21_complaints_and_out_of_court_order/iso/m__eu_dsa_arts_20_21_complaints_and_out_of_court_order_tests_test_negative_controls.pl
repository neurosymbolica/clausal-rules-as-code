% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_dsa_arts_20_21_complaints_and_out_of_court_order, [dsa_arts_20_21_complaints_and_out_of_court_order_status/2, dsa_arts_20_21_complaints_and_out_of_court_order_status_values/1, section_3_application_status/4, art_20_1_complaint_access_status/4, art_20_4_complaint_handling_status/4, art_20_5_6_complaint_decision_status/4, art_21_1_out_of_court_information_status/4, art_21_2_out_of_court_engagement_status/4, art_21_5_out_of_court_fees_status/4]).
:- use_module(m__eu_dsa_arts_20_21_complaints_and_out_of_court_order_fixtures, [dsa_arts_20_21_complaints_and_out_of_court_order_profile_for/2]).

subject_profile(Subject, Profile) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_profile_for(Subject, Profile).

test(the_status_table_has_a_near_miss_atom) :-
    dsa_arts_20_21_complaints_and_out_of_court_order_status_values(StatusValues),
    StatusValues = [_, _|_].
test(facade_route_baseline_is_compliant) :-
    subject_profile(large_provider_fully_compliant, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, provider_compliant).
test(facade_route_unclear_information_is_not_compliant) :-
    subject_profile(large_provider_information_not_clear, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, provider_not_compliant).
test(section_3_route_undesignated_micro_enterprise_is_outside) :-
    subject_profile(micro_enterprise_not_designated, Profile),
    section_3_application_status(Profile, section_3_not_applicable, [outside_fact(designated_as_very_large_online_platform, attested(false, _))], [cite(eu_reg_2022_2065_art_19_1), cite(eu_reg_2022_2065_art_19_2)]).
test(section_3_route_designated_micro_enterprise_is_within) :-
    subject_profile(micro_enterprise_designated, Profile),
    section_3_application_status(Profile, section_3_applies, [], _).
test(section_3_route_absent_designation_is_referred) :-
    subject_profile(micro_enterprise_designation_absent, Profile),
    section_3_application_status(Profile, Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_19_2), cite(commission_vlop_designation_decision)), [resolution(cite(commission_vlop_designation_decision), not_attempted), inputs_relied_on([designated_as_very_large_online_platform - absent])]).
test(access_route_complaint_not_free_inside_the_period_is_not_compliant) :-
    subject_profile(complaint_inside_six_months_not_free, Profile),
    art_20_1_complaint_access_status(Profile, art_20_1_complaint_access_not_compliant, [], _).
test(access_route_complaint_outside_the_period_is_not_required) :-
    subject_profile(complaint_outside_six_months_not_free, Profile),
    art_20_1_complaint_access_status(Profile, art_20_1_complaint_access_not_required, [], _).
test(access_route_unsure_effectiveness_goes_to_a_lawyer) :-
    subject_profile(complaint_system_effectiveness_unsure, Profile),
    art_20_1_complaint_access_status(Profile, Result, [], []),
    Result == needs_legal_review(open_textured(complaint_system_effective, cite(eu_reg_2022_2065_art_20_1)), [inputs_relied_on([complaint_system_effective - unsure, complaint_system_easy_to_access_user_friendly_and_enables_substantiated_complaints - true])]).
test(access_route_ineffective_system_is_not_compliant) :-
    subject_profile(complaint_system_not_effective, Profile),
    art_20_1_complaint_access_status(Profile, art_20_1_complaint_access_not_compliant, [], _).
test(access_route_person_outside_art_20_1_is_not_required) :-
    subject_profile(person_stated_not_concerned, Profile),
    art_20_1_complaint_access_status(Profile, art_20_1_complaint_access_not_required, [], _).
test(access_route_missing_person_is_named) :-
    subject_profile(person_key_missing, Profile),
    art_20_1_complaint_access_status(Profile, indeterminate([person_concerned_is_recipient_or_notice_submitter]), [], []).
test(handling_route_grounds_without_reversal_is_not_compliant) :-
    subject_profile(reversal_grounds_not_reversed, Profile),
    art_20_4_complaint_handling_status(Profile, art_20_4_complaint_handling_not_compliant, [], _).
test(handling_route_grounds_with_reversal_is_compliant) :-
    subject_profile(reversal_grounds_reversed, Profile),
    art_20_4_complaint_handling_status(Profile, art_20_4_complaint_handling_compliant, [], _).
test(handling_route_reads_no_art_20_1_condition) :-
    subject_profile(person_stated_not_concerned, Profile),
    art_20_4_complaint_handling_status(Profile, art_20_4_complaint_handling_compliant, [], _).
test(decision_route_solely_automated_is_not_compliant) :-
    subject_profile(complaint_decision_solely_automated, Profile),
    art_20_5_6_complaint_decision_status(Profile, art_20_5_6_complaint_decision_not_compliant, [], _).
test(decision_route_supervised_decision_is_compliant) :-
    subject_profile(complaint_decision_not_solely_automated, Profile),
    art_20_5_6_complaint_decision_status(Profile, art_20_5_6_complaint_decision_compliant, [], _).
test(information_route_unclear_information_is_not_compliant) :-
    subject_profile(large_provider_information_not_clear, Profile),
    art_21_1_out_of_court_information_status(Profile, art_21_1_out_of_court_information_not_compliant, [], _).
test(information_route_clear_information_is_compliant) :-
    subject_profile(large_provider_fully_compliant, Profile),
    art_21_1_out_of_court_information_status(Profile, art_21_1_out_of_court_information_compliant, [], _).
test(information_route_exempt_provider_is_not_required) :-
    subject_profile(micro_enterprise_not_designated, Profile),
    art_21_1_out_of_court_information_status(Profile, art_21_1_out_of_court_information_not_required, [], _).
test(engagement_route_open_dispute_without_engagement_is_not_compliant) :-
    subject_profile(same_dispute_open_not_engaged, Profile),
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_not_compliant, [outside_fact(selected_out_of_court_body_certified, attested(true, _))], _).
test(engagement_route_resolved_dispute_is_not_required) :-
    subject_profile(same_dispute_resolved_not_engaged, Profile),
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_not_required, [], _).
test(engagement_route_uncertified_body_is_not_required) :-
    subject_profile(certification_stated_false, Profile),
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_not_required, [], _).
test(engagement_route_absent_certification_is_referred) :-
    subject_profile(certification_absent, Profile),
    art_21_2_out_of_court_engagement_status(Profile, Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_21_1), cite(dsc_out_of_court_body_certification)), [resolution(cite(dsc_out_of_court_body_certification), not_attempted), inputs_relied_on([provider_engaged_in_good_faith_with_out_of_court_body - true, selected_out_of_court_body_certified - absent])]).
test(engagement_route_both_absent_refers_on_the_certification) :-
    subject_profile(both_outside_facts_absent, Profile),
    art_21_2_out_of_court_engagement_status(Profile, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2022_2065_art_21_1), cite(dsc_out_of_court_body_certification)), _), [], []).
test(fees_route_recipient_prevails) :-
    subject_profile(large_provider_fully_compliant, Profile),
    art_21_5_out_of_court_fees_status(Profile, art_21_5_provider_bears_fees_and_reimburses_expenses, [outside_fact(selected_out_of_court_body_certified, _)], _).
test(fees_route_provider_prevails_without_bad_faith) :-
    subject_profile(provider_wins_no_bad_faith, Profile),
    art_21_5_out_of_court_fees_status(Profile, art_21_5_recipient_not_required_to_reimburse, [outside_fact(selected_out_of_court_body_certified, _)], _).
test(fees_route_bad_faith_removes_the_exemption) :-
    subject_profile(provider_wins_bad_faith, Profile),
    art_21_5_out_of_court_fees_status(Profile, art_21_5_reimbursement_exemption_not_available, [outside_fact(selected_out_of_court_body_certified, _)], _).
test(fees_route_no_decision_for_either_party_allocates_nothing) :-
    subject_profile(outcome_not_decided, Profile),
    art_21_5_out_of_court_fees_status(Profile, art_21_5_fee_rule_not_applicable, [], _).
test(fees_route_uncertified_body_allocates_nothing) :-
    subject_profile(certification_stated_false, Profile),
    art_21_5_out_of_court_fees_status(Profile, art_21_5_fee_rule_not_applicable, [], _).
test(input_route_wrong_type_is_reported) :-
    subject_profile(profile_wrong_type, Profile),
    art_21_1_out_of_court_information_status(Profile, input_problems([wrong_type(complaint_system_effective)]), [], []).
test(input_route_duplicate_key_is_reported) :-
    subject_profile(profile_duplicate_key, Profile),
    section_3_application_status(Profile, input_problems([duplicate_key(complaint_system_effective)]), [], []).

test(facade_route_unclear_information_is_never_compliant, fail) :-
    subject_profile(large_provider_information_not_clear, Profile),
    dsa_arts_20_21_complaints_and_out_of_court_order_status(Profile, provider_compliant).
test(section_3_route_designation_brings_the_provider_back, fail) :-
    subject_profile(micro_enterprise_designated, Profile),
    section_3_application_status(Profile, section_3_not_applicable, _, _).
test(access_route_complaint_outside_the_period_is_never_not_compliant, fail) :-
    subject_profile(complaint_outside_six_months_not_free, Profile),
    art_20_1_complaint_access_status(Profile, art_20_1_complaint_access_not_compliant, _, _).
test(access_route_missing_person_is_never_not_required, fail) :-
    subject_profile(person_key_missing, Profile),
    art_20_1_complaint_access_status(Profile, art_20_1_complaint_access_not_required, _, _).
test(handling_route_grounds_with_reversal_is_never_not_compliant, fail) :-
    subject_profile(reversal_grounds_reversed, Profile),
    art_20_4_complaint_handling_status(Profile, art_20_4_complaint_handling_not_compliant, _, _).
test(decision_route_supervised_decision_is_never_not_compliant, fail) :-
    subject_profile(complaint_decision_not_solely_automated, Profile),
    art_20_5_6_complaint_decision_status(Profile, art_20_5_6_complaint_decision_not_compliant, _, _).
test(information_route_designated_provider_is_never_not_required, fail) :-
    subject_profile(micro_enterprise_designated, Profile),
    art_21_1_out_of_court_information_status(Profile, art_21_1_out_of_court_information_not_required, _, _).
test(engagement_route_resolved_dispute_is_never_not_compliant, fail) :-
    subject_profile(same_dispute_resolved_not_engaged, Profile),
    art_21_2_out_of_court_engagement_status(Profile, art_21_2_engagement_not_compliant, _, _).
test(fees_route_bad_faith_is_never_exempt, fail) :-
    subject_profile(provider_wins_bad_faith, Profile),
    art_21_5_out_of_court_fees_status(Profile, art_21_5_recipient_not_required_to_reimburse, _, _).
test(fees_route_no_decision_never_puts_fees_on_the_provider, fail) :-
    subject_profile(outcome_not_decided, Profile),
    art_21_5_out_of_court_fees_status(Profile, art_21_5_provider_bears_fees_and_reimburses_expenses, _, _).
test(input_route_baseline_has_no_input_problem, fail) :-
    subject_profile(large_provider_fully_compliant, Profile),
    section_3_application_status(Profile, input_problems(_), _, _).

cp_test_names([the_status_table_has_a_near_miss_atom, facade_route_baseline_is_compliant, facade_route_unclear_information_is_not_compliant, section_3_route_undesignated_micro_enterprise_is_outside, section_3_route_designated_micro_enterprise_is_within, section_3_route_absent_designation_is_referred, access_route_complaint_not_free_inside_the_period_is_not_compliant, access_route_complaint_outside_the_period_is_not_required, access_route_unsure_effectiveness_goes_to_a_lawyer, access_route_ineffective_system_is_not_compliant, access_route_person_outside_art_20_1_is_not_required, access_route_missing_person_is_named, handling_route_grounds_without_reversal_is_not_compliant, handling_route_grounds_with_reversal_is_compliant, handling_route_reads_no_art_20_1_condition, decision_route_solely_automated_is_not_compliant, decision_route_supervised_decision_is_compliant, information_route_unclear_information_is_not_compliant, information_route_clear_information_is_compliant, information_route_exempt_provider_is_not_required, engagement_route_open_dispute_without_engagement_is_not_compliant, engagement_route_resolved_dispute_is_not_required, engagement_route_uncertified_body_is_not_required, engagement_route_absent_certification_is_referred, engagement_route_both_absent_refers_on_the_certification, fees_route_recipient_prevails, fees_route_provider_prevails_without_bad_faith, fees_route_bad_faith_removes_the_exemption, fees_route_no_decision_for_either_party_allocates_nothing, fees_route_uncertified_body_allocates_nothing, input_route_wrong_type_is_reported, input_route_duplicate_key_is_reported]).
cp_test_fail_names([facade_route_unclear_information_is_never_compliant, section_3_route_designation_brings_the_provider_back, access_route_complaint_outside_the_period_is_never_not_compliant, access_route_missing_person_is_never_not_required, handling_route_grounds_with_reversal_is_never_not_compliant, decision_route_supervised_decision_is_never_not_compliant, information_route_designated_provider_is_never_not_required, engagement_route_resolved_dispute_is_never_not_compliant, fees_route_bad_faith_is_never_exempt, fees_route_no_decision_never_puts_fees_on_the_provider, input_route_baseline_has_no_input_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
