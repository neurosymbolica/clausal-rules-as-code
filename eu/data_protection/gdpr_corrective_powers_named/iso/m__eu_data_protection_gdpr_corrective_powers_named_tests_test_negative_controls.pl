% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_corrective_powers_named_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_gdpr_corrective_powers_named, [corrective_powers_named/3, corrective_power_named/4]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_fixtures, [gdpr_corrective_powers_named_profile_for/2]).

test(point_a_names_a_warning) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, true)], warning, named([controller, processor], authority_discretion), _).
test(point_a_near_miss_is_not_named) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, false)], warning, not_named, _).
test(point_b_names_a_reprimand) :-
    corrective_power_named([attribute(processing_has_infringed, true)], reprimand, named([controller, processor], authority_discretion), _).
test(point_b_near_miss_is_not_named) :-
    corrective_power_named([attribute(processing_has_infringed, false)], reprimand, not_named, _).
test(point_c_names_the_order_to_comply) :-
    corrective_power_named([attribute(data_subject_request_to_exercise_rights_made, true)], order_to_comply_with_data_subject_requests, named([controller, processor], authority_discretion), _).
test(point_c_near_miss_is_not_named) :-
    corrective_power_named([attribute(data_subject_request_to_exercise_rights_made, false)], order_to_comply_with_data_subject_requests, not_named, _).
test(point_d_names_the_order_to_bring_into_compliance) :-
    corrective_power_named([attribute(processing_not_in_compliance, true)], order_to_bring_processing_into_compliance, named([controller, processor], authority_discretion), _).
test(point_d_near_miss_is_not_named) :-
    corrective_power_named([attribute(processing_not_in_compliance, false)], order_to_bring_processing_into_compliance, not_named, _).
test(point_e_names_the_order_to_the_controller) :-
    corrective_power_named([attribute(personal_data_breach_occurred, true)], order_to_communicate_personal_data_breach, named([controller], authority_discretion), _).
test(point_e_near_miss_is_not_named) :-
    corrective_power_named([attribute(personal_data_breach_occurred, false)], order_to_communicate_personal_data_breach, not_named, _).
test(point_f_one_true_key_names_the_limitation) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, false), attribute(processing_has_infringed, true), attribute(processing_not_in_compliance, false)], limitation_or_ban_on_processing, named([], authority_discretion), _).
test(point_f_three_false_keys_are_not_named) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, false), attribute(processing_has_infringed, false), attribute(processing_not_in_compliance, false)], limitation_or_ban_on_processing, not_named, _).
test(point_f_a_true_key_settles_before_an_absent_one) :-
    corrective_power_named([attribute(processing_not_in_compliance, true)], limitation_or_ban_on_processing, named([], authority_discretion), _).
test(point_g_names_the_order_of_rectification) :-
    corrective_power_named([attribute(rectification_erasure_or_restriction_ground_met, true)], order_of_rectification_erasure_or_restriction, named([], authority_discretion), _).
test(point_g_near_miss_is_not_named) :-
    corrective_power_named([attribute(rectification_erasure_or_restriction_ground_met, false)], order_of_rectification_erasure_or_restriction, not_named, _).
test(point_h_names_the_withdrawal_to_the_certification_body) :-
    corrective_power_named([attribute(certification_issued_or_applied_for, true), attribute(certification_requirements_not_met, true)], withdrawal_or_refusal_of_certification, named([certification_body], authority_discretion), _).
test(point_h_requirements_met_is_not_named) :-
    corrective_power_named([attribute(certification_issued_or_applied_for, true), attribute(certification_requirements_not_met, false)], withdrawal_or_refusal_of_certification, not_named, _).
test(point_h_no_certification_is_not_named) :-
    corrective_power_named([attribute(certification_issued_or_applied_for, false), attribute(certification_requirements_not_met, true)], withdrawal_or_refusal_of_certification, not_named, _).
test(point_i_names_a_fine) :-
    corrective_power_named([attribute(processing_has_infringed, true)], administrative_fine, named([], authority_discretion), _).
test(point_i_near_miss_is_not_named) :-
    corrective_power_named([attribute(processing_has_infringed, false)], administrative_fine, not_named, _).
test(the_list_names_a_fine_for_an_infringement) :-
    gdpr_corrective_powers_named_profile_for(infringement_found, Profile),
    corrective_powers_named(Profile, powers_named(Powers, authority_discretion), _),
    member(power(administrative_fine, []), Powers).
test(point_j_names_the_suspension) :-
    corrective_power_named([attribute(data_flows_to_third_country_or_international_organisation, true)], suspension_of_data_flows, named([], authority_discretion), _).
test(point_j_near_miss_is_not_named) :-
    corrective_power_named([attribute(data_flows_to_third_country_or_international_organisation, false)], suspension_of_data_flows, not_named, _).
test(an_absent_key_is_asked_for) :-
    corrective_power_named([], warning, indeterminate([intended_processing_likely_to_infringe]), []).
test(the_list_asks_for_the_first_absent_key) :-
    gdpr_corrective_powers_named_profile_for(intended_processing_not_stated, Profile),
    corrective_powers_named(Profile, indeterminate([intended_processing_likely_to_infringe]), []).
test(an_unsure_judgement_is_referred) :-
    corrective_power_named([attribute(processing_has_infringed, unsure)], reprimand, needs_legal_review(open_textured(processing_has_infringed, cite(eu_reg_2016_679_art_58_2_b)), [inputs_relied_on([processing_has_infringed - unsure])]), []).
test(the_list_refers_an_unsure_judgement) :-
    gdpr_corrective_powers_named_profile_for(intended_processing_unsure, Profile),
    corrective_powers_named(Profile, needs_legal_review(open_textured(intended_processing_likely_to_infringe, cite(eu_reg_2016_679_art_58_2_a)), [inputs_relied_on(_)]), []).
test(the_list_names_the_missing_key_first) :-
    gdpr_corrective_powers_named_profile_for(unsure_judgement_with_request_not_stated, Profile),
    corrective_powers_named(Profile, indeterminate([data_subject_request_to_exercise_rights_made]), []).
test(point_h_asks_for_the_certification_before_referring) :-
    corrective_power_named([attribute(certification_requirements_not_met, unsure)], withdrawal_or_refusal_of_certification, indeterminate([certification_issued_or_applied_for]), []).
test(an_unknown_key_is_refused) :-
    gdpr_corrective_powers_named_profile_for(stranger_key, Profile),
    corrective_powers_named(Profile, input_problems([unknown_key(stranger)]), []).
test(an_unsure_crisp_key_is_refused) :-
    gdpr_corrective_powers_named_profile_for(breach_stated_unsure, Profile),
    corrective_powers_named(Profile, input_problems([wrong_type(personal_data_breach_occurred)]), []).
test(a_duplicate_key_is_refused) :-
    gdpr_corrective_powers_named_profile_for(infringement_stated_twice, Profile),
    corrective_powers_named(Profile, input_problems([duplicate_key(processing_has_infringed)]), []).
test(an_unknown_measure_is_refused) :-
    corrective_power_named([], caution, input_problems([wrong_type(measure)]), []).

test(point_a_near_miss_names_no_warning, fail) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, false)], warning, named(_, _), _).
test(point_b_near_miss_names_no_reprimand, fail) :-
    corrective_power_named([attribute(processing_has_infringed, false)], reprimand, named(_, _), _).
test(point_c_near_miss_names_no_order, fail) :-
    corrective_power_named([attribute(data_subject_request_to_exercise_rights_made, false)], order_to_comply_with_data_subject_requests, named(_, _), _).
test(point_d_near_miss_names_no_order, fail) :-
    corrective_power_named([attribute(processing_not_in_compliance, false)], order_to_bring_processing_into_compliance, named(_, _), _).
test(point_e_is_not_addressed_to_the_processor, fail) :-
    corrective_power_named([attribute(personal_data_breach_occurred, true)], order_to_communicate_personal_data_breach, named([controller, processor], _), _).
test(point_e_near_miss_names_no_order, fail) :-
    corrective_power_named([attribute(personal_data_breach_occurred, false)], order_to_communicate_personal_data_breach, named(_, _), _).
test(point_f_near_miss_names_no_limitation, fail) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, false), attribute(processing_has_infringed, false), attribute(processing_not_in_compliance, false)], limitation_or_ban_on_processing, named(_, _), _).
test(point_f_a_true_key_is_never_indeterminate, fail) :-
    corrective_power_named([attribute(processing_not_in_compliance, true)], limitation_or_ban_on_processing, indeterminate(_), _).
test(point_g_near_miss_names_no_order, fail) :-
    corrective_power_named([attribute(rectification_erasure_or_restriction_ground_met, false)], order_of_rectification_erasure_or_restriction, named(_, _), _).
test(point_h_requirements_met_names_no_withdrawal, fail) :-
    corrective_power_named([attribute(certification_issued_or_applied_for, true), attribute(certification_requirements_not_met, false)], withdrawal_or_refusal_of_certification, named(_, _), _).
test(point_h_no_certification_names_no_withdrawal, fail) :-
    corrective_power_named([attribute(certification_issued_or_applied_for, false), attribute(certification_requirements_not_met, true)], withdrawal_or_refusal_of_certification, named(_, _), _).
test(point_i_near_miss_names_no_fine, fail) :-
    corrective_power_named([attribute(processing_has_infringed, false)], administrative_fine, named(_, _), _).
test(the_list_names_no_fine_without_an_infringement, fail) :-
    gdpr_corrective_powers_named_profile_for(no_power_named, Profile),
    corrective_powers_named(Profile, powers_named(Powers, _), _),
    member(power(administrative_fine, _), Powers).
test(point_j_near_miss_names_no_suspension, fail) :-
    corrective_power_named([attribute(data_flows_to_third_country_or_international_organisation, false)], suspension_of_data_flows, named(_, _), _).
test(a_stated_key_is_not_asked_for, fail) :-
    corrective_power_named([attribute(intended_processing_likely_to_infringe, true)], warning, indeterminate(_), _).
test(the_full_list_profile_asks_for_nothing, fail) :-
    gdpr_corrective_powers_named_profile_for(no_power_named, Profile),
    corrective_powers_named(Profile, indeterminate(_), _).
test(a_certain_judgement_is_not_referred, fail) :-
    corrective_power_named([attribute(processing_has_infringed, true)], reprimand, needs_legal_review(_, _), _).
test(the_list_refers_nothing_when_a_key_is_missing, fail) :-
    gdpr_corrective_powers_named_profile_for(unsure_judgement_with_request_not_stated, Profile),
    corrective_powers_named(Profile, needs_legal_review(_, _), _).
test(point_h_does_not_refer_without_the_certification, fail) :-
    corrective_power_named([attribute(certification_requirements_not_met, unsure)], withdrawal_or_refusal_of_certification, needs_legal_review(_, _), _).
test(the_same_profile_without_the_stranger_is_not_refused, fail) :-
    gdpr_corrective_powers_named_profile_for(no_power_named, Profile),
    corrective_powers_named(Profile, input_problems(_), _).
test(a_true_crisp_key_is_not_refused, fail) :-
    gdpr_corrective_powers_named_profile_for(personal_data_breach_occurred, Profile),
    corrective_powers_named(Profile, input_problems(_), _).
test(a_key_stated_once_is_not_refused, fail) :-
    gdpr_corrective_powers_named_profile_for(infringement_found, Profile),
    corrective_powers_named(Profile, input_problems(_), _).
test(a_known_measure_is_not_refused, fail) :-
    corrective_power_named([], warning, input_problems(_), _).

cp_test_names([point_a_names_a_warning, point_a_near_miss_is_not_named, point_b_names_a_reprimand, point_b_near_miss_is_not_named, point_c_names_the_order_to_comply, point_c_near_miss_is_not_named, point_d_names_the_order_to_bring_into_compliance, point_d_near_miss_is_not_named, point_e_names_the_order_to_the_controller, point_e_near_miss_is_not_named, point_f_one_true_key_names_the_limitation, point_f_three_false_keys_are_not_named, point_f_a_true_key_settles_before_an_absent_one, point_g_names_the_order_of_rectification, point_g_near_miss_is_not_named, point_h_names_the_withdrawal_to_the_certification_body, point_h_requirements_met_is_not_named, point_h_no_certification_is_not_named, point_i_names_a_fine, point_i_near_miss_is_not_named, the_list_names_a_fine_for_an_infringement, point_j_names_the_suspension, point_j_near_miss_is_not_named, an_absent_key_is_asked_for, the_list_asks_for_the_first_absent_key, an_unsure_judgement_is_referred, the_list_refers_an_unsure_judgement, the_list_names_the_missing_key_first, point_h_asks_for_the_certification_before_referring, an_unknown_key_is_refused, an_unsure_crisp_key_is_refused, a_duplicate_key_is_refused, an_unknown_measure_is_refused]).
cp_test_fail_names([point_a_near_miss_names_no_warning, point_b_near_miss_names_no_reprimand, point_c_near_miss_names_no_order, point_d_near_miss_names_no_order, point_e_is_not_addressed_to_the_processor, point_e_near_miss_names_no_order, point_f_near_miss_names_no_limitation, point_f_a_true_key_is_never_indeterminate, point_g_near_miss_names_no_order, point_h_requirements_met_names_no_withdrawal, point_h_no_certification_names_no_withdrawal, point_i_near_miss_names_no_fine, the_list_names_no_fine_without_an_infringement, point_j_near_miss_names_no_suspension, a_stated_key_is_not_asked_for, the_full_list_profile_asks_for_nothing, a_certain_judgement_is_not_referred, the_list_refers_nothing_when_a_key_is_missing, point_h_does_not_refer_without_the_certification, the_same_profile_without_the_stranger_is_not_refused, a_true_crisp_key_is_not_refused, a_key_stated_once_is_not_refused, a_known_measure_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
