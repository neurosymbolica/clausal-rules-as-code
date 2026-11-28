% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_interoperability_smart_contracts_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_interoperability_smart_contracts_queries, [data_act_interoperability_smart_contracts_profile_keys/1, data_act_interoperability_smart_contracts_what_if/4]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_kernel, [data_act_interoperability_smart_contracts_input_problems/2]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_fixtures, [data_act_interoperability_smart_contracts_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    data_act_interoperability_smart_contracts_profile_keys(ProfileKeys),
    ProfileKeys == [participant_in_data_space, participant_offers_data_or_data_services_to_other_participants, dataset_sufficiently_described, dataset_description_presumed_in_conformity, data_structures_description_publicly_available, data_structures_description_consistent, data_structures_description_presumed_in_conformity, access_means_sufficiently_described, access_means_description_presumed_in_conformity, participant_uses_automated_agreement_execution_tools, automated_execution_interoperability_means_provided, automated_execution_interoperability_presumed_in_conformity, program_is_smart_contract, smart_contract_used_to_execute_agreement_to_make_data_available, responsible_person_identified, conformity_assessment_performed, access_control_mechanisms_designed, very_high_degree_of_robustness, robustness_and_access_control_presumed_in_conformity, termination_mechanism_exists, internal_reset_stop_or_interrupt_functions_included, termination_and_interruption_safe, safe_termination_presumed_in_conformity, archiving_of_transactional_data_logic_and_code_possible, data_archiving_presumed_in_conformity, access_control_rigorous_at_governance_and_contract_layers, rigorous_access_control_presumed_in_conformity, consistent_with_data_sharing_agreement_terms, consistency_presumed_in_conformity, eu_declaration_of_conformity_issued].
test(there_are_thirty_profile_keys) :-
    data_act_interoperability_smart_contracts_profile_keys(ProfileKeys),
    length(ProfileKeys, 30).
test(the_re_exported_input_check_answers) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(colour, red)], Problems),
    Problems == [unknown_key(colour)].
test(what_if_an_unsafe_termination_makes_the_contract_ineligible) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_what_if(Profile, termination_and_interruption_safe, false, NewStatus),
    NewStatus == ineligible.
test(what_if_a_presumption_repairs_the_failed_point) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_not_safely_terminable, Profile),
    data_act_interoperability_smart_contracts_what_if(Profile, safe_termination_presumed_in_conformity, true, NewStatus),
    NewStatus == eligible.
test(what_if_the_program_is_no_smart_contract) :-
    data_act_interoperability_smart_contracts_profile_for(participant_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_what_if(Profile, program_is_smart_contract, false, NewStatus),
    NewStatus == not_applicable.
test(what_if_an_unsure_judgement_is_referred) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_what_if(Profile, consistent_with_data_sharing_agreement_terms, unsure, NewStatus),
    NewStatus = needs_legal_review(open_textured(consistent_with_data_sharing_agreement_terms, cite(eu_reg_2023_2854_art_36_1_e)), _).
test(what_if_a_value_outside_its_type_is_an_input_problem) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_what_if(Profile, termination_mechanism_exists, unsure, NewStatus),
    NewStatus == input_problems([wrong_type(termination_mechanism_exists)]).
test(what_if_a_badly_formed_profile_keeps_its_own_status) :-
    data_act_interoperability_smart_contracts_what_if(not_a_list, program_is_smart_contract, true, NewStatus),
    NewStatus == input_problems([wrong_type(profile)]).
test(what_if_gives_exactly_one_answer) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_archiving_unknown, Profile),
    findall(NewStatus, data_act_interoperability_smart_contracts_what_if(Profile, data_archiving_presumed_in_conformity, true, NewStatus), Statuses),
    Statuses == [eligible].
test(what_if_the_unchanged_value_keeps_the_status) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_what_if(Profile, termination_and_interruption_safe, true, NewStatus),
    NewStatus == eligible.

test(what_if_unsafe_termination_is_not_eligible, fail) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_what_if(Profile, termination_and_interruption_safe, false, eligible).

cp_test_names([profile_keys_are_the_contract_keys, there_are_thirty_profile_keys, the_re_exported_input_check_answers, what_if_an_unsafe_termination_makes_the_contract_ineligible, what_if_a_presumption_repairs_the_failed_point, what_if_the_program_is_no_smart_contract, what_if_an_unsure_judgement_is_referred, what_if_a_value_outside_its_type_is_an_input_problem, what_if_a_badly_formed_profile_keeps_its_own_status, what_if_gives_exactly_one_answer, what_if_the_unchanged_value_keeps_the_status]).
cp_test_fail_names([what_if_unsafe_termination_is_not_eligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
