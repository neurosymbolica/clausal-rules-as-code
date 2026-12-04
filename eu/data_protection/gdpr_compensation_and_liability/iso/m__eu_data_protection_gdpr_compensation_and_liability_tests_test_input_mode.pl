% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_compensation_and_liability_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_gdpr_compensation_and_liability, [compensation_liability/4, gdpr_compensation_and_liability_status/2, gdpr_compensation_and_liability_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_kernel, [gdpr_compensation_and_liability_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_fixtures, [gdpr_compensation_and_liability_profile_for/2]).

bound_status(Subject, Status) :-
    gdpr_compensation_and_liability_profile_for(Subject, Profile),
    gdpr_compensation_and_liability_status(Profile, Status).

final_subject(controller_liable, liable_for_damage).
final_subject(controller_exempt, exempt_from_liability).
final_subject(controller_not_involved, not_liable_for_damage).
final_subject(processor_liable_instructions, liable_for_damage).
final_subject(processor_no_breach, not_liable_for_damage).
final_subject(no_damage, right_not_established).
final_subject(no_infringement, right_not_established).
final_subject(no_causal_link, right_not_established).

test(every_final_subject_holds_with_its_status_bound) :-
    findall(Subject, (final_subject(Subject, Status), bound_status(Subject, Status)), Held),
    findall(Subject, final_subject(Subject, _), Wanted),
    Held == Wanted.
test(liable_holds_with_all_four_arguments_bound) :-
    gdpr_compensation_and_liability_profile_for(controller_liable, Profile),
    compensation_liability(Profile, liable_for_damage, [outside_fact(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))], [cite(eu_reg_2016_679_art_82_1), cite(eu_reg_2016_679_art_82_2), cite(eu_reg_2016_679_art_82_3)]).
test(the_statement_referral_holds_bound) :-
    bound_status(inside_statement_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on([damage_suffered - true, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true, not_in_any_way_responsible_for_the_event - absent])])).
test(the_missing_judgement_holds_bound) :-
    bound_status(outside_judgement_absent, indeterminate([damage_suffered])).
test(the_missing_limb_key_holds_bound) :-
    bound_status(processor_limb_key_absent, indeterminate([processor_acted_outside_or_contrary_to_lawful_instructions])).
test(the_missing_role_holds_bound) :-
    bound_status(undecided_role_named, indeterminate([party_role])).
test(the_unsure_referral_holds_bound) :-
    bound_status(inside_unsure, needs_legal_review(open_textured(damage_suffered, cite(eu_reg_2016_679_art_82_1)), [inputs_relied_on([damage_suffered - unsure, infringement_of_the_regulation_occurred - true, damage_resulted_from_the_infringement - true])])).
test(the_input_problems_hold_bound) :-
    bound_status(input_duplicate_key, input_problems([duplicate_key(damage_suffered)])).
test(an_empty_profile_has_no_problem) :-
    gdpr_compensation_and_liability_input_problems([], []).
test(an_unbound_profile_is_not_an_attribute_list) :-
    gdpr_compensation_and_liability_input_problems(_Profile, [wrong_type(profile)]).
test(a_partial_list_is_not_an_attribute_list) :-
    gdpr_compensation_and_liability_input_problems([attribute(party_role, controller)|_Rest], [wrong_type(profile)]).
test(an_atom_is_not_an_attribute_list) :-
    gdpr_compensation_and_liability_input_problems(profile, [wrong_type(profile)]).
test(a_stray_element_makes_the_whole_list_wrong) :-
    gdpr_compensation_and_liability_input_problems([attribute(colour, blue), party], [wrong_type(profile)]).
test(an_unbound_value_is_a_wrong_type) :-
    gdpr_compensation_and_liability_input_problems([attribute(party_role, _Value)], [wrong_type(party_role)]).
test(an_unbound_key_is_unknown_as_given) :-
    gdpr_compensation_and_liability_input_problems([attribute(Key, true)], [unknown_key(Named)]),
    Named == Key.
test(a_number_key_is_unknown) :-
    gdpr_compensation_and_liability_input_problems([attribute(42, true)], [unknown_key(42)]).
test(an_unsure_crisp_key_is_a_wrong_type) :-
    gdpr_compensation_and_liability_input_problems([attribute(processor_breached_obligations_directed_to_processors, unsure)], [wrong_type(processor_breached_obligations_directed_to_processors)]).
test(an_unsure_judgement_is_well_typed) :-
    gdpr_compensation_and_liability_input_problems([attribute(damage_suffered, unsure)], []).
test(a_bare_boolean_outside_fact_is_a_wrong_type) :-
    gdpr_compensation_and_liability_input_problems([attribute(not_in_any_way_responsible_for_the_event, true)], [wrong_type(not_in_any_way_responsible_for_the_event)]).
test(an_attestation_with_an_unbound_argument_is_a_wrong_type) :-
    gdpr_compensation_and_liability_input_problems([attribute(not_in_any_way_responsible_for_the_event, attested(true, attestation(_By, moment, reason, none)))], [wrong_type(not_in_any_way_responsible_for_the_event)]).
test(an_attestation_of_three_arguments_is_a_wrong_type) :-
    gdpr_compensation_and_liability_input_problems([attribute(not_in_any_way_responsible_for_the_event, attested(true, attestation(host, moment, reason)))], [wrong_type(not_in_any_way_responsible_for_the_event)]).
test(a_document_attestation_is_well_typed) :-
    gdpr_compensation_and_liability_input_problems([attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, document(upload, digest))))], []).
test(a_duplicate_with_different_values_is_named_once) :-
    gdpr_compensation_and_liability_input_problems([attribute(damage_suffered, true), attribute(damage_suffered, bogus)], [duplicate_key(damage_suffered)]).
test(problems_come_in_contract_order_then_unknown_keys) :-
    gdpr_compensation_and_liability_input_problems([attribute(colour, blue), attribute(damage_suffered, maybe), attribute(party_role, party), attribute(colour, red)], Problems),
    Problems == [wrong_type(party_role), wrong_type(damage_suffered), unknown_key(colour)].
test(a_profile_with_problems_gets_only_the_problems) :-
    compensation_liability([attribute(damage_suffered, false), attribute(colour, blue)], input_problems([unknown_key(colour)]), [], []).

test(no_final_subject_holds_with_another_status_bound, fail) :-
    final_subject(Subject, Status),
    gdpr_compensation_and_liability_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, Status),
    bound_status(Subject, Other).
test(the_missing_role_is_not_another_key, fail) :-
    bound_status(undecided_role_named, indeterminate([involved_in_the_processing])).
test(a_profile_with_problems_gets_no_final_answer, fail) :-
    compensation_liability([attribute(damage_suffered, false), attribute(colour, blue)], right_not_established, _, _).

cp_test_names([every_final_subject_holds_with_its_status_bound, liable_holds_with_all_four_arguments_bound, the_statement_referral_holds_bound, the_missing_judgement_holds_bound, the_missing_limb_key_holds_bound, the_missing_role_holds_bound, the_unsure_referral_holds_bound, the_input_problems_hold_bound, an_empty_profile_has_no_problem, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, an_atom_is_not_an_attribute_list, a_stray_element_makes_the_whole_list_wrong, an_unbound_value_is_a_wrong_type, an_unbound_key_is_unknown_as_given, a_number_key_is_unknown, an_unsure_crisp_key_is_a_wrong_type, an_unsure_judgement_is_well_typed, a_bare_boolean_outside_fact_is_a_wrong_type, an_attestation_with_an_unbound_argument_is_a_wrong_type, an_attestation_of_three_arguments_is_a_wrong_type, a_document_attestation_is_well_typed, a_duplicate_with_different_values_is_named_once, problems_come_in_contract_order_then_unknown_keys, a_profile_with_problems_gets_only_the_problems]).
cp_test_fail_names([no_final_subject_holds_with_another_status_bound, the_missing_role_is_not_another_key, a_profile_with_problems_gets_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
