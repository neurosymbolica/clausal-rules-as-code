% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_tests_test_queries, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_queries, [gdpr_common_definitions_roles_and_establishments_profile_keys/1, gdpr_common_definitions_roles_and_establishments_what_if/4]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_kernel, [gdpr_common_definitions_roles_and_establishments_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_fixtures, [gdpr_common_definitions_roles_and_establishments_profile_for/2]).

test(profile_keys_are_the_contract_keys) :-
    gdpr_common_definitions_roles_and_establishments_profile_keys(ProfileKeys),
    ProfileKeys == [data_are_personal_data, party_determines_purposes_and_means, purposes_and_means_determined_by_law, party_provided_for_as_controller_by_law, party_processes_on_behalf_of_controller, data_relate_to_genetic_characteristics_giving_unique_information, data_result_from_technical_processing_allowing_unique_identification, data_relate_to_health_and_reveal_health_status, party_role, established_in_more_than_one_member_state, central_administration_in_union, decisions_taken_in_other_union_establishment, other_establishment_can_have_decisions_implemented, processor_subject_to_specific_obligations, entity_is_person_partnership_or_association, entity_engaged_in_economic_activity, controlling_undertaking_and_controlled_undertakings, party_established_in_authority_member_state, data_subjects_in_authority_member_state_substantially_affected, complaint_lodged_with_authority, processing_in_context_of_establishments_in_more_than_one_member_state, processing_in_context_of_single_union_establishment, substantially_affects_data_subjects_in_more_than_one_member_state, objection_to_draft_decision, objection_concerns_infringement_or_envisaged_action, objection_demonstrates_significance_of_risks].
test(the_re_exported_input_check_answers) :-
    gdpr_common_definitions_roles_and_establishments_input_problems([attribute(colour, red)], [unknown_key(colour)]).
test(what_if_flips_an_enterprise_to_met) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(enterprise_wrong_form, Profile),
    gdpr_common_definitions_roles_and_establishments_what_if(definition(enterprise, Profile), entity_is_person_partnership_or_association, true, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_18)])).
test(what_if_adds_a_missing_key) :-
    gdpr_common_definitions_roles_and_establishments_what_if(definition(group_of_undertakings, []), controlling_undertaking_and_controlled_undertakings, true, definition_answer(met, none, [cite(eu_reg_2016_679_art_4_19)])).
test(what_if_supplies_the_administration_then_refers_the_judgement) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(main_establishment_power_unsure_administration_absent, Profile),
    gdpr_common_definitions_roles_and_establishments_what_if(definition(main_establishment, Profile), central_administration_in_union, true, definition_answer(needs_legal_review(open_textured(other_establishment_can_have_decisions_implemented, cite(eu_reg_2016_679_art_4_16_a)), [inputs_relied_on([decisions_taken_in_other_union_establishment - true, other_establishment_can_have_decisions_implemented - unsure])]), none, [cite(eu_reg_2016_679_art_4_16_a)])).
test(what_if_attests_the_outside_fact) :-
    gdpr_common_definitions_roles_and_establishments_what_if(definition(party_is_controller, [attribute(party_determines_purposes_and_means, false), attribute(purposes_and_means_determined_by_law, true)]), party_provided_for_as_controller_by_law, attested(true, attestation(by, at, reason, none)), definition_answer(met, provided_for_by_law, [cite(eu_reg_2016_679_art_4_7)])).
test(what_if_replaces_every_copy_of_a_duplicated_key) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(malformed_profile, Profile),
    gdpr_common_definitions_roles_and_establishments_what_if(definition(main_establishment, Profile), party_role, controller, definition_answer(input_problems([unknown_key(colour)]), none, [])).
test(what_if_with_a_wrong_value_reports_it) :-
    gdpr_common_definitions_roles_and_establishments_what_if(definition(cross_border_processing, []), established_in_more_than_one_member_state, unsure, definition_answer(input_problems([wrong_type(established_in_more_than_one_member_state)]), none, [])).
test(what_if_on_a_non_list_answers_as_given) :-
    gdpr_common_definitions_roles_and_establishments_what_if(definition(party_is_processor, not_a_profile), party_processes_on_behalf_of_controller, true, definition_answer(input_problems([wrong_type(profile)]), none, [])).
test(what_if_gives_exactly_one_answer_per_relation) :-
    gdpr_common_definitions_roles_and_establishments_profile_for(every_key_true, Profile),
    findall(Answer, gdpr_common_definitions_roles_and_establishments_what_if(definition(supervisory_authority_concerned, Profile), party_established_in_authority_member_state, false, Answer), Answers),
    Answers == [definition_answer(met, point_b, [cite(eu_reg_2016_679_art_4_22), cite(eu_reg_2016_679_art_4_22_b)])].
test(the_result_terms_destructure) :-
    Answer = definition_answer(indeterminate([party_role]), none, [cite(eu_reg_2016_679_art_4_16)]),
    Answer = definition_answer(indeterminate(MissingKeys), Ground, Citations),
    MissingKeys == [party_role],
    Ground == none,
    Citations == [cite(eu_reg_2016_679_art_4_16)].

test(what_if_does_not_answer_for_an_unknown_relation, fail) :-
    gdpr_common_definitions_roles_and_establishments_what_if(definition(representative, []), party_role, controller, _).

cp_test_names([profile_keys_are_the_contract_keys, the_re_exported_input_check_answers, what_if_flips_an_enterprise_to_met, what_if_adds_a_missing_key, what_if_supplies_the_administration_then_refers_the_judgement, what_if_attests_the_outside_fact, what_if_replaces_every_copy_of_a_duplicated_key, what_if_with_a_wrong_value_reports_it, what_if_on_a_non_list_answers_as_given, what_if_gives_exactly_one_answer_per_relation, the_result_terms_destructure]).
cp_test_fail_names([what_if_does_not_answer_for_an_unknown_relation]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
