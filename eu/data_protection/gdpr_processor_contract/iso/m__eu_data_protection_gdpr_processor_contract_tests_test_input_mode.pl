% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_processor_contract_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_processor_contract_processor_contract_status, [decide_processor_contract/2, processor_contract_status/2, contract_missing_stipulations/2, contract_checklist/2, processor_contract_outside_facts/2, processor_contract_status_status/2, processor_contract_status_status_values/1]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_kernel, [gdpr_processor_contract_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_processor_contract_fixtures, [gdpr_processor_contract_profile_for/2]).

subject_status(Subject, Status) :-
    gdpr_processor_contract_profile_for(Subject, Profile),
    processor_contract_status(Profile, Status).

test(status_holds_with_the_verdict_bound) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    findall(Status, processor_contract_status_status(Profile, Status), [BaselineStatus]),
    processor_contract_status_status(Profile, BaselineStatus).
test(bound_eligible) :-
    subject_status(eligible_no_subprocessor, eligible).
test(bound_ineligible) :-
    subject_status(ineligible_missing_audit_rights, ineligible).
test(bound_not_applicable) :-
    subject_status(not_applicable_not_on_behalf, not_applicable).
test(bound_role_gate_absent) :-
    subject_status(indeterminate_absent_role_gate, indeterminate([processing_on_behalf_of_controller])).
test(bound_checklist_key_absent) :-
    subject_status(indeterminate_missing_duration, indeterminate([contract_sets_out_duration])).
test(bound_unsure_judgement) :-
    subject_status(referred_unsure_binding, needs_legal_review(open_textured(contract_binding_on_processor, cite(eu_reg_2016_679_art_28_3)), _)).
test(bound_processor_became_controller) :-
    subject_status(referred_processor_became_controller, needs_legal_review(deferred_provision(cite(eu_reg_2016_679_art_28_10)), _)).
test(bound_article_29_law_absent) :-
    subject_status(referred_article_29_law_absent, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_29), cite(eu_reg_2016_679_art_29)), _)).
test(bound_input_problems) :-
    subject_status(input_problems_duplicate_and_unknown, input_problems([duplicate_key(contract_in_writing), unknown_key(colour)])).
test(bound_missing_stipulations) :-
    gdpr_processor_contract_profile_for(ineligible_missing_audit_rights, Profile),
    contract_missing_stipulations(Profile, [stipulates_information_and_audit_rights]).
test(a_term_that_is_not_a_list_is_not_an_attribute_list) :-
    decide_processor_contract(not_a_profile, processor_contract_verdict(input_problems([wrong_type(profile)]), [], [])).
test(a_list_with_a_tail_that_is_not_a_list_is_not_an_attribute_list) :-
    decide_processor_contract([attribute(colour, red)|not_a_list_tail], processor_contract_verdict(input_problems([wrong_type(profile)]), [], [])).
test(an_item_that_is_not_an_attribute_is_a_profile_problem) :-
    gdpr_processor_contract_input_problems([colour - red], [wrong_type(profile)]).
test(a_compound_key_holding_a_variable_is_a_profile_problem) :-
    gdpr_processor_contract_input_problems([attribute(clause(_Number), true)], [wrong_type(profile)]).
test(the_empty_profile_has_no_problem) :-
    gdpr_processor_contract_input_problems([], []),
    processor_contract_status([], indeterminate([processing_on_behalf_of_controller])).
test(a_crisp_key_given_unsure_is_wrong_type) :-
    gdpr_processor_contract_input_problems([attribute(contract_in_writing, unsure)], [wrong_type(contract_in_writing)]).
test(a_judgement_outside_its_three_values_is_wrong_type) :-
    gdpr_processor_contract_input_problems([attribute(processing_on_behalf_of_controller, maybe)], [wrong_type(processing_on_behalf_of_controller)]).
test(an_authorisation_outside_its_three_atoms_is_wrong_type) :-
    gdpr_processor_contract_input_problems([attribute(subprocessor_authorisation, oral)], [wrong_type(subprocessor_authorisation)]).
test(a_bare_outside_fact_is_wrong_type) :-
    gdpr_processor_contract_input_problems([attribute(standard_clauses_adopted, true)], [wrong_type(standard_clauses_adopted)]).
test(an_outside_fact_holding_a_variable_is_wrong_type) :-
    gdpr_processor_contract_input_problems([attribute(processing_required_by_union_or_member_state_law, attested(true, attestation(host, _Moment, reason, none)))], [wrong_type(processing_required_by_union_or_member_state_law)]).
test(a_well_formed_outside_fact_is_accepted) :-
    gdpr_processor_contract_input_problems([attribute(standard_clauses_adopted, attested(false, attestation(host, moment, reason, document(upload, digest))))], []).
test(an_unbound_contract_value_is_wrong_type) :-
    gdpr_processor_contract_input_problems([attribute(contract_in_writing, _UnboundValue)], [wrong_type(contract_in_writing)]).
test(a_repeated_key_is_one_duplicate_whatever_its_values) :-
    gdpr_processor_contract_input_problems([attribute(contract_in_writing, true), attribute(contract_in_writing, 7)], [duplicate_key(contract_in_writing)]).
test(a_repeated_key_with_equal_values_is_a_duplicate) :-
    gdpr_processor_contract_input_problems([attribute(contract_in_writing, true), attribute(contract_in_writing, true)], [duplicate_key(contract_in_writing)]).
test(an_unknown_key_is_named_once_whatever_its_value) :-
    gdpr_processor_contract_input_problems([attribute(colour, _AnyValue), attribute(colour, blue)], [unknown_key(colour)]).
test(a_ground_key_that_is_not_an_atom_is_unknown) :-
    gdpr_processor_contract_input_problems([attribute(7, true)], [unknown_key(7)]).
test(contract_problems_come_before_unknown_keys) :-
    gdpr_processor_contract_input_problems([attribute(colour, red), attribute(contract_in_writing, 7)], [wrong_type(contract_in_writing), unknown_key(colour)]).
test(an_unbound_key_is_named_as_itself) :-
    gdpr_processor_contract_input_problems([attribute(FreeKey, red)], [unknown_key(NamedKey)]),
    NamedKey == FreeKey.
test(two_distinct_unbound_keys_are_two_keys) :-
    gdpr_processor_contract_input_problems([attribute(FirstKey, red), attribute(SecondKey, blue)], [unknown_key(FirstNamed), unknown_key(SecondNamed)]),
    FirstNamed == FirstKey,
    SecondNamed == SecondKey.
test(the_same_unbound_key_twice_is_one_key) :-
    gdpr_processor_contract_input_problems([attribute(FreeKey, red), attribute(FreeKey, blue)], [unknown_key(NamedKey)]),
    NamedKey == FreeKey.
test(input_problems_reach_every_relation) :-
    Profile = [attribute(colour, red)],
    processor_contract_status(Profile, input_problems([unknown_key(colour)])),
    contract_missing_stipulations(Profile, []),
    contract_checklist(Profile, []),
    processor_contract_outside_facts(Profile, input_problems([unknown_key(colour)])).

test(every_other_bound_status_is_rejected, fail) :-
    gdpr_processor_contract_profile_for(eligible_no_subprocessor, Profile),
    findall(Status, processor_contract_status_status(Profile, Status), [BaselineStatus]),
    processor_contract_status_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, BaselineStatus),
    processor_contract_status_status(Profile, Other).
test(a_problem_profile_gets_no_ordinary_status, fail) :-
    processor_contract_status([attribute(contract_in_writing, unsure)], indeterminate(_)).

cp_test_names([status_holds_with_the_verdict_bound, bound_eligible, bound_ineligible, bound_not_applicable, bound_role_gate_absent, bound_checklist_key_absent, bound_unsure_judgement, bound_processor_became_controller, bound_article_29_law_absent, bound_input_problems, bound_missing_stipulations, a_term_that_is_not_a_list_is_not_an_attribute_list, a_list_with_a_tail_that_is_not_a_list_is_not_an_attribute_list, an_item_that_is_not_an_attribute_is_a_profile_problem, a_compound_key_holding_a_variable_is_a_profile_problem, the_empty_profile_has_no_problem, a_crisp_key_given_unsure_is_wrong_type, a_judgement_outside_its_three_values_is_wrong_type, an_authorisation_outside_its_three_atoms_is_wrong_type, a_bare_outside_fact_is_wrong_type, an_outside_fact_holding_a_variable_is_wrong_type, a_well_formed_outside_fact_is_accepted, an_unbound_contract_value_is_wrong_type, a_repeated_key_is_one_duplicate_whatever_its_values, a_repeated_key_with_equal_values_is_a_duplicate, an_unknown_key_is_named_once_whatever_its_value, a_ground_key_that_is_not_an_atom_is_unknown, contract_problems_come_before_unknown_keys, an_unbound_key_is_named_as_itself, two_distinct_unbound_keys_are_two_keys, the_same_unbound_key_twice_is_one_key, input_problems_reach_every_relation]).
cp_test_fail_names([every_other_bound_status_is_rejected, a_problem_profile_gets_no_ordinary_status]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
