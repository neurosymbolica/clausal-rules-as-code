% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_interoperability_smart_contracts_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_interoperability_smart_contracts_kernel, [data_act_interoperability_smart_contracts_input_problems/2]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_citations, [citation/2, implements/1]).

test(the_smart_contract_lead_line_citation_is_recorded) :-
    citation(eu_reg_2023_2854_art_36_1, _Record).
test(the_data_space_lead_line_citation_is_recorded) :-
    citation(eu_reg_2023_2854_art_33_1, _Record).
test(the_smart_contract_definition_citation_is_recorded) :-
    citation(eu_reg_2023_2854_art_2_39, Record),
    Record = [label - _Label, ref - _Reference, verbatim - _Verbatim].
test(the_conformity_declaration_citation_is_recorded) :-
    citation(eu_reg_2023_2854_art_36_2, _Record).
test(the_marker_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2023_2854_art_50_t2).
test(the_requirement_verdict_atoms_are_distinct) :-
    dif(essential_requirements_met, essential_requirements_not_met),
    dif(essential_requirements_met, not_applicable),
    dif(essential_requirements_not_met, not_applicable).
test(the_conformity_verdict_atoms_are_distinct) :-
    dif(conformity_duties_met, conformity_duties_not_met),
    dif(conformity_duties_met, not_applicable),
    dif(conformity_duties_not_met, not_applicable).
test(the_indeterminate_term_carries_one_key) :-
    Result = indeterminate([program_is_smart_contract]),
    Result = indeterminate([MissingKey]),
    MissingKey == program_is_smart_contract.
test(the_referral_term_carries_reason_and_context) :-
    Result = needs_legal_review(open_textured(very_high_degree_of_robustness, cite(eu_reg_2023_2854_art_36_1_a)), [inputs_relied_on([program_is_smart_contract - true, very_high_degree_of_robustness - unsure])]),
    Result = needs_legal_review(open_textured(JudgementKey, cite(CitationKey)), [inputs_relied_on(Pairs)]),
    JudgementKey == very_high_degree_of_robustness,
    CitationKey == eu_reg_2023_2854_art_36_1_a,
    Pairs == [program_is_smart_contract - true, very_high_degree_of_robustness - unsure],
    citation(CitationKey, _Record).
test(the_input_problems_term_carries_its_list) :-
    Result = input_problems([wrong_type(profile)]),
    Result = input_problems(Problems),
    Problems == [wrong_type(profile)].
test(an_empty_profile_has_no_problem) :-
    findall(Problems, data_act_interoperability_smart_contracts_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    findall(Problems, data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, unsure), attribute(smart_contract_used_to_execute_agreement_to_make_data_available, true), attribute(eu_declaration_of_conformity_issued, false)], Problems), Answers),
    Answers == [[]].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, data_act_interoperability_smart_contracts_input_problems(nothing, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Problems, data_act_interoperability_smart_contracts_input_problems(_Profile, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_list_with_a_foreign_element_is_wrong_type_profile) :-
    findall(Problems, data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, true), pair(colour, red)], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(unsure_is_outside_the_boolean_type) :-
    findall(Problems, data_act_interoperability_smart_contracts_input_problems([attribute(responsible_person_identified, unsure)], Problems), Answers),
    Answers == [[wrong_type(responsible_person_identified)]].
test(an_attested_value_is_wrong_type) :-
    findall(Problems, data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, attested(true))], Problems), Answers),
    Answers == [[wrong_type(program_is_smart_contract)]].
test(a_repeated_key_is_duplicate_key_only) :-
    findall(Problems, data_act_interoperability_smart_contracts_input_problems([attribute(termination_mechanism_exists, true), attribute(termination_mechanism_exists, maybe)], Problems), Answers),
    Answers == [[duplicate_key(termination_mechanism_exists)]].
test(contract_problems_come_before_unknown_keys) :-
    findall(Problems, data_act_interoperability_smart_contracts_input_problems([attribute(colour, red), attribute(responsible_person_identified, unsure), attribute(colour, blue)], Problems), Answers),
    Answers == [[wrong_type(responsible_person_identified), unknown_key(colour)]].
test(a_number_key_is_an_unknown_key_as_given) :-
    findall(Problems, data_act_interoperability_smart_contracts_input_problems([attribute(42, true)], Problems), Answers),
    Answers == [[unknown_key(42)]].

test(the_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2023_2854_art_99_1).
test(a_well_formed_profile_is_not_refused, fail) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, true)], [_|_]).

cp_test_names([the_smart_contract_lead_line_citation_is_recorded, the_data_space_lead_line_citation_is_recorded, the_smart_contract_definition_citation_is_recorded, the_conformity_declaration_citation_is_recorded, the_marker_succeeds_for_a_recorded_key, the_requirement_verdict_atoms_are_distinct, the_conformity_verdict_atoms_are_distinct, the_indeterminate_term_carries_one_key, the_referral_term_carries_reason_and_context, the_input_problems_term_carries_its_list, an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_list_with_a_foreign_element_is_wrong_type_profile, unsure_is_outside_the_boolean_type, an_attested_value_is_wrong_type, a_repeated_key_is_duplicate_key_only, contract_problems_come_before_unknown_keys, a_number_key_is_an_unknown_key_as_given]).
cp_test_fail_names([the_marker_fails_for_an_unrecorded_key, a_well_formed_profile_is_not_refused]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
