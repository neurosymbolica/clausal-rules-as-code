% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [pipl_cross_border_transfer_status/2, pipl_cross_border_transfer_status_values/1, pipl_cross_border_scope/3, transfer_condition/3, localisation_duty/3, notice_and_separate_consent/3, recipient_protection_measures/3, foreign_authority_provision/3, restriction_list_status/3]).
:- use_module(m__cn_pipl_cross_border_transfer_fixtures, [pipl_cross_border_transfer_profile_for/2]).

subject_answer(Query, Subject, Result) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    call(Query, Profile, Result, _).

subject_status(Subject, Status) :-
    pipl_cross_border_transfer_profile_for(Subject, Profile),
    pipl_cross_border_transfer_status(Profile, Status).

referral(needs_legal_review(open_textured(_, cite(_)), [inputs_relied_on(_)])).

test(the_status_table_holds_every_named_status) :-
    pipl_cross_border_transfer_status_values(StatusValues),
    member(eligible, StatusValues),
    member(ineligible, StatusValues),
    member(undetermined, StatusValues),
    member(out_of_scope, StatusValues),
    member(pinned_text_not_applicable, StatusValues),
    member(input_invalid, StatusValues).
test(standard_contract_route_meets_the_condition) :-
    subject_answer(transfer_condition, domestic_handler_standard_contract, condition_met).
test(without_a_route_no_condition_is_met) :-
    subject_answer(transfer_condition, domestic_handler_without_route, no_condition_met).
test(treaty_route_meets_the_condition) :-
    subject_answer(transfer_condition, domestic_handler_treaty_route, condition_met).
test(a_dispensed_operator_meets_the_condition) :-
    subject_answer(transfer_condition, infrastructure_operator_dispensed, condition_met).
test(an_operator_without_assessment_needs_it) :-
    subject_answer(transfer_condition, infrastructure_operator_without_assessment, security_assessment_required).
test(an_assessed_handler_above_the_quantity_meets_the_condition) :-
    subject_answer(transfer_condition, handler_above_prescribed_quantity_assessed, condition_met).
test(an_operator_must_store_in_china) :-
    subject_answer(localisation_duty, infrastructure_operator_dispensed, store_in_china).
test(an_ordinary_handler_need_not_store_in_china) :-
    subject_answer(localisation_duty, domestic_handler_standard_contract, not_required).
test(an_offshore_handler_targeting_china_is_in_scope) :-
    subject_answer(pipl_cross_border_scope, offshore_handler_targeting_china, in_scope).
test(an_offshore_handler_not_targeting_china_is_out_of_scope) :-
    subject_answer(pipl_cross_border_scope, offshore_handler_not_targeting_china, out_of_scope).
test(an_offshore_handler_analysing_china_is_in_scope) :-
    subject_answer(pipl_cross_border_scope, offshore_handler_analysing_china, in_scope).
test(an_unsure_analysis_goes_to_a_lawyer) :-
    subject_answer(pipl_cross_border_scope, offshore_handler_unsure_analysis, Result),
    referral(Result).
test(a_handler_is_in_scope) :-
    subject_answer(pipl_cross_border_scope, domestic_handler_standard_contract, in_scope).
test(a_non_handler_is_out_of_scope) :-
    subject_answer(pipl_cross_border_scope, not_a_handler, out_of_scope).
test(an_unsure_handler_goes_to_a_lawyer) :-
    subject_answer(pipl_cross_border_scope, handler_status_unsure, Result),
    referral(Result).
test(informed_and_consented_meets_article_39) :-
    subject_answer(notice_and_separate_consent, domestic_handler_standard_contract, requirement_met).
test(a_refused_consent_does_not_meet_article_39) :-
    subject_answer(notice_and_separate_consent, consent_refused, requirement_not_met).
test(an_unclear_separate_consent_goes_to_a_lawyer) :-
    subject_answer(notice_and_separate_consent, consent_not_clearly_separate, Result),
    referral(Result).
test(necessary_measures_meet_article_38_3) :-
    subject_answer(recipient_protection_measures, domestic_handler_standard_contract, requirement_met).
test(missing_measures_do_not_meet_article_38_3) :-
    subject_answer(recipient_protection_measures, recipient_measures_not_taken, requirement_not_met).
test(unsure_measures_go_to_a_lawyer) :-
    subject_answer(recipient_protection_measures, recipient_measures_unsure, Result),
    referral(Result).
test(an_approved_foreign_request_is_approval_obtained) :-
    subject_answer(foreign_authority_provision, foreign_court_request_approved, approval_obtained).
test(an_unapproved_foreign_request_is_prohibited) :-
    subject_answer(foreign_authority_provision, foreign_court_request_unapproved, provision_prohibited).
test(a_private_recipient_needs_no_approval) :-
    subject_answer(foreign_authority_provision, domestic_handler_standard_contract, approval_not_required).
test(a_listed_recipient_is_listed) :-
    subject_answer(restriction_list_status, listed_recipient_case, listed_recipient).
test(an_unlisted_recipient_is_not_listed) :-
    subject_answer(restriction_list_status, domestic_handler_standard_contract, not_listed).
test(a_superseded_text_is_not_applicable) :-
    subject_answer(transfer_condition, pinned_text_superseded, pinned_text_not_applicable).
test(a_compliant_provision_is_eligible) :-
    subject_status(domestic_handler_standard_contract, eligible).
test(a_listed_recipient_is_ineligible) :-
    subject_status(listed_recipient_case, ineligible).
test(a_malformed_profile_is_input_invalid) :-
    subject_status(malformed_profile, input_invalid).

test(without_a_route_the_condition_is_not_met, fail) :-
    subject_answer(transfer_condition, domestic_handler_without_route, condition_met).
test(treaty_route_is_not_no_condition_met, fail) :-
    subject_answer(transfer_condition, domestic_handler_treaty_route, no_condition_met).
test(an_operator_without_assessment_is_not_met_by_the_standard_contract, fail) :-
    subject_answer(transfer_condition, infrastructure_operator_without_assessment, condition_met).
test(an_assessed_handler_does_not_need_the_assessment, fail) :-
    subject_answer(transfer_condition, handler_above_prescribed_quantity_assessed, security_assessment_required).
test(an_ordinary_handler_is_not_told_to_store_in_china, fail) :-
    subject_answer(localisation_duty, domestic_handler_standard_contract, store_in_china).
test(an_offshore_handler_not_targeting_china_is_not_in_scope, fail) :-
    subject_answer(pipl_cross_border_scope, offshore_handler_not_targeting_china, in_scope).
test(an_unsure_analysis_is_not_in_scope, fail) :-
    subject_answer(pipl_cross_border_scope, offshore_handler_unsure_analysis, in_scope).
test(a_non_handler_is_not_in_scope, fail) :-
    subject_answer(pipl_cross_border_scope, not_a_handler, in_scope).
test(an_unsure_handler_is_not_out_of_scope, fail) :-
    subject_answer(pipl_cross_border_scope, handler_status_unsure, out_of_scope).
test(a_refused_consent_is_not_met, fail) :-
    subject_answer(notice_and_separate_consent, consent_refused, requirement_met).
test(an_unclear_separate_consent_is_not_met, fail) :-
    subject_answer(notice_and_separate_consent, consent_not_clearly_separate, requirement_met).
test(missing_measures_are_not_met, fail) :-
    subject_answer(recipient_protection_measures, recipient_measures_not_taken, requirement_met).
test(an_unapproved_foreign_request_is_not_approval_obtained, fail) :-
    subject_answer(foreign_authority_provision, foreign_court_request_unapproved, approval_obtained).
test(a_listed_recipient_is_not_unlisted, fail) :-
    subject_answer(restriction_list_status, listed_recipient_case, not_listed).
test(a_superseded_text_does_not_meet_the_condition, fail) :-
    subject_answer(transfer_condition, pinned_text_superseded, condition_met).
test(a_listed_recipient_is_not_eligible, fail) :-
    subject_status(listed_recipient_case, eligible).
test(an_unapproved_foreign_request_is_not_eligible, fail) :-
    subject_status(foreign_court_request_unapproved, eligible).
test(a_malformed_profile_is_not_undetermined, fail) :-
    subject_status(malformed_profile, undetermined).

cp_test_names([the_status_table_holds_every_named_status, standard_contract_route_meets_the_condition, without_a_route_no_condition_is_met, treaty_route_meets_the_condition, a_dispensed_operator_meets_the_condition, an_operator_without_assessment_needs_it, an_assessed_handler_above_the_quantity_meets_the_condition, an_operator_must_store_in_china, an_ordinary_handler_need_not_store_in_china, an_offshore_handler_targeting_china_is_in_scope, an_offshore_handler_not_targeting_china_is_out_of_scope, an_offshore_handler_analysing_china_is_in_scope, an_unsure_analysis_goes_to_a_lawyer, a_handler_is_in_scope, a_non_handler_is_out_of_scope, an_unsure_handler_goes_to_a_lawyer, informed_and_consented_meets_article_39, a_refused_consent_does_not_meet_article_39, an_unclear_separate_consent_goes_to_a_lawyer, necessary_measures_meet_article_38_3, missing_measures_do_not_meet_article_38_3, unsure_measures_go_to_a_lawyer, an_approved_foreign_request_is_approval_obtained, an_unapproved_foreign_request_is_prohibited, a_private_recipient_needs_no_approval, a_listed_recipient_is_listed, an_unlisted_recipient_is_not_listed, a_superseded_text_is_not_applicable, a_compliant_provision_is_eligible, a_listed_recipient_is_ineligible, a_malformed_profile_is_input_invalid]).
cp_test_fail_names([without_a_route_the_condition_is_not_met, treaty_route_is_not_no_condition_met, an_operator_without_assessment_is_not_met_by_the_standard_contract, an_assessed_handler_does_not_need_the_assessment, an_ordinary_handler_is_not_told_to_store_in_china, an_offshore_handler_not_targeting_china_is_not_in_scope, an_unsure_analysis_is_not_in_scope, a_non_handler_is_not_in_scope, an_unsure_handler_is_not_out_of_scope, a_refused_consent_is_not_met, an_unclear_separate_consent_is_not_met, missing_measures_are_not_met, an_unapproved_foreign_request_is_not_approval_obtained, a_listed_recipient_is_not_unlisted, a_superseded_text_does_not_meet_the_condition, a_listed_recipient_is_not_eligible, an_unapproved_foreign_request_is_not_eligible, a_malformed_profile_is_not_undetermined]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
