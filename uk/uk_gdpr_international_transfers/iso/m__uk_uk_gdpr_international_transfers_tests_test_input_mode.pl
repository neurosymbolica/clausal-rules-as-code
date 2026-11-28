% SPDX-License-Identifier: EUPL-1.2
:- module(m__uk_uk_gdpr_international_transfers_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__uk_uk_gdpr_international_transfers_kernel, [uk_gdpr_international_transfers_input_problems/2]).
:- use_module(m__uk_uk_gdpr_international_transfers_uk_gdpr_international_transfers, [uk_appropriate_safeguards/3, uk_transfer_condition/3, uk_transfer_permitted/3, uk_approval_regulations_power/3, uk_gdpr_international_transfers_status/2, uk_gdpr_international_transfers_status_values/1]).
:- use_module(m__uk_uk_gdpr_international_transfers_fixtures, [uk_gdpr_international_transfers_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    uk_gdpr_international_transfers_profile_for(todo_baseline_subject, Profile),
    findall(Status, uk_gdpr_international_transfers_status(Profile, Status), [BaselineStatus]),
    uk_gdpr_international_transfers_status(Profile, BaselineStatus).
test(approval_route_permitted_when_bound) :-
    uk_gdpr_international_transfers_profile_for(approved_and_compliant, Profile),
    uk_gdpr_international_transfers_status(Profile, transfer_permitted).
test(contractual_clauses_subject_when_bound) :-
    uk_appropriate_safeguards([attribute(safeguard_mechanism, authorised_contractual_clauses), attribute(controller_or_processor_considers_test_met, true)], subject_to_appropriate_safeguards, Citations),
    member(cite(uk_gdpr_art_46_3_a), Citations).
test(derogation_condition_with_citations_bound) :-
    uk_gdpr_international_transfers_profile_for(derogation_route, Profile),
    uk_transfer_condition(Profile, condition_met_by_derogation, [cite(uk_gdpr_art_44a_2), cite(uk_gdpr_art_44a_2_c), cite(uk_gdpr_art_44a_3)]).
test(power_refused_when_bound) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, false)], approval_regulations_may_not_be_made, Citations),
    member(cite(uk_gdpr_art_45a_2), Citations).
test(empty_profile_has_no_problem) :-
    uk_gdpr_international_transfers_input_problems([], []).
test(unbound_profile_is_not_an_attribute_list) :-
    uk_gdpr_international_transfers_input_problems(_Profile, Problems),
    Problems == [wrong_type(profile)].
test(partial_list_is_not_an_attribute_list) :-
    uk_gdpr_international_transfers_input_problems([attribute(safeguard_mechanism, no_safeguards)|_Rest], Problems),
    Problems == [wrong_type(profile)].
test(non_attribute_element_is_not_an_attribute_list) :-
    uk_gdpr_international_transfers_input_problems([attribute(safeguard_mechanism, no_safeguards), colour], [wrong_type(profile)]).
test(unbound_element_is_not_an_attribute_list) :-
    uk_gdpr_international_transfers_input_problems([_Element], Problems),
    Problems == [wrong_type(profile)].
test(an_atom_is_not_an_attribute_list) :-
    uk_gdpr_international_transfers_input_problems(profile, [wrong_type(profile)]).
test(unbound_key_is_unknown_as_given) :-
    uk_gdpr_international_transfers_input_problems([attribute(Key, true)], Problems),
    Problems == [unknown_key(Key)].
test(two_distinct_unbound_keys_are_two_keys) :-
    uk_gdpr_international_transfers_input_problems([attribute(FirstKey, true), attribute(SecondKey, false)], Problems),
    Problems == [unknown_key(FirstKey), unknown_key(SecondKey)].
test(the_same_unbound_key_twice_is_one_key) :-
    uk_gdpr_international_transfers_input_problems([attribute(Key, true), attribute(Key, false)], Problems),
    Problems == [unknown_key(Key)].
test(number_key_is_unknown) :-
    uk_gdpr_international_transfers_input_problems([attribute(42, true)], [unknown_key(42)]).
test(repeated_unknown_key_is_named_once) :-
    uk_gdpr_international_transfers_input_problems([attribute(colour, blue), attribute(colour, red)], [unknown_key(colour)]).
test(unbound_value_of_a_contract_key_is_wrong_type) :-
    uk_gdpr_international_transfers_input_problems([attribute(safeguard_mechanism, _Value)], [wrong_type(safeguard_mechanism)]).
test(unsure_is_wrong_for_a_crisp_key) :-
    uk_gdpr_international_transfers_input_problems([attribute(transfer_approved_by_regulations_in_force, unsure)], [wrong_type(transfer_approved_by_regulations_in_force)]).
test(unsure_is_right_for_a_judgement_key) :-
    uk_gdpr_international_transfers_input_problems([attribute(transfer_complies_with_other_provisions, unsure)], []).
test(unlisted_enumeration_atom_is_wrong_type) :-
    uk_gdpr_international_transfers_input_problems([attribute(commission_clauses_document_status, withdrawn)], [wrong_type(commission_clauses_document_status)]).
test(duplicate_key_is_never_also_wrong_type) :-
    uk_gdpr_international_transfers_input_problems([attribute(derogation_for_specific_situation_relied_on, maybe), attribute(derogation_for_specific_situation_relied_on, true)], [duplicate_key(derogation_for_specific_situation_relied_on)]).
test(problems_come_in_contract_order_then_unknown_keys) :-
    uk_gdpr_international_transfers_input_problems([attribute(colour, blue), attribute(secretary_of_state_considers_test_met, maybe), attribute(transfer_approved_by_regulations_in_force, yes)], [wrong_type(transfer_approved_by_regulations_in_force), wrong_type(secretary_of_state_considers_test_met), unknown_key(colour)]).
test(input_check_has_one_answer_for_an_unbound_profile) :-
    findall(Problems, uk_gdpr_international_transfers_input_problems(_Profile, Problems), Answers),
    length(Answers, 1).
test(every_query_refuses_a_bad_profile) :-
    uk_appropriate_safeguards([attribute(colour, blue)], input_problems([unknown_key(colour)]), []),
    uk_transfer_condition([attribute(colour, blue)], input_problems([unknown_key(colour)]), []),
    uk_transfer_permitted([attribute(colour, blue)], input_problems([unknown_key(colour)]), []),
    uk_approval_regulations_power([attribute(colour, blue)], input_problems([unknown_key(colour)]), []).
test(unread_key_with_a_bad_value_still_refuses) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, true), attribute(safeguard_mechanism, contract)], input_problems([wrong_type(safeguard_mechanism)]), []).

test(every_other_bound_status_is_rejected, fail) :-
    uk_gdpr_international_transfers_profile_for(todo_baseline_subject, Profile),
    findall(Status, uk_gdpr_international_transfers_status(Profile, Status), [BaselineStatus]),
    uk_gdpr_international_transfers_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    uk_gdpr_international_transfers_status(Profile, Other).
test(approval_route_not_refused_when_bound, fail) :-
    uk_gdpr_international_transfers_profile_for(approved_and_compliant, Profile),
    uk_gdpr_international_transfers_status(Profile, transfer_not_permitted).
test(power_refusal_does_not_cite_the_power_itself, fail) :-
    uk_approval_regulations_power([attribute(secretary_of_state_considers_test_met, false)], approval_regulations_may_not_be_made, Citations),
    member(cite(uk_gdpr_art_45a_1), Citations).

cp_test_names([status_holds_with_the_verdict_bound, approval_route_permitted_when_bound, contractual_clauses_subject_when_bound, derogation_condition_with_citations_bound, power_refused_when_bound, empty_profile_has_no_problem, unbound_profile_is_not_an_attribute_list, partial_list_is_not_an_attribute_list, non_attribute_element_is_not_an_attribute_list, unbound_element_is_not_an_attribute_list, an_atom_is_not_an_attribute_list, unbound_key_is_unknown_as_given, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, number_key_is_unknown, repeated_unknown_key_is_named_once, unbound_value_of_a_contract_key_is_wrong_type, unsure_is_wrong_for_a_crisp_key, unsure_is_right_for_a_judgement_key, unlisted_enumeration_atom_is_wrong_type, duplicate_key_is_never_also_wrong_type, problems_come_in_contract_order_then_unknown_keys, input_check_has_one_answer_for_an_unbound_profile, every_query_refuses_a_bad_profile, unread_key_with_a_bad_value_still_refuses]).
cp_test_fail_names([every_other_bound_status_is_rejected, approval_route_not_refused_when_bound, power_refusal_does_not_cite_the_power_itself]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
