% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_corrective_powers_named_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_queries, [gdpr_corrective_powers_named_profile_keys/1, gdpr_corrective_powers_named_what_if/4, not_named/0, authority_discretion/0, warning/0, reprimand/0, order_to_comply_with_data_subject_requests/0, order_to_bring_processing_into_compliance/0, order_to_communicate_personal_data_breach/0, limitation_or_ban_on_processing/0, order_of_rectification_erasure_or_restriction/0, withdrawal_or_refusal_of_certification/0, administrative_fine/0, suspension_of_data_flows/0, controller/0, processor/0, certification_body/0, powers_named/2, named/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_kernel, [gdpr_corrective_powers_named_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_gdpr_corrective_powers_named, [corrective_powers_named/3, corrective_power_named/4, gdpr_corrective_powers_named_status/2, gdpr_corrective_powers_named_checklist/2]).
:- use_module(m__eu_data_protection_gdpr_corrective_powers_named_fixtures, [gdpr_corrective_powers_named_profile_for/2]).

item_is_cited(item(_, _, cite(_))).

test(profile_keys_are_the_contract_keys) :-
    gdpr_corrective_powers_named_profile_keys(ProfileKeys),
    ProfileKeys == [intended_processing_likely_to_infringe, processing_has_infringed, data_subject_request_to_exercise_rights_made, processing_not_in_compliance, personal_data_breach_occurred, rectification_erasure_or_restriction_ground_met, certification_issued_or_applied_for, certification_requirements_not_met, data_flows_to_third_country_or_international_organisation].
test(the_lookup_names_a_reprimand_for_an_infringement) :-
    gdpr_corrective_powers_named_profile_for(infringement_found, Profile),
    findall(Result - Citations, corrective_power_named(Profile, reprimand, Result, Citations), Answers),
    Answers == [named([controller, processor], authority_discretion) - [cite(eu_reg_2016_679_art_58_2), cite(eu_reg_2016_679_art_58_2_b)]].
test(the_status_is_the_list_answer) :-
    gdpr_corrective_powers_named_profile_for(data_flows_abroad, Profile),
    findall(Status, gdpr_corrective_powers_named_status(Profile, Status), Statuses),
    Statuses == [powers_named([power(suspension_of_data_flows, [])], authority_discretion)].
test(the_enumeration_lists_the_breach_order_alone) :-
    gdpr_corrective_powers_named_profile_for(personal_data_breach_occurred, Profile),
    findall(Result, corrective_powers_named(Profile, Result, _), Results),
    Results == [powers_named([power(order_to_communicate_personal_data_breach, [controller])], authority_discretion)].
test(the_justification_cites_every_item) :-
    gdpr_corrective_powers_named_profile_for(all_powers_named, Profile),
    gdpr_corrective_powers_named_checklist(Profile, Items),
    length(Items, 10),
    maplist(item_is_cited, Items).
test(the_justification_marks_the_named_points) :-
    gdpr_corrective_powers_named_profile_for(certification_failed, Profile),
    gdpr_corrective_powers_named_checklist(Profile, Items),
    member(item(withdrawal_or_refusal_of_certification, named, cite(eu_reg_2016_679_art_58_2_h)), Items).
test(a_what_if_failed_requirement_names_the_withdrawal) :-
    gdpr_corrective_powers_named_profile_for(certification_requirements_still_met, Profile),
    findall(Status, gdpr_corrective_powers_named_what_if(Profile, certification_requirements_not_met, true, Status), Statuses),
    Statuses == [powers_named([power(withdrawal_or_refusal_of_certification, [certification_body])], authority_discretion)].
test(a_what_if_with_the_same_value_changes_nothing) :-
    gdpr_corrective_powers_named_profile_for(certification_requirements_still_met, Profile),
    gdpr_corrective_powers_named_what_if(Profile, certification_requirements_not_met, false, Status),
    Status == powers_named([], authority_discretion).
test(a_what_if_unsure_requirement_goes_to_a_lawyer) :-
    gdpr_corrective_powers_named_profile_for(certification_requirements_still_met, Profile),
    gdpr_corrective_powers_named_what_if(Profile, certification_requirements_not_met, unsure, Status),
    Status = needs_legal_review(open_textured(certification_requirements_not_met, cite(eu_reg_2016_679_art_58_2_h)), [inputs_relied_on(_)]).
test(a_what_if_data_flow_names_the_suspension) :-
    gdpr_corrective_powers_named_profile_for(no_power_named, Profile),
    gdpr_corrective_powers_named_what_if(Profile, data_flows_to_third_country_or_international_organisation, true, Status),
    Status == powers_named([power(suspension_of_data_flows, [])], authority_discretion).
test(a_what_if_stranger_key_is_refused) :-
    gdpr_corrective_powers_named_profile_for(no_power_named, Profile),
    gdpr_corrective_powers_named_what_if(Profile, stranger, true, Status),
    Status == input_problems([unknown_key(stranger)]).
test(the_reexported_check_finds_an_unsure_crisp_key) :-
    gdpr_corrective_powers_named_profile_for(breach_stated_unsure, Profile),
    gdpr_corrective_powers_named_input_problems(Profile, Problems),
    Problems == [wrong_type(personal_data_breach_occurred)].
test(the_reexported_check_accepts_a_good_profile) :-
    gdpr_corrective_powers_named_profile_for(all_powers_named, Profile),
    gdpr_corrective_powers_named_input_problems(Profile, Problems),
    Problems == [].
test(the_measure_atoms_are_defined) :-
    warning,
    reprimand,
    order_to_comply_with_data_subject_requests,
    order_to_bring_processing_into_compliance,
    order_to_communicate_personal_data_breach,
    limitation_or_ban_on_processing,
    order_of_rectification_erasure_or_restriction,
    withdrawal_or_refusal_of_certification,
    administrative_fine,
    suspension_of_data_flows.
test(the_result_and_addressee_atoms_are_defined) :-
    not_named,
    authority_discretion,
    controller,
    processor,
    certification_body.
test(the_constructors_are_defined) :-
    powers_named([power(warning, [controller, processor])], authority_discretion),
    named([certification_body], authority_discretion).

test(a_named_constructor_needs_the_marker, fail) :-
    named([controller], discretion_to_choose).

cp_test_names([profile_keys_are_the_contract_keys, the_lookup_names_a_reprimand_for_an_infringement, the_status_is_the_list_answer, the_enumeration_lists_the_breach_order_alone, the_justification_cites_every_item, the_justification_marks_the_named_points, a_what_if_failed_requirement_names_the_withdrawal, a_what_if_with_the_same_value_changes_nothing, a_what_if_unsure_requirement_goes_to_a_lawyer, a_what_if_data_flow_names_the_suspension, a_what_if_stranger_key_is_refused, the_reexported_check_finds_an_unsure_crisp_key, the_reexported_check_accepts_a_good_profile, the_measure_atoms_are_defined, the_result_and_addressee_atoms_are_defined, the_constructors_are_defined]).
cp_test_fail_names([a_named_constructor_needs_the_marker]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
