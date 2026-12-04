% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_accountability_security_tests_test_load, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_accountability_security_kernel, [gdpr_accountability_security_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_accountability_security_citations, [citation/2, citation_vocabulary/1, implements/1]).

test(an_empty_profile_has_no_problem) :-
    findall(Problems, gdpr_accountability_security_input_problems([], Problems), Solutions),
    Solutions == [[]].
test(a_well_formed_profile_has_no_problem) :-
    Profile = [attribute(accountability_demonstrated, attested(true, attestation(host_system, attestation_time, statement_given, none))), attribute(controllers_jointly_determine_purposes_and_means, unsure), attribute(responsibilities_set_by_union_or_member_state_law, false), attribute(by_default_not_accessible_to_indefinite_number_without_intervention, true)],
    findall(Problems, gdpr_accountability_security_input_problems(Profile, Problems), Solutions),
    Solutions == [[]].
test(a_term_that_is_not_a_list_is_wrong_type_profile) :-
    findall(Problems, gdpr_accountability_security_input_problems(not_a_profile, Problems), Solutions),
    Solutions == [[wrong_type(profile)]].
test(an_unbound_profile_is_wrong_type_profile) :-
    findall(Problems, gdpr_accountability_security_input_problems(_, Problems), Solutions),
    Solutions == [[wrong_type(profile)]].
test(a_key_outside_the_contract_is_unknown) :-
    findall(Problems, gdpr_accountability_security_input_problems([attribute(colour, red)], Problems), Solutions),
    Solutions == [[unknown_key(colour)]].
test(an_unbound_key_is_unknown_as_given) :-
    gdpr_accountability_security_input_problems([attribute(Key, true)], [unknown_key(Found)]),
    Found == Key.
test(a_crisp_key_given_unsure_is_wrong_type) :-
    findall(Problems, gdpr_accountability_security_input_problems([attribute(responsibilities_set_by_union_or_member_state_law, unsure)], Problems), Solutions),
    Solutions == [[wrong_type(responsibilities_set_by_union_or_member_state_law)]].
test(an_attestation_with_an_unbound_part_is_wrong_type) :-
    findall(Problems, gdpr_accountability_security_input_problems([attribute(accountability_demonstrated, attested(true, attestation(_, _, _, _)))], Problems), Solutions),
    Solutions == [[wrong_type(accountability_demonstrated)]].
test(a_repeated_key_is_a_duplicate_and_not_wrong_type) :-
    Profile = [attribute(arrangement_between_controllers_exists, true), attribute(arrangement_between_controllers_exists, unsure)],
    findall(Problems, gdpr_accountability_security_input_problems(Profile, Problems), Solutions),
    Solutions == [[duplicate_key(arrangement_between_controllers_exists)]].
test(the_referral_term_carries_reason_and_context) :-
    Result = needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_5_2), cite(controller_compliance_demonstration)), [resolution(cite(controller_compliance_demonstration), not_attempted), inputs_relied_on([accountability_demonstrated - absent])]),
    Result = needs_legal_review(cross_reference_unresolved(Citation, Target), [resolution(Target, Status), inputs_relied_on(Pairs)]),
    Citation == cite(eu_reg_2016_679_art_5_2),
    Target == cite(controller_compliance_demonstration),
    Status == not_attempted,
    Pairs == [accountability_demonstrated - absent].
test(the_basis_term_copies_the_attestation) :-
    Attested = attested(false, attestation(host_system, attestation_time, statement_given, url(address, retrieved_time))),
    Basis = [outside_fact(security_level_appropriate_to_risk, Attested)],
    Basis = [outside_fact(Key, attested(Value, _))],
    Key == security_level_appropriate_to_risk,
    Value == false.
test(the_indeterminate_term_names_one_key) :-
    Result = indeterminate([controllers_jointly_determine_purposes_and_means]),
    Result = indeterminate([Missing]),
    Missing == controllers_jointly_determine_purposes_and_means.
test(the_non_binding_item_term_carries_name_and_citation) :-
    Item = non_binding_item(data_minimisation, cite(eu_reg_2016_679_art_5_1_c)),
    Item = non_binding_item(Name, cite(Citation)),
    Name == data_minimisation,
    citation(Citation, _).
test(the_duty_result_atoms_are_distinct) :-
    dif(met, not_met).
test(the_arrangement_result_atoms_are_distinct) :-
    dif(not_joint_controllers, arrangement_not_required),
    dif(arrangement_not_required, arrangement_in_place),
    dif(arrangement_in_place, arrangement_missing),
    dif(not_joint_controllers, arrangement_missing).
test(the_content_result_atoms_are_distinct) :-
    dif(content_requirements_met, content_requirements_not_met).
test(the_by_default_citation_is_recorded) :-
    citation(eu_reg_2016_679_art_25_2, _Record).
test(the_joint_controller_citations_are_in_the_vocabulary) :-
    citation_vocabulary(eu_reg_2016_679_art_26_1),
    citation_vocabulary(eu_reg_2016_679_art_26_2).
test(the_provenance_marker_succeeds_for_a_recorded_key) :-
    implements(eu_reg_2016_679_art_32_4).

test(the_duty_result_atom_is_not_its_opposite, fail) :-
    met = not_met.
test(the_provenance_marker_fails_for_an_unrecorded_key, fail) :-
    implements(eu_reg_2016_679_art_32_3).

cp_test_names([an_empty_profile_has_no_problem, a_well_formed_profile_has_no_problem, a_term_that_is_not_a_list_is_wrong_type_profile, an_unbound_profile_is_wrong_type_profile, a_key_outside_the_contract_is_unknown, an_unbound_key_is_unknown_as_given, a_crisp_key_given_unsure_is_wrong_type, an_attestation_with_an_unbound_part_is_wrong_type, a_repeated_key_is_a_duplicate_and_not_wrong_type, the_referral_term_carries_reason_and_context, the_basis_term_copies_the_attestation, the_indeterminate_term_names_one_key, the_non_binding_item_term_carries_name_and_citation, the_duty_result_atoms_are_distinct, the_arrangement_result_atoms_are_distinct, the_content_result_atoms_are_distinct, the_by_default_citation_is_recorded, the_joint_controller_citations_are_in_the_vocabulary, the_provenance_marker_succeeds_for_a_recorded_key]).
cp_test_fail_names([the_duty_result_atom_is_not_its_opposite, the_provenance_marker_fails_for_an_unrecorded_key]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
