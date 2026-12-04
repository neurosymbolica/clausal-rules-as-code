% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_tests_test_output_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_gdpr_common_definitions_roles_and_establishments, [decide_gdpr_common_definitions_roles_and_establishments/2, gdpr_common_definitions_roles_and_establishments_status/2, gdpr_common_definitions_roles_and_establishments_checklist/2, party_is_controller/2, main_establishment/2, supervisory_authority_concerned/2, cross_border_processing/2, genetic_data/2, roles_and_establishments_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_kernel, [gdpr_common_definitions_roles_and_establishments_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_fixtures, [gdpr_common_definitions_roles_and_establishments_profile_for/2]).

test(the_baseline_profile_yields_exactly_one_status) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    findall(Status, gdpr_common_definitions_roles_and_establishments_status(Profile, Status), Statuses),
    Statuses == [classified].
test(the_verdict_carries_a_citation) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    decide_gdpr_common_definitions_roles_and_establishments(Profile, gdpr_common_definitions_roles_and_establishments_verdict(classified, Citations)),
    member(cite(eu_reg_2016_679_art_4_16_a), Citations).
test(a_rejected_verdict_carries_no_citation) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(malformed_profile, Profile),
    findall(Verdict, decide_gdpr_common_definitions_roles_and_establishments(Profile, Verdict), Verdicts),
    Verdicts == [gdpr_common_definitions_roles_and_establishments_verdict(rejected, [])].
test(controller_answer_read_out) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_law_attested, Profile),
    findall(Answer, party_is_controller(Profile, Answer), Answers),
    Answers == [definition_answer(met, provided_for_by_law, [cite(eu_reg_2016_679_art_4_7)])].
test(controller_with_both_ways_names_the_judgement) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    findall(Answer, party_is_controller(Profile, Answer), Answers),
    Answers == [definition_answer(met, determines_purposes_and_means, [cite(eu_reg_2016_679_art_4_7)])].
test(main_establishment_with_everything_true_names_the_deciding_establishment) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    findall(Answer, main_establishment(Profile, Answer), Answers),
    Answers == [definition_answer(met, establishment_taking_decisions, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])].
test(main_establishment_missing_both_step_one_keys) :-
    findall(Answer, main_establishment([], Answer), Answers),
    Answers == [definition_answer(indeterminate([party_role, established_in_more_than_one_member_state]), none, [cite(eu_reg_2016_679_art_4_16)])].
test(main_establishment_missing_decision_key_names_it_not_the_administration) :-
    findall(Answer, main_establishment([attribute(party_role, controller), attribute(established_in_more_than_one_member_state, true), attribute(other_establishment_can_have_decisions_implemented, unsure)], Answer), Answers),
    Answers == [definition_answer(indeterminate([decisions_taken_in_other_union_establishment]), none, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])].
test(authority_with_every_point_names_point_a) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    findall(Answer, supervisory_authority_concerned(Profile, Answer), Answers),
    Answers == [definition_answer(met, point_a, [cite(eu_reg_2016_679_art_4_22), cite(eu_reg_2016_679_art_4_22_a)])].
test(authority_unsure_effect_refers_with_point_b) :-
    findall(Answer, supervisory_authority_concerned([attribute(party_established_in_authority_member_state, false), attribute(data_subjects_in_authority_member_state_substantially_affected, unsure), attribute(complaint_lodged_with_authority, false)], Answer), Answers),
    Answers == [definition_answer(needs_legal_review(open_textured(data_subjects_in_authority_member_state_substantially_affected, cite(eu_reg_2016_679_art_4_22_b)), [inputs_relied_on([party_established_in_authority_member_state - false, data_subjects_in_authority_member_state_substantially_affected - unsure, complaint_lodged_with_authority - false])]), none, [cite(eu_reg_2016_679_art_4_22_b)])].
test(cross_border_with_every_way_names_point_a) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    findall(Answer, cross_border_processing(Profile, Answer), Answers),
    Answers == [definition_answer(met, point_a, [cite(eu_reg_2016_679_art_4_23), cite(eu_reg_2016_679_art_4_23_a)])].
test(genetic_data_missing_both_keys_lists_both) :-
    findall(Answer, genetic_data([], Answer), Answers),
    Answers == [definition_answer(indeterminate([data_are_personal_data, data_relate_to_genetic_characteristics_giving_unique_information]), none, [cite(eu_reg_2016_679_art_4_13)])].
test(outside_facts_read_out_once) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_law_attested_false, Profile),
    findall(OutsideFacts, roles_and_establishments_outside_facts(Profile, OutsideFacts), Results),
    Results == [[outside_fact(party_provided_for_as_controller_by_law, attested(false, attestation(by, at, reason, none)))]].
test(input_problems_read_out_in_contract_order) :-
    findall(Problems, gdpr_common_definitions_roles_and_establishments_input_problems([attribute(colour, red), attribute(objection_to_draft_decision, unsure), attribute(data_are_personal_data, maybe), attribute(colour, blue)], Problems), Results),
    Results == [[wrong_type(data_are_personal_data), wrong_type(objection_to_draft_decision), unknown_key(colour)]].
test(checklist_read_out_has_one_cited_row_per_definition) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    findall(Items, gdpr_common_definitions_roles_and_establishments_checklist(Profile, Items), [Items]),
    length(Items, 11),
    member(item(enterprise, met, [cite(eu_reg_2016_679_art_4_18)]), Items).

cp_test_names([the_baseline_profile_yields_exactly_one_status, the_verdict_carries_a_citation, a_rejected_verdict_carries_no_citation, controller_answer_read_out, controller_with_both_ways_names_the_judgement, main_establishment_with_everything_true_names_the_deciding_establishment, main_establishment_missing_both_step_one_keys, main_establishment_missing_decision_key_names_it_not_the_administration, authority_with_every_point_names_point_a, authority_unsure_effect_refers_with_point_b, cross_border_with_every_way_names_point_a, genetic_data_missing_both_keys_lists_both, outside_facts_read_out_once, input_problems_read_out_in_contract_order, checklist_read_out_has_one_cited_row_per_definition]).
cp_test_fail_names([]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
