% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_corrective_powers_named_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_gdpr_corrective_powers_named, [corrective_powers_named/3, corrective_power_named/4, gdpr_corrective_powers_named_status/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_kernel, [gdpr_corrective_powers_named_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_fixtures, [gdpr_corrective_powers_named_profile_for/2]).

test(the_full_list_holds_when_bound) :-
    gdpr_corrective_powers_named_profile_for(all_powers_named, Profile),
    corrective_powers_named(Profile, powers_named([power(warning, [controller, processor]), power(reprimand, [controller, processor]), power(order_to_comply_with_data_subject_requests, [controller, processor]), power(order_to_bring_processing_into_compliance, [controller, processor]), power(order_to_communicate_personal_data_breach, [controller]), power(limitation_or_ban_on_processing, []), power(order_of_rectification_erasure_or_restriction, []), power(withdrawal_or_refusal_of_certification, [certification_body]), power(administrative_fine, []), power(suspension_of_data_flows, [])], authority_discretion), _).
test(the_empty_list_holds_when_bound) :-
    gdpr_corrective_powers_named_profile_for(no_power_named, Profile),
    gdpr_corrective_powers_named_status(Profile, powers_named([], authority_discretion)).
test(a_named_power_holds_when_bound) :-
    gdpr_corrective_powers_named_profile_for(certification_failed, Profile),
    corrective_power_named(Profile, withdrawal_or_refusal_of_certification, named([certification_body], authority_discretion), [cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_h)]).
test(not_named_holds_when_bound) :-
    gdpr_corrective_powers_named_profile_for(certification_requirements_still_met, Profile),
    corrective_power_named(Profile, withdrawal_or_refusal_of_certification, not_named, [cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_h)]).
test(a_missing_key_holds_when_bound) :-
    gdpr_corrective_powers_named_profile_for(intended_processing_not_stated, Profile),
    corrective_powers_named(Profile, indeterminate([intended_processing_likely_to_infringe]), []).
test(a_list_referral_holds_when_bound) :-
    gdpr_corrective_powers_named_profile_for(certification_requirements_unsure, Profile),
    corrective_powers_named(Profile, needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_58_2_h)), [inputs_relied_on([intended_processing_likely_to_infringe - false, processing_has_infringed - false, data_subject_request_to_exercise_rights_made - false, processing_not_in_compliance - false, personal_data_breach_occurred - false, rectification_erasure_or_restriction_ground_met - false, certification_issued_or_applied_for - true, certification_requirements_not_met - unsure, data_flows_to_third_country_or_international_organisation - false])]), []).
test(a_single_referral_holds_when_bound) :-
    gdpr_corrective_powers_named_profile_for(certification_requirements_unsure, Profile),
    corrective_power_named(Profile, withdrawal_or_refusal_of_certification, needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_58_2_h)), [inputs_relied_on([certification_issued_or_applied_for - true, certification_requirements_not_met - unsure])]), []).
test(an_unknown_key_holds_when_bound) :-
    gdpr_corrective_powers_named_profile_for(stranger_key, Profile),
    corrective_powers_named(Profile, input_problems([unknown_key(stranger)]), []).
test(an_unsure_crisp_key_holds_when_bound) :-
    gdpr_corrective_powers_named_profile_for(breach_stated_unsure, Profile),
    corrective_powers_named(Profile, input_problems([wrong_type(personal_data_breach_occurred)]), []).
test(a_duplicate_key_holds_when_bound) :-
    gdpr_corrective_powers_named_profile_for(infringement_stated_twice, Profile),
    corrective_powers_named(Profile, input_problems([duplicate_key(processing_has_infringed)]), []).
test(the_measure_problem_holds_when_bound) :-
    gdpr_corrective_powers_named_profile_for(stranger_key, Profile),
    corrective_power_named(Profile, caution, input_problems([unknown_key(stranger), wrong_type(measure)]), []).
test(a_good_profile_has_no_problem_when_bound) :-
    gdpr_corrective_powers_named_profile_for(all_powers_named, Profile),
    gdpr_corrective_powers_named_input_problems(Profile, []).

test(a_non_empty_list_is_rejected_for_no_power, fail) :-
    gdpr_corrective_powers_named_profile_for(no_power_named, Profile),
    corrective_powers_named(Profile, powers_named([_|_], authority_discretion), _).
test(not_named_is_rejected_for_a_named_power, fail) :-
    gdpr_corrective_powers_named_profile_for(certification_failed, Profile),
    corrective_power_named(Profile, withdrawal_or_refusal_of_certification, not_named, _).
test(a_good_profile_is_not_refused, fail) :-
    gdpr_corrective_powers_named_profile_for(all_powers_named, Profile),
    gdpr_corrective_powers_named_input_problems(Profile, [_|_]).

cp_test_names([the_full_list_holds_when_bound, the_empty_list_holds_when_bound, a_named_power_holds_when_bound, not_named_holds_when_bound, a_missing_key_holds_when_bound, a_list_referral_holds_when_bound, a_single_referral_holds_when_bound, an_unknown_key_holds_when_bound, an_unsure_crisp_key_holds_when_bound, a_duplicate_key_holds_when_bound, the_measure_problem_holds_when_bound, a_good_profile_has_no_problem_when_bound]).
cp_test_fail_names([a_non_empty_list_is_rejected_for_no_power, not_named_is_rejected_for_a_named_power, a_good_profile_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
