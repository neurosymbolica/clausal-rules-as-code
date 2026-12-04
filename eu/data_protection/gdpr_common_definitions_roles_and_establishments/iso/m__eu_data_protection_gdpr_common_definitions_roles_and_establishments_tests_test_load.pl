% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_kernel, [gdpr_common_definitions_roles_and_establishments_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_common_definitions_roles_and_establishments_citations, [citation/2, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, gdpr_common_definitions_roles_and_establishments_input_problems([], Problems), Answers),
    Answers == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(data_are_personal_data, unsure), attribute(party_determines_purposes_and_means, true), attribute(purposes_and_means_determined_by_law, false), attribute(party_provided_for_as_controller_by_law, attested(true, attestation(host, at, reason, none))), attribute(party_role, controller)],
    findall(Problems, gdpr_common_definitions_roles_and_establishments_input_problems(Profile, Problems), Answers),
    Answers == [[]].
test(an_unbound_profile_is_not_an_attribute_list) :-
    findall(Problems, gdpr_common_definitions_roles_and_establishments_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_atom_is_not_an_attribute_list) :-
    gdpr_common_definitions_roles_and_establishments_input_problems(profile, [wrong_type(profile)]).
test(an_unknown_key_is_named) :-
    findall(Problems, gdpr_common_definitions_roles_and_establishments_input_problems([attribute(colour, true)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(unsure_is_the_wrong_type_for_a_crisp_key) :-
    findall(Problems, gdpr_common_definitions_roles_and_establishments_input_problems([attribute(purposes_and_means_determined_by_law, unsure)], Problems), Answers),
    Answers == [[wrong_type(purposes_and_means_determined_by_law)]].
test(unsure_is_the_right_type_for_a_judgement_key) :-
    gdpr_common_definitions_roles_and_establishments_input_problems([attribute(party_determines_purposes_and_means, unsure)], []).
test(a_repeated_key_is_a_duplicate_and_not_a_wrong_type) :-
    findall(Problems, gdpr_common_definitions_roles_and_establishments_input_problems([attribute(data_are_personal_data, true), attribute(data_are_personal_data, wrong)], Problems), Answers),
    Answers == [[duplicate_key(data_are_personal_data)]].
test(a_bare_outside_fact_is_the_wrong_type) :-
    gdpr_common_definitions_roles_and_establishments_input_problems([attribute(party_provided_for_as_controller_by_law, true)], [wrong_type(party_provided_for_as_controller_by_law)]).
test(an_unknown_party_role_is_the_wrong_type) :-
    gdpr_common_definitions_roles_and_establishments_input_problems([attribute(party_role, representative)], [wrong_type(party_role)]).
test(the_answer_term_carries_status_ground_and_citations) :-
    Answer = definition_answer(met, determines_purposes_and_means, [cite(eu_reg_2016_679_art_4_7)]),
    Answer = definition_answer(Status, Ground, Citations),
    Status == met,
    Ground == determines_purposes_and_means,
    Citations == [cite(eu_reg_2016_679_art_4_7)].
test(the_indeterminate_status_carries_its_missing_keys) :-
    Answer = definition_answer(indeterminate([central_administration_in_union]), none, [cite(eu_reg_2016_679_art_4_16), cite(eu_reg_2016_679_art_4_16_a)]),
    Answer = definition_answer(indeterminate(MissingKeys), Ground, _),
    MissingKeys == [central_administration_in_union],
    Ground == none.
test(the_referral_status_carries_reason_and_context) :-
    Status = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_4_7), cite(union_or_member_state_law_providing_for_controller)), [resolution(cite(union_or_member_state_law_providing_for_controller), not_attempted), inputs_relied_on([party_determines_purposes_and_means - false, purposes_and_means_determined_by_law - true])]),
    Status = needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, Resolution), inputs_relied_on(Pairs)]),
    Citation == cite(eu_reg_2016_679_art_4_7),
    Resolution == not_attempted,
    Pairs == [party_determines_purposes_and_means - false, purposes_and_means_determined_by_law - true].
test(the_outside_fact_item_destructures) :-
    Item = outside_fact(party_provided_for_as_controller_by_law, absent),
    Item = outside_fact(Key, Attested),
    Key == party_provided_for_as_controller_by_law,
    Attested == absent.
test(the_verdict_atoms_are_distinct) :-
    dif(met, not_met).
test(the_main_establishment_grounds_are_distinct) :-
    dif(central_administration, establishment_taking_decisions),
    dif(establishment_taking_decisions, establishment_of_main_processing_activities),
    dif(not_established_in_more_than_one_member_state, no_main_establishment_identified).
test(the_lettered_grounds_are_distinct) :-
    dif(point_a, point_b),
    dif(point_b, point_c),
    dif(point_a, point_c).
test(the_controller_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_4_7, _Record).
test(the_main_establishment_citations_are_recorded) :-
    citation(eu_reg_2016_679_art_4_16_a, _RecordControllerPoint),
    citation(eu_reg_2016_679_art_4_16_b, _RecordProcessorPoint).
test(the_outside_fact_target_is_recorded) :-
    citation(union_or_member_state_law_providing_for_controller, _Record).
test(the_marker_holds_for_a_recorded_key) :-
    implements(eu_reg_2016_679_art_4_23_b).

test(unsure_judgement_is_not_a_wrong_type, fail) :-
    gdpr_common_definitions_roles_and_establishments_input_problems([attribute(party_determines_purposes_and_means, unsure)], [_|_]).
test(the_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2016_679_art_4_17).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, an_unbound_profile_is_not_an_attribute_list, an_atom_is_not_an_attribute_list, an_unknown_key_is_named, unsure_is_the_wrong_type_for_a_crisp_key, unsure_is_the_right_type_for_a_judgement_key, a_repeated_key_is_a_duplicate_and_not_a_wrong_type, a_bare_outside_fact_is_the_wrong_type, an_unknown_party_role_is_the_wrong_type, the_answer_term_carries_status_ground_and_citations, the_indeterminate_status_carries_its_missing_keys, the_referral_status_carries_reason_and_context, the_outside_fact_item_destructures, the_verdict_atoms_are_distinct, the_main_establishment_grounds_are_distinct, the_lettered_grounds_are_distinct, the_controller_citation_is_recorded, the_main_establishment_citations_are_recorded, the_outside_fact_target_is_recorded, the_marker_holds_for_a_recorded_key]).
cp_test_fail_names([unsure_judgement_is_not_a_wrong_type, the_marker_fails_for_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
