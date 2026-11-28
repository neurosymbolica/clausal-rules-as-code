% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_interoperability_smart_contracts_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_interoperability_smart_contracts_data_act_interoperability_smart_contracts, [data_space_participant_requirements_status/3, smart_contract_essential_requirements_status/3, smart_contract_conformity_duties_status/3, data_act_interoperability_smart_contracts_status/2, data_act_interoperability_smart_contracts_status_values/1]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_kernel, [data_act_interoperability_smart_contracts_input_problems/2]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_fixtures, [data_act_interoperability_smart_contracts_profile_for/2]).

subject_result(QueryName, Subject, Result) :-
    data_act_interoperability_smart_contracts_profile_for(Subject, Profile),
    call(QueryName, Profile, Result, _Citations).

test(the_status_table_has_the_facade_atoms) :-
    data_act_interoperability_smart_contracts_status_values(StatusValues),
    StatusValues == [eligible, ineligible, not_applicable].
test(the_facade_baseline_is_eligible) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_status(Profile, eligible).
test(the_facade_near_miss_is_ineligible) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_not_safely_terminable, Profile),
    data_act_interoperability_smart_contracts_status(Profile, ineligible).
test(participant_meeting_every_point_is_met) :-
    subject_result(data_space_participant_requirements_status, participant_meets_all_points, essential_requirements_met).
test(participant_missing_interoperability_means_is_not_met) :-
    subject_result(data_space_participant_requirements_status, participant_misses_interoperability_means, essential_requirements_not_met).
test(participant_with_structures_not_public_is_not_met) :-
    subject_result(data_space_participant_requirements_status, participant_structures_not_public, essential_requirements_not_met).
test(participant_interoperability_presumed_is_met) :-
    subject_result(data_space_participant_requirements_status, participant_interoperability_presumed, essential_requirements_met).
test(participant_without_automation_tools_is_met) :-
    subject_result(data_space_participant_requirements_status, participant_without_automation_tools, essential_requirements_met).
test(participant_not_offering_data_is_not_applicable) :-
    subject_result(data_space_participant_requirements_status, participant_not_offering_data, not_applicable).
test(participant_data_space_unsure_is_referred) :-
    subject_result(data_space_participant_requirements_status, participant_data_space_unsure, needs_legal_review(open_textured(participant_in_data_space, cite(eu_reg_2023_2854_art_33_1)), _)).
test(smart_contract_meeting_every_point_is_met) :-
    subject_result(smart_contract_essential_requirements_status, smart_contract_meets_all_points, essential_requirements_met).
test(smart_contract_not_safely_terminable_is_not_met) :-
    subject_result(smart_contract_essential_requirements_status, smart_contract_not_safely_terminable, essential_requirements_not_met).
test(smart_contract_safe_termination_presumed_is_met) :-
    subject_result(smart_contract_essential_requirements_status, smart_contract_safe_termination_presumed, essential_requirements_met).
test(program_not_smart_contract_is_not_applicable) :-
    subject_result(smart_contract_essential_requirements_status, program_not_smart_contract, not_applicable).
test(smart_contract_not_used_for_data_is_not_applicable) :-
    subject_result(smart_contract_essential_requirements_status, smart_contract_not_used_for_data, not_applicable).
test(smart_contract_robustness_unsure_is_referred) :-
    subject_result(smart_contract_essential_requirements_status, smart_contract_robustness_unsure, needs_legal_review(open_textured(very_high_degree_of_robustness, cite(eu_reg_2023_2854_art_36_1_a)), _)).
test(smart_contract_archiving_unknown_is_indeterminate) :-
    subject_result(smart_contract_essential_requirements_status, smart_contract_archiving_unknown, indeterminate([archiving_of_transactional_data_logic_and_code_possible])).
test(conformity_assessed_and_declared_is_met) :-
    subject_result(smart_contract_conformity_duties_status, smart_contract_meets_all_points, conformity_duties_met).
test(conformity_without_declaration_is_not_met) :-
    subject_result(smart_contract_conformity_duties_status, conformity_no_declaration, conformity_duties_not_met).
test(conformity_without_assessment_is_not_met) :-
    subject_result(smart_contract_conformity_duties_status, conformity_no_assessment, conformity_duties_not_met).
test(conformity_declared_despite_unmet_is_not_met) :-
    subject_result(smart_contract_conformity_duties_status, conformity_declared_despite_unmet, conformity_duties_not_met).
test(conformity_assessed_unmet_undeclared_is_met) :-
    subject_result(smart_contract_conformity_duties_status, conformity_assessed_unmet_undeclared, conformity_duties_met).
test(conformity_without_responsible_person_is_not_applicable) :-
    subject_result(smart_contract_conformity_duties_status, conformity_no_responsible_person, not_applicable).
test(a_single_key_is_not_a_problem) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, true)], Problems),
    Problems == [].
test(the_same_key_twice_is_a_duplicate) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, true), attribute(program_is_smart_contract, true)], Problems),
    Problems == [duplicate_key(program_is_smart_contract)].

test(the_facade_near_miss_is_not_eligible, fail) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_not_safely_terminable, Profile),
    data_act_interoperability_smart_contracts_status(Profile, eligible).
test(participant_missing_interoperability_means_is_not_met_as_met, fail) :-
    subject_result(data_space_participant_requirements_status, participant_misses_interoperability_means, essential_requirements_met).
test(participant_with_structures_not_public_is_not_met_as_met, fail) :-
    subject_result(data_space_participant_requirements_status, participant_structures_not_public, essential_requirements_met).
test(participant_interoperability_presumed_is_not_unmet, fail) :-
    subject_result(data_space_participant_requirements_status, participant_interoperability_presumed, essential_requirements_not_met).
test(participant_offering_data_is_not_not_applicable, fail) :-
    subject_result(data_space_participant_requirements_status, participant_meets_all_points, not_applicable).
test(participant_in_data_space_true_is_not_referred, fail) :-
    subject_result(data_space_participant_requirements_status, participant_meets_all_points, needs_legal_review(_, _)).
test(smart_contract_not_safely_terminable_is_not_met_as_met, fail) :-
    subject_result(smart_contract_essential_requirements_status, smart_contract_not_safely_terminable, essential_requirements_met).
test(smart_contract_safe_termination_presumed_is_not_unmet, fail) :-
    subject_result(smart_contract_essential_requirements_status, smart_contract_safe_termination_presumed, essential_requirements_not_met).
test(smart_contract_in_scope_is_not_not_applicable, fail) :-
    subject_result(smart_contract_essential_requirements_status, smart_contract_meets_all_points, not_applicable).
test(smart_contract_robustness_unsure_is_not_settled, fail) :-
    subject_result(smart_contract_essential_requirements_status, smart_contract_robustness_unsure, essential_requirements_met).
test(smart_contract_archiving_unknown_does_not_name_the_presumption, fail) :-
    subject_result(smart_contract_essential_requirements_status, smart_contract_archiving_unknown, indeterminate([data_archiving_presumed_in_conformity])).
test(conformity_without_declaration_is_not_met_as_met, fail) :-
    subject_result(smart_contract_conformity_duties_status, conformity_no_declaration, conformity_duties_met).
test(conformity_without_assessment_is_not_met_as_met, fail) :-
    subject_result(smart_contract_conformity_duties_status, conformity_no_assessment, conformity_duties_met).
test(conformity_declared_despite_unmet_is_not_met_as_met, fail) :-
    subject_result(smart_contract_conformity_duties_status, conformity_declared_despite_unmet, conformity_duties_met).
test(conformity_assessed_unmet_undeclared_is_not_unmet, fail) :-
    subject_result(smart_contract_conformity_duties_status, conformity_assessed_unmet_undeclared, conformity_duties_not_met).
test(conformity_with_responsible_person_is_not_not_applicable, fail) :-
    subject_result(smart_contract_conformity_duties_status, smart_contract_meets_all_points, not_applicable).
test(a_duplicate_key_gets_no_final_answer, fail) :-
    smart_contract_essential_requirements_status([attribute(program_is_smart_contract, false), attribute(program_is_smart_contract, false)], not_applicable, _).

cp_test_names([the_status_table_has_the_facade_atoms, the_facade_baseline_is_eligible, the_facade_near_miss_is_ineligible, participant_meeting_every_point_is_met, participant_missing_interoperability_means_is_not_met, participant_with_structures_not_public_is_not_met, participant_interoperability_presumed_is_met, participant_without_automation_tools_is_met, participant_not_offering_data_is_not_applicable, participant_data_space_unsure_is_referred, smart_contract_meeting_every_point_is_met, smart_contract_not_safely_terminable_is_not_met, smart_contract_safe_termination_presumed_is_met, program_not_smart_contract_is_not_applicable, smart_contract_not_used_for_data_is_not_applicable, smart_contract_robustness_unsure_is_referred, smart_contract_archiving_unknown_is_indeterminate, conformity_assessed_and_declared_is_met, conformity_without_declaration_is_not_met, conformity_without_assessment_is_not_met, conformity_declared_despite_unmet_is_not_met, conformity_assessed_unmet_undeclared_is_met, conformity_without_responsible_person_is_not_applicable, a_single_key_is_not_a_problem, the_same_key_twice_is_a_duplicate]).
cp_test_fail_names([the_facade_near_miss_is_not_eligible, participant_missing_interoperability_means_is_not_met_as_met, participant_with_structures_not_public_is_not_met_as_met, participant_interoperability_presumed_is_not_unmet, participant_offering_data_is_not_not_applicable, participant_in_data_space_true_is_not_referred, smart_contract_not_safely_terminable_is_not_met_as_met, smart_contract_safe_termination_presumed_is_not_unmet, smart_contract_in_scope_is_not_not_applicable, smart_contract_robustness_unsure_is_not_settled, smart_contract_archiving_unknown_does_not_name_the_presumption, conformity_without_declaration_is_not_met_as_met, conformity_without_assessment_is_not_met_as_met, conformity_declared_despite_unmet_is_not_met_as_met, conformity_assessed_unmet_undeclared_is_not_unmet, conformity_with_responsible_person_is_not_not_applicable, a_duplicate_key_gets_no_final_answer]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
