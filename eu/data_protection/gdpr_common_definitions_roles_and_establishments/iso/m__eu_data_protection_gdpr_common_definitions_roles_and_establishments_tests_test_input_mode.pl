% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_gdpr_common_definitions_roles_and_establishments, [gdpr_common_definitions_roles_and_establishments_status/2, gdpr_common_definitions_roles_and_establishments_status_values/1, party_is_controller/2, party_is_processor/2, genetic_data/2, biometric_data/2, data_concerning_health/2, main_establishment/2, enterprise/2, group_of_undertakings/2, supervisory_authority_concerned/2, cross_border_processing/2, relevant_and_reasoned_objection/2, roles_and_establishments_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_kernel, [gdpr_common_definitions_roles_and_establishments_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_fixtures, [gdpr_common_definitions_roles_and_establishments_profile_for/2]).

test(status_holds_with_the_verdict_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    gdpr_common_definitions_roles_and_establishments_status(Profile, classified).
test(a_malformed_profile_is_rejected_with_the_verdict_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(malformed_profile, Profile),
    gdpr_common_definitions_roles_and_establishments_status(Profile, rejected).
test(controller_by_judgement_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_judgement, Profile),
    party_is_controller(Profile, definition_answer(met, determines_purposes_and_means, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_by_law_attested_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_law_attested, Profile),
    party_is_controller(Profile, definition_answer(met, provided_for_by_law, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_by_law_attested_false_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_law_attested_false, Profile),
    party_is_controller(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_outside_fact_absent_refers_before_the_unsure_judgement_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_law_not_attested, Profile),
    party_is_controller(Profile, definition_answer(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_4_7), cite(union_or_member_state_law_providing_for_controller)), [resolution(cite(union_or_member_state_law_providing_for_controller), not_attempted), inputs_relied_on([party_determines_purposes_and_means - unsure, purposes_and_means_determined_by_law - true])]), none, [cite(eu_reg_2016_679_art_4_7), cite(union_or_member_state_law_providing_for_controller)])).
test(controller_nothing_given_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_nothing_given, Profile),
    party_is_controller(Profile, definition_answer(indeterminate([party_determines_purposes_and_means, purposes_and_means_determined_by_law]), none, [cite(eu_reg_2016_679_art_4_7)])).
test(processor_on_behalf_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(processor_on_behalf, Profile),
    party_is_processor(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_8)])).
test(processor_unsure_refers_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(processor_unsure, Profile),
    party_is_processor(Profile, definition_answer(needs_legal_review(open_textured(party_processes_on_behalf_of_controller, cite(eu_reg_2016_679_art_4_8)), [inputs_relied_on([party_processes_on_behalf_of_controller - unsure])]), none, [cite(eu_reg_2016_679_art_4_8)])).
test(genetic_data_present_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(genetic_data_present, Profile),
    genetic_data(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_13)])).
test(genetic_data_not_personal_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(genetic_data_not_personal, Profile),
    genetic_data(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_13)])).
test(personal_data_unsure_refers_with_point_one_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(genetic_data_personal_data_unsure, Profile),
    genetic_data(Profile, definition_answer(needs_legal_review(open_textured(data_are_personal_data, cite(eu_reg_2016_679_art_4_1)), [inputs_relied_on([data_are_personal_data - unsure])]), none, [cite(eu_reg_2016_679_art_4_1)])).
test(biometric_data_present_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(biometric_data_present, Profile),
    biometric_data(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_14)])).
test(biometric_data_no_unique_identification_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(biometric_data_no_unique_identification, Profile),
    biometric_data(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_14)])).
test(health_data_present_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(health_data_present, Profile),
    data_concerning_health(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_15)])).
test(health_data_no_health_status_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(health_data_no_health_status, Profile),
    data_concerning_health(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_15)])).
test(main_establishment_deciding_establishment_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_deciding_establishment, Profile),
    main_establishment(Profile, definition_answer(met, establishment_taking_decisions, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_controller_central_administration_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_controller_central_administration, Profile),
    main_establishment(Profile, definition_answer(met, central_administration, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_controller_no_place_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_controller_no_place, Profile),
    main_establishment(Profile, definition_answer(not_met, no_main_establishment_identified, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_single_member_state_without_role_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_single_member_state, Profile),
    main_establishment(Profile, definition_answer(not_met, not_established_in_more_than_one_member_state, [cite(eu_reg_2016_679_art_4_16)])).
test(main_establishment_power_unsure_administration_absent_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_power_unsure_administration_absent, Profile),
    main_establishment(Profile, definition_answer(indeterminate([central_administration_in_union]), none, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_power_unsure_administration_given_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_power_unsure_administration_given, Profile),
    main_establishment(Profile, definition_answer(needs_legal_review(open_textured(other_establishment_can_have_decisions_implemented, cite(eu_reg_2016_679_art_4_16_a)), [inputs_relied_on([decisions_taken_in_other_union_establishment - true, other_establishment_can_have_decisions_implemented - unsure])]), none, [cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_processor_central_administration_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_processor_central_administration, Profile),
    main_establishment(Profile, definition_answer(met, central_administration, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_b)])).
test(main_establishment_processor_main_processing_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_processor_main_processing, Profile),
    main_establishment(Profile, definition_answer(met, establishment_of_main_processing_activities, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_b)])).
test(main_establishment_processor_no_place_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_processor_no_place, Profile),
    main_establishment(Profile, definition_answer(not_met, no_main_establishment_identified, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_b)])).
test(enterprise_engaged_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(enterprise_engaged, Profile),
    enterprise(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_18)])).
test(enterprise_wrong_form_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(enterprise_wrong_form, Profile),
    enterprise(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_18)])).
test(group_controlled_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(group_controlled, Profile),
    group_of_undertakings(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_19)])).
test(group_not_controlled_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(group_not_controlled, Profile),
    group_of_undertakings(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_19)])).
test(authority_point_a_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(authority_point_a, Profile),
    supervisory_authority_concerned(Profile, definition_answer(met, point_a, [cite(eu_reg_2016_679_art_4_22), cite(eu_reg_2016_679_art_4_22_a)])).
test(authority_point_b_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(authority_point_b, Profile),
    supervisory_authority_concerned(Profile, definition_answer(met, point_b, [cite(eu_reg_2016_679_art_4_22), cite(eu_reg_2016_679_art_4_22_b)])).
test(authority_point_c_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(authority_point_c, Profile),
    supervisory_authority_concerned(Profile, definition_answer(met, point_c, [cite(eu_reg_2016_679_art_4_22), cite(eu_reg_2016_679_art_4_22_c)])).
test(authority_none_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(authority_none, Profile),
    supervisory_authority_concerned(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_22)])).
test(cross_border_point_a_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(cross_border_point_a, Profile),
    cross_border_processing(Profile, definition_answer(met, point_a, [cite(eu_reg_2016_679_art_4_23), cite(eu_reg_2016_679_art_4_23_a)])).
test(cross_border_point_b_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(cross_border_point_b, Profile),
    cross_border_processing(Profile, definition_answer(met, point_b, [cite(eu_reg_2016_679_art_4_23), cite(eu_reg_2016_679_art_4_23_b)])).
test(cross_border_neither_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(cross_border_neither, Profile),
    cross_border_processing(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_23)])).
test(cross_border_lists_every_missing_key_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(cross_border_list_all_missing, Profile),
    cross_border_processing(Profile, definition_answer(indeterminate([established_in_more_than_one_member_state, processing_in_context_of_single_union_establishment, substantially_affects_data_subjects_in_more_than_one_member_state]), none, [cite(eu_reg_2016_679_art_4_23)])).
test(objection_relevant_and_reasoned_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(objection_relevant_and_reasoned, Profile),
    relevant_and_reasoned_objection(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_24)])).
test(objection_not_to_draft_decision_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(objection_not_to_draft_decision, Profile),
    relevant_and_reasoned_objection(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_24)])).
test(objection_significance_unsure_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(objection_significance_unsure, Profile),
    relevant_and_reasoned_objection(Profile, definition_answer(needs_legal_review(open_textured(objection_demonstrates_significance_of_risks, cite(eu_reg_2016_679_art_4_24)), [inputs_relied_on([objection_to_draft_decision - true, objection_concerns_infringement_or_envisaged_action - true, objection_demonstrates_significance_of_risks - unsure])]), none, [cite(eu_reg_2016_679_art_4_24)])).
test(malformed_profile_answers_main_establishment_with_its_problems_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(malformed_profile, Profile),
    main_establishment(Profile, definition_answer(input_problems([duplicate_key(party_role), unknown_key(colour)]), none, [])).
test(malformed_profile_answers_an_unrelated_relation_with_its_problems_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(malformed_profile, Profile),
    enterprise(Profile, definition_answer(input_problems([duplicate_key(party_role), unknown_key(colour)]), none, [])).
test(outside_fact_as_given_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_by_law_attested, Profile),
    roles_and_establishments_outside_facts(Profile, [outside_fact(party_provided_for_as_controller_by_law, attested(true, attestation(by, at, reason, none)))]).
test(outside_fact_absent_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(controller_nothing_given, Profile),
    roles_and_establishments_outside_facts(Profile, [outside_fact(party_provided_for_as_controller_by_law, absent)]).
test(outside_facts_of_a_malformed_profile_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(malformed_profile, Profile),
    roles_and_establishments_outside_facts(Profile, input_problems([duplicate_key(party_role), unknown_key(colour)])).
test(a_full_profile_has_no_problem_bound) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, []).
test(a_crisp_key_given_unsure_is_wrong_type_bound) :-
    gdpr_common_definitions_roles_and_establishments_input_problems([attribute(purposes_and_means_determined_by_law, unsure)], [wrong_type(purposes_and_means_determined_by_law)]).
test(a_judgement_key_given_another_atom_is_wrong_type_bound) :-
    gdpr_common_definitions_roles_and_establishments_input_problems([attribute(entity_engaged_in_economic_activity, perhaps)], [wrong_type(entity_engaged_in_economic_activity)]).
test(a_party_role_outside_its_enum_is_wrong_type_bound) :-
    gdpr_common_definitions_roles_and_establishments_input_problems([attribute(party_role, representative)], [wrong_type(party_role)]).
test(an_outside_fact_given_bare_is_wrong_type_bound) :-
    gdpr_common_definitions_roles_and_establishments_input_problems([attribute(party_provided_for_as_controller_by_law, true)], [wrong_type(party_provided_for_as_controller_by_law)]).
test(a_duplicate_key_is_never_also_wrong_type_bound) :-
    gdpr_common_definitions_roles_and_establishments_input_problems([attribute(complaint_lodged_with_authority, maybe), attribute(complaint_lodged_with_authority, true)], [duplicate_key(complaint_lodged_with_authority)]).
test(an_unbound_key_is_named_as_given) :-
    gdpr_common_definitions_roles_and_establishments_input_problems([attribute(UnboundKey, anything)], Problems),
    Problems = [unknown_key(NamedKey)],
    NamedKey == UnboundKey.
test(a_term_that_is_not_an_attribute_list_is_wrong_type_bound) :-
    gdpr_common_definitions_roles_and_establishments_input_problems(profile, [wrong_type(profile)]).

test(every_other_bound_status_is_rejected, fail) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    gdpr_common_definitions_roles_and_establishments_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, classified),
    gdpr_common_definitions_roles_and_establishments_status(Profile, Other).

cp_test_names([status_holds_with_the_verdict_bound, a_malformed_profile_is_rejected_with_the_verdict_bound, controller_by_judgement_bound, controller_by_law_attested_bound, controller_by_law_attested_false_bound, controller_outside_fact_absent_refers_before_the_unsure_judgement_bound, controller_nothing_given_bound, processor_on_behalf_bound, processor_unsure_refers_bound, genetic_data_present_bound, genetic_data_not_personal_bound, personal_data_unsure_refers_with_point_one_bound, biometric_data_present_bound, biometric_data_no_unique_identification_bound, health_data_present_bound, health_data_no_health_status_bound, main_establishment_deciding_establishment_bound, main_establishment_controller_central_administration_bound, main_establishment_controller_no_place_bound, main_establishment_single_member_state_without_role_bound, main_establishment_power_unsure_administration_absent_bound, main_establishment_power_unsure_administration_given_bound, main_establishment_processor_central_administration_bound, main_establishment_processor_main_processing_bound, main_establishment_processor_no_place_bound, enterprise_engaged_bound, enterprise_wrong_form_bound, group_controlled_bound, group_not_controlled_bound, authority_point_a_bound, authority_point_b_bound, authority_point_c_bound, authority_none_bound, cross_border_point_a_bound, cross_border_point_b_bound, cross_border_neither_bound, cross_border_lists_every_missing_key_bound, objection_relevant_and_reasoned_bound, objection_not_to_draft_decision_bound, objection_significance_unsure_bound, malformed_profile_answers_main_establishment_with_its_problems_bound, malformed_profile_answers_an_unrelated_relation_with_its_problems_bound, outside_fact_as_given_bound, outside_fact_absent_bound, outside_facts_of_a_malformed_profile_bound, a_full_profile_has_no_problem_bound, a_crisp_key_given_unsure_is_wrong_type_bound, a_judgement_key_given_another_atom_is_wrong_type_bound, a_party_role_outside_its_enum_is_wrong_type_bound, an_outside_fact_given_bare_is_wrong_type_bound, a_duplicate_key_is_never_also_wrong_type_bound, an_unbound_key_is_named_as_given, a_term_that_is_not_an_attribute_list_is_wrong_type_bound]).
cp_test_fail_names([every_other_bound_status_is_rejected]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
