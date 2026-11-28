% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_act_interoperability_smart_contracts_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_act_interoperability_smart_contracts_data_act_interoperability_smart_contracts, [decide_data_act_interoperability_smart_contracts/2, data_act_interoperability_smart_contracts_status/2, data_act_interoperability_smart_contracts_checklist/2, data_act_interoperability_smart_contracts_decision_resolvable/1, data_act_interoperability_smart_contracts_status_values/1]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_fixtures, [data_act_interoperability_smart_contracts_subject/1, data_act_interoperability_smart_contracts_profile_for/2, data_act_interoperability_smart_contracts_assess/2]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_data_act_interoperability_smart_contracts, [data_space_participant_requirements_status/3, smart_contract_essential_requirements_status/3, smart_contract_conformity_duties_status/3]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_kernel, [data_act_interoperability_smart_contracts_input_problems/2]).
:- use_module(m__eu_data_act_interoperability_smart_contracts_queries, [data_act_interoperability_smart_contracts_what_if/4]).

article_33_citations([cite(eu_reg_2023_2854_art_33_1), cite(eu_reg_2023_2854_art_33_1_a), cite(eu_reg_2023_2854_art_33_1_b), cite(eu_reg_2023_2854_art_33_1_c), cite(eu_reg_2023_2854_art_33_1_d), cite(eu_reg_2023_2854_art_33_3), cite(eu_reg_2023_2854_art_33_8)]).

article_36_citations([cite(eu_reg_2023_2854_art_36_1), cite(eu_reg_2023_2854_art_36_1_a), cite(eu_reg_2023_2854_art_36_1_b), cite(eu_reg_2023_2854_art_36_1_c), cite(eu_reg_2023_2854_art_36_1_d), cite(eu_reg_2023_2854_art_36_1_e), cite(eu_reg_2023_2854_art_36_4), cite(eu_reg_2023_2854_art_36_9)]).

conformity_citations([cite(eu_reg_2023_2854_art_36_2), cite(eu_reg_2023_2854_art_36_3)]).

participant_answer(Subject, Result, Citations) :-
    data_act_interoperability_smart_contracts_profile_for(Subject, Profile),
    data_space_participant_requirements_status(Profile, Result, Citations).

requirements_answer(Subject, Result, Citations) :-
    data_act_interoperability_smart_contracts_profile_for(Subject, Profile),
    smart_contract_essential_requirements_status(Profile, Result, Citations).

conformity_answer(Subject, Result, Citations) :-
    data_act_interoperability_smart_contracts_profile_for(Subject, Profile),
    smart_contract_conformity_duties_status(Profile, Result, Citations).

facade_status_of(Subject, Status) :-
    data_act_interoperability_smart_contracts_profile_for(Subject, Profile),
    data_act_interoperability_smart_contracts_status(Profile, Status).

test(participant_meeting_all_points_meets_the_requirements) :-
    participant_answer(participant_meets_all_points, Result, Citations),
    Result == essential_requirements_met,
    article_33_citations(Expected),
    Citations == Expected.
test(near_miss_missing_interoperability_means_is_not_met) :-
    participant_answer(participant_misses_interoperability_means, Result, Citations),
    Result == essential_requirements_not_met,
    article_33_citations(Expected),
    Citations == Expected.
test(presumption_meets_the_interoperability_point) :-
    participant_answer(participant_interoperability_presumed, Result, _),
    Result == essential_requirements_met.
test(participant_without_automation_tools_meets_the_requirements) :-
    participant_answer(participant_without_automation_tools, Result, _),
    Result == essential_requirements_met.
test(near_miss_structures_not_public_is_not_met) :-
    participant_answer(participant_structures_not_public, Result, _),
    Result == essential_requirements_not_met.
test(participant_not_offering_data_is_not_applicable) :-
    participant_answer(participant_not_offering_data, Result, Citations),
    Result == not_applicable,
    Citations == [cite(eu_reg_2023_2854_art_33_1)].
test(unsure_data_space_goes_to_a_lawyer) :-
    participant_answer(participant_data_space_unsure, Result, Citations),
    Result == needs_legal_review(open_textured(participant_in_data_space, cite(eu_reg_2023_2854_art_33_1)), [inputs_relied_on([participant_in_data_space - unsure, participant_offers_data_or_data_services_to_other_participants - true, dataset_sufficiently_described - true, dataset_description_presumed_in_conformity - false, data_structures_description_publicly_available - true, data_structures_description_consistent - true, data_structures_description_presumed_in_conformity - false, access_means_sufficiently_described - true, access_means_description_presumed_in_conformity - false, participant_uses_automated_agreement_execution_tools - true, automated_execution_interoperability_means_provided - true, automated_execution_interoperability_presumed_in_conformity - false])]),
    Citations == [].
test(smart_contract_meeting_all_points_meets_the_requirements) :-
    requirements_answer(smart_contract_meets_all_points, Result, Citations),
    Result == essential_requirements_met,
    article_36_citations(Expected),
    Citations == Expected.
test(near_miss_unsafe_termination_is_not_met) :-
    requirements_answer(smart_contract_not_safely_terminable, Result, Citations),
    Result == essential_requirements_not_met,
    article_36_citations(Expected),
    Citations == Expected.
test(presumption_meets_the_safe_termination_point) :-
    requirements_answer(smart_contract_safe_termination_presumed, Result, _),
    Result == essential_requirements_met.
test(program_not_a_smart_contract_is_not_applicable) :-
    requirements_answer(program_not_smart_contract, Result, Citations),
    Result == not_applicable,
    Citations == [cite(eu_reg_2023_2854_art_2_39), cite(eu_reg_2023_2854_art_36_1)].
test(smart_contract_not_used_for_data_is_not_applicable) :-
    requirements_answer(smart_contract_not_used_for_data, Result, _),
    Result == not_applicable.
test(unsure_robustness_goes_to_a_lawyer) :-
    requirements_answer(smart_contract_robustness_unsure, Result, Citations),
    Result == needs_legal_review(open_textured(very_high_degree_of_robustness, cite(eu_reg_2023_2854_art_36_1_a)), [inputs_relied_on([program_is_smart_contract - true, smart_contract_used_to_execute_agreement_to_make_data_available - true, access_control_mechanisms_designed - true, very_high_degree_of_robustness - unsure, robustness_and_access_control_presumed_in_conformity - false, termination_mechanism_exists - true, internal_reset_stop_or_interrupt_functions_included - true, termination_and_interruption_safe - true, safe_termination_presumed_in_conformity - false, archiving_of_transactional_data_logic_and_code_possible - true, data_archiving_presumed_in_conformity - false, access_control_rigorous_at_governance_and_contract_layers - true, rigorous_access_control_presumed_in_conformity - false, consistent_with_data_sharing_agreement_terms - true, consistency_presumed_in_conformity - false])]),
    Citations == [].
test(absent_archiving_keys_name_the_archiving_key) :-
    requirements_answer(smart_contract_archiving_unknown, Result, Citations),
    Result == indeterminate([archiving_of_transactional_data_logic_and_code_possible]),
    Citations == [].
test(assessed_and_declared_on_fulfilment_meets_the_duties) :-
    conformity_answer(smart_contract_meets_all_points, Result, Citations),
    Result == conformity_duties_met,
    conformity_citations(Expected),
    Citations == Expected.
test(near_miss_no_declaration_does_not_meet_the_duties) :-
    conformity_answer(conformity_no_declaration, Result, Citations),
    Result == conformity_duties_not_met,
    conformity_citations(Expected),
    Citations == Expected.
test(near_miss_no_assessment_does_not_meet_the_duties) :-
    conformity_answer(conformity_no_assessment, Result, _),
    Result == conformity_duties_not_met.
test(declaration_despite_unmet_requirements_does_not_meet_the_duties) :-
    conformity_answer(conformity_declared_despite_unmet, Result, _),
    Result == conformity_duties_not_met.
test(assessed_unmet_and_undeclared_meets_the_duties) :-
    conformity_answer(conformity_assessed_unmet_undeclared, Result, _),
    Result == conformity_duties_met.
test(assessed_unmet_and_undeclared_requirements_still_not_met) :-
    requirements_answer(conformity_assessed_unmet_undeclared, Result, _),
    Result == essential_requirements_not_met.
test(no_responsible_person_is_not_applicable) :-
    conformity_answer(conformity_no_responsible_person, Result, Citations),
    Result == not_applicable,
    Citations == [cite(eu_reg_2023_2854_art_2_39), cite(eu_reg_2023_2854_art_36_1), cite(eu_reg_2023_2854_art_36_2)].
test(no_responsible_person_still_meets_the_requirements) :-
    requirements_answer(conformity_no_responsible_person, Result, _),
    Result == essential_requirements_met.
test(unsure_robustness_is_referred_by_the_conformity_query) :-
    conformity_answer(smart_contract_robustness_unsure, Result, Citations),
    Result == needs_legal_review(open_textured(very_high_degree_of_robustness, cite(eu_reg_2023_2854_art_36_1_a)), [inputs_relied_on([program_is_smart_contract - true, smart_contract_used_to_execute_agreement_to_make_data_available - true, responsible_person_identified - true, conformity_assessment_performed - true, access_control_mechanisms_designed - true, very_high_degree_of_robustness - unsure, robustness_and_access_control_presumed_in_conformity - false, termination_mechanism_exists - true, internal_reset_stop_or_interrupt_functions_included - true, termination_and_interruption_safe - true, safe_termination_presumed_in_conformity - false, archiving_of_transactional_data_logic_and_code_possible - true, data_archiving_presumed_in_conformity - false, access_control_rigorous_at_governance_and_contract_layers - true, rigorous_access_control_presumed_in_conformity - false, consistent_with_data_sharing_agreement_terms - true, consistency_presumed_in_conformity - false, eu_declaration_of_conformity_issued - true])]),
    Citations == [].
test(the_provenance_constructor_builds_a_context_element) :-
    Element = provenance(limb(b_2), [cite(eu_reg_2023_2854_art_36_1_a)]),
    Element = provenance(Clause, ProvenanceCitations),
    Clause == limb(b_2),
    ProvenanceCitations == [cite(eu_reg_2023_2854_art_36_1_a)].
test(the_provenance_constructor_accepts_an_empty_citation_list) :-
    Element = provenance(referral(smart_contract_requirements), []),
    Element = provenance(_, ProvenanceCitations),
    ProvenanceCitations == [].
test(facade_maps_met_to_eligible_with_citations) :-
    data_act_interoperability_smart_contracts_assess(smart_contract_meets_all_points, data_act_interoperability_smart_contracts_verdict(Status, Citations)),
    Status == eligible,
    article_36_citations(Expected),
    Citations == Expected,
    data_act_interoperability_smart_contracts_status_values(StatusValues),
    member(Status, StatusValues).
test(facade_near_miss_is_ineligible) :-
    facade_status_of(smart_contract_not_safely_terminable, Status),
    Status == ineligible.
test(facade_presumed_point_is_eligible) :-
    facade_status_of(smart_contract_safe_termination_presumed, Status),
    Status == eligible.
test(facade_outside_scope_is_not_applicable) :-
    facade_status_of(program_not_smart_contract, Status),
    Status == not_applicable.
test(facade_participant_profile_asks_for_the_smart_contract_key) :-
    facade_status_of(participant_meets_all_points, Status),
    Status == indeterminate([program_is_smart_contract]).
test(facade_absent_archiving_is_indeterminate) :-
    facade_status_of(smart_contract_archiving_unknown, Status),
    Status == indeterminate([archiving_of_transactional_data_logic_and_code_possible]).
test(checklist_marks_the_unmet_point_of_the_near_miss) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_not_safely_terminable, Profile),
    data_act_interoperability_smart_contracts_checklist(Profile, Items),
    member(item(safe_termination_and_interruption, unmet(essential_requirement_not_met), cite(eu_reg_2023_2854_art_36_1_b)), Items),
    member(item(scope, met, cite(eu_reg_2023_2854_art_2_39)), Items),
    length(Items, 6).
test(checklist_marks_every_point_met_on_the_positive_case) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_checklist(Profile, Items),
    member(item(safe_termination_and_interruption, met, cite(eu_reg_2023_2854_art_36_1_b)), Items),
    member(item(consistency_with_agreement, met, cite(eu_reg_2023_2854_art_36_1_e)), Items).
test(what_if_making_termination_safe_turns_eligible) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_not_safely_terminable, Profile),
    data_act_interoperability_smart_contracts_what_if(Profile, termination_and_interruption_safe, true, Status),
    Status == eligible.
test(what_if_breaking_consistency_turns_ineligible) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_what_if(Profile, consistent_with_data_sharing_agreement_terms, false, Status),
    Status == ineligible.
test(what_if_on_a_bad_profile_reports_its_problems) :-
    data_act_interoperability_smart_contracts_what_if(not_a_list, program_is_smart_contract, true, Status),
    Status == input_problems([wrong_type(profile)]).
test(a_well_formed_fixture_has_no_problems) :-
    data_act_interoperability_smart_contracts_profile_for(smart_contract_meets_all_points, Profile),
    data_act_interoperability_smart_contracts_input_problems(Profile, Problems),
    Problems == [].
test(a_repeated_key_is_a_duplicate_only) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(program_is_smart_contract, true), attribute(program_is_smart_contract, maybe)], Problems),
    Problems == [duplicate_key(program_is_smart_contract)].
test(unsure_on_a_boolean_is_wrong_type) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(responsible_person_identified, unsure)], Problems),
    Problems == [wrong_type(responsible_person_identified)].
test(contract_problems_come_before_unknown_keys) :-
    data_act_interoperability_smart_contracts_input_problems([attribute(colour, red), attribute(program_is_smart_contract, maybe)], Problems),
    Problems == [wrong_type(program_is_smart_contract), unknown_key(colour)].
test(a_term_that_is_not_a_list_is_refused) :-
    data_act_interoperability_smart_contracts_input_problems(not_a_list, Problems),
    Problems == [wrong_type(profile)].
test(every_query_refuses_a_bad_profile_first) :-
    smart_contract_conformity_duties_status([attribute(responsible_person_identified, unsure)], Result, Citations),
    Result == input_problems([wrong_type(responsible_person_identified)]),
    Citations == [].
test(every_subject_gets_exactly_one_answer_per_query) :-
    findall(Subject, data_act_interoperability_smart_contracts_subject(Subject), Subjects),
    length(Subjects, 19),
    one_answer_each(Subjects).

test(participant_meeting_all_points_is_not_unmet, fail) :-
    participant_answer(participant_meets_all_points, essential_requirements_not_met, _).
test(near_miss_missing_interoperability_means_is_not_met_only, fail) :-
    participant_answer(participant_misses_interoperability_means, essential_requirements_met, _).
test(participant_not_offering_data_is_not_met_or_unmet, fail) :-
    participant_answer(participant_not_offering_data, essential_requirements_met, _).
test(near_miss_unsafe_termination_is_not_met_only, fail) :-
    requirements_answer(smart_contract_not_safely_terminable, essential_requirements_met, _).
test(near_miss_no_declaration_is_not_met_only, fail) :-
    conformity_answer(conformity_no_declaration, conformity_duties_met, _).
test(facade_near_miss_is_not_eligible, fail) :-
    facade_status_of(smart_contract_not_safely_terminable, eligible).

one_answer_each([]).
one_answer_each([Subject|Subjects]) :-
    data_act_interoperability_smart_contracts_profile_for(Subject, Profile),
    findall(Result - Citations, data_space_participant_requirements_status(Profile, Result, Citations), ParticipantAnswers),
    length(ParticipantAnswers, 1),
    findall(Result - Citations, smart_contract_essential_requirements_status(Profile, Result, Citations), RequirementAnswers),
    length(RequirementAnswers, 1),
    findall(Result - Citations, smart_contract_conformity_duties_status(Profile, Result, Citations), ConformityAnswers),
    length(ConformityAnswers, 1),
    findall(Verdict, decide_data_act_interoperability_smart_contracts(Profile, Verdict), Verdicts),
    length(Verdicts, 1),
    findall(Items, data_act_interoperability_smart_contracts_checklist(Profile, Items), Checklists),
    length(Checklists, 1),
    data_act_interoperability_smart_contracts_checklist(Profile, [_|_]),
    data_act_interoperability_smart_contracts_decision_resolvable(Profile),
    one_answer_each(Subjects).

cp_test_names([participant_meeting_all_points_meets_the_requirements, near_miss_missing_interoperability_means_is_not_met, presumption_meets_the_interoperability_point, participant_without_automation_tools_meets_the_requirements, near_miss_structures_not_public_is_not_met, participant_not_offering_data_is_not_applicable, unsure_data_space_goes_to_a_lawyer, smart_contract_meeting_all_points_meets_the_requirements, near_miss_unsafe_termination_is_not_met, presumption_meets_the_safe_termination_point, program_not_a_smart_contract_is_not_applicable, smart_contract_not_used_for_data_is_not_applicable, unsure_robustness_goes_to_a_lawyer, absent_archiving_keys_name_the_archiving_key, assessed_and_declared_on_fulfilment_meets_the_duties, near_miss_no_declaration_does_not_meet_the_duties, near_miss_no_assessment_does_not_meet_the_duties, declaration_despite_unmet_requirements_does_not_meet_the_duties, assessed_unmet_and_undeclared_meets_the_duties, assessed_unmet_and_undeclared_requirements_still_not_met, no_responsible_person_is_not_applicable, no_responsible_person_still_meets_the_requirements, unsure_robustness_is_referred_by_the_conformity_query, the_provenance_constructor_builds_a_context_element, the_provenance_constructor_accepts_an_empty_citation_list, facade_maps_met_to_eligible_with_citations, facade_near_miss_is_ineligible, facade_presumed_point_is_eligible, facade_outside_scope_is_not_applicable, facade_participant_profile_asks_for_the_smart_contract_key, facade_absent_archiving_is_indeterminate, checklist_marks_the_unmet_point_of_the_near_miss, checklist_marks_every_point_met_on_the_positive_case, what_if_making_termination_safe_turns_eligible, what_if_breaking_consistency_turns_ineligible, what_if_on_a_bad_profile_reports_its_problems, a_well_formed_fixture_has_no_problems, a_repeated_key_is_a_duplicate_only, unsure_on_a_boolean_is_wrong_type, contract_problems_come_before_unknown_keys, a_term_that_is_not_a_list_is_refused, every_query_refuses_a_bad_profile_first, every_subject_gets_exactly_one_answer_per_query]).
cp_test_fail_names([participant_meeting_all_points_is_not_unmet, near_miss_missing_interoperability_means_is_not_met_only, participant_not_offering_data_is_not_met_or_unmet, near_miss_unsafe_termination_is_not_met_only, near_miss_no_declaration_is_not_met_only, facade_near_miss_is_not_eligible]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
