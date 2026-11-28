% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_interoperability_smart_contracts_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2, clausal_msort/2]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_data_act_interoperability_smart_contracts, [data_space_participant_requirements_status/3, smart_contract_essential_requirements_status/3, smart_contract_conformity_duties_status/3, decide_data_act_interoperability_smart_contracts/2, data_act_interoperability_smart_contracts_status/2, data_act_interoperability_smart_contracts_checklist/2]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_fixtures, [data_act_interoperability_smart_contracts_subject/1, data_act_interoperability_smart_contracts_profile_for/2]).

test(every_subject_yields_exactly_one_facade_status) :-
    findall(StatusCount, (data_act_interoperability_smart_contracts_subject(Subject), data_act_interoperability_smart_contracts_profile_for(Subject, Profile), findall(Status, data_act_interoperability_smart_contracts_status(Profile, Status), Statuses), length(Statuses, StatusCount)), StatusCounts),
    sort(StatusCounts, [1]).
test(the_verdict_carries_a_citation) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    decide_data_act_interoperability_smart_contracts(Profile, data_act_interoperability_smart_contracts_verdict(eligible, [_FirstCitation|_OtherCitations])).
test(participant_met_citations_read_out_as_a_set) :-
    data_act_interoperability_smart_contracts_profile_for(participant_interoperability_presumed, Profile),
    data_space_participant_requirements_status(Profile, Result, Citations),
    Result == essential_requirements_met,
    clausal_msort(Citations, SortedCitations),
    clausal_msort([cite(eu_reg_2023_2854_art_33_1), cite(eu_reg_2023_2854_art_33_1_a), cite(eu_reg_2023_2854_art_33_1_b), cite(eu_reg_2023_2854_art_33_1_c), cite(eu_reg_2023_2854_art_33_1_d), cite(eu_reg_2023_2854_art_33_3), cite(eu_reg_2023_2854_art_33_8)], ExpectedCitations),
    SortedCitations == ExpectedCitations.
test(smart_contract_not_met_read_out) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_not_safely_terminable, Profile),
    smart_contract_essential_requirements_status(Profile, Result, Citations),
    Result == essential_requirements_not_met,
    length(Citations, 8).
test(conformity_declared_despite_unmet_read_out) :-
    data_act_interoperability_smart_contracts_profile_for(conformity_declared_despite_unmet, Profile),
    smart_contract_conformity_duties_status(Profile, Result, Citations),
    Result == conformity_duties_not_met,
    Citations == [cite(eu_reg_2023_2854_art_36_2), cite(eu_reg_2023_2854_art_36_3)].
test(an_absent_key_is_named_alone) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_archiving_unknown, Profile),
    smart_contract_essential_requirements_status(Profile, Result, Citations),
    Result == indeterminate([archiving_of_transactional_data_logic_and_code_possible]),
    Citations == [].
test(the_same_absent_key_is_named_by_the_conformity_query) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_archiving_unknown, Profile),
    smart_contract_conformity_duties_status(Profile, Result, Citations),
    Result == indeterminate([archiving_of_transactional_data_logic_and_code_possible]),
    Citations == [].
test(an_empty_profile_names_the_first_key_of_each_query) :-
    data_space_participant_requirements_status([], DataSpaceResult, _),
    smart_contract_essential_requirements_status([], EssentialResult, _),
    smart_contract_conformity_duties_status([], ConformityResult, _),
    DataSpaceResult == indeterminate([participant_in_data_space]),
    EssentialResult == indeterminate([program_is_smart_contract]),
    ConformityResult == indeterminate([program_is_smart_contract]).
test(an_unsure_robustness_goes_to_a_lawyer_with_its_pairs) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_robustness_unsure, Profile),
    smart_contract_essential_requirements_status(Profile, Result, Citations),
    Result = needs_legal_review(open_textured(very_high_degree_of_robustness, cite(eu_reg_2023_2854_art_36_1_a)), [inputs_relied_on(Pairs)]),
    Citations == [],
    Pairs = [program_is_smart_contract - true|_],
    member(very_high_degree_of_robustness - unsure, Pairs),
    length(Pairs, 15).
test(the_conformity_referral_carries_its_own_pairs) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_robustness_unsure, Profile),
    smart_contract_conformity_duties_status(Profile, Result, Citations),
    Result = needs_legal_review(open_textured(very_high_degree_of_robustness, cite(eu_reg_2023_2854_art_36_1_a)), [inputs_relied_on(Pairs)]),
    Citations == [],
    last(Pairs, LastPair),
    LastPair == eu_declaration_of_conformity_issued - true,
    length(Pairs, 18).
test(an_unsure_data_space_goes_to_a_lawyer) :-
    data_act_interoperability_smart_contracts_profile_for(participant_data_space_unsure, Profile),
    data_space_participant_requirements_status(Profile, Result, Citations),
    Result = needs_legal_review(open_textured(participant_in_data_space, cite(eu_reg_2023_2854_art_33_1)), [inputs_relied_on(Pairs)]),
    Citations == [],
    Pairs = [participant_in_data_space - unsure|_],
    length(Pairs, 12).
test(the_facade_of_a_participant_profile_asks_for_the_smart_contract) :-
    data_act_interoperability_smart_contracts_profile_for(participant_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_status(Profile, Status),
    Status == indeterminate([program_is_smart_contract]).
test(the_checklist_reads_out_a_failed_point) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_not_safely_terminable, Profile),
    data_act_interoperability_smart_contracts_checklist(Profile, Items),
    member(item(safe_termination_and_interruption, unmet(essential_requirement_not_met), cite(eu_reg_2023_2854_art_36_1_b)), Items),
    member(item(scope, met, cite(eu_reg_2023_2854_art_2_39)), Items).

cp_test_names([every_subject_yields_exactly_one_facade_status, the_verdict_carries_a_citation, participant_met_citations_read_out_as_a_set, smart_contract_not_met_read_out, conformity_declared_despite_unmet_read_out, an_absent_key_is_named_alone, the_same_absent_key_is_named_by_the_conformity_query, an_empty_profile_names_the_first_key_of_each_query, an_unsure_robustness_goes_to_a_lawyer_with_its_pairs, the_conformity_referral_carries_its_own_pairs, an_unsure_data_space_goes_to_a_lawyer, the_facade_of_a_participant_profile_asks_for_the_smart_contract, the_checklist_reads_out_a_failed_point]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
