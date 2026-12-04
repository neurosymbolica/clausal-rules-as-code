% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_compensation_and_liability_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_gdpr_compensation_and_liability, [compensation_liability/4, gdpr_compensation_and_liability_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_compensation_and_liability_fixtures, [gdpr_compensation_and_liability_profile_for/2]).

subject_result(Subject, Result) :-
    gdpr_compensation_and_liability_profile_for(Subject, Profile),
    compensation_liability(Profile, Result, _Basis, _Citations).

test(the_status_table_has_a_near_miss_atom) :-
    gdpr_compensation_and_liability_status_values(StatusValues),
    StatusValues = [_, _|_].
test(liable_positive) :-
    subject_result(controller_liable, liable_for_damage).
test(liable_near_miss_is_exempt) :-
    subject_result(controller_exempt, exempt_from_liability).
test(controller_outside_positive) :-
    subject_result(controller_not_involved, not_liable_for_damage).
test(processor_inside_positive) :-
    subject_result(processor_liable_instructions, liable_for_damage).
test(processor_no_breach_positive) :-
    subject_result(processor_no_breach, not_liable_for_damage).
test(no_damage_positive) :-
    subject_result(no_damage, right_not_established).
test(no_infringement_positive) :-
    subject_result(no_infringement, right_not_established).
test(no_causal_link_positive) :-
    subject_result(no_causal_link, right_not_established).
test(a_false_judgement_beats_an_outside_caller) :-
    compensation_liability([attribute(party_role, controller), attribute(involved_in_the_processing, false), attribute(damage_resulted_from_the_infringement, false)], right_not_established, [], [cite(eu_reg_2016_679_art_82_1)]).
test(inside_statement_absent_positive) :-
    subject_result(inside_statement_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), _Context)).
test(an_absent_judgement_is_left_out_of_the_pairs) :-
    compensation_liability([attribute(party_role, processor), attribute(processor_breached_obligations_directed_to_processors, true), attribute(infringement_of_the_regulation_occurred, unsure)], Result, [], []),
    Result == needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), [resolution(cite(non_responsibility_statement), not_attempted), inputs_relied_on([infringement_of_the_regulation_occurred - unsure, not_in_any_way_responsible_for_the_event - absent])]).
test(undecided_statement_absent_positive) :-
    subject_result(undecided_role_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_82_3), cite(non_responsibility_statement)), _Context)).
test(undecided_statement_present_names_the_role) :-
    subject_result(undecided_role_named, indeterminate([party_role])).
test(an_outside_caller_without_the_statement_is_answered) :-
    compensation_liability([attribute(involved_in_the_processing, false), attribute(processor_breached_obligations_directed_to_processors, false), attribute(processor_acted_outside_or_contrary_to_lawful_instructions, false), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true)], not_liable_for_damage, [], [cite(eu_reg_2016_679_art_82_2)]).
test(outside_judgement_absent_positive) :-
    subject_result(outside_judgement_absent, indeterminate([damage_suffered])).
test(processor_limb_key_absent_positive) :-
    subject_result(processor_limb_key_absent, indeterminate([processor_acted_outside_or_contrary_to_lawful_instructions])).
test(a_role_inside_under_both_roles_is_not_asked_for_its_role) :-
    compensation_liability([attribute(involved_in_the_processing, true), attribute(processor_breached_obligations_directed_to_processors, true), attribute(damage_suffered, true), attribute(infringement_of_the_regulation_occurred, true), attribute(damage_resulted_from_the_infringement, true), attribute(not_in_any_way_responsible_for_the_event, attested(false, attestation(host, moment, reason, none)))], liable_for_damage, _Basis, _Citations).
test(outside_unsure_positive) :-
    subject_result(outside_unsure, needs_legal_review(open_textured(infringement_of_the_regulation_occurred, cite(eu_reg_2016_679_art_82_1)), _Context)).
test(inside_unsure_positive) :-
    subject_result(inside_unsure, needs_legal_review(open_textured(damage_suffered, cite(eu_reg_2016_679_art_82_1)), _Context)).
test(unknown_key_positive) :-
    subject_result(input_unknown_key, input_problems([unknown_key(colour)])).
test(unknown_key_neighbour_is_referred) :-
    compensation_liability([attribute(party_role, controller), attribute(involved_in_the_processing, true)], needs_legal_review(cross_reference_unresolved(_, _), _), [], []).
test(duplicate_key_positive) :-
    subject_result(input_duplicate_key, input_problems([duplicate_key(damage_suffered)])).
test(wrong_type_positive) :-
    subject_result(input_wrong_type_crisp, input_problems([wrong_type(involved_in_the_processing)])).
test(not_attribute_list_positive) :-
    subject_result(input_not_attribute_list, input_problems([wrong_type(profile)])).

test(liable_near_miss_is_not_liable, fail) :-
    subject_result(controller_exempt, liable_for_damage).
test(exempt_near_miss_is_not_exempt, fail) :-
    subject_result(controller_liable, exempt_from_liability).
test(controller_involved_is_not_outside, fail) :-
    subject_result(controller_liable, not_liable_for_damage).
test(controller_not_involved_is_not_liable, fail) :-
    subject_result(controller_not_involved, liable_for_damage).
test(processor_no_breach_is_not_liable, fail) :-
    subject_result(processor_no_breach, liable_for_damage).
test(processor_breach_is_not_outside, fail) :-
    subject_result(processor_liable_instructions, not_liable_for_damage).
test(three_true_judgements_establish_the_right, fail) :-
    subject_result(controller_liable, right_not_established).
test(a_false_judgement_beats_an_absent_statement, fail) :-
    compensation_liability([attribute(party_role, controller), attribute(involved_in_the_processing, true), attribute(damage_suffered, false)], needs_legal_review(_, _), _, _).
test(a_present_statement_is_not_referred, fail) :-
    subject_result(controller_liable, needs_legal_review(cross_reference_unresolved(_, _), _)).
test(undecided_statement_present_is_not_referred, fail) :-
    subject_result(undecided_role_named, needs_legal_review(_, _)).
test(an_outside_caller_without_the_statement_is_not_referred, fail) :-
    subject_result(outside_unsure, needs_legal_review(cross_reference_unresolved(_, _), _)).
test(outside_judgements_present_are_not_indeterminate, fail) :-
    subject_result(controller_not_involved, indeterminate(_)).
test(processor_limb_keys_present_are_not_indeterminate, fail) :-
    subject_result(processor_no_breach, indeterminate(_)).
test(outside_all_true_is_not_referred, fail) :-
    subject_result(processor_no_breach, needs_legal_review(_, _)).
test(inside_unsure_is_not_liable, fail) :-
    subject_result(inside_unsure, liable_for_damage).
test(inside_all_true_is_not_referred, fail) :-
    subject_result(controller_liable, needs_legal_review(_, _)).
test(unknown_key_neighbour_has_no_problem, fail) :-
    compensation_liability([attribute(party_role, controller), attribute(involved_in_the_processing, true)], input_problems(_), _, _).
test(duplicate_key_neighbour_has_no_problem, fail) :-
    compensation_liability([attribute(party_role, controller), attribute(damage_suffered, true)], input_problems(_), _, _).
test(wrong_type_neighbour_has_no_problem, fail) :-
    compensation_liability([attribute(party_role, controller), attribute(involved_in_the_processing, true)], input_problems(_), _, _).
test(attribute_list_neighbour_has_no_problem, fail) :-
    compensation_liability([attribute(party_role, controller)], input_problems(_), _, _).

cp_test_names([the_status_table_has_a_near_miss_atom, liable_positive, liable_near_miss_is_exempt, controller_outside_positive, processor_inside_positive, processor_no_breach_positive, no_damage_positive, no_infringement_positive, no_causal_link_positive, a_false_judgement_beats_an_outside_caller, inside_statement_absent_positive, an_absent_judgement_is_left_out_of_the_pairs, undecided_statement_absent_positive, undecided_statement_present_names_the_role, an_outside_caller_without_the_statement_is_answered, outside_judgement_absent_positive, processor_limb_key_absent_positive, a_role_inside_under_both_roles_is_not_asked_for_its_role, outside_unsure_positive, inside_unsure_positive, unknown_key_positive, unknown_key_neighbour_is_referred, duplicate_key_positive, wrong_type_positive, not_attribute_list_positive]).
cp_test_fail_names([liable_near_miss_is_not_liable, exempt_near_miss_is_not_exempt, controller_involved_is_not_outside, controller_not_involved_is_not_liable, processor_no_breach_is_not_liable, processor_breach_is_not_outside, three_true_judgements_establish_the_right, a_false_judgement_beats_an_absent_statement, a_present_statement_is_not_referred, undecided_statement_present_is_not_referred, an_outside_caller_without_the_statement_is_not_referred, outside_judgements_present_are_not_indeterminate, processor_limb_keys_present_are_not_indeterminate, outside_all_true_is_not_referred, inside_unsure_is_not_liable, inside_all_true_is_not_referred, unknown_key_neighbour_has_no_problem, duplicate_key_neighbour_has_no_problem, wrong_type_neighbour_has_no_problem, attribute_list_neighbour_has_no_problem]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
