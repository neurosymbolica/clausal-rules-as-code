% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_interoperability_smart_contracts_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_interoperability_smart_contracts_data_act_interoperability_smart_contracts, [data_space_participant_requirements_status/3, smart_contract_essential_requirements_status/3, smart_contract_conformity_duties_status/3, data_act_interoperability_smart_contracts_status/2, data_act_interoperability_smart_contracts_status_values/1]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_kernel, [data_act_interoperability_smart_contracts_input_problems/2]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_fixtures, [data_act_interoperability_smart_contracts_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_status(Profile, eligible).
test(participant_met_with_result_and_citations_bound) :-
    data_act_interoperability_smart_contracts_profile_for(participant_meets_all_points, Profile),
    data_space_participant_requirements_status(Profile, essential_requirements_met, [cite(eu_reg_2023_2854_art_33_1), cite(eu_reg_2023_2854_art_33_1_a), cite(eu_reg_2023_2854_art_33_1_b), cite(eu_reg_2023_2854_art_33_1_c), cite(eu_reg_2023_2854_art_33_1_d), cite(eu_reg_2023_2854_art_33_3), cite(eu_reg_2023_2854_art_33_8)]).
test(participant_not_offering_with_result_and_citations_bound) :-
    data_act_interoperability_smart_contracts_profile_for(participant_not_offering_data, Profile),
    data_space_participant_requirements_status(Profile, not_applicable, [cite(eu_reg_2023_2854_art_33_1)]).
test(smart_contract_out_of_scope_with_result_and_citations_bound) :-
    data_act_interoperability_smart_contracts_profile_for(program_not_smart_contract, Profile),
    smart_contract_essential_requirements_status(Profile, not_applicable, [cite(eu_reg_2023_2854_art_2_39), cite(eu_reg_2023_2854_art_36_1)]).
test(conformity_met_with_result_and_citations_bound) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    smart_contract_conformity_duties_status(Profile, conformity_duties_met, [cite(eu_reg_2023_2854_art_36_2), cite(eu_reg_2023_2854_art_36_3)]).
test(conformity_no_responsible_person_bound) :-
    data_act_interoperability_smart_contracts_profile_for(conformity_no_responsible_person, Profile),
    smart_contract_conformity_duties_status(Profile, not_applicable, [cite(eu_reg_2023_2854_art_2_39), cite(eu_reg_2023_2854_art_36_1), cite(eu_reg_2023_2854_art_36_2)]).
test(a_well_formed_profile_has_no_problem) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_input_problems(Profile, Problems),
    Problems == [].
test(an_empty_profile_has_no_problem) :-
    data_act_interoperability_smart_contracts_input_problems([], Problems),
    Problems == [].
test(an_atom_is_not_an_attribute_list) :-
    data_act_interoperability_smart_contracts_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_profile_is_not_an_attribute_list) :-
    data_act_interoperability_smart_contracts_input_problems(_Unbound, Problems),
    Problems == [wrong_type(profile)].
test(a_partial_list_is_not_an_attribute_list) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, true)|_Tail], Problems),
    Problems == [wrong_type(profile)].
test(a_stray_element_makes_the_whole_profile_wrong) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(colour, red), stray], Problems),
    Problems == [wrong_type(profile)].
test(an_unbound_element_makes_the_whole_profile_wrong) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, true), _Element], Problems),
    Problems == [wrong_type(profile)].
test(a_duplicate_key_is_named_once_and_never_also_wrong_type) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(participant_in_data_space, true), attribute(participant_in_data_space, maybe)], Problems),
    Problems == [duplicate_key(participant_in_data_space)].
test(a_duplicate_key_with_equal_values_is_named) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(eu_declaration_of_conformity_issued, true), attribute(eu_declaration_of_conformity_issued, true)], Problems),
    Problems == [duplicate_key(eu_declaration_of_conformity_issued)].
test(unsure_is_outside_a_boolean) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(responsible_person_identified, unsure)], Problems),
    Problems == [wrong_type(responsible_person_identified)].
test(unsure_is_inside_a_judgement) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, unsure)], Problems),
    Problems == [].
test(an_attested_value_is_wrong_type) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, attested(true))], Problems),
    Problems == [wrong_type(program_is_smart_contract)].
test(an_unbound_value_is_wrong_type) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, _Unbound)], Problems),
    Problems == [wrong_type(program_is_smart_contract)].
test(an_unknown_key_is_named_once_however_often_it_repeats) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(colour, red), attribute(colour, blue)], Problems),
    Problems == [unknown_key(colour)].
test(a_number_key_is_an_unknown_key_as_given) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(7, true)], Problems),
    Problems == [unknown_key(7)].
test(an_unbound_key_is_reported_as_that_same_variable) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(UnboundKey, true)], Problems),
    Problems = [unknown_key(ReportedKey)],
    ReportedKey == UnboundKey.
test(problems_come_in_contract_order_then_unknown_keys) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(colour, red), attribute(responsible_person_identified, unsure), attribute(participant_in_data_space, maybe)], Problems),
    Problems == [wrong_type(participant_in_data_space), wrong_type(responsible_person_identified), unknown_key(colour)].
test(the_input_check_gives_exactly_one_solution) :-
    findall(Problems, data_act_interoperability_smart_contracts_input_problems([attribute(colour, red)|_Tail], Problems), Answers),
    length(Answers, 1).
test(input_problems_come_before_a_settled_answer) :-
    data_act_interoperability_smart_contracts_profile_for(participant_not_offering_data, Profile),
    data_space_participant_requirements_status([attribute(colour, red)|Profile], Result, Citations),
    Result == input_problems([unknown_key(colour)]),
    Citations == [].
test(every_query_refuses_a_non_list) :-
    smart_contract_essential_requirements_status(not_a_list, EssentialResult, EssentialCitations),
    smart_contract_conformity_duties_status(not_a_list, ConformityResult, ConformityCitations),
    EssentialResult == input_problems([wrong_type(profile)]),
    ConformityResult == input_problems([wrong_type(profile)]),
    EssentialCitations == [],
    ConformityCitations == [].
test(a_key_of_another_query_is_not_a_problem) :-
    data_act_interoperability_smart_contracts_profile_for(participant_not_offering_data, Profile),
    smart_contract_essential_requirements_status([attribute(program_is_smart_contract, false)|Profile], Result, _),
    Result == not_applicable.

test(every_other_bound_status_is_rejected, fail) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, eligible),
    data_act_interoperability_smart_contracts_status(Profile, Other).
test(participant_not_offering_rejects_a_wrong_citation, fail) :-
    data_act_interoperability_smart_contracts_profile_for(participant_not_offering_data, Profile),
    data_space_participant_requirements_status(Profile, not_applicable, [cite(eu_reg_2023_2854_art_33_3)]).
test(conformity_met_rejects_a_bound_not_met, fail) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    smart_contract_conformity_duties_status(Profile, conformity_duties_not_met, _).

cp_test_names([status_holds_with_the_verdict_bound, participant_met_with_result_and_citations_bound, participant_not_offering_with_result_and_citations_bound, smart_contract_out_of_scope_with_result_and_citations_bound, conformity_met_with_result_and_citations_bound, conformity_no_responsible_person_bound, a_well_formed_profile_has_no_problem, an_empty_profile_has_no_problem, an_atom_is_not_an_attribute_list, an_unbound_profile_is_not_an_attribute_list, a_partial_list_is_not_an_attribute_list, a_stray_element_makes_the_whole_profile_wrong, an_unbound_element_makes_the_whole_profile_wrong, a_duplicate_key_is_named_once_and_never_also_wrong_type, a_duplicate_key_with_equal_values_is_named, unsure_is_outside_a_boolean, unsure_is_inside_a_judgement, an_attested_value_is_wrong_type, an_unbound_value_is_wrong_type, an_unknown_key_is_named_once_however_often_it_repeats, a_number_key_is_an_unknown_key_as_given, an_unbound_key_is_reported_as_that_same_variable, problems_come_in_contract_order_then_unknown_keys, the_input_check_gives_exactly_one_solution, input_problems_come_before_a_settled_answer, every_query_refuses_a_non_list, a_key_of_another_query_is_not_a_problem]).
cp_test_fail_names([every_other_bound_status_is_rejected, participant_not_offering_rejects_a_wrong_citation, conformity_met_rejects_a_bound_not_met]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
