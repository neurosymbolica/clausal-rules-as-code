% SPDX-License-Identifier: EUPL-1.2
:- module(m__cn_pipl_cross_border_transfer_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__cn_pipl_cross_border_transfer_pipl_cross_border_transfer, [pipl_cross_border_transfer_status/2, pipl_cross_border_scope/3, transfer_condition/3, localisation_duty/3, notice_and_separate_consent/3, recipient_protection_measures/3, foreign_authority_provision/3, restriction_list_status/3]).
:- use_module(m__cn_pipl_cross_border_transfer_fixtures, [pipl_cross_border_transfer_profile_for/2]).

unknown_key_profile([attribute(pinned_text_in_force_at_provision, true), attribute(recipient_on_restriction_list, false), attribute(recipient_country, usa)]).

test(a_compliant_provision_holds_with_eligible_bound) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    pipl_cross_border_transfer_status(Profile, eligible).
test(a_refused_consent_holds_with_ineligible_bound) :-
    pipl_cross_border_transfer_profile_for(consent_refused, Profile),
    pipl_cross_border_transfer_status(Profile, ineligible).
test(an_unsure_consent_holds_with_undetermined_bound) :-
    pipl_cross_border_transfer_profile_for(consent_not_clearly_separate, Profile),
    pipl_cross_border_transfer_status(Profile, undetermined).
test(the_transfer_condition_holds_with_result_and_citations_bound) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    transfer_condition(Profile, condition_met, [cite(cn_pipl_art_38_p1), cite(cn_pipl_art_38_p1_i1), cite(cn_pipl_art_38_p1_i2), cite(cn_pipl_art_38_p1_i3), cite(cn_pipl_art_38_p1_i4), cite(cn_pipl_art_38_p2), cite(cn_pipl_art_40_p1)]).
test(the_storage_duty_holds_with_store_in_china_bound) :-
    pipl_cross_border_transfer_profile_for(infrastructure_operator_dispensed, Profile),
    localisation_duty(Profile, store_in_china, [cite(cn_pipl_art_40_p1)]).
test(the_scope_holds_with_in_scope_bound) :-
    pipl_cross_border_transfer_profile_for(offshore_handler_targeting_china, Profile),
    pipl_cross_border_scope(Profile, in_scope, [cite(cn_pipl_art_3_p1), cite(cn_pipl_art_3_p2_i1), cite(cn_pipl_art_3_p2_i2), cite(cn_pipl_art_3_p2_i3), cite(cn_pipl_art_73_p1_i1)]).
test(a_prohibited_provision_holds_with_its_result_bound) :-
    pipl_cross_border_transfer_profile_for(foreign_court_request_unapproved, Profile),
    foreign_authority_provision(Profile, provision_prohibited, [cite(cn_pipl_art_41_p1)]).
test(attribute_order_does_not_matter) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    reverse(Profile, Reversed),
    pipl_cross_border_transfer_status(Reversed, eligible),
    transfer_condition(Reversed, condition_met, _).
test(an_unknown_key_is_an_input_problem) :-
    unknown_key_profile(Profile),
    restriction_list_status(Profile, input_problems([unknown_key(recipient_country)]), []).
test(a_term_that_is_not_a_list_is_wrong_type) :-
    localisation_duty(not_a_profile, input_problems([wrong_type(profile)]), []).
test(a_foreign_element_is_wrong_type) :-
    restriction_list_status([attribute(pinned_text_in_force_at_provision, true), recipient_on_restriction_list], Result, []),
    Result == input_problems([wrong_type(profile)]).
test(a_repeated_key_is_a_duplicate_even_with_equal_values) :-
    foreign_authority_provision([attribute(pinned_text_in_force_at_provision, true), attribute(stored_in_china, true), attribute(stored_in_china, true)], input_problems([duplicate_key(stored_in_china)]), []).
test(a_crisp_key_given_unsure_is_wrong_type) :-
    recipient_protection_measures([attribute(pinned_text_in_force_at_provision, unsure)], input_problems([wrong_type(pinned_text_in_force_at_provision)]), []).
test(a_judgement_key_accepts_unsure) :-
    recipient_protection_measures([attribute(pinned_text_in_force_at_provision, true), attribute(necessary_measures_taken, unsure)], needs_legal_review(open_textured(necessary_measures_taken, cite(cn_pipl_art_38_p3)), [inputs_relied_on([necessary_measures_taken - unsure])]), []).
test(a_judgement_key_rejects_another_atom) :-
    recipient_protection_measures([attribute(pinned_text_in_force_at_provision, true), attribute(necessary_measures_taken, maybe)], input_problems([wrong_type(necessary_measures_taken)]), []).
test(a_number_key_is_an_unknown_key_as_given) :-
    restriction_list_status([attribute(42, true)], input_problems([unknown_key(42)]), []).
test(an_absent_key_is_not_a_problem) :-
    restriction_list_status([attribute(pinned_text_in_force_at_provision, true)], indeterminate([recipient_on_restriction_list]), []).

test(a_compliant_provision_rejects_ineligible_bound, fail) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    pipl_cross_border_transfer_status(Profile, ineligible).
test(a_compliant_provision_rejects_undetermined_bound, fail) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    pipl_cross_border_transfer_status(Profile, undetermined).
test(a_refused_consent_rejects_eligible_bound, fail) :-
    pipl_cross_border_transfer_profile_for(consent_refused, Profile),
    pipl_cross_border_transfer_status(Profile, eligible).
test(an_unsure_consent_rejects_eligible_bound, fail) :-
    pipl_cross_border_transfer_profile_for(consent_not_clearly_separate, Profile),
    pipl_cross_border_transfer_status(Profile, eligible).
test(the_transfer_condition_rejects_a_wrong_result_bound, fail) :-
    pipl_cross_border_transfer_profile_for(domestic_handler_standard_contract, Profile),
    transfer_condition(Profile, no_condition_met, _).
test(the_storage_duty_rejects_not_required_bound, fail) :-
    pipl_cross_border_transfer_profile_for(infrastructure_operator_dispensed, Profile),
    localisation_duty(Profile, not_required, _).
test(a_final_answer_rejects_empty_citations_bound, fail) :-
    pipl_cross_border_transfer_profile_for(offshore_handler_targeting_china, Profile),
    pipl_cross_border_scope(Profile, in_scope, []).
test(an_unknown_key_gets_no_final_answer, fail) :-
    unknown_key_profile(Profile),
    restriction_list_status(Profile, not_listed, _).

cp_test_names([a_compliant_provision_holds_with_eligible_bound, a_refused_consent_holds_with_ineligible_bound, an_unsure_consent_holds_with_undetermined_bound, the_transfer_condition_holds_with_result_and_citations_bound, the_storage_duty_holds_with_store_in_china_bound, the_scope_holds_with_in_scope_bound, a_prohibited_provision_holds_with_its_result_bound, attribute_order_does_not_matter, an_unknown_key_is_an_input_problem, a_term_that_is_not_a_list_is_wrong_type, a_foreign_element_is_wrong_type, a_repeated_key_is_a_duplicate_even_with_equal_values, a_crisp_key_given_unsure_is_wrong_type, a_judgement_key_accepts_unsure, a_judgement_key_rejects_another_atom, a_number_key_is_an_unknown_key_as_given, an_absent_key_is_not_a_problem]).
cp_test_fail_names([a_compliant_provision_rejects_ineligible_bound, a_compliant_provision_rejects_undetermined_bound, a_refused_consent_rejects_eligible_bound, an_unsure_consent_rejects_eligible_bound, the_transfer_condition_rejects_a_wrong_result_bound, the_storage_duty_rejects_not_required_bound, a_final_answer_rejects_empty_citations_bound, an_unknown_key_gets_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
