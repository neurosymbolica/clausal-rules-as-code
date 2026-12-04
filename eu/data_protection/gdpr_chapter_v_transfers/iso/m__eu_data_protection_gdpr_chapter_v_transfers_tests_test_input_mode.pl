% SPDX-License-Identifier: EUPL-1.2
:- module(m__eu_data_protection_gdpr_chapter_v_transfers_tests_test_input_mode, [run_tests/0]).
:- use_module(library(lists)).
:- use_module(library(iso_ext)).
:- use_module(library(between)).
:- use_module(library(dif)).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_kernel, [gdpr_chapter_v_transfers_input_problems/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer, [decide_transfer/2, transfer_status/2, transfer_status_values/1, transfer_permitted/2, transfer_verdict/3, transfer_requirement/4, transfer_checklist/2, transfer_outside_facts/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_transfer_basis, [transfer_basis/2]).
:- use_module(m__eu_data_protection_gdpr_chapter_v_transfers_fixtures, [gdpr_chapter_v_transfers_profile_for/2]).

test(stage_one_answers_hold_bound) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_attested_true, Profile),
    decide_transfer(Profile, eligible),
    transfer_status(Profile, eligible),
    transfer_permitted(Profile, true),
    transfer_basis(Profile, art45_adequacy),
    transfer_verdict(Profile, eligible, art45_adequacy),
    transfer_requirement(Profile, art45_adequacy, eligible, art45_adequacy),
    transfer_checklist(Profile, [art45_adequacy]).
test(stage_two_safeguard_answers_hold_bound) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_false_safeguard_true, Profile),
    decide_transfer(Profile, eligible),
    transfer_basis(Profile, art46_safeguards),
    transfer_requirement(Profile, art46_safeguards, eligible, art46_safeguards),
    transfer_checklist(Profile, [art46_safeguards]).
test(stage_two_binding_corporate_rules_answers_hold_bound) :-
    gdpr_chapter_v_transfers_profile_for(binding_corporate_rules_over_false_safeguard, Profile),
    transfer_verdict(Profile, eligible, art46_safeguards).
test(stage_three_derogation_answers_hold_bound) :-
    gdpr_chapter_v_transfers_profile_for(consent_made_out, Profile),
    decide_transfer(Profile, eligible),
    transfer_basis(Profile, art49_derogation),
    transfer_requirement(Profile, art49_derogation, eligible, art49_derogation),
    transfer_checklist(Profile, [art49_derogation]).
test(no_claim_answers_hold_bound) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_false_safeguard_false_no_claim, Profile),
    decide_transfer(Profile, ineligible),
    transfer_permitted(Profile, false),
    transfer_basis(Profile, none),
    transfer_requirement(Profile, art49_derogation, ineligible, none),
    transfer_checklist(Profile, []).
test(cross_reference_answers_hold_bound) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_absent_safeguard_absent, Profile),
    decide_transfer(Profile, needs_legal_review(cross_reference_unresolved(cite(eu_reg_2016_679_art_45), cite(eu_reg_2016_679_art_45_3)), [resolution(cite(eu_reg_2016_679_art_45_3), not_attempted), inputs_relied_on([adequacy_decision_in_force - absent])])),
    transfer_basis(Profile, none),
    transfer_requirement(Profile, art46_safeguards, _, none),
    transfer_checklist(Profile, []).
test(missing_keys_hold_bound) :-
    gdpr_chapter_v_transfers_profile_for(register_flags_absent, Profile),
    decide_transfer(Profile, indeterminate([register_public_by_law, register_not_entire])).
test(an_unbound_profile_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems(_, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_partial_list_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(safeguard_in_place, true)|_], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_unbound_element_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(safeguard_in_place, true), _], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(a_non_attribute_element_gives_wrong_type_alone) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(colour, red), foo], Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_atom_is_not_a_profile) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems(profile_atom, Problems), Answers),
    Answers == [[wrong_type(profile)]].
test(an_empty_profile_has_no_problem) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([], Problems), Answers),
    Answers == [[]].
test(an_unbound_value_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(safeguard_in_place, _)], Problems), Answers),
    Answers == [[wrong_type(safeguard_in_place)]].
test(an_unbound_key_is_an_unknown_key_as_given) :-
    gdpr_chapter_v_transfers_input_problems([attribute(Key, true)], Problems),
    Problems = [unknown_key(Named)],
    Named == Key.
test(a_number_key_is_an_unknown_key) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(42, true)], Problems), Answers),
    Answers == [[unknown_key(42)]].
test(a_crisp_key_given_unsure_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(explicit_consent_obtained, unsure)], Problems), Answers),
    Answers == [[wrong_type(explicit_consent_obtained)]].
test(a_crisp_key_given_a_string_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(explicit_consent_obtained, "true")], Problems), Answers),
    Answers == [[wrong_type(explicit_consent_obtained)]].
test(a_judgement_given_another_atom_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(contract_necessity, maybe)], Problems), Answers),
    Answers == [[wrong_type(contract_necessity)]].
test(a_derogation_outside_the_eight_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(derogation_claimed, art49_1_h)], Problems), Answers),
    Answers == [[wrong_type(derogation_claimed)]].
test(a_bare_outside_fact_value_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(adequacy_decision_in_force, true)], Problems), Answers),
    Answers == [[wrong_type(adequacy_decision_in_force)]].
test(an_attestation_of_three_arguments_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(binding_corporate_rules_approved, attested(true, attestation(host, time, reason)))], Problems), Answers),
    Answers == [[wrong_type(binding_corporate_rules_approved)]].
test(an_attestation_holding_a_variable_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(adequacy_decision_in_force, attested(true, attestation(_, time, reason, none)))], Problems), Answers),
    Answers == [[wrong_type(adequacy_decision_in_force)]].
test(an_attested_unsure_is_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(transfer_is_onward_transfer, attested(unsure, attestation(host, time, reason, none)))], Problems), Answers),
    Answers == [[wrong_type(transfer_is_onward_transfer)]].
test(every_evidence_form_is_accepted) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(adequacy_decision_in_force, attested(true, attestation(host, time, reason, url(address, time)))), attribute(binding_corporate_rules_approved, attested(false, attestation(host, time, reason, document(upload, content_hash))))], Problems), Answers),
    Answers == [[]].
test(a_duplicated_key_with_equal_values_is_a_duplicate) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(safeguard_in_place, true), attribute(safeguard_in_place, true)], Problems), Answers),
    Answers == [[duplicate_key(safeguard_in_place)]].
test(a_duplicated_key_is_never_also_wrong_type) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(explicit_consent_obtained, unsure), attribute(explicit_consent_obtained, true)], Problems), Answers),
    Answers == [[duplicate_key(explicit_consent_obtained)]].
test(a_repeated_unknown_key_is_named_once) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(colour, red), attribute(colour, blue)], Problems), Answers),
    Answers == [[unknown_key(colour)]].
test(problems_follow_contract_order_then_unknown_keys) :-
    findall(Problems, gdpr_chapter_v_transfers_input_problems([attribute(colour, red), attribute(legitimate_interests_derogation, maybe), attribute(adequacy_decision_in_force, true)], Problems), Answers),
    Answers == [[wrong_type(adequacy_decision_in_force), wrong_type(legitimate_interests_derogation), unknown_key(colour)]].
test(input_problems_reach_every_query) :-
    decide_transfer([foo], input_problems([wrong_type(profile)])),
    transfer_permitted([foo], input_problems([wrong_type(profile)])),
    transfer_basis([foo], none),
    transfer_verdict([foo], input_problems([wrong_type(profile)]), none),
    transfer_requirement([foo], none, input_problems([wrong_type(profile)]), none),
    transfer_checklist([foo], []),
    transfer_outside_facts([foo], input_problems([wrong_type(profile)])).

test(stage_one_every_other_bound_status_is_rejected, fail) :-
    gdpr_chapter_v_transfers_profile_for(adequacy_attested_true, Profile),
    transfer_status_values(StatusValues),
    member(Other, StatusValues),
    dif(Other, eligible),
    transfer_status(Profile, Other).
test(a_wrong_bound_basis_is_rejected, fail) :-
    gdpr_chapter_v_transfers_profile_for(consent_made_out, Profile),
    transfer_basis(Profile, art46_safeguards).
test(a_wrong_bound_requirement_is_rejected, fail) :-
    gdpr_chapter_v_transfers_profile_for(consent_made_out, Profile),
    transfer_requirement(Profile, art45_adequacy, _, _).
test(a_malformed_value_is_never_read_as_absent, fail) :-
    decide_transfer([attribute(adequacy_decision_in_force, true), attribute(safeguard_in_place, true)], eligible).

cp_test_names([stage_one_answers_hold_bound, stage_two_safeguard_answers_hold_bound, stage_two_binding_corporate_rules_answers_hold_bound, stage_three_derogation_answers_hold_bound, no_claim_answers_hold_bound, cross_reference_answers_hold_bound, missing_keys_hold_bound, an_unbound_profile_is_wrong_type, a_partial_list_is_wrong_type, an_unbound_element_is_wrong_type, a_non_attribute_element_gives_wrong_type_alone, an_atom_is_not_a_profile, an_empty_profile_has_no_problem, an_unbound_value_is_wrong_type, an_unbound_key_is_an_unknown_key_as_given, a_number_key_is_an_unknown_key, a_crisp_key_given_unsure_is_wrong_type, a_crisp_key_given_a_string_is_wrong_type, a_judgement_given_another_atom_is_wrong_type, a_derogation_outside_the_eight_is_wrong_type, a_bare_outside_fact_value_is_wrong_type, an_attestation_of_three_arguments_is_wrong_type, an_attestation_holding_a_variable_is_wrong_type, an_attested_unsure_is_wrong_type, every_evidence_form_is_accepted, a_duplicated_key_with_equal_values_is_a_duplicate, a_duplicated_key_is_never_also_wrong_type, a_repeated_unknown_key_is_named_once, problems_follow_contract_order_then_unknown_keys, input_problems_reach_every_query]).
cp_test_fail_names([stage_one_every_other_bound_status_is_rejected, a_wrong_bound_basis_is_rejected, a_wrong_bound_requirement_is_rejected, a_malformed_value_is_never_read_as_absent]).
run_tests :- cp_test_names(Ns), cp_run(Ns, succeed), cp_test_fail_names(Fs),
    cp_run(Fs, fail), write(cp_tests_done), nl.
cp_run([], _).
cp_run([N|T], Mode) :- cp_one(Mode, N, R), writeq(cp_result(N, R)), nl, cp_run(T, Mode).
cp_one(succeed, N, R) :- catch(( once(test(N)) -> R = pass ; R = fail ), E, R = error(E)).
cp_one(fail, N, R) :- catch(( once(test(N, fail)) -> R = fail ; R = pass ), E, R = error(E)).
