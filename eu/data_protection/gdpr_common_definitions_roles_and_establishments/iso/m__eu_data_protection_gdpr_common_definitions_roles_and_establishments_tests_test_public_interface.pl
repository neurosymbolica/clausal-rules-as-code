% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_tests_test_public_interface, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(clausal_lists_extra, [last/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_gdpr_common_definitions_roles_and_establishments, [decide_gdpr_common_definitions_roles_and_establishments/2, gdpr_common_definitions_roles_and_establishments_status/2, gdpr_common_definitions_roles_and_establishments_checklist/2, gdpr_common_definitions_roles_and_establishments_decision_resolvable/1, gdpr_common_definitions_roles_and_establishments_status_values/1, party_is_controller/2, party_is_processor/2, genetic_data/2, biometric_data/2, data_concerning_health/2, main_establishment/2, enterprise/2, group_of_undertakings/2, supervisory_authority_concerned/2, cross_border_processing/2, relevant_and_reasoned_objection/2, roles_and_establishments_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_fixtures, [gdpr_common_definitions_roles_and_establishments_subject/1, gdpr_common_definitions_roles_and_establishments_profile_for/2, gdpr_common_definitions_roles_and_establishments_assess/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_queries, [gdpr_common_definitions_roles_and_establishments_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_kernel, [gdpr_common_definitions_roles_and_establishments_input_problems/2]).

profile(Subject, Profile) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(Subject, Profile).

relation_name(party_is_controller).
relation_name(party_is_processor).
relation_name(genetic_data).
relation_name(biometric_data).
relation_name(data_concerning_health).
relation_name(main_establishment).
relation_name(enterprise).
relation_name(group_of_undertakings).
relation_name(supervisory_authority_concerned).
relation_name(cross_border_processing).
relation_name(relevant_and_reasoned_objection).

answer_of(party_is_controller, Profile, Answer) :-
    party_is_controller(Profile, Answer).
answer_of(party_is_processor, Profile, Answer) :-
    party_is_processor(Profile, Answer).
answer_of(genetic_data, Profile, Answer) :-
    genetic_data(Profile, Answer).
answer_of(biometric_data, Profile, Answer) :-
    biometric_data(Profile, Answer).
answer_of(data_concerning_health, Profile, Answer) :-
    data_concerning_health(Profile, Answer).
answer_of(main_establishment, Profile, Answer) :-
    main_establishment(Profile, Answer).
answer_of(enterprise, Profile, Answer) :-
    enterprise(Profile, Answer).
answer_of(group_of_undertakings, Profile, Answer) :-
    group_of_undertakings(Profile, Answer).
answer_of(supervisory_authority_concerned, Profile, Answer) :-
    supervisory_authority_concerned(Profile, Answer).
answer_of(cross_border_processing, Profile, Answer) :-
    cross_border_processing(Profile, Answer).
answer_of(relevant_and_reasoned_objection, Profile, Answer) :-
    relevant_and_reasoned_objection(Profile, Answer).

test(controller_by_judgement_is_met) :-
    profile(controller_by_judgement, Profile),
    party_is_controller(Profile, definition_answer(met, determines_purposes_and_means, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_neither_way_is_not_met) :-
    profile(controller_neither_way, Profile),
    party_is_controller(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_by_law_attested_is_met) :-
    profile(controller_by_law_attested, Profile),
    party_is_controller(Profile, definition_answer(met, provided_for_by_law, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_by_law_attested_false_is_not_met) :-
    profile(controller_by_law_attested_false, Profile),
    party_is_controller(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_7)])).
test(controller_by_law_not_attested_refers_to_the_law) :-
    profile(controller_by_law_not_attested, Profile),
    party_is_controller(Profile, definition_answer(needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_4_7), cite(union_or_member_state_law_providing_for_controller)), [resolution(cite(union_or_member_state_law_providing_for_controller), not_attempted), inputs_relied_on([party_determines_purposes_and_means - unsure, purposes_and_means_determined_by_law - true])]), none, [cite(eu_reg_2016_679_art_4_7), cite(union_or_member_state_law_providing_for_controller)])).
test(controller_nothing_given_lists_every_missing_key) :-
    profile(controller_nothing_given, Profile),
    party_is_controller(Profile, definition_answer(indeterminate([party_determines_purposes_and_means, purposes_and_means_determined_by_law]), none, [cite(eu_reg_2016_679_art_4_7)])).
test(processor_on_behalf_is_met) :-
    profile(processor_on_behalf, Profile),
    party_is_processor(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_8)])).
test(processor_not_on_behalf_is_not_met) :-
    profile(processor_not_on_behalf, Profile),
    party_is_processor(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_8)])).
test(processor_unsure_goes_to_a_lawyer) :-
    profile(processor_unsure, Profile),
    party_is_processor(Profile, definition_answer(needs_legal_review(open_textured(party_processes_on_behalf_of_controller, cite(eu_reg_2016_679_art_4_8)), [inputs_relied_on([party_processes_on_behalf_of_controller - unsure])]), none, [cite(eu_reg_2016_679_art_4_8)])).
test(genetic_data_present_is_met) :-
    profile(genetic_data_present, Profile),
    genetic_data(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_13)])).
test(genetic_data_not_personal_is_not_met) :-
    profile(genetic_data_not_personal, Profile),
    genetic_data(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_13)])).
test(genetic_data_unsure_personal_data_refers_with_point_one) :-
    profile(genetic_data_personal_data_unsure, Profile),
    genetic_data(Profile, definition_answer(needs_legal_review(open_textured(data_are_personal_data, cite(eu_reg_2016_679_art_4_1)), [inputs_relied_on([data_are_personal_data - unsure])]), none, [cite(eu_reg_2016_679_art_4_1)])).
test(biometric_data_present_is_met) :-
    profile(biometric_data_present, Profile),
    biometric_data(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_14)])).
test(biometric_data_no_unique_identification_is_not_met) :-
    profile(biometric_data_no_unique_identification, Profile),
    biometric_data(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_14)])).
test(health_data_present_is_met) :-
    profile(health_data_present, Profile),
    data_concerning_health(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_15)])).
test(health_data_no_health_status_is_not_met) :-
    profile(health_data_no_health_status, Profile),
    data_concerning_health(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_15)])).
test(main_establishment_deciding_establishment_is_met) :-
    profile(main_establishment_deciding_establishment, Profile),
    main_establishment(Profile, definition_answer(met, establishment_taking_decisions, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_controller_central_administration_is_met) :-
    profile(main_establishment_controller_central_administration, Profile),
    main_establishment(Profile, definition_answer(met, central_administration, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_controller_no_place_is_not_met) :-
    profile(main_establishment_controller_no_place, Profile),
    main_establishment(Profile, definition_answer(not_met, no_main_establishment_identified, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_single_member_state_is_not_met) :-
    profile(main_establishment_single_member_state, Profile),
    main_establishment(Profile, definition_answer(not_met, not_established_in_more_than_one_member_state, [cite(eu_reg_2016_679_art_4_16)])).
test(main_establishment_asks_for_central_administration_first) :-
    profile(main_establishment_power_unsure_administration_absent, Profile),
    main_establishment(Profile, definition_answer(indeterminate([central_administration_in_union]), none, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_refers_the_power_to_implement) :-
    profile(main_establishment_power_unsure_administration_given, Profile),
    main_establishment(Profile, definition_answer(needs_legal_review(open_textured(other_establishment_can_have_decisions_implemented, cite(eu_reg_2016_679_art_4_16_a)), [inputs_relied_on([decisions_taken_in_other_union_establishment - true, other_establishment_can_have_decisions_implemented - unsure])]), none, [cite(eu_reg_2016_679_art_4_16_a)])).
test(main_establishment_processor_central_administration_is_met) :-
    profile(main_establishment_processor_central_administration, Profile),
    main_establishment(Profile, definition_answer(met, central_administration, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_b)])).
test(main_establishment_processor_main_processing_is_met) :-
    profile(main_establishment_processor_main_processing, Profile),
    main_establishment(Profile, definition_answer(met, establishment_of_main_processing_activities, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_b)])).
test(main_establishment_processor_no_place_is_not_met) :-
    profile(main_establishment_processor_no_place, Profile),
    main_establishment(Profile, definition_answer(not_met, no_main_establishment_identified, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_b)])).
test(enterprise_engaged_is_met) :-
    profile(enterprise_engaged, Profile),
    enterprise(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_18)])).
test(enterprise_wrong_form_is_not_met) :-
    profile(enterprise_wrong_form, Profile),
    enterprise(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_18)])).
test(group_controlled_is_met) :-
    profile(group_controlled, Profile),
    group_of_undertakings(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_19)])).
test(group_not_controlled_is_not_met) :-
    profile(group_not_controlled, Profile),
    group_of_undertakings(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_19)])).
test(authority_point_a_is_met) :-
    profile(authority_point_a, Profile),
    supervisory_authority_concerned(Profile, definition_answer(met, point_a, [cite(eu_reg_2016_679_art_4_22), cite(eu_reg_2016_679_art_4_22_a)])).
test(authority_point_b_is_met) :-
    profile(authority_point_b, Profile),
    supervisory_authority_concerned(Profile, definition_answer(met, point_b, [cite(eu_reg_2016_679_art_4_22), cite(eu_reg_2016_679_art_4_22_b)])).
test(authority_point_c_is_met) :-
    profile(authority_point_c, Profile),
    supervisory_authority_concerned(Profile, definition_answer(met, point_c, [cite(eu_reg_2016_679_art_4_22), cite(eu_reg_2016_679_art_4_22_c)])).
test(authority_none_is_not_met) :-
    profile(authority_none, Profile),
    supervisory_authority_concerned(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_22)])).
test(cross_border_point_a_is_met) :-
    profile(cross_border_point_a, Profile),
    cross_border_processing(Profile, definition_answer(met, point_a, [cite(eu_reg_2016_679_art_4_23), cite(eu_reg_2016_679_art_4_23_a)])).
test(cross_border_point_b_is_met) :-
    profile(cross_border_point_b, Profile),
    cross_border_processing(Profile, definition_answer(met, point_b, [cite(eu_reg_2016_679_art_4_23), cite(eu_reg_2016_679_art_4_23_b)])).
test(cross_border_neither_is_not_met) :-
    profile(cross_border_neither, Profile),
    cross_border_processing(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_23)])).
test(cross_border_lists_every_missing_key) :-
    profile(cross_border_list_all_missing, Profile),
    cross_border_processing(Profile, definition_answer(indeterminate([established_in_more_than_one_member_state, processing_in_context_of_single_union_establishment, substantially_affects_data_subjects_in_more_than_one_member_state]), none, [cite(eu_reg_2016_679_art_4_23)])).
test(objection_relevant_and_reasoned_is_met) :-
    profile(objection_relevant_and_reasoned, Profile),
    relevant_and_reasoned_objection(Profile, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_24)])).
test(objection_not_to_draft_decision_is_not_met) :-
    profile(objection_not_to_draft_decision, Profile),
    relevant_and_reasoned_objection(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_24)])).
test(objection_significance_unsure_goes_to_a_lawyer) :-
    profile(objection_significance_unsure, Profile),
    relevant_and_reasoned_objection(Profile, definition_answer(needs_legal_review(open_textured(objection_demonstrates_significance_of_risks, cite(eu_reg_2016_679_art_4_24)), [inputs_relied_on([objection_to_draft_decision - true, objection_concerns_infringement_or_envisaged_action - true, objection_demonstrates_significance_of_risks - unsure])]), none, [cite(eu_reg_2016_679_art_4_24)])).
test(malformed_profile_names_its_problems) :-
    profile(malformed_profile, Profile),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, [duplicate_key(party_role), unknown_key(colour)]).
test(malformed_profile_is_answered_only_with_its_problems) :-
    profile(malformed_profile, Profile),
    findall(Relation - Answer, (relation_name(Relation), answer_of(Relation, Profile, Answer)), Rows),
    findall(Answer, member(_ - Answer, Rows), Answers),
    sort(Answers, [definition_answer(input_problems([duplicate_key(party_role), unknown_key(colour)]), none, [])]),
    length(Rows, 11).
test(malformed_profile_outside_facts_report_the_problems) :-
    profile(malformed_profile, Profile),
    roles_and_establishments_outside_facts(Profile, input_problems([duplicate_key(party_role), unknown_key(colour)])).
test(a_good_profile_has_no_problem) :-
    profile(every_key_true, Profile),
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, []).
test(outside_fact_attested_is_copied) :-
    profile(controller_by_law_attested, Profile),
    roles_and_establishments_outside_facts(Profile, [outside_fact(party_provided_for_as_controller_by_law, attested(true, attestation(by, at, reason, none)))]).
test(outside_fact_absent_is_marked_absent) :-
    profile(controller_by_law_not_attested, Profile),
    roles_and_establishments_outside_facts(Profile, [outside_fact(party_provided_for_as_controller_by_law, absent)]).
test(outside_fact_with_url_evidence_is_copied_and_met) :-
    Profile = [attribute(party_determines_purposes_and_means, false), attribute(purposes_and_means_determined_by_law, true), attribute(party_provided_for_as_controller_by_law, attested(true, attestation(host, attested_at, statute_names_party, url(statute_link, retrieved_at))))],
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, []),
    roles_and_establishments_outside_facts(Profile, [outside_fact(party_provided_for_as_controller_by_law, attested(true, attestation(host, attested_at, statute_names_party, url(statute_link, retrieved_at))))]),
    party_is_controller(Profile, definition_answer(met, provided_for_by_law, [cite(eu_reg_2016_679_art_4_7)])).
test(outside_fact_with_document_evidence_is_copied_and_not_met) :-
    Profile = [attribute(party_determines_purposes_and_means, false), attribute(purposes_and_means_determined_by_law, true), attribute(party_provided_for_as_controller_by_law, attested(false, attestation(host, attested_at, statute_names_another, document(upload_identifier, sha_digest))))],
    gdpr_common_definitions_roles_and_establishments_input_problems(Profile, []),
    roles_and_establishments_outside_facts(Profile, [outside_fact(party_provided_for_as_controller_by_law, attested(false, attestation(host, attested_at, statute_names_another, document(upload_identifier, sha_digest))))]),
    party_is_controller(Profile, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_7)])).
test(provenance_item_follows_the_pairs_and_destructures) :-
    Context = [inputs_relied_on([party_processes_on_behalf_of_controller - unsure, provenance(processor_on_behalf, [cite(eu_reg_2016_679_art_4_8)])])],
    Context = [inputs_relied_on(Items)],
    last(Items, provenance(Clause, Citations)),
    Clause == processor_on_behalf,
    Citations == [cite(eu_reg_2016_679_art_4_8)],
    profile(processor_unsure, Profile),
    party_is_processor(Profile, definition_answer(needs_legal_review(open_textured(party_processes_on_behalf_of_controller, cite(eu_reg_2016_679_art_4_8)), [inputs_relied_on(Pairs)]), none, _)),
    append(Pairs, [provenance(Clause, Citations)], Items).
test(every_key_true_meets_the_first_ways) :-
    profile(every_key_true, Profile),
    party_is_controller(Profile, definition_answer(met, determines_purposes_and_means, _)),
    main_establishment(Profile, definition_answer(met, establishment_taking_decisions, _)),
    supervisory_authority_concerned(Profile, definition_answer(met, point_a, _)),
    cross_border_processing(Profile, definition_answer(met, point_a, _)).
test(well_formed_subject_is_classified) :-
    gdpr_common_definitions_roles_and_establishments_assess(processor_on_behalf, gdpr_common_definitions_roles_and_establishments_verdict(classified, [_|_])).
test(malformed_subject_is_rejected) :-
    gdpr_common_definitions_roles_and_establishments_assess(malformed_profile, gdpr_common_definitions_roles_and_establishments_verdict(rejected, [])).
test(status_is_a_facade_status_value) :-
    profile(enterprise_engaged, Profile),
    gdpr_common_definitions_roles_and_establishments_status(Profile, classified),
    gdpr_common_definitions_roles_and_establishments_status_values(StatusValues),
    member(classified, StatusValues).
test(every_subject_resolves_once) :-
    findall(Subject - Status, (gdpr_common_definitions_roles_and_establishments_subject(Subject), gdpr_common_definitions_roles_and_establishments_assess(Subject, gdpr_common_definitions_roles_and_establishments_verdict(Status, _))), Rows),
    findall(Subject, gdpr_common_definitions_roles_and_establishments_subject(Subject), Subjects),
    length(Rows, Count),
    length(Subjects, Count),
    findall(Status, member(_ - Status, Rows), Statuses),
    sort(Statuses, [classified, rejected]).
test(every_relation_gives_exactly_one_answer_for_every_subject) :-
    findall(Count, (gdpr_common_definitions_roles_and_establishments_subject(Subject), profile(Subject, Profile), relation_name(Relation), findall(Answer, answer_of(Relation, Profile, Answer), Answers), length(Answers, Count)), Counts),
    sort(Counts, [1]).
test(checklist_is_non_empty_and_cites_each_item) :-
    profile(processor_on_behalf, Profile),
    gdpr_common_definitions_roles_and_establishments_decision_resolvable(Profile),
    gdpr_common_definitions_roles_and_establishments_checklist(Profile, [_|_]),
    gdpr_common_definitions_roles_and_establishments_checklist(Profile, Items),
    length(Items, 11),
    member(item(party_is_processor, met, [cite(eu_reg_2016_679_art_4_8)]), Items),
    findall(Citations, (member(item(_, _, Citations), Items), Citations = [cite(_)|_]), Cited),
    length(Cited, 11).
test(checklist_near_miss_item_is_not_met) :-
    profile(processor_not_on_behalf, Profile),
    gdpr_common_definitions_roles_and_establishments_checklist(Profile, Items),
    member(item(party_is_processor, not_met, [cite(eu_reg_2016_679_art_4_8)]), Items).
test(what_if_flips_the_near_miss_to_met) :-
    profile(processor_not_on_behalf, Profile),
    gdpr_common_definitions_roles_and_establishments_what_if(definition(party_is_processor, Profile), party_processes_on_behalf_of_controller, true, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_8)])).
test(what_if_flips_the_positive_to_not_met) :-
    profile(enterprise_engaged, Profile),
    gdpr_common_definitions_roles_and_establishments_what_if(definition(enterprise, Profile), entity_is_person_partnership_or_association, false, definition_answer(not_met, none, [cite(eu_reg_2016_679_art_4_18)])).
test(what_if_supplies_the_missing_central_administration) :-
    profile(main_establishment_power_unsure_administration_absent, Profile),
    gdpr_common_definitions_roles_and_establishments_what_if(definition(main_establishment, Profile), central_administration_in_union, true, definition_answer(needs_legal_review(open_textured(other_establishment_can_have_decisions_implemented, _), _), none, _)).

test(controller_neither_way_is_not_met_as_met, fail) :-
    profile(controller_neither_way, Profile),
    party_is_controller(Profile, definition_answer(met, _, _)).
test(controller_by_law_attested_false_is_not_met_as_met, fail) :-
    profile(controller_by_law_attested_false, Profile),
    party_is_controller(Profile, definition_answer(met, _, _)).
test(processor_not_on_behalf_is_not_met_as_met, fail) :-
    profile(processor_not_on_behalf, Profile),
    party_is_processor(Profile, definition_answer(met, _, _)).
test(genetic_data_not_personal_is_not_met_as_met, fail) :-
    profile(genetic_data_not_personal, Profile),
    genetic_data(Profile, definition_answer(met, _, _)).
test(biometric_data_no_unique_identification_is_not_met_as_met, fail) :-
    profile(biometric_data_no_unique_identification, Profile),
    biometric_data(Profile, definition_answer(met, _, _)).
test(health_data_no_health_status_is_not_met_as_met, fail) :-
    profile(health_data_no_health_status, Profile),
    data_concerning_health(Profile, definition_answer(met, _, _)).
test(main_establishment_controller_no_place_is_not_met_as_met, fail) :-
    profile(main_establishment_controller_no_place, Profile),
    main_establishment(Profile, definition_answer(met, _, _)).
test(main_establishment_single_member_state_is_not_met_as_met, fail) :-
    profile(main_establishment_single_member_state, Profile),
    main_establishment(Profile, definition_answer(met, _, _)).
test(main_establishment_processor_no_place_is_not_met_as_met, fail) :-
    profile(main_establishment_processor_no_place, Profile),
    main_establishment(Profile, definition_answer(met, _, _)).
test(enterprise_wrong_form_is_not_met_as_met, fail) :-
    profile(enterprise_wrong_form, Profile),
    enterprise(Profile, definition_answer(met, _, _)).
test(group_not_controlled_is_not_met_as_met, fail) :-
    profile(group_not_controlled, Profile),
    group_of_undertakings(Profile, definition_answer(met, _, _)).
test(authority_none_is_not_met_as_met, fail) :-
    profile(authority_none, Profile),
    supervisory_authority_concerned(Profile, definition_answer(met, _, _)).
test(cross_border_neither_is_not_met_as_met, fail) :-
    profile(cross_border_neither, Profile),
    cross_border_processing(Profile, definition_answer(met, _, _)).
test(objection_not_to_draft_decision_is_not_met_as_met, fail) :-
    profile(objection_not_to_draft_decision, Profile),
    relevant_and_reasoned_objection(Profile, definition_answer(met, _, _)).
test(outside_fact_with_document_evidence_is_not_met_as_met, fail) :-
    Profile = [attribute(party_determines_purposes_and_means, false), attribute(purposes_and_means_determined_by_law, true), attribute(party_provided_for_as_controller_by_law, attested(false, attestation(host, attested_at, statute_names_another, document(upload_identifier, sha_digest))))],
    party_is_controller(Profile, definition_answer(met, _, _)).
test(malformed_subject_is_not_classified, fail) :-
    gdpr_common_definitions_roles_and_establishments_assess(malformed_profile, gdpr_common_definitions_roles_and_establishments_verdict(classified, _)).

cp_test_names([controller_by_judgement_is_met, controller_neither_way_is_not_met, controller_by_law_attested_is_met, controller_by_law_attested_false_is_not_met, controller_by_law_not_attested_refers_to_the_law, controller_nothing_given_lists_every_missing_key, processor_on_behalf_is_met, processor_not_on_behalf_is_not_met, processor_unsure_goes_to_a_lawyer, genetic_data_present_is_met, genetic_data_not_personal_is_not_met, genetic_data_unsure_personal_data_refers_with_point_one, biometric_data_present_is_met, biometric_data_no_unique_identification_is_not_met, health_data_present_is_met, health_data_no_health_status_is_not_met, main_establishment_deciding_establishment_is_met, main_establishment_controller_central_administration_is_met, main_establishment_controller_no_place_is_not_met, main_establishment_single_member_state_is_not_met, main_establishment_asks_for_central_administration_first, main_establishment_refers_the_power_to_implement, main_establishment_processor_central_administration_is_met, main_establishment_processor_main_processing_is_met, main_establishment_processor_no_place_is_not_met, enterprise_engaged_is_met, enterprise_wrong_form_is_not_met, group_controlled_is_met, group_not_controlled_is_not_met, authority_point_a_is_met, authority_point_b_is_met, authority_point_c_is_met, authority_none_is_not_met, cross_border_point_a_is_met, cross_border_point_b_is_met, cross_border_neither_is_not_met, cross_border_lists_every_missing_key, objection_relevant_and_reasoned_is_met, objection_not_to_draft_decision_is_not_met, objection_significance_unsure_goes_to_a_lawyer, malformed_profile_names_its_problems, malformed_profile_is_answered_only_with_its_problems, malformed_profile_outside_facts_report_the_problems, a_good_profile_has_no_problem, outside_fact_attested_is_copied, outside_fact_absent_is_marked_absent, outside_fact_with_url_evidence_is_copied_and_met, outside_fact_with_document_evidence_is_copied_and_not_met, provenance_item_follows_the_pairs_and_destructures, every_key_true_meets_the_first_ways, well_formed_subject_is_classified, malformed_subject_is_rejected, status_is_a_facade_status_value, every_subject_resolves_once, every_relation_gives_exactly_one_answer_for_every_subject, checklist_is_non_empty_and_cites_each_item, checklist_near_miss_item_is_not_met, what_if_flips_the_near_miss_to_met, what_if_flips_the_positive_to_not_met, what_if_supplies_the_missing_central_administration]).
cp_test_fail_names([controller_neither_way_is_not_met_as_met, controller_by_law_attested_false_is_not_met_as_met, processor_not_on_behalf_is_not_met_as_met, genetic_data_not_personal_is_not_met_as_met, biometric_data_no_unique_identification_is_not_met_as_met, health_data_no_health_status_is_not_met_as_met, main_establishment_controller_no_place_is_not_met_as_met, main_establishment_single_member_state_is_not_met_as_met, main_establishment_processor_no_place_is_not_met_as_met, enterprise_wrong_form_is_not_met_as_met, group_not_controlled_is_not_met_as_met, authority_none_is_not_met_as_met, cross_border_neither_is_not_met_as_met, objection_not_to_draft_decision_is_not_met_as_met, outside_fact_with_document_evidence_is_not_met_as_met, malformed_subject_is_not_classified]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
