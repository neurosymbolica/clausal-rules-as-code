% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_tests_test_negative_controls, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_gdpr_common_definitions_roles_and_establishments, [gdpr_common_definitions_roles_and_establishments_status/2, gdpr_common_definitions_roles_and_establishments_status_values/1, party_is_controller/2, party_is_processor/2, genetic_data/2, biometric_data/2, data_concerning_health/2, main_establishment/2, enterprise/2, group_of_undertakings/2, supervisory_authority_concerned/2, cross_border_processing/2, relevant_and_reasoned_objection/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_fixtures, [gdpr_common_definitions_roles_and_establishments_profile_for/2]).

test(the_status_table_has_a_near_miss_atom) :-
    gdpr_common_definitions_roles_and_establishments_status_values(StatusValues),
    StatusValues == [classified, rejected].
test(a_well_formed_profile_is_classified) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    gdpr_common_definitions_roles_and_establishments_status(Profile, classified).
test(a_malformed_profile_is_rejected) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(malformed_profile, Profile),
    gdpr_common_definitions_roles_and_establishments_status(Profile, rejected).
test(controller_by_judgement_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_judgement, Profile),
    party_is_controller(Profile, definition_answer(met, determines_purposes_and_means, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_neither_way_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_neither_way, Profile),
    party_is_controller(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_by_law_attested_true_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_law_attested, Profile),
    party_is_controller(Profile, definition_answer(met, provided_for_by_law, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_by_law_attested_false_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_law_attested_false, Profile),
    party_is_controller(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_law_without_attestation_refers) :-
    party_is_controller([attribute(party_determines_purposes_and_means, false), attribute(purposes_and_means_determined_by_law, true)], definition_answer(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_4_7), cite(union_or_member_state_law_providing_for_controller)), _), none, [cite(eu_reg_2016_679_art_4_7), cite(union_or_member_state_law_providing_for_controller)])).
test(processor_on_behalf_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(processor_on_behalf, Profile),
    party_is_processor(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_8)])).
test(processor_not_on_behalf_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(processor_not_on_behalf, Profile),
    party_is_processor(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_8)])).
test(processor_unsure_is_referred) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(processor_unsure, Profile),
    party_is_processor(Profile, definition_answer(needs_legal_review(open_textured(party_processes_on_behalf_of_controller, cite(eu_reg_2016_679_art_4_8)), _), none, _)).
test(genetic_data_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(genetic_data_present, Profile),
    genetic_data(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_13)])).
test(genetic_data_not_personal_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(genetic_data_not_personal, Profile),
    genetic_data(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_13)])).
test(biometric_data_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(biometric_data_present, Profile),
    biometric_data(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_14)])).
test(biometric_data_without_identification_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(biometric_data_no_unique_identification, Profile),
    biometric_data(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_14)])).
test(health_data_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(health_data_present, Profile),
    data_concerning_health(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_15)])).
test(health_data_without_status_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(health_data_no_health_status, Profile),
    data_concerning_health(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_15)])).
test(main_establishment_deciding_establishment_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_deciding_establishment, Profile),
    main_establishment(Profile, definition_answer(met, establishment_taking_decisions, _)).
test(main_establishment_without_power_asks_for_the_administration) :-
    main_establishment([attribute(party_role, controller), attribute(established_in_more_than_one_member_state, true), attribute(decisions_taken_in_other_union_establishment, true), attribute(other_establishment_can_have_decisions_implemented, false)], definition_answer(indeterminate([central_administration_in_union]), none, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_controller_central_administration_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_controller_central_administration, Profile),
    main_establishment(Profile, definition_answer(met, central_administration, _)).
test(main_establishment_controller_without_place_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_controller_no_place, Profile),
    main_establishment(Profile, definition_answer(not_met, no_main_establishment_identified, _)).
test(main_establishment_single_member_state_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_single_member_state, Profile),
    main_establishment(Profile, definition_answer(not_met, not_established_in_more_than_one_member_state, [cite(eu_reg_2016_679_art_4_16)])).
test(main_establishment_several_member_states_without_role_asks_for_it) :-
    main_establishment([attribute(established_in_more_than_one_member_state, true)], definition_answer(indeterminate([party_role]), none, [cite(eu_reg_2016_679_art_4_16)])).
test(main_establishment_processor_central_administration_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_processor_central_administration, Profile),
    main_establishment(Profile, definition_answer(met, central_administration, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_b)])).
test(main_establishment_processor_main_processing_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_processor_main_processing, Profile),
    main_establishment(Profile, definition_answer(met, establishment_of_main_processing_activities, _)).
test(main_establishment_processor_without_obligations_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_processor_no_place, Profile),
    main_establishment(Profile, definition_answer(not_met, no_main_establishment_identified, _)).
test(enterprise_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(enterprise_engaged, Profile),
    enterprise(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_18)])).
test(enterprise_wrong_form_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(enterprise_wrong_form, Profile),
    enterprise(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_18)])).
test(group_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(group_controlled, Profile),
    group_of_undertakings(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_19)])).
test(group_not_controlled_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(group_not_controlled, Profile),
    group_of_undertakings(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_19)])).
test(authority_point_a_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(authority_point_a, Profile),
    supervisory_authority_concerned(Profile, definition_answer(met, point_a, _)).
test(authority_point_b_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(authority_point_b, Profile),
    supervisory_authority_concerned(Profile, definition_answer(met, point_b, _)).
test(authority_point_c_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(authority_point_c, Profile),
    supervisory_authority_concerned(Profile, definition_answer(met, point_c, _)).
test(authority_none_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(authority_none, Profile),
    supervisory_authority_concerned(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_22)])).
test(authority_not_established_asks_for_the_other_points) :-
    supervisory_authority_concerned([attribute(party_established_in_authority_member_state, false)], definition_answer(indeterminate([data_subjects_in_authority_member_state_substantially_affected, complaint_lodged_with_authority]), none, [cite(eu_reg_2016_679_art_4_22)])).
test(cross_border_point_a_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(cross_border_point_a, Profile),
    cross_border_processing(Profile, definition_answer(met, point_a, _)).
test(cross_border_point_b_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(cross_border_point_b, Profile),
    cross_border_processing(Profile, definition_answer(met, point_b, _)).
test(cross_border_neither_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(cross_border_neither, Profile),
    cross_border_processing(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_23)])).
test(objection_is_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(objection_relevant_and_reasoned, Profile),
    relevant_and_reasoned_objection(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_24)])).
test(objection_not_to_draft_decision_is_not_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(objection_not_to_draft_decision, Profile),
    relevant_and_reasoned_objection(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_24)])).

test(a_malformed_profile_is_not_classified, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(malformed_profile, Profile),
    gdpr_common_definitions_roles_and_establishments_status(Profile, classified).
test(controller_neither_way_is_not_a_controller, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_neither_way, Profile),
    party_is_controller(Profile, definition_answer(met, _, _)).
test(controller_by_law_attested_false_is_not_provided_for, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_law_attested_false, Profile),
    party_is_controller(Profile, definition_answer(met, provided_for_by_law, _)).
test(controller_law_with_attestation_does_not_refer, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_law_attested, Profile),
    party_is_controller(Profile, definition_answer(needs_legal_review(_, _), _, _)).
test(processor_not_on_behalf_is_not_a_processor, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(processor_not_on_behalf, Profile),
    party_is_processor(Profile, definition_answer(met, _, _)).
test(processor_unsure_is_not_decided, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(processor_unsure, Profile),
    party_is_processor(Profile, definition_answer(met, _, _)).
test(genetic_data_not_personal_is_not_genetic_data, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(genetic_data_not_personal, Profile),
    genetic_data(Profile, definition_answer(met, _, _)).
test(biometric_data_without_identification_is_not_biometric, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(biometric_data_no_unique_identification, Profile),
    biometric_data(Profile, definition_answer(met, _, _)).
test(health_data_without_status_is_not_health_data, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(health_data_no_health_status, Profile),
    data_concerning_health(Profile, definition_answer(met, _, _)).
test(main_establishment_without_power_is_not_the_deciding_establishment, fail) :-
    main_establishment([attribute(party_role, controller), attribute(established_in_more_than_one_member_state, true), attribute(decisions_taken_in_other_union_establishment, true), attribute(other_establishment_can_have_decisions_implemented, false)], definition_answer(met, _, _)).
test(main_establishment_controller_without_place_is_not_central_administration, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_controller_no_place, Profile),
    main_establishment(Profile, definition_answer(met, _, _)).
test(main_establishment_several_member_states_is_not_single, fail) :-
    main_establishment([attribute(established_in_more_than_one_member_state, true)], definition_answer(not_met, not_established_in_more_than_one_member_state, _)).
test(main_establishment_processor_without_obligations_has_no_place, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_processor_no_place, Profile),
    main_establishment(Profile, definition_answer(met, _, _)).
test(enterprise_wrong_form_is_not_an_enterprise, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(enterprise_wrong_form, Profile),
    enterprise(Profile, definition_answer(met, _, _)).
test(group_not_controlled_is_not_a_group, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(group_not_controlled, Profile),
    group_of_undertakings(Profile, definition_answer(met, _, _)).
test(authority_none_is_not_concerned, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(authority_none, Profile),
    supervisory_authority_concerned(Profile, definition_answer(met, _, _)).
test(authority_not_established_is_not_point_a, fail) :-
    supervisory_authority_concerned([attribute(party_established_in_authority_member_state, false)], definition_answer(met, point_a, _)).
test(cross_border_neither_is_not_cross_border, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(cross_border_neither, Profile),
    cross_border_processing(Profile, definition_answer(met, _, _)).
test(objection_not_to_draft_decision_is_not_relevant_and_reasoned, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(objection_not_to_draft_decision, Profile),
    relevant_and_reasoned_objection(Profile, definition_answer(met, _, _)).
test(objection_significance_unsure_is_not_decided, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(objection_significance_unsure, Profile),
    relevant_and_reasoned_objection(Profile, definition_answer(met, _, _)).

cp_test_names([the_status_table_has_a_near_miss_atom, a_well_formed_profile_is_classified, a_malformed_profile_is_rejected, controller_by_judgement_is_met, controller_neither_way_is_not_met, controller_by_law_attested_true_is_met, controller_by_law_attested_false_is_not_met, controller_law_without_attestation_refers, processor_on_behalf_is_met, processor_not_on_behalf_is_not_met, processor_unsure_is_referred, genetic_data_is_met, genetic_data_not_personal_is_not_met, biometric_data_is_met, biometric_data_without_identification_is_not_met, health_data_is_met, health_data_without_status_is_not_met, main_establishment_deciding_establishment_is_met, main_establishment_without_power_asks_for_the_administration, main_establishment_controller_central_administration_is_met, main_establishment_controller_without_place_is_not_met, main_establishment_single_member_state_is_not_met, main_establishment_several_member_states_without_role_asks_for_it, main_establishment_processor_central_administration_is_met, main_establishment_processor_main_processing_is_met, main_establishment_processor_without_obligations_is_not_met, enterprise_is_met, enterprise_wrong_form_is_not_met, group_is_met, group_not_controlled_is_not_met, authority_point_a_is_met, authority_point_b_is_met, authority_point_c_is_met, authority_none_is_not_met, authority_not_established_asks_for_the_other_points, cross_border_point_a_is_met, cross_border_point_b_is_met, cross_border_neither_is_not_met, objection_is_met, objection_not_to_draft_decision_is_not_met]).
cp_test_fail_names([a_malformed_profile_is_not_classified, controller_neither_way_is_not_a_controller, controller_by_law_attested_false_is_not_provided_for, controller_law_with_attestation_does_not_refer, processor_not_on_behalf_is_not_a_processor, processor_unsure_is_not_decided, genetic_data_not_personal_is_not_genetic_data, biometric_data_without_identification_is_not_biometric, health_data_without_status_is_not_health_data, main_establishment_without_power_is_not_the_deciding_establishment, main_establishment_controller_without_place_is_not_central_administration, main_establishment_several_member_states_is_not_single, main_establishment_processor_without_obligations_has_no_place, enterprise_wrong_form_is_not_an_enterprise, group_not_controlled_is_not_a_group, authority_none_is_not_concerned, authority_not_established_is_not_point_a, cross_border_neither_is_not_cross_border, objection_not_to_draft_decision_is_not_relevant_and_reasoned, objection_significance_unsure_is_not_decided]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
